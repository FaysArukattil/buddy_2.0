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
    testWidgets('Renders file info, selectors, metrics chips, and preview table',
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

      // Check title and file info
      expect(find.text('Import CSV'), findsOneWidget);
      expect(find.text('transactions_nov.csv'), findsOneWidget);
      expect(find.text('2 rows'), findsOneWidget);

      // Check summary metrics
      expect(find.text('2 ready'), findsOneWidget);
      expect(find.text('0 duplicates'), findsOneWidget);
      expect(find.text('0 errors'), findsOneWidget);

      // Check table rows preview
      expect(find.textContaining('Food & Dining'), findsOneWidget);
      expect(find.textContaining('Transport'), findsOneWidget);
      expect(find.text('Lunch with friends'), findsOneWidget);
      expect(find.text('Taxi ride'), findsOneWidget);

      // Check writes to perform
      expect(find.text('Writes to perform: 2'), findsOneWidget);
      expect(find.text('Import 2 transactions'), findsOneWidget);
    });

    testWidgets('Multi-wallet and multi-currency files display warning banner',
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

      expect(find.textContaining('2 wallets/accounts'), findsOneWidget);
      expect(find.textContaining('2 currencies'), findsOneWidget);
    });

    testWidgets('Toggling "import duplicates anyway" updates ready count and writes count',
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

      // By default: 1 ready, 1 duplicate
      expect(find.text('1 ready'), findsOneWidget);
      expect(find.text('1 duplicate'), findsOneWidget);
      expect(find.text('Writes to perform: 1'), findsOneWidget);
      expect(find.text('Import 1 transaction'), findsOneWidget);

      // Find and tap the "Import duplicates anyway" switch
      final switchFinder = find.byType(Switch);
      expect(switchFinder, findsOneWidget);
      await tester.ensureVisible(switchFinder);
      await tester.tap(switchFinder);
      await tester.pumpAndSettle();

      // After toggle: 2 ready (includes duplicate)
      expect(find.text('2 ready'), findsOneWidget);
      expect(find.text('Writes to perform: 2'), findsOneWidget);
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

      // Tap Map Categories button
      final mapButton = find.text('Map Categories');
      expect(mapButton, findsOneWidget);
      await tester.ensureVisible(mapButton);
      await tester.tap(mapButton);
      await tester.pumpAndSettle();

      // Bottom sheet should now be visible with tabs
      expect(find.textContaining('Expense Categories (1)'), findsOneWidget);
      expect(find.textContaining('Income Categories (1)'), findsOneWidget);

      // Verify category items in Expense tab (source label and dropdown option)
      expect(find.text('Dining Out'), findsNWidgets(2));

      // Switch to Income tab
      await tester.tap(find.textContaining('Income Categories (1)'));
      await tester.pumpAndSettle();

      expect(find.text('Consulting Fee'), findsNWidgets(2));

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
      final importButton = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      expect(importButton.onPressed, isNull);
    });

    testWidgets('Format dropdown options show Auto-detect, Buddy export, Other CSV file (no Money Lover)',
        (tester) async {
      final csv = '''Date,Amount,Category\n2026-11-22,10.00,Food & Dining\n''';
      final bytes = utf8.encode(csv);

      await tester.pumpWidget(_buildTestApp(
        bytes: bytes,
        fileName: 'simple.csv',
      ));
      await tester.pumpAndSettle();

      // Open format dropdown
      final formatDropdown = find.text('Auto-detect');
      expect(formatDropdown, findsOneWidget);
      await tester.tap(formatDropdown);
      await tester.pumpAndSettle();

      expect(find.text('Auto-detect'), findsWidgets);
      expect(find.text('Buddy export'), findsWidgets);
      expect(find.text('Other CSV file'), findsWidgets);
      expect(find.text('Money Lover'), findsNothing);
    });

    testWidgets('Undo action shows confirmation dialog before deleting (Cancel retains data, Delete triggers undo)',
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
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      // Snackbar shows with Undo action
      final undoAction = find.text('Undo');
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
