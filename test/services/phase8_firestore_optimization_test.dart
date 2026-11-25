// ignore_for_file: depend_on_referenced_packages
// test/services/phase8_firestore_optimization_test.dart
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';

import 'package:buddy/models/category.dart';
import 'package:buddy/models/transaction.dart';
import 'package:buddy/services/atomic_file_store.dart';
import 'package:buddy/services/csv_import/commit_models.dart';
import 'package:buddy/services/csv_import/commit_service.dart';
import 'package:buddy/services/csv_import/csv_models.dart';
import 'package:buddy/services/draft_service.dart';
import 'package:buddy/services/firestore_service.dart';
import 'package:buddy/services/import_limits_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/services/notification_service.dart';
import 'package:buddy/services/preference_service.dart';
import 'package:buddy/services/sync_status_service.dart';
import 'package:buddy/services/transaction_repository.dart';
import 'package:buddy/services/user_profile_repository.dart';
import 'package:buddy/utils/app_clock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CountingTransactionBackend implements TransactionDataBackend {
  int watchTransactionsCalls = 0;
  int getTransactionsServerCalls = 0;
  int getTransactionsCacheCalls = 0;
  int upsertTxnBatchCalls = 0;
  int upsertTxnDocsCount = 0;
  int updateTxnCalls = 0;
  int deleteTxnBatchCalls = 0;
  int deleteTxnDocsCount = 0;

  int watchCategoriesCalls = 0;
  int getCategoriesServerCalls = 0;
  int getCategoriesCacheCalls = 0;
  int upsertCategoryBatchCalls = 0;
  int deleteCategoryBatchCalls = 0;
  int waitForPendingWritesCalls = 0;

  bool simulateOnline = true;
  bool waitForPendingShouldSucceed = true;
  bool failBatchWrites = false;

  final Map<String, TransactionModel> storedTxns = {};
  final Map<String, Category> storedCats = {};
  final Set<String> pendingTxnIds = {};

  final _txnStreamCtrl =
      StreamController<RepoQuerySnapshot<TransactionModel>>.broadcast();
  final _catStreamCtrl =
      StreamController<RepoQuerySnapshot<Category>>.broadcast();

  DateTime? lastWatchWindowStart;
  int getTransactionByIdCalls = 0;
  int findByHashCalls = 0;
  int aggregateCalls = 0;
  int lastWindowDeliveredCount = 0;
  int rangeQueryCalls = 0;

  void emitTransactions({bool fromCache = false}) {
    final all = storedTxns.values
        .where((t) =>
            lastWatchWindowStart == null || !t.date.isBefore(lastWatchWindowStart!))
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
    lastWindowDeliveredCount = all.length;
    _txnStreamCtrl.add(RepoQuerySnapshot<TransactionModel>(
      items: all,
      pendingWriteIds: Set<String>.from(pendingTxnIds),
      hasPendingWrites: pendingTxnIds.isNotEmpty,
      isFromCache: fromCache,
    ));
  }

  void emitCategories() {
    final list = storedCats.values.toList()
      ..sort((a, b) => a.order.compareTo(b.order));
    _catStreamCtrl.add(RepoQuerySnapshot<Category>(items: list));
  }

  @override
  Stream<RepoQuerySnapshot<TransactionModel>> watchTransactions(
    String uid, {
    DateTime? windowStart,
  }) {
    watchTransactionsCalls++;
    lastWatchWindowStart = windowStart;
    return _txnStreamCtrl.stream;
  }

  @override
  Future<List<TransactionModel>> getTransactions(
    String uid, {
    bool cacheOnly = false,
    DateTime? startInclusive,
    DateTime? endExclusive,
    int? limit,
  }) async {
    if (cacheOnly) {
      getTransactionsCacheCalls++;
    } else {
      getTransactionsServerCalls++;
      if (startInclusive != null || endExclusive != null) {
        rangeQueryCalls++;
      }
    }
    var list = storedTxns.values.where((t) {
      if (startInclusive != null && t.date.isBefore(startInclusive)) {
        return false;
      }
      if (endExclusive != null && !t.date.isBefore(endExclusive)) {
        return false;
      }
      return true;
    }).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
    if (limit != null && limit > 0 && list.length > limit) {
      list = list.sublist(0, limit);
    }
    return list;
  }

  @override
  Future<TransactionModel?> getTransactionById(String uid, String docId) async {
    getTransactionByIdCalls++;
    return storedTxns[docId];
  }

  @override
  Future<TransactionModel?> findTransactionByNotificationHash(
    String uid,
    String hash,
  ) async {
    findByHashCalls++;
    for (final t in storedTxns.values) {
      if (t.notificationHash == hash) return t;
    }
    return null;
  }

  @override
  Future<LifetimeSummary> aggregateIncomeExpense(String uid) async {
    aggregateCalls++;
    var inc = 0.0;
    var exp = 0.0;
    var incCount = 0;
    var expCount = 0;
    for (final t in storedTxns.values) {
      if (t.type == 'income') {
        inc += t.amount;
        incCount++;
      } else {
        exp += t.amount;
        expCount++;
      }
    }
    return LifetimeSummary(
      totalIncome: inc,
      totalExpense: exp,
      incomeCount: incCount,
      expenseCount: expCount,
      fetchedAt: AppClock.now(),
      isFromAggregate: true,
    );
  }

  int _nextGenId = 0;

  @override
  String newTransactionId(String uid) => 'gen_${++_nextGenId}';

  @override
  Future<FirestoreBatchWriteStatus> upsertTransactionsBatch(
    String uid,
    List<TransactionModel> transactions, {
    Duration ackTimeout = const Duration(seconds: 6),
  }) async {
    if (failBatchWrites) {
      throw Exception('Simulated write failure');
    }
    upsertTxnBatchCalls++;
    upsertTxnDocsCount += transactions.length;
    for (final t in transactions) {
      final id = (t.id != null && t.id!.isNotEmpty) ? t.id! : newTransactionId(uid);
      final saved = TransactionModel(
        id: id,
        amount: t.amount,
        type: t.type,
        date: t.date,
        note: t.note,
        category: t.category,
        icon: t.icon,
        autoDetected: t.autoDetected,
        notificationSource: t.notificationSource,
        notificationHash: t.notificationHash,
        createdAt: t.createdAt,
        importBatchId: t.importBatchId,
      );
      storedTxns[id] = saved;
      if (!simulateOnline) {
        pendingTxnIds.add(id);
      }
    }
    emitTransactions(fromCache: !simulateOnline);
    return simulateOnline
        ? FirestoreBatchWriteStatus.committedOnline
        : FirestoreBatchWriteStatus.queuedOfflineOrQuota;
  }

  @override
  Future<FirestoreBatchWriteStatus> updateTransaction(
    String uid,
    TransactionModel transaction, {
    Duration ackTimeout = const Duration(seconds: 4),
  }) async {
    updateTxnCalls++;
    if (transaction.id != null) {
      storedTxns[transaction.id!] = transaction;
      if (!simulateOnline) pendingTxnIds.add(transaction.id!);
    }
    emitTransactions(fromCache: !simulateOnline);
    return simulateOnline
        ? FirestoreBatchWriteStatus.committedOnline
        : FirestoreBatchWriteStatus.queuedOfflineOrQuota;
  }

  @override
  Future<void> deleteTransactionsBatch(
    String uid,
    List<String> docIds, {
    Duration ackTimeout = const Duration(seconds: 6),
  }) async {
    deleteTxnBatchCalls++;
    deleteTxnDocsCount += docIds.length;
    for (final id in docIds) {
      storedTxns.remove(id);
      pendingTxnIds.remove(id);
    }
    emitTransactions();
  }

  @override
  Stream<RepoQuerySnapshot<Category>> watchCategories(String uid) {
    watchCategoriesCalls++;
    return _catStreamCtrl.stream;
  }

  @override
  Future<List<Category>> getCategories(
    String uid, {
    bool cacheOnly = false,
  }) async {
    if (cacheOnly) {
      getCategoriesCacheCalls++;
    } else {
      getCategoriesServerCalls++;
    }
    return storedCats.values.toList();
  }

  @override
  String newCategoryId(String uid) => 'cat_${storedCats.length + 1}';

  @override
  Future<void> upsertCategoriesBatch(
    String uid,
    List<Category> categories,
  ) async {
    upsertCategoryBatchCalls++;
    for (final c in categories) {
      final id = c.id.isNotEmpty ? c.id : newCategoryId(uid);
      storedCats[id] = c.copyWith(id: id);
    }
    emitCategories();
  }

  @override
  Future<void> deleteCategoriesBatch(String uid, List<String> docIds) async {
    deleteCategoryBatchCalls++;
    for (final id in docIds) {
      storedCats.remove(id);
    }
    emitCategories();
  }

  @override
  Future<bool> waitForPendingWrites({
    Duration timeout = const Duration(seconds: 5),
  }) async {
    waitForPendingWritesCalls++;
    if (waitForPendingShouldSucceed) {
      pendingTxnIds.clear();
      emitTransactions();
      return true;
    }
    return false;
  }

  Future<void> close() async {
    await _txnStreamCtrl.close();
    await _catStreamCtrl.close();
  }
}

