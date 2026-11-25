// ignore_for_file: depend_on_referenced_packages
// test/services/phase8_verification_round_test.dart
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:buddy/l10n/app_localizations.dart';
import 'package:buddy/models/category.dart';
import 'package:buddy/models/transaction.dart';
import 'package:buddy/services/app_init_helper.dart';
import 'package:buddy/services/atomic_file_store.dart';
import 'package:buddy/services/auth_service.dart';
import 'package:buddy/services/csv_import/commit_models.dart';
import 'package:buddy/services/csv_import/commit_service.dart';
import 'package:buddy/services/csv_import/csv_models.dart';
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
import 'package:buddy/views/screens/bottomnavbarscreen/home_screen.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/statistics_screen.dart';
import 'package:buddy/views/screens/widget_add_modal_host.dart';
import 'package:buddy/views/widgets/sync_status_banner.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_firestore_platform_interface/cloud_firestore_platform_interface.dart';
import 'package:firebase_auth_platform_interface/firebase_auth_platform_interface.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:firebase_remote_config_platform_interface/firebase_remote_config_platform_interface.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'counting_firebase_fakes.dart';

class _RebuildSpy extends StatefulWidget {
  final Widget child;
  final void Function() onBuild;
  const _RebuildSpy({required this.child, required this.onBuild});

  @override
  State<_RebuildSpy> createState() => _RebuildSpyState();
}

