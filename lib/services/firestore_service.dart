// lib/services/firestore_service.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/transaction.dart';
import '../models/category.dart';
import '../utils/colors.dart';
import '../utils/icon_helper.dart';
import 'csv_import/commit_service.dart';
import 'transaction_repository.dart';
import 'widget_service.dart';

class FirestoreService {
  static final FirestoreService instance = FirestoreService._();
  FirestoreService._();

  FirebaseFirestore get _db => FirebaseFirestore.instance;
  TransactionRepository get _repo => TransactionRepository.instance;

  static bool _persistenceEnabled = false;

  /// Latest cached transactions synchronously available for zero-latency renders.
  static List<TransactionModel> get cachedTransactions =>
      TransactionRepository.instance.cachedTransactions;

  /// Flag to temporarily suppress widget updates during heavy batch CSV imports
  /// so widget IPC isn't hammered chunk by chunk.
  static bool get isBatchImportActive =>
      TransactionRepository.instance.isBatchImportActive;
  static set isBatchImportActive(bool value) =>
      TransactionRepository.instance.isBatchImportActive = value;

  /// Safely resets [isBatchImportActive] if an app resume/crash left it stuck,
  /// without clobbering an actively running in-memory import.
  static void resetBatchImportState() {
    if (!CommitService.isImportInProgress) {
      isBatchImportActive = false;
    }
  }

  /// Enable Firestore offline persistence cleanly (idempotent).
  static Future<void> enableOfflinePersistence() async {
    if (_persistenceEnabled) return;
    try {
      FirebaseFirestore.instance.settings = const Settings(
        persistenceEnabled: true,
        cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
      );
      _persistenceEnabled = true;
      debugPrint('✅ FIRESTORE: Offline persistence enabled');
    } catch (e) {
      debugPrint('⚠️ FIRESTORE: Persistence error (non-fatal): $e');
    }
  }

  String? get _uid {
    if (_repo.hasUidOverride) {
      return _repo.resolveUid(null);
    }
    try {
      return _repo.resolveUid(FirebaseAuth.instance.currentUser?.uid);
    } catch (_) {
      return _repo.resolveUid(null);
    }
  }

  String _requireUid() {
    final uid = _uid;
    if (uid == null || uid.isEmpty) {
      throw Exception('User not authenticated');
    }
    return uid;
  }

  CollectionReference<Map<String, dynamic>> get _txnCol =>
      _db.collection('users').doc(_requireUid()).collection('transactions');

  CollectionReference<Map<String, dynamic>> get _catCol =>
      _db.collection('users').doc(_requireUid()).collection('categories');

  /// Starts the single long-lived transaction & category listeners for the signed-in user.
  void ensureListenersStarted([String? explicitUid]) {
    final uid = explicitUid ?? _uid;
    if (uid == null || uid.isEmpty) return;
    _repo.ensureListenersStarted(uid);
  }

  Future<void> reset() async {
    await _repo.reset();
  }

  Future<bool> waitForPendingWrites({
    Duration timeout = const Duration(seconds: 5),
  }) =>
      _repo.waitForPendingWrites(timeout: timeout);

  // =========================================================================
  // TRANSACTIONS
  // =========================================================================

  /// Add transaction via shared repository (optimistic local update + durable persistence).
  Future<String> addTransaction(TransactionModel transaction) async {
    final uid = _requireUid();
    return _repo.addTransaction(uid, transaction);
  }

  /// Batch-adds multiple transactions in <=400-op batches without per-doc queries.
  Future<({List<String> writtenIds, FirestoreBatchWriteStatus status})>
      addAutoDetectedTransactionsBatch(List<TransactionModel> txns) async {
    final uid = _requireUid();
    return _repo.addTransactionsBatch(uid, txns);
  }

  /// Update transaction fields by ID via shared repository.
  Future<void> updateTransaction(
    String id,
    Map<String, dynamic> updates,
  ) async {
    final uid = _requireUid();
    await _repo.updateTransactionMap(uid, id, updates);
  }