class CountingUserProfileBackend implements UserProfileBackend {
  int watchCalls = 0;
  int getServerCalls = 0;
  int getCacheCalls = 0;
  int mergeCalls = 0;
  int incrementUsageCalls = 0;
  List<String> lastPrunedKeys = [];

  final Map<String, Map<String, dynamic>> docs = {};
  final _ctrl = StreamController<Map<String, dynamic>?>.broadcast();

  void emitProfile(String uid) {
    _ctrl.add(docs[uid]);
  }

  @override
  Stream<Map<String, dynamic>?> watchProfile(String uid) {
    watchCalls++;
    return _ctrl.stream;
  }

  @override
  Future<Map<String, dynamic>?> getProfile(
    String uid, {
    bool cacheOnly = false,
  }) async {
    if (cacheOnly) {
      getCacheCalls++;
    } else {
      getServerCalls++;
    }
    return docs[uid];
  }

  @override
  Future<void> mergeProfile(String uid, Map<String, dynamic> data) async {
    mergeCalls++;
    final current = docs.putIfAbsent(uid, () => {});
    current.addAll(data);
    emitProfile(uid);
  }

  @override
  Future<void> incrementUsageAndPrune(
    String uid, {
    required String dateKey,
    required int delta,
    List<String> expiredKeys = const [],
  }) async {
    incrementUsageCalls++;
    lastPrunedKeys = List<String>.from(expiredKeys);
    final current = docs.putIfAbsent(uid, () => {});
    final usage = Map<String, dynamic>.from(
      (current['importUsage'] as Map?) ?? const {},
    );
    final prev = (usage[dateKey] as num?)?.toInt() ?? 0;
    usage[dateKey] = (prev + delta).clamp(0, 1000000);
    for (final k in expiredKeys) {
      usage.remove(k);
    }
    current['importUsage'] = usage;
    emitProfile(uid);
  }

