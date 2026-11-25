import 'package:buddy/services/notification_service.dart';
import 'package:buddy/services/notification_helper.dart';
import 'package:buddy/services/app_init_helper.dart';
import 'package:buddy/services/preference_service.dart';
import 'package:buddy/utils/colors.dart';
import 'package:buddy/utils/format_utils.dart';
import 'package:buddy/utils/icon_helper.dart';
import 'package:buddy/views/screens/transaction_detail_screen.dart';
import 'package:buddy/views/screens/filtered_transactions_screen.dart';
import 'package:buddy/services/firestore_service.dart';
import 'package:buddy/models/transaction.dart';
import 'package:buddy/views/widgets/setting_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:async';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/utils/category_l10n.dart';
import 'package:buddy/utils/app_date_format.dart';
import 'package:buddy/views/screens/add_transaction_screen.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/bottom_navbar_screen.dart';
import 'package:buddy/utils/app_snackbar.dart';
import 'package:buddy/utils/rtl_gesture_helper.dart';
import 'package:buddy/views/widgets/buddy_loading_indicator.dart';
import 'package:buddy/views/widgets/buddy_refresh_control.dart';
import 'package:buddy/services/widget_service.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/csv_import/commit_service.dart';
import 'package:buddy/services/import_limits_service.dart';
import 'package:buddy/views/widgets/currency_picker_sheet.dart';
import 'package:buddy/views/widgets/sync_status_banner.dart';
import 'package:buddy/utils/app_clock.dart';

class HomeScreen extends StatefulWidget {
  final Stream<List<TransactionModel>>? transactionsStreamForTesting;

  const HomeScreen({super.key, this.transactionsStreamForTesting});