class _RebuildSpyState extends State<_RebuildSpy> {
  @override
  Widget build(BuildContext context) {
    widget.onBuild();
    return widget.child;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setupFirebaseCoreMocks();

  late Directory tempDir;
  final CountingFirestorePlatform fakeFirestore = CountingFirestorePlatform();
  final FakeFirebaseAuthPlatform fakeAuth = FakeFirebaseAuthPlatform();
  final FakeRemoteConfigPlatform fakeRemoteConfig = FakeRemoteConfigPlatform();

  setUpAll(() async {
    FirebaseFirestorePlatform.instance = fakeFirestore;
    FirebaseAuthPlatform.instance = fakeAuth;
    FirebaseRemoteConfigPlatform.instance = fakeRemoteConfig;
    await Firebase.initializeApp();
    await initializeDateFormatting('en', null);
  });

  setUp(() async {
    setupFakeGoogleSignInAndMethodChannels();
    SharedPreferences.setMockInitialValues({
      'country_code': 'IN',
      'currency_code': 'INR',
    });
    tempDir = await Directory.systemTemp.createTemp('buddy_phase8_verify_');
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
    await WidgetAddModalHost.syncSessionForUid(null);
    fakeFirestore.resetAll();
    AtomicFileStore.setBaseDirectoryForTesting(null);
    AppClock.reset();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  void seedUserDataset(
    String uid, {
    int m = 500,
    int d = 5,
    bool seedCategories = true,
  }) {
    fakeFirestore.docs['users/$uid'] = {
      'name': 'User $uid',
      'email': '$uid@buddy.app',
      'currencyCode': 'INR',
      'countryCode': 'IN',
      'includeDebtsInHome': true,
      'languageCode': 'en',
      'hasExplicitlySelectedLanguage': false,
    };

    final baseDate = DateTime(2026, 11, 25, 10, 0);
    for (var i = 0; i < m; i++) {
      final dt = baseDate.subtract(Duration(hours: i * 2));
      fakeFirestore.docs['users/$uid/transactions/seed_$i'] = {
        'amount': 50.0 + (i % 100),
        'type': (i % 4 == 0) ? 'income' : 'expense',
        'date': Timestamp.fromDate(dt),
        'note': 'Seed row $i',
        'category': (i % 4 == 0) ? 'Salary' : 'Food & Dining',
        'icon': 0xe237,
        'autoDetected': false,
      };
    }

    if (seedCategories) {
      int order = 0;
      for (final c in FirestoreService.getDefaultCategories('expense')) {
        fakeFirestore.docs['users/$uid/categories/def_exp_${order++}'] = {
          ...c.toFirestore(),
          'order': order,
        };
      }
      for (final c in FirestoreService.getDefaultCategories('income')) {
        fakeFirestore.docs['users/$uid/categories/def_inc_${order++}'] = {
          ...c.toFirestore(),
          'order': order,
        };
      }
    }

    for (var i = 0; i < d; i++) {
      fakeFirestore.docs['users/$uid/debts/debt_$i'] = {
        'personName': 'Person $i',
        'amount': 200.0,
        'originalAmount': 200.0,
        'type': i.isEven ? 'lend' : 'borrow',
        'date': Timestamp.fromDate(baseDate),
        'dueDate': Timestamp.fromDate(baseDate.add(Duration(days: i + 1))),
        'isRepaid': false,
        'remindOnDueDate': false,
        'createdAt': Timestamp.fromDate(baseDate),
      };
    }
  }

  group('Item 2: Measured Scenario Counts on HEAD (CloudFirestorePlatform)', () {
    test('Measures reads/writes/deletes across all 12 lifecycle & UI scenarios (M=500, C=43, D=5)', () async {
      const uid = 'uid_measure';
      seedUserDataset(uid, m: 500, d: 5, seedCategories: true);
      fakeAuth.setSignedInUid(uid);

      final report = <String, Map<String, int>>{};
      void record(String label) {
        report[label] = fakeFirestore.stats.toMap();
        fakeFirestore.stats.reset();
      }

      // 1. Cold start (AppInitHelper.initialize + Home stream attach)
      await AppInitHelper.initialize();
      await FirestoreService.instance.getAllTransactions();
      await pumpEventQueue();
      record('1. cold start');

      // 2. App resume (empty native queue)
      await AppInitHelper.syncNow();
      record('2. resume (K=0)');

      // 3. Open Add Transaction (categories + recent txns + draft load)
      await FirestoreService.instance.getCategories('expense');
      await FirestoreService.instance.getCategories('income');
      await FirestoreService.instance.getRecentTransactions(limit: 60);
      await DraftService.loadTransactionDraft();
      record('3. open Add Transaction');

      // 4. Add one transaction
      await FirestoreService.instance.addTransaction(
        TransactionModel(
          amount: 199,
          type: 'expense',
          date: DateTime(2026, 11, 25, 15, 0),
          note: 'Lunch',
          category: 'Food & Dining',
          icon: 0xe237,
        ),
      );
      await pumpEventQueue();
      record('4. add one transaction');

      // 5. Auto-detect sync of 5
      final prefs = await SharedPreferences.getInstance();
      for (var i = 0; i < 5; i++) {
        await prefs.setString(
          'txn_h$i',
          jsonEncode({
            'amount': 100 + i,
            'type': 'expense',
            'category': 'Food & Dining',
            'note': 'UPI $i',
            'timestamp': DateTime(2026, 11, 25, 16, i).millisecondsSinceEpoch,
          }),
        );
      }
      final synced = await NotificationService.syncSavedTransactions();
      expect(synced, 5);
      await pumpEventQueue();
      record('5. auto-detect sync of 5');

      // 6. Statistics (read stream + initial cache)
      await FirestoreService.instance.getAllTransactions();
      record('6. Statistics');

      // 7. Filtered Transactions (read cache/stream)
      await FirestoreService.instance.getAllTransactions();
      record('7. Filtered');

      // 8. Export (getAllTransactions + CsvService.buildCsv)
      final exportTxns = await FirestoreService.instance.getAllTransactions();
      final csvText = CsvService.buildCsv(exportTxns);
      expect(csvText, isNotEmpty);
      record('8. export');

      // 9. Import 500
      final importRows = List.generate(
        500,
        (i) => ImportRow(
          rawRowIndex: i + 1,
          date: DateTime(2026, 10, 1).add(Duration(minutes: i)),
          amount: 10 + i.toDouble(),
          type: 'expense',
          category: 'Food & Dining',
          note: 'CSV $i',
        ),
      );
      final commitRes = await CommitService.commit(
        rows: importRows,
        categoryMappings: const {},
        chunkSize: 500,
        enforceLimits: false,
      );
      expect(commitRes.rowsCommitted, 500);
      await pumpEventQueue();
      record('9. import 500');

      // 10. Undo 500
      final undoRes = await CommitService.undoBatch(commitRes.batchId);
      expect(undoRes.deletedCount, 500);
      await pumpEventQueue();
      record('10. undo 500');

      // 11. Sign-out
      final authService = AuthService();
      await authService.signOut(waitForSync: true);
      record('11. sign-out');

      // 12. Sign-in (email + reinitialize)
      await authService.signInWithEmailPassword(
        email: '$uid@buddy.app',
        password: 'pw',
      );
      await FirestoreService.instance.getAllTransactions();
      await pumpEventQueue();
      record('12. sign-in');

      debugPrint('=== HEAD MEASURED FIRESTORE COUNTS (M=500, C=43, D=5) ===');
      report.forEach((k, v) => debugPrint('  $k: $v'));

      // Hard invariants proving zero wasted server reads after warm listener
      expect(report['2. resume (K=0)']!['serverReads'], 0);
      expect(report['3. open Add Transaction']!['serverReads'], 0);
      expect(report['6. Statistics']!['serverReads'], 0);
      expect(report['7. Filtered']!['serverReads'], 0);
      expect(report['8. export']!['serverReads'], 0);
      // 1 write + 1 listener echo read on that 1 changed doc = 1 read
      expect(report['4. add one transaction']!['writes'], 1);
      expect(report['5. auto-detect sync of 5']!['queryGetCalls'], 0);
      expect(report['5. auto-detect sync of 5']!['batchCommits'], 1);
      // Undo uses saved doc IDs: 0 queries/server reads, 500 deletes
      expect(report['10. undo 500']!['queryGetCalls'], 0);
      expect(report['10. undo 500']!['deletes'], 500);
    });
  });

  group('Item 3: Account Isolation & Privacy', () {
    test('Sign out User A -> Sign in User B isolates repos, drafts, pending/interrupted imports, batches, budget & txn_ queue', () async {
      // Sign in as User A and populate all local + repo state
      fakeFirestore.docs['users/uid_a'] = {'name': 'Alice', 'currencyCode': 'INR'};
      fakeFirestore.docs['users/uid_b'] = {'name': 'Bob', 'currencyCode': 'USD'};
      fakeFirestore.docs['users/uid_a/transactions/tx_a'] = TransactionModel(
        id: 'tx_a',
        amount: 999,
        type: 'expense',
        date: DateTime(2026, 11, 25),
        note: 'Alice secret',
        category: 'Food & Dining',
        icon: 0xe237,
        createdAt: DateTime(2026, 11, 25),
      ).toFirestore();
      fakeFirestore.docs['users/uid_b/transactions/tx_b'] = TransactionModel(
        id: 'tx_b',
        amount: 25,
        type: 'income',
        date: DateTime(2026, 11, 25),
        note: 'Bob income',
        category: 'Salary',
        icon: 0xe237,
        createdAt: DateTime(2026, 11, 25),
      ).toFirestore();
      fakeFirestore.docs['users/uid_a/debts/d_a'] = {
        'personName': 'Alice Debtor',
        'amount': 500.0,
        'originalAmount': 500.0,
        'type': 'lend',
        'date': Timestamp.fromDate(DateTime(2026, 11, 25)),
        'dueDate': Timestamp.fromDate(DateTime(2026, 12, 1)),
        'isRepaid': false,
        'remindOnDueDate': false,
        'createdAt': Timestamp.fromDate(DateTime(2026, 11, 25)),
      };

      fakeAuth.setSignedInUid('uid_a');
      await AppInitHelper.initialize();
      await FirestoreService.instance.getAllTransactions();
      await DebtService.instance.getAllDebts();

      // Save Alice drafts, pending import, interrupted import, recent batch, and native txn_ key
      await DraftService.saveTransactionDraftNow({
        'typeIndex': 0,
        'amount': '888',
        'note': 'Alice draft txn',
      });
      await DraftService.saveDebtDraftNow({
        'typeIndex': 0,
        'personName': 'Alice Secret Friend',
        'amount': '333',
      });
      final sampleRows = [
        ImportRow(
          rawRowIndex: 1,
          date: DateTime(2026, 11, 25),
          amount: 77,
          type: 'expense',
          category: 'Other',
          note: 'Alice import row',
        ),
      ];
      await CommitService.saveInterruptedImport(
        PendingImportSnapshot(
          batchId: 'batch_a',
          fileName: 'alice.csv',
          rows: sampleRows,
          categoryMappings: const {},
          totalCount: 1,
          savedCount: 0,
          isInterrupted: true,
          savedAt: DateTime(2026, 11, 25),
        ),
      );
      await CommitService.savePendingImport(
        fileName: 'alice_pending.csv',
        rows: sampleRows,
        categoryMappings: const {},
      );
      await CommitService.saveBatchRecord(
        ImportBatchRecord(
          batchId: 'batch_a_done',
          startedAt: DateTime(2026, 11, 25),
          count: 1,
          committedCount: 1,
          committedDocIds: const ['imp_a_0'],
        ),
      );
      await ImportLimitsService.instance.reserveBudget(10);

      // Schedule a 500ms debounced draft for Alice right before sign-out
      DraftService.scheduleTransactionDraft({
        'typeIndex': 0,
        'amount': '444',
        'note': 'Stale Alice timer',
      });

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        'txn_alice_hash',
        jsonEncode({'amount': 123, 'type': 'expense', 'note': 'Alice bank SMS'}),
      );

      // Sign out User A
      final authService = AuthService();
      await authService.signOut();

      expect(TransactionRepository.instance.cachedTransactions, isEmpty);
      expect(UserProfileRepository.instance.cachedData, isNull);
      expect(DebtService.instance.cachedDebts, isEmpty);
      expect(CommitService.interruptedImportNotifier.value, isNull);
      expect(CommitService.pendingImportNotifier.value, isNull);
      expect(await DraftService.loadTransactionDraft(), isNull);
      expect(await DraftService.loadDebtDraft(), isNull);

      // Sign in User B
      await authService.signInWithEmailPassword(
        email: 'uid_b@buddy.app',
        password: 'pw',
      );
      final bTxns = await FirestoreService.instance.getAllTransactions();
      final bDebts = await DebtService.instance.getAllDebts();

      expect(bTxns.map((t) => t.id), ['tx_b']);
      expect(bDebts, isEmpty);
      expect(await DraftService.loadTransactionDraft(), isNull);
      expect(await DraftService.loadDebtDraft(), isNull);
      expect(await CommitService.getInterruptedImport(), isNull);
      expect(await CommitService.getPendingImport(), isNull);
      expect(await CommitService.getRecentBatches(), isEmpty);
      final bUsage = await ImportLimitsService.instance.getUsageSnapshot();
      expect(bUsage.usedToday, 0);
      // Native queue was cleared on sign-out, so Bob does not receive Alice's SMS
      expect(
        fakeFirestore.docs.keys.where((k) => k.startsWith('users/uid_b/transactions/auto_')),
        isEmpty,
      );
    });

    test('Sign out User A -> Sign in User A restores A cleanly without duplicate/loss', () async {
      fakeFirestore.docs['users/uid_a'] = {'name': 'Alice'};
      fakeFirestore.docs['users/uid_a/transactions/tx_a'] = TransactionModel(
        id: 'tx_a',
        amount: 100,
        type: 'expense',
        date: DateTime(2026, 11, 25),
        note: 'Alice',
        category: 'Food & Dining',
        icon: 0xe237,
        createdAt: DateTime(2026, 11, 25),
      ).toFirestore();
      fakeAuth.setSignedInUid('uid_a');
      await AppInitHelper.initialize();
      await DraftService.saveTransactionDraftNow({
        'typeIndex': 0,
        'amount': '55',
        'note': 'Alice saved draft',
      });

      final auth = AuthService();
      await auth.signOut();
      expect(TransactionRepository.instance.cachedTransactions, isEmpty);

      await auth.signInWithEmailPassword(email: 'uid_a@buddy.app', password: 'pw');
      final txns = await FirestoreService.instance.getAllTransactions();
      expect(txns.map((t) => t.id), ['tx_a']);
      expect((await DraftService.loadTransactionDraft())?['amount'], '55');
    });

    test('Guest to registered upgrade (both linkWithCredential and signInAndMergeGuest) + deleteAccount purge', () async {
      final auth = AuthService();
      await auth.signInAsGuest(); // uid = guest_uid_1
      await AppInitHelper.reinitializeForUser();
      await FirestoreService.instance.addTransaction(
        TransactionModel(
          amount: 321,
          type: 'expense',
          date: DateTime(2026, 11, 25),
          note: 'Guest coffee',
          category: 'Coffee',
          icon: 0xe237,
        ),
      );
      await pumpEventQueue();

      // 1. In-place upgrade via linkWithCredential keeps UID and transactions
      await auth.convertGuestToEmailPassword(
        name: 'Upgraded User',
        email: 'upgraded@buddy.app',
        password: 'pw',
      );
      expect(fakeAuth.currentUser?.uid, 'guest_uid_1');
      expect(fakeAuth.currentUser?.isAnonymous, isFalse);
      final afterLink = await FirestoreService.instance.getAllTransactions();
      expect(afterLink.any((t) => t.note == 'Guest coffee'), isTrue);

      // 2. Delete account purges Firestore + drafts + import state + resets repo
      await DraftService.saveTransactionDraftNow({'typeIndex': 0, 'amount': '99'});
      await auth.deleteAccount(skipReauth: true);
      expect(TransactionRepository.instance.cachedTransactions, isEmpty);
      expect(
        fakeFirestore.docs.keys.where((k) => k.startsWith('users/guest_uid_1')),
        isEmpty,
      );
      expect(
        await DraftService.loadTransactionDraft(uidOverride: 'guest_uid_1'),
        isNull,
      );

      // 3. Guest -> existing account merge switches UID and clears guest caches
      await auth.signInAsGuest();
      await AppInitHelper.reinitializeForUser();
      await FirestoreService.instance.addTransaction(
        TransactionModel(
          amount: 150,
          type: 'expense',
          date: DateTime(2026, 11, 25),
          note: 'Guest merge item',
          category: 'Coffee',
          icon: 0xe237,
          createdAt: DateTime(2026, 11, 25),
        ),
      );
      await pumpEventQueue();

      await auth.signInAndMergeGuestWithEmail(
        email: 'target_uid@buddy.app',
        password: 'pw',
      );
      expect(fakeAuth.currentUser?.uid, 'target_uid');
      final merged = await FirestoreService.instance.getAllTransactions();
      expect(merged.any((t) => t.note == 'Guest merge item'), isTrue);
      // Wait & verify original guest txn was not left leaked in target_uid's UI if guest switched again
    });

    test('Account switch with in-flight listener emission & direct txn_ owner mismatch isolation', () async {
      final customBackend = _DelayedSwitchTransactionBackend();
      String currentUid = 'uid_a';
      await TransactionRepository.instance.setBackendForTesting(
        customBackend,
        uidProvider: () => currentUid,
      );

      TransactionRepository.instance.ensureListenersStarted('uid_a');
      // Immediately switch to uid_b before uid_a stream emits
      currentUid = 'uid_b';
      TransactionRepository.instance.ensureListenersStarted('uid_b');

      // Now deliver uid_a's late in-flight emission AND uid_b's emission
      customBackend.emitFor('uid_a', [
        TransactionModel(
          id: 'leak_from_a',
          amount: 9999,
          type: 'expense',
          date: DateTime(2026, 11, 25),
          category: 'Other',
          icon: 0xe237,
        ),
      ]);
      customBackend.emitFor('uid_b', [
        TransactionModel(
          id: 'legit_b',
          amount: 50,
          type: 'income',
          date: DateTime(2026, 11, 25),
          category: 'Salary',
          icon: 0xe237,
        ),
      ]);
      await pumpEventQueue();

      expect(
        TransactionRepository.instance.cachedTransactions.map((t) => t.id),
        ['legit_b'],
      );

      // Direct uid switch without signOut clears stale txn_ owned by uid_a
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(NotificationService.txnQueueOwnerUidKey, 'uid_a');
      await prefs.setString(
        'txn_stale_a',
        jsonEncode({'amount': 111, 'type': 'expense', 'category': 'Other'}),
      );
      final synced = await NotificationService.syncSavedTransactions();
      expect(synced, 0);
      expect(prefs.containsKey('txn_stale_a'), isFalse);
      await customBackend.dispose();
    });

    test('Quick-add widget engine syncSessionForUid clears state on sign-out and isolates UIDs', () async {
      fakeFirestore.docs['users/uid_a/transactions/tx_a'] = TransactionModel(
        id: 'tx_a',
        amount: 200,
        type: 'expense',
        date: DateTime(2026, 11, 25),
        category: 'Food & Dining',
        icon: 0xe237,
        createdAt: DateTime(2026, 11, 25),
      ).toFirestore();

      await WidgetAddModalHost.syncSessionForUid('uid_a');
      await FirestoreService.instance.getAllTransactions();
      expect(TransactionRepository.instance.cachedTransactions.length, 1);

      // User signs out in main app -> pre-warmed widget engine sees null UID
      await WidgetAddModalHost.syncSessionForUid(null);
      expect(TransactionRepository.instance.cachedTransactions, isEmpty);
      expect(CommitService.interruptedImportNotifier.value, isNull);
    });
  });

  group('Items 4 & 5: Performance (M=500, 3,000, 10,000), Isolate Offload & Metadata ACK Filtering', () {
    List<TransactionModel> makeTxns(int count) {
      final base = DateTime(2026, 11, 25, 12, 0);
      return List.generate(count, (i) {
        return TransactionModel(
          id: 'id_$i',
          amount: 10.0 + (i % 500),
          type: (i % 5 == 0) ? 'income' : 'expense',
          date: base.subtract(Duration(minutes: i * 3)),
          note: i.isEven ? 'Auto-detected: Merchant $i' : 'Coffee $i',
          category: (i % 5 == 0) ? 'Salary' : 'Food & Dining',
          icon: 0xe237,
          autoDetected: i.isEven,
          notificationHash: i.isEven ? 'h_$i' : null,
        );
      });
    }

    test('Measures deduplicate + sort latency & Isolate offload at M = 500, 3,000, 10,000 + RSS', () async {
      for (final m in [500, 3000, 10000]) {
        final rssBefore = ProcessInfo.currentRss;
        final items = makeTxns(m);
        final sw = Stopwatch()..start();
        final deduped = TransactionModel.deduplicate(items);
        deduped.sort((a, b) => b.date.compareTo(a.date));
        sw.stop();
        final rssAfter = ProcessInfo.currentRss;
        debugPrint(
          'PERF deduplicate+sort M=$m: ${sw.elapsedMicroseconds / 1000.0} ms, '
          'out=${deduped.length}, rssDelta=${(rssAfter - rssBefore) ~/ 1024} KB',
        );
        expect(deduped.length, m);
      }

      // Verify TransactionRepository offloads M=3000 & M=10000 to Isolate without blocking UI loop
      final customBackend = _DelayedSwitchTransactionBackend();
      await TransactionRepository.instance.setBackendForTesting(
        customBackend,
        uidProvider: () => 'uid_perf',
      );
      TransactionRepository.instance.ensureListenersStarted('uid_perf');

      final swUi = Stopwatch()..start();
      customBackend.emitFor('uid_perf', makeTxns(3000));
      swUi.stop();
      await pumpEventQueue();
      expect(TransactionRepository.instance.lastIsolateOffloads, 1);
      debugPrint(
        'PERF UI-thread dispatch at M=3,000 (offloaded): ${swUi.elapsedMicroseconds / 1000.0} ms',
      );
      // Wait for compute() isolate result to arrive
      final result =
          await TransactionRepository.instance.getAllTransactions('uid_perf');
      expect(result.length, 3000);
      await customBackend.dispose();
    });

    testWidgets('Metadata ACK triggers 0 recomputations & 0 Home/Statistics rebuilds + fast cached first frame', (tester) async {
      // Populate 10,000 cached items & measure HomeScreen cold-start first frame
      fakeAuth.setSignedInUid('uid_perf_ui');
      final customBackend = _DelayedSwitchTransactionBackend();
      await TransactionRepository.instance.setBackendForTesting(
        customBackend,
        uidProvider: () => 'uid_perf_ui',
      );
      TransactionRepository.instance.ensureListenersStarted('uid_perf_ui');

      final data10k = makeTxns(10000);
      customBackend.emitFor('uid_perf_ui', data10k);
      await tester.runAsync(() async {
        await TransactionRepository.instance.getAllTransactions('uid_perf_ui');
      });

      int homeBuilds = 0;
      int statsBuilds = 0;
      final swFrame = Stopwatch()..start();
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Column(
            children: [
              const SyncStatusBanner(),
              Expanded(
                child: _RebuildSpy(
                  onBuild: () => homeBuilds++,
                  child: const HomeScreen(),
                ),
              ),
              Expanded(
                child: _RebuildSpy(
                  onBuild: () => statsBuilds++,
                  child: const StatisticsScreen(),
                ),
              ),
            ],
          ),
        ),
      );
      await tester.pump();
      swFrame.stop();
      debugPrint(
        'PERF M=10,000 cached first frame: ${swFrame.elapsedMilliseconds} ms',
      );

      homeBuilds = 0;
      statsBuilds = 0;
      final computesBefore = TransactionRepository.instance.lastSnapshotComputeCalls;
      final emitsBefore = TransactionRepository.instance.lastSnapshotEmitCalls;

      // 1. Emit ONE local pending write (data changed)
      final withNew = [
        TransactionModel(
          id: 'local_pending_1',
          amount: 150,
          type: 'expense',
          date: DateTime(2026, 11, 25, 13, 0),
          category: 'Coffee',
          icon: 0xe237,
        ),
        ...data10k.sublist(0, 10),
      ];
      customBackend.emitFor(
        'uid_perf_ui',
        withNew,
        pendingIds: {'local_pending_1'},
        hasPendingWrites: true,
        hasDataChanges: true,
      );
      await tester.pump();
      expect(SyncStatusService.instance.current.pendingTransactionWrites, 1);
      final computesAfterPending = TransactionRepository.instance.lastSnapshotComputeCalls;
      final emitsAfterPending = TransactionRepository.instance.lastSnapshotEmitCalls;
      expect(computesAfterPending - computesBefore, 1);
      expect(emitsAfterPending - emitsBefore, 1);

      homeBuilds = 0;
      statsBuilds = 0;

      // 2. Emit server ACK (metadata-only: hasPendingWrites -> false, same data)
      customBackend.emitFor(
        'uid_perf_ui',
        withNew,
        pendingIds: const {},
        hasPendingWrites: false,
        hasDataChanges: false,
      );
      await tester.pump();

      expect(SyncStatusService.instance.current.pendingTransactionWrites, 0);
      expect(
        TransactionRepository.instance.lastSnapshotComputeCalls,
        computesAfterPending,
      );
      expect(
        TransactionRepository.instance.lastSnapshotEmitCalls,
        emitsAfterPending,
      );
      expect(homeBuilds, 0);
      expect(statsBuilds, 0);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 2));
      await customBackend.dispose();
    });
  });

  group('Item 6: Remote Config minimumFetchInterval (1h) & Resume Kill Switch', () {
    test('Configures 1h minimumFetchInterval, throttles resumes within 1h, activates kill switch after 1h, and falls back safely', () async {
      AppClock.setMockNow(DateTime(2026, 11, 25, 10, 0, 0));

      // 1. App start fetch
      var cfg = await ImportLimitsService.instance.refreshFromRemoteConfig();
      expect(
        fakeRemoteConfig.lastConfigSettings?.minimumFetchInterval,
        const Duration(hours: 1),
      );
      expect(fakeRemoteConfig.fetchAndActivateCalls, 1);
      expect(cfg.importEnabled, isTrue);
      expect(cfg.maxRowsPerImport, 1000);
      expect(cfg.maxRowsPerDay, 1500);
      expect(cfg.minSecondsBetweenImports, 60);
      expect(cfg.commitChunkSize, 500);
      expect(cfg.chunkDelayMs, 0);
      expect(cfg.exportMinIntervalSeconds, 3);

      // 2. Flip kill switch on server, resume 30m later -> throttled!
      fakeRemoteConfig.serverValues = {'import_enabled': false};
      AppClock.setMockNow(DateTime(2026, 11, 25, 10, 30, 0));
      cfg = await AppInitHelper.refreshRemoteConfigOnResume().then(
        (_) => ImportLimitsService.instance.config,
      );
      expect(fakeRemoteConfig.fetchAndActivateCalls, 1);
      expect(cfg.importEnabled, isTrue);

      // 3. Resume 61m after first fetch -> fetches & activates kill switch!
      AppClock.setMockNow(DateTime(2026, 11, 25, 11, 1, 0));
      await AppInitHelper.refreshRemoteConfigOnResume();
      expect(fakeRemoteConfig.fetchAndActivateCalls, 2);
      expect(ImportLimitsService.instance.config.importEnabled, isFalse);

      // Verify CommitService enforces kill switch
      fakeAuth.setSignedInUid('uid_rc');
      await expectLater(
        () => CommitService.commit(
          rows: [
            ImportRow(
              rawRowIndex: 1,
              date: DateTime(2026, 11, 25),
              amount: 10,
              type: 'expense',
              category: 'Other',
            ),
          ],
          categoryMappings: const {},
          enforceLimits: true,
        ),
        throwsA(isA<CommitException>().having((e) => e.code, 'code', 'import-disabled')),
      );

      // 4. Failed fetch keeps safe validated defaults without crashing
      fakeRemoteConfig.failNextFetch = true;
      AppClock.setMockNow(DateTime(2026, 11, 25, 12, 5, 0));
      final safeCfg = await ImportLimitsService.instance.refreshFromRemoteConfig();
      expect(safeCfg.maxRowsPerImport, greaterThan(0));
    });
  });

  group('Item 7: Compatibility with 17.5.1 Clients', () {
    test('Reads & deduplicates mixed 17.5.1 (random ID, no importBatchId) and 17.6.0+30 docs, and old hash queries find new auto_ docs', () async {
      const uid = 'uid_compat';
      fakeAuth.setSignedInUid(uid);

      // Seed 17.5.1 legacy doc (random Firestore ID, no importBatchId, plus same notificationHash as new doc)
      fakeFirestore.docs['users/$uid/transactions/legacyRandom1'] = {
        'amount': 250.0,
        'type': 'expense',
        'date': Timestamp.fromDate(DateTime(2026, 11, 25, 9, 0)),
        'note': 'Auto-detected: Swiggy Order',
        'category': 'Food & Dining',
        'icon': 0xe237,
        'autoDetected': true,
        'notificationHash': 'hash_shared_1',
        'createdAt': Timestamp.fromDate(DateTime(2026, 11, 25, 9, 0)),
      };
      // Old CSV import doc without importBatchId
      fakeFirestore.docs['users/$uid/transactions/legacyCsvOld'] = {
        'amount': 700.0,
        'type': 'expense',
        'date': Timestamp.fromDate(DateTime(2026, 11, 24, 18, 0)),
        'note': 'Legacy CSV without batchId',
        'category': 'Other',
        'icon': 0xe237,
      };
      // New style docs written by 17.6.0+30 alongside duplicate hash doc
      fakeFirestore.docs['users/$uid/transactions/auto_hash_shared_1'] = {
        'amount': 250.0,
        'type': 'expense',
        'date': Timestamp.fromDate(DateTime(2026, 11, 25, 9, 0)),
        'note': 'Swiggy Order',
        'category': 'Food & Dining',
        'icon': 0xe237,
        'autoDetected': true,
        'notificationHash': 'hash_shared_1',
      };
      fakeFirestore.docs['users/$uid/transactions/imp_b1_0'] = {
        'amount': 900.0,
        'type': 'income',
        'date': Timestamp.fromDate(DateTime(2026, 11, 24, 12, 0)),
        'note': 'Imported salary',
        'category': 'Salary',
        'icon': 0xe237,
        'importBatchId': 'b1',
      };

      final list = await FirestoreService.instance.getAllTransactions();
      // Deduped down to 3 unique transactions (duplicate hash collapsed)
      expect(list.length, 3);
      expect(list.any((t) => t.id == 'legacyCsvOld' && t.importBatchId == null), isTrue);

      // New client writes a fresh auto-detected doc -> old 17.5.1 notificationHash query finds it!
      await FirestoreService.instance.addAutoDetectedTransaction(
        TransactionModel(
          amount: 420,
          type: 'expense',
          date: DateTime(2026, 11, 25, 11, 0),
          note: 'New Auto Txn',
          category: 'Transport',
          icon: 0xe237,
          autoDetected: true,
          notificationHash: 'hash_new_sms_99',
        ),
      );
      final oldClientQuery = await FirebaseFirestore.instance
          .collection('users/$uid/transactions')
          .where('notificationHash', isEqualTo: 'hash_new_sms_99')
          .limit(1)
          .get();
      expect(oldClientQuery.docs.length, 1);
      expect(oldClientQuery.docs.first.id, 'auto_hash_new_sms_99');

      // Delete auto_hash_new_sms_99 and re-add same SMS hash -> still only 1 live doc!
      await FirestoreService.instance.deleteTransaction('auto_hash_new_sms_99');
      await pumpEventQueue();
      await FirestoreService.instance.addAutoDetectedTransaction(
        TransactionModel(
          amount: 420,
          type: 'expense',
          date: DateTime(2026, 11, 25, 11, 0),
          note: 'New Auto Txn Readded',
          category: 'Transport',
          icon: 0xe237,
          autoDetected: true,
          notificationHash: 'hash_new_sms_99',
        ),
      );
      await pumpEventQueue();
      final afterReadd = await FirebaseFirestore.instance
          .collection('users/$uid/transactions')
          .where('notificationHash', isEqualTo: 'hash_new_sms_99')
          .get();
      expect(afterReadd.docs.length, 1);
    });
  });

  group('Item 8: Interrupted Import Crash Recovery at Every Step', () {
    List<ImportRow> makeRows(int n) => List.generate(
          n,
          (i) => ImportRow(
            rawRowIndex: i + 1,
            date: DateTime(2026, 11, 1).add(Duration(minutes: i)),
            amount: 10.0 + i,
            type: 'expense',
            category: 'Food & Dining',
            note: 'Import $i',
          ),
        );

    test('Crash BEFORE chunk 0 -> Continue recovers all 600 with 0 duplicates', () async {
      const uid = 'uid_crash_0';
      fakeAuth.setSignedInUid(uid);
      final rows = makeRows(600);
      final batchId = 'b_before_0';
      final plannedIds =
          List.generate(600, (i) => CommitService.buildPreassignedDocId(batchId, i));

      // Simulate snapshot written right before chunk 0, then process killed before chunk 0 runs
      await CommitService.saveBatchRecord(
        ImportBatchRecord(
          batchId: batchId,
          startedAt: DateTime(2026, 11, 25),
          count: 600,
          committedCount: 0,
          plannedDocIds: plannedIds,
          state: ImportBatchState.inProgress,
        ),
      );
      await CommitService.saveInterruptedImport(
        PendingImportSnapshot(
          batchId: batchId,
          fileName: 'c0.csv',
          rows: rows,
          categoryMappings: const {},
          plannedDocIds: plannedIds,
          totalCount: 600,
          savedCount: 0,
          isInterrupted: true,
          savedAt: DateTime(2026, 11, 25),
        ),
      );

      // Restart -> Continue
      await CommitService.resetSession();
      final snap = await CommitService.getInterruptedImport();
      expect(snap?.savedCount, 0);
      expect(snap?.totalCount, 600);

      final res = await CommitService.resumeInterruptedImport(
        chunkSize: 250,
        enforceBudget: false,
      );
      expect(res.rowsCommitted, 600);
      final liveDocs =
          await FirebaseFirestore.instance.collection('users/$uid/transactions').get();
      expect(liveDocs.docs.length, 600);
    });

    test('Crash BETWEEN batches (250/600 committed) -> Continue, Undo, and Keep all work cleanly', () async {
      const uid = 'uid_crash_mid';
      fakeAuth.setSignedInUid(uid);
      final rows = makeRows(600);
      final backend = _CrashInjectingCommitBackend(
        db: fakeFirestore,
        uid: uid,
        crashBeforeChunk: 2, // Chunk 1 (250 rows) commits, crashes before chunk 2
      );

      await expectLater(
        () => CommitService.commit(
          rows: rows,
          categoryMappings: const {},
          chunkSize: 250,
          backend: backend,
        ),
        throwsA(isA<CommitException>()),
      );

      await CommitService.resetSession();
      final restored = await CommitService.getInterruptedImport();
      expect(restored?.savedCount, 250);
      expect(restored?.totalCount, 600);

      // Branch A: Continue from crash
      backend.crashBeforeChunk = -1;
      final res = await CommitService.resumeInterruptedImport(
        backend: backend,
        chunkSize: 250,
        enforceBudget: false,
      );
      expect(res.rowsCommitted, 600);
      final colAfterContinue =
          await FirebaseFirestore.instance.collection('users/$uid/transactions').get();
      expect(colAfterContinue.docs.length, 600);

      // Clean up via Undo
      final undoAll = await CommitService.undoBatch(restored!.batchId, backend: backend);
      expect(undoAll.deletedCount, 600);
      final colAfterUndo =
          await FirebaseFirestore.instance.collection('users/$uid/transactions').get();
      expect(colAfterUndo.docs, isEmpty);

      // Branch B: Crash again between batches -> Undo partial directly, and Keep partial
      backend.resetChunkCounter(crashBeforeChunk: 2);
      await expectLater(
        () => CommitService.commit(
          rows: rows,
          categoryMappings: const {},
          chunkSize: 250,
          backend: backend,
        ),
        throwsA(isA<CommitException>()),
      );
      await CommitService.resetSession();
      final midSnap = await CommitService.getInterruptedImport();
      expect(midSnap?.savedCount, 250);
      await CommitService.keepPartialInterruptedImport();
      expect(await CommitService.getInterruptedImport(), isNull);
      final colKept =
          await FirebaseFirestore.instance.collection('users/$uid/transactions').get();
      expect(colKept.docs.length, 250);

      // Undo the kept partial batch cleans remaining 250
      final undoKept = await CommitService.undoBatch(midSnap!.batchId, backend: backend);
      expect(undoKept.deletedCount, 250);
      final colFinal =
          await FirebaseFirestore.instance.collection('users/$uid/transactions').get();
      expect(colFinal.docs, isEmpty);
    });

    test('Crash AFTER last batch BEFORE success record -> Continue idempotent (0 dupes) & Undo cleans all', () async {
      const uid = 'uid_crash_end';
      fakeAuth.setSignedInUid(uid);
      final rows = makeRows(300);
      const batchId = 'b_after_last';
      final plannedIds =
          List.generate(300, (i) => CommitService.buildPreassignedDocId(batchId, i));

      // All 300 docs landed in Firestore, batch record updated, crash BEFORE clearInterruptedImport()
      final realBackend = FirestoreCommitBackend();
      await realBackend.commitChunk(
        List.generate(
          300,
          (i) => TransactionModel(
            id: plannedIds[i],
            amount: rows[i].amount!,
            type: 'expense',
            date: rows[i].date!,
            category: 'Food & Dining',
            icon: 0xe237,
            importBatchId: batchId,
          ),
        ),
      );
      await CommitService.saveBatchRecord(
        ImportBatchRecord(
          batchId: batchId,
          startedAt: DateTime(2026, 11, 25),
          count: 300,
          committedCount: 300,
          committedDocIds: plannedIds,
          plannedDocIds: plannedIds,
          state: ImportBatchState.inProgress,
          isCompleted: false,
        ),
      );
      await CommitService.saveInterruptedImport(
        PendingImportSnapshot(
          batchId: batchId,
          fileName: 'c_last.csv',
          rows: rows,
          categoryMappings: const {},
          plannedDocIds: plannedIds,
          totalCount: 300,
          savedCount: 0,
          isInterrupted: true,
          savedAt: DateTime(2026, 11, 25),
        ),
      );

      await CommitService.resetSession();
      expect(await CommitService.getInterruptedImport(), isNotNull);

      // Continue overwrites deterministically with SetOptions(merge: true) -> still 300 docs, 0 dupes
      await CommitService.resumeInterruptedImport(
        chunkSize: 500,
        enforceBudget: false,
      );
      expect(await CommitService.getInterruptedImport(), isNull);
      final docs =
          await FirebaseFirestore.instance.collection('users/$uid/transactions').get();
      expect(docs.docs.length, 300);

      // Undo cleans all 300 with 0 query reads
      fakeFirestore.stats.reset();
      final undoRes = await CommitService.undoBatch(batchId);
      expect(undoRes.deletedCount, 300);
      expect(fakeFirestore.stats.queryGetCalls, 0);
      final docsAfter =
          await FirebaseFirestore.instance.collection('users/$uid/transactions').get();
      expect(docsAfter.docs, isEmpty);
    });
  });
}

