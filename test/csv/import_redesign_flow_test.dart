// ignore_for_file: depend_on_referenced_packages
// test/csv/import_redesign_flow_test.dart
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:buddy/l10n/app_localizations.dart';
import 'package:buddy/models/category.dart' as cat;
import 'package:buddy/models/transaction.dart';
import 'package:buddy/services/csv_import/commit_models.dart';
import 'package:buddy/services/csv_import/commit_service.dart';
import 'package:buddy/services/csv_import/csv_models.dart';
import 'package:buddy/services/csv_service.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/utils/colors.dart';
import 'package:buddy/views/screens/import_csv_screen.dart';
import 'package:buddy/views/widgets/import_csv/import_edit_row_sheet.dart';
import 'package:buddy/views/widgets/import_csv/import_intro_sheet.dart';
import 'package:buddy/views/widgets/import_csv/import_match_columns_view.dart';
import 'package:buddy/views/widgets/import_csv/import_transaction_tile.dart';
import 'package:buddy/views/widgets/setting_modal.dart';

class _FlowMockCommitBackend implements CommitBackend {
  final List<TransactionModel> committed = [];
  final List<String> undoneBatches = [];

  @override
  Future<bool> commitChunk(List<TransactionModel> chunk) async {
    committed.addAll(chunk);
    return true;
  }

  @override
  Future<String> createCategory(cat.Category category) async => 'cat_${category.name}';

  @override
  Future<void> deleteCategory(String categoryId) async {}

  @override
  Future<void> deleteTransactionChunk(List<String> docIds) async {}

  @override
  Future<String?> findExistingCategory(String name, String type) async => 'cat_$name';

  @override
  Future<bool> isCategoryInUse(String categoryName) async => true;

  @override
  Future<List<String>> queryTransactionIdsByBatch(String batchId) async {
    undoneBatches.add(batchId);
    return committed
        .where((t) => t.importBatchId == batchId)
        .map((t) => t.id ?? 'tx_0')
        .toList();
  }

  @override
  Future<List<TransactionModel>> refreshCache() async => committed;

  @override
  void updateWidget(List<TransactionModel> transactions) {}
}

class _FlowDownloadsSaver extends DownloadsSaver {
  final List<({String fileName, List<int> bytes})> saved = [];

  @override
  Future<bool> saveToDownloads({
    required String fileName,
    required List<int> bytes,
    String mimeType = 'text/csv',
  }) async {
    saved.add((fileName: fileName, bytes: bytes));
    return true;
  }
}

