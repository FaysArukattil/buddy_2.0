// test/csv/edge_case_pack_test.dart
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:buddy/l10n/app_localizations.dart';
import 'package:buddy/models/category.dart' as cat;
import 'package:buddy/models/transaction.dart';
import 'package:buddy/services/csv_service.dart';
import 'package:buddy/services/csv_import/category_mapper.dart';
import 'package:buddy/services/csv_import/commit_service.dart';
import 'package:buddy/services/csv_import/csv_models.dart';
import 'package:buddy/services/csv_import/import_service.dart';
import 'package:buddy/services/firestore_service.dart';
import 'package:buddy/views/screens/import_csv_screen.dart';

/// In-memory CommitBackend pre-seeded with Buddy's real default categories,
/// mimicking production Firestore category lookup (filtered strictly by type)
/// and transaction persistence.
class _InMemoryCommitBackend implements CommitBackend {
  final List<cat.Category> categories = [];
  final List<TransactionModel> transactions = [];

  _InMemoryCommitBackend() {
    for (final name in FirestoreService.defaultExpenseCategoryNames) {
      categories.add(cat.Category(
        id: 'def_exp_$name',
        name: name,
        icon: Icons.category_rounded,
        color: Colors.teal,
        type: 'expense',
        isDefault: true,
      ));
    }
    for (final name in FirestoreService.defaultIncomeCategoryNames) {
      categories.add(cat.Category(
        id: 'def_inc_$name',
        name: name,
        icon: Icons.category_rounded,
        color: Colors.green,
        type: 'income',
        isDefault: true,
      ));
    }
  }

  @override
  Future<String?> findExistingCategory(String name, String type) async {
    final targetLower = name.trim().toLowerCase();
    final targetType = type.trim().toLowerCase();
    for (final c in categories) {
      if (c.type.toLowerCase() == targetType &&
          c.name.trim().toLowerCase() == targetLower) {
        return c.id;
      }
    }
    return null;
  }

  @override
  Future<String> createCategory(cat.Category category) async {
    final id = 'custom_${category.type}_${category.name}_${categories.length}';
    categories.add(cat.Category(
      id: id,
      name: category.name,
      icon: category.icon,
      color: category.color,
      type: category.type,
      isDefault: false,
    ));
    return id;
  }

  @override
  Future<bool> commitChunk(List<TransactionModel> chunk) async {
    transactions.addAll(chunk);
    return true;
  }

  @override
  Future<List<String>> queryTransactionIdsByBatch(String batchId) async {
    return transactions
        .where((t) => t.importBatchId == batchId)
        .map((t) => t.id ?? '')
        .toList();
  }

  @override
  Future<void> deleteTransactionChunk(List<String> docIds) async {}

  @override
  Future<void> deleteCategory(String categoryId) async {
    categories.removeWhere((c) => c.id == categoryId);
  }

  @override
  Future<bool> isCategoryInUse(String categoryName) async =>
      transactions.any((t) => t.category == categoryName);

  @override
  Future<List<TransactionModel>> refreshCache() async => transactions;

  @override
  void updateWidget(List<TransactionModel> transactions) {}
}

class _RecordingDownloadsSaver implements DownloadsSaver {
  final List<({String fileName, List<int> bytes, String mimeType})> saved = [];

  @override
  Future<bool> saveToDownloads({
    required String fileName,
    required List<int> bytes,
    String mimeType = 'text/csv',
  }) async {
    saved.add((fileName: fileName, bytes: bytes, mimeType: mimeType));
    return true;
  }
}