  Future<void> close() => _ctrl.close();
}

class CountingCommitBackend implements CommitBackend, ClientIdAwareCommitBackend {
  int commitChunkCalls = 0;
  int queryByBatchCalls = 0;
  int deleteChunkCalls = 0;
  int failAtCommitChunk = -1;
  bool throwResourceExhausted = false;
  int failAtDeleteChunk = -1;

  final List<TransactionModel> committedTxns = [];
  final Set<String> deletedIds = {};
  final List<String> activeIdsOrder = [];

  @override
  bool get honorsClientDocIds => true;

  @override
  Future<String?> findExistingCategory(String name, String type) async => null;

  @override
  Future<String> createCategory(Category category) async => 'cat_${category.name}';

  @override
  Future<bool> commitChunk(List<TransactionModel> chunk) async {
    commitChunkCalls++;
    if (commitChunkCalls == failAtCommitChunk) {
      if (throwResourceExhausted) {
        throw CommitException(
          message: 'Quota exceeded',
          code: 'resource-exhausted',
          savedCount: committedTxns.length,
          batchId: '',
        );
      }
      throw CommitException(
        message: 'Simulated failure',
        code: 'unknown',
        savedCount: committedTxns.length,
        batchId: '',
      );
    }
    committedTxns.addAll(chunk);
    for (final t in chunk) {
      if (t.id != null && !activeIdsOrder.contains(t.id!)) {
        activeIdsOrder.add(t.id!);
      }
    }
    return true;
  }

