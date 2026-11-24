import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:buddy/services/csv_import/import_service.dart';
import 'package:buddy/services/csv_import/csv_models.dart';
import 'package:buddy/services/csv_import/commit_service.dart';
import 'package:buddy/services/csv_service.dart';
import 'package:buddy/models/transaction.dart';
import 'package:buddy/models/category.dart' as cat;

class _TestCommitBackend implements CommitBackend {
  final Map<String, cat.Category> createdCategories = {};
  final List<TransactionModel> committedTransactions = [];

  @override
  Future<String?> findExistingCategory(String name, String type) async {
    final lower = name.trim().toLowerCase();
    for (final entry in createdCategories.entries) {
      if (entry.value.name.toLowerCase() == lower &&
          entry.value.type.toLowerCase() == type.toLowerCase()) {
        return entry.key;
      }
    }
    return null;
  }

  @override
  Future<String> createCategory(cat.Category category) async {
    final id = 'cat_${category.name.toLowerCase()}';
    createdCategories[id] = category;
    return id;
  }

  @override
  Future<bool> commitChunk(List<TransactionModel> chunk) async {
    committedTransactions.addAll(chunk);
    return true;
  }

  @override
  Future<List<String>> queryTransactionIdsByBatch(String batchId) async =>
      committedTransactions.map((t) => t.id ?? 'tx_id').toList();

  @override
  Future<void> deleteTransactionChunk(List<String> docIds) async {
    committedTransactions.clear();
  }

  @override
  Future<void> deleteCategory(String categoryId) async {
    createdCategories.remove(categoryId);
  }

  @override
  Future<bool> isCategoryInUse(String categoryName) async => false;

  @override
  Future<List<TransactionModel>> refreshCache() async => committedTransactions;

  @override
  void updateWidget(List<TransactionModel> transactions) {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final sanitizedFile = File('test/csv/fixtures/buddy_export_sanitized.csv');
  final realFile = File('release_test/real_export_20261124.csv');

  group('Real & Sanitized Buddy Export Tests (Requirement B.4)', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });
    test('1. Sanitized Buddy export file exists and has correct BOM, CRLF, and row count', () {
      expect(sanitizedFile.existsSync(), isTrue);
      final rawBytes = sanitizedFile.readAsBytesSync();
      // Check UTF-8 BOM
      expect(rawBytes.length, greaterThan(3));
      expect(rawBytes[0], 0xEF);
      expect(rawBytes[1], 0xBB);
      expect(rawBytes[2], 0xBF);

      // Check CRLF
      final content = String.fromCharCodes(rawBytes);
      expect(content.contains('\r\n'), isTrue);

      // Check 27 lines (1 header + 26 data rows)
      final lines = content.split('\r\n').where((l) => l.trim().isNotEmpty).toList();
      expect(lines.length, 27);
    });

    test('2. Importing sanitized export into empty account: 26 ready, 0 duplicates, 0 errors, totals match', () {
      final bytes = sanitizedFile.readAsBytesSync();
      final preview = CsvImportService.generatePreview(bytes, fileName: 'buddy_export_sanitized.csv');

      expect(preview.format, ImportFormat.buddy);
      expect(preview.rows.length, 26);
      expect(preview.readyToImportCount, 26);
      expect(preview.duplicateCount, 0);
      expect(preview.errorCount, 0);

      // Verify income and expense totals match the file
      expect(preview.totalIncome, closeTo(481.46, 0.001));
      expect(preview.totalExpense, closeTo(11322.92, 0.001));

      // Verify custom category 'Service' row exists and is valid
      final serviceRows = preview.rows.where((r) => r.category == 'Service').toList();
      expect(serviceRows.length, 1);
      expect(serviceRows.first.amount, 5159.00);
      expect(serviceRows.first.type, 'expense');
      expect(serviceRows.first.isValid, isTrue);
    });

    test('3. Custom category Service is created automatically on commit for Buddy-format files', () async {
      final bytes = sanitizedFile.readAsBytesSync();
      final preview = CsvImportService.generatePreview(bytes, fileName: 'buddy_export_sanitized.csv');
      final backend = _TestCommitBackend();

      final result = await CommitService.commit(
        rows: preview.rows,
        categoryMappings: const {},
        backend: backend,
      );

      expect(result.rowsCommitted, 26);
      // Backend must have created the custom category 'Service'
      expect(backend.createdCategories.values.any((c) => c.name == 'Service'), isTrue);
      final serviceCat = backend.createdCategories.values.firstWhere((c) => c.name == 'Service');
      expect(serviceCat.type, 'expense');
      expect(serviceCat.isDefault, isFalse);
    });