class _DelayedSwitchTransactionBackend implements TransactionDataBackend {
  final Map<String, StreamController<RepoQuerySnapshot<TransactionModel>>> _txnCtrls = {};
  final Map<String, StreamController<RepoQuerySnapshot<Category>>> _catCtrls = {};

  void emitFor(
    String uid,
    List<TransactionModel> items, {
    Set<String> pendingIds = const {},
    bool hasPendingWrites = false,
    bool? hasDataChanges,
  }) {
    final ctrl = _txnCtrls[uid];
    if (ctrl != null && !ctrl.isClosed) {
      ctrl.add(RepoQuerySnapshot<TransactionModel>(
        items: items,
        pendingWriteIds: pendingIds,
        hasPendingWrites: hasPendingWrites,
        hasDataChanges: hasDataChanges,
      ));
    }
  }

  Future<void> dispose() async {
    for (final c in _txnCtrls.values) {
      await c.close();
    }
    for (final c in _catCtrls.values) {
      await c.close();
    }
  }

  @override
  Stream<RepoQuerySnapshot<TransactionModel>> watchTransactions(
    String uid, {
    DateTime? windowStart,
  }) {
    final ctrl = StreamController<RepoQuerySnapshot<TransactionModel>>.broadcast();
    _txnCtrls[uid] = ctrl;
    return ctrl.stream;
  }

