// ignore_for_file: depend_on_referenced_packages
// test/goldens/import_redesign_goldens_test.dart
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:buddy/l10n/app_localizations.dart';
import 'package:buddy/models/category.dart' as cat;
import 'package:buddy/models/transaction.dart';
import 'package:buddy/services/csv_import/commit_service.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/services/preference_service.dart';
import 'package:buddy/utils/app_clock.dart';
import 'package:buddy/utils/colors.dart';
import 'package:buddy/views/screens/import_csv_screen.dart';
import 'package:buddy/views/widgets/import_csv/import_success_and_advanced.dart';

class _RedesignGoldenBackend implements CommitBackend {
  @override
  Future<String?> findExistingCategory(String name, String type) async => 'cat_1';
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

Widget _buildGoldenApp(
  Widget child, {
  required Locale locale,
  required bool isDark,
}) {
  final fontFamily = locale.languageCode == 'ar' ? 'NotoSansArabic' : 'NotoSans';
  final baseTheme = isDark ? AppTheme.darkTheme : AppTheme.lightTheme;
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    locale: locale,
    theme: baseTheme.copyWith(
      textTheme: baseTheme.textTheme.apply(fontFamily: fontFamily),
    ),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: child,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const targetSize = Size(360, 800);

  setUpAll(() async {
    await initializeDateFormatting('en', null);
    await initializeDateFormatting('ar', null);

    for (final fontName in ['NotoSans', 'NotoSansArabic']) {
      final f = File('assets/fonts/$fontName-Regular.ttf');
      if (f.existsSync()) {
        final loader = FontLoader(fontName);
        loader.addFont(Future.value(ByteData.view(f.readAsBytesSync().buffer)));
        await loader.load();
      }
    }
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'prompted_country_selection_popup': true,
      'prompted_auto_tracking_popup': true,
    });
    LocaleService.resetForTesting();
    CurrencyService.resetForTesting();
    await PreferenceService.init();
    AppClock.setMockNow(DateTime(2026, 11, 23, 17, 25, 24));
  });

  tearDownAll(() => AppClock.reset());

  final cleanBytes = utf8.encode(
    'Date,Time,Type,Category,Amount,Note,Source\n'
    '2026-11-20,09:30,Expense,Food,250.00,Team lunch,manual\n'
    '2026-11-21,18:10,Expense,Transport,120.00,Airport cab,manual\n'
    '2026-11-22,10:00,Income,Salary,4500.00,Monthly pay,manual\n',
  );
  final issuesBytes = File(
    'test/csv/fixtures/edge_cases/01_main_edge_cases_buddy_format.csv',
  ).readAsBytesSync();
  final matchColumnsBytes = File(
    'test/csv/fixtures/edge_cases/07_no_header_row.csv',
  ).readAsBytesSync();

  group('Import Redesign Goldens (360x800 Light & Dark, EN & AR)', () {
    for (final lang in ['en', 'ar']) {
      for (final isDark in [false, true]) {
        final modeTag = isDark ? 'dark' : 'light';
        final dirPrefix = lang == 'ar' ? 'ar/' : '';
        final locale = Locale(lang);

        testWidgets('1. Summary Clean - $lang $modeTag', (tester) async {
          tester.view.physicalSize = targetSize;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          await tester.pumpWidget(
            _buildGoldenApp(
              ImportCsvScreen(
                rawBytes: cleanBytes,
                fileName: 'buddy_november.csv',
                commitBackend: _RedesignGoldenBackend(),
              ),
              locale: locale,
              isDark: isDark,
            ),
          );
          await tester.pump(const Duration(milliseconds: 500));
          await expectLater(
            find.byType(MaterialApp),
            matchesGoldenFile('${dirPrefix}import_redesign_summary_clean_${modeTag}_360x800.png'),
          );
        });

        testWidgets('2. Summary With Issues - $lang $modeTag', (tester) async {
          tester.view.physicalSize = targetSize;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          await tester.pumpWidget(
            _buildGoldenApp(
              ImportCsvScreen(
                rawBytes: issuesBytes,
                fileName: '01_main_edge_cases_buddy_format.csv',
                commitBackend: _RedesignGoldenBackend(),
              ),
              locale: locale,
              isDark: isDark,
            ),
          );
          await tester.pump(const Duration(milliseconds: 500));
          await expectLater(
            find.byType(MaterialApp),
            matchesGoldenFile('${dirPrefix}import_redesign_summary_issues_${modeTag}_360x800.png'),
          );
        });

        testWidgets('3. Match Columns - $lang $modeTag', (tester) async {
          tester.view.physicalSize = targetSize;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          await tester.pumpWidget(
            _buildGoldenApp(
              ImportCsvScreen(
                rawBytes: matchColumnsBytes,
                fileName: 'bank_statement.csv',
                commitBackend: _RedesignGoldenBackend(),
              ),
              locale: locale,
              isDark: isDark,
            ),
          );
          await tester.pump(const Duration(milliseconds: 500));
          await expectLater(
            find.byType(MaterialApp),
            matchesGoldenFile('${dirPrefix}import_redesign_match_columns_${modeTag}_360x800.png'),
          );
        });

        testWidgets('4. Success View - $lang $modeTag', (tester) async {
          tester.view.physicalSize = targetSize;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          await tester.pumpWidget(
            _buildGoldenApp(
              ImportSuccessView(
                rowsCommitted: 42,
                isOfflinePending: false,
                batchId: 'batch_42',
                onViewTransactions: () {},
                onUndo: () {},
              ),
              locale: locale,
              isDark: isDark,
            ),
          );
          await tester.pump(const Duration(milliseconds: 500));
          await expectLater(
            find.byType(MaterialApp),
            matchesGoldenFile('${dirPrefix}import_redesign_success_${modeTag}_360x800.png'),
          );
        });
      }
    }
  });
}
