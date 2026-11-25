// test/csv/import_fix_engine_test.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:buddy/models/category.dart' as cat;
import 'package:buddy/models/transaction.dart';
import 'package:buddy/services/csv_import/commit_service.dart';
import 'package:buddy/services/csv_import/csv_models.dart';
import 'package:buddy/services/csv_import/import_fix_engine.dart';
import 'package:buddy/services/csv_import/import_service.dart';
import 'package:buddy/services/firestore_service.dart';

class _FixMockCommitBackend implements CommitBackend {
  final List<TransactionModel> transactions = [];
  final List<cat.Category> categories = [
    for (final n in FirestoreService.defaultExpenseCategoryNames)
      cat.Category(
        id: 'def_exp_$n',
        name: n,
        icon: Icons.category_rounded,
        color: Colors.teal,
        type: 'expense',
        isDefault: true,
      ),
    for (final n in FirestoreService.defaultIncomeCategoryNames)
      cat.Category(
        id: 'def_inc_$n',
        name: n,
        icon: Icons.category_rounded,
        color: Colors.green,
        type: 'income',
        isDefault: true,
      ),
  ];

  @override
  Future<String?> findExistingCategory(String name, String type) async {
    for (final c in categories) {
      if (c.type.toLowerCase() == type.toLowerCase() &&
          c.name.toLowerCase() == name.trim().toLowerCase()) {
        return c.id;
      }
    }
    return null;
  }

  @override
  Future<String> createCategory(cat.Category category) async {
    final id = 'cat_${categories.length}';
    categories.add(category);
    return id;
  }

  @override
  Future<bool> commitChunk(List<TransactionModel> chunk) async {
    transactions.addAll(chunk);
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
  Future<List<TransactionModel>> refreshCache() async => transactions;

  @override
  void updateWidget(List<TransactionModel> transactions) {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('buildIssueGroups categorizes all non-skipped blocking errors', () {
    const csv = '''Date,Time,Type,Category,Amount,Note
2026-11-01,09:00,expense,Food & Dining,10.00,Valid row
2026-11-02,09:00,refund,Food & Dining,20.00,Unknown type row
2026-11-03,09:00,income,Salary,-30.00,Negative income row
bad-date,09:00,expense,Food & Dining,40.00,Bad date row
2026-11-05,09:00,expense,Food & Dining,0.00,Zero amount row
2026-11-06,09:00,expense,Food & Dining,60.00,Extra note,extra1,extra2
''';
    final preview = CsvImportService.processBytes(utf8.encode(csv));
    final groups = ImportFixEngine.buildIssueGroups(preview);
    final types = groups.map((g) => g.type).toSet();

    expect(types, contains(ImportIssueGroupType.unknownType));
    expect(types, contains(ImportIssueGroupType.negativeIncome));
    expect(types, contains(ImportIssueGroupType.invalidDate));
    expect(types, contains(ImportIssueGroupType.invalidAmount));
    expect(types, contains(ImportIssueGroupType.tooManyColumns));
  });

  test('fixEverythingSafe fixes safe groups cleanly and leaves zero/invalid amount for user', () async {
    const csv = '''Date,Time,Type,Category,Amount,Note
2026-11-01,09:00,expense,Food & Dining,10.00,Valid row
2026-11-02,09:00,refund,Food & Dining,20.00,Unknown type row
2026-11-03,09:00,income,Salary,-30.00,Negative income row
bad-date,09:00,expense,Food & Dining,40.00,Bad date uses prev date
2026-11-05,09:00,expense,Food & Dining,0.00,Zero amount left to user
2026-11-06,09:00,expense,Food & Dining,60.00,Main note,extra1,extra2
''';
    final preview = CsvImportService.processBytes(utf8.encode(csv));
    expect(preview.readyToImportCount, 1);
    expect(preview.errorRowsCount, 5);

    final result = ImportFixEngine.fixEverythingSafe(preview);
    expect(result.fixedCount, 4);
    expect(result.preview.readyToImportCount, 5);
    expect(result.preview.errorRowsCount, 1); // Zero amount has no safe auto-fix

    final remaining = ImportFixEngine.buildIssueGroups(result.preview);
    expect(remaining.length, 1);
    expect(remaining.first.type, ImportIssueGroupType.invalidAmount);

    // Edit the remaining zero-amount row via Edit Row and commit all 6
    final zeroRow = result.preview.errorRows.first;
    final afterEdit = ImportFixEngine.applyRowEdit(
      result.preview,
      zeroRow.rawRowIndex,
      ImportRowEdit(
        date: DateTime(2026, 11, 5, 9, 0),
        hasTime: true,
        amount: 55.25,
        type: 'expense',
        category: 'Groceries',
        note: 'Fixed via edit sheet',
      ),
    );
    expect(afterEdit.readyToImportCount, 6);
    expect(afterEdit.errorRowsCount, 0);

    final backend = _FixMockCommitBackend();
    await CommitService.commit(
      rows: afterEdit.readyRows(),
      categoryMappings: afterEdit.categoryMappings,
      backend: backend,
    );
    expect(backend.transactions.length, 6);
    expect(
      backend.transactions.any((t) => t.amount == 30.0 && t.type == 'expense'),
      isTrue,
    );
    expect(
      backend.transactions.any((t) => t.note == 'Main note, extra1, extra2'),
      isTrue,
    );
    expect(
      backend.transactions.any(
        (t) =>
            t.amount == 55.25 &&
            t.category == 'Groceries' &&
            t.note == 'Fixed via edit sheet',
      ),
      isTrue,
    );
    // Verify every committed transaction respects positive finite amount constraint
    for (final tx in backend.transactions) {
      expect(tx.amount, greaterThan(0));
      expect(tx.amount.isFinite, isTrue);
      expect(tx.type == 'expense' || tx.type == 'income', isTrue);
    }
  });

  test('Transfer inclusion, putAllUnmatchedInOther, and skipInvalidAmounts work accurately', () {
    const csv = '''Date,Time,Type,Category,Amount,Note
2026-11-01,09:00,expense,Transfer,25.00,Bank xfer
2026-11-02,09:00,expense,CustomGadgets,15.00,Charger
2026-11-03,09:00,expense,Food & Dining,abc,Bad amt
''';
    var p = CsvImportService.processBytes(utf8.encode(csv));
    expect(p.transfersSkippedCount, 1);
    expect(p.readyToImportCount, 1);
    expect(p.errorRowsCount, 1);

    p = ImportFixEngine.setTransferInclusion(
      p,
      keepSkipped: false,
      asType: 'income',
    );
    expect(p.transfersSkippedCount, 0);
    expect(p.readyToImportCount, 2);
    expect(p.rows.first.type, 'income');

    p = ImportFixEngine.putAllUnmatchedInOther(p);
    expect(p.categoryMappings['CustomGadgets'], 'Other');

    p = ImportFixEngine.skipInvalidAmounts(p);
    expect(p.errorRowsCount, 0);
    expect(p.userSkippedRowsCount, 1);
  });
}