  /// Delete single transaction via shared repository.
  Future<void> deleteTransaction(String id) async {
    final uid = _requireUid();
    await _repo.deleteTransactionsBatch(uid, [id]);
  }

  /// Batch delete multiple transaction IDs (max 400 per WriteBatch).
  Future<void> deleteTransactionsBatch(List<String> ids) async {
    if (ids.isEmpty) return;
    final uid = _requireUid();
    await _repo.deleteTransactionsBatch(uid, ids);
  }

  /// Clear all transactions for the current user using chunked WriteBatches.
  Future<void> clearAllData() async {
    final uid = _requireUid();
    final txns = _repo.isWindowedMode
        ? await _repo.loadFullHistory(uid)
        : await getAllTransactions();
    final ids =
        txns.map((t) => t.id).whereType<String>().where((id) => id.isNotEmpty).toList();
    if (ids.isNotEmpty) {
      await _repo.deleteTransactionsBatch(uid, ids);
    } else {
      // Fallback only if cache was empty before clearAllData was called
      final snapshot = await _txnCol.get();
      if (snapshot.docs.isNotEmpty) {
        await _repo.deleteTransactionsBatch(
          uid,
          snapshot.docs.map((d) => d.id).toList(),
        );
      }
    }
    WidgetService.updateFromTransactions(const []);
  }

  /// Synchronously returns true if windowed listener mode is active.
  bool get isWindowedMode => _repo.isWindowedMode;

  /// Synchronously returns true when complete transaction history is loaded in memory/disk.
  bool get hasLoadedCompleteHistory => _repo.hasLoadedCompleteHistory;

  /// Current window boundary timestamp when windowed mode is active; null otherwise.
  DateTime? get windowStart => _repo.windowStart;

  /// Synchronously returns true if `[start, end)` is already loaded locally.
  bool isRangeLoaded(DateTime start, DateTime end) =>
      _repo.isRangeLoaded(start, end);

  /// Loads any uncached transactions in `[start, end)` lazily (no-op when inside window).
  Future<void> ensureRangeLoaded(DateTime start, DateTime end) async {
    final uid = _uid;
    if (uid == null || uid.isEmpty) return;
    await _repo.ensureRangeLoaded(uid, start, end);
  }

  /// Loads complete transaction history once (e.g. for full CSV/JSON export).
  Future<List<TransactionModel>> loadFullHistory() async {
    final uid = _uid;
    if (uid == null || uid.isEmpty) return [];
    return _repo.loadFullHistory(uid);
  }

  /// Returns server-aggregate (cached with TTL + delta-adjusted) lifetime totals.
  Future<LifetimeSummary> getLifetimeSummary({bool forceRefresh = false}) async {
    final uid = _uid;
    if (uid == null || uid.isEmpty) {
      return LifetimeSummary(
        totalIncome: 0,
        totalExpense: 0,
        incomeCount: 0,
        expenseCount: 0,
        fetchedAt: DateTime.now(),
        isFromAggregate: false,
      );
    }
    return _repo.getLifetimeSummary(uid, forceRefresh: forceRefresh);
  }

  Stream<LifetimeSummary?> getLifetimeSummaryStream() =>
      _repo.lifetimeSummaryStream;

  /// Cache-first transaction list backed by the single shared listener (0 extra server reads).
  Future<List<TransactionModel>> getAllTransactions({
    bool forceRefresh = false,
  }) async {
    final uid = _uid;
    if (uid == null || uid.isEmpty) return [];
    return _repo.getAllTransactions(uid, forceRefresh: forceRefresh);
  }

  /// Shared broadcast stream of transactions from the single long-lived listener.
  Stream<List<TransactionModel>> getTransactionsStream() {
    final uid = _uid;
    if (uid == null || uid.isEmpty) return Stream.value(const []);
    return _repo.watchAllTransactions(uid);
  }

