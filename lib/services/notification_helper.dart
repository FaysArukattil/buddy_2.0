import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'dart:convert';
import 'package:buddy/l10n/app_localizations.dart';
import 'package:buddy/services/locale_service.dart';
import 'firestore_service.dart';
import 'currency_service.dart';
import '../models/transaction.dart';

class NotificationHelper {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static bool _isInitialized = false;

  /// Resolves AppLocalizations without requiring a BuildContext.
  /// Works in background isolates or before runApp by falling back to SharedPreferences.
  static Future<AppLocalizations> _getL10n() async {
    try {
      if (LocaleService.isInitialized) {
        return lookupAppLocalizations(LocaleService.currentLocale);
      }
    } catch (_) {}
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      final code = prefs.getString('language_code');
      if (code != null && code.isNotEmpty) {
        return lookupAppLocalizations(Locale(code));
      }
    } catch (_) {}
    return lookupAppLocalizations(LocaleService.currentLocale);
  }

  @visibleForTesting
  static Future<AppLocalizations> getL10nForTesting() => _getL10n();

  static Future<void> initialize() async {
    if (_isInitialized) return;

    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const DarwinInitializationSettings initializationSettingsDarwin =
        DarwinInitializationSettings();

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: initializationSettingsDarwin,
    );

    await _notifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
      onDidReceiveBackgroundNotificationResponse:
          _onBackgroundNotificationTapped,
    );

    try {
      tz.initializeTimeZones();
    } catch (e) {
      debugPrint('⚠️ Timezone initialization warning: $e');
    }

    _isInitialized = true;
    debugPrint('✅ NOTIFICATION_HELPER: Initialized');
  }

  /// Request notification permission (Android 13+)
  static Future<bool> requestNotificationPermission() async {
    debugPrint('🔔 Requesting notification permission...');

    final status = await Permission.notification.status;

    if (status.isGranted) {
      debugPrint('✅ Notification permission already granted');
      return true;
    }

    if (status.isDenied) {
      final result = await Permission.notification.request();
      if (result.isGranted) {
        debugPrint('✅ Notification permission granted');
        return true;
      } else {
        debugPrint('❌ Notification permission denied');
        return false;
      }
    }

    if (status.isPermanentlyDenied) {
      debugPrint(
        '⚠️ Notification permission permanently denied - opening settings',
      );
      await openAppSettings();
      return false;
    }

    return false;
  }

  // Background notification handler (must be top-level function)
  @pragma('vm:entry-point')
  static void _onBackgroundNotificationTapped(NotificationResponse response) {
    debugPrint('📱 Background notification tapped: ${response.actionId}');
    _handleNotificationAction(response);
  }

  static void _onNotificationTapped(NotificationResponse response) async {
    debugPrint(
      '📱 Notification tapped: payload=${response.payload}, action=${response.actionId}, input=${response.input}',
    );
    await _handleNotificationAction(response);
  }

  static Future<void> _handleNotificationAction(
    NotificationResponse response,
  ) async {
    if (response.payload == null) {
      debugPrint('⚠️ No payload in notification response');
      return;
    }

    final hash = response.payload!;
    debugPrint('🔑 Processing action for hash: $hash');
    debugPrint('🎯 Action ID: ${response.actionId ?? "NULL - Body Tapped"}');

    try {
      // Get pending transaction from SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      final jsonStr = prefs.getString('pending_$hash');

      if (jsonStr == null) {
        debugPrint('⚠️ No pending transaction found for hash: $hash');
        return;
      }

      final pendingData = jsonDecode(jsonStr) as Map<String, dynamic>;

      debugPrint(
        '📦 Found pending data: ${pendingData['amount']} ${pendingData['type']}',
      );

      // FIX: Check both 'yes' and 'action_yes'
      if (response.actionId == 'action_yes' ||
          response.actionId == 'yes' ||
          (response.actionId == null && response.input == 'yes')) {
        // User confirmed
        debugPrint('✅ User clicked YES - Adding transaction');

        DateTime transactionDate;
        if (pendingData['date'] is String) {
          transactionDate = DateTime.parse(pendingData['date'] as String);
        } else if (pendingData['timestamp'] is num) {
          transactionDate = DateTime.fromMillisecondsSinceEpoch(
            (pendingData['timestamp'] as num).toInt(),
          );
        } else {
          transactionDate = DateTime.now();
        }

        final txn = TransactionModel(
          amount: (pendingData['amount'] as num).toDouble(),
          type: pendingData['type'] as String? ?? 'expense',
          date: transactionDate,
          note: pendingData['note'] as String?,
          category: pendingData['category'] as String? ?? 'Other',
          icon: (pendingData['icon'] as num?)?.toInt() ?? 0xe8f4,
          autoDetected: true,
          notificationSource: pendingData['source'] as String?,
          notificationHash: hash,
        );

        final docId = await FirestoreService.instance.addTransaction(txn);

        if (docId.isNotEmpty) {
          debugPrint(
            '✅ Transaction successfully added to Firestore (id=$docId)',
          );

          await showTransactionAdded(
            amount: txn.amount,
            type: txn.type,
            category: txn.category,
          );
        } else {
          debugPrint('❌ Failed to add transaction to Firestore');
        }

        await prefs.remove('pending_$hash');
        await _notifications.cancel(hash.hashCode);
      } else if (response.actionId == 'action_no' ||
          response.actionId == 'no' ||
          (response.actionId == null && response.input == 'no')) {
        // User rejected
        debugPrint('❌ User clicked NO - Ignoring transaction');

        await prefs.remove('pending_$hash');
        await _notifications.cancel(hash.hashCode);

        debugPrint('✅ Transaction ignored and notification dismissed');
      } else {
        // Body tapped
        debugPrint(
          'ℹ️ Notification body tapped - Keeping notification for user choice',
        );
      }
    } catch (e, stackTrace) {
      debugPrint('❌ Error handling notification action: $e');
      debugPrint('Stack trace: $stackTrace');
    }
  }

  /// Show duplicate confirmation notification with Yes/No buttons
  static Future<void> showDuplicateConfirmation({
    required String transactionHash,
    required double amount,
    required String type,
    required String category,
    int similarCount = 1,
  }) async {
    await initialize();

    final l10n = await _getL10n();
    final formattedAmount = CurrencyService.formatFull(amount);
    final typeIcon = type == 'expense' ? '💸' : '💰';

    const channelId = 'duplicate_confirmations';
    const channelName = 'Transaction Confirmations';
    const channelDesc = 'Notifications to confirm duplicate transactions';

    // FIX: Use proper action IDs with 'action_' prefix
    final androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDesc,
      importance: Importance.max,
      priority: Priority.high,
      ongoing: false,
      autoCancel: false,
      enableVibration: true,
      playSound: true,
      category: AndroidNotificationCategory.message,
      visibility: NotificationVisibility.public,
      // Use contextual actions instead of regular actions
      actions: <AndroidNotificationAction>[
        AndroidNotificationAction(
          'action_yes', // Changed from 'yes' to 'action_yes'
          l10n.notif_action_yes,
          titleColor: const Color(0xFF4CAF50),
          showsUserInterface: true, // Changed to true
          cancelNotification: true, // Auto-dismiss after tap
        ),
        AndroidNotificationAction(
          'action_no', // Changed from 'no' to 'action_no'
          l10n.notif_action_no,
          titleColor: const Color(0xFFf44336),
          showsUserInterface: true, // Changed to true
          cancelNotification: true, // Auto-dismiss after tap
        ),
      ],
      styleInformation: BigTextStyleInformation(
        l10n.notif_duplicate_big_text(similarCount),
        contentTitle: l10n.notif_duplicate_big_title,
        summaryText: l10n.notif_duplicate_summary(type, formattedAmount),
      ),
    );

    final notificationDetails = NotificationDetails(android: androidDetails);

    final title = l10n.notif_duplicate_title;
    final body = l10n.notif_duplicate_body(
      typeIcon,
      formattedAmount,
      category,
      similarCount,
    );

    await _notifications.show(
      transactionHash.hashCode,
      title,
      body,
      notificationDetails,
      payload: transactionHash,
    );

    debugPrint(
      '🔔 Shown duplicate confirmation for ${CurrencyService.formatFull(amount)} (hash: ${transactionHash.hashCode})',
    );
  }

  /// Show transaction added notification
  static Future<void> showTransactionAdded({
    required double amount,
    required String type,
    required String category,
  }) async {
    await initialize();

    final l10n = await _getL10n();
    final formattedAmount = CurrencyService.formatFull(amount);
    final typeIcon = type == 'expense' ? '💸' : '💰';

    const channelId = 'transaction_added';
    const channelName = 'Transaction Added';
    const channelDesc = 'Notifications when transactions are auto-detected';

    final androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDesc,
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
      playSound: true,
      enableVibration: true,
      autoCancel: true,
      styleInformation: BigTextStyleInformation(
        l10n.notif_added_big_text,
        contentTitle: l10n.notif_added_title,
        summaryText: l10n.notif_added_summary(type, formattedAmount),
      ),
    );

    final notificationDetails = NotificationDetails(android: androidDetails);

    final title = l10n.notif_added_title;
    final body = l10n.notif_added_body(typeIcon, formattedAmount, category);

    await _notifications.show(
      DateTime.now().millisecondsSinceEpoch % 100000,
      title,
      body,
      notificationDetails,
    );

    debugPrint(
      '🔔 Shown success notification for ${CurrencyService.formatFull(amount)}',
    );
  }

  /// Schedule repayment reminders: 2 days before due date AND on the due date
  static Future<void> scheduleRepaymentReminder({
    required int id,
    required String personName,
    required double amount,
    required String type, // 'lend' or 'borrow'
    required DateTime dueDate,
  }) async {
    await initialize();

    final l10n = await _getL10n();
    final now = DateTime.now();
    final isLend = type.toLowerCase() == 'lend';
    final formattedAmount = CurrencyService.formatFull(amount);

    const channelId = 'debt_reminders';
    const channelName = 'Repayment Reminders';
    const channelDesc =
        'Notifications for borrowing and lending repayment dates';

    // ── 1. Schedule advance reminder (2 days before) ──
    final advanceDate = DateTime(
      dueDate.year,
      dueDate.month,
      dueDate.day - 2,
      9,
      0,
    );
    final advanceId = id + 50000; // Offset to avoid collision with due-day ID

    if (advanceDate.isAfter(now)) {
      final advanceTitle = isLend
          ? l10n.notif_debt_advance_title_lend(personName, formattedAmount)
          : l10n.notif_debt_advance_title_borrow(personName, formattedAmount);
      final advanceBody = isLend
          ? l10n.notif_debt_advance_body_lend(personName, formattedAmount)
          : l10n.notif_debt_advance_body_borrow(personName, formattedAmount);

      final advanceAndroid = AndroidNotificationDetails(
        channelId,
        channelName,
        channelDescription: channelDesc,
        importance: Importance.high,
        priority: Priority.high,
        playSound: true,
        enableVibration: true,
        styleInformation: BigTextStyleInformation(
          advanceBody,
          contentTitle: advanceTitle,
          summaryText: l10n.notif_debt_advance_summary,
        ),
      );

      try {
        final tzAdvance = tz.TZDateTime.from(advanceDate, tz.local);
        await _notifications.zonedSchedule(
          advanceId,
          advanceTitle,
          advanceBody,
          tzAdvance,
          NotificationDetails(android: advanceAndroid),
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          payload: 'debt_advance_$id',
        );
        debugPrint(
          '🔔 Scheduled advance reminder for $personName on $advanceDate (id=$advanceId)',
        );
      } catch (e) {
        debugPrint('⚠️ Error scheduling advance reminder: $e');
      }
    }

    // ── 2. Schedule due-date reminder ──
    final dueDayTitle = isLend
        ? l10n.notif_debt_due_title_lend(personName)
        : l10n.notif_debt_due_title_borrow(personName);
    final dueDayBody = isLend
        ? l10n.notif_debt_due_body_lend(personName, formattedAmount)
        : l10n.notif_debt_due_body_borrow(personName, formattedAmount);

    final dueAndroid = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDesc,
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
      styleInformation: BigTextStyleInformation(
        dueDayBody,
        contentTitle: dueDayTitle,
        summaryText: isLend
            ? l10n.notif_debt_due_summary_lend
            : l10n.notif_debt_due_summary_borrow,
      ),
    );

    final dueDateNotification = NotificationDetails(android: dueAndroid);

    final scheduledDate = DateTime(
      dueDate.year,
      dueDate.month,
      dueDate.day,
      9,
      0,
    );

    try {
      if (scheduledDate.isAfter(now)) {
        final tzScheduled = tz.TZDateTime.from(scheduledDate, tz.local);
        await _notifications.zonedSchedule(
          id,
          dueDayTitle,
          dueDayBody,
          tzScheduled,
          dueDateNotification,
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          payload: 'debt_$id',
        );
        debugPrint(
          '🔔 Scheduled due-date reminder for $personName on $scheduledDate (id=$id)',
        );
      } else if (dueDate.year == now.year &&
          dueDate.month == now.month &&
          dueDate.day == now.day) {
        await _notifications.show(
          id,
          dueDayTitle,
          dueDayBody,
          dueDateNotification,
          payload: 'debt_$id',
        );
        debugPrint(
          '🔔 Triggered immediate due-date reminder for $personName (due today, id=$id)',
        );
      }
    } catch (e) {
      debugPrint('⚠️ Error scheduling due-date reminder: $e');
    }
  }

  /// Cancel notification
  static Future<void> cancelNotification(int id) async {
    await _notifications.cancel(id);
  }

  /// Cancel all notifications
  static Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
  }
}
