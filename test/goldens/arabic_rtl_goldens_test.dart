// ignore_for_file: depend_on_referenced_packages
// test/goldens/arabic_rtl_goldens_test.dart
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
import 'package:buddy/views/screens/bottomnavbarscreen/bottom_navbar_screen.dart';
import 'package:buddy/views/widgets/setting_modal.dart';
import 'package:buddy/views/widgets/language_picker_sheet.dart';
import 'package:buddy/views/screens/import_csv_screen.dart';
import 'package:buddy/utils/app_clock.dart';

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

Widget _buildArabicApp(Widget child) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    locale: const Locale('ar'),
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
    await initializeDateFormatting('ar', null);

    final fontData = File('assets/fonts/NotoSans-Regular.ttf').readAsBytesSync();
    final fontLoader = FontLoader('NotoSans');
    fontLoader.addFont(Future.value(ByteData.view(fontData.buffer)));
    await fontLoader.load();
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
    AppClock.setMockNow(DateTime(2026, 11, 23, 17, 25, 24));
  });

  tearDownAll(() {
    AppClock.reset();
  });

  const targetSize = Size(360, 800);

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

  group('Arabic RTL Golden Tests (360x800)', () {
    testWidgets('1. Onboarding Step 0 Language - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      await tester.pumpWidget(
        _buildArabicApp(const OnboardingScreen(initialPage: 0)),
      );
      await tester.pump(const Duration(milliseconds: 700));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('ar/onboarding_step_0_360x800.png'),
      );
    });

    testWidgets('2. Onboarding Step 1 Country - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      await tester.pumpWidget(
        _buildArabicApp(const OnboardingScreen(initialPage: 1)),
      );
      await tester.pump(const Duration(milliseconds: 700));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('ar/onboarding_step_1_360x800.png'),
      );
    });

    testWidgets('3. Login Screen - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      await tester.pumpWidget(
        _buildArabicApp(const LoginScreen()),
      );
      await tester.pump(const Duration(milliseconds: 700));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('ar/login_360x800.png'),
      );
    });

    testWidgets('4. Home Screen with Transactions - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      await tester.pumpWidget(
        _buildArabicApp(
          HomeScreen(
            transactionsStreamForTesting: Stream.value(sampleTransactions),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 700));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('ar/home_360x800.png'),
      );
    });

    testWidgets('4b. Home Screen (Income selected) - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      await tester.pumpWidget(
        _buildArabicApp(
          HomeScreen(
            transactionsStreamForTesting: Stream.value(sampleTransactions),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 700));
      await tester.tap(find.text('الدخل').last);
      await tester.pump(const Duration(milliseconds: 700));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('ar/home_income_360x800.png'),
      );
    });

    testWidgets('4c. Home Screen (Expense selected) - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      await tester.pumpWidget(
        _buildArabicApp(
          HomeScreen(
            transactionsStreamForTesting: Stream.value(sampleTransactions),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 700));
      await tester.tap(find.text('المصاريف').last);
      await tester.pump(const Duration(milliseconds: 700));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('ar/home_expense_360x800.png'),
      );
    });

    testWidgets('5. Add Transaction Screen - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      await tester.pumpWidget(
        _buildArabicApp(const AddTransactionScreen()),
      );
      await tester.pump(const Duration(milliseconds: 700));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('ar/add_transaction_360x800.png'),
      );
    });

    testWidgets('6. Transaction Detail Screen - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      await tester.pumpWidget(
        _buildArabicApp(TransactionDetailScreen(data: sampleTxnData)),
      );
      await tester.pump(const Duration(milliseconds: 700));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('ar/transaction_detail_360x800.png'),
      );
    });

    testWidgets('7. Statistics Screen (Expense) - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      await tester.pumpWidget(
        _buildArabicApp(const StatisticsScreen()),
      );
      await tester.pump(const Duration(milliseconds: 700));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('ar/statistics_360x800.png'),
      );
    });

    testWidgets('7b. Statistics Screen (Income) - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      await tester.pumpWidget(
        _buildArabicApp(const StatisticsScreen()),
      );
      await tester.pump(const Duration(milliseconds: 700));
      await tester.tap(find.text('دخل').first);
      await tester.pump(const Duration(milliseconds: 700));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('ar/statistics_income_360x800.png'),
      );
    });

    testWidgets('8. Borrow/Lend List Screen (All) - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      await tester.pumpWidget(
        _buildArabicApp(
          BorrowLendScreen(
            debtsStreamForTesting: Stream.value([sampleDebt]),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 700));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('ar/borrow_lend_list_360x800.png'),
      );
    });

    testWidgets('8b. Borrow/Lend List Screen (To Receive) - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      await tester.pumpWidget(
        _buildArabicApp(
          BorrowLendScreen(
            debtsStreamForTesting: Stream.value([sampleDebt]),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 700));
      await tester.tap(find.text('للاستلام').first);
      await tester.pump(const Duration(milliseconds: 700));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('ar/debts_to_receive_360x800.png'),
      );
    });

    testWidgets('8c. Borrow/Lend List Screen (To Pay) - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      await tester.pumpWidget(
        _buildArabicApp(
          BorrowLendScreen(
            debtsStreamForTesting: Stream.value([sampleDebt]),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 700));
      await tester.tap(find.text('للدفع').first);
      await tester.pump(const Duration(milliseconds: 700));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('ar/debts_to_pay_360x800.png'),
      );
    });

    testWidgets('9. Debt Detail Sheet - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      final key = GlobalKey<BorrowLendScreenState>();
      await tester.pumpWidget(
        _buildArabicApp(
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
        matchesGoldenFile('ar/debt_detail_sheet_360x800.png'),
      );
    });

    testWidgets('10. Profile Screen - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      await tester.pumpWidget(
        _buildArabicApp(const ProfileScreen()),
      );
      await tester.pump(const Duration(milliseconds: 700));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('ar/profile_360x800.png'),
      );
    });

    testWidgets('11. Settings Modal - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      await tester.pumpWidget(
        _buildArabicApp(
          Scaffold(
            body: SettingsModal(onDataCleared: () {}),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 700));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('ar/settings_360x800.png'),
      );
    });

    testWidgets('12. Language Picker Sheet - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      await tester.pumpWidget(
        _buildArabicApp(
          const Scaffold(
            body: LanguagePickerSheet(),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 500));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('ar/language_picker_sheet_360x800.png'),
      );
    });

    testWidgets('13. CSV Import Preview Screen - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      await tester.pumpWidget(
        _buildArabicApp(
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
        matchesGoldenFile('ar/csv_import_preview_360x800.png'),
      );
    });

    testWidgets('14. Bottom Navbar Screen (Home selected) - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      final key = GlobalKey<BottomNavbarScreenState>();
      await tester.pumpWidget(
        _buildArabicApp(BottomNavbarScreen(key: key)),
      );
      await tester.pump(const Duration(milliseconds: 700));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('ar/bottom_navbar_home_360x800.png'),
      );
    });

    testWidgets('15. Bottom Navbar Screen (Stats selected) - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      final key = GlobalKey<BottomNavbarScreenState>();
      await tester.pumpWidget(
        _buildArabicApp(BottomNavbarScreen(key: key)),
      );
      await tester.pump(const Duration(milliseconds: 700));
      key.currentState!.switchTab(1);
      await tester.pump(const Duration(milliseconds: 700));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('ar/bottom_navbar_stats_360x800.png'),
      );
    });

    testWidgets('16. Bottom Navbar Screen (Debts selected) - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      final key = GlobalKey<BottomNavbarScreenState>();
      await tester.pumpWidget(
        _buildArabicApp(BottomNavbarScreen(key: key)),
      );
      await tester.pump(const Duration(milliseconds: 700));
      key.currentState!.switchTab(2);
      await tester.pump(const Duration(milliseconds: 700));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('ar/bottom_navbar_debts_360x800.png'),
      );
    });

    testWidgets('17. Bottom Navbar Screen (Profile selected) - Arabic RTL', (tester) async {
      setScreenSize(tester, targetSize);
      final key = GlobalKey<BottomNavbarScreenState>();
      await tester.pumpWidget(
        _buildArabicApp(BottomNavbarScreen(key: key)),
      );
      await tester.pump(const Duration(milliseconds: 700));
      key.currentState!.switchTab(3);
      await tester.pump(const Duration(milliseconds: 700));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('ar/bottom_navbar_profile_360x800.png'),
      );
    });
  });
}