  /// Derived from cached repository transactions (lazy-paging month if before windowStart).
  Future<List<TransactionModel>> getTransactionsForMonth(
    int year,
    int month,
  ) async {
    final start = DateTime(year, month, 1);
    final end = DateTime(year, month + 1, 1);
    await ensureRangeLoaded(start, end);
    final all = await getAllTransactions();
    return all
        .where((t) => t.date.year == year && t.date.month == month)
        .toList();
  }

  /// Derived from cached repository transactions — zero extra Firestore reads.
  Future<List<TransactionModel>> getTransactionsByCategory(
    String category,
  ) async {
    final all = await getAllTransactions();
    return all.where((t) => t.category == category).toList();
  }

  /// Windowed-aware duplicate check:
  /// 0 reads in full mode or on memory/negative-cache hit;
  /// 1 targeted `notificationHash` query on a miss in windowed mode.
  Future<bool> isDuplicateTransaction(String notificationHash) async {
    if (notificationHash.isEmpty) return false;
    final uid = _uid;
    if (uid != null && uid.isNotEmpty) {
      return _repo.isNotificationHashDuplicate(uid, notificationHash);
    }
    return _repo.containsNotificationHash(notificationHash);
  }

  /// Synchronous hash check when repository is already warm.
  bool containsNotificationHashSync(String notificationHash) =>
      _repo.containsNotificationHash(notificationHash);

  /// Add auto-detected transaction with deterministic `auto_<hash>` ID and
  /// zero duplicate Firestore read queries.
  Future<String?> addAutoDetectedTransaction(
    TransactionModel transaction,
  ) async {
    final hash = transaction.notificationHash;
    if (hash != null && hash.isNotEmpty) {
      final isDup = await isDuplicateTransaction(hash);
      if (isDup) return null;
    }
    return addTransaction(transaction);
  }

  /// Deduplicates existing Firestore records ONCE per user per install over the
  /// cached repository list (0 extra Firestore server reads).
  Future<int> cleanupDuplicateTransactions({SharedPreferences? prefs}) async {
    final uid = _uid;
    if (uid == null || uid.isEmpty) return 0;
    return _repo.cleanupDuplicateTransactionsOnce(uid, prefs: prefs);
  }

  /// Derived from cached repository transactions — zero extra Firestore reads.
  Future<Map<String, double>> getMonthlyTotals(int year, int month) async {
    final list = await getTransactionsForMonth(year, month);
    double income = 0.0;
    double expense = 0.0;
    for (final t in list) {
      if (t.type == 'income') {
        income += t.amount;
      } else {
        expense += t.amount;
      }
    }
    return {
      'income': income,
      'expense': expense,
      'balance': income - expense,
    };
  }

  /// Derived from cached repository transactions — zero extra Firestore reads.
  Future<List<TransactionModel>> getRecentTransactions({int limit = 50}) async {
    final all = await getAllTransactions();
    if (all.length <= limit) return all;
    return all.sublist(0, limit);
  }

  // =========================================================================
  // CATEGORIES (Single shared listener + cache)
  // =========================================================================

  /// Returns cached categories for [type] without querying Firestore per screen open.
  Future<List<Category>> getCategories(String type) async {
    final uid = _uid;
    if (uid == null || uid.isEmpty) return getDefaultCategories(type);
    final list = await _repo.getCategories(uid, type);
    return list.isEmpty ? getDefaultCategories(type) : list;
  }

  /// Shared broadcast stream of categories by [type].
  Stream<List<Category>> getCategoriesStream(String type) {
    final uid = _uid;
    if (uid == null || uid.isEmpty) return Stream.value(getDefaultCategories(type));
    return _repo
        .watchCategories(uid, type)
        .map((list) => list.isEmpty ? getDefaultCategories(type) : list);
  }

