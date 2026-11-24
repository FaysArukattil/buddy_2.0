// ignore_for_file: depend_on_referenced_packages
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';

import 'package:buddy/l10n/app_localizations.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/services/preference_service.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/home_screen.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/statistics_screen.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/profile_screen.dart';
import 'package:buddy/views/screens/add_transaction_screen.dart';
import 'package:buddy/views/screens/filtered_transactions_screen.dart';
import 'package:buddy/views/screens/transaction_detail_screen.dart';
import 'package:buddy/views/screens/import_csv_screen.dart';
import 'package:buddy/views/widgets/setting_modal.dart';
import 'package:buddy/views/widgets/language_picker_sheet.dart';
import 'package:buddy/views/widgets/save_guest_account_modal.dart';

Widget _buildStressTestApp({
  required Widget child,
  required Locale locale,
  double textScale = 1.3,
  double lineHeightMultiplier = 1.0,
  Size viewportSize = const Size(360, 800),
  double bottomInset = 0.0,
}) {
  return MediaQuery(
    data: MediaQueryData(
      size: viewportSize,
      viewInsets: EdgeInsets.only(bottom: bottomInset),
      textScaler: TextScaler.linear(textScale),
      devicePixelRatio: 1.0,
    ),
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: locale,
      theme: ThemeData(
        fontFamily: 'NotoSans',
        brightness: Brightness.light,
      ),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: DefaultTextStyle(
          style: TextStyle(height: lineHeightMultiplier),
          child: child,
        ),
      ),
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setupFirebaseCoreMocks();

  setUpAll(() async {
    await Firebase.initializeApp();

    final bundledFonts = {
      'assets/fonts/NotoSans-Regular.ttf': 'NotoSans',
      'assets/fonts/NotoSansArabic-Regular.ttf': 'NotoSansArabic',
      'assets/fonts/NotoSansDevanagari-Regular.ttf': 'NotoSansDevanagari',
      'assets/fonts/NotoSansMalayalam-Regular.ttf': 'NotoSansMalayalam',
    };

    for (final entry in bundledFonts.entries) {
      final file = File(entry.key);
      if (file.existsSync()) {
        final fontLoader = FontLoader(entry.value);
        fontLoader.addFont(Future.value(ByteData.view(file.readAsBytesSync().buffer)));
        await fontLoader.load();
      }
    }
  });

  setUp(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(
      'dev.flutter.pigeon.firebase_auth_platform_interface.FirebaseAuthHostApi.registerIdTokenListener',
      (ByteData? message) async => const StandardMessageCodec().encodeMessage(<Object?>['mock_token_channel']),
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(
      'dev.flutter.pigeon.firebase_auth_platform_interface.FirebaseAuthHostApi.registerAuthStateListener',
      (ByteData? message) async => const StandardMessageCodec().encodeMessage(<Object?>['mock_auth_channel']),
    );

    SharedPreferences.setMockInitialValues({
      'prompted_country_selection_popup': true,
      'prompted_auto_tracking_popup': true,
      'name': 'Test User',
      'email': 'test@example.com',
      'currency': 'USD',
      'member_since': '2024-01-01T00:00:00.000',
    });
    LocaleService.resetForTesting();
    CurrencyService.resetForTesting();
    await PreferenceService.init();
  });

  final testLanguages = ['ml', 'ta', 'bn', 'hi', 'ar', 'ur', 'de', 'ru', 'zh'];
  final testViewports = [
    const Size(320, 568),
    const Size(360, 640),
    const Size(360, 800),
  ];

  final sampleTxnData = <String, dynamic>{
    'id': 'tx_stress_1',
    'amount': 2500.50,
    'type': 'expense',
    'category': 'Food & Dining',
    'note': 'Dinner celebration with colleagues at downtown restaurant',
    'date': DateTime(2026, 11, 24),
  };

  group('B.5 Comprehensive Overflow Sweep in Stress Mode', () {
    // 1. Home Screen
    for (final lang in testLanguages) {
      for (final vp in testViewports) {
        testWidgets('HomeScreen in $lang on ${vp.width.toInt()}x${vp.height.toInt()}', (tester) async {
          tester.view.physicalSize = vp;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() => tester.view.resetPhysicalSize());

          await tester.pumpWidget(
            _buildStressTestApp(
              child: const HomeScreen(),
              locale: Locale(lang),
              viewportSize: vp,
            ),
          );
          await tester.pump(const Duration(milliseconds: 600));

          final err = tester.takeException();
          expect(err, isNull, reason: 'HomeScreen overflow in $lang on $vp');
        });
      }
    }

    // 2. Add Transaction Screen + Category Sheet + Create Category Modal
    for (final lang in testLanguages) {
      for (final vp in testViewports) {
        testWidgets('AddTransaction Screen in $lang on ${vp.width.toInt()}x${vp.height.toInt()}', (tester) async {
          tester.view.physicalSize = vp;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() => tester.view.resetPhysicalSize());

          final key = GlobalKey<AddTransactionScreenState>();
          await tester.pumpWidget(
            _buildStressTestApp(
              child: AddTransactionScreen(key: key),
              locale: Locale(lang),
              viewportSize: vp,
            ),
          );
          await tester.pump(const Duration(milliseconds: 500));

          var err = tester.takeException();
          expect(err, isNull, reason: 'AddTransactionScreen overflow in $lang on $vp');

          // Open Category Sheet
          key.currentState!.showAllCategoriesSheetForTesting(key.currentContext!);
          await tester.pump(const Duration(milliseconds: 500));

          err = tester.takeException();
          expect(err, isNull, reason: 'Category Sheet overflow in $lang on $vp');

          // Open Create Category Modal
          key.currentState!.showCreateCategoryForTesting();
          await tester.pump(const Duration(milliseconds: 500));

          err = tester.takeException();
          expect(err, isNull, reason: 'Create Category Modal overflow in $lang on $vp');
        });
      }
    }

    // 3. Transaction Detail Screen + Delete Dialog
    for (final lang in testLanguages) {
      for (final vp in testViewports) {
        testWidgets('TransactionDetailScreen in $lang on ${vp.width.toInt()}x${vp.height.toInt()}', (tester) async {
          tester.view.physicalSize = vp;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() => tester.view.resetPhysicalSize());

          final key = GlobalKey<TransactionDetailScreenState>();
          await tester.pumpWidget(
            _buildStressTestApp(
              child: TransactionDetailScreen(key: key, data: sampleTxnData),
              locale: Locale(lang),
              viewportSize: vp,
            ),
          );
          await tester.pump(const Duration(milliseconds: 500));

          var err = tester.takeException();
          expect(err, isNull, reason: 'TransactionDetailScreen overflow in $lang on $vp');

          // Confirm Delete Dialog
          key.currentState!.confirmDeleteForTesting();
          await tester.pump(const Duration(milliseconds: 500));

          err = tester.takeException();
          expect(err, isNull, reason: 'Transaction Delete Dialog overflow in $lang on $vp');
        });
      }
    }

    // 4. Statistics Screen
    for (final lang in testLanguages) {
      for (final vp in testViewports) {
        testWidgets('StatisticsScreen in $lang on ${vp.width.toInt()}x${vp.height.toInt()}', (tester) async {
          tester.view.physicalSize = vp;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() => tester.view.resetPhysicalSize());

          await tester.pumpWidget(
            _buildStressTestApp(
              child: const StatisticsScreen(),
              locale: Locale(lang),
              viewportSize: vp,
            ),
          );
          await tester.pump(const Duration(milliseconds: 600));

          final err = tester.takeException();
          expect(err, isNull, reason: 'StatisticsScreen overflow in $lang on $vp');
        });
      }
    }

    // 5. Filtered Transactions Screen
    for (final lang in testLanguages) {
      for (final vp in testViewports) {
        testWidgets('FilteredTransactionsScreen in $lang on ${vp.width.toInt()}x${vp.height.toInt()}', (tester) async {
          tester.view.physicalSize = vp;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() => tester.view.resetPhysicalSize());

          await tester.pumpWidget(
            _buildStressTestApp(
              child: const FilteredTransactionsScreen(type: 'All'),
              locale: Locale(lang),
              viewportSize: vp,
            ),
          );
          await tester.pump(const Duration(milliseconds: 600));

          final err = tester.takeException();
          expect(err, isNull, reason: 'FilteredTransactionsScreen overflow in $lang on $vp');
        });
      }
    }

    // 6. Profile Screen + Confirmation Dialogs (Logout, Reset Data)
    for (final lang in testLanguages) {
      for (final vp in testViewports) {
        testWidgets('ProfileScreen in $lang on ${vp.width.toInt()}x${vp.height.toInt()}', (tester) async {
          tester.view.physicalSize = vp;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() => tester.view.resetPhysicalSize());

          await tester.pumpWidget(
            _buildStressTestApp(
              child: const ProfileScreen(),
              locale: Locale(lang),
              viewportSize: vp,
            ),
          );
          await tester.pump(const Duration(milliseconds: 600));

          var err = tester.takeException();
          expect(err, isNull, reason: 'ProfileScreen overflow in $lang on $vp');

          // Confirmation dialog
          final ctx = tester.element(find.byType(ProfileScreen));
          ProfileScreen.showConfirmDialogForTesting(
            ctx,
            title: 'Logout',
            message: 'Are you sure you want to log out?',
            confirmLabel: 'Logout',
            isDangerous: true,
          );
          await tester.pump(const Duration(milliseconds: 500));

          err = tester.takeException();
          expect(err, isNull, reason: 'Profile confirm dialog overflow in $lang on $vp');
        });
      }
    }

    // 7. Settings Modal + Export Range Sheet
    for (final lang in testLanguages) {
      for (final vp in testViewports) {
        testWidgets('SettingsModal in $lang on ${vp.width.toInt()}x${vp.height.toInt()}', (tester) async {
          tester.view.physicalSize = vp;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() => tester.view.resetPhysicalSize());

          await tester.pumpWidget(
            _buildStressTestApp(
              child: SettingsModal(onDataCleared: () {}),
              locale: Locale(lang),
              viewportSize: vp,
            ),
          );
          await tester.pump(const Duration(milliseconds: 600));

          var err = tester.takeException();
          expect(err, isNull, reason: 'SettingsModal overflow in $lang on $vp');

          // Export Bottom Sheet
          final ctx = tester.element(find.byType(SettingsModal));
          SettingsModal.showExportBottomSheetForTesting(ctx);
          await tester.pump(const Duration(milliseconds: 500));

          err = tester.takeException();
          expect(err, isNull, reason: 'Export range sheet overflow in $lang on $vp');
        });
      }
    }

    // 8. Language Picker Sheet
    for (final lang in testLanguages) {
      for (final vp in testViewports) {
        testWidgets('LanguagePickerSheet in $lang on ${vp.width.toInt()}x${vp.height.toInt()}', (tester) async {
          tester.view.physicalSize = vp;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() => tester.view.resetPhysicalSize());

          await tester.pumpWidget(
            _buildStressTestApp(
              child: const LanguagePickerSheet(),
              locale: Locale(lang),
              viewportSize: vp,
            ),
          );
          await tester.pump(const Duration(milliseconds: 500));

          final err = tester.takeException();
          expect(err, isNull, reason: 'LanguagePickerSheet overflow in $lang on $vp');
        });
      }
    }

    // 9. CSV Import Preview + Column Mapping Sheet + Category Mapping Sheet
    for (final lang in testLanguages) {
      for (final vp in testViewports) {
        testWidgets('CSV Import & Sheets in $lang on ${vp.width.toInt()}x${vp.height.toInt()}', (tester) async {
          tester.view.physicalSize = vp;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() => tester.view.resetPhysicalSize());

          final csvBytes = utf8.encode('Date,Amount,Category,Note\n2026-11-20,50,Food,Dinner\n');
          final key = GlobalKey<ImportCsvScreenState>();

          await tester.pumpWidget(
            _buildStressTestApp(
              child: ImportCsvScreen(
                key: key,
                rawBytes: csvBytes,
                fileName: 'sample.csv',
              ),
              locale: Locale(lang),
              viewportSize: vp,
            ),
          );
          await tester.pump(const Duration(milliseconds: 600));

          var err = tester.takeException();
          expect(err, isNull, reason: 'ImportCsvScreen overflow in $lang on $vp');

          // Column Mapping Sheet
          key.currentState!.openColumnMappingSheetForTesting();
          await tester.pump(const Duration(milliseconds: 500));

          err = tester.takeException();
          expect(err, isNull, reason: 'ColumnMappingSheet overflow in $lang on $vp');

          // Pop column mapping sheet
          tester.state<NavigatorState>(find.byType(Navigator).last).pop();
          await tester.pump(const Duration(milliseconds: 500));

          // Category Mapping Sheet
          key.currentState!.openCategoryMappingSheetForTesting();
          await tester.pump(const Duration(milliseconds: 500));

          err = tester.takeException();
          expect(err, isNull, reason: 'CategoryMappingSheet overflow in $lang on $vp');
        });
      }
    }

    // 10. Guest Account Modal
    for (final lang in testLanguages) {
      for (final vp in testViewports) {
        testWidgets('SaveGuestAccountModal in $lang on ${vp.width.toInt()}x${vp.height.toInt()}', (tester) async {
          tester.view.physicalSize = vp;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() => tester.view.resetPhysicalSize());

          await tester.pumpWidget(
            _buildStressTestApp(
              child: const SaveGuestAccountModal(),
              locale: Locale(lang),
              viewportSize: vp,
            ),
          );
          await tester.pump(const Duration(milliseconds: 500));

          final err = tester.takeException();
          expect(err, isNull, reason: 'SaveGuestAccountModal overflow in $lang on $vp');
        });
      }
    }
  });
}
