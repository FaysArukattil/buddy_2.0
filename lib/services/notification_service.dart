// lib/services/notification_service.dart
import 'dart:async' show unawaited;
import 'dart:convert';
import 'dart:io' show Platform;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb, visibleForTesting;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/transaction.dart';
import '../models/category.dart' as cat;
import 'firestore_service.dart';
import 'parse_analytics_service.dart';
import 'sync_status_service.dart';
import 'transaction_repository.dart';

typedef OnTransactionDetected =
    Future<void> Function(Map<String, Object?> transactionMap, String hash);

/// Simplified notification service.
///
/// Architecture:
/// - The native NotificationListenerService (OS-managed) handles notification
///   filtering, parsing, and saving transactions to SharedPreferences.
/// - This Flutter service only handles:
///   1. Checking/requesting notification listener permission via native MethodChannel
///   2. Checking if auto-detection is enabled
///   3. Syncing transactions from SharedPreferences to Firestore on app open
///
/// No background services are started or stopped from Flutter.
class NotificationService {
  @visibleForTesting
  static bool? isSupportedPlatformOverrideForTesting;

  static bool get isSupportedPlatform =>
      isSupportedPlatformOverrideForTesting ?? (!kIsWeb && Platform.isAndroid);

  /// Tracks whether the user explicitly initiated enabling notification access
  /// and the app is awaiting return from system settings. Prevents snackbars from
  /// popping up randomly on normal app resume or launch.
  static bool awaitingPermissionReturn = false;

  static const _channel = MethodChannel('notification_channel');

  // ── Permission Management ──

  /// Check if notification listener permission is granted.
  /// Uses native MethodChannel which directly checks Settings.Secure.
  static Future<bool> isNotificationAccessGranted() async {
    if (!isSupportedPlatform) return false;
    try {
      final result =
          await _channel.invokeMethod<bool>('isNotificationListenerEnabled');
      return result ?? false;
    } catch (e) {
      debugPrint('⚠️ NOTIFICATION: MethodChannel check failed: $e');
      return false;
    }
  }

  /// Open system settings to grant notification listener access.
  /// Uses native Intent(Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS).
  /// Returns true if already granted, false if settings was opened.
  static Future<bool> requestNotificationAccess() async {
    if (!isSupportedPlatform) {
      debugPrint('⚠️ NOTIFICATION: Platform not supported');
      return false;
    }
    final isGranted = await isNotificationAccessGranted();
    if (isGranted) {
      debugPrint('✅ NOTIFICATION: Permission already granted');
      return true;
    }
    debugPrint('⚠️ NOTIFICATION: Opening settings to grant permission');
    try {
      await _channel.invokeMethod('openNotificationListenerSettings');
    } catch (e) {
      debugPrint('⚠️ NOTIFICATION: Could not open settings: $e');
    }
    return false;
  }

  /// Open battery optimization / autostart settings.
  /// Critical for devices like Nothing, Vivo, iQOO, Xiaomi, Oppo, Realme
  /// where the OS aggressively kills background services.
  static Future<void> openBatteryOptimizationSettings() async {
    if (!isSupportedPlatform) return;
    try {
      await _channel.invokeMethod('openBatterySettings');
    } catch (e) {
      debugPrint('⚠️ NOTIFICATION: Could not open battery settings: $e');
    }
  }

  /// Open autostart settings if available on this device.
  static Future<void> openAutoStartSettings() async {
    if (!isSupportedPlatform) return;
    try {
      await _channel.invokeMethod('openAutoStartSettings');
    } catch (e) {
      debugPrint('⚠️ NOTIFICATION: Could not open autostart settings: $e');
    }
  }

  // ── Auto-Detection Settings ──