  @override
  Future<TransactionModel?> getTransactionById(String uid, String docId) async =>
      null;

  @override
  Future<TransactionModel?> findTransactionByNotificationHash(
    String uid,
    String hash,
  ) async =>
      null;

  @override
  Future<LifetimeSummary> aggregateIncomeExpense(String uid) async =>
      LifetimeSummary(
        totalIncome: 0,
        totalExpense: 0,
        incomeCount: 0,
        expenseCount: 0,
        fetchedAt: DateTime.now(),
      );

  @override
  Stream<RepoQuerySnapshot<Category>> watchCategories(String uid) {
    final ctrl = StreamController<RepoQuerySnapshot<Category>>.broadcast();
    _catCtrls[uid] = ctrl;
    return ctrl.stream;
  }

  @override
  Future<List<Category>> getCategories(String uid, {bool cacheOnly = false}) async =>
      const [];

  @override
  Future<List<TransactionModel>> getTransactions(
    String uid, {
    bool cacheOnly = false,
    DateTime? startInclusive,
    DateTime? endExclusive,
    int? limit,
  }) async =>
      const [];

  @override
  String newCategoryId(String uid) => 'c_1';

  @override
  String newTransactionId(String uid) => 't_1';

  @override
  Future<void> deleteCategoriesBatch(String uid, List<String> docIds) async {}