  /// Groups transactions strictly by canonical calendar date (DateTime(year, month, day)).
  /// This grouping is mathematical and does NOT accept or depend on any locale.
  static Map<DateTime, List<TransactionModel>> groupTransactionsByDate(
      List<TransactionModel> list) {
    final map = <DateTime, List<TransactionModel>>{};
    for (final txn in list) {
      final dayKey = DateTime(txn.date.year, txn.date.month, txn.date.day);
      map.putIfAbsent(dayKey, () => []).add(txn);
    }
    return map;
  }

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen>
    with
        SingleTickerProviderStateMixin,
        AutomaticKeepAliveClientMixin,
        WidgetsBindingObserver {
  String _displayName = '';
  double _totalBalance = 0;
  static const int _kBalanceLoopBase = 3000;
  double _income = 0;
  double _expenses = 0;
  int _balanceViewMode = 0; // 0 = Net Balance, 1 = Income only, 2 = Expense only
  late final PageController _balancePageController;
  Timer? _autoCycleTimer;
  bool _userInteractedWithMode = false;
  bool _includeDebtsInBalance = true;
  final ScrollController _scrollController = ScrollController();
  double _segDragAccumX = 0;
  double _segDragStartPage = 0;
  int _lastSegHapticIndex = 0;
  double _headerDragAccumX = 0;
  double _headerDragStartPage = 0;
  int _lastHeaderHapticIndex = 0;
  List<TransactionModel> _transactions = [];
  List<TransactionModel> _cachedDisplayAll = [];
  List<TransactionModel> _cachedDisplayIncome = [];
  List<TransactionModel> _cachedDisplayExpense = [];
  Map<DateTime, List<TransactionModel>> _cachedGroupedAll = {};
  Map<DateTime, List<TransactionModel>> _cachedGroupedIncome = {};
  Map<DateTime, List<TransactionModel>> _cachedGroupedExpense = {};
  bool _isLoading = true;
  StreamSubscription? _txnSubscription;

  @override
  void initState() {
    super.initState();
    debugPrint('🏠 HOME SCREEN INITIALIZED');

    WidgetsBinding.instance.addObserver(this);

    _balanceViewMode = PreferenceService.homeBalanceMode;
    if (_balanceViewMode != 0) {
      _userInteractedWithMode = true;
    }
    _balancePageController =
        PageController(initialPage: _kBalanceLoopBase + _balanceViewMode);
    _includeDebtsInBalance = PreferenceService.includeDebtsInHome;
    PreferenceService.includeDebtsInHomeNotifier.addListener(_onDebtPreferenceChanged);
    PreferenceService.homeBalanceModeNotifier.addListener(_onHomeModeChanged);
    CurrencyService.currencyNotifier.addListener(_onCurrencyChanged);

    _loadUser();

    // Listen to shared transactions repository stream, check onboarding/tracking prompts
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startListening();
      CommitService.refreshInterruptedAndPendingState();
      _checkAndPromptCountrySelection();
      _checkAndPromptAutoTracking();
      _startAutoCycleTimer();
    });
  }

  void _startAutoCycleTimer() {
    _autoCycleTimer?.cancel();
    if (_userInteractedWithMode) return;
    _autoCycleTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (!mounted || _userInteractedWithMode) {
        timer.cancel();
        return;
      }
      if (_balancePageController.hasClients &&
          _balancePageController.positions.length == 1 &&
          _balancePageController.position.haveDimensions) {
        final double currentP = _balancePageController.page ??
            (_kBalanceLoopBase + _balanceViewMode).toDouble();
        _onToggleModeIndex(currentP.round() + 1, isUserAction: false);
      }
    });
  }

  void _stopAutoCycle() {
    if (!_userInteractedWithMode) {
      _userInteractedWithMode = true;
      _autoCycleTimer?.cancel();
      _autoCycleTimer = null;
    }
  }

  void _onDebtPreferenceChanged() {
    if (!mounted) return;
    final newVal = PreferenceService.includeDebtsInHome;
    if (_includeDebtsInBalance != newVal) {
      setState(() {
        _includeDebtsInBalance = newVal;
      });
      if (_transactions.isNotEmpty) {
        _recalculateTotals(_transactions);
      }
    }
  }

  void _onHomeModeChanged() {
    if (!mounted) return;
    final newMode = PreferenceService.homeBalanceMode;
    if (_balanceViewMode != newMode) {
      _onToggleMode(newMode, isUserAction: false);
    }
  }

  void _onCurrencyChanged() {
    if (!mounted) return;
    // Rebuild to show the new currency symbol in all amount displays.
    setState(() {});
    // Also push the new symbol into the home widget so it updates immediately.
    if (_transactions.isNotEmpty) {
      WidgetService.updateFromTransactions(_transactions);
    }
  }

  @override
  void dispose() {
    _autoCycleTimer?.cancel();
    PreferenceService.includeDebtsInHomeNotifier.removeListener(_onDebtPreferenceChanged);
    PreferenceService.homeBalanceModeNotifier.removeListener(_onHomeModeChanged);
    CurrencyService.currencyNotifier.removeListener(_onCurrencyChanged);
    _txnSubscription?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    _scrollController.dispose();
    _balancePageController.dispose();
    super.dispose();
  }

  void _onToggleModeIndex(int targetIndex, {bool isUserAction = true}) {
    final int mode = (targetIndex % 3 + 3) % 3;
    if (isUserAction) {
      _stopAutoCycle();
      PreferenceService.setHomeBalanceMode(mode);
    }
    if (_balanceViewMode != mode) {
      setState(() => _balanceViewMode = mode);
    }
    if (_balancePageController.hasClients &&
        _balancePageController.positions.length == 1 &&
        _balancePageController.position.haveDimensions) {
      _balancePageController.animateToPage(
        targetIndex,
        duration: Duration(milliseconds: isUserAction ? 260 : 450),
        curve: Curves.easeOutCubic,
      ).then((_) {
        if (mounted && isUserAction) {
          HapticFeedback.mediumImpact();
        }
      });
    }
  }

  void _onToggleMode(int mode, {bool isUserAction = true}) {
    final double currentP = (_balancePageController.hasClients &&
            _balancePageController.positions.length == 1 &&
            _balancePageController.position.haveDimensions)
        ? (_balancePageController.page ??
            (_kBalanceLoopBase + _balanceViewMode).toDouble())
        : (_kBalanceLoopBase + _balanceViewMode).toDouble();
    final int current = currentP.round();
    final int currentMode = (current % 3 + 3) % 3;
    int diff = mode - currentMode;
    if (diff > 1) diff -= 3;
    if (diff < -1) diff += 3;
    _onToggleModeIndex(current + diff, isUserAction: isUserAction);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      _loadUser();
      _checkAccessGrantedAfterReturn();
      if (!_userInteractedWithMode) {
        _startAutoCycleTimer();
      }
    } else if (state == AppLifecycleState.paused) {
      _autoCycleTimer?.cancel();
    }
  }

  void _startListening() {
    try {
      if (_txnSubscription != null) {
        return;
      }
      final stream = widget.transactionsStreamForTesting ??
          FirestoreService.instance.getTransactionsStream();
      _txnSubscription = stream.listen(
        (transactions) {
          if (!mounted) return;

          _transactions = transactions;
          _recalculateTotals(
            transactions,
            alreadyDeduped: widget.transactionsStreamForTesting == null,
            markLoaded: true,
          );
        },
        onError: (e) {
          debugPrint('❌ HOME: Error listening to transactions: $e');
          if (mounted) setState(() => _isLoading = false);
        },
        onDone: () {
          if (mounted && _isLoading) setState(() => _isLoading = false);
        },
      );
    } catch (e) {
      debugPrint('❌ HOME: Error starting listener: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _recalculateTotals(
    List<TransactionModel> transactions, {
    bool alreadyDeduped = false,
    bool markLoaded = false,
  }) {
    final now = AppClock.now();
    double monthIncome = 0;
    double monthExpense = 0;

    // Repository emissions are already deduplicated; only deduplicate test/ad-hoc streams.
    final deduped = alreadyDeduped
        ? transactions
        : TransactionModel.deduplicate(transactions);

    // Debt preference filter
    final base = _includeDebtsInBalance
        ? deduped
        : deduped
            .where((txn) => txn.category != 'Lending' && txn.category != 'Borrowing')
            .toList(growable: false);

    // Month totals for Hero header
    for (final txn in base) {
      if (txn.date.year == now.year && txn.date.month == now.month) {
        if (txn.type == 'income') {
          monthIncome += txn.amount;
        } else {
          monthExpense += txn.amount;
        }
      }
    }

    // Pre-filter by type for instant tab switching
    final incomeTxns = base
        .where((txn) => txn.type.toLowerCase().trim() == 'income')
        .toList(growable: false);
    final expenseTxns = base
        .where((txn) => txn.type.toLowerCase().trim() == 'expense')
        .toList(growable: false);

    // Cap display count on HomeScreen at 30 items for smooth 120fps performance
    const int homeMaxCount = 30;
    final cappedAll = base.length > homeMaxCount ? base.sublist(0, homeMaxCount) : base;
    final cappedIncome = incomeTxns.length > homeMaxCount ? incomeTxns.sublist(0, homeMaxCount) : incomeTxns;
    final cappedExpense = expenseTxns.length > homeMaxCount ? expenseTxns.sublist(0, homeMaxCount) : expenseTxns;

    final groupedAll = HomeScreen.groupTransactionsByDate(cappedAll);
    final groupedIncome = HomeScreen.groupTransactionsByDate(cappedIncome);
    final groupedExpense = HomeScreen.groupTransactionsByDate(cappedExpense);

    setState(() {
      if (markLoaded) {
        _isLoading = false;
      }
      _income = monthIncome;
      _expenses = monthExpense;
      _totalBalance = monthIncome - monthExpense;
      _cachedDisplayAll = cappedAll;
      _cachedDisplayIncome = cappedIncome;
      _cachedDisplayExpense = cappedExpense;
      _cachedGroupedAll = groupedAll;
      _cachedGroupedIncome = groupedIncome;
      _cachedGroupedExpense = groupedExpense;
    });

    // Update Home Screen Widget only when using an injected custom test stream;
    // the shared TransactionRepository already updates the widget once per change.
    if (!alreadyDeduped) {
      WidgetService.updateFromTransactions(transactions);
    }
  }

  Future<void> refreshData() async {
    await _loadUser();
    // 1. Immediately render with latest optimistic cache from FirestoreService
    if (FirestoreService.cachedTransactions.isNotEmpty) {
      _transactions = FirestoreService.cachedTransactions;
      _recalculateTotals(_transactions);
    } else if (_transactions.isNotEmpty) {
      _recalculateTotals(_transactions);
    }
    // 2. Sync native queue & flush pending writes cleanly (0 extra server collection reads)
    try {
      await AppInitHelper.syncNow();
      await FirestoreService.instance.waitForPendingWrites(
        timeout: const Duration(seconds: 3),
      );
      final fresh = await FirestoreService.instance.getAllTransactions();
      if (fresh.isNotEmpty && mounted) {
        _transactions = fresh;
        _recalculateTotals(fresh);
      }
    } catch (_) {}
    _startListening();
  }

  Future<void> _resumeInterruptedImport() async {
    final l10n = context.l10n;
    try {
      final result = await CommitService.resumeInterruptedImport(
        chunkSize: ImportLimitsService.instance.config.commitChunkSize,
        chunkDelayMs: ImportLimitsService.instance.config.chunkDelayMs,
      );
      if (!mounted) return;
      if (result.rowsCommitted > 0) {
        AppSnackbar.showSuccess(
          context,
          l10n.csv_import_success_message(result.rowsCommitted),
        );
      }
    } catch (e) {
      if (!mounted) return;
      AppSnackbar.showError(context, l10n.csv_import_err_prefix(e.toString()));
    }
  }

  Future<void> _undoInterruptedImport() async {
    final l10n = context.l10n;
    final snap = CommitService.interruptedImportNotifier.value;
    if (snap == null) return;
    try {
      final res = await CommitService.undoBatch(snap.batchId);
      if (!mounted) return;
      if (res.isPartial) {
        AppSnackbar.showInfo(
          context,
          l10n.csv_import_undo_partial(
            res.deletedCount,
            res.failedRemainingCount,
          ),
        );
      } else {
        AppSnackbar.showSuccess(
          context,
          l10n.csv_import_undo_success(res.deletedCount),
        );
      }
    } catch (e) {
      if (!mounted) return;
      AppSnackbar.showError(
        context,
        l10n.settings_undo_import_failed(e.toString()),
      );
    }
  }

  Future<void> _loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    User? user;
    try {
      user = FirebaseAuth.instance.currentUser;
    } catch (_) {}

    final savedName = prefs.getString('name')?.trim() ?? '';
    final email = user?.email ?? prefs.getString('email')?.trim() ?? '';
    final savedIncludeDebts = PreferenceService.includeDebtsInHome;

    String displayName = savedName;
    if (displayName.isEmpty && user?.displayName != null) {
      displayName = user!.displayName!;
    }
    if (displayName.isEmpty && email.isNotEmpty) {
      displayName = email.contains('@') ? email.split('@').first : email;
      if (displayName.isNotEmpty) {
        displayName = displayName[0].toUpperCase() + displayName.substring(1);
      }
    }
    if (displayName.isEmpty) displayName = 'Guest';

    if (mounted) {
      setState(() {
        _displayName = displayName;
        _includeDebtsInBalance = savedIncludeDebts;
      });
      if (_transactions.isNotEmpty) {
        _recalculateTotals(_transactions);
      }
    }
  }

  String _greeting(BuildContext context) {
    final hour = AppClock.now().hour;
    if (hour < 12) return context.l10n.home_greeting_morning;
    if (hour < 17) return context.l10n.home_greeting_afternoon;
    return context.l10n.home_greeting_evening;
  }

  String _formatTime(DateTime d, BuildContext context) {
    return AppDateFormat.toLatinDigits(
      DateFormat.jm(Localizations.localeOf(context).languageCode).format(d),
    );
  }

  String _getDateHeader(DateTime date, BuildContext context) {
    final now = AppClock.now();
    final today = DateTime(now.year, now.month, now.day);
    final txnDay = DateTime(date.year, date.month, date.day);
    final diff = today.difference(txnDay).inDays;

    if (diff == 0) return context.l10n.date_today;
    if (diff == 1) return context.l10n.date_yesterday;
    final locale = Localizations.localeOf(context).languageCode;
    if (diff < 7) {
      return DateFormat.E(locale).format(date);
    }
    return AppDateFormat.toLatinDigits(DateFormat.MMMd(locale).format(date));
  }

  @override
  bool get wantKeepAlive => true;

  Future<void> _checkAndPromptCountrySelection() async {
    try {
      if (CurrencyService.hasExplicitlySelectedCountry) return;
      final prefs = await SharedPreferences.getInstance();
      final alreadyPrompted =
          prefs.getBool('prompted_country_selection_popup') ?? false;
      if (alreadyPrompted) return;

      if (!mounted) return;
      // Gentle delay so home screen mounts and finishes rendering
      await Future.delayed(const Duration(milliseconds: 650));
      if (!mounted) return;

      await prefs.setBool('prompted_country_selection_popup', true);
      if (!mounted) return;
      await CurrencyPickerSheet.show(context, isExistingUserPrompt: true);
    } catch (e) {
      debugPrint('⚠️ Error prompting country selection for existing user: $e');
    }
  }

  Future<void> _checkAndPromptAutoTracking() async {
    if (!NotificationService.isSupportedPlatform) return;

    try {
      final isGranted = await NotificationService.isNotificationAccessGranted();
      if (isGranted) return; // Already enabled

      final prefs = await SharedPreferences.getInstance();
      final hasPrompted = prefs.getBool('prompted_auto_tracking_popup') ?? false;
      if (hasPrompted) return; // User already chose earlier

      if (!mounted) return;

      // Gentle delay so home screen finishes loading and animating in
      await Future.delayed(const Duration(milliseconds: 650));
      if (!mounted) return;

      _showAutoTrackingPromptSheet();
    } catch (e) {
      debugPrint('⚠️ Error checking auto tracking status: $e');
    }
  }

  Future<void> _checkAccessGrantedAfterReturn() async {
    // Only verify and notify if user just explicitly tapped 'Turn On'
    if (!NotificationService.awaitingPermissionReturn) return;
    NotificationService.awaitingPermissionReturn = false;

    try {
      final isGranted = await NotificationService.isNotificationAccessGranted();
      if (isGranted && mounted) {
        await NotificationService.setAutoDetectionEnabled(true);
        if (!mounted) return;
        AppSnackbar.showSuccess(
          context,
          context.l10n.home_prompt_active_snackbar,
        );
      }
    } catch (e) {
      debugPrint('⚠️ Error checking access after return: $e');
    }
  }

  void _showAutoTrackingPromptSheet() {
    final isDark = AppColors.isDark(context);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final screenHeight = MediaQuery.of(ctx).size.height;
        final isShortScreen = screenHeight < 720;

        return ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: screenHeight * 0.90,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.cardOf(context),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.5 : 0.15),
                  blurRadius: 30,
                  offset: const Offset(0, -8),
                ),
              ],
            ),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                20,
                12,
                20,
                MediaQuery.of(ctx).padding.bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Drag handle
                  Center(
                    child: Container(
                      width: 40,
                      height: 4.5,
                      decoration: BoxDecoration(
                        color: AppColors.borderOf(context),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  SizedBox(height: isShortScreen ? 14 : 20),

                  // Glowing Icon Badge
                  Container(
                    width: isShortScreen ? 56 : 68,
                    height: isShortScreen ? 56 : 68,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF69AEA9), Color(0xFF3F8782)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.35),
                          blurRadius: 18,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.auto_awesome_rounded,
                      color: Colors.white,
                      size: isShortScreen ? 28 : 34,
                    ),
                  ),
                  SizedBox(height: isShortScreen ? 12 : 18),

                  // Title
                  Text(
                    ctx.l10n.home_prompt_title,
                    style: TextStyle(
                      fontSize: isShortScreen ? 19 : 21,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimaryOf(context),
                      letterSpacing: -0.4,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),

                  // Description
                  Text(
                    ctx.l10n.home_prompt_desc,
                    style: TextStyle(
                      fontSize: isShortScreen ? 12.5 : 13.5,
                      height: 1.4,
                      color: AppColors.textSecondaryOf(context),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: isShortScreen ? 14 : 20),

                  // Benefits Card
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceOf(context),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.borderOf(context).withValues(alpha: 0.6),
                      ),
                    ),
                    child: Column(
                      children: [
                        _buildPromptFeatureRow(
                          context,
                          icon: Icons.flash_on_rounded,
                          iconColor: const Color(0xFFFFB300),
                          title: ctx.l10n.home_prompt_f1_title,
                          desc: ctx.l10n.home_prompt_f1_desc,
                        ),
                        const SizedBox(height: 10),
                        _buildPromptFeatureRow(
                          context,
                          icon: Icons.security_rounded,
                          iconColor: const Color(0xFF4CAF50),
                          title: ctx.l10n.home_prompt_f2_title,
                          desc: ctx.l10n.home_prompt_f2_desc,
                        ),
                        const SizedBox(height: 10),
                        _buildPromptFeatureRow(
                          context,
                          icon: Icons.tune_rounded,
                          iconColor: const Color(0xFF2196F3),
                          title: ctx.l10n.home_prompt_f3_title,
                          desc: ctx.l10n.home_prompt_f3_desc,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: isShortScreen ? 16 : 22),

                  // Turn On Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () async {
                        HapticFeedback.mediumImpact();
                        Navigator.pop(ctx);
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.setBool('prompted_auto_tracking_popup', true);
                        await NotificationService.setAutoDetectionEnabled(true);
                        await NotificationHelper.requestNotificationPermission();
                        NotificationService.awaitingPermissionReturn = true;
                        await NotificationService.requestNotificationAccess();

                        if (!mounted) return;
                        AppSnackbar.showInfo(
                          context,
                          context.l10n.home_prompt_enable_snackbar,
                          duration: const Duration(seconds: 4),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        elevation: 3,
                        shadowColor: AppColors.primary.withValues(alpha: 0.4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.bolt_rounded, size: 22),
                          const SizedBox(width: 8),
                          Flexible(
                            child: FittedBox( // fit-ok: bounded layout scale
                              fit: BoxFit.scaleDown,
                              child: Text(
                                ctx.l10n.home_prompt_btn_turn_on,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Maybe Later Button
                  SizedBox(
                    width: double.infinity,
                    height: 42,
                    child: TextButton(
                      onPressed: () async {
                        HapticFeedback.lightImpact();
                        Navigator.pop(ctx);
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.setBool('prompted_auto_tracking_popup', true);
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.textSecondaryOf(context),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        ctx.l10n.home_prompt_btn_maybe_later,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPromptFeatureRow(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required String desc,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: iconColor, size: 16),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimaryOf(context),
                ),
              ),
              const SizedBox(height: 1),
              Text(
                desc,
                style: TextStyle(
                  fontSize: 11.5,
                  color: AppColors.textSecondaryOf(context),
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showSettings() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => SettingsModal(
        onDataCleared: () => refreshData(),
      ),
    );
  }

  Future<void> _showAddTransactionSheet() async {
    final result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final screenHeight = MediaQuery.sizeOf(ctx).height;
        final heightFactor = screenHeight < 680 ? 0.95 : 0.92;
        return FractionallySizedBox(
          heightFactor: heightFactor,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
                child: Material(
                  color: AppColors.backgroundOf(context),
                  child: const AddTransactionScreen(),
                ),
              ),
            ),
          ),
        );
      },
    );

    if (result == true) {
      refreshData();
    }
  }


  @override
  Widget build(BuildContext context) {
    super.build(context);

    // Instant O(1) lookup of pre-cached filtered & grouped transactions
    final displayTransactions = _balanceViewMode == 1
        ? _cachedDisplayIncome
        : (_balanceViewMode == 2 ? _cachedDisplayExpense : _cachedDisplayAll);

    final grouped = _balanceViewMode == 1
        ? _cachedGroupedIncome
        : (_balanceViewMode == 2 ? _cachedGroupedExpense : _cachedGroupedAll);

    final mq = MediaQuery.of(context);
    final screenW = mq.size.width;
    final topPadding = mq.padding.top;
    final double s = (screenW / 390.0).clamp(0.85, 1.25);
    final double headerBtnSize = (44 * s).clamp(40.0, 48.0);
    final topHeaderColor = AppColors.isDark(context)
        ? const Color(0xFF0F2624)
        : const Color(0xFF0F3632);

    return Scaffold(
      backgroundColor: AppColors.backgroundOf(context),
      body: Stack(
        children: [
          // Dynamic overscroll header backdrop: ONLY visible when pulling down past top
          Positioned( // rtl-ok: symmetric full-width
            top: 0,
            left: 0,
            right: 0,
            child: AnimatedBuilder(
              animation: _scrollController,
              builder: (context, _) {
                final offset =
                    _scrollController.hasClients ? _scrollController.offset : 0.0;
                final overscroll = offset < 0 ? -offset : 0.0;
                if (overscroll <= 0) return const SizedBox.shrink();
                return Container(
                  height: topPadding + overscroll + 40,
                  color: topHeaderColor,
                );
              },
            ),
          ),
          NotificationListener<ScrollUpdateNotification>(
            onNotification: (notification) {
              if (notification.dragDetails != null) {
                _stopAutoCycle();
              }
              return false;
            },
            child: CustomScrollView(
              controller: _scrollController,
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
            slivers: [
              // ── Dynamic Pull-To-Refresh with Coin & Matching Accent ──
              BuddyRefreshControl(
                onRefresh: refreshData,
                backgroundColor: topHeaderColor,
                topPadding: topPadding,
              ),

              // ── Seamless Unified Hero Header & Swipe Indicator (Swipable Top Portion) ──
              SliverToBoxAdapter(
                child: RepaintBoundary(
                  child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onHorizontalDragStart: (details) {
                    _stopAutoCycle();
                    _headerDragAccumX = 0;
                    _headerDragStartPage = (_balancePageController.hasClients &&
                            _balancePageController.positions.length == 1 &&
                            _balancePageController.position.haveDimensions)
                        ? (_balancePageController.page ??
                            (_kBalanceLoopBase + _balanceViewMode).toDouble())
                        : (_kBalanceLoopBase + _balanceViewMode).toDouble();
                    _lastHeaderHapticIndex =
                        (_headerDragStartPage.round() % 3 + 3) % 3;
                    HapticFeedback.lightImpact();
                  },
                  onHorizontalDragUpdate: (details) {
                    final direction = Directionality.of(context);
                    final double logicalDx =
                        RtlGestureHelper.contentSwipeDeltaToPageDelta(
                      details.delta.dx,
                      direction,
                    );
                    _headerDragAccumX += logicalDx;
                    final double w = (_balancePageController.hasClients &&
                            _balancePageController.positions.length == 1 &&
                            _balancePageController.position.haveDimensions)
                        ? _balancePageController.position.viewportDimension
                        : MediaQuery.of(context).size.width;
                    final double deltaPages =
                        _headerDragAccumX / (w > 0 ? w : 300.0);
                    final double newPage = _headerDragStartPage + deltaPages;
                    if (_balancePageController.hasClients &&
                        _balancePageController.positions.length == 1 &&
                        _balancePageController.position.haveDimensions) {
                      _balancePageController.position.jumpTo(newPage * w);
                    }
                    final int nearest = (newPage.round() % 3 + 3) % 3;
                    if (nearest != _lastHeaderHapticIndex) {
                      _lastHeaderHapticIndex = nearest;
                      HapticFeedback.lightImpact();
                    }
                  },
                  onHorizontalDragEnd: (details) {
                    final direction = Directionality.of(context);
                    final double rawV = details.primaryVelocity ?? 0;
                    final double velocity =
                        RtlGestureHelper.contentSwipeVelocity(
                      rawV,
                      direction,
                    );
                    final double currentP = (_balancePageController.hasClients &&
                            _balancePageController.positions.length == 1 &&
                            _balancePageController.position.haveDimensions)
                        ? (_balancePageController.page ??
                            (_kBalanceLoopBase + _balanceViewMode).toDouble())
                        : (_kBalanceLoopBase + _balanceViewMode).toDouble();
                    final int target = RtlGestureHelper.resolveTargetPage(
                      currentPage: currentP,
                      velocity: velocity,
                    );
                    _onToggleModeIndex(target);
                  },
                  onHorizontalDragCancel: () {
                    final double currentP = (_balancePageController.hasClients &&
                            _balancePageController.positions.length == 1 &&
                            _balancePageController.position.haveDimensions)
                        ? (_balancePageController.page ??
                            (_kBalanceLoopBase + _balanceViewMode).toDouble())
                        : (_kBalanceLoopBase + _balanceViewMode).toDouble();
                    _onToggleModeIndex(currentP.round());
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: AppColors.isDark(context)
                        ? const [
                            Color(0xFF0F2624), // Deep spruce/emerald
                            Color(0xFF163E3B), // Signature deep teal
                            Color(0xFF1E5D57), // Teal glow
                          ]
                        : const [
                            Color(0xFF0F3632), // Signature dark emerald
                            Color(0xFF1E5D57), // Signature primary teal
                            Color(0xFF2C7A72), // Radiant teal highlight
                          ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular((32 * s).clamp(26.0, 38.0)),
                    bottomRight: Radius.circular((32 * s).clamp(26.0, 38.0)),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF0F3632).withValues(alpha: 0.28),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    (20 * s).clamp(16.0, 24.0),
                    topPadding + (10 * s).clamp(6.0, 14.0),
                    (20 * s).clamp(16.0, 24.0),
                    (18 * s).clamp(14.0, 22.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // ─── Top row: Avatar (Left) | Symmetric Settings Button (Right) ───
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Left: Avatar + Clean Greeting & Name
                          (MediaQuery.textScalerOf(context).scale(1.0) > 1.05)
                              ? Expanded(
                                  child: Row(
                                    children: [
                                      GestureDetector(
                                        onTap: () => context
                                            .findAncestorStateOfType<BottomNavbarScreenState>()
                                            ?.switchTab(3),
                                        child: _buildProfileAvatar(headerBtnSize, s),
                                      ),
                                      SizedBox(width: (12 * s).clamp(8.0, 14.0)),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              _greeting(context),
                                              style: TextStyle(
                                                fontSize: (12.5 * s).clamp(11.0, 14.0),
                                                fontWeight: FontWeight.w500,
                                                color: Colors.white.withValues(alpha: 0.78),
                                                letterSpacing: 0.3,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              (_displayName.isEmpty || _displayName == 'Guest')
                                                  ? context.l10n.auth_guest
                                                  : _displayName,
                                              style: TextStyle(
                                                fontSize: (18 * s).clamp(15.0, 22.0),
                                                fontWeight: FontWeight.w800,
                                                color: Colors.white,
                                                letterSpacing: -0.3,
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis, // ellipsis-ok: user data
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : Row(
                                  children: [
                                    GestureDetector(
                                      onTap: () => context
                                          .findAncestorStateOfType<BottomNavbarScreenState>()
                                          ?.switchTab(3),
                                      child: _buildProfileAvatar(headerBtnSize, s),
                                    ),
                                    SizedBox(width: (12 * s).clamp(8.0, 14.0)),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          _greeting(context),
                                          style: TextStyle(
                                            fontSize: (12.5 * s).clamp(11.0, 14.0),
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white.withValues(alpha: 0.78),
                                            letterSpacing: 0.3,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          (_displayName.isEmpty || _displayName == 'Guest')
                                              ? context.l10n.auth_guest
                                              : _displayName,
                                          style: TextStyle(
                                            fontSize: (18 * s).clamp(15.0, 22.0),
                                            fontWeight: FontWeight.w800,
                                            color: Colors.white,
                                            letterSpacing: -0.3,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis, // ellipsis-ok: user data
                                        ),
                                      ],
                                    ),
                                  ],
                                ),

                          // Right: Symmetric Round Settings Button (Actual Settings Icon)
                          GestureDetector(
                            onTap: () {
                              HapticFeedback.lightImpact();
                              _showSettings();
                            },
                            child: Container(
                              width: headerBtnSize,
                              height: headerBtnSize,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withValues(alpha: 0.14),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.28),
                                  width: 1.2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.12),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.settings_rounded,
                                  size: (22 * s).clamp(20.0, 24.0),
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: (18 * s).clamp(14.0, 24.0)),

                      // ─── Center Hero: Balance Label (Dynamic with real-time scrub & cross-fade) ───
                      SizedBox(
                        height: (20 * s).clamp(18.0, 24.0),
                        child: AnimatedBuilder(
                          animation: _balancePageController,
                          builder: (context, _) {
                            final double currentPage = (_balancePageController.hasClients &&
                                    _balancePageController.positions.length == 1 &&
                                    _balancePageController.position.haveDimensions)
                                ? (_balancePageController.page ?? _balanceViewMode.toDouble())
                                : _balanceViewMode.toDouble();

                            return Stack(
                              alignment: Alignment.center,
                              children: [
                                _buildHeroLabel(0, context.l10n.home_balance_label, currentPage, s),
                                _buildHeroLabel(1, context.l10n.home_monthly_income_label, currentPage, s),
                                _buildHeroLabel(2, context.l10n.home_monthly_expenses_label, currentPage, s),
                              ],
                            );
                          },
                        ),
                      ),

                      SizedBox(height: (6 * s).clamp(4.0, 8.0)),

                      // ─── Swipable Large Amount (Controlled seamlessly via top-level drag) ───
                      SizedBox(
                        height: (52 * s).clamp(44.0, 62.0),
                        child: PageView.builder(
                          controller: _balancePageController,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, i) {
                            final mode = (i % 3 + 3) % 3;
                            if (mode == 0) {
                              // Net Balance Page
                              return Center(
                                child: Directionality(
                                  textDirection: TextDirection.ltr,
                                  child: Text(
                                    FormatUtils.formatCurrency(_totalBalance, compact: false),
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: _totalBalance >= 0
                                          ? Colors.white
                                          : Colors.red.shade300,
                                      fontSize: (38 * s).clamp(30.0, 46.0),
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: -1.0,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis, // ellipsis-ok: numeric amount
                                  ),
                                ),
                              );
                            } else if (mode == 1) {
                              // Income Page
                              return Center(
                                child: Directionality(
                                  textDirection: TextDirection.ltr,
                                  child: Text(
                                    '+${FormatUtils.formatCurrency(_income, compact: false)}',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: const Color(0xFF69F0AE),
                                      fontSize: (38 * s).clamp(30.0, 46.0),
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: -1.0,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis, // ellipsis-ok: numeric amount
                                  ),
                                ),
                              );
                            } else {
                              // Expense Page
                              return Center(
                                child: Directionality(
                                  textDirection: TextDirection.ltr,
                                  child: Text(
                                    '-${FormatUtils.formatCurrency(_expenses, compact: false)}',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: const Color(0xFFFF8A80),
                                      fontSize: (38 * s).clamp(30.0, 46.0),
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: -1.0,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis, // ellipsis-ok: numeric amount
                                  ),
                                ),
                              );
                            }
                          },
                        ),
                      ),

                      SizedBox(height: (8 * s).clamp(6.0, 12.0)),

                      // ─── Centered Trend Capsule (Matching Reference Mockup & Cross-fading) ───
                      AnimatedBuilder(
                        animation: _balancePageController,
                        builder: (context, _) {
                          final double currentPage = (_balancePageController.hasClients &&
                                  _balancePageController.positions.length == 1 &&
                                  _balancePageController.position.haveDimensions)
                              ? (_balancePageController.page ?? _balanceViewMode.toDouble())
                              : _balanceViewMode.toDouble();

                          return FittedBox( // fit-ok: bounded layout scale
                            fit: BoxFit.scaleDown,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: (14 * s).clamp(11.0, 18.0),
                                vertical: (6 * s).clamp(4.5, 7.5),
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.22),
                                  width: 1.0,
                                ),
                              ),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  _buildMiniBadge(
                                    0,
                                    Icons.north_east_rounded,
                                    _totalBalance >= 0
                                        ? context.l10n.home_badge_net_available
                                        : context.l10n.home_badge_deficit,
                                    Colors.white,
                                    currentPage,
                                    s,
                                  ),
                                  _buildMiniBadge(
                                    1,
                                    Icons.arrow_upward_rounded,
                                    context.l10n.home_badge_received,
                                    const Color(0xFF69F0AE),
                                    currentPage,
                                    s,
                                  ),
                                  _buildMiniBadge(
                                    2,
                                    Icons.arrow_downward_rounded,
                                    context.l10n.home_badge_spent,
                                    const Color(0xFFFF8A80),
                                    currentPage,
                                    s,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),

                      if (!_includeDebtsInBalance) ...[
                        SizedBox(height: (10 * s).clamp(6.0, 14.0)),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.20),
                              width: 0.8,
                            ),
                          ),
                          child: Text(
                            context.l10n.home_badge_debts_excluded,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],

                      SizedBox(height: (14 * s).clamp(10.0, 18.0)),

                      // ─── Seamless Switcher: Attached cleanly at bottom of hero header ───
                      _buildSegmentedToggleBar(s),
                    ],
                  ),
                ),
              ),

              // ── Glassy Swipe Indicator: Positioned cleanly outside the top hero container ──
              Padding(
                padding: EdgeInsets.only(
                  top: (12 * s).clamp(10.0, 16.0),
                  bottom: (2 * s).clamp(0.0, 4.0),
                ),
                child: _buildSwipeIndicator(s),
              ),
            ],
          ),
        ),
      ),
    ),
              SliverToBoxAdapter(
                child: SyncStatusBanner(),
              ),
              SliverToBoxAdapter(
                child: InterruptedImportBanner(
                  onContinue: _resumeInterruptedImport,
                  onUndo: _undoInterruptedImport,
                  onKeep: CommitService.keepPartialInterruptedImport,
                ),
              ),
              // ── Recent Transactions Header (Immediately below hero card) ──
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    (20 * s).clamp(16.0, 26.0),
                    (20 * s).clamp(16.0, 26.0),
                    (20 * s).clamp(16.0, 26.0),
                    (10 * s).clamp(6.0, 14.0),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        fit: FlexFit.loose,
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 320),
                          transitionBuilder: (child, anim) => FadeTransition(
                            opacity: anim,
                            child: SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0, 0.25),
                                end: Offset.zero,
                              ).animate(CurvedAnimation(
                                parent: anim,
                                curve: Curves.easeOutCubic,
                              )),
                              child: child,
                            ),
                          ),
                          child: Text(
                            _balanceViewMode == 1
                                ? context.l10n.home_header_recent_income
                                : (_balanceViewMode == 2
                                    ? context.l10n.home_header_recent_expenses
                                    : context.l10n.home_header_recent_transactions),
                            key: ValueKey<int>(_balanceViewMode),
                            style: TextStyle(
                              fontSize: (17 * s).clamp(15.0, 19.0),
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimaryOf(context),
                              letterSpacing: -0.3,
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          HapticFeedback.lightImpact();
                          final seeAllType = _balanceViewMode == 1
                              ? 'Income'
                              : (_balanceViewMode == 2 ? 'Expense' : 'All');
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  FilteredTransactionsScreen(type: seeAllType),
                            ),
                          ).then((_) => refreshData());
                        },
                        behavior: HitTestBehavior.opaque,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: (11 * s).clamp(9.0, 15.0),
                            vertical: (5 * s).clamp(4.0, 7.0),
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.isDark(context)
                                ? Colors.white.withValues(alpha: 0.08)
                                : const Color(0xFF0F3632).withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: AppColors.isDark(context)
                                  ? Colors.white.withValues(alpha: 0.20)
                                  : const Color(0xFF0F3632).withValues(alpha: 0.18),
                              width: 1.0,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.history_rounded,
                                size: (14 * s).clamp(12.0, 16.0),
                                color: AppColors.isDark(context)
                                    ? Colors.white
                                    : const Color(0xFF0F3632),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                context.l10n.home_header_history,
                                style: TextStyle(
                                  color: AppColors.isDark(context)
                                      ? Colors.white
                                      : const Color(0xFF0F3632),
                                  fontSize: (11.5 * s).clamp(10.5, 13.0),
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -0.2,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Transaction List (Smoothly animated into place via AnimatedSwitcher + AnimatedSize)
              if (_isLoading)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.all(40.0),
                      child: BuddyLoadingIndicator(size: 56),
                    ),
                  ),
                )
              else
                SliverToBoxAdapter(
                  child: RepaintBoundary(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      switchInCurve: Curves.easeOut,
                      switchOutCurve: Curves.easeIn,
                      layoutBuilder: (currentChild, previousChildren) {
                        return Stack(
                          alignment: Alignment.topCenter,
                          children: <Widget>[
                            ...previousChildren,
                            if (currentChild != null) currentChild,
                          ],
                        );
                      },
                      transitionBuilder: (child, animation) {
                        return FadeTransition(opacity: animation, child: child);
                      },
                      child: KeyedSubtree(
                        key: ValueKey<int>(_balanceViewMode),
                        child: _buildTransactionListSection(
                          displayTransactions,
                          grouped,
                          context,
                          s,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        ],
      ),
    );
  }

  Widget _buildProfileAvatar(double size, double s) {
    String? photoUrl;
    try {
      photoUrl = FirebaseAuth.instance.currentUser?.photoURL;
    } catch (_) {}
    final hasPhoto = photoUrl != null && photoUrl.trim().isNotEmpty;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: 0.14),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.28),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        image: hasPhoto
            ? DecorationImage(
                image: NetworkImage(photoUrl),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: hasPhoto
          ? null
          : Center(
              child: Text(
                _displayName.isNotEmpty ? _displayName[0].toUpperCase() : 'B',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: (17 * s).clamp(15.0, 20.0),
                ),
              ),
            ),
    );
  }

  Widget _buildSegmentedToggleBar(double s) {
    const double barHeight = 40.0;
    return Container(
      height: barHeight,
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.28),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.14),
          width: 1.0,
        ),
      ),
      padding: const EdgeInsets.all(3.0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double totalWidth = constraints.maxWidth;
          const int itemCount = 3;
          final double segWidth = totalWidth / itemCount;
          const double pillInset = 1.0;
          final double pillWidth = segWidth - (2 * pillInset);

          return AnimatedBuilder(
            animation: _balancePageController,
            builder: (context, _) {
              final double currentPage = _balancePageController.hasClients &&
                      _balancePageController.positions.length == 1 &&
                      _balancePageController.position.haveDimensions
                  ? (_balancePageController.page ?? _balanceViewMode.toDouble())
                  : _balanceViewMode.toDouble();

              final double normalizedPage =
                  (currentPage % 3.0 + 3.0) % 3.0;
              final double leftOffset = (normalizedPage * segWidth + pillInset)
                  .clamp(pillInset, totalWidth - segWidth + pillInset);

              Color c1, c2, borderC, glowC;
              if (normalizedPage <= 1.0) {
                final double t = normalizedPage.clamp(0.0, 1.0);
                c1 = Color.lerp(
                  Colors.white.withValues(alpha: 0.28),
                  AppColors.income.withValues(alpha: 0.38),
                  t,
                )!;
                c2 = Color.lerp(
                  Colors.white.withValues(alpha: 0.15),
                  AppColors.income.withValues(alpha: 0.22),
                  t,
                )!;
                borderC = Color.lerp(
                  Colors.white.withValues(alpha: 0.45),
                  AppColors.income.withValues(alpha: 0.60),
                  t,
                )!;
                glowC = Color.lerp(
                  Colors.white.withValues(alpha: 0.15),
                  AppColors.income.withValues(alpha: 0.25),
                  t,
                )!;
              } else if (normalizedPage <= 2.0) {
                final double t = (normalizedPage - 1.0).clamp(0.0, 1.0);
                c1 = Color.lerp(
                  AppColors.income.withValues(alpha: 0.38),
                  AppColors.expense.withValues(alpha: 0.38),
                  t,
                )!;
                c2 = Color.lerp(
                  AppColors.income.withValues(alpha: 0.22),
                  AppColors.expense.withValues(alpha: 0.22),
                  t,
                )!;
                borderC = Color.lerp(
                  AppColors.income.withValues(alpha: 0.60),
                  AppColors.expense.withValues(alpha: 0.60),
                  t,
                )!;
                glowC = Color.lerp(
                  AppColors.income.withValues(alpha: 0.25),
                  AppColors.expense.withValues(alpha: 0.25),
                  t,
                )!;
              } else {
                final double t = (normalizedPage - 2.0).clamp(0.0, 1.0);
                c1 = Color.lerp(
                  AppColors.expense.withValues(alpha: 0.38),
                  Colors.white.withValues(alpha: 0.28),
                  t,
                )!;
                c2 = Color.lerp(
                  AppColors.expense.withValues(alpha: 0.22),
                  Colors.white.withValues(alpha: 0.15),
                  t,
                )!;
                borderC = Color.lerp(
                  AppColors.expense.withValues(alpha: 0.60),
                  Colors.white.withValues(alpha: 0.45),
                  t,
                )!;
                glowC = Color.lerp(
                  AppColors.expense.withValues(alpha: 0.25),
                  Colors.white.withValues(alpha: 0.15),
                  t,
                )!;
              }

              final pillGradient = LinearGradient(
                colors: [c1, c2],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              );
              final pillBorder = borderC;
              final glowColor = glowC;

              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onHorizontalDragStart: (details) {
                  _stopAutoCycle();
                  _segDragAccumX = 0;
                  _segDragStartPage = currentPage;
                  _lastSegHapticIndex = (currentPage.round() % 3 + 3) % 3;
                  HapticFeedback.lightImpact();
                },
                onHorizontalDragUpdate: (details) {
                  final direction = Directionality.of(context);
                  final double logicalDx =
                      RtlGestureHelper.pillDragDeltaToPageDelta(
                    details.delta.dx,
                    direction,
                  );
                  _segDragAccumX += logicalDx;
                  final double deltaPages = _segDragAccumX / segWidth;
                  final double newPage = _segDragStartPage + deltaPages;
                  if (_balancePageController.hasClients &&
                      _balancePageController.positions.length == 1 &&
                      _balancePageController.position.haveDimensions) {
                    final double w = _balancePageController
                        .position.viewportDimension;
                    _balancePageController.position.jumpTo(newPage * w);
                  }
                  final int nearest = (newPage.round() % 3 + 3) % 3;
                  if (nearest != _lastSegHapticIndex) {
                    _lastSegHapticIndex = nearest;
                    HapticFeedback.lightImpact();
                  }
                },
                onHorizontalDragEnd: (details) {
                  final direction = Directionality.of(context);
                  final double rawV = details.primaryVelocity ?? 0;
                  final double velocity = RtlGestureHelper.pillDragVelocity(
                    rawV,
                    direction,
                  );
                  final double currentP = (_balancePageController.hasClients &&
                          _balancePageController.positions.length == 1 &&
                          _balancePageController.position.haveDimensions)
                      ? (_balancePageController.page ?? currentPage)
                      : currentPage;
                  final int target = RtlGestureHelper.resolveTargetPage(
                    currentPage: currentP,
                    velocity: velocity,
                  );
                  _onToggleModeIndex(target);
                },
                onHorizontalDragCancel: () {
                  final int target = (_balancePageController.hasClients &&
                          _balancePageController.positions.length == 1 &&
                          _balancePageController.position.haveDimensions)
                      ? (_balancePageController.page ?? currentPage).round()
                      : currentPage.round();
                  _onToggleModeIndex(target);
                },
                child: SizedBox(
                  height: barHeight,
                  child: Stack(
                    children: [
                      PositionedDirectional(
                        start: leftOffset,
                        width: pillWidth,
                        top: 1,
                        bottom: 1,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: pillGradient,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: pillBorder,
                              width: 1.1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: glowColor,
                                blurRadius: 10,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: _buildToggleTab(0, context.l10n.home_tab_balance, currentPage, s),
                          ),
                          Expanded(
                            child: _buildToggleTab(1, context.l10n.home_tab_income, currentPage, s),
                          ),
                          Expanded(
                            child: _buildToggleTab(2, context.l10n.home_tab_expense, currentPage, s),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildTransactionListSection(
    List<TransactionModel> displayTransactions,
    Map<DateTime, List<TransactionModel>> grouped,
    BuildContext context,
    double s,
  ) {
    if (displayTransactions.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 48.0),
        child: Center(
          child: GestureDetector(
            onTap: _showAddTransactionSheet,
            behavior: HitTestBehavior.opaque,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _balanceViewMode == 1
                      ? Icons.trending_up_rounded
                      : (_balanceViewMode == 2
                          ? Icons.trending_down_rounded
                          : Icons.receipt_long_rounded),
                  size: 64,
                  color: AppColors.isDark(context)
                      ? AppColors.textMutedOf(context).withValues(alpha: 0.4)
                      : Colors.grey.shade300,
                ),
                const SizedBox(height: 16),
                Text(
                  _balanceViewMode == 1
                      ? context.l10n.home_empty_income_title
                      : (_balanceViewMode == 2
                          ? context.l10n.home_empty_expenses_title
                          : context.l10n.home_empty_transactions_title),
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.textPrimaryOf(context),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _balanceViewMode == 1
                      ? context.l10n.home_empty_income_sub
                      : (_balanceViewMode == 2
                          ? context.l10n.home_empty_expenses_sub
                          : context.l10n.home_empty_transactions_sub),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondaryOf(context),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final children = <Widget>[];
    bool isFirst = true;
    for (final entry in grouped.entries) {
      final header = _getDateHeader(entry.key, context);
      children.add(
        Padding(
          padding: EdgeInsets.only(
            top: isFirst ? 0 : 20,
            bottom: 10,
          ),
          child: Row(
            children: [
              Text(
                header.toUpperCase(),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textSecondaryOf(context),
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Divider(
                  color: AppColors.borderOf(context),
                  thickness: 1,
                ),
              ),
            ],
          ),
        ),
      );
      isFirst = false;

      for (final txn in entry.value) {
        children.add(_buildTransactionTile(txn));
      }
    }

    if (_transactions.length > 30) {
      children.add(
        Padding(
          padding: const EdgeInsets.only(top: 8.0, bottom: 4.0),
          child: Center(
            child: TextButton.icon(
              onPressed: () {
                final seeAllType = _balanceViewMode == 1
                    ? 'Income'
                    : (_balanceViewMode == 2 ? 'Expense' : 'All');
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FilteredTransactionsScreen(type: seeAllType),
                  ),
                ).then((_) => refreshData());
              },
              icon: const Icon(Icons.history_rounded, size: 16),
              label: Text(
                _balanceViewMode == 1
                    ? context.l10n.home_cta_view_all_income
                    : (_balanceViewMode == 2
                        ? context.l10n.home_cta_view_all_expenses
                        : context.l10n.home_cta_view_all_transactions),
              ),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary,
                textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
              ),
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  Widget _buildToggleTab(int index, String label, double currentPage, double s) {
    final double norm = (currentPage % 3.0 + 3.0) % 3.0;
    double diff = (norm - index).abs();
    if (diff > 1.5) diff = 3.0 - diff;
    final double dist = diff.clamp(0.0, 1.0);
    final double activeFactor = (1.0 - dist).clamp(0.0, 1.0);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _onToggleMode(index),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: Color.lerp(
              Colors.white.withValues(alpha: 0.60),
              Colors.white,
              activeFactor,
            ),
            fontSize: (12.5 * s).clamp(11.0, 14.0),
            fontWeight: FontWeight.w700,
            letterSpacing: -0.2,
          ),
        ),
      ),
    );
  }

  Widget _buildHeroLabel(int index, String text, double currentPage, double s) {
    final double norm = (currentPage % 3.0 + 3.0) % 3.0;
    double diff = index - norm;
    if (diff > 1.5) diff -= 3.0;
    if (diff < -1.5) diff += 3.0;
    final double dist = diff.abs();
    final double opacity = (1.0 - dist).clamp(0.0, 1.0);
    if (opacity <= 0.001) return const SizedBox.shrink();

    final double translateX = diff * 16.0;

    return Transform.translate(
      offset: Offset(translateX, 0),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: (14 * s).clamp(13.0, 16.0),
          fontWeight: FontWeight.w600,
          color: Colors.white.withValues(alpha: (0.85 * opacity).clamp(0.0, 1.0)),
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  Widget _buildMiniBadge(
    int index,
    IconData icon,
    String text,
    Color color,
    double currentPage,
    double s,
  ) {
    final double norm = (currentPage % 3.0 + 3.0) % 3.0;
    double diff = index - norm;
    if (diff > 1.5) diff -= 3.0;
    if (diff < -1.5) diff += 3.0;
    final double dist = diff.abs();
    final double opacity = (1.0 - dist).clamp(0.0, 1.0);
    if (opacity <= 0.001) return const SizedBox.shrink();

    final double translateX = diff * 12.0;

    return Transform.translate(
      offset: Offset(translateX, 0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: (13 * s).clamp(11.0, 15.0),
            color: color.withValues(alpha: opacity.clamp(0.0, 1.0)),
          ),
          const SizedBox(width: 5),
          Text(
            text,
            style: TextStyle(
              color: color.withValues(alpha: opacity.clamp(0.0, 1.0)),
              fontSize: (11.5 * s).clamp(10.5, 13.0),
              fontWeight: FontWeight.w700,
              letterSpacing: 0.1,
            ),
            maxLines: 1,
          ),
        ],
      ),
    );
  }

  Widget _buildSwipeIndicator(double s) {
    final isDark = AppColors.isDark(context);
    return AnimatedBuilder(
      animation: _balancePageController,
      builder: (context, _) {
        final double currentPage = _balancePageController.hasClients &&
                _balancePageController.positions.length == 1 &&
                _balancePageController.position.haveDimensions
            ? (_balancePageController.page ?? _balanceViewMode.toDouble())
            : _balanceViewMode.toDouble();

        return Center(
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: (8 * s).clamp(7.0, 11.0),
              vertical: (3.5 * s).clamp(3.0, 5.0),
            ),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.08)
                  : const Color(0xFF0F3632).withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.16)
                    : const Color(0xFF0F3632).withValues(alpha: 0.16),
                width: 0.8,
              ),
              boxShadow: [
                BoxShadow(
                  color: (isDark ? Colors.black : const Color(0xFF0F3632))
                      .withValues(alpha: isDark ? 0.20 : 0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildSwipeDot(0, currentPage, s, isDark),
                SizedBox(width: (4.5 * s).clamp(3.5, 6.0)),
                _buildSwipeDot(1, currentPage, s, isDark),
                SizedBox(width: (4.5 * s).clamp(3.5, 6.0)),
                _buildSwipeDot(2, currentPage, s, isDark),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSwipeDot(int index, double currentPage, double s, bool isDark) {
    final double norm = (currentPage % 3.0 + 3.0) % 3.0;
    double diff = (norm - index).abs();
    if (diff > 1.5) diff = 3.0 - diff;
    final double dist = diff.clamp(0.0, 1.0);
    final double factor = 1.0 - dist;
    final double dotWidth = (5.0 + 11.0 * factor) * s;
    final double dotHeight = (4.5 * s).clamp(4.0, 5.5);

    Color activeColor;
    if (index == 1) {
      activeColor = const Color(0xFF69F0AE);
    } else if (index == 2) {
      activeColor = const Color(0xFFFF8A80);
    } else {
      activeColor = isDark ? Colors.white : const Color(0xFF0F3632);
    }

    final Color inactiveColor = isDark
        ? Colors.white.withValues(alpha: 0.22)
        : const Color(0xFF0F3632).withValues(alpha: 0.22);

    final Color dotColor = Color.lerp(
      inactiveColor,
      activeColor,
      factor,
    )!;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _onToggleMode(index),
      child: Container(
        width: dotWidth.clamp(5.0, 20.0),
        height: dotHeight,
        decoration: BoxDecoration(
          color: dotColor,
          borderRadius: BorderRadius.circular(dotHeight / 2),
          boxShadow: factor > 0.3
              ? [
                  BoxShadow(
                    color: activeColor.withValues(alpha: 0.35 * factor),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ]
              : null,
        ),
      ),
    );
  }



  Widget _buildTransactionTile(TransactionModel txn) {
    final isIncome = txn.type.toLowerCase().trim() == 'income';
    final catColor = AppColors.getCategoryColor(txn.category);
    final isAutoDetected = txn.autoDetected;
    final title = txn.displayTitle;
    final isDark = AppColors.isDark(context);

    final cardBg = isAutoDetected
        ? (isDark ? const Color(0xFF102825) : const Color(0xFFEEF6F5))
        : AppColors.cardOf(context);
    final cardBorder = isAutoDetected
        ? (isDark
            ? const Color(0xFF1E5D57).withValues(alpha: 0.55)
            : const Color(0xFF0F3632).withValues(alpha: 0.25))
        : AppColors.borderOf(context).withValues(alpha: 0.5);
    final cardShadow = isAutoDetected
        ? [
            BoxShadow(
              color: const Color(0xFF0F3632).withValues(alpha: isDark ? 0.25 : 0.08),
              blurRadius: 12,
              offset: const Offset(0, 3),
            ),
          ]
        : AppColors.cardShadowOf(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Container(
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: cardBorder,
            width: isAutoDetected ? 1.2 : 1.0,
          ),
          boxShadow: cardShadow,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () {
                    final displayMap = txn.toDisplayMap();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TransactionDetailScreen(data: displayMap),
                      ),
                    ).then((_) => refreshData());
                  },
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: 18.5, // 4.5px category stripe + 14px padding
                      end: 14.0,
                      top: 12.0,
                      bottom: 12.0,
                    ),
                    child: Row(
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: catColor.withValues(alpha: 0.12),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    IconHelper.getIcon(txn.icon),
                                    color: catColor,
                                    size: 22,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        title,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 14.5,
                                          color: AppColors.textPrimaryOf(context),
                                          letterSpacing: -0.2,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis, // ellipsis-ok: dense transaction-list row
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Flexible(
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                              decoration: BoxDecoration(
                                                color: catColor.withValues(alpha: 0.12),
                                                borderRadius: BorderRadius.circular(6),
                                              ),
                                              child: Text(
                                                localizedCategoryName(context, txn.category),
                                                style: TextStyle(
                                                  color: catColor,
                                                  fontSize: 10.5,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis, // ellipsis-ok: dense transaction-list row
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            _formatTime(txn.date, context),
                                            style: TextStyle(
                                              color: AppColors.textLightOf(context),
                                              fontSize: 11,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Directionality(
                                      textDirection: TextDirection.ltr,
                                      child: Text(
                                        '${isIncome ? '+' : '-'}${FormatUtils.formatCurrency(txn.amount, compact: false)}',
                                        style: TextStyle(
                                          color: isIncome ? AppColors.income : AppColors.expense,
                                          fontWeight: FontWeight.w800,
                                          fontSize: 15.5,
                                          letterSpacing: -0.3,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      localizedTransactionType(context, isIncome ? 'income' : 'expense'),
                                      style: TextStyle(
                                        color: isIncome
                                            ? AppColors.income.withValues(alpha: 0.85)
                                            : AppColors.textLightOf(context),
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Category-specific brand color vertical stripe on the start edge (zero-cost full height layout)
                      PositionedDirectional(
                start: 0,
                top: 0,
                bottom: 0,
                width: 4.5,
                child: ColoredBox(color: catColor),
              ),
              if (isAutoDetected)
                PositionedDirectional(
                  top: 0,
                  start: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: isDark
                            ? const [Color(0xFF163E3B), Color(0xFF2C7A72)]
                            : const [Color(0xFF0F3632), Color(0xFF1E5D57)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: const BorderRadiusDirectional.only(
                        topStart: Radius.circular(16),
                        bottomEnd: Radius.circular(8),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF0F3632).withValues(alpha: 0.25),
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.auto_awesome,
                          size: 9.5,
                          color: Colors.white,
                        ),
                        SizedBox(width: 3),
                        Text(
                          'AI',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
