// test/csv/import_csv_screen_test.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:buddy/l10n/app_localizations.dart';
import 'package:buddy/models/transaction.dart';
import 'package:buddy/models/category.dart' as cat;
import 'package:buddy/services/csv_import/csv_models.dart';
import 'package:buddy/services/csv_import/commit_service.dart';
import 'package:buddy/views/screens/import_csv_screen.dart';

class _ScreenTestMockBackend implements CommitBackend {
  int commitChunkCount = 0;
  final List<TransactionModel> committed = [];

  @override
  Future<String?> findExistingCategory(String name, String type) async => null;

  @override
  Future<String> createCategory(cat.Category category) async => 'cat_1';

  @override
  Future<bool> commitChunk(List<TransactionModel> chunk) async {
    commitChunkCount++;
    committed.addAll(chunk);
    return true;
  }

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

Widget _buildTestApp({
  required List<int> bytes,
  required String fileName,
  List<TransactionModel> existingTransactions = const [],
  Locale locale = const Locale('en'),
  CommitBackend? commitBackend,
  ImportPreviewData? initialPreview,
}) {
  return MaterialApp(
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: ImportCsvScreen(
      rawBytes: bytes,
      fileName: fileName,
      existingTransactions: existingTransactions,
      commitBackend: commitBackend,
      initialPreview: initialPreview,
    ),
  );
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('Stage B2: ImportCsvScreen Preview UI', () {
    testWidgets('Renders hero summary, status cards, detected caption, and preview tiles without technical dropdowns',
        (tester) async {
      final csv = '''Date,Time,Type,Category,Amount,Note
2026-11-22,12:00,expense,Food & Dining,50.00,Lunch with friends
2026-11-22,14:30,expense,Transport,15.50,Taxi ride
''';
      final bytes = utf8.encode(csv);

      await tester.pumpWidget(_buildTestApp(
        bytes: bytes,
        fileName: 'transactions_nov.csv',
      ));
      await tester.pumpAndSettle();

      expect(find.text('Import CSV'), findsOneWidget);
      expect(find.text('transactions_nov.csv'), findsOneWidget);
      expect(find.text('2 transactions found'), findsOneWidget);
      expect(find.textContaining('Detected:'), findsOneWidget);

      // No technical selectors on the main flow
      expect(find.text('Auto-detect'), findsNothing);
      expect(find.textContaining('Writes to perform:'), findsNothing);

      // Status cards
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('status_card_ready')),
          matching: find.text('2'),
        ),
        findsOneWidget,
      );

      // Preview rows
      expect(find.text('Lunch with friends'), findsOneWidget);
      expect(find.text('Taxi ride'), findsOneWidget);
      expect(find.text('Import 2 transactions'), findsOneWidget);
    });