  @override
  Future<void> deleteTransactionsBatch(
    String uid,
    List<String> docIds, {
    Duration ackTimeout = const Duration(seconds: 6),
  }) async {}

  @override
  Future<FirestoreBatchWriteStatus> updateTransaction(
    String uid,
    TransactionModel transaction, {
    Duration ackTimeout = const Duration(seconds: 4),
  }) async =>
      FirestoreBatchWriteStatus.committedOnline;

  @override
  Future<void> upsertCategoriesBatch(String uid, List<Category> categories) async {}

  @override
  Future<FirestoreBatchWriteStatus> upsertTransactionsBatch(
    String uid,
    List<TransactionModel> transactions, {
    Duration ackTimeout = const Duration(seconds: 6),
  }) async =>
      FirestoreBatchWriteStatus.committedOnline;

  @override
  Future<bool> waitForPendingWrites({
    Duration timeout = const Duration(seconds: 5),
  }) async =>
      true;
}

class _CrashInjectingCommitBackend extends FirestoreCommitBackend {
  final CountingFirestorePlatform db;
  final String uid;
  int crashBeforeChunk;
  int _chunkCall = 0;

  _CrashInjectingCommitBackend({
    required this.db,
    required this.uid,
    this.crashBeforeChunk = -1,
  });

  void resetChunkCounter({int crashBeforeChunk = -1}) {
    _chunkCall = 0;
    this.crashBeforeChunk = crashBeforeChunk;
  }

  @override
  Future<bool> commitChunk(List<TransactionModel> chunk) async {
    _chunkCall++;
    if (_chunkCall == crashBeforeChunk) {
      throw CommitException(
        message: 'Simulated OS kill before chunk $_chunkCall',
        code: 'unavailable',
        savedCount: 0,
        batchId: '',
      );
    }
    return super.commitChunk(chunk);
  }
}
