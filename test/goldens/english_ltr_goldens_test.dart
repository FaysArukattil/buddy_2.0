// ignore_for_file: depend_on_referenced_packages
// test/goldens/english_ltr_goldens_test.dart
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:intl/date_symbol_data_local.dart';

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

class _GoldenMockCommitBackend implements CommitBackend {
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

class TolerantGoldenComparator extends LocalFileComparator {
  final double tolerance;

  TolerantGoldenComparator(super.testFile, {this.tolerance = 0.015});

  @override
  Future<bool> compare(Uint8List imageBytes, Uri golden) async {
    final ComparisonResult result = await GoldenFileComparator.compareLists(
      imageBytes,
      await getGoldenBytes(golden),
    );

    if (!result.passed && result.diffPercent <= tolerance) {
      return true;
    }

    if (!result.passed) {
      final String error = await generateFailureOutput(result, golden, basedir);
      throw FlutterError(error);
    }
    return result.passed;
  }
}

Widget _buildApp(Widget child, {Locale locale = const Locale('en')}) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    locale: locale,
    theme: ThemeData(
      fontFamily: 'NotoSans',
      brightness: Brightness.light,
    ),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: child,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setupFirebaseCoreMocks();

  setUpAll(() async {
    await Firebase.initializeApp();
    await initializeDateFormatting('en', null);

    final fontData = File('assets/fonts/NotoSans-Regular.ttf').readAsBytesSync();
    final fontLoader = FontLoader('NotoSans');
    fontLoader.addFont(Future.value(ByteData.view(fontData.buffer)));
    await fontLoader.load();

    final baseDir = (goldenFileComparator as LocalFileComparator).basedir;
    goldenFileComparator = TolerantGoldenComparator(
      baseDir.resolve('english_ltr_goldens_test.dart'),
      tolerance: 0.015,
    );
  });

  setUp(() async {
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
  });

  const targetSizes = [
    Size(360, 800),
    Size(320, 640),
  ];

  final sampleTransactions = [
    TransactionModel(
      id: 'tx_1',
      amount: 45.50,
      type: 'expense',
      date: DateTime(2026, 11, 23, 13, 30),
      category: 'Food & Dining',
      icon: 0xe237,
      note: 'Team lunch',
    ),
    TransactionModel(
      id: 'tx_2',
      amount: 1200.00,
      type: 'income',
      date: DateTime(2026, 11, 22, 10, 0),
      category: 'Salary',
      icon: 0xe237,
      note: 'Consulting gig',
    ),
    TransactionModel(
      id: 'tx_3',
      amount: 80.00,
      type: 'expense',
      date: DateTime(2026, 11, 21, 16, 45),
      category: 'Transport',
      icon: 0xe237,
      note: 'Uber ride',
    ),
  ];

  final sampleTxnData = <String, dynamic>{
    'id': 'test_txn_123',
    'title': 'Team Lunch',
    'amount': 45.50,
    'type': 'expense',
    'category': 'Food & Dining',
    'date': DateTime(2026, 11, 23, 13, 30).toIso8601String(),
    'note': 'Company treated team lunch',
    'icon': 0xe237,
  };

  final sampleDebt = DebtModel(
    id: 'debt_1',
    personName: 'Jordan Lee',
    amount: 250.00,
    type: 'lend',
    date: DateTime(2026, 11, 20),
    dueDate: DateTime(2026, 12, 1),
    note: 'Weekend trip tickets',
    isRepaid: false,
  );

  final sampleCsvBytes = utf8.encode('''Date,Category,Amount,Type,Note
22/11/2026,Food & Dining,25.50,expense,Lunch
21/11/2026,Salary,5000.00,income,Monthly Salary
''');

  void setScreenSize(WidgetTester tester, Size size) {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  }