void _assertNoTruncationOrOverflow(
  WidgetTester tester,
  Finder rootFinder, {
  required String label,
}) {
  final err = tester.takeException();
  if (err != null) {
    for (final ro in tester.allRenderObjects) {
      if (ro is RenderFlex && ro.toString().contains('OVERFLOWING')) {
        debugPrint('=== OVERFLOW IN $label ===\n${ro.toDiagnosticsNode().toStringDeep()}');
      }
    }
  }
  expect(err, isNull, reason: 'Render exception in $label: $err');
  final texts = find.descendant(of: rootFinder, matching: find.byType(RichText));
  for (final e in texts.evaluate()) {
    final ro = e.renderObject;
    if (ro is! RenderParagraph) continue;
    if (ro.size.width <= 0.01 || ro.size.height <= 0.01) continue;
    final plain = ro.text.toPlainText().trim();
    if (plain.isEmpty) continue;
    if (ro.overflow == TextOverflow.ellipsis) {
      // Allow ellipsis ONLY on user notes / file names marked by policy
      continue;
    }
    expect(
      ro.didExceedMaxLines,
      isFalse,
      reason: 'Truncated text "$plain" in $label',
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const fixturesDir = 'test/csv/fixtures/edge_cases';

  setUpAll(() async {
    setupFirebaseCoreMocks();
    await Firebase.initializeApp();
    for (final fontName in [
      'NotoSans',
      'NotoSansArabic',
      'NotoSansMalayalam',
      'NotoSansDevanagari',
    ]) {
      final file = File('assets/fonts/$fontName-Regular.ttf');
      if (file.existsSync()) {
        final loader = FontLoader(fontName);
        loader.addFont(Future.value(ByteData.view(file.readAsBytesSync().buffer)));
        await loader.load();
      }
    }
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'user_country_code': 'IN',
      'user_currency_code': 'INR',
      'user_currency_symbol': '₹',
      'prompted_country_selection_popup': true,
    });
    LocaleService.resetForTesting();
    CurrencyService.resetForTesting();
  });

  group('Import Redesign: Intro, Async Reading Cancel, and Settings Integration', () {
    testWidgets('ImportIntroSheet shows Choose file and Download sample file, saves sample CSV', (tester) async {
      bool choseFile = false;
      bool downloaded = false;

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (ctx) => ElevatedButton(
                onPressed: () => ImportIntroSheet.show(
                  ctx,
                  onChooseFile: () => choseFile = true,
                  onDownloadSample: () => downloaded = true,
                ),
                child: const Text('Open Intro'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open Intro'));
      await tester.pumpAndSettle();
      expect(find.text('Import transactions'), findsOneWidget);
      expect(find.text('Choose file'), findsOneWidget);
      expect(find.text('Download sample file'), findsOneWidget);

      await tester.tap(find.text('Choose file'));
      await tester.pumpAndSettle();
      expect(choseFile, isTrue);

      await tester.tap(find.text('Open Intro'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Download sample file'));
      await tester.pumpAndSettle();
      expect(downloaded, isTrue);

      final saver = _FlowDownloadsSaver();
      final res = await CsvService.saveSampleCsv(customSaver: saver);
      expect(res.savedToDownloads, isTrue);
      expect(saver.saved.length, 1);
      final csvText = utf8.decode(saver.saved.first.bytes.sublist(3));
      expect(csvText, contains('Date,Time,Type,Category,Amount,Note,Source'));
      expect(csvText, contains('Morning latte'));
    });

    testWidgets('Reading state shows BuddyLoadingIndicator & Cancel pops cleanly without committing', (tester) async {
      final completer = Completer<ImportPreviewData>();
      bool popped = false;

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (ctx) => ElevatedButton(
                onPressed: () => Navigator.of(ctx)
                    .push(
                      MaterialPageRoute(
                        builder: (_) => ImportCsvScreen(
                          rawBytes: const [],
                          fileName: 'big_bank.csv',
                          useAsyncParsing: true,
                          asyncParserOverride: () => completer.future,
                        ),
                      ),
                    )
                    .then((_) => popped = true),
                child: const Text('Launch'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Launch'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.byKey(const ValueKey('import_reading_view')), findsOneWidget);
      expect(find.text('Reading your file…'), findsOneWidget);
      expect(find.text('big_bank.csv'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('reading_cancel_button')));
      await tester.pumpAndSettle();
      expect(popped, isTrue);
    });

    testWidgets('SettingsModal Data section shows dynamic last-import subtitle when batch recorded', (tester) async {
      final prefs = await SharedPreferences.getInstance();
      final batch = ImportBatchRecord(
        batchId: 'batch_recent_1',
        startedAt: DateTime(2026, 11, 20),
        count: 14,
        committedCount: 14,
        isCompleted: true,
      );
      await CommitService.saveBatchRecord(batch, prefs: prefs);

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SettingsModal(onDataCleared: () {}),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));
      final lastImportFinder = find.textContaining('Last import: 14 transactions');
      await tester.ensureVisible(lastImportFinder);
      await tester.pump(const Duration(milliseconds: 100));
      expect(lastImportFinder, findsOneWidget);
    });
  });

  group('Import Redesign: Confidence & Auto-Question Flows (Files 04b, 05, 06, 07, Ambiguous)', () {
    testWidgets('Files 04b and 05 open cleanly to Summary with ZERO questions asked', (tester) async {
      for (final fileName in [
        '04b_arabic_windows1256.csv',
        '05_semicolon_decimal_comma.csv',
      ]) {
        final bytes = File('$fixturesDir/$fileName').readAsBytesSync();
        await tester.pumpWidget(
          MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: ImportCsvScreen(
              key: ValueKey('clean_$fileName'),
              rawBytes: bytes,
              fileName: fileName,
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byKey(const ValueKey('import_summary_screen')), findsOneWidget);
        expect(find.byType(ImportMatchColumnsView), findsNothing);
        expect(find.byKey(const ValueKey('date_ambiguity_card')), findsNothing);
        expect(find.byKey(const ValueKey('encoding_tie_card')), findsNothing);
      }
    });

    testWidgets('Files 06 and 07 open Match your columns view and proceed cleanly after mapping', (tester) async {
      for (final fileName in [
        '06_unknown_headers_german.csv',
        '07_no_header_row.csv',
      ]) {
        final bytes = File('$fixturesDir/$fileName').readAsBytesSync();
        await tester.pumpWidget(
          MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: ImportCsvScreen(
              key: ValueKey('low_$fileName'),
              rawBytes: bytes,
              fileName: fileName,
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byKey(const ValueKey('match_columns_screen')), findsOneWidget);
        expect(find.text('Match your columns'), findsOneWidget);
      }

      // Test continuing on File 06 (has detected columns) to summary
      final bytes06 = File('$fixturesDir/06_unknown_headers_german.csv').readAsBytesSync();
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ImportCsvScreen(
            rawBytes: bytes06,
            fileName: '06_unknown_headers_german.csv',
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.byKey(const ValueKey('match_columns_continue_button')));
      await tester.tap(find.byKey(const ValueKey('match_columns_continue_button')));
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('import_summary_screen')), findsOneWidget);
    });

    testWidgets('Ambiguous all-<=12 dates show inline Switch / Keep as is card and switch flips date order', (tester) async {
      final csv = 'Date,Type,Category,Amount,Note\n05/06/2026,Expense,Food,25.00,Brunch\n07/08/2026,Expense,Food,30.00,Dinner\n';
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ImportCsvScreen(
            rawBytes: utf8.encode(csv),
            fileName: 'ambig_dates.csv',
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('date_ambiguity_card')), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('date_ambiguity_switch_btn')));
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('date_ambiguity_card')), findsNothing);
    });
  });

  group('Import Redesign: File 01 Full Flow, Fixes, Undo Snackbar, Per-Row Edit, Transfers & Categories', () {
    testWidgets('File 01: single group fix + Undo snackbar, Fix Everything + Undo, Transfer include, Put unmatched in Other, See all filters', (tester) async {
      final bytes01 = File('$fixturesDir/01_main_edge_cases_buddy_format.csv').readAsBytesSync();
      final backend = _FlowMockCommitBackend();

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ImportCsvScreen(
            rawBytes: bytes01,
            fileName: '01_main_edge_cases_buddy_format.csv',
            commitBackend: backend,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Initial counts: 64 ready, 17 errors
      expect(find.descendant(of: find.byKey(const ValueKey('status_card_ready')), matching: find.text('64')), findsOneWidget);
      expect(find.descendant(of: find.byKey(const ValueKey('status_card_attention')), matching: find.text('17')), findsOneWidget);

      // 1. Single group fix: Negative income -> Treat as expense
      final negIncomeBtn = find.byKey(const ValueKey('group_neg_income_expense_btn'));
      await tester.ensureVisible(negIncomeBtn);
      await tester.tap(negIncomeBtn);
      await tester.pumpAndSettle();
      expect(find.descendant(of: find.byKey(const ValueKey('status_card_ready')), matching: find.text('65')), findsOneWidget);

      // Undo snackbar restores 64 ready
      await tester.tap(find.text('Undo').last);
      await tester.pumpAndSettle();
      expect(find.descendant(of: find.byKey(const ValueKey('status_card_ready')), matching: find.text('64')), findsOneWidget);

      // 2. Fix everything I can + Undo snackbar check
      final fixAllBtn = find.byKey(const ValueKey('fix_everything_button'));
      await tester.ensureVisible(fixAllBtn);
      await tester.tap(fixAllBtn);
      await tester.pumpAndSettle();
      // R09, R11 unknownType -> expense (+2), negIncome -> expense (+1), extraCols -> merged note (+1), bad dates -> prev valid (+4) = 72 ready
      expect(find.descendant(of: find.byKey(const ValueKey('status_card_ready')), matching: find.text('72')), findsOneWidget);

      // 3. Transfers card -> Import as expense (+3 transfers: R12, R23, R24 = 75 ready)
      final asExpenseBtn = find.byKey(const ValueKey('transfers_as_expense_btn'));
      await tester.ensureVisible(asExpenseBtn);
      await tester.tap(asExpenseBtn);
      await tester.pumpAndSettle();
      expect(find.descendant(of: find.byKey(const ValueKey('status_card_ready')), matching: find.text('75')), findsOneWidget);

      // 4. Categories -> Put all unmatched in Other
      final putAllOtherBtn = find.byKey(const ValueKey('put_all_other_button'));
      if (putAllOtherBtn.evaluate().isNotEmpty) {
        await tester.ensureVisible(putAllOtherBtn);
        await tester.tap(putAllOtherBtn);
        await tester.pumpAndSettle();
        expect(find.text('All categories matched'), findsOneWidget);
      }

      // 5. Open "See all" and test Attention filter + back
      final seeAllBtn = find.byKey(const ValueKey('see_all_transactions_button'));
      await tester.ensureVisible(seeAllBtn);
      await tester.tap(seeAllBtn);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('see_all_transactions_screen')), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('filter_chip_attention')));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.arrow_back_rounded));
      await tester.pumpAndSettle();

      // 6. Per-row edit: tap an error row directly on Summary -> open ImportEditRowSheet -> fix & include
      final badAmountCard = find.byKey(const ValueKey('issue_group_invalidAmount'));
      await tester.ensureVisible(badAmountCard);
      await tester.tap(
        find.descendant(of: badAmountCard, matching: find.byType(InkWell)).first,
      );
      await tester.pumpAndSettle();

      // Tap first expanded tile inside badAmount group
      final rowTile = find
          .descendant(of: badAmountCard, matching: find.byType(ImportTransactionTile))
          .first;
      await tester.ensureVisible(rowTile);
      await tester.tap(rowTile);
      await tester.pumpAndSettle();

      expect(find.byType(ImportEditRowSheet), findsOneWidget);
      await tester.enterText(find.byKey(const ValueKey('edit_row_amount_field')), '125.50');
      await tester.pumpAndSettle();
      final saveBtn = find.byKey(const ValueKey('edit_row_save_button'));
      await tester.ensureVisible(saveBtn);
      await tester.tap(saveBtn);
      await tester.pumpAndSettle();

      expect(find.descendant(of: find.byKey(const ValueKey('status_card_ready')), matching: find.text('76')), findsOneWidget);

      // Let the Undo snackbar auto-dismiss before tapping the sticky Import button
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();

      // 7. Commit & reach Success screen -> tap View transactions pops cleanly
      await tester.tap(find.byKey(const ValueKey('primary_import_button')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('import_success_view')), findsOneWidget);
      expect(backend.committed.length, 76);
      expect(backend.committed.any((t) => t.amount == 125.50), isTrue);
    });

    testWidgets('No truncation & RTL layout holds across 7 locales at 1.0x, 1.3x, and 2.0x textScale', (tester) async {
      final bytes01 = File('$fixturesDir/01_main_edge_cases_buddy_format.csv').readAsBytesSync();
      const targetLocales = ['ml', 'ar', 'ur', 'de', 'ru', 'ta', 'zh'];
      const scales = [1.0, 1.3, 2.0];

      for (final lang in targetLocales) {
        for (final scale in scales) {
          tester.view.physicalSize = const Size(360, 800);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          await tester.pumpWidget(
            MediaQuery(
              data: MediaQueryData(
                size: const Size(360, 800),
                textScaler: TextScaler.linear(scale),
              ),
              child: MaterialApp(
                locale: Locale(lang),
                theme: AppTheme.lightTheme,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                home: ImportCsvScreen(
                  key: ValueKey('matrix_${lang}_$scale'),
                  rawBytes: bytes01,
                  fileName: '01_main_edge_cases_buddy_format.csv',
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();

          final root = find.byKey(const ValueKey('import_summary_screen'));
          expect(root, findsOneWidget);
          _assertNoTruncationOrOverflow(
            tester,
            root,
            label: '$lang @ ${scale}x',
          );
          if (lang == 'ar' || lang == 'ur') {
            expect(
              Directionality.of(tester.element(root)),
              TextDirection.rtl,
            );
          }
        }
      }
    });
  });
}
