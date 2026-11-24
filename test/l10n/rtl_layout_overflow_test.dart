// ignore_for_file: depend_on_referenced_packages
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:fl_chart/fl_chart.dart';

import 'package:buddy/l10n/app_localizations.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/services/preference_service.dart';
import 'package:buddy/models/transaction.dart';
import 'package:buddy/models/debt.dart';
import 'package:buddy/models/category.dart' as cat;
import 'package:buddy/services/csv_import/commit_service.dart';

import 'package:buddy/features/onboarding/onboarding_screen.dart';
import 'package:buddy/views/screens/onboarding/login_screen.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/home_screen.dart';
import 'package:buddy/views/screens/add_transaction_screen.dart';
import 'package:buddy/views/screens/transaction_detail_screen.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/statistics_screen.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/borrow_lend_screen.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/profile_screen.dart';
import 'package:buddy/views/widgets/setting_modal.dart';
import 'package:buddy/views/widgets/language_picker_sheet.dart';
import 'package:buddy/views/screens/import_csv_screen.dart';

class _MockCommitBackend implements CommitBackend {
  @override
  Future<String?> findExistingCategory(String name, String type) async => null;
  @override
  Future<String> createCategory(cat.Category category) async => 'cat_1';
  @override
  Future<bool> commitChunk(List<TransactionModel> chunk) async => true;
  @override
  Future<List<String>> queryTransactionIdsByBatch(String batchId) async => [];
  @override
  Future<void> deleteTransactionChunk(List<String> docIds) async {}
  @override
  Future<void> deleteCategory(String categoryId) async {}
  @override
  Future<bool> isCategoryInUse(String categoryName) async => false;
  @override
  Future<List<TransactionModel>> refreshCache() async => [];
  @override
  void updateWidget(List<TransactionModel> transactions) {}
}