  static Future<bool> isAutoDetectionEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('auto_detect_transactions') ?? true;
  }

  static Future<void> setAutoDetectionEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('auto_detect_transactions', enabled);
    debugPrint('🔔 NOTIFICATION: Auto-detection ${enabled ? "enabled" : "disabled"}');
  }

  static const String txnQueueOwnerUidKey = 'native_queue_owner_uid';

  static String? _resolveUid() {
    final repo = TransactionRepository.instance;
    if (repo.hasUidOverride) {
      return repo.resolveUid(null);
    }
    try {
      return repo.resolveUid(FirebaseAuth.instance.currentUser?.uid);
    } catch (_) {
      return repo.resolveUid(null);
    }
  }

  /// Clears user-specific auto-detected queue and dedup history entries on
  /// sign-out, account deletion, or cross-account switch.
  static Future<void> clearUserLocalQueue([SharedPreferences? prefs]) async {
    prefs ??= await SharedPreferences.getInstance();
    final keys = prefs.getKeys().where((k) {
      return k.startsWith('txn_') ||
          k.startsWith('history_') ||
          k.startsWith('history_fs_') ||
          k == txnQueueOwnerUidKey;
    }).toList();
    for (final k in keys) {
      await prefs.remove(k);
    }
    SyncStatusService.instance.updateNativeQueuePending(0);
  }

  // ── Transaction Sync (SharedPreferences → Firestore) ──

  /// Sync all transactions saved by the native listener to Firestore.
  /// Call this when the app opens or resumes.
  /// If offline, Firestore's offline persistence handles queuing writes.
  static Future<int> syncSavedTransactions({
    OnTransactionDetected? onTransactionDetected,
  }) async {
    if (!isSupportedPlatform) return 0;

    final uid = _resolveUid();
    if (uid == null || uid.isEmpty) {
      // Never sync or delete queued native transactions when signed out.
      return 0;
    }

    final prefs = await SharedPreferences.getInstance();
    final previousOwner = prefs.getString(txnQueueOwnerUidKey);
    if (previousOwner != null &&
        previousOwner.isNotEmpty &&
        previousOwner != uid) {
      // Account switched without signOut: clear previous user's queued native keys.
      await clearUserLocalQueue(prefs);
      await prefs.setString(txnQueueOwnerUidKey, uid);
      return 0;
    }
    await prefs.setString(txnQueueOwnerUidKey, uid);

    final allKeys = prefs.getKeys().toList();
    final txnKeys = allKeys.where((k) => k.startsWith('txn_')).toList();
    SyncStatusService.instance.updateNativeQueuePending(txnKeys.length);

    // Zero Firestore operations when native queue is empty.
    if (txnKeys.isEmpty) {
      return 0;
    }

    final firestore = FirestoreService.instance;
    int syncedCount = 0;

    // Warm transactions once from shared repository so O(1) duplicate check runs with 0 reads.
    await firestore.getAllTransactions();

    // Read cached categories (0 extra server reads).
    List<cat.Category> userCategories = [];
    try {
      final results = await Future.wait([
        firestore.getCategories('expense'),
        firestore.getCategories('income'),
      ]).timeout(const Duration(milliseconds: 600));
      userCategories = [...results[0], ...results[1]];
    } catch (_) {}

    final pendingEntries = <({
      String key,
      String hash,
      Map<String, dynamic> data,
      TransactionModel transaction,
    })>[];

    for (final key in txnKeys) {
      final jsonStr = prefs.getString(key);
      if (jsonStr == null) continue;

      try {
        final data = jsonDecode(jsonStr) as Map<String, dynamic>;
        final hash = key.substring(4); // Remove 'txn_' prefix

        // O(1) zero-read duplicate check against repository hash set
        final exists = await firestore.isDuplicateTransaction(hash);
        if (exists) {
          await prefs.remove(key);
          continue;
        }

        // Parse date
        DateTime transactionDate;
        if (data['date'] is String) {
          try {
            transactionDate = DateTime.parse(data['date'] as String);
          } catch (_) {
            transactionDate = DateTime.now();
          }
        } else if (data['timestamp'] is num) {
          transactionDate = DateTime.fromMillisecondsSinceEpoch(
            (data['timestamp'] as num).toInt(),
          );
        } else {
          transactionDate = DateTime.now();
        }

        final txnType = data['type'] as String? ?? 'expense';
        final rawNote = data['note'] as String? ?? '';
        final cleanNote = TransactionModel.cleanNoteText(rawNote);
        final noteText =
            cleanNote ?? (data['category'] as String? ?? 'Auto-detected');
        final noteLower = (cleanNote ?? rawNote).toLowerCase();

        String matchedCategory = data['category'] as String? ?? 'Other';
        int matchedIcon = (data['icon'] as num?)?.toInt() ?? 0xe8f4;

        // Dynamic category matching against cached user categories
        if (userCategories.isNotEmpty) {
          final typeFilteredCats =
              userCategories.where((c) => c.type == txnType).toList();
          for (final c in typeFilteredCats) {
            final catNameLower = c.name.toLowerCase();
            if (catNameLower.length > 2 &&
                catNameLower != 'other' &&
                noteLower.contains(catNameLower)) {
              matchedCategory = c.name;
              matchedIcon = c.icon.codePoint;
              break;
            }
          }
        }

        final transaction = TransactionModel(
          id: 'auto_$hash',
          amount: (data['amount'] as num).toDouble(),
          type: txnType,
          date: transactionDate,
          note: noteText,
          category: matchedCategory,
          icon: matchedIcon,
          autoDetected: true,
          notificationSource: data['source'] as String?,
          notificationHash: hash,
        );

        pendingEntries.add((
          key: key,
          hash: hash,
          data: data,
          transaction: transaction,
        ));
      } catch (e) {
        debugPrint('❌ SYNC: Error parsing native transaction $key: $e');
      }
    }

    if (pendingEntries.isNotEmpty) {
      try {
        final batchResult = await firestore.addAutoDetectedTransactionsBatch(
          pendingEntries.map((e) => e.transaction).toList(),
        );

        final writtenSet = batchResult.writtenIds.toSet();
        final repo = TransactionRepository.instance;
        final isDurableWrite =
            batchResult.status == FirestoreBatchWriteStatus.committedOnline ||
                batchResult.status ==
                    FirestoreBatchWriteStatus.queuedOfflineOrQuota;

        for (final entry in pendingEntries) {
          final docId = entry.transaction.id ?? '';
          final inRepo = writtenSet.contains(docId) &&
              repo.containsNotificationHash(entry.hash);
          if (!isDurableWrite || !inRepo) {
            // Keep key in native SharedPreferences until write is durably persisted/queued
            continue;
          }

          syncedCount++;
          unawaited(ParseAnalyticsService.logParseSuccess(
            countryCode: entry.data['country_code'] as String? ?? 'IN',
            sourcePackage: entry.data['source'] as String? ?? 'unknown',
            parserUsed: entry.data['parser_used'] as String? ?? 'india',
          ));

          // Preserve history record for same-day native duplicate suppression
          final histKey = 'history_${entry.hash}';
          if (!prefs.containsKey(histKey)) {
            final histData = jsonEncode({
              'amount': entry.data['amount'],
              'type': entry.transaction.type,
              'timestamp':
                  entry.data['timestamp'] ?? DateTime.now().millisecondsSinceEpoch,
              if (entry.data['upiRef'] != null) 'upiRef': entry.data['upiRef'],
            });
            await prefs.setString(histKey, histData);
          }

          await prefs.remove(entry.key);

          if (onTransactionDetected != null) {
            await onTransactionDetected(entry.transaction.toMap(), entry.hash);
          }
        }
      } catch (e) {
        // Do NOT delete native SharedPrefs keys on batch write failure — retry safely later.
        debugPrint('❌ SYNC: Batch sync failed, preserving native queue: $e');
      }
    }

    // Recompute remaining native queue count
    final remainingKeys =
        prefs.getKeys().where((k) => k.startsWith('txn_')).length;
    SyncStatusService.instance.updateNativeQueuePending(remainingKeys);

    // Populate today's history_fs_* from cached repository transactions (0 server reads)
    if (syncedCount > 0) {
      try {
        final now = DateTime.now();
        final monthTxns =
            await firestore.getTransactionsForMonth(now.year, now.month);
        final todayStart = DateTime(now.year, now.month, now.day);
        final todayTxns = monthTxns
            .where((t) =>
                t.date.isAfter(todayStart) || t.date.isAtSameMomentAs(todayStart))
            .toList();
        for (final t in todayTxns) {
          final histKey = 'history_fs_${t.id}';
          if (!prefs.containsKey(histKey)) {
            final histData = jsonEncode({
              'amount': t.amount,
              'type': t.type,
              'timestamp': t.date.millisecondsSinceEpoch,
            });
            await prefs.setString(histKey, histData);
          }
        }
      } catch (_) {}

      debugPrint('✅ SYNC: Batch-synced $syncedCount transaction(s) to Firestore');
    }

    return syncedCount;
  }

  /// Clean up transactions in SharedPreferences that are already in Firestore
  /// using the zero-read in-memory repository hash set.
  static Future<void> cleanupSyncedTransactions() async {
    if (!isSupportedPlatform) return;

    final prefs = await SharedPreferences.getInstance();
    final txnKeys = prefs.getKeys().where((k) => k.startsWith('txn_')).toList();
    if (txnKeys.isEmpty) return;

    final firestore = FirestoreService.instance;
    int cleaned = 0;

    for (final key in txnKeys) {
      final hash = key.substring(4);
      final exists = await firestore.isDuplicateTransaction(hash);
      if (exists) {
        await prefs.remove(key);
        cleaned++;
      }
    }

    final remaining = prefs.getKeys().where((k) => k.startsWith('txn_')).length;
    SyncStatusService.instance.updateNativeQueuePending(remaining);

    if (cleaned > 0) {
      debugPrint('🧹 SYNC: Cleaned $cleaned already-synced transactions');
    }
  }
}
