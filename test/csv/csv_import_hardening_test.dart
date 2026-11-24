// test/csv/csv_import_hardening_test.dart
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:buddy/services/csv_import/csv_models.dart';
import 'package:buddy/services/csv_import/import_service.dart';
import 'package:buddy/services/csv_import/format_detector.dart';

void main() {
  const samplesDir = 'docs/agent/test_csv_samples';

  group('Phase 6/7: CSV Importer Hardening & 10 Synthetic Fixtures', () {
    test('1. Buddy Standard Format: processes all 10 rows cleanly', () {
      final file = File('$samplesDir/format_1_buddy_standard.csv');
      final bytes = file.readAsBytesSync();
      final preview = CsvImportService.processBytes(bytes, fileName: file.path);

      expect(preview.totalRows, 10);
      expect(preview.validRowsCount, 10);
      expect(preview.rows.where((r) => r.type == 'income').length, 2);
      expect(preview.rows.where((r) => r.type == 'expense').length, 8);
      expect(preview.confidence, 1.0);
    });

    test('2. Signed Amount with DD/MM/YYYY: signs determine income vs expense', () {
      final file = File('$samplesDir/format_2_signed_amount_ddmmyyyy.csv');
      final bytes = file.readAsBytesSync();
      final preview = CsvImportService.processBytes(bytes, fileName: file.path);

      expect(preview.totalRows, 10);
      expect(preview.validRowsCount, 10);
      // Negative amounts are expense, positive are income
      final expenses = preview.rows.where((r) => r.type == 'expense').toList();
      final incomes = preview.rows.where((r) => r.type == 'income').toList();
      expect(expenses.length, 7);
      expect(incomes.length, 3);

      // Verify DD/MM/YYYY parsed
      final firstRow = preview.rows.first;
      expect(firstRow.date?.year, 2026);
      expect(firstRow.date?.month, 11);
      expect(firstRow.date?.day, 20);
    });

    test('3. Separate Income and Expense Columns: resolves correct amount and type', () {
      final file = File('$samplesDir/format_3_separate_income_expense.csv');
      final bytes = file.readAsBytesSync();
      final preview = CsvImportService.processBytes(bytes, fileName: file.path);

      expect(preview.totalRows, 10);
      expect(preview.validRowsCount, 10);
      final incomes = preview.rows.where((r) => r.type == 'income').toList();
      final expenses = preview.rows.where((r) => r.type == 'expense').toList();
      expect(incomes.length, 3);
      expect(expenses.length, 7);

      final salaryRow = preview.rows.firstWhere((r) => r.category == 'Salary');
      expect(salaryRow.amount, 3500.00);
      expect(salaryRow.type, 'income');
    });

    test('4. Debit/Credit Type Words: maps Debit -> expense, Credit -> income', () {
      final file = File('$samplesDir/format_4_debit_credit_type_words.csv');
      final bytes = file.readAsBytesSync();
      final preview = CsvImportService.processBytes(bytes, fileName: file.path);

      expect(preview.totalRows, 10);
      expect(preview.validRowsCount, 10);
      final debits = preview.rows.where((r) => r.type == 'expense').toList();
      final credits = preview.rows.where((r) => r.type == 'income').toList();
      expect(debits.length, 7);
      expect(credits.length, 3);
    });

    test('5. Arabic Windows-1256 Encoding: auto-detects CP1256 and maps Arabic headers', () {
      final file = File('$samplesDir/format_5_arabic_windows1256.csv');
      final bytes = file.readAsBytesSync();
      final preview = CsvImportService.processBytes(bytes, fileName: file.path);

      expect(preview.totalRows, 10);
      expect(preview.validRowsCount, 10);
      expect(preview.encoding, CsvEncoding.windows1256);
      // Arabic type 'دخل' is income, 'مصروف' is expense
      final incomes = preview.rows.where((r) => r.type == 'income').toList();
      final expenses = preview.rows.where((r) => r.type == 'expense').toList();
      expect(incomes.length, 3);
      expect(expenses.length, 7);
    });

    test('6. Arabic UTF-8 with BOM: strips BOM and parses Arabic headers and notes', () {
      final file = File('$samplesDir/format_6_arabic_utf8_bom.csv');
      final bytes = file.readAsBytesSync();
      final preview = CsvImportService.processBytes(bytes, fileName: file.path);

      expect(preview.totalRows, 10);
      expect(preview.validRowsCount, 10);
      expect(preview.rows.first.note, contains('شراء بقالة'));
      expect(preview.rows.first.type, 'expense');
    });

    test('7. Semicolon Delimiter & European Comma Decimals: parses amounts like 3.500,00', () {
      final file = File('$samplesDir/format_7_semicolon_comma_decimals.csv');
      final bytes = file.readAsBytesSync();
      final preview = CsvImportService.processBytes(bytes, fileName: file.path);

      expect(preview.delimiter, ';');
      expect(preview.totalRows, 10);
      expect(preview.validRowsCount, 10);

      final salaryRow = preview.rows.firstWhere((r) => r.category == 'Salary');
      expect(salaryRow.amount, 3500.00);
      final groceryRow = preview.rows.firstWhere((r) => r.category == 'Groceries');
      expect(groceryRow.amount, 45.50);
    });

    test('8. Preamble Metadata & Trailing Totals: skips preambles and filters totals', () {
      final file = File('$samplesDir/format_8_preamble_and_totals.csv');
      final bytes = file.readAsBytesSync();
      final preview = CsvImportService.processBytes(bytes, fileName: file.path);

      // File has 3 preamble rows + 1 header + 10 data rows + 1 total row = 15 lines.
      // Should find the 10 real data rows and filter out the total row.
      expect(preview.totalRows, 10);
      expect(preview.validRowsCount, 10);
      expect(preview.rows.any((r) => (r.note ?? '').contains('Grand Total')), isFalse);
    });

    test('9. Headerless CSV: infers columns via cell heuristics', () {
      final file = File('$samplesDir/format_9_headerless.csv');
      final bytes = file.readAsBytesSync();
      final preview = CsvImportService.processBytes(bytes, fileName: file.path);

      expect(preview.totalRows, 10);
      expect(preview.validRowsCount, 10);
      expect(preview.rows.first.date?.year, 2026);
      expect(preview.rows.first.amount, 45.50);
    });

    test('10. Excel (.xlsx / .xls) File Rejection: throws CsvExcelFileException with magic bytes', () {
      final file = File('$samplesDir/format_10_sample_excel.xlsx');
      final bytes = file.readAsBytesSync();

      expect(
        () => CsvImportService.processBytes(bytes, fileName: file.path),
        throwsA(isA<CsvExcelFileException>()),
      );

      // Also check OLE2 (.xls) magic bytes
      final ole2Bytes = [0xD0, 0xCF, 0x11, 0xE0, 0xA1, 0xB1, 0x1A, 0xE1, 0x00, 0x00];
      expect(
        () => CsvImportService.processBytes(ole2Bytes, fileName: 'export.xls'),
        throwsA(isA<CsvExcelFileException>()),
      );
    });

    test('11. Interactive Column Mapping override recomputes preview live', () {
      final csv = '''ColA,ColB,ColC,ColD
Supermarket shopping,2026-11-20,Groceries,45.50
Monthly payroll,2026-11-21,Salary,3500.00
''';
      // Low confidence or custom layout: user specifies column mapping
      final customMap = {
        'note': 0,
        'date': 1,
        'category': 2,
        'amount': 3,
      };

      final preview = CsvImportService.processString(
        csv,
        forcedColumnMap: customMap,
      );

      expect(preview.totalRows, 2);
      expect(preview.validRowsCount, 2);
      expect(preview.rows.first.note, 'Supermarket shopping');
      expect(preview.rows.first.date?.day, 20);
      expect(preview.rows.first.category, 'Groceries');
      expect(preview.rows.first.amount, 45.50);
    });

    test('12. Multilingual header aliases (Arabic, Hindi, Malayalam)', () {
      // Arabic headers
      final arHeaders = ['التاريخ', 'المبلغ', 'الفئة', 'النوع', 'الوصف'];
      final arResult = FormatDetector.detect(arHeaders, delimiter: ',');
      expect(arResult.confidence >= 0.70, isTrue);
      expect(arResult.columnMap.containsKey('date'), isTrue);
      expect(arResult.columnMap.containsKey('amount'), isTrue);
      expect(arResult.columnMap.containsKey('category'), isTrue);
      expect(arResult.columnMap.containsKey('type'), isTrue);
      expect(arResult.columnMap.containsKey('note'), isTrue);

      // Hindi headers
      final hiHeaders = ['दिनांक', 'राशि', 'श्रेणी', 'प्रकार', 'विवरण'];
      final hiResult = FormatDetector.detect(hiHeaders, delimiter: ',');
      expect(hiResult.confidence >= 0.70, isTrue);
      expect(hiResult.columnMap.containsKey('date'), isTrue);
      expect(hiResult.columnMap.containsKey('amount'), isTrue);
      expect(hiResult.columnMap.containsKey('category'), isTrue);

      // Malayalam headers
      final mlHeaders = ['തീയതി', 'തുക', 'വിഭാഗം', 'തരം', 'കുറിപ്പ്'];
      final mlResult = FormatDetector.detect(mlHeaders, delimiter: ',');
      expect(mlResult.confidence >= 0.70, isTrue);
      expect(mlResult.columnMap.containsKey('date'), isTrue);
      expect(mlResult.columnMap.containsKey('amount'), isTrue);
      expect(mlResult.columnMap.containsKey('category'), isTrue);
    });

    test('13. Balance column rejection: file with Date, Description, Amount, Balance imports Amount column', () {
      final csv = '''Date,Description,Amount,Balance
2026-11-20,Supermarket shopping,45.50,1500.00
2026-11-21,Monthly payroll,3500.00,5000.00
''';
      final preview = CsvImportService.processString(csv);

      expect(preview.columnMap['amount'], 2); // Picks Amount (col 2), NOT Balance (col 3)
      expect(preview.columnMap['ignore'], 3); // Balance is ignored
      expect(preview.totalRows, 2);
      expect(preview.validRowsCount, 2);
      expect(preview.rows.first.amount, 45.50);
      expect(preview.rows.last.amount, 3500.00);
    });

    test('14. Balance column rejection: file with only Date, Description, Balance triggers mapping sheet & imports nothing automatically', () {
      final csv = '''Date,Description,Balance
2026-11-20,Supermarket shopping,1500.00
2026-11-21,Monthly payroll,5000.00
''';
      final preview = CsvImportService.processString(csv);

      // Amount is not automatically chosen
      expect(preview.columnMap.containsKey('amount'), isFalse);
      expect(preview.columnMap.containsKey('incomeAmount'), isFalse);
      expect(preview.columnMap.containsKey('expenseAmount'), isFalse);
      expect(preview.columnMap['ignore'], 2); // Balance is in ignore list

      // Low confidence is true (triggers Column Mapping Sheet)
      expect(preview.isLowConfidence, isTrue);

      // Does not import anything automatically
      expect(preview.validRowsCount, 0);
      expect(preview.errorRowsCount, 2); // Missing required amount
    });
  });
}