  for (final size in targetSizes) {
    final suffix = '${size.width.toInt()}x${size.height.toInt()}';

    group('English LTR Golden Baselines ($suffix)', () {
      testWidgets('1. Onboarding Step 0 Language - $suffix', (tester) async {
        setScreenSize(tester, size);
        await tester.pumpWidget(
          _buildApp(const OnboardingScreen(initialPage: 0)),
        );
        await tester.pump(const Duration(milliseconds: 700));
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('goldens/onboarding_step_0_$suffix.png'),
        );
      });

      testWidgets('2. Onboarding Step 1 Country - $suffix', (tester) async {
        setScreenSize(tester, size);
        await tester.pumpWidget(
          _buildApp(const OnboardingScreen(initialPage: 1)),
        );
        await tester.pump(const Duration(milliseconds: 700));
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('goldens/onboarding_step_1_$suffix.png'),
        );
      });

      testWidgets('3. Login Screen - $suffix', (tester) async {
        setScreenSize(tester, size);
        await tester.pumpWidget(
          _buildApp(const LoginScreen()),
        );
        await tester.pump(const Duration(milliseconds: 700));
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('goldens/login_$suffix.png'),
        );
      });

      testWidgets('4. Home Screen with Transactions - $suffix', (tester) async {
        setScreenSize(tester, size);
        await tester.pumpWidget(
          _buildApp(
            HomeScreen(
              transactionsStreamForTesting: Stream.value(sampleTransactions),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 700));
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('goldens/home_$suffix.png'),
        );
      });

      testWidgets('5. Add Transaction Screen - $suffix', (tester) async {
        setScreenSize(tester, size);
        await tester.pumpWidget(
          _buildApp(const AddTransactionScreen()),
        );
        await tester.pump(const Duration(milliseconds: 700));
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('goldens/add_transaction_$suffix.png'),
        );
      });

      testWidgets('6. Transaction Detail Screen - $suffix', (tester) async {
        setScreenSize(tester, size);
        await tester.pumpWidget(
          _buildApp(TransactionDetailScreen(data: sampleTxnData)),
        );
        await tester.pump(const Duration(milliseconds: 700));
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('goldens/transaction_detail_$suffix.png'),
        );
      });

      testWidgets('7. Statistics Screen - $suffix', (tester) async {
        setScreenSize(tester, size);
        await tester.pumpWidget(
          _buildApp(const StatisticsScreen()),
        );
        await tester.pump(const Duration(milliseconds: 700));
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('goldens/statistics_$suffix.png'),
        );
      });

      testWidgets('8. Borrow/Lend List Screen - $suffix', (tester) async {
        setScreenSize(tester, size);
        await tester.pumpWidget(
          _buildApp(
            BorrowLendScreen(
              debtsStreamForTesting: Stream.value([sampleDebt]),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 700));
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('goldens/borrow_lend_list_$suffix.png'),
        );
      });

      testWidgets('9. Debt Detail Sheet - $suffix', (tester) async {
        setScreenSize(tester, size);
        final key = GlobalKey<BorrowLendScreenState>();
        await tester.pumpWidget(
          _buildApp(
            BorrowLendScreen(
              key: key,
              debtsStreamForTesting: Stream.value([sampleDebt]),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 700));
        key.currentState!.showDebtDetailModalForTesting(key.currentContext!, sampleDebt);
        await tester.pump(const Duration(milliseconds: 700));
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('goldens/debt_detail_sheet_$suffix.png'),
        );
      });

      testWidgets('10. Profile Screen - $suffix', (tester) async {
        setScreenSize(tester, size);
        await tester.pumpWidget(
          _buildApp(const ProfileScreen()),
        );
        await tester.pump(const Duration(milliseconds: 700));
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('goldens/profile_$suffix.png'),
        );
      });

      testWidgets('11. Settings Modal - $suffix', (tester) async {
        setScreenSize(tester, size);
        await tester.pumpWidget(
          _buildApp(
            Scaffold(
              body: SettingsModal(onDataCleared: () {}),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 700));
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('goldens/settings_$suffix.png'),
        );
      });

      testWidgets('12. Language Picker Sheet - $suffix', (tester) async {
        setScreenSize(tester, size);
        await tester.pumpWidget(
          _buildApp(
            const Scaffold(
              body: LanguagePickerSheet(),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 500));
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('goldens/language_picker_sheet_$suffix.png'),
        );
      });

      testWidgets('13. CSV Import Preview Screen - $suffix', (tester) async {
        setScreenSize(tester, size);
        await tester.pumpWidget(
          _buildApp(
            ImportCsvScreen(
              rawBytes: sampleCsvBytes,
              fileName: 'test.csv',
              commitBackend: _GoldenMockCommitBackend(),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 700));
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('goldens/csv_import_preview_$suffix.png'),
        );
      });
    });
  }
}