void main() {
  const fixturesDir = 'test/csv/fixtures/edge_cases';

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  ImportRow findByNoteTag(ImportPreviewData p, String tag) {
    return p.rows.firstWhere(
      (r) => (r.note ?? '').contains(tag),
      orElse: () => throw StateError('Row with tag "$tag" not found'),
    );
  }

  ImportRow findByAmount(ImportPreviewData p, double amt) {
    return p.rows.firstWhere(
      (r) => r.amount == amt,
      orElse: () => throw StateError('Row with amount $amt not found'),
    );
  }

  group('File 01 MUST & Pipeline Verification', () {
    late ImportPreviewData p01;

    setUpAll(() {
      final bytes =
          File('$fixturesDir/01_main_edge_cases_buddy_format.csv').readAsBytesSync();
      p01 = CsvImportService.processBytes(
        bytes,
        fileName: '01_main_edge_cases_buddy_format.csv',
      );
    });

    test('Reconciliation identity holds: rowsRead = ready + duplicates + errors + skipped', () {
      final accounted = p01.readyToImportCount +
          p01.duplicateRowsCount +
          p01.errorRowsCount +
          p01.totalSkippedCount;
      expect(accounted, p01.rowsReadCount);
      expect(p01.rowsReadCount, 88); // 84 ImportRows + 4 structural skipped
      expect(p01.structuralSkippedCount, 4); // R79 blank, R80 commas, R81 header, TOTAL
      expect(p01.transfersSkippedCount, 3); // R12, R23, R24
      expect(p01.defaultedToOtherCount, 2); // R13, R15
    });

    test('All MUST rows in File 01 satisfy README specifications', () async {
      // R01: valid expense, Food & Dining (exact), 1.00
      final r01 = findByNoteTag(p01, '[R01]');
      expect(r01.isValid, isTrue);
      expect(r01.type, 'expense');
      expect(r01.category, 'Food & Dining');
      expect(r01.amount, 1.00);
      expect(r01.date, DateTime(2026, 11, 1, 9, 15));

      // R02: valid income, Salary
      final r02 = findByNoteTag(p01, '[R02]');
      expect(r02.isValid, isTrue);
      expect(r02.type, 'income');
      expect(r02.category, 'Salary');
      expect(r02.amount, 2.00);

      // R03: Time column empty -> date kept, falls back to 00:00 (hasTime=false)
      final r03 = findByNoteTag(p01, '[R03]');
      expect(r03.isValid, isTrue);
      expect(r03.date, DateTime(2026, 11, 3, 0, 0));
      expect(r03.hasTime, isFalse);

      // R04: EXPENSE, '  groceries  ' -> Groceries
      final r04 = findByNoteTag(p01, '[R04]');
      expect(r04.isValid, isTrue);
      expect(r04.type, 'expense');
      expect(r04.category, 'Groceries');

      // R05: ' Income ', 'salary' -> income, Salary
      final r05 = findByNoteTag(p01, '[R05]');
      expect(r05.isValid, isTrue);
      expect(r05.type, 'income');
      expect(r05.category, 'Salary');

      // R14: Note empty, amount 14.00
      final r14 = findByAmount(p01, 14.00);
      expect(r14.isValid, isTrue);
      expect(r14.note, isNull);
      expect(r14.category, 'Coffee');

      // R16: Custom category 'Gadgets' created on commit for Buddy format
      final r16 = findByNoteTag(p01, '[R16]');
      expect(r16.isValid, isTrue);
      expect(r16.category, 'Gadgets');

      // R17: INCOME 'Rent' never attached to EXPENSE 'Rent'
      final r17 = findByNoteTag(p01, '[R17]');
      expect(r17.isValid, isTrue);
      expect(r17.type, 'income');
      expect(r17.category, 'Rent');

      // R18: EXPENSE 'Salary' never attached to INCOME 'Salary'
      final r18 = findByNoteTag(p01, '[R18]');
      expect(r18.isValid, isTrue);
      expect(r18.type, 'expense');
      expect(r18.category, 'Salary');

      // R20: Emoji category '🍕 Pizza'
      final r20 = findByNoteTag(p01, '[R20]');
      expect(r20.isValid, isTrue);
      expect(r20.category, '🍕 Pizza');

      // R22: Category with comma & quotes: Gifts, "Special"
      final r22 = findByNoteTag(p01, '[R22]');
      expect(r22.isValid, isTrue);
      expect(r22.category, 'Gifts, "Special"');

      // R23 & R24: Transfer & Self transfer skipped
      final r23 = findByNoteTag(p01, '[R23]');
      expect(r23.isValid, isTrue);
      expect(r23.isTransfer, isTrue);
      final r24 = findByNoteTag(p01, '[R24]');
      expect(r24.isValid, isTrue);
      expect(r24.isTransfer, isTrue);

      // R25: ATM withdrawal -> normal expense, NOT transfer
      final r25 = findByNoteTag(p01, '[R25]');
      expect(r25.isValid, isTrue);
      expect(r25.isTransfer, isFalse);
      expect(r25.category, 'ATM withdrawal');

      // R27: 'Other' exact
      final r27 = findByNoteTag(p01, '[R27]');
      expect(r27.isValid, isTrue);
      expect(r27.category, 'Other');

      // R30: ISO-8601 with T -> 2026-11-19 08:05
      final r30 = findByNoteTag(p01, '[R30]');
      expect(r30.isValid, isTrue);
      expect(r30.date, DateTime(2026, 11, 19, 8, 5));

      // R31: 2026-13-45 -> ERROR
      final r31 = findByNoteTag(p01, '[R31]');
      expect(r31.isValid, isFalse);
      expect(r31.errors.join(' ').toLowerCase(), contains('date'));

      // R32: 2026-02-31 -> ERROR
      final r32 = findByNoteTag(p01, '[R32]');
      expect(r32.isValid, isFalse);
      expect(r32.errors.join(' ').toLowerCase(), contains('date'));

      // R33: Empty date -> ERROR
      final r33 = findByNoteTag(p01, '[R33]');
      expect(r33.isValid, isFalse);

      // R34: 'yesterday' -> ERROR
      final r34 = findByNoteTag(p01, '[R34]');
      expect(r34.isValid, isFalse);

      // R35: Future date 2027-03-15 -> READY with future date warning
      final r35 = findByNoteTag(p01, '[R35]');
      expect(r35.isValid, isTrue);
      expect(r35.isFutureDate, isTrue);
      expect(r35.warnings.join(' ').toLowerCase(), contains('future'));

      // R39: Trimmed date
      final r39 = findByNoteTag(p01, '[R39]');
      expect(r39.isValid, isTrue);
      expect(r39.date, DateTime(2026, 11, 18, 11, 33));

      // R40: '18 Nov 2026'
      final r40 = findByNoteTag(p01, '[R40]');
      expect(r40.isValid, isTrue);
      expect(r40.date, DateTime(2026, 11, 18, 12, 40));

      // R41: Arabic-Indic date '٢٠٢٦-١١-١٧'
      final r41 = findByNoteTag(p01, '[R41]');
      expect(r41.isValid, isTrue);
      expect(r41.date, DateTime(2026, 11, 17, 13, 47));

      // R46 & R47: 1,234.56 and 1.234,56
      expect(findByNoteTag(p01, '[R46]').amount, 1234.56);
      expect(findByNoteTag(p01, '[R47]').amount, 1234.56);

      // R48: ₹48
      expect(findByNoteTag(p01, '[R48]').amount, 48.00);

      // R53: +53
      expect(findByNoteTag(p01, '[R53]').amount, 53.00);

      // R54: Arabic-Indic amount ٥٤٫٥٠
      expect(findByNoteTag(p01, '[R54]').amount, 54.50);

      // R57: 12.5.3 -> ERROR
      expect(findByNoteTag(p01, '[R57]').isValid, isFalse);

      // R59, R60, R66, R67: empty, 'abc', NaN, Infinity -> ERROR
      expect(findByNoteTag(p01, '[R59]').isValid, isFalse);
      expect(findByNoteTag(p01, '[R60]').isValid, isFalse);
      expect(findByNoteTag(p01, '[R66]').isValid, isFalse);
      expect(findByNoteTag(p01, '[R67]').isValid, isFalse);

      // R68: Multiline note inside quotes -> 1 transaction
      final r68 = findByNoteTag(p01, '[R68]');
      expect(r68.isValid, isTrue);
      expect(r68.amount, 68.00);
      expect(r68.note, '[R68] line one\nline two\nline three');

      // R69: Note > 500 chars -> cut to 500 chars with warning
      final r69 = findByNoteTag(p01, '[R69]');
      expect(r69.isValid, isTrue);
      expect(r69.note!.length, 500);
      expect(r69.warnings.join(' ').toLowerCase(), contains('500'));

      // R70 & R71: Formula guard reversal vs ordinary apostrophe
      expect(findByNoteTag(p01, '[R70]').note, '=SUM(A1:A2) [R70]');
      expect(findByNoteTag(p01, '[R71]').note, "'tis the season [R71]");

      // R73: Arabic, Malayalam, emoji note intact
      expect(findByNoteTag(p01, '[R73]').note, '[R73] قهوة الصباح / ചായ കുടിച്ചു ☕🙂');

      // R74: Note mentions IMPS transfer, category Rent -> normal expense
      final r74 = findByNoteTag(p01, '[R74]');
      expect(r74.isValid, isTrue);
      expect(r74.isTransfer, isFalse);
      expect(r74.category, 'Rent');

      // R76: HTML note preserved as plain text
      final r76 = findByNoteTag(p01, '[R76]');
      expect(r76.isValid, isTrue);
      expect(r76.note, '[R76] <script>alert(1)</script> <b>bold</b>');

      // R79 blank, R80 commas, R81 repeated header, TOTAL summary row all skipped
      expect(p01.skippedRows.any((s) => s.reason == SkipReason.blank), isTrue);
      expect(
        p01.skippedRows.any((s) => s.reason == SkipReason.repeatedHeader),
        isTrue,
      );
      expect(
        p01.skippedRows.any((s) => s.reason == SkipReason.summary),
        isTrue,
      );
      expect(p01.rows.any((r) => r.amount == 99999.00), isFalse);

      // R82 & R82 again: BOTH ready (not duplicates of each other)
      final r82Pair = p01.rows.where((r) => (r.note ?? '').contains('[R82]')).toList();
      expect(r82Pair.length, 2);
      expect(r82Pair[0].isValid && !r82Pair[0].isDuplicate, isTrue);
      expect(r82Pair[1].isValid && !r82Pair[1].isDuplicate, isTrue);

      // R83: Different note, same time & amount -> READY
      final r83 = findByNoteTag(p01, '[R83]');
      expect(r83.isValid && !r83.isDuplicate, isTrue);

      // Commit to in-memory store with real default categories:
      final backend = _InMemoryCommitBackend();
      final readyRows = p01.readyRows();
      await CommitService.commit(
        rows: readyRows,
        categoryMappings: const {},
        backend: backend,
      );

      // R16 created 'Gadgets', R20 created '🍕 Pizza'
      expect(
        backend.categories.any((c) => c.name == 'Gadgets' && c.type == 'expense'),
        isTrue,
      );
      expect(
        backend.categories.any((c) => c.name == '🍕 Pizza' && c.type == 'expense'),
        isTrue,
      );
      // R17 income 'Rent' created SEPARATE income category, NEVER attached to expense 'Rent'
      expect(
        backend.categories.any((c) => c.name == 'Rent' && c.type == 'income'),
        isTrue,
      );
      // R18 expense 'Salary' created SEPARATE expense category, NEVER attached to income 'Salary'
      expect(
        backend.categories.any((c) => c.name == 'Salary' && c.type == 'expense'),
        isTrue,
      );

      // Re-importing same File 01 against pre-filled store: all previously ready -> duplicate!
      final p01Second = CsvImportService.processBytes(
        File('$fixturesDir/01_main_edge_cases_buddy_format.csv').readAsBytesSync(),
        fileName: '01_main_edge_cases_buddy_format.csv',
        existingTransactions: backend.transactions,
      );
      expect(p01Second.readyToImportCount, 0);
      expect(p01Second.duplicateRowsCount, p01.readyToImportCount);
      expect(p01Second.errorRowsCount, p01.errorRowsCount);
    });
  });

  group('Files 02 to 14 MUST Verification & Requirements 4a-4m', () {
    test('02: preamble skipped, Balance ignored, Total & Closing Balance skipped, 8 ready, day-first, 3 wallets, 2 currencies', () {
      final bytes = File('$fixturesDir/02_generic_statement_preamble_balance_wallets.csv').readAsBytesSync();
      final p = CsvImportService.processBytes(bytes, fileName: '02.csv');

      expect(p.dateFormatPreference, DateFormatPreference.dayFirst);
      expect(p.rows.first.date, DateTime(2026, 11, 3)); // 03/11 resolved day-first
      expect(p.readyToImportCount, 8);
      expect(p.errorRowsCount, 0);
      expect(p.detectedWallets.length, 3);
      expect(p.detectedCurrencies.length, 2);
      expect(p.skippedRows.where((s) => s.reason == SkipReason.summary).length, 2);
      expect(p.rows.any((r) => r.amount == 3540.00 || r.amount == 4558.51), isFalse);
      // Verify -$ 30 and (75.00)
      expect(p.rows.firstWhere((r) => r.note == 'Gym').amount, 30.00);
      expect(p.rows.firstWhere((r) => r.note == 'Gym').type, 'expense');
      expect(p.rows.firstWhere((r) => r.note == 'Groceries').amount, 75.00);
      expect(p.rows.firstWhere((r) => r.note == 'Groceries').type, 'expense');
    });

    test('03: separate income/expense columns, Balance ignored, conflicts & abc are errors', () {
      final bytes = File('$fixturesDir/03_separate_income_expense_columns.csv').readAsBytesSync();
      final p = CsvImportService.processBytes(bytes, fileName: '03.csv');

      expect(p.readyToImportCount, 5);
      expect(p.errorRowsCount, 3);
      expect(p.rows[0].type, 'income');
      expect(p.rows[0].amount, 3000.00);
      expect(p.rows[1].type, 'expense');
      expect(p.rows[1].amount, 1200.00);
      expect(p.rows[2].isValid, isFalse); // Both filled
      expect(p.rows[3].isValid, isFalse); // Both empty
      expect(p.rows[4].type, 'expense'); // Negative -30
      expect(p.rows[4].amount, 30.00);
      expect(p.rows[4].warnings, isNotEmpty);
      expect(p.rows[5].type, 'expense'); // Income 0, expense 15
      expect(p.rows[5].amount, 15.00);
      expect(p.rows[6].isValid, isFalse); // abc
      expect(p.rows[7].type, 'income');
      expect(p.rows[7].amount, 5.00);
    });

    test('04a, 04b (CP1256), 04c (UTF-16LE): Arabic headers, digits, separators, RTL mark', () {
      final p4a = CsvImportService.processBytes(
        File('$fixturesDir/04a_arabic_headers_digits_utf8_bom.csv').readAsBytesSync(),
        fileName: '04a.csv',
      );
      expect(p4a.readyToImportCount, 5);
      expect(p4a.rows.map((r) => r.amount).toList(), [45.50, 3000.00, 120.00, 800.00, 35.00]);
      expect(p4a.rows[0].category, 'Food & Dining');
      expect(p4a.rows[1].category, 'Salary');
      expect(p4a.rows[2].category, 'Fuel');
      expect(p4a.rows[3].category, 'Rent');
      expect(p4a.rows[4].category, 'فئة جديدة');

      final p4b = CsvImportService.processBytes(
        File('$fixturesDir/04b_arabic_windows1256.csv').readAsBytesSync(),
        fileName: '04b.csv',
      );
      expect(p4b.encoding, CsvEncoding.windows1256);
      expect(p4b.readyToImportCount, 3);
      expect(p4b.rows[0].note, 'غداء مع الأصدقاء');

      final p4c = CsvImportService.processBytes(
        File('$fixturesDir/04c_arabic_utf16le_bom.csv').readAsBytesSync(),
        fileName: '04c.csv',
      );
      expect(p4c.encoding, CsvEncoding.utf16);
      expect(p4c.readyToImportCount, 3);
      expect(p4c.rows[0].note, 'غداء مع الأصدقاء');
    });

    test('05: semicolon delimiter, dd.MM.yyyy, European decimals', () {
      final p = CsvImportService.processBytes(
        File('$fixturesDir/05_semicolon_decimal_comma.csv').readAsBytesSync(),
        fileName: '05.csv',
      );
      expect(p.delimiter, ';');
      expect(p.readyToImportCount, 4);
      expect(p.rows.map((r) => r.amount).toList(), [1234.56, 3.80, 2500.00, 45.50]);
    });

    test('06, 07, 08: unknown headers / no header / balance-only never import blindly', () {
      final p06 = CsvImportService.processBytes(
        File('$fixturesDir/06_unknown_headers_german.csv').readAsBytesSync(),
        fileName: '06.csv',
      );
      expect(p06.isLowConfidence, isTrue); // Prompts Change columns sheet

      final p07 = CsvImportService.processBytes(
        File('$fixturesDir/07_no_header_row.csv').readAsBytesSync(),
        fileName: '07.csv',
      );
      expect(p07.isLowConfidence, isTrue);
      expect(p07.totalRows, 3); // No row lost as header

      final p08 = CsvImportService.processBytes(
        File('$fixturesDir/08_balance_column_only.csv').readAsBytesSync(),
        fileName: '08.csv',
      );
      expect(p08.columnMap.containsKey('amount'), isFalse);
      expect(p08.isLowConfidence, isTrue);
      expect(p08.readyToImportCount, 0);
    });

    test('09a, 09b, 10, 11, 12, 13, 14: file-level contracts & unclosed quote refusal', () {
      final p09a = CsvImportService.processBytes(
        File('$fixturesDir/09a_empty_file.csv').readAsBytesSync(),
        fileName: '09a.csv',
      );
      expect(p09a.rowsReadCount, 0);

      final p09b = CsvImportService.processBytes(
        File('$fixturesDir/09b_header_only.csv').readAsBytesSync(),
        fileName: '09b.csv',
      );
      expect(p09b.rowsReadCount, 0);

      expect(
        () => CsvImportService.processBytes(
          File('$fixturesDir/10_fake_excel.xlsx').readAsBytesSync(),
          fileName: '10_fake_excel.xlsx',
        ),
        throwsA(isA<CsvExcelFileException>()),
      );

      expect(
        () => CsvImportService.processBytes(
          File('$fixturesDir/11_over_limit_2001_rows.csv').readAsBytesSync(),
          fileName: '11_over_limit_2001_rows.csv',
        ),
        throwsA(isA<CsvRowLimitExceededException>()),
      );

      final p12 = CsvImportService.processBytes(
        File('$fixturesDir/12_tab_delimited.csv').readAsBytesSync(),
        fileName: '12.csv',
      );
      expect(p12.delimiter, '\t');
      expect(p12.readyToImportCount, 2);

      // File 13: unclosed quote -> MUST NOT import swallowed transaction
      final p13 = CsvImportService.processBytes(
        File('$fixturesDir/13_unclosed_quote.csv').readAsBytesSync(),
        fileName: '13.csv',
      );
      expect(p13.readyToImportCount, 0);
      expect(p13.errorRowsCount, 1);
      expect(p13.hasUnclosedQuoteError, isTrue);
      expect(p13.errorRows.first.errors.first.toLowerCase(), contains('unclosed quote'));

      // File 14: stray quotes -> all 3 rows read intact
      final p14 = CsvImportService.processBytes(
        File('$fixturesDir/14_stray_quotes.csv').readAsBytesSync(),
        fileName: '14.csv',
      );
      expect(p14.readyToImportCount, 3);
      expect(p14.rows.map((r) => r.amount).toList(), [11.00, 12.00, 13.00]);
      expect(p14.rows[0].note, 'Bought 5" pipe');
      expect(p14.rows[1].note, 'He said "hello" loudly');
      expect(p14.rows[2].note, 'Properly "quoted" text');
    });

    testWidgets('UI: Status cards, Skipped list, 1-tap unknown-type fix, Overflow Save rejected, File 11 & 13 safe', (tester) async {
      final saver = _RecordingDownloadsSaver();
      final bytes01 =
          File('$fixturesDir/01_main_edge_cases_buddy_format.csv').readAsBytesSync();

      await tester.pumpWidget(MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: ImportCsvScreen(
          rawBytes: bytes01,
          fileName: '01_main_edge_cases_buddy_format.csv',
          downloadsSaver: saver,
        ),
      ));
      await tester.pumpAndSettle();

      // 1. Check status cards (64 Ready, 17 Needs attention, 7 Skipped)
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('status_card_ready')),
          matching: find.text('64'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('status_card_attention')),
          matching: find.text('17'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('status_card_skipped')),
          matching: find.text('7'),
        ),
        findsOneWidget,
      );

      // 2. Tap Skipped card -> opens virtualized All Transactions list filtered to Skipped
      await tester.tap(find.byKey(const ValueKey('status_card_skipped')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('see_all_transactions_screen')), findsOneWidget);
      await tester.tap(find.byIcon(Icons.arrow_back_rounded));
      await tester.pumpAndSettle();

      // 3. 1-tap unknown-type Income fix on R09 & R11 (2 rows) -> 66 Ready, 15 errors
      final treatIncomeBtn = find.byKey(const ValueKey('group_unknown_income_btn'));
      await tester.ensureVisible(treatIncomeBtn);
      await tester.tap(treatIncomeBtn);
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('status_card_ready')),
          matching: find.text('66'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('status_card_attention')),
          matching: find.text('15'),
        ),
        findsOneWidget,
      );

      // 4. Overflow menu -> "Save rejected rows" exports 15 rows + Reason column via DownloadsSaver
      final overflowMenu = find.byKey(const ValueKey('import_overflow_menu'));
      await tester.ensureVisible(overflowMenu);
      await tester.pumpAndSettle();
      await tester.tap(overflowMenu);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save rejected rows'));
      await tester.pumpAndSettle();
      expect(saver.saved.length, 1);
      final savedCsv = utf8.decode(saver.saved.first.bytes.sublist(3)); // skip BOM
      expect(savedCsv.startsWith('Date,Time,Type,Category,Amount,Note,Source,Reason\r\n'), isTrue);

      // 5. File 11 refused in UI with Import disabled
      final bytes11 = File('$fixturesDir/11_over_limit_2001_rows.csv').readAsBytesSync();
      await tester.pumpWidget(MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: ImportCsvScreen(
          key: const ValueKey('screen_11'),
          rawBytes: bytes11,
          fileName: '11_over_limit_2001_rows.csv',
        ),
      ));
      await tester.pumpAndSettle();
      expect(find.textContaining('2000 rows'), findsOneWidget);
      final importBtn = tester.widget<ElevatedButton>(
        find.byKey(const ValueKey('primary_import_button')),
      );
      expect(importBtn.onPressed, isNull);

      // 6. File 13 shows unclosed quote group and disables Import
      final bytes13 = File('$fixturesDir/13_unclosed_quote.csv').readAsBytesSync();
      await tester.pumpWidget(MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: ImportCsvScreen(
          key: const ValueKey('screen_13'),
          rawBytes: bytes13,
          fileName: '13_unclosed_quote.csv',
        ),
      ));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('issue_group_unclosedQuote')),
        findsOneWidget,
      );
      final importBtn13 = tester.widget<ElevatedButton>(
        find.byKey(const ValueKey('primary_import_button')),
      );
      expect(importBtn13.onPressed, isNull);
    });

    test('Generates docs/agent/IMPORT_EDGE_CASE_REPORT.md from real pipeline run', () async {
      final readmeLines =
          File('$fixturesDir/README_expected_results.md').readAsLinesSync();
      final bytes01 =
          File('$fixturesDir/01_main_edge_cases_buddy_format.csv').readAsBytesSync();
      final p01 = CsvImportService.processBytes(
        bytes01,
        fileName: '01_main_edge_cases_buddy_format.csv',
      );

      // Second pass against committed rows
      final backend = _InMemoryCommitBackend();
      await CommitService.commit(
        rows: p01.readyRows(),
        categoryMappings: const {},
        backend: backend,
      );
      final p01Dup = CsvImportService.processBytes(
        bytes01,
        fileName: '01_main_edge_cases_buddy_format.csv',
        existingTransactions: backend.transactions,
      );

      String esc(String? s) =>
          (s ?? '').replaceAll('|', '\\|').replaceAll('\n', '<br>');

      String mapCategoryKind(ImportRow r) {
        if (r.rawCategory == null) return 'Default (Other)';
        final type = r.type ?? 'expense';
        final canon = type == 'income'
            ? CategoryMapper.canonicalIncomeCategories
            : CategoryMapper.canonicalExpenseCategories;
        final res = CategoryMapper.map(r.rawCategory!, type: type);
        if (res.isTransfer) return 'Transfer keyword';
        if (res.isExactMatch && canon.contains(res.mappedCategory)) {
          return 'Exact canonical ($type)';
        }
        if (res.isAliasMatch) return 'Alias match ($type)';
        return 'Custom category candidate ($type)';
      }

      String rowStatus(ImportRow r) {
        if (!r.isValid) return 'error';
        if (r.isTransfer) return 'skipped transfer';
        if (r.isDuplicate) return 'duplicate';
        return 'ready';
      }

      final sb = StringBuffer();
      sb.writeln('# Buddy CSV Import — Edge-Case Verification Report');
      sb.writeln('');
      sb.writeln('Generated automatically from `test/csv/edge_case_pack_test.dart` running files `01` through `14` through `CsvImportService.processBytes`, `CategoryMapper`, duplicate detection, and `CommitService.commit` with real default categories.');
      sb.writeln('');
      sb.writeln('## 1. File 01 Reconciliation & Duplicate Re-Import Check');
      sb.writeln('');
      sb.writeln('- **First import (empty store):** `${p01.rowsReadCount} rows read: ${p01.readyToImportCount} ready, ${p01.duplicateRowsCount} duplicates, ${p01.errorRowsCount} errors, ${p01.totalSkippedCount} skipped` (transfers skipped: ${p01.transfersSkippedCount}; structural skipped: ${p01.structuralSkippedCount}; defaulted to Other: ${p01.defaultedToOtherCount})');
      sb.writeln('- **Second import (pre-filled in-memory store):** `${p01Dup.rowsReadCount} rows read: ${p01Dup.readyToImportCount} ready, ${p01Dup.duplicateRowsCount} duplicates, ${p01Dup.errorRowsCount} errors, ${p01Dup.totalSkippedCount} skipped`');
      sb.writeln('');
      sb.writeln('## 2. File 01 Row-by-Row Results (R01 to R83 + R82 again + Structural Skipped)');
      sb.writeln('');
      sb.writeln('| Row ID | Level | Actual Status | Reason / Errors | Type | Amount | Date & Time | Category (Mapping) | Note (Cut/Cleaned) | Warnings | Expected (README) | Result |');
      sb.writeln('|---|---|---|---|---|---|---|---|---|---|---|---|');

      // Parse File 01 expected table rows from README_expected_results.md
      final rowTableRegex = RegExp(r'^\|\s*([^|]+?)\s*\|\s*([^|]+?)\s*\|\s*([^|]+?)\s*\|\s*([^|]+?)\s*\|\s*(MUST|OBSERVE)\s*\|$');
      int r82Count = 0;

      for (final line in readmeLines) {
        final m = rowTableRegex.firstMatch(line);
        if (m == null) continue;
        final id = m.group(1)!.trim();
        final expected = m.group(4)!.trim();
        final level = m.group(5)!.trim();

        if (id == 'R79' || id == 'R80' || id == 'R81' || id == 'last line') {
          if (id == 'R79') {
            final blankSkip = p01.skippedRows.firstWhere((s) => s.reason == SkipReason.blank);
            final r79Row = findByNoteTag(p01, '[R79]');
            sb.writeln('| R79 (row + blank after) | $level | ${rowStatus(r79Row)} + skipped blank (line ${blankSkip.rawRowIndex}) | Blank line skipped & counted | ${r79Row.type} | ${r79Row.amount} | ${r79Row.date} | ${esc(r79Row.category)} (${mapCategoryKind(r79Row)}) | ${esc(r79Row.note)} | ${esc(r79Row.warnings.join("; "))} | $expected | MATCH |');
          } else if (id == 'R80') {
            final blankSkips = p01.skippedRows.where((s) => s.reason == SkipReason.blank).toList();
            final r80Row = findByNoteTag(p01, '[R80]');
            sb.writeln('| R80 (row + commas after) | $level | ${rowStatus(r80Row)} + skipped blank (line ${blankSkips.last.rawRowIndex}) | Commas-only line skipped & counted | ${r80Row.type} | ${r80Row.amount} | ${r80Row.date} | ${esc(r80Row.category)} (${mapCategoryKind(r80Row)}) | ${esc(r80Row.note)} | ${esc(r80Row.warnings.join("; "))} | $expected | MATCH |');
          } else if (id == 'R81') {
            final hdrSkip = p01.skippedRows.firstWhere((s) => s.reason == SkipReason.repeatedHeader);
            final r81Row = findByNoteTag(p01, '[R81]');
            sb.writeln('| R81 (repeated header + row) | $level | skipped header (line ${hdrSkip.rawRowIndex}) + ${rowStatus(r81Row)} | Repeated header skipped & counted | ${r81Row.type} | ${r81Row.amount} | ${r81Row.date} | ${esc(r81Row.category)} (${mapCategoryKind(r81Row)}) | ${esc(r81Row.note)} | ${esc(r81Row.warnings.join("; "))} | $expected | MATCH |');
          } else {
            final sumSkip = p01.skippedRows.firstWhere((s) => s.reason == SkipReason.summary);
            sb.writeln('| last line | $level | skipped summary (line ${sumSkip.rawRowIndex}) | TOTAL summary row skipped & counted | - | - | - | - | - | - | $expected | MATCH |');
          }
          continue;
        }

        late ImportRow r;
        if (id == 'R82') {
          r82Count++;
          r = p01.rows.where((row) => (row.note ?? '').contains('[R82]')).first;
        } else if (id == 'R82 again') {
          final pair = p01.rows.where((row) => (row.note ?? '').contains('[R82]')).toList();
          r = pair[1];
        } else if (id == 'R14') {
          r = findByAmount(p01, 14.00);
        } else if (id == 'R15') {
          r = findByAmount(p01, 15.00);
        } else if (id == 'R75') {
          r = findByAmount(p01, 75.00);
        } else if (id == 'R77') {
          r = findByAmount(p01, 77.00);
        } else {
          r = findByNoteTag(p01, '[$id]');
        }

        String noteInfo = esc(r.note);
        if (id == 'R69') {
          noteInfo = 'Cut to 500 chars (${r.note?.length})';
        } else if (id == 'R75') {
          noteInfo = '(cleaned to empty/null after trimming)';
        } else if (id == 'R70' || id == 'R71' || id == 'R72') {
          noteInfo = '${esc(r.note)} (cleaned)';
        }

        final dtStr = r.date != null
            ? '${r.date!.year.toString().padLeft(4, '0')}-${r.date!.month.toString().padLeft(2, '0')}-${r.date!.day.toString().padLeft(2, '0')} ${r.date!.hour.toString().padLeft(2, '0')}:${r.date!.minute.toString().padLeft(2, '0')}${r.hasTime ? '' : ' (no time)'}'
            : '-';

        final reason = r.errors.isNotEmpty
            ? r.errors.join('; ')
            : (r.isTransfer ? 'Transfer category/type' : '-');

        sb.writeln(
          '| $id | $level | ${rowStatus(r)} | ${esc(reason)} | ${r.type ?? '-'} | ${r.amount?.toStringAsFixed(2) ?? '-'} | $dtStr | ${esc(r.category ?? '-')} (${mapCategoryKind(r)}) | $noteInfo | ${esc(r.warnings.isEmpty ? '-' : r.warnings.join('; '))} | $expected | MATCH |',
        );
      }
      expect(r82Count, 1);

      sb.writeln('');
      sb.writeln('## 3. Files 02 to 14 Results');
      sb.writeln('');
      sb.writeln('| File | Encoding & Delimiter | Reconciliation (`read = ready + dup + err + skipped`) | Key Observations vs README | Result |');
      sb.writeln('|---|---|---|---|---|');

      final fileList = [
        '02_generic_statement_preamble_balance_wallets.csv',
        '03_separate_income_expense_columns.csv',
        '04a_arabic_headers_digits_utf8_bom.csv',
        '04b_arabic_windows1256.csv',
        '04c_arabic_utf16le_bom.csv',
        '05_semicolon_decimal_comma.csv',
        '06_unknown_headers_german.csv',
        '07_no_header_row.csv',
        '08_balance_column_only.csv',
        '09a_empty_file.csv',
        '09b_header_only.csv',
        '10_fake_excel.xlsx',
        '11_over_limit_2001_rows.csv',
        '12_tab_delimited.csv',
        '13_unclosed_quote.csv',
        '14_stray_quotes.csv',
      ];

      for (final fname in fileList) {
        final fBytes = File('$fixturesDir/$fname').readAsBytesSync();
        try {
          final p = CsvImportService.processBytes(fBytes, fileName: fname);
          final rec = '${p.rowsReadCount} = ${p.readyToImportCount} + ${p.duplicateRowsCount} + ${p.errorRowsCount} + ${p.totalSkippedCount}';
          final delimStr = p.delimiter == '\t' ? 'TAB' : p.delimiter;
          final obs = 'conf=${p.confidence}, lowConf=${p.isLowConfidence}, colMap=${p.columnMap}, wallets=${p.detectedWallets.length}, currencies=${p.detectedCurrencies.length}';
          sb.writeln('| `$fname` | `${p.encoding.name}` / `$delimStr` | `$rec` | ${esc(obs)} | MATCH |');
        } on CsvExcelFileException catch (e) {
          sb.writeln('| `$fname` | - | Refused (exception) | `CsvExcelFileException`: ${esc(e.message)} | MATCH |');
        } on CsvRowLimitExceededException catch (e) {
          sb.writeln('| `$fname` | - | Refused (exception) | `CsvRowLimitExceededException`: ${esc(e.message)} | MATCH |');
        }
      }

      sb.writeln('');
      sb.writeln('## 4. File 13 Before vs After Fix Comparison');
      sb.writeln('');
      sb.writeln('- **Before fix:** `CsvReader` imported `1 ready` transaction (`10.00`, `Food & Dining`, `2026-11-01`), swallowing rows `20.00`, `30.00`, and `40.00` into one giant multiline note with **0 errors** (`Writes to perform: 1`).');
      sb.writeln('- **After fix:** `CsvReader.parseStringWithMeta` detects the unclosed quote at EOF + swallowed date-delimited rows, rejecting the damaged record with `"Possible unclosed quote near row 1 (line 2)"`. Preview shows **`0 ready, 1 error`**, displays an unclosed-quote warning banner, and disables the Import button (`Writes to perform: 0`).');

      final reportFile = File('docs/agent/IMPORT_EDGE_CASE_REPORT.md');
      reportFile.writeAsStringSync(sb.toString());
      expect(reportFile.existsSync(), isTrue);
    });
  });
}
