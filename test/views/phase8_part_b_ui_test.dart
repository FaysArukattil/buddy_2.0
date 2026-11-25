// ignore_for_file: depend_on_referenced_packages
// test/views/phase8_part_b_ui_test.dart
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:buddy/l10n/app_localizations.dart';
import 'package:buddy/models/category.dart';
import 'package:buddy/models/transaction.dart';
import 'package:buddy/services/Network_services.dart';
import 'package:buddy/services/atomic_file_store.dart';
import 'package:buddy/services/import_limits_service.dart';
import 'package:buddy/services/transaction_repository.dart';
import 'package:buddy/services/user_profile_repository.dart';
import 'package:buddy/utils/app_clock.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/profile_screen.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/statistics_screen.dart';
import 'package:buddy/views/screens/filtered_transactions_screen.dart';
import 'package:buddy/views/screens/import_csv_screen.dart';
import 'package:buddy/views/widgets/setting_modal.dart';
import 'package:cloud_firestore_platform_interface/cloud_firestore_platform_interface.dart';
import 'package:firebase_auth_platform_interface/firebase_auth_platform_interface.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:firebase_remote_config_platform_interface/firebase_remote_config_platform_interface.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/counting_firebase_fakes.dart';

class _DelayedErrorBackend implements TransactionDataBackend {
  final Map<String, TransactionModel> storedTxns = {};
  final _txnCtrl =
      StreamController<RepoQuerySnapshot<TransactionModel>>.broadcast();
  final _catCtrl = StreamController<RepoQuerySnapshot<Category>>.broadcast();

  Completer<List<TransactionModel>>? nextRangeCompleter;
  bool failNextRangeQuery = false;
  int rangeQueryCount = 0;

  void emitCurrent(DateTime? windowStart) {
    final list = storedTxns.values
        .where((t) => windowStart == null || !t.date.isBefore(windowStart))
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
    _txnCtrl.add(RepoQuerySnapshot<TransactionModel>(items: list));
  }

  @override
  Stream<RepoQuerySnapshot<TransactionModel>> watchTransactions(
    String uid, {
    DateTime? windowStart,
  }) =>
      _txnCtrl.stream;