    testWidgets('Clean file hides technical selectors behind overflow Not reading it right?',
        (tester) async {
      final csv = '''Date,Category,Amount,Wallet,Currency
22/11/2026,Food & Dining,50.00,Cash,USD
21/11/2026,Transport,20.00,Card,EUR
''';
      final bytes = utf8.encode(csv);

      await tester.pumpWidget(_buildTestApp(
        bytes: bytes,
        fileName: 'multi_wallet.csv',
      ));
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('import_overflow_menu')), findsOneWidget);
      expect(find.text('Auto-detect'), findsNothing);
      expect(find.text('Import 2 transactions'), findsOneWidget);
    });

    testWidgets('Toggling "already in Buddy" switch updates Ready count cleanly',
        (tester) async {
      final existing = [
        TransactionModel(
          amount: 50.00,
          type: 'expense',
          date: DateTime(2026, 11, 22, 12, 0),
          category: 'Food & Dining',
          icon: 0xe237,
          note: 'Pizza',
        ),
      ];

      final csv = '''Date,Time,Type,Category,Amount,Note
2026-11-22,12:00,expense,Food & Dining,50.00,Pizza
2026-11-22,14:00,expense,Transport,15.00,Taxi
''';
      final bytes = utf8.encode(csv);

      await tester.pumpWidget(_buildTestApp(
        bytes: bytes,
        fileName: 'with_duplicates.csv',
        existingTransactions: existing,
      ));
      await tester.pumpAndSettle();

      expect(
        find.descendant(
          of: find.byKey(const ValueKey('status_card_ready')),
          matching: find.text('1'),
        ),
        findsOneWidget,
      );
      expect(find.text('1 already in Buddy (skipped)'), findsOneWidget);
      expect(find.text('Import 1 transaction'), findsOneWidget);

      final switchFinder = find.byKey(const ValueKey('duplicates_toggle_switch'));
      await tester.ensureVisible(switchFinder);
      await tester.tap(switchFinder);
      await tester.pumpAndSettle();

      expect(
        find.descendant(
          of: find.byKey(const ValueKey('status_card_ready')),
          matching: find.text('2'),
        ),
        findsOneWidget,
      );
      expect(find.text('Import 2 transactions'), findsOneWidget);
    });

    testWidgets('Tapping Import button in Stage B3 executes batch commit and shows success feedback',
        (tester) async {
      final backend = _ScreenTestMockBackend();
      final csv = '''Date,Amount,Category\n2026-11-22,10.00,Food & Dining\n''';
      final bytes = utf8.encode(csv);

      await tester.pumpWidget(_buildTestApp(
        bytes: bytes,
        fileName: 'simple.csv',
        commitBackend: backend,
      ));
      await tester.pumpAndSettle();

      // Tap import button
      final importButton = find.text('Import 1 transaction');
      expect(importButton, findsOneWidget);
      await tester.tap(importButton);
      await tester.pumpAndSettle();

      // Verify that backend was invoked
      expect(backend.commitChunkCount, 1);
      expect(backend.committed.length, 1);
      expect(backend.committed.first.category, 'Food & Dining');
      expect(backend.committed.first.amount, 10.00);
      expect(backend.committed.first.autoDetected, isFalse);
      expect(backend.committed.first.notificationSource, 'csv_import');
    });

    testWidgets('Double-tap on Import button is blocked and does not trigger duplicate commits',
        (tester) async {
      final backend = _ScreenTestMockBackend();
      final csv = '''Date,Amount,Category\n2026-11-22,10.00,Food & Dining\n''';
      final bytes = utf8.encode(csv);

      await tester.pumpWidget(_buildTestApp(
        bytes: bytes,
        fileName: 'simple.csv',
        commitBackend: backend,
      ));
      await tester.pumpAndSettle();

      final importButton = find.text('Import 1 transaction');
      expect(importButton, findsOneWidget);

      // Fast double-tap
      await tester.tap(importButton);
      await tester.tap(importButton, warnIfMissed: false);
      await tester.pumpAndSettle();

      // Backend should only have been committed once!
      expect(backend.commitChunkCount, 1);
    });

    testWidgets('Back button navigates back without writing data',
        (tester) async {
      final csv = '''Date,Amount,Category\n2026-11-22,10.00,Food & Dining\n''';
      final bytes = utf8.encode(csv);

      bool navigatedBack = false;

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (ctx) => ElevatedButton(
              onPressed: () {
                Navigator.of(ctx).push(
                  MaterialPageRoute(
                    builder: (_) => ImportCsvScreen(
                      rawBytes: bytes,
                      fileName: 'test.csv',
                    ),
                  ),
                ).then((_) {
                  navigatedBack = true;
                });
              },
              child: const Text('Open Import'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Open screen
      await tester.tap(find.text('Open Import'));
      await tester.pumpAndSettle();
      expect(find.text('Import CSV'), findsOneWidget);

      // Tap back icon button
      final backButton = find.byIcon(Icons.arrow_back_rounded);
      expect(backButton, findsOneWidget);
      await tester.tap(backButton);
      await tester.pumpAndSettle();

      expect(navigatedBack, isTrue);
      expect(find.text('Open Import'), findsOneWidget);
    });

    testWidgets('Tapping Category Mapping opens bottom sheet with Expense and Income tabs',
        (tester) async {
      final csv = '''Date,Type,Category,Amount,Note
2026-11-22,expense,Dining Out,25.00,Lunch
2026-11-22,income,Consulting Fee,500.00,Client project
''';
      final bytes = utf8.encode(csv);

      await tester.pumpWidget(_buildTestApp(
        bytes: bytes,
        fileName: 'categorized.csv',
      ));
      await tester.pumpAndSettle();

      // Tap Edit on Categories card
      final mapButton = find.byKey(const ValueKey('category_mapping_button'));
      expect(mapButton, findsOneWidget);
      await tester.ensureVisible(mapButton);
      await tester.tap(mapButton);
      await tester.pumpAndSettle();

      // Bottom sheet should now be visible with tabs
      expect(find.textContaining('Expense Categories (1)'), findsOneWidget);
      expect(find.textContaining('Income Categories (1)'), findsOneWidget);

      // Verify category items in Expense tab (inside ImportCategoryMappingSheet)
      expect(
        find.descendant(
          of: find.byType(BottomSheet),
          matching: find.text('Dining Out'),
        ),
        findsWidgets,
      );

      // Switch to Income tab
      await tester.tap(find.textContaining('Income Categories (1)'));
      await tester.pumpAndSettle();

      expect(
        find.descendant(
          of: find.byType(BottomSheet),
          matching: find.text('Consulting Fee'),
        ),
        findsWidgets,
      );

      // Tap Save
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      // Sheet is closed
      expect(find.textContaining('Expense Categories (1)'), findsNothing);
    });

    testWidgets('Exceeding 2,000-row limit in preview displays clear warning banner and disables import button',
        (tester) async {
      final rows = List.generate(
        2001,
        (i) => ImportRow(
          rawRowIndex: i + 1,
          date: DateTime(2026, 11, 22),
          amount: 10.0,
          type: 'expense',
          category: 'Food & Dining',
          rawCategory: 'Food & Dining',
        ),
      );

      final preview = ImportPreviewData(
        format: ImportFormat.buddy,
        encoding: CsvEncoding.utf8,
        delimiter: ',',
        dateFormatPreference: DateFormatPreference.auto,
        rows: rows,
        categoryMappings: {},
      );

      await tester.pumpWidget(_buildTestApp(
        bytes: utf8.encode('dummy'),
        fileName: 'huge_file.csv',
        initialPreview: preview,
      ));
      await tester.pumpAndSettle();

      // Warning banner is displayed with exact row counts
      expect(
        find.text('File contains 2001 rows, which exceeds the safe limit of 2000 rows.'),
        findsOneWidget,
      );

      // Import button is disabled
      final importButton = tester.widget<ElevatedButton>(
        find.byKey(const ValueKey('primary_import_button')),
      );
      expect(importButton.onPressed, isNull);
    });

    testWidgets('Overflow -> Not reading it right? opens Advanced options with Format selector',
        (tester) async {
      final csv = '''Date,Amount,Category\n2026-11-22,10.00,Food & Dining\n''';
      final bytes = utf8.encode(csv);

      await tester.pumpWidget(_buildTestApp(
        bytes: bytes,
        fileName: 'simple.csv',
      ));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('import_overflow_menu')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Not reading it right?'));
      await tester.pumpAndSettle();

      final formatDropdown = find.text('Auto-detect');
      expect(formatDropdown, findsOneWidget);
      await tester.tap(formatDropdown);
      await tester.pumpAndSettle();

      expect(find.text('Auto-detect'), findsWidgets);
      expect(find.text('Buddy export'), findsWidgets);
      expect(find.text('Other CSV file'), findsWidgets);
    });

    testWidgets('Success screen shows Undo and opens confirmation dialog before deleting',
        (tester) async {
      final backend = _ScreenTestMockBackend();
      final csv = '''Date,Amount,Category\n2026-11-22,10.00,Food & Dining\n''';
      final bytes = utf8.encode(csv);

      await tester.pumpWidget(_buildTestApp(
        bytes: bytes,
        fileName: 'simple.csv',
        commitBackend: backend,
      ));
      await tester.pumpAndSettle();

      // Tap import
      final importButton = find.text('Import 1 transaction');
      await tester.tap(importButton);
      await tester.pumpAndSettle();

      // Success view shows Undo button and View transactions
      expect(find.byKey(const ValueKey('import_success_view')), findsOneWidget);
      final undoAction = find.byKey(const ValueKey('success_undo_button'));
      expect(undoAction, findsOneWidget);

      // Tap Undo
      await tester.tap(undoAction);
      await tester.pumpAndSettle();

      // Confirmation dialog must appear
      final dialogFinder = find.byType(AlertDialog);
      expect(dialogFinder, findsOneWidget);
      expect(find.text('Delete Imported Transactions?'), findsOneWidget);
      expect(find.textContaining('delete 1 transaction'), findsOneWidget);
      expect(find.descendant(of: dialogFinder, matching: find.text('Cancel')), findsOneWidget);
      expect(find.descendant(of: dialogFinder, matching: find.text('Delete')), findsOneWidget);

      // Tap Cancel in dialog -> dialog dismisses without deleting
      await tester.tap(find.descendant(of: dialogFinder, matching: find.text('Cancel')));
      await tester.pumpAndSettle();
      expect(find.text('Delete Imported Transactions?'), findsNothing);
    });
  });
}