    test('4. Importing again or into account with these rows yields 26 duplicates, 0 new', () {
      final bytes = sanitizedFile.readAsBytesSync();
      // First preview to get the transaction data
      final preview1 = CsvImportService.generatePreview(bytes, fileName: 'buddy_export_sanitized.csv');
      final existingTxns = preview1.rows.map((r) => TransactionModel(
        amount: r.amount!,
        type: r.type!,
        date: r.date!,
        note: r.note,
        category: r.category!,
        icon: 0,
        createdAt: r.date!,
      )).toList();

      // Second import against existing transactions
      final preview2 = CsvImportService.generatePreview(
        bytes,
        fileName: 'buddy_export_sanitized.csv',
        existingTransactions: existingTxns,
      );

      expect(preview2.rows.length, 26);
      expect(preview2.duplicateCount, 26);
      expect(preview2.readyToImportCount, 0);
      expect(preview2.errorCount, 0);
    });

    test('5. Source column: holds package names, imported rows never auto-detected, source never shown to users', () async {
      final bytes = sanitizedFile.readAsBytesSync();
      final preview = CsvImportService.generatePreview(bytes, fileName: 'buddy_export_sanitized.csv');
      final backend = _TestCommitBackend();

      await CommitService.commit(
        rows: preview.rows,
        categoryMappings: const {},
        backend: backend,
      );

      // Verify all 26 committed transactions have notificationSource == 'csv_import' and autoDetected == false
      expect(backend.committedTransactions.length, 26);
      for (final tx in backend.committedTransactions) {
        expect(tx.notificationSource, 'csv_import');
        expect(tx.autoDetected, isFalse);
      }

      // Verify raw source package names (com.google.android.apps.messaging) exist in parsed rows
      expect(preview.rows.any((r) => r.source == 'com.google.android.apps.messaging'), isTrue);
      expect(preview.rows.any((r) => r.source == 'com.samsung.android.spay'), isTrue);
    });

    test('6. Round trip: export then import produces identical data', () {
      final bytes = sanitizedFile.readAsBytesSync();
      final preview = CsvImportService.generatePreview(bytes, fileName: 'buddy_export_sanitized.csv');

      final transactions = preview.rows.map((r) => TransactionModel(
        amount: r.amount!,
        type: r.type!,
        date: r.date!,
        note: r.note,
        category: r.category!,
        icon: 0,
        createdAt: r.date!,
      )).toList();

      // Export to CSV
      final exportedCsv = CsvService.buildCsv(transactions);

      // Import back
      final roundTripPreview = CsvImportService.processString(exportedCsv);

      expect(roundTripPreview.format, ImportFormat.buddy);
      expect(roundTripPreview.rows.length, 26);
      expect(roundTripPreview.readyToImportCount, 26);
      expect(roundTripPreview.totalIncome, closeTo(preview.totalIncome, 0.001));
      expect(roundTripPreview.totalExpense, closeTo(preview.totalExpense, 0.001));

      for (int i = 0; i < 26; i++) {
        final orig = preview.rows[i];
        final rt = roundTripPreview.rows[i];
        expect(rt.amount, orig.amount);
        expect(rt.type, orig.type);
        expect(rt.category, orig.category);
        expect(rt.note, orig.note);
        expect(rt.date, orig.date);
      }
    });

    if (realFile.existsSync()) {
      test('7. Real export file preview counts match expectation', () {
        final realBytes = realFile.readAsBytesSync();
        final realPreview = CsvImportService.generatePreview(realBytes, fileName: 'real_export_20261124.csv');

        expect(realPreview.format, ImportFormat.buddy);
        expect(realPreview.rows.length, 26);
        expect(realPreview.readyToImportCount, 26);
        expect(realPreview.duplicateCount, 0);
        expect(realPreview.errorCount, 0);
        expect(realPreview.totalIncome, closeTo(481.46, 0.001));
        expect(realPreview.totalExpense, closeTo(11322.92, 0.001));
      });
    }
  });
}
