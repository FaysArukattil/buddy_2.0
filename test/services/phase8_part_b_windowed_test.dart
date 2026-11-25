// ignore_for_file: depend_on_referenced_packages
// test/services/phase8_part_b_windowed_test.dart
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:buddy/models/transaction.dart';
import 'package:buddy/services/Network_services.dart';
import 'package:buddy/services/app_init_helper.dart';
import 'package:buddy/services/atomic_file_store.dart';
import 'package:buddy/services/csv_import/commit_models.dart';
import 'package:buddy/services/csv_import/commit_service.dart';
import 'package:buddy/services/csv_import/import_service.dart';
import 'package:buddy/services/csv_service.dart';
import 'package:buddy/services/debt_service.dart';
import 'package:buddy/services/draft_service.dart';
import 'package:buddy/services/firestore_service.dart';
import 'package:buddy/services/import_limits_service.dart';
import 'package:buddy/services/notification_service.dart';
import 'package:buddy/services/sync_status_service.dart';
import 'package:buddy/services/transaction_repository.dart';
import 'package:buddy/services/user_profile_repository.dart';
import 'package:buddy/utils/app_clock.dart';
import 'package:buddy/utils/export_manager.dart';
import 'package:buddy/views/screens/widget_add_modal_host.dart';
import 'package:cloud_firestore_platform_interface/cloud_firestore_platform_interface.dart';
import 'package:firebase_auth_platform_interface/firebase_auth_platform_interface.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:firebase_remote_config_platform_interface/firebase_remote_config_platform_interface.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'counting_firebase_fakes.dart';
import 'phase8_firestore_optimization_test.dart' show CountingTransactionBackend;

class _MemDownloadsSaver implements DownloadsSaver {
  int saves = 0;
  @override
  Future<bool> saveToDownloads({
    required String fileName,
    required List<int> bytes,
    String mimeType = 'text/csv',
  }) async {
    saves++;
    return true;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final fakeFirestore = CountingFirestorePlatform();
  final fakeAuth = FakeFirebaseAuthPlatform();
  final fakeRemoteConfig = FakeRemoteConfigPlatform();
  late Directory tempDir;

  setUpAll(() async {
    setupFirebaseCoreMocks();
    FirebaseFirestorePlatform.instance = fakeFirestore;
    FirebaseAuthPlatform.instance = fakeAuth;
    FirebaseRemoteConfigPlatform.instance = fakeRemoteConfig;
    await Firebase.initializeApp();
    await initializeDateFormatting('en', null);
  });

  setUp(() async {
    setupFakeGoogleSignInAndMethodChannels();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (call) async => tempDir.path,
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('dev.fluttercommunity.plus/share'),
      (call) async => 'success',
    );
    SharedPreferences.setMockInitialValues({
      'country_code': 'IN',
      'currency_code': 'INR',
    });
    tempDir = await Directory.systemTemp.createTemp('buddy_part_b_');
    AtomicFileStore.setBaseDirectoryForTesting(() async => tempDir);

    fakeFirestore.resetAll();
    fakeAuth.setCurrentUser(null);
    fakeRemoteConfig.resetAll();

    await TransactionRepository.instance.setBackendForTesting(null);
    await UserProfileRepository.instance.reset();
    await DebtService.instance.reset();
    await DraftService.resetSession();
    await CommitService.resetSession();
    DraftService.uidProviderForTesting = null;
    CommitService.uidProviderForTesting = null;
    ImportLimitsService.instance.resetForTesting();
    SyncStatusService.instance.reset();
    NetworkHelper.isOnline.value = true;
    NotificationService.isSupportedPlatformOverrideForTesting = true;
    AppInitHelper.dispose();
    AppClock.reset();
  });

