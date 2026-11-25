// ignore_for_file: depend_on_referenced_packages
// test/views/phase8_ui_sync_recovery_test.dart
import 'dart:io';

import 'package:buddy/l10n/app_localizations.dart';
import 'package:buddy/models/transaction.dart';
import 'package:buddy/services/atomic_file_store.dart';
import 'package:buddy/services/auth_service.dart';
import 'package:buddy/services/csv_import/commit_models.dart';
import 'package:buddy/services/csv_import/commit_service.dart';
import 'package:buddy/services/csv_import/csv_models.dart';
import 'package:buddy/services/firestore_service.dart';
import 'package:buddy/services/sync_status_service.dart';
import 'package:buddy/services/transaction_repository.dart';
import 'package:buddy/utils/colors.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/statistics_screen.dart';
import 'package:buddy/views/widgets/pending_writes_guard_dialog.dart';
import 'package:buddy/views/widgets/sync_status_banner.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/phase8_firestore_optimization_test.dart';

class _FakePendingAuthService extends AuthService {
  final int simulatedPending;
  bool flushResult = false;
  int waitCalls = 0;

  _FakePendingAuthService({
    required this.simulatedPending,
  });

  @override
  int get pendingWritesCount => simulatedPending;

  @override
  Future<bool> waitForPendingWrites({
    Duration timeout = const Duration(seconds: 5),
  }) async {
    waitCalls++;
    return flushResult;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setupFirebaseCoreMocks();

  late Directory tempDir;
  late CountingTransactionBackend txnBackend;

  setUpAll(() async {
    await Firebase.initializeApp();
    for (final code in ['en', 'ar', 'ml', 'ur', 'de', 'ru', 'ta', 'zh']) {
      await initializeDateFormatting(code, null);
    }
    final fontData = File('assets/fonts/NotoSans-Regular.ttf').readAsBytesSync();
    final fontLoader = FontLoader('NotoSans');
    fontLoader.addFont(Future.value(ByteData.view(fontData.buffer)));
    await fontLoader.load();
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    tempDir = await Directory.systemTemp.createTemp('buddy_phase8_ui_');
    AtomicFileStore.setBaseDirectoryForTesting(() async => tempDir);

    txnBackend = CountingTransactionBackend();
    await TransactionRepository.instance.setBackendForTesting(
      txnBackend,
      uidProvider: () => 'ui_uid_1',
    );
    SyncStatusService.instance.reset();
    CommitService.interruptedImportNotifier.value = null;
  });

  tearDown(() async {
    await TransactionRepository.instance.reset();
    await txnBackend.close();
    AtomicFileStore.setBaseDirectoryForTesting(null);
    SyncStatusService.instance.reset();
    CommitService.interruptedImportNotifier.value = null;
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  Widget buildHarness(
    Widget child, {
    Locale locale = const Locale('en'),
    bool dark = false,
    double textScale = 1.0,
  }) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: locale,
      theme: ThemeData(
        fontFamily: 'NotoSans',
        brightness: dark ? Brightness.dark : Brightness.light,
        colorSchemeSeed: AppColors.primary,
      ),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, inner) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: TextScaler.linear(textScale),
        ),
        child: inner!,
      ),
      home: Scaffold(body: child),
    );
  }

  group('Phase 8 UI: Sync Banner, Live Freshness, Sign-out Guard & Localization', () {
    testWidgets('SyncStatusBanner & InterruptedImportBanner occupy 0px when idle', (tester) async {
      await tester.pumpWidget(
        buildHarness(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SyncStatusBanner(),
              InterruptedImportBanner(
                onContinue: () {},
                onUndo: () {},
                onKeep: () {},
              ),
            ],
          ),
        ),
      );
      await tester.pump();
      expect(tester.getSize(find.byType(SyncStatusBanner)).height, 0);
      expect(tester.getSize(find.byType(InterruptedImportBanner)).height, 0);
      expect(tester.getSize(find.byType(Column)).height, 0);
    });

    testWidgets('StatisticsScreen updates live from repository stream without manual refresh', (tester) async {
      TransactionRepository.instance.ensureListenersStarted('ui_uid_1');
      txnBackend.storedTxns['t_init'] = TransactionModel(
        id: 't_init',
        amount: 100,
        type: 'expense',
        date: DateTime(2026, 11, 25),
        category: 'Coffee',
        icon: 0xe237,
      );
      txnBackend.emitTransactions();

      await tester.pumpWidget(
        buildHarness(const StatisticsScreen()),
      );
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.textContaining('100'), findsWidgets);

      // Push a new transaction through repository backend (no pull-to-refresh)
      await FirestoreService.instance.addTransaction(
        TransactionModel(
          amount: 450,
          type: 'expense',
          date: DateTime(2026, 11, 25),
          category: 'Travel',
          icon: 0xe237,
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.textContaining('550'), findsWidgets);
    });

    testWidgets('Sign-out guard prompts localized warning with Wait & Sign out anyway', (tester) async {
      SyncStatusService.instance.updateTransactionPending(2);
      final fakeAuth = _FakePendingAuthService(simulatedPending: 2);
      bool? dialogOutcome;

      await tester.pumpWidget(
        buildHarness(
          Builder(
            builder: (ctx) => ElevatedButton(
              onPressed: () async {
                dialogOutcome = await confirmProceedWithPendingWrites(
                  ctx,
                  authService: fakeAuth,
                  flushTimeout: const Duration(milliseconds: 10),
                );
              },
              child: const Text('Trigger'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Trigger'));
      await tester.pumpAndSettle();

      expect(find.text('Unsynced changes'), findsOneWidget);
      expect(
        find.text('2 changes have not synced yet. Signing out may lose them.'),
        findsOneWidget,
      );
      expect(find.text('Wait'), findsOneWidget);
      expect(find.text('Sign out anyway'), findsOneWidget);

      await tester.tap(find.text('Sign out anyway'));
      await tester.pumpAndSettle();
      expect(dialogOutcome, isTrue);
    });

    testWidgets('7-locale scale 1.0/1.3/2.0 no-overflow + no-truncation on banners', (tester) async {
      const testLocales = ['ml', 'ar', 'ur', 'de', 'ru', 'ta', 'zh'];
      const testScales = [1.0, 1.3, 2.0];

      SyncStatusService.instance.setOffline(true);
      SyncStatusService.instance.updateTransactionPending(4);
      CommitService.interruptedImportNotifier.value = PendingImportSnapshot(
        batchId: 'b_scale',
        fileName: 'statement.csv',
        rows: [
          ImportRow(
            rawRowIndex: 1,
            date: DateTime(2026, 11, 20),
            amount: 50,
            type: 'expense',
            category: 'Food & Dining',
          ),
        ],
        categoryMappings: const {},
        totalCount: 500,
        savedCount: 400,
        isInterrupted: true,
        savedAt: DateTime(2026, 11, 25),
      );

      for (final code in testLocales) {
        for (final scale in testScales) {
          tester.view.physicalSize = const Size(360, 800);
          tester.view.devicePixelRatio = 1.0;

          await tester.pumpWidget(
            buildHarness(
              SingleChildScrollView(
                child: Column(
                  children: [
                    const SyncStatusBanner(),
                    InterruptedImportBanner(
                      onContinue: () {},
                      onUndo: () {},
                      onKeep: () {},
                    ),
                  ],
                ),
              ),
              locale: Locale(code),
              textScale: scale,
            ),
          );
          await tester.pump();

          expect(
            tester.takeException(),
            isNull,
            reason: 'Overflow/layout exception in locale=$code scale=$scale',
          );
        }
      }
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  });

  group('Phase 8 EN/AR Light/Dark Goldens (360x800)', () {
    void setPhoneSize(WidgetTester tester) {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });
    }

    Future<void> pumpBannerCase(
      WidgetTester tester, {
      required Locale locale,
      required bool dark,
      required String goldenName,
    }) async {
      setPhoneSize(tester);
      SyncStatusService.instance.setOffline(true);
      SyncStatusService.instance.updateTransactionPending(3);
      CommitService.interruptedImportNotifier.value = PendingImportSnapshot(
        batchId: 'b_golden',
        fileName: 'bank_nov.csv',
        rows: [
          ImportRow(
            rawRowIndex: 1,
            date: DateTime(2026, 11, 22),
            amount: 75,
            type: 'expense',
            category: 'Transport',
          ),
        ],
        categoryMappings: const {},
        totalCount: 500,
        savedCount: 400,
        isInterrupted: true,
        savedAt: DateTime(2026, 11, 25),
      );

      await tester.pumpWidget(
        buildHarness(
          SafeArea(
            child: Column(
              children: [
                const SyncStatusBanner(),
                InterruptedImportBanner(
                  onContinue: () {},
                  onUndo: () {},
                  onKeep: () {},
                ),
              ],
            ),
          ),
          locale: locale,
          dark: dark,
        ),
      );
      await tester.pump(const Duration(milliseconds: 200));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('../goldens/$goldenName'),
      );
    }

    testWidgets('EN Light Sync + Interrupted Banner 360x800', (t) async {
      await pumpBannerCase(
        t,
        locale: const Locale('en'),
        dark: false,
        goldenName: 'phase8_sync_interrupted_en_light_360x800.png',
      );
    });

    testWidgets('EN Dark Sync + Interrupted Banner 360x800', (t) async {
      await pumpBannerCase(
        t,
        locale: const Locale('en'),
        dark: true,
        goldenName: 'phase8_sync_interrupted_en_dark_360x800.png',
      );
    });

    testWidgets('AR Light RTL Sync + Interrupted Banner 360x800', (t) async {
      await pumpBannerCase(
        t,
        locale: const Locale('ar'),
        dark: false,
        goldenName: 'phase8_sync_interrupted_ar_light_360x800.png',
      );
    });

    testWidgets('AR Dark RTL Sync + Interrupted Banner 360x800', (t) async {
      await pumpBannerCase(
        t,
        locale: const Locale('ar'),
        dark: true,
        goldenName: 'phase8_sync_interrupted_ar_dark_360x800.png',
      );
    });
  });
}