  @override
  Future<List<String>> queryTransactionIdsByBatch(String batchId) async {
    queryByBatchCalls++;
    return committedTxns
        .where((t) => t.importBatchId == batchId && !deletedIds.contains(t.id))
        .map((t) => t.id!)
        .toList();
  }

  @override
  Future<void> deleteTransactionChunk(List<String> docIds) async {
    deleteChunkCalls++;
    if (deleteChunkCalls == failAtDeleteChunk) {
      throw Exception('Simulated partial delete failure');
    }
    deletedIds.addAll(docIds);
    activeIdsOrder.removeWhere(docIds.contains);
  }

  @override
  Future<void> deleteCategory(String categoryId) async {}

  @override
  Future<bool> isCategoryInUse(String categoryName) async => false;

  @override
  Future<List<TransactionModel>> refreshCache() async => committedTxns;

  @override
  void updateWidget(List<TransactionModel> transactions) {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setupFirebaseCoreMocks();

  late Directory tempDir;
  late CountingTransactionBackend txnBackend;
  late CountingUserProfileBackend profileBackend;

  setUpAll(() async {
    await Firebase.initializeApp();
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    tempDir = await Directory.systemTemp.createTemp('buddy_phase8_test_');
    AtomicFileStore.setBaseDirectoryForTesting(() async => tempDir);

    txnBackend = CountingTransactionBackend();
    profileBackend = CountingUserProfileBackend();

    await TransactionRepository.instance.setBackendForTesting(
      txnBackend,
      uidProvider: () => 'uid_test_1',
    );
    UserProfileRepository.instance.setBackendForTesting(profileBackend);
    LocaleService.currentUserIdForTesting = 'uid_test_1';
    NotificationService.isSupportedPlatformOverrideForTesting = true;
    ImportLimitsService.instance.resetForTesting();
    ImportLimitsService.instance.setUidForTesting('uid_test_1');
    SyncStatusService.instance.reset();
    AppClock.reset();
  });

  tearDown(() async {
    DraftService.cancelPendingTimers();
    LocaleService.currentUserIdForTesting = null;
    NotificationService.isSupportedPlatformOverrideForTesting = null;
    await TransactionRepository.instance.reset();
    await UserProfileRepository.instance.reset();
    await txnBackend.close();
    await profileBackend.close();
    AtomicFileStore.setBaseDirectoryForTesting(null);
    AppClock.reset();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  group('Part A1-A5: Shared Listeners & Zero-Read Caching', () {
    test('Multiple consumers share ONE transaction listener and ZERO server get() calls', () async {
      for (int i = 0; i < 50; i++) {
        txnBackend.storedTxns['t_$i'] = TransactionModel(
          id: 't_$i',
          amount: 10.0 + i,
          type: i.isEven ? 'expense' : 'income',
          date: DateTime(2026, 11, 20).subtract(Duration(hours: i)),
          category: 'Food & Dining',
          icon: 0xe237,
        );
      }

      final repo = TransactionRepository.instance;
      repo.ensureListenersStarted('uid_test_1');
      txnBackend.emitTransactions();
      await pumpEventQueue();

      // Simulate Home, Statistics, Profile, Filtered, Export, forceRefresh calls
      final f1 = FirestoreService.instance.getAllTransactions();
      final f2 = FirestoreService.instance.getAllTransactions(forceRefresh: true);
      final f3 = FirestoreService.instance.getTransactionsForMonth(2026, 11);
      final f4 = FirestoreService.instance.getRecentTransactions(limit: 20);
      final f5 = FirestoreService.instance.getMonthlyTotals(2026, 11);
      final res = await Future.wait([f1, f2, f3, f4, f5]);

      expect((res[0] as List).length, 50);
      expect((res[1] as List).length, 50);
      expect(txnBackend.watchTransactionsCalls, 1);
      expect(txnBackend.getTransactionsServerCalls, 0);
      expect(txnBackend.getTransactionsCacheCalls, 0);
    });

    test('Category cache serves Add Transaction & Import without server reads; default seeding runs once', () async {
      final prefs = await SharedPreferences.getInstance();
      TransactionRepository.instance.ensureListenersStarted('uid_test_1');
      txnBackend.emitCategories();
      await pumpEventQueue();

      await FirestoreService.instance.seedDefaultCategories(prefs: prefs);
      expect(txnBackend.upsertCategoryBatchCalls, 1);
      // 34 expense + 11 income defaults minus Lending/Borrowing = 43
      expect(txnBackend.storedCats.length, 43);

      // Opening Add Transaction 5 times causes ZERO server reads & ZERO re-seeds
      for (int i = 0; i < 5; i++) {
        final exp = await FirestoreService.instance.getCategories('expense');
        final inc = await FirestoreService.instance.getCategories('income');
        expect(exp, isNotEmpty);
        expect(inc, isNotEmpty);
        await FirestoreService.instance.seedDefaultCategories(prefs: prefs);
      }
      expect(txnBackend.watchCategoriesCalls, 1);
      expect(txnBackend.getCategoriesServerCalls, 0);
      expect(txnBackend.upsertCategoryBatchCalls, 1);
    });

    test('Duplicate cleanup runs ONCE per user per install over cache (zero server reads)', () async {
      final prefs = await SharedPreferences.getInstance();
      final dupDate = DateTime(2026, 11, 21, 10, 30);
      txnBackend.storedTxns['t1'] = TransactionModel(
        id: 't1',
        amount: 250,
        type: 'expense',
        date: dupDate,
        category: 'Coffee',
        note: 'Latte',
        icon: 0xe237,
        notificationHash: 'h_dup',
      );
      txnBackend.storedTxns['t2'] = TransactionModel(
        id: 't2',
        amount: 250,
        type: 'expense',
        date: dupDate,
        category: 'Coffee',
        note: 'Latte',
        icon: 0xe237,
        notificationHash: 'h_dup',
      );

      TransactionRepository.instance.ensureListenersStarted('uid_test_1');
      txnBackend.emitTransactions();
      await pumpEventQueue();

      final deleted1 =
          await FirestoreService.instance.cleanupDuplicateTransactions(prefs: prefs);
      expect(deleted1, 1);
      expect(txnBackend.deleteTxnBatchCalls, 1);
      expect(txnBackend.getTransactionsServerCalls, 0);

      // Second launch for same uid skips completely
      final deleted2 =
          await FirestoreService.instance.cleanupDuplicateTransactions(prefs: prefs);
      expect(deleted2, 0);
      expect(txnBackend.deleteTxnBatchCalls, 1);
    });

    test('A10: Concurrent users/{uid} loads coalesce into 1 listener; local non-EN language wins', () async {
      profileBackend.docs['uid_test_1'] = {
        'languageCode': 'en',
        'hasExplicitlySelectedLanguage': true,
        'includeDebtsInHome': false,
        'homeBalanceMode': 2,
      };
      SharedPreferences.setMockInitialValues({
        'language_code': 'ar',
        'has_explicitly_selected_language': true,
      });
      await LocaleService.initialize();

      UserProfileRepository.instance.startListening('uid_test_1');
      final loadFut = Future.wait([
        PreferenceService.syncFromFirestore(),
        UserProfileRepository.instance.ensureLoaded('uid_test_1'),
        LocaleService.syncFromFirestore(),
      ]);
      profileBackend.emitProfile('uid_test_1');
      await loadFut;

      expect(profileBackend.watchCalls, 1);
      expect(profileBackend.getServerCalls, 0);
      expect(PreferenceService.includeDebtsInHome, isFalse);
      expect(PreferenceService.homeBalanceMode, 2);
      // Critical invariant: remote 'en' NEVER overwrites local 'ar'
      expect(LocaleService.currentCode, 'ar');
    });
  });

  group('Part A4: Native Queue Batching & Durability', () {
    test('Empty native queue performs ZERO Firestore reads or writes', () async {
      final synced = await NotificationService.syncSavedTransactions();
      expect(synced, 0);
      expect(txnBackend.watchTransactionsCalls, 0);
      expect(txnBackend.upsertTxnBatchCalls, 0);
      expect(txnBackend.getCategoriesServerCalls, 0);
    });

    test('Batches new native items in 1 RPC with deterministic IDs & retains keys on failure', () async {
      TransactionRepository.instance.ensureListenersStarted('uid_test_1');
      txnBackend.storedTxns['auto_existing'] = TransactionModel(
        id: 'auto_existing',
        amount: 99,
        type: 'expense',
        date: DateTime(2026, 11, 24),
        category: 'Shopping',
        icon: 0xe237,
        autoDetected: true,
        notificationHash: 'existing',
      );
      txnBackend.emitTransactions();
      txnBackend.emitCategories();
      await pumpEventQueue();

      SharedPreferences.setMockInitialValues({
        'txn_existing': jsonEncode({
          'amount': 99,
          'type': 'expense',
          'category': 'Shopping',
          'note': 'Already stored',
          'timestamp': DateTime(2026, 11, 24).millisecondsSinceEpoch,
        }),
        'txn_new1': jsonEncode({
          'amount': 45,
          'type': 'expense',
          'category': 'Food & Dining',
          'note': 'Cafe',
          'timestamp': DateTime(2026, 11, 25).millisecondsSinceEpoch,
        }),
        'txn_new2': jsonEncode({
          'amount': 1200,
          'type': 'income',
          'category': 'Salary',
          'note': 'Bonus',
          'timestamp': DateTime(2026, 11, 25).millisecondsSinceEpoch,
        }),
      });

      // 1. Simulated batch failure preserves txn_new1 and txn_new2 safely
      txnBackend.failBatchWrites = true;
      await NotificationService.syncSavedTransactions();
      var prefs = await SharedPreferences.getInstance();
      expect(prefs.containsKey('txn_existing'), isFalse); // already in repo
      expect(prefs.containsKey('txn_new1'), isTrue); // NOT deleted on failure!
      expect(prefs.containsKey('txn_new2'), isTrue);

      // 2. Retry succeeds cleanly in 1 WriteBatch, zero server queries
      txnBackend.failBatchWrites = false;
      final synced = await NotificationService.syncSavedTransactions();
      expect(synced, 2);
      expect(txnBackend.upsertTxnBatchCalls, 1);
      expect(txnBackend.getTransactionsServerCalls, 0);
      expect(txnBackend.storedTxns.containsKey('auto_new1'), isTrue);
      expect(txnBackend.storedTxns.containsKey('auto_new2'), isTrue);

      prefs = await SharedPreferences.getInstance();
      expect(prefs.containsKey('txn_new1'), isFalse);
      expect(prefs.containsKey('txn_new2'), isFalse);
    });
  });

  group('Part A7, A9 & A11: Atomic Disk Recovery, Drafts & Limits', () {
    List<ImportRow> buildRows(int n) => List.generate(
          n,
          (i) => ImportRow(
            rawRowIndex: i + 1,
            date: DateTime(2026, 11, 1).add(Duration(minutes: i)),
            amount: 10.0 + i,
            type: 'expense',
            category: 'Food & Dining',
            note: 'Row $i',
          ),
        );

    test('Crash mid-import resumes idempotently and zero-read undo cleans everything', () async {
      final backend = CountingCommitBackend()..failAtCommitChunk = 2;
      final rows = buildRows(850); // 2 chunks of 500 + 350 or 3 chunks of 400 + 400 + 50

      await expectLater(
        () => CommitService.commit(
          rows: rows,
          categoryMappings: const {},
          fileName: 'bank.csv',
          chunkSize: 500,
          backend: backend,
        ),
        throwsA(isA<CommitException>()),
      );

      // Simulate cold restart reading only from atomic disk store
      CommitService.interruptedImportNotifier.value = null;
      await CommitService.refreshInterruptedAndPendingState();
      final interrupted = CommitService.interruptedImportNotifier.value;
      expect(interrupted, isNotNull);
      expect(interrupted!.savedCount, 500);
      expect(interrupted.totalCount, 850);
      expect(interrupted.rows.length, 350);

      backend.failAtCommitChunk = -1;
      final resumed = await CommitService.resumeInterruptedImport(
        backend: backend,
        chunkSize: 500,
        enforceBudget: false,
      );
      expect(resumed.rowsCommitted, 850);
      expect(backend.activeIdsOrder.length, 850);
      expect(CommitService.interruptedImportNotifier.value, isNull);

      // Zero-read undo uses saved committedDocIds (0 queries!)
      final undoRes = await CommitService.undoBatch(
        interrupted.batchId,
        backend: backend,
      );
      expect(undoRes.deletedCount, 850);
      expect(undoRes.isPartial, isFalse);
      expect(backend.queryByBatchCalls, 0);
      expect(backend.activeIdsOrder, isEmpty);
    });

    test('Partial undo retains failed chunk doc IDs and retries cleanly', () async {
      final backend = CountingCommitBackend();
      final res = await CommitService.commit(
        rows: buildRows(450),
        categoryMappings: const {},
        chunkSize: 250,
        backend: backend,
      );

      backend.failAtDeleteChunk = 1;
      final undo1 = await CommitService.undoBatch(res.batchId, backend: backend);
      expect(undo1.isPartial, isTrue);
      expect(undo1.failedRemainingCount, 450);

      backend.failAtDeleteChunk = -1;
      final undo2 = await CommitService.undoBatch(res.batchId, backend: backend);
      expect(undo2.isPartial, isFalse);
      expect(undo2.deletedCount, 450);
      expect(backend.queryByBatchCalls, 0);
    });

    test('Remote Config validation clamps oversized caps and rejects invalid values', () {
      final clamped = ImportLimitsService.parseRemoteConfigValues(
        importEnabled: false,
        maxRowsPerImport: 9999,
        maxRowsPerDay: 5000,
        minSecondsBetweenImports: -5,
        commitChunkSize: 900,
        chunkDelayMs: -10,
        exportMinIntervalSeconds: 200,
      );
      expect(clamped.importEnabled, isFalse);
      expect(clamped.maxRowsPerImport, 2000);
      expect(clamped.maxRowsPerDay, 2000);
      expect(clamped.minSecondsBetweenImports, 60); // invalid negative -> default 60
      expect(clamped.commitChunkSize, 500);
      expect(clamped.chunkDelayMs, 0);
      expect(clamped.exportMinIntervalSeconds, 60);
    });

    test('Cross-device daily quota, AppClock cooldown, prune, no-refund undo, and export debounce', () async {
      AppClock.setMockNow(DateTime(2026, 11, 25, 10, 0, 0));
      UserProfileRepository.instance.startListening('uid_test_1');
      profileBackend.docs['uid_test_1'] = {
        'importUsage': {
          '2026-11-10': 500, // expired > 7d
          '2026-11-25': 1200, // other device already imported 1200 today!
        },
      };
      profileBackend.emitProfile('uid_test_1');
      await pumpEventQueue();

      final elig = await ImportLimitsService.instance.evaluateEligibility(500);
      expect(elig.usedToday, 1200);
      expect(elig.remainingDailyBudget, 300);
      expect(elig.canImportFull, isFalse);
      expect(elig.canImportPartial, isTrue);

      // Reserve & verify pruning of 2026-11-10
      await ImportLimitsService.instance.reserveBudget(300);
      expect(profileBackend.lastPrunedKeys, contains('2026-11-10'));
      final afterReserve = await ImportLimitsService.instance.evaluateEligibility(10);
      expect(afterReserve.cooldownRemainingSeconds, 60);
      expect(afterReserve.isDailyBudgetExhausted, isTrue);

      // Advance 61s -> cooldown clears, daily cap still exhausted
      AppClock.setMockNow(DateTime(2026, 11, 25, 10, 1, 1));
      final afterCooldown = await ImportLimitsService.instance.evaluateEligibility(10);
      expect(afterCooldown.cooldownRemainingSeconds, 0);
      expect(afterCooldown.isDailyBudgetExhausted, isTrue);

      // Next day -> resets cleanly
      AppClock.setMockNow(DateTime(2026, 11, 26, 8, 0, 0));
      final nextDay = await ImportLimitsService.instance.evaluateEligibility(400);
      expect(nextDay.usedToday, 0);
      expect(nextDay.canImportFull, isTrue);

      // Export 3s debounce
      expect(ImportLimitsService.instance.tryAcquireExportSlot(), isTrue);
      expect(ImportLimitsService.instance.tryAcquireExportSlot(), isFalse);
      AppClock.setMockNow(DateTime(2026, 11, 26, 8, 0, 4));
      expect(ImportLimitsService.instance.tryAcquireExportSlot(), isTrue);
    });

    test('RESOURCE_EXHAUSTED refunds uncommitted slots and keeps saved partial batch recoverable', () async {
      AppClock.setMockNow(DateTime(2026, 11, 25, 11, 0, 0));
      UserProfileRepository.instance.startListening('uid_test_1');
      profileBackend.docs['uid_test_1'] = {};
      profileBackend.emitProfile('uid_test_1');
      await pumpEventQueue();

      final backend = CountingCommitBackend()
        ..failAtCommitChunk = 2
        ..throwResourceExhausted = true;

      CommitException? caught;
      try {
        await CommitService.commit(
          rows: buildRows(700),
          categoryMappings: const {},
          chunkSize: 500,
          enforceLimits: true,
          backend: backend,
        );
      } on CommitException catch (e) {
        caught = e;
      }

      expect(caught, isNotNull);
      expect(caught!.code, 'resource-exhausted');
      expect(caught.savedCount, 500);
      final usageSnap = await ImportLimitsService.instance.getUsageSnapshot();
      expect(usageSnap.usedToday, 500); // 200 uncommitted refunded
    });

    test('A9 DraftService saves, loads, and clears Add Transaction and Add Debt drafts atomically', () async {
      await DraftService.saveTransactionDraftNow({
        'typeIndex': 0,
        'amount': '420.50',
        'note': 'Flight ticket',
        'category': 'Travel',
      });
      final loadedTxn = await DraftService.loadTransactionDraft();
      expect(loadedTxn?['amount'], '420.50');
      expect(loadedTxn?['note'], 'Flight ticket');
      await DraftService.clearTransactionDraft();
      expect(await DraftService.loadTransactionDraft(), isNull);

      await DraftService.saveDebtDraftNow({
        'typeIndex': 1,
        'personName': 'Aarav',
        'amount': '1500',
        'note': 'Hotel split',
      });
      final loadedDebt = await DraftService.loadDebtDraft();
      expect(loadedDebt?['personName'], 'Aarav');
      await DraftService.clearDebtDraft();
      expect(await DraftService.loadDebtDraft(), isNull);
    });
  });
}