  tearDown(() async {
    DraftService.cancelPendingTimers();
    await TransactionRepository.instance.reset();
    await UserProfileRepository.instance.reset();
    await DebtService.instance.reset();
    await CommitService.resetSession();
    DraftService.uidProviderForTesting = null;
    CommitService.uidProviderForTesting = null;
    ImportLimitsService.instance.resetForTesting();
    NotificationService.isSupportedPlatformOverrideForTesting = null;
    NetworkHelper.isOnline.value = true;
    await WidgetAddModalHost.syncSessionForUid(null);
    fakeFirestore.resetAll();
    await AtomicFileStore.flushPendingWritesForTesting();
    AtomicFileStore.setBaseDirectoryForTesting(null);
    AppClock.reset();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  void signInUser(String uid) {
    fakeAuth.setSignedInUid(uid);
    fakeFirestore.docs['users/$uid'] = {
      'name': 'User $uid',
      'email': '$uid@buddy.app',
      'currencyCode': 'INR',
      'countryCode': 'IN',
      'includeDebtsInHome': true,
      'languageCode': 'en',
      'hasExplicitlySelectedLanguage': false,
    };
  }

  void seedDistributedHistory(
    String uid, {
    required int totalCount,
    required DateTime now,
    int spanDays = 365,
  }) {
    final start = DateTime(now.year, now.month, now.day);
    for (var i = 0; i < totalCount; i++) {
      // Spread uniformly across [now - spanDays, now] so ~90/365 fall in a 90d window
      final daysAgo = (i * spanDays) ~/ totalCount;
      final dt = DateTime(
        start.year,
        start.month,
        start.day - daysAgo,
        9 + (i % 10),
        i % 60,
      );
      fakeFirestore.docs['users/$uid/transactions/doc_$i'] = {
        'amount': 25.0 + (i % 97),
        'type': (i % 3 == 0) ? 'income' : 'expense',
        'date': Timestamp.fromDate(dt),
        'note': 'Row $i',
        'category': (i % 3 == 0) ? 'Salary' : 'Food & Dining',
        'icon': 0xe237,
        'autoDetected': false,
        'createdAt': Timestamp.fromDate(dt),
      };
    }
  }

  group('1. Remote Config flags, clamping, and live zero-restart switching', () {
    test('defaults have windowed_listener_enabled=false and window_days=90 clamped 30..365', () async {
      final defaults = ImportLimitsService.combinedRemoteConfigDefaults;
      expect(defaults['windowed_listener_enabled'], isFalse);
      expect(defaults['window_days'], 90);

      expect(ImportLimitsConfig.validated(windowDays: 5).windowDays, 30);
      expect(ImportLimitsConfig.validated(windowDays: 30).windowDays, 30);
      expect(ImportLimitsConfig.validated(windowDays: 180).windowDays, 180);
      expect(ImportLimitsConfig.validated(windowDays: 999).windowDays, 365);
      expect(ImportLimitsConfig.validated(windowDays: 0).windowDays, 90);
      expect(ImportLimitsConfig.validated(windowDays: -12).windowDays, 90);

      fakeRemoteConfig.serverValues['windowed_listener_enabled'] = true;
      fakeRemoteConfig.serverValues['window_days'] = 10; // clamps to 30
      final cfg = await ImportLimitsService.instance.refreshFromRemoteConfig(
        force: true,
      );
      expect(cfg.windowedListenerEnabled, isTrue);
      expect(cfg.windowDays, 30);
    });

    test('flipping flag false->true->false and resizing windowDays works live without restart or migration writes', () async {
      final now = DateTime(2026, 11, 25, 14, 0);
      AppClock.setMockNow(now);
      const uid = 'uid_toggle';
      signInUser(uid);
      seedDistributedHistory(uid, totalCount: 120, now: now, spanDays: 360);

      // Start with flag OFF -> full listener attaches without date filter
      await TransactionRepository.instance.getAllTransactions(uid);
      expect(TransactionRepository.instance.isWindowedMode, isFalse);
      expect(TransactionRepository.instance.cachedTransactions.length, 120);
      final initialWrites = fakeFirestore.stats.writes;

      // Flip RC flag ON (window_days=60) dynamically without app restart
      fakeRemoteConfig.serverValues['windowed_listener_enabled'] = true;
      fakeRemoteConfig.serverValues['window_days'] = 60;
      await ImportLimitsService.instance.refreshFromRemoteConfig(
        force: true,
      );
      await TransactionRepository.instance.getAllTransactions(uid);
      expect(TransactionRepository.instance.isWindowedMode, isTrue);
      expect(TransactionRepository.instance.windowDays, 60);
      // Preserves already-loaded full data in older cache with zero migration writes
      expect(fakeFirestore.stats.writes, initialWrites);
      expect(TransactionRepository.instance.cachedTransactions.length, 120);

      // Flip back OFF -> full listener attaches cleanly without losing docs
      fakeRemoteConfig.serverValues['windowed_listener_enabled'] = false;
      await ImportLimitsService.instance.refreshFromRemoteConfig(
        force: true,
      );
      final allAfterOff = await TransactionRepository.instance.getAllTransactions(uid);
      expect(TransactionRepository.instance.isWindowedMode, isFalse);
      expect(allAfterOff.length, 120);
      expect(fakeFirestore.stats.writes, initialWrites);
    });
  });

  group('2. Aggregate lifetime summary, TTL, lazy paging, dedup & native sync', () {
    test('AggregateQuery returns exact totals & respects 15m TTL before refreshing', () async {
      var now = DateTime(2026, 11, 25, 10, 0);
      AppClock.setMockNow(now);
      const uid = 'uid_agg';
      signInUser(uid);
      seedDistributedHistory(uid, totalCount: 250, now: now, spanDays: 300);

      // Compute exact expected totals directly from seeded docs
      var expInc = 0.0;
      var expExp = 0.0;
      var expIncCount = 0;
      var expExpCount = 0;
      for (final entry in fakeFirestore.docs.entries) {
        if (!entry.key.startsWith('users/$uid/transactions/')) continue;
        final amt = (entry.value['amount'] as num).toDouble();
        if (entry.value['type'] == 'income') {
          expInc += amt;
          expIncCount++;
        } else {
          expExp += amt;
          expExpCount++;
        }
      }

      ImportLimitsService.instance.setConfigForTesting(
        const ImportLimitsConfig(windowedListenerEnabled: true, windowDays: 90),
      );
      await TransactionRepository.instance.getAllTransactions(uid);
      fakeFirestore.stats.reset();

      final s1 = await TransactionRepository.instance.getLifetimeSummary(uid);
      expect(s1.isFromAggregate, isTrue);
      expect(s1.totalIncome, closeTo(expInc, 1e-6));
      expect(s1.totalExpense, closeTo(expExp, 1e-6));
      expect(s1.incomeCount, expIncCount);
      expect(s1.expenseCount, expExpCount);
      expect(fakeFirestore.stats.aggregateCalls, 2); // income + expense agg

      // Within 15m TTL -> 0 additional server reads
      now = now.add(const Duration(minutes: 10));
      AppClock.setMockNow(now);
      final s2 = await TransactionRepository.instance.getLifetimeSummary(uid);
      expect(s2.balance, closeTo(expInc - expExp, 1e-6));
      expect(fakeFirestore.stats.aggregateCalls, 2);

      // Past 15m TTL -> refreshes via AggregateQuery
      now = now.add(const Duration(minutes: 10));
      AppClock.setMockNow(now);
      await TransactionRepository.instance.getLifetimeSummary(uid);
      expect(fakeFirestore.stats.aggregateCalls, 4);
    });

    test('ensureRangeLoaded pages ONLY missing older ranges, caches to AtomicFileStore, and persists across cold restart', () async {
      final now = DateTime(2026, 11, 25, 10, 0);
      AppClock.setMockNow(now);
      const uid = 'uid_paging';
      signInUser(uid);
      seedDistributedHistory(uid, totalCount: 365, now: now, spanDays: 365);

      ImportLimitsService.instance.setConfigForTesting(
        const ImportLimitsConfig(windowedListenerEnabled: true, windowDays: 90),
      );
      await TransactionRepository.instance.getAllTransactions(uid);
      final initialLoaded = TransactionRepository.instance.cachedTransactions.length;
      expect(initialLoaded, lessThan(130));
      expect(TransactionRepository.instance.hasLoadedCompleteHistory, isFalse);

      // Inside window -> 0 queries
      fakeFirestore.stats.reset();
      await TransactionRepository.instance.ensureRangeLoaded(
        uid,
        DateTime(2026, 11, 1),
        DateTime(2026, 11, 26),
      );
      expect(fakeFirestore.stats.queryGetCalls, 0);

      // Older range: Feb 2026
      final febStart = DateTime(2026, 2, 1);
      final febEnd = DateTime(2026, 3, 1);
      expect(TransactionRepository.instance.isRangeLoaded(febStart, febEnd), isFalse);
      await TransactionRepository.instance.ensureRangeLoaded(uid, febStart, febEnd);
      expect(TransactionRepository.instance.isRangeLoaded(febStart, febEnd), isTrue);
      expect(fakeFirestore.stats.queryGetCalls, 1);
      final afterFebCount = TransactionRepository.instance.cachedTransactions.length;
      expect(afterFebCount, greaterThan(initialLoaded));

      // Repeat Feb 2026 -> 0 queries
      await TransactionRepository.instance.ensureRangeLoaded(uid, febStart, febEnd);
      expect(fakeFirestore.stats.queryGetCalls, 1);

      // Simulate app kill & cold restart with persisted AtomicFileStore
      await TransactionRepository.instance.reset();
      await TransactionRepository.instance.getAllTransactions(uid);
      fakeFirestore.stats.reset();
      await TransactionRepository.instance.ensureRangeLoaded(uid, febStart, febEnd);
      expect(fakeFirestore.stats.queryGetCalls, 0);
      expect(TransactionRepository.instance.isRangeLoaded(febStart, febEnd), isTrue);
    });

    test('loadFullHistory, CsvService export, CSV range-only dedup, Undo, Debts & native hash lookup work seamlessly in windowed mode', () async {
      final now = DateTime(2026, 11, 25, 10, 0);
      AppClock.setMockNow(now);
      const uid = 'uid_features';
      signInUser(uid);

      // Seed 1 inside-window txn + 2 older txns (one 17.5.1-style with random doc ID & notificationHash, NO importBatchId)
      fakeFirestore.docs['users/$uid/transactions/recent_1'] = {
        'amount': 100.0,
        'type': 'expense',
        'date': Timestamp.fromDate(DateTime(2026, 11, 20, 12, 0)),
        'note': 'Coffee recent',
        'category': 'Food & Dining',
        'icon': 0xe237,
        'autoDetected': true,
        'notificationHash': 'hash_recent_1',
        'createdAt': Timestamp.fromDate(DateTime(2026, 11, 20, 12, 0)),
      };
      fakeFirestore.docs['users/$uid/transactions/legacy_1751_old'] = {
        'amount': 450.0,
        'type': 'expense',
        'date': Timestamp.fromDate(DateTime(2026, 3, 15, 10, 30)),
        'note': 'Old March dinner',
        'category': 'Food & Dining',
        'icon': 0xe237,
        'autoDetected': true,
        'notificationHash': 'hash_old_1751',
        'createdAt': Timestamp.fromDate(DateTime(2026, 3, 15, 10, 30)),
      };
      fakeFirestore.docs['users/$uid/transactions/old_jan'] = {
        'amount': 2000.0,
        'type': 'income',
        'date': Timestamp.fromDate(DateTime(2026, 1, 10, 9, 0)),
        'note': 'January Bonus',
        'category': 'Salary',
        'icon': 0xe237,
        'autoDetected': false,
        'createdAt': Timestamp.fromDate(DateTime(2026, 1, 10, 9, 0)),
      };

      ImportLimitsService.instance.setConfigForTesting(
        const ImportLimitsConfig(windowedListenerEnabled: true, windowDays: 90),
      );
      await TransactionRepository.instance.getAllTransactions(uid);
      final lifetime = await TransactionRepository.instance.getLifetimeSummary(uid);
      expect(lifetime.totalCount, 3);
      expect(lifetime.totalIncome, closeTo(2000.0, 1e-6));
      expect(lifetime.totalExpense, closeTo(550.0, 1e-6));

      // Native hash dedup:
      fakeFirestore.stats.reset();
      // 1) Recent hash -> in window memory -> 0 reads
      expect(
        await FirestoreService.instance.isDuplicateTransaction('hash_recent_1'),
        isTrue,
      );
      expect(fakeFirestore.stats.queryGetCalls, 0);

      // 2) Old 17.5.1 hash -> 1 targeted query miss lookup -> cached in memory -> retry costs 0 reads
      expect(
        await FirestoreService.instance.isDuplicateTransaction('hash_old_1751'),
        isTrue,
      );
      expect(fakeFirestore.stats.queryGetCalls, 1);
      expect(
        await FirestoreService.instance.isDuplicateTransaction('hash_old_1751'),
        isTrue,
      );
      expect(fakeFirestore.stats.queryGetCalls, 1);

      // 3) Unknown hash -> 1 targeted query -> negative cache prevents repeat reads
      expect(
        await FirestoreService.instance.isDuplicateTransaction('hash_never_seen'),
        isFalse,
      );
      expect(fakeFirestore.stats.queryGetCalls, 2);
      expect(
        await FirestoreService.instance.isDuplicateTransaction('hash_never_seen'),
        isFalse,
      );
      expect(fakeFirestore.stats.queryGetCalls, 2);

      // Clear March older cache back & verify CSV range-only dedup loads ONLY March!
      await TransactionRepository.instance.reset();
      await TransactionRepository.instance.clearAllStateForUid(uid);
      await TransactionRepository.instance.getAllTransactions(uid);
      await TransactionRepository.instance.ensureRangeLoaded(
        uid,
        DateTime(2026, 3, 14),
        DateTime(2026, 3, 17),
      );
      final marchPreview = CsvImportService.processBytes(
        utf8.encode(
          'Date,Type,Amount,Category,Note\n2026-03-15,Expense,450.00,Food & Dining,Old March dinner\n',
        ),
        fileName: 'march.csv',
        existingTransactions: TransactionRepository.instance.cachedTransactions,
        countryCode: 'IN',
      );
      expect(marchPreview.rows.single.isDuplicate, isTrue);
      // Verify Jan was NOT pulled into cache when only March was queried
      expect(
        TransactionRepository.instance.cachedTransactions.any((t) => t.id == 'old_jan'),
        isFalse,
      );

      // Load full history once for export & cache it -> repeat full export costs 0 reads
      fakeFirestore.stats.reset();
      final memSaver = _MemDownloadsSaver();
      final fullExportRes1 = await CsvService.exportTransactions(
        customSaver: memSaver,
      );
      expect(fullExportRes1.count, 3);
      final queriesAfterFirstExport = fakeFirestore.stats.queryGetCalls;
      expect(queriesAfterFirstExport, 1);
      final fullExportRes2 = await CsvService.exportTransactions(
        customSaver: memSaver,
      );
      expect(fullExportRes2.count, 3);
      expect(fakeFirestore.stats.queryGetCalls, queriesAfterFirstExport);

      // Undo imported batch without query reads
      await ExportManager.exportToJSON();
      final addBatchRes = await TransactionRepository.instance.addTransactionsBatch(uid, [
        TransactionModel(
          amount: 75,
          type: 'expense',
          date: DateTime(2026, 4, 1, 10, 0),
          category: 'Shopping',
          icon: 0xe237,
          importBatchId: 'batch_w1',
        ),
      ]);
      final beforeUndo = await TransactionRepository.instance.getLifetimeSummary(uid);
      expect(beforeUndo.totalCount, 4);

      await CommitService.saveBatchRecord(
        ImportBatchRecord(
          batchId: 'batch_w1',
          fileName: 'b.csv',
          startedAt: now,
          count: 1,
          committedCount: 1,
          isCompleted: true,
          committedDocIds: addBatchRes.writtenIds,
        ),
      );
      fakeFirestore.stats.reset();
      final backend = FirestoreCommitBackend();
      final undoRes = await CommitService.undoBatch(
        'batch_w1',
        backend: backend,
      );
      expect(undoRes.failedRemainingCount, 0);
      expect(fakeFirestore.stats.queryGetCalls, 0);
      final afterUndo = await TransactionRepository.instance.getLifetimeSummary(uid);
      expect(afterUndo.totalCount, 3);
      expect(afterUndo.totalExpense, closeTo(550.0, 1e-6));
    });
  });

  group('3. Cross-boundary moves, midnight/DST edges, two devices, offline & property tests', () {
    test('local midnight calendar boundary & DST transitions avoid off-by-one', () {
      // Nov 2, 2026 (day after US DST fall-back) minus 30 calendar days -> Oct 3, 2026 00:00:00
      final ws = TransactionRepository.computeWindowStart(
        DateTime(2026, 11, 2, 23, 59),
        30,
      );
      expect(ws, DateTime(2026, 10, 3, 0, 0, 0, 0));
      expect(ws.hour, 0);
      expect(ws.minute, 0);
    });

    test('boundary moves, two devices, offline writes & crash/kill keep exact lifetime balance', () async {
      final now = DateTime(2026, 11, 25, 12, 0);
      AppClock.setMockNow(now);
      const uid = 'uid_two_dev';
      signInUser(uid);

      final insideId = 'inside_1';
      final olderId = 'older_1';
      fakeFirestore.docs['users/$uid/transactions/$insideId'] = {
        'amount': 300.0,
        'type': 'expense',
        'date': Timestamp.fromDate(DateTime(2026, 11, 20, 10, 0)),
        'note': 'Inside txn',
        'category': 'Shopping',
        'icon': 0xe237,
        'createdAt': Timestamp.fromDate(DateTime(2026, 11, 20, 10, 0)),
      };
      fakeFirestore.docs['users/$uid/transactions/$olderId'] = {
        'amount': 1000.0,
        'type': 'income',
        'date': Timestamp.fromDate(DateTime(2026, 4, 10, 10, 0)),
        'note': 'Older txn',
        'category': 'Salary',
        'icon': 0xe237,
        'createdAt': Timestamp.fromDate(DateTime(2026, 4, 10, 10, 0)),
      };

      ImportLimitsService.instance.setConfigForTesting(
        const ImportLimitsConfig(windowedListenerEnabled: true, windowDays: 90),
      );
      await TransactionRepository.instance.getAllTransactions(uid);
      var summary = await TransactionRepository.instance.getLifetimeSummary(uid);
      expect(summary.totalIncome, closeTo(1000.0, 1e-6));
      expect(summary.totalExpense, closeTo(300.0, 1e-6));
      expect(summary.totalCount, 2);

      // 1) Local edit moves insideId across windowStart into older range (no double-count)
      await TransactionRepository.instance.updateTransactionMap(uid, insideId, {
        'date': DateTime(2026, 5, 5, 10, 0),
        'amount': 350.0,
      });
      await Future<void>.delayed(const Duration(milliseconds: 20));
      summary = await TransactionRepository.instance.getLifetimeSummary(uid);
      expect(summary.totalIncome, closeTo(1000.0, 1e-6));
      expect(summary.totalExpense, closeTo(350.0, 1e-6));
      expect(summary.totalCount, 2);

      // 2) Device 2 creates a brand-new inside-window doc
      await fakeFirestore
          .collection('users/$uid/transactions')
          .doc('dev2_new')
          .set({
        'amount': 200.0,
        'type': 'income',
        'date': Timestamp.fromDate(DateTime(2026, 11, 22, 10, 0)),
        'note': 'From Device 2',
        'category': 'Salary',
        'icon': 0xe237,
        'autoDetected': false,
        'createdAt': Timestamp.fromDate(now.add(const Duration(seconds: 1))),
      });
      await Future<void>.delayed(const Duration(milliseconds: 20));
      summary = await TransactionRepository.instance.getLifetimeSummary(uid);
      expect(summary.totalIncome, closeTo(1200.0, 1e-6));
      expect(summary.totalExpense, closeTo(350.0, 1e-6));
      expect(summary.totalCount, 3);

      // 3) Device 2 moves `dev2_new` OUTSIDE window -> listener drops it -> repo fetches by ID -> moves to older cache without subtracting from lifetime!
      await fakeFirestore
          .collection('users/$uid/transactions')
          .doc('dev2_new')
          .update({FieldPath(const ['date']): Timestamp.fromDate(DateTime(2026, 2, 14, 10, 0))});
      await Future<void>.delayed(const Duration(milliseconds: 30));
      summary = await TransactionRepository.instance.getLifetimeSummary(uid);
      expect(summary.totalIncome, closeTo(1200.0, 1e-6));
      expect(summary.totalCount, 3);

      // 4) Device 2 moves `olderId` INTO window (`createdAt` < aggregate.fetchedAt) -> repo never double counts!
      await fakeFirestore
          .collection('users/$uid/transactions')
          .doc(olderId)
          .update({FieldPath(const ['date']): Timestamp.fromDate(DateTime(2026, 11, 24, 10, 0))});
      await Future<void>.delayed(const Duration(milliseconds: 30));
      summary = await TransactionRepository.instance.getLifetimeSummary(uid);
      expect(summary.totalIncome, closeTo(1200.0, 1e-6));
      expect(summary.totalCount, 3);

      // 5) Offline add + app killed & reopened while still offline
      NetworkHelper.isOnline.value = false;
      await TransactionRepository.instance.addTransaction(
        uid,
        TransactionModel(
          amount: 50.0,
          type: 'expense',
          date: DateTime(2026, 11, 25, 11, 0),
          category: 'Other',
          icon: 0xe237,
        ),
      );
      summary = await TransactionRepository.instance.getLifetimeSummary(uid);
      expect(summary.totalExpense, closeTo(400.0, 1e-6));
      expect(summary.totalCount, 4);

      // Simulate OS kill and relaunch offline
      await TransactionRepository.instance.reset();
      await TransactionRepository.instance.getAllTransactions(uid);
      summary = await TransactionRepository.instance.getLifetimeSummary(uid);
      expect(summary.totalIncome, closeTo(1200.0, 1e-6));
      expect(summary.totalExpense, closeTo(400.0, 1e-6));
      expect(summary.totalCount, 4);
    });

    test('property test: random datasets and random add/edit/delete/import/undo/boundary sequences match Oracle in BOTH modes', () async {
      final now = DateTime(2026, 11, 25, 12, 0);
      AppClock.setMockNow(now);

      for (final windowed in [false, true]) {
        for (final seed in [42, 1337]) {
          fakeFirestore.resetAll();
          await TransactionRepository.instance.reset();
          final uid = 'prop_${windowed}_$seed';
          await TransactionRepository.instance.clearAllStateForUid(uid);
          signInUser(uid);

          ImportLimitsService.instance.setConfigForTesting(
            ImportLimitsConfig(
              windowedListenerEnabled: windowed,
              windowDays: 90,
            ),
          );

          final countingBackend = CountingTransactionBackend();
          await TransactionRepository.instance.setBackendForTesting(
            countingBackend,
            uidProvider: () => uid,
          );

          final rng = math.Random(seed);
          final oracle = <String, TransactionModel>{};

          // Seed 30 initial transactions spanning 240 days
          for (var i = 0; i < 30; i++) {
            final daysAgo = rng.nextInt(240);
            final dt = DateTime(now.year, now.month, now.day - daysAgo, 10, i % 60);
            final t = TransactionModel(
              id: 'seed_$i',
              amount: 10.0 + rng.nextInt(400),
              type: rng.nextBool() ? 'income' : 'expense',
              date: dt,
              note: 'Note $i',
              category: 'Food & Dining',
              icon: 0xe237,
              createdAt: dt,
            );
            countingBackend.storedTxns[t.id!] = t;
            oracle[t.id!] = t;
          }

          await TransactionRepository.instance.getAllTransactions(uid);
          countingBackend.emitTransactions();
          await Future<void>.delayed(Duration.zero);
          await TransactionRepository.instance.getLifetimeSummary(uid);

          final recentBatchIds = <List<String>>[];

          for (var step = 0; step < 35; step++) {
            final op = rng.nextInt(6);
            if (op == 0 || oracle.isEmpty) {
              // Local add (inside or outside window)
              final daysAgo = rng.nextBool() ? rng.nextInt(20) : 100 + rng.nextInt(120);
              final t = TransactionModel(
                amount: (15 + rng.nextInt(300)).toDouble(),
                type: rng.nextBool() ? 'income' : 'expense',
                date: DateTime(now.year, now.month, now.day - daysAgo, 11, step),
                note: 'Add $seed-$step',
                category: 'Shopping',
                icon: 0xe237,
                createdAt: now.add(Duration(seconds: step + 1)),
              );
              final id = await TransactionRepository.instance.addTransaction(uid, t);
              oracle[id] = t.copyWith(id: id);
            } else if (op == 1) {
              // Local edit (amount, type, possibly crossing windowStart!)
              final keys = oracle.keys.toList();
              final pickId = keys[rng.nextInt(keys.length)];
              final oldT = oracle[pickId]!;
              final newDaysAgo = rng.nextBool() ? rng.nextInt(15) : 110 + rng.nextInt(80);
              final updated = oldT.copyWith(
                amount: (20 + rng.nextInt(250)).toDouble(),
                type: rng.nextBool() ? 'income' : 'expense',
                date: DateTime(now.year, now.month, now.day - newDaysAgo, 14, 0),
              );
              await TransactionRepository.instance.updateTransaction(uid, updated);
              oracle[pickId] = updated;
            } else if (op == 2) {
              // Local delete
              final keys = oracle.keys.toList();
              final pickId = keys[rng.nextInt(keys.length)];
              await TransactionRepository.instance.deleteTransactionsBatch(uid, [pickId]);
              oracle.remove(pickId);
            } else if (op == 3) {
              // Batch import (mixed dates inside & outside window)
              final batch = List.generate(3, (k) {
                final daysAgo = (k == 0) ? 5 : 150 + k;
                return TransactionModel(
                  amount: 40.0 + k * 10,
                  type: (k % 2 == 0) ? 'expense' : 'income',
                  date: DateTime(now.year, now.month, now.day - daysAgo, 9, k),
                  note: 'Imp $seed-$step-$k',
                  category: 'Other',
                  icon: 0xe237,
                  importBatchId: 'imp_$step',
                  createdAt: now.add(Duration(seconds: step + 1)),
                );
              });
              final res = await TransactionRepository.instance.addTransactionsBatch(uid, batch);
              for (var k = 0; k < res.writtenIds.length; k++) {
                oracle[res.writtenIds[k]] = batch[k].copyWith(id: res.writtenIds[k]);
              }
              recentBatchIds.add(res.writtenIds);
            } else if (op == 4 && recentBatchIds.isNotEmpty) {
              // Undo earlier imported batch
              final batchIds = recentBatchIds.removeLast();
              final liveIds = batchIds.where(oracle.containsKey).toList();
              if (liveIds.isNotEmpty) {
                await TransactionRepository.instance.deleteTransactionsBatch(uid, liveIds);
                for (final id in liveIds) {
                  oracle.remove(id);
                }
              }
            } else {
              // Remote Device 2 create/edit/delete
              if (rng.nextBool() || oracle.isEmpty) {
                final remoteId = 'rem_${seed}_$step';
                final daysAgo = rng.nextInt(15);
                final rt = TransactionModel(
                  id: remoteId,
                  amount: 99.0,
                  type: 'expense',
                  date: DateTime(now.year, now.month, now.day - daysAgo, 16, 0),
                  note: 'Remote $seed-$step',
                  category: 'Bills',
                  icon: 0xe237,
                  createdAt: now.add(Duration(seconds: step + 1)),
                );
                countingBackend.storedTxns[remoteId] = rt;
                oracle[remoteId] = rt;
                countingBackend.emitTransactions();
              } else {
                final keys = oracle.keys.toList();
                final pickId = keys[rng.nextInt(keys.length)];
                final target = oracle[pickId]!;
                final inWindow = countingBackend.lastWatchWindowStart == null ||
                    !target.date.isBefore(countingBackend.lastWatchWindowStart!);
                if (inWindow && rng.nextBool()) {
                  // Remote Device 2 moves outside window
                  final moved = target.copyWith(
                    date: DateTime(now.year, now.month, now.day - 140, 8, 0),
                  );
                  countingBackend.storedTxns[pickId] = moved;
                  oracle[pickId] = moved;
                  countingBackend.emitTransactions();
                  await Future<void>.delayed(const Duration(milliseconds: 10));
                } else if (inWindow) {
                  // Remote Device 2 deletes an inside-window doc (detected live immediately)
                  countingBackend.storedTxns.remove(pickId);
                  oracle.remove(pickId);
                  countingBackend.emitTransactions();
                  await Future<void>.delayed(const Duration(milliseconds: 10));
                } else {
                  // Remote Device 2 deletes an older uncached doc: converges when aggregate TTL expires
                  countingBackend.storedTxns.remove(pickId);
                  oracle.remove(pickId);
                  AppClock.setMockNow(AppClock.now().add(const Duration(minutes: 16)));
                }
              }
            }
            await Future<void>.delayed(const Duration(milliseconds: 2));

            // Oracle assertion after every operation:
            var expInc = 0.0;
            var expExp = 0.0;
            var expIncCnt = 0;
            var expExpCnt = 0;
            for (final t in oracle.values) {
              if (t.type == 'income') {
                expInc += t.amount;
                expIncCnt++;
              } else {
                expExp += t.amount;
                expExpCnt++;
              }
            }
            final actualSummary = await TransactionRepository.instance.getLifetimeSummary(uid);
            expect(
              actualSummary.totalIncome,
              closeTo(expInc, 1e-6),
              reason: 'mode=$windowed seed=$seed step=$step income mismatch',
            );
            expect(
              actualSummary.totalExpense,
              closeTo(expExp, 1e-6),
              reason: 'mode=$windowed seed=$seed step=$step expense mismatch',
            );
            expect(
              actualSummary.totalCount,
              expIncCnt + expExpCnt,
              reason: 'mode=$windowed seed=$seed step=$step count mismatch',
            );
          }

          // Also verify a historical month period total after ensureRangeLoaded matches Oracle 100%
          final histStart = DateTime(2026, 6, 1);
          final histEnd = DateTime(2026, 7, 1);
          await TransactionRepository.instance.ensureRangeLoaded(uid, histStart, histEnd);
          final repoJune = TransactionRepository.instance.cachedTransactions
              .where((t) => !t.date.isBefore(histStart) && t.date.isBefore(histEnd))
              .fold<double>(0.0, (s, t) => s + t.amount);
          final oracleJune = oracle.values
              .where((t) => !t.date.isBefore(histStart) && t.date.isBefore(histEnd))
              .fold<double>(0.0, (s, t) => s + t.amount);
          expect(repoJune, closeTo(oracleJune, 1e-6));

          await TransactionRepository.instance.setBackendForTesting(null);
        }
      }
    });
  });

  group('4. Counting-fake benchmark: cold-start reads scale with O(window) across M = 500, 3,000, 10,000', () {
    test('measures exact cold-start server reads Before (full) vs After (windowed 90d) at M=500, 3000, 10000', () async {
      final now = DateTime(2026, 11, 25, 12, 0);
      AppClock.setMockNow(now);

      final reportLines = <String>[];

      for (final m in [500, 3000, 10000]) {
        // Measure Before (windowed_listener_enabled = false)
        fakeFirestore.resetAll();
        await TransactionRepository.instance.reset();
        final uidBefore = 'bench_before_$m';
        signInUser(uidBefore);
        seedDistributedHistory(uidBefore, totalCount: m, now: now, spanDays: 365);
        ImportLimitsService.instance.setConfigForTesting(
          const ImportLimitsConfig(windowedListenerEnabled: false),
        );
        fakeFirestore.stats.reset();
        await TransactionRepository.instance.getAllTransactions(uidBefore);
        final beforeReads = fakeFirestore.stats.serverReads;
        final beforeLoaded = TransactionRepository.instance.cachedTransactions.length;

        // Measure After (windowed_listener_enabled = true, window_days = 90)
        fakeFirestore.resetAll();
        await TransactionRepository.instance.reset();
        final uidAfter = 'bench_after_$m';
        signInUser(uidAfter);
        seedDistributedHistory(uidAfter, totalCount: m, now: now, spanDays: 365);
        ImportLimitsService.instance.setConfigForTesting(
          const ImportLimitsConfig(windowedListenerEnabled: true, windowDays: 90),
        );
        fakeFirestore.stats.reset();
        await TransactionRepository.instance.getAllTransactions(uidAfter);
        final windowReads = fakeFirestore.stats.serverReads;
        final afterLoaded = TransactionRepository.instance.cachedTransactions.length;
        final life = await TransactionRepository.instance.getLifetimeSummary(uidAfter);
        final totalWindowedReadsWithLifetime = fakeFirestore.stats.serverReads;

        expect(beforeLoaded, m);
        expect(life.totalCount, m);
        expect(afterLoaded, lessThan((m * 0.35).ceil()));
        expect(totalWindowedReadsWithLifetime, lessThan(beforeReads ~/ 2));

        reportLines.add(
          'BENCH M=$m: Before=$beforeReads reads ($beforeLoaded docs) | '
          'After=$windowReads window reads ($afterLoaded docs) + '
          '${totalWindowedReadsWithLifetime - windowReads} aggregate reads = '
          '$totalWindowedReadsWithLifetime total reads',
        );
      }

      for (final line in reportLines) {
        // ignore: avoid_print
        print(line);
      }
    });
  });
}