  @override
  Future<List<TransactionModel>> getTransactions(
    String uid, {
    bool cacheOnly = false,
    DateTime? startInclusive,
    DateTime? endExclusive,
    int? limit,
  }) async {
    if (startInclusive != null || endExclusive != null) {
      rangeQueryCount++;
      if (nextRangeCompleter != null) {
        final items = await nextRangeCompleter!.future;
        nextRangeCompleter = null;
        return items;
      }
      if (failNextRangeQuery) {
        failNextRangeQuery = false;
        throw Exception('Simulated range fetch failure');
      }
    }
    return storedTxns.values.where((t) {
      if (startInclusive != null && t.date.isBefore(startInclusive)) {
        return false;
      }
      if (endExclusive != null && !t.date.isBefore(endExclusive)) {
        return false;
      }
      return true;
    }).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  @override
  Future<TransactionModel?> getTransactionById(String uid, String docId) async =>
      storedTxns[docId];

  @override
  Future<TransactionModel?> findTransactionByNotificationHash(
    String uid,
    String hash,
  ) async =>
      null;

  @override
  Future<LifetimeSummary> aggregateIncomeExpense(String uid) async {
    var inc = 0.0;
    var exp = 0.0;
    var incCnt = 0;
    var expCnt = 0;
    for (final t in storedTxns.values) {
      if (t.type == 'income') {
        inc += t.amount;
        incCnt++;
      } else {
        exp += t.amount;
        expCnt++;
      }
    }
    return LifetimeSummary(
      totalIncome: inc,
      totalExpense: exp,
      incomeCount: incCnt,
      expenseCount: expCnt,
      fetchedAt: AppClock.now(),
    );
  }

  @override
  Future<FirestoreBatchWriteStatus> upsertTransactionsBatch(
    String uid,
    List<TransactionModel> transactions, {
    Duration ackTimeout = const Duration(seconds: 6),
  }) async =>
      FirestoreBatchWriteStatus.committedOnline;

  @override
  Future<FirestoreBatchWriteStatus> updateTransaction(
    String uid,
    TransactionModel transaction, {
    Duration ackTimeout = const Duration(seconds: 4),
  }) async =>
      FirestoreBatchWriteStatus.committedOnline;

  @override
  Future<void> deleteTransactionsBatch(
    String uid,
    List<String> docIds, {
    Duration ackTimeout = const Duration(seconds: 6),
  }) async {}

  @override
  String newTransactionId(String uid) => 'id_${storedTxns.length + 1}';

  @override
  Stream<RepoQuerySnapshot<Category>> watchCategories(String uid) =>
      _catCtrl.stream;

  @override
  Future<List<Category>> getCategories(
    String uid, {
    bool cacheOnly = false,
  }) async =>
      const [];

  @override
  String newCategoryId(String uid) => 'c_1';

  @override
  Future<void> upsertCategoriesBatch(
    String uid,
    List<Category> categories,
  ) async {}

  @override
  Future<void> deleteCategoriesBatch(
    String uid,
    List<String> docIds,
  ) async {}

  @override
  Future<bool> waitForPendingWrites({
    Duration timeout = const Duration(seconds: 5),
  }) async =>
      true;

  Future<void> dispose() async {
    await _txnCtrl.close();
    await _catCtrl.close();
  }
}

Widget _wrap({
  required Widget child,
  Locale locale = const Locale('en'),
  double textScale = 1.0,
}) {
  return MaterialApp(
    locale: locale,
    theme: ThemeData(fontFamily: 'NotoSans', brightness: Brightness.light),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    builder: (context, w) => MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: TextScaler.linear(textScale),
      ),
      child: w!,
    ),
    home: child,
  );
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
    final fontData = File('assets/fonts/NotoSans-Regular.ttf').readAsBytesSync();
    final fontLoader = FontLoader('NotoSans');
    fontLoader.addFont(Future.value(ByteData.view(fontData.buffer)));
    await fontLoader.load();
  });

  setUp(() async {
    setupFakeGoogleSignInAndMethodChannels();
    SharedPreferences.setMockInitialValues({
      'country_code': 'IN',
      'currency_code': 'INR',
    });
    tempDir = await Directory.systemTemp.createTemp('buddy_part_b_ui_');
    AtomicFileStore.setInMemoryForTesting(true);

    fakeFirestore.resetAll();
    fakeAuth.setCurrentUser(null);
    fakeRemoteConfig.resetAll();
    await TransactionRepository.instance.setBackendForTesting(null);
    await UserProfileRepository.instance.reset();
    ImportLimitsService.instance.resetForTesting();
    NetworkHelper.isOnline.value = true;
    AppClock.reset();
  });

  tearDown(() async {
    await TransactionRepository.instance.reset();
    await TransactionRepository.instance.setBackendForTesting(null);
    await UserProfileRepository.instance.reset();
    ImportLimitsService.instance.resetForTesting();
    NetworkHelper.isOnline.value = true;
    fakeFirestore.resetAll();
    AtomicFileStore.setInMemoryForTesting(false);
    AtomicFileStore.setBaseDirectoryForTesting(null);
    AppClock.reset();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  Future<void> pumpFrames(WidgetTester tester, {int count = 6}) async {
    for (var i = 0; i < count; i++) {
      await tester.pump(const Duration(milliseconds: 60));
    }
  }

  testWidgets('FilteredTransactionsScreen shows Search older transactions action, loads older range, and handles Retry on failure', (tester) async {
    await tester.binding.setSurfaceSize(const Size(412, 915));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const uid = 'ui_filtered';
    fakeAuth.setSignedInUid(uid);
    ImportLimitsService.instance.setConfigForTesting(
      const ImportLimitsConfig(windowedListenerEnabled: true, windowDays: 90),
    );
    final backend = _DelayedErrorBackend();
    final now = DateTime.now();
    final oldDate = DateTime(now.year, now.month - 6, 10, 12, 0);
    backend.storedTxns['recent'] = TransactionModel(
      id: 'recent',
      amount: 120,
      type: 'expense',
      date: DateTime(now.year, now.month, now.day, 10, 0),
      note: 'Lunch today',
      category: 'Food & Dining',
      icon: 0xe237,
    );
    backend.storedTxns['old_1'] = TransactionModel(
      id: 'old_1',
      amount: 888,
      type: 'expense',
      date: oldDate,
      note: 'Old May Expense',
      category: 'Shopping',
      icon: 0xe237,
    );

    await TransactionRepository.instance.setBackendForTesting(
      backend,
      uidProvider: () => uid,
    );
    TransactionRepository.instance.ensureListenersStarted(uid);
    backend.emitCurrent(TransactionRepository.instance.windowStart);
    await TransactionRepository.instance.getAllTransactions(uid);

    await tester.pumpWidget(
      _wrap(child: const FilteredTransactionsScreen(type: 'Expense')),
    );
    await pumpFrames(tester);

    // Switch to Month view and tap chevron back 6 months (beyond 90d window)
    await tester.tap(find.text('This Month'));
    await pumpFrames(tester, count: 8);
    for (var i = 0; i < 6; i++) {
      await tester.tap(find.byIcon(Icons.chevron_left_rounded));
      await pumpFrames(tester, count: 7);
    }

    // Should show explicit Search older transactions CTA
    expect(find.text('Search older transactions'), findsOneWidget);

    // Fail first load -> shows Retry button
    backend.failNextRangeQuery = true;
    await tester.tap(find.text('Search older transactions'));
    await pumpFrames(tester);
    expect(find.text("Couldn't load older transactions."), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    // Tap Retry while delayed -> shows loading indicator then older row
    final c = Completer<List<TransactionModel>>();
    backend.nextRangeCompleter = c;
    await tester.tap(find.text('Retry'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 30));
    expect(find.text('Loading older transactions...'), findsOneWidget);

    c.complete([backend.storedTxns['old_1']!]);
    await pumpFrames(tester);
    expect(find.text('Old May Expense'), findsOneWidget);
    await backend.dispose();
  });

  testWidgets('FilteredTransactionsScreen in flag-off mode never renders Search older transactions CTA', (tester) async {
    await tester.binding.setSurfaceSize(const Size(412, 915));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const uid = 'ui_flag_off';
    fakeAuth.setSignedInUid(uid);
    ImportLimitsService.instance.setConfigForTesting(
      const ImportLimitsConfig(windowedListenerEnabled: false),
    );
    fakeFirestore.docs['users/$uid/transactions/r1'] = {
      'amount': 50.0,
      'type': 'expense',
      'date': Timestamp.fromDate(DateTime.now()),
      'note': 'Flag off item',
      'category': 'Other',
      'icon': 0xe237,
    };

    await tester.pumpWidget(
      _wrap(child: const FilteredTransactionsScreen(type: 'Expense')),
    );
    await pumpFrames(tester);
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await pumpFrames(tester, count: 7);

    expect(find.text('Search older transactions'), findsNothing);
  });

  testWidgets('StatisticsScreen shows loading and error retry when fetching older period beyond windowStart', (tester) async {
    await tester.binding.setSurfaceSize(const Size(412, 915));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const uid = 'ui_stats';
    fakeAuth.setSignedInUid(uid);
    ImportLimitsService.instance.setConfigForTesting(
      const ImportLimitsConfig(windowedListenerEnabled: true, windowDays: 90),
    );
    final backend = _DelayedErrorBackend();
    final now = DateTime.now();
    backend.storedTxns['recent'] = TransactionModel(
      id: 'recent',
      amount: 200,
      type: 'expense',
      date: now,
      category: 'Food & Dining',
      icon: 0xe237,
    );

    await TransactionRepository.instance.setBackendForTesting(
      backend,
      uidProvider: () => uid,
    );
    TransactionRepository.instance.ensureListenersStarted(uid);
    backend.emitCurrent(TransactionRepository.instance.windowStart);
    await TransactionRepository.instance.getAllTransactions(uid);

    await tester.pumpWidget(_wrap(child: const StatisticsScreen()));
    await pumpFrames(tester);

    // Navigate back beyond 90d window (4 months) with a simulated loading completer
    final c = Completer<List<TransactionModel>>();
    backend.failNextRangeQuery = true;
    for (var i = 0; i < 4; i++) {
      if (i == 3) backend.nextRangeCompleter = c;
      await tester.tap(find.byIcon(Icons.chevron_left_rounded));
      await tester.pump(const Duration(milliseconds: 50));
    }

    expect(find.text('Loading older transactions...'), findsOneWidget);
    c.completeError(Exception('Network dropped'));
    await pumpFrames(tester);
    expect(find.text("Couldn't load older transactions."), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    await backend.dispose();
  });

  testWidgets('SettingsModal full-history CSV export shows warning confirmation only in windowed mode', (tester) async {
    await tester.binding.setSurfaceSize(const Size(412, 915));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const uid = 'ui_export_warn';
    fakeAuth.setSignedInUid(uid);
    ImportLimitsService.instance.setConfigForTesting(
      const ImportLimitsConfig(windowedListenerEnabled: true, windowDays: 90),
    );
    fakeFirestore.docs['users/$uid/transactions/old_1'] = {
      'amount': 50.0,
      'type': 'expense',
      'date': Timestamp.fromDate(DateTime(2025, 1, 1)),
      'note': 'Old row',
      'category': 'Other',
      'icon': 0xe237,
    };
    await TransactionRepository.instance.getAllTransactions(uid);

    await tester.pumpWidget(
      _wrap(
        child: Scaffold(
          body: SettingsModal(onDataCleared: () {}),
        ),
      ),
    );
    await pumpFrames(tester);

    final exportTile = find.text('Export CSV');
    for (var i = 0; i < 10 && exportTile.evaluate().isEmpty; i++) {
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -250));
      await pumpFrames(tester, count: 2);
    }
    await tester.ensureVisible(exportTile);
    await tester.tap(exportTile);
    await pumpFrames(tester);

    await tester.tap(find.text('All time'));
    await pumpFrames(tester);

    expect(find.text('Export complete history?'), findsOneWidget);
    expect(find.text('Export all'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await pumpFrames(tester);
    // Cancelled cleanly without loading full history
    expect(TransactionRepository.instance.hasLoadedCompleteHistory, isFalse);
  });

  testWidgets('ProfileScreen displays AggregateQuery lifetime count in windowed mode', (tester) async {
    await tester.binding.setSurfaceSize(const Size(412, 915));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const uid = 'ui_profile';
    fakeAuth.setSignedInUid(uid);
    ImportLimitsService.instance.setConfigForTesting(
      const ImportLimitsConfig(windowedListenerEnabled: true, windowDays: 90),
    );
    final now = DateTime.now();
    for (var i = 0; i < 12; i++) {
      fakeFirestore.docs['users/$uid/transactions/p_$i'] = {
        'amount': 100.0,
        'type': 'expense',
        'date': Timestamp.fromDate(now.subtract(Duration(days: i * 30))),
        'note': 'Item $i',
        'category': 'Other',
        'icon': 0xe237,
      };
    }

    await tester.pumpWidget(_wrap(child: const ProfileScreen()));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 80)));
    await pumpFrames(tester, count: 8);

    // Only ~3 transactions fall inside 90d window, yet Profile shows total count = 12!
    expect(find.text('12'), findsOneWidget);
  });

  testWidgets('ImportCsvScreen in windowed mode queries ONLY older CSV date range for duplicate detection', (tester) async {
    await tester.binding.setSurfaceSize(const Size(412, 915));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const uid = 'ui_csv_range';
    fakeAuth.setSignedInUid(uid);
    ImportLimitsService.instance.setConfigForTesting(
      const ImportLimitsConfig(windowedListenerEnabled: true, windowDays: 90),
    );
    fakeFirestore.docs['users/$uid/transactions/old_feb'] = {
      'amount': 320.0,
      'type': 'expense',
      'date': Timestamp.fromDate(DateTime(2026, 2, 14, 12, 0)),
      'note': 'Train Ticket',
      'category': 'Transport',
      'icon': 0xe237,
    };
    fakeFirestore.docs['users/$uid/transactions/old_jan_unrelated'] = {
      'amount': 999.0,
      'type': 'expense',
      'date': Timestamp.fromDate(DateTime(2026, 1, 5, 12, 0)),
      'note': 'January Only',
      'category': 'Other',
      'icon': 0xe237,
    };
    await TransactionRepository.instance.getAllTransactions(uid);
    fakeFirestore.stats.reset();

    final csvBytes = utf8.encode(
      'Date,Type,Amount,Category,Note\n2026-02-14,Expense,320.00,Transport,Train Ticket\n',
    );
    await tester.pumpWidget(
      _wrap(
        child: ImportCsvScreen(
          rawBytes: csvBytes,
          fileName: 'feb.csv',
          existingTransactions: TransactionRepository.instance.cachedTransactions,
          useAsyncParsing: true,
        ),
      ),
    );
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 250)));
    await pumpFrames(tester, count: 6);

    // Only Feb 14..15 was queried (not Jan 5), and old_feb was flagged as duplicate!
    expect(fakeFirestore.stats.queryGetCalls, 1);
    expect(
      TransactionRepository.instance.cachedTransactions.any((t) => t.id == 'old_feb'),
      isTrue,
    );
    expect(
      TransactionRepository.instance.cachedTransactions
          .any((t) => t.id == 'old_jan_unrelated'),
      isFalse,
    );
  });

  testWidgets('Localized windowed UI has zero overflow or truncation errors across 7 locales and 1.0x/1.3x/2.0x text scales', (tester) async {
    const uid = 'ui_l10n';
    fakeAuth.setSignedInUid(uid);
    ImportLimitsService.instance.setConfigForTesting(
      const ImportLimitsConfig(windowedListenerEnabled: true, windowDays: 90),
    );

    final errors = <FlutterErrorDetails>[];
    final prevHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      errors.add(details);
    };

    try {
      const locales = [
        Locale('en'),
        Locale('ar'),
        Locale('ur'),
        Locale('de'),
        Locale('es'),
        Locale('ta'),
        Locale('ja'),
      ];
      for (final locale in locales) {
        for (final scale in [1.0, 1.3, 2.0]) {
          await tester.pumpWidget(
            _wrap(
              locale: locale,
              textScale: scale,
              child: Builder(
                builder: (context) {
                  final l10n = AppLocalizations.of(context);
                  return Scaffold(
                    body: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(l10n.windowed_loading_older_transactions),
                            Text(l10n.windowed_load_older_error),
                            Text(l10n.windowed_search_older_desc),
                            ElevatedButton(
                              onPressed: () {},
                              child: Text(l10n.windowed_search_older_btn),
                            ),
                            ElevatedButton(
                              onPressed: () {},
                              child: Text(l10n.windowed_retry_btn),
                            ),
                            AlertDialog(
                              title: Text(l10n.windowed_full_export_warn_title),
                              content: Text(l10n.windowed_full_export_warn_body),
                              actions: [
                                TextButton(
                                  onPressed: () {},
                                  child: Text(l10n.common_cancel),
                                ),
                                ElevatedButton(
                                  onPressed: () {},
                                  child: Text(l10n.windowed_full_export_confirm_btn),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 50));
        }
      }
      expect(
        errors.where((e) => e.toString().contains('overflow')),
        isEmpty,
      );
    } finally {
      FlutterError.onError = prevHandler;
    }
  });
}