  /// Get categories instantly (returns memory cache or default preset, with 0ms latency).
  /// Automatically filters out Lending and Borrowing so they never conflict with regular transactions.
  static List<Category> getInstantCategories(String type) {
    final normalized = type.toLowerCase();
    final cached = TransactionRepository.instance.cachedCategories
        .where((c) => c.type.toLowerCase() == normalized)
        .toList();
    if (cached.isNotEmpty) {
      return cached
          .where((c) =>
              c.name.toLowerCase() != 'lending' &&
              c.name.toLowerCase() != 'borrowing')
          .toList();
    }
    return getDefaultCategories(type);
  }

  /// Add category via shared repository.
  Future<String> addCategory(Category category) async {
    final uid = _requireUid();
    return _repo.addCategory(uid, category);
  }

  /// Update category via shared repository.
  Future<void> updateCategory(Category category) async {
    final uid = _requireUid();
    await _repo.updateCategory(uid, category);
  }

  /// Delete category via shared repository.
  Future<void> deleteCategory(String categoryId) async {
    final uid = _requireUid();
    await _repo.deleteCategory(uid, categoryId);
  }

  /// Checks cached categories once per user per install and seeds defaults in
  /// one batch only when missing (0 redundant server reads on repeat opens).
  Future<void> seedDefaultCategories({SharedPreferences? prefs}) async {
    final uid = _uid;
    if (uid == null || uid.isEmpty) return;
    await _repo.ensureDefaultCategoriesAndDedupOnce(
      uid,
      getDefaultCategories,
      prefs: prefs,
    );
  }

  /// Handled idempotently with [seedDefaultCategories] over the shared cache.
  Future<int> removeDuplicateCategories({SharedPreferences? prefs}) async {
    final uid = _uid;
    if (uid == null || uid.isEmpty) return 0;
    await _repo.ensureDefaultCategoriesAndDedupOnce(
      uid,
      getDefaultCategories,
      prefs: prefs,
    );
    return 0;
  }

  static void clearCategoryCache() {
    // Shared listener keeps cache consistent; retained for backward compatibility.
  }

  /// Keeps direct access to `_catCol` only for legacy checks if ever needed.
  CollectionReference<Map<String, dynamic>> get categoryCollectionRef => _catCol;

  /// Real default expense categories as defined on main (34 items).
  static List<Map<String, dynamic>> get defaultExpenseCategories =>
      List.unmodifiable(_defaultExpenseCategories);

  /// Real default income categories as defined on main (11 items).
  static List<Map<String, dynamic>> get defaultIncomeCategories =>
      List.unmodifiable(_defaultIncomeCategories);

  /// Real default expense category names on main.
  static List<String> get defaultExpenseCategoryNames =>
      _defaultExpenseCategories.map((c) => c['name'] as String).toList();

  /// Real default income category names on main.
  static List<String> get defaultIncomeCategoryNames =>
      _defaultIncomeCategories.map((c) => c['name'] as String).toList();

  /// Get default categories without Lending or Borrowing.
  static List<Category> getDefaultCategories(String type) {
    final isExpense = type.toLowerCase() == 'expense';
    final list =
        isExpense ? _defaultExpenseCategories : _defaultIncomeCategories;
    return list
        .where((m) {
          final name = (m['name'] as String).toLowerCase();
          return name != 'lending' && name != 'borrowing';
        })
        .map((m) => Category(
              id: m['name'] as String,
              name: m['name'] as String,
              type: type.toLowerCase(),
              icon: IconHelper.getIcon(m['icon']),
              color: AppColors.getCategoryColor(m['name'] as String),
              order: 0,
            ))
        .toList();
  }