Widget _buildApp(Widget child, {required Locale locale, double textScale = 1.3}) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    locale: locale,
    theme: ThemeData(
      fontFamily: 'NotoSans',
      brightness: Brightness.light,
    ),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: MediaQuery(
      data: MediaQueryData(
        size: const Size(320, 640),
        textScaler: TextScaler.linear(textScale),
      ),
      child: child,
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setupFirebaseCoreMocks();

  setUpAll(() async {
    await Firebase.initializeApp();
    await initializeDateFormatting('en', null);
    await initializeDateFormatting('ar', null);
    await initializeDateFormatting('hi', null);
    await initializeDateFormatting('ml', null);

    final fontData = File('assets/fonts/NotoSans-Regular.ttf').readAsBytesSync();
    final fontLoader = FontLoader('NotoSans');
    fontLoader.addFont(Future.value(ByteData.view(fontData.buffer)));
    await fontLoader.load();
  });

  setUp(() async {
    FlutterError.onError = (FlutterErrorDetails details) {
      // ignore: avoid_print
      print('FLUTTER_ERROR_DETAILS: ${details.summary}');
      for (final node in details.informationCollector?.call() ?? <DiagnosticsNode>[]) {
        // ignore: avoid_print
        print('INFO: ${node.toDescription()}');
      }
    };
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(
      'dev.flutter.pigeon.firebase_auth_platform_interface.FirebaseAuthHostApi.registerIdTokenListener',
      (ByteData? message) async =>
          const StandardMessageCodec().encodeMessage(<Object?>['mock_token_channel']),
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(
      'dev.flutter.pigeon.firebase_auth_platform_interface.FirebaseAuthHostApi.registerAuthStateListener',
      (ByteData? message) async =>
          const StandardMessageCodec().encodeMessage(<Object?>['mock_auth_channel']),
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(
      'mock_token_channel',
      (ByteData? message) async =>
          const StandardMethodCodec().encodeSuccessEnvelope(null),
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(
      'mock_auth_channel',
      (ByteData? message) async =>
          const StandardMethodCodec().encodeSuccessEnvelope(null),
    );
    SharedPreferences.setMockInitialValues({
      'has_seen_onboarding': true,
      'prompted_country_selection_popup': true,
      'prompted_auto_tracking_popup': true,
      'name': 'Alex Mercer',
      'email': 'alex.mercer@example.com',
      'member_since': '2024-01-01T00:00:00.000',
      'include_debts_in_home': true,
    });
    LocaleService.resetForTesting();
    CurrencyService.resetForTesting();
    await PreferenceService.init();

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/google_sign_in'),
      (call) async => null,
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('com.faysarukattil.buddy/widget'),
      (call) async => null,
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('dev.fluttercommunity.plus/package_info'),
      (call) async {
        if (call.method == 'getAll') {
          return {
            'appName': 'Buddy',
            'packageName': 'com.faysarukattil.buddy',
            'version': '17.6.0',
            'buildNumber': '1',
          };
        }
        return null;
      },
    );
  });

  final List<TransactionModel> sampleTransactions = [
    TransactionModel(
      id: 'tx_1',
      amount: 450.50,
      type: 'expense',
      category: 'Groceries',
      icon: 0xe237,
      date: DateTime(2026, 11, 23, 14, 30),
      note: 'Weekly essentials',
    ),
    TransactionModel(
      id: 'tx_2',
      amount: 50000.00,
      type: 'income',
      category: 'Salary',
      icon: 0xe237,
      date: DateTime(2026, 11, 23, 10, 0),
    ),
  ];

  final List<DebtModel> sampleDebts = [
    DebtModel(
      id: 'debt_1',
      personName: 'Rahul Verma',
      amount: 1500.0,
      type: 'lend',
      date: DateTime(2026, 11, 20),
      dueDate: DateTime(2026, 12, 1),
      isRepaid: false,
      note: 'Dinner split',
    ),
  ];

  final sampleCsvBytes = utf8.encode(
    'Date,Description,Amount,Type,Category\n'
    '2026-11-20,Supermarket,120.00,Expense,Groceries\n'
    '2026-11-21,Salary,3500.00,Income,Salary\n',
  );

  group('RTL Layout & Small Screen (320dp @ 1.3x font) Overflow Tests', () {
    for (final loc in [const Locale('ar'), const Locale('hi'), const Locale('ml'), const Locale('ur')]) {
      final code = loc.languageCode;

      testWidgets('[$code] No overflow on Onboarding Screen', (tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(_buildApp(const OnboardingScreen(initialPage: 0), locale: loc));
        await tester.pump(const Duration(milliseconds: 700));

        final BuildContext context = tester.element(find.byType(OnboardingScreen));
        if (code == 'ar' || code == 'ur') {
          expect(Directionality.of(context), equals(TextDirection.rtl));
        }
        final exception = tester.takeException();
        expect(exception, isNull);
      });

      testWidgets('[$code] Directionality and no overflow on Home Screen', (tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(_buildApp(
          HomeScreen(
            transactionsStreamForTesting: Stream.value(sampleTransactions),
          ),
          locale: loc,
        ));
        await tester.pump(const Duration(milliseconds: 700));

        final BuildContext context = tester.element(find.byType(HomeScreen));
        if (code == 'ar' || code == 'ur') {
          expect(Directionality.of(context), equals(TextDirection.rtl));
        } else {
          expect(Directionality.of(context), equals(TextDirection.ltr));
        }

        final exception = tester.takeException();
        if (exception != null) {
          for (final ro in tester.allRenderObjects) {
            if (ro is RenderFlex && ro.toString().contains('OVERFLOWING')) {
              // ignore: avoid_print
              print('OVERFLOW AT WIDGET:\n${ro.toDiagnosticsNode().toStringDeep()}');
            }
          }
          // ignore: avoid_print
          print('EXCEPTION in [$code]:\n$exception');
        }
        expect(exception, isNull);
      });

      testWidgets('[$code] No overflow on Login Screen', (tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(_buildApp(const LoginScreen(), locale: loc));
        await tester.pump(const Duration(milliseconds: 700));

        final BuildContext context = tester.element(find.byType(LoginScreen));
        if (code == 'ar' || code == 'ur') {
          expect(Directionality.of(context), equals(TextDirection.rtl));
        }
        final exception = tester.takeException();
        if (exception != null) {
          for (final ro in tester.allRenderObjects) {
            if (ro is RenderFlex && ro.toString().contains('OVERFLOWING')) {
              // ignore: avoid_print
              print('OVERFLOW AT WIDGET:\n${ro.toDiagnosticsNode().toStringDeep()}');
            }
          }
          // ignore: avoid_print
          print('EXCEPTION in [$code]:\n$exception');
        }
        expect(exception, isNull);
      });

      testWidgets('[$code] No overflow on Add Transaction Screen', (tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(_buildApp(const AddTransactionScreen(), locale: loc));
        await tester.pump(const Duration(milliseconds: 700));

        final BuildContext context = tester.element(find.byType(AddTransactionScreen));
        if (code == 'ar' || code == 'ur') {
          expect(Directionality.of(context), equals(TextDirection.rtl));
        }
        final exception = tester.takeException();
        if (exception != null) {
          for (final ro in tester.allRenderObjects) {
            if (ro is RenderFlex && ro.toString().contains('OVERFLOWING')) {
              // ignore: avoid_print
              print('OVERFLOW AT WIDGET:\n${ro.toDiagnosticsNode().toStringDeep()}');
            }
          }
          // ignore: avoid_print
          print('EXCEPTION in [$code]:\n$exception');
        }
        expect(exception, isNull);
      });

      testWidgets('[$code] No overflow on Transaction Detail Screen', (tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final txData = sampleTransactions.first.toMap();
        txData['id'] = sampleTransactions.first.id;

        await tester.pumpWidget(_buildApp(
          TransactionDetailScreen(data: txData),
          locale: loc,
        ));
        await tester.pump(const Duration(milliseconds: 700));

        final BuildContext context = tester.element(find.byType(TransactionDetailScreen));
        if (code == 'ar' || code == 'ur') {
          expect(Directionality.of(context), equals(TextDirection.rtl));
        }
        final exception = tester.takeException();
        if (exception != null) {
          for (final ro in tester.allRenderObjects) {
            if (ro is RenderFlex && ro.toString().contains('OVERFLOWING')) {
              // ignore: avoid_print
              print('OVERFLOW AT WIDGET:\n${ro.toDiagnosticsNode().toStringDeep()}');
            }
          }
          // ignore: avoid_print
          print('EXCEPTION in [$code]:\n$exception');
        }
        expect(exception, isNull);
      });

      testWidgets('[$code] No overflow on Statistics Screen', (tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(_buildApp(const StatisticsScreen(), locale: loc));
        await tester.pump(const Duration(milliseconds: 700));

        final BuildContext context = tester.element(find.byType(StatisticsScreen));
        if (code == 'ar' || code == 'ur') {
          expect(Directionality.of(context), equals(TextDirection.rtl));
        }
        final exception = tester.takeException();
        if (exception != null) {
          for (final ro in tester.allRenderObjects) {
            if (ro is RenderFlex && ro.toString().contains('OVERFLOWING')) {
              // ignore: avoid_print
              print('OVERFLOW AT WIDGET:\n${ro.toDiagnosticsNode().toStringDeep()}');
            }
          }
          // ignore: avoid_print
          print('EXCEPTION in [$code]:\n$exception');
        }
        expect(exception, isNull);
      });

      testWidgets('[$code] No overflow on Borrow/Lend Screen', (tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(_buildApp(
          BorrowLendScreen(
            debtsStreamForTesting: Stream.value(sampleDebts),
          ),
          locale: loc,
        ));
        await tester.pump(const Duration(milliseconds: 700));

        final BuildContext context = tester.element(find.byType(BorrowLendScreen));
        if (code == 'ar' || code == 'ur') {
          expect(Directionality.of(context), equals(TextDirection.rtl));
        }
        final exception = tester.takeException();
        if (exception != null) {
          for (final ro in tester.allRenderObjects) {
            if (ro is RenderFlex && ro.toString().contains('OVERFLOWING')) {
              // ignore: avoid_print
              print('OVERFLOW AT WIDGET:\n${ro.toDiagnosticsNode().toStringDeep()}');
            }
          }
          // ignore: avoid_print
          print('EXCEPTION in [$code]:\n$exception');
        }
        expect(exception, isNull);
      });

      testWidgets('[$code] No overflow on Profile Screen', (tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(_buildApp(const ProfileScreen(), locale: loc));
        await tester.pump(const Duration(milliseconds: 700));

        final BuildContext context = tester.element(find.byType(ProfileScreen));
        if (code == 'ar' || code == 'ur') {
          expect(Directionality.of(context), equals(TextDirection.rtl));
        }
        final exception = tester.takeException();
        if (exception != null) {
          for (final ro in tester.allRenderObjects) {
            if (ro is RenderFlex && ro.toString().contains('OVERFLOWING')) {
              // ignore: avoid_print
              print('OVERFLOW AT WIDGET:\n${ro.toDiagnosticsNode().toStringDeep()}');
            }
          }
          // ignore: avoid_print
          print('EXCEPTION in [$code]:\n$exception');
        }
        expect(exception, isNull);
      });

      testWidgets('[$code] No overflow on Settings Modal', (tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(_buildApp(
          Scaffold(
            body: SettingsModal(onDataCleared: () {}),
          ),
          locale: loc,
        ));
        await tester.pump(const Duration(milliseconds: 700));

        final BuildContext context = tester.element(find.byType(SettingsModal));
        if (code == 'ar' || code == 'ur') {
          expect(Directionality.of(context), equals(TextDirection.rtl));
        }
        final exception = tester.takeException();
        if (exception != null) {
          for (final ro in tester.allRenderObjects) {
            if (ro is RenderFlex && ro.toString().contains('OVERFLOWING')) {
              // ignore: avoid_print
              print('OVERFLOW AT WIDGET:\n${ro.toDiagnosticsNode().toStringDeep()}');
            }
          }
          // ignore: avoid_print
          print('EXCEPTION in [$code]:\n$exception');
        }
        expect(exception, isNull);
      });

      testWidgets('[$code] No overflow on Language Picker Sheet', (tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(_buildApp(
          const Scaffold(
            body: LanguagePickerSheet(),
          ),
          locale: loc,
        ));
        await tester.pump(const Duration(milliseconds: 700));

        final BuildContext context = tester.element(find.byType(LanguagePickerSheet));
        if (code == 'ar' || code == 'ur') {
          expect(Directionality.of(context), equals(TextDirection.rtl));
        }
        final exception = tester.takeException();
        if (exception != null) {
          for (final ro in tester.allRenderObjects) {
            if (ro is RenderFlex && ro.toString().contains('OVERFLOWING')) {
              // ignore: avoid_print
              print('OVERFLOW AT WIDGET:\n${ro.toDiagnosticsNode().toStringDeep()}');
            }
          }
          // ignore: avoid_print
          print('EXCEPTION in [$code]:\n$exception');
        }
        expect(exception, isNull);
      });

      testWidgets('[$code] No overflow on CSV Preview Screen', (tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(_buildApp(
          ImportCsvScreen(
            rawBytes: sampleCsvBytes,
            fileName: 'sample_expenses.csv',
            commitBackend: _MockCommitBackend(),
          ),
          locale: loc,
        ));
        await tester.pump(const Duration(milliseconds: 700));

        final BuildContext context = tester.element(find.byType(ImportCsvScreen));
        if (code == 'ar' || code == 'ur') {
          expect(Directionality.of(context), equals(TextDirection.rtl));
        }
        final exception = tester.takeException();
        if (exception != null) {
          for (final ro in tester.allRenderObjects) {
            if (ro is RenderFlex && ro.toString().contains('OVERFLOWING')) {
              // ignore: avoid_print
              print('OVERFLOW AT WIDGET:\n${ro.toDiagnosticsNode().toStringDeep()}');
            }
          }
          // ignore: avoid_print
          print('EXCEPTION in [$code]:\n$exception');
        }
        expect(exception, isNull);
      });
    }
  });

  group('RTL Layout specific element mirroring and LTR amounts', () {
    testWidgets('Arabic Home screen has LTR amounts inside RTL layout', (tester) async {
      await tester.pumpWidget(_buildApp(
        HomeScreen(
          transactionsStreamForTesting: Stream.value(sampleTransactions),
        ),
        locale: const Locale('ar'),
        textScale: 1.0,
      ));
      await tester.pump(const Duration(milliseconds: 700));

      final rootContext = tester.element(find.byType(HomeScreen));
      expect(Directionality.of(rootContext), equals(TextDirection.rtl));

      // Find the transaction amount text widget
      final amountFinder = find.textContaining('451');
      expect(amountFinder, findsWidgets);

      // Verify that the amount Text is wrapped in a Directionality with TextDirection.ltr
      final directionalityAncestor = tester.widget<Directionality>(
        find.ancestor(
          of: amountFinder.first,
          matching: find.byType(Directionality),
        ).first,
      );
      expect(directionalityAncestor.textDirection, equals(TextDirection.ltr));
    });

    testWidgets('Arabic Borrow/Lend screen has LTR balance and amounts inside RTL layout', (tester) async {
      await tester.pumpWidget(_buildApp(
        BorrowLendScreen(
          debtsStreamForTesting: Stream.value(sampleDebts),
        ),
        locale: const Locale('ar'),
        textScale: 1.0,
      ));
      await tester.pump(const Duration(milliseconds: 700));

      final rootContext = tester.element(find.byType(BorrowLendScreen));
      expect(Directionality.of(rootContext), equals(TextDirection.rtl));

      // Check debt amount finder
      final debtAmountFinder = find.textContaining('1,500');
      expect(debtAmountFinder, findsWidgets);

      final directionalityAncestor = tester.widget<Directionality>(
        find.ancestor(
          of: debtAmountFinder.first,
          matching: find.byType(Directionality),
        ).first,
      );
      expect(directionalityAncestor.textDirection, equals(TextDirection.ltr));
    });

    testWidgets('Arabic Statistics screen PieChart is wrapped in LTR Directionality', (tester) async {
      await tester.pumpWidget(_buildApp(
        const StatisticsScreen(),
        locale: const Locale('ar'),
        textScale: 1.0,
      ));
      await tester.pump(const Duration(milliseconds: 700));

      final rootContext = tester.element(find.byType(StatisticsScreen));
      expect(Directionality.of(rootContext), equals(TextDirection.rtl));

      final pieChartFinder = find.byType(PieChart);
      if (pieChartFinder.evaluate().isNotEmpty) {
        final pieDirectionality = tester.widget<Directionality>(
          find.ancestor(
            of: pieChartFinder.first,
            matching: find.byType(Directionality),
          ).first,
        );
        expect(pieDirectionality.textDirection, equals(TextDirection.ltr));
      }
    });
  });
}