  static final List<Map<String, dynamic>> _defaultExpenseCategories = [
    {'name': 'Food & Dining', 'icon': Icons.restaurant_rounded.codePoint},
    {'name': 'Groceries', 'icon': Icons.shopping_cart_rounded.codePoint},
    {'name': 'Swiggy', 'icon': Icons.delivery_dining_rounded.codePoint},
    {'name': 'Zomato', 'icon': Icons.fastfood_rounded.codePoint},
    {'name': 'Zepto', 'icon': Icons.bolt_rounded.codePoint},
    {'name': 'Instamart', 'icon': Icons.storefront_rounded.codePoint},
    {'name': 'Amazon', 'icon': Icons.inventory_2_rounded.codePoint},
    {'name': 'Flipkart', 'icon': Icons.shopping_bag_rounded.codePoint},
    {'name': 'Myntra', 'icon': Icons.checkroom_rounded.codePoint},
    {'name': 'Transport', 'icon': Icons.directions_car_rounded.codePoint},
    {'name': 'Uber', 'icon': Icons.local_taxi_rounded.codePoint},
    {'name': 'Ola', 'icon': Icons.local_taxi_rounded.codePoint},
    {'name': 'Rapido', 'icon': Icons.two_wheeler_rounded.codePoint},
    {'name': 'Fuel', 'icon': Icons.local_gas_station_rounded.codePoint},
    {'name': 'Netflix', 'icon': Icons.tv_rounded.codePoint},
    {'name': 'YouTube', 'icon': Icons.ondemand_video_rounded.codePoint},
    {'name': 'Spotify', 'icon': Icons.music_note_rounded.codePoint},
    {'name': 'Hotstar', 'icon': Icons.live_tv_rounded.codePoint},
    {'name': 'Gym & Fitness', 'icon': Icons.fitness_center_rounded.codePoint},
    {'name': 'Medical', 'icon': Icons.medical_services_rounded.codePoint},
    {'name': 'Education', 'icon': Icons.school_rounded.codePoint},
    {'name': 'Rent', 'icon': Icons.home_rounded.codePoint},
    {'name': 'Bills & Utilities', 'icon': Icons.receipt_long_rounded.codePoint},
    {'name': 'Recharge', 'icon': Icons.phone_android_rounded.codePoint},
    {'name': 'Coffee', 'icon': Icons.coffee_rounded.codePoint},
    {'name': 'Travel', 'icon': Icons.flight_rounded.codePoint},
    {'name': 'Party', 'icon': Icons.celebration_rounded.codePoint},
    {'name': 'Gifts & Charity', 'icon': Icons.volunteer_activism_rounded.codePoint},
    {'name': 'Subscriptions', 'icon': Icons.autorenew_rounded.codePoint},
    {'name': 'Local Food', 'icon': Icons.local_pizza_rounded.codePoint},
    {'name': 'Jio Internet', 'icon': Icons.router_rounded.codePoint},
    {'name': 'WiFi', 'icon': Icons.wifi_rounded.codePoint},
    {'name': 'Lending', 'icon': Icons.arrow_outward_rounded.codePoint},
    {'name': 'Other', 'icon': Icons.category_rounded.codePoint},
  ];

  static final List<Map<String, dynamic>> _defaultIncomeCategories = [
    {'name': 'Salary', 'icon': Icons.payments_rounded.codePoint},
    {'name': 'Freelance', 'icon': Icons.work_outline_rounded.codePoint},
    {'name': 'Business', 'icon': Icons.business_center_rounded.codePoint},
    {'name': 'Investment', 'icon': Icons.trending_up_rounded.codePoint},
    {'name': 'Interest', 'icon': Icons.savings_rounded.codePoint},
    {'name': 'Refund', 'icon': Icons.reply_rounded.codePoint},
    {'name': 'Gift', 'icon': Icons.card_giftcard_rounded.codePoint},
    {'name': 'Cashback', 'icon': Icons.currency_exchange_rounded.codePoint},
    {'name': 'Rental Income', 'icon': Icons.house_rounded.codePoint},
    {'name': 'Borrowing', 'icon': Icons.arrow_downward_rounded.codePoint},
    {'name': 'Other', 'icon': Icons.category_rounded.codePoint},
  ];
}
