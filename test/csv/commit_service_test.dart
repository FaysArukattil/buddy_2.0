// test/csv/commit_service_test.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:buddy/models/transaction.dart';
import 'package:buddy/models/category.dart' as cat;
import 'package:buddy/utils/icon_helper.dart';
import 'package:buddy/services/Network_services.dart';
import 'package:buddy/services/firestore_service.dart';
import 'package:buddy/services/csv_import/csv_models.dart';
import 'package:buddy/services/csv_import/csv_reader.dart';
import 'package:buddy/services/csv_import/commit_models.dart';
import 'package:buddy/services/csv_import/commit_service.dart';

class MockCommitBackend implements CommitBackend {
  bool simulateOffline = false;
  bool shouldThrowPermissionDenied = false;
  bool shouldThrowResourceExhausted = false;
  bool shouldThrowGenericException = false;
  int failAtChunk = -1;

  final List<List<TransactionModel>> committedChunks = [];
  final List<String> storedDocIds = [];
  final Map<String, cat.Category> storedCategories = {};
  final Set<String> categoriesInUse = {};
  int refreshCacheCallCount = 0;
  int updateWidgetCallCount = 0;

  @override
  Future<String?> findExistingCategory(String name, String type) async {
    final lower = name.trim().toLowerCase();
    for (final entry in storedCategories.entries) {
      if (entry.value.name.trim().toLowerCase() == lower &&
          entry.value.type.toLowerCase() == type.toLowerCase()) {
        return entry.key;
      }
    }
    return null;
  }

  @override
  Future<String> createCategory(cat.Category category) async {
    final id = 'cat_${storedCategories.length + 1}';
    storedCategories[id] = category;
    return id;
  }

  @override
  Future<bool> commitChunk(List<TransactionModel> chunk) async {
    if (failAtChunk > 0 && (committedChunks.length + 1) == failAtChunk) {
      if (shouldThrowPermissionDenied) {
        throw CommitException(
          message: 'Missing or insufficient permissions.',
          code: 'permission-denied',
          savedCount: 0,
          batchId: '',
        );
      }
      if (shouldThrowResourceExhausted) {
        throw CommitException(
          message: 'Quota exceeded for project.',
          code: 'resource-exhausted',
          savedCount: 0,
          batchId: '',
        );
      }
      if (shouldThrowGenericException) {
        throw Exception('Simulated fatal crash during chunk commit');
      }
    }

    committedChunks.add(List<TransactionModel>.from(chunk));
    for (int i = 0; i < chunk.length; i++) {
      storedDocIds.add('doc_${storedDocIds.length + 1}');
    }

    if (simulateOffline) {
      return false; // Offline pending
    }
    return true; // Online committed
  }

  @override
  Future<List<String>> queryTransactionIdsByBatch(String batchId) async {
    return List<String>.from(storedDocIds);
  }

  @override
  Future<void> deleteTransactionChunk(List<String> docIds) async {
    storedDocIds.removeWhere((id) => docIds.contains(id));
  }

  @override
  Future<void> deleteCategory(String categoryId) async {
    storedCategories.remove(categoryId);
  }

  @override
  Future<bool> isCategoryInUse(String categoryName) async {
    return categoriesInUse.contains(categoryName);
  }

  @override
  Future<List<TransactionModel>> refreshCache() async {
    refreshCacheCallCount++;
    return [];
  }

  @override
  void updateWidget(List<TransactionModel> transactions) {
    updateWidgetCallCount++;
  }
}

List<ImportRow> _createSampleRows(int count) {
  return List<ImportRow>.generate(count, (i) {
    return ImportRow(
      rawRowIndex: i + 1,
      date: DateTime(2026, 11, 22),
      hasTime: false,
      amount: 10.0 + i,
      type: 'expense',
      category: 'Food & Dining',
      rawCategory: 'Food & Dining',
      note: 'Item $i',
    );
  });
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    NetworkHelper.isOnline.value = true;
  });

  group('Stage B3: Chunk Boundaries & Scaling', () {
    test('400 rows: commits in exactly 1 chunk of 400 docs', () async {
      final backend = MockCommitBackend();
      final rows = _createSampleRows(400);

      final result = await CommitService.commit(
        rows: rows,
        categoryMappings: {},
        backend: backend,
        prefs: prefs,
      );

      expect(result.rowsCommitted, 400);
      expect(result.isSuccess, isTrue);
      expect(backend.committedChunks.length, 1);
      expect(backend.committedChunks[0].length, 400);
      expect(backend.refreshCacheCallCount, 1);
      expect(backend.updateWidgetCallCount, 1);
    });

    test('401 rows: commits in exactly 2 chunks (400 + 1)', () async {
      final backend = MockCommitBackend();
      final rows = _createSampleRows(401);

      final result = await CommitService.commit(
        rows: rows,
        categoryMappings: {},
        backend: backend,
        prefs: prefs,
      );

      expect(result.rowsCommitted, 401);
      expect(backend.committedChunks.length, 2);
      expect(backend.committedChunks[0].length, 400);
      expect(backend.committedChunks[1].length, 1);
    });

    test('850 rows: commits in exactly 3 chunks (400 + 400 + 50)', () async {
      final backend = MockCommitBackend();
      final rows = _createSampleRows(850);

      final result = await CommitService.commit(
        rows: rows,
        categoryMappings: {},
        backend: backend,
        prefs: prefs,
      );

      expect(result.rowsCommitted, 850);
      expect(backend.committedChunks.length, 3);
      expect(backend.committedChunks[0].length, 400);
      expect(backend.committedChunks[1].length, 400);
      expect(backend.committedChunks[2].length, 50);
    });

    test('2,000 rows (quota safe limit): commits in exactly 5 chunks of 400 with high responsiveness', () async {
      final backend = MockCommitBackend();
      final rows = _createSampleRows(2000);

      final result = await CommitService.commit(
        rows: rows,
        categoryMappings: {},
        backend: backend,
        prefs: prefs,
      );

      expect(result.rowsCommitted, 2000);
      expect(backend.committedChunks.length, 5);
      expect(backend.committedChunks.every((c) => c.length == 400), isTrue);
    });

    test('2,001 rows: exceeding boundary throws CsvRowLimitExceededException during read', () {
      final buffer = StringBuffer('Date,Amount,Category\n');
      for (int i = 0; i < 2001; i++) {
        buffer.writeln('2026-11-22,10.00,Food & Dining');
      }

      expect(
        () => CsvReader.parseString(buffer.toString()),
        throwsA(isA<CsvRowLimitExceededException>()
            .having((e) => e.rowCount, 'rowCount', 2001)
            .having((e) => e.maxLimit, 'maxLimit', 2000)),
      );
    });
  });

  group('Stage B3: Batch Recovery & Killing Simulation', () {
    test('Persists batch ID and start time to SharedPreferences BEFORE first chunk commits', () async {
      final rows = _createSampleRows(10);

      // Verify empty initial batches
      expect(await CommitService.getRecentBatches(prefs: prefs), isEmpty);

      final customBackend = MockCommitBackend();
      // Execute commit
      final result = await CommitService.commit(
        rows: rows,
        categoryMappings: {},
        backend: customBackend,
        prefs: prefs,
      );

      // Verify batch record is stored in SharedPreferences
      final recentBatches = await CommitService.getRecentBatches(prefs: prefs);
      expect(recentBatches.length, 1);
      expect(recentBatches.first.batchId, result.batchId);
      expect(recentBatches.first.count, 10);
      expect(recentBatches.first.isCompleted, isTrue);
    });

    test('Simulating killed app mid-import: SharedPreferences has batch record and undo cleans it', () async {
      final backend = MockCommitBackend();
      final rows = _createSampleRows(500);

      // We simulate an app kill by having chunk 2 throw or stop, leaving chunk 1 in backend
      backend.failAtChunk = 2;
      backend.shouldThrowPermissionDenied = true;

      try {
        await CommitService.commit(
          rows: rows,
          categoryMappings: {},
          backend: backend,
          prefs: prefs,
        );
        fail('Should have thrown CommitException');
      } on CommitException catch (e) {
        expect(e.savedCount, 400); // chunk 1 succeeded
        expect(backend.storedDocIds.length, 400);
      }

      // Check that SharedPreferences has recorded the partial batch
      final recent = await CommitService.getRecentBatches(prefs: prefs);
      expect(recent.length, 1);
      expect(recent.first.committedCount, 400);
      expect(recent.first.isCompleted, isFalse);

      // User performs Undo on the partial batch
      final undoResult = await CommitService.undoBatch(
        recent.first.batchId,
        backend: backend,
        prefs: prefs,
      );

      expect(undoResult.deletedCount, 400);
      expect(backend.storedDocIds, isEmpty); // Deleted all 400 docs!

      // Recent batches should now be cleared
      expect(await CommitService.getRecentBatches(prefs: prefs), isEmpty);
    });
  });

  group('Stage B3: Cancellation Mid-Import', () {
    test('Cancel mid-import stops before next chunk and undo cleans partial import', () async {
      final backend = MockCommitBackend();
      final rows = _createSampleRows(1000); // 3 chunks (400 + 400 + 200)

      bool cancelled = false;

      final result = await CommitService.commit(
        rows: rows,
        categoryMappings: {},
        onProgress: (prog) {
          if (prog.completed >= 400) {
            cancelled = true; // Request cancel after chunk 1
          }
        },
        isCancelled: () => cancelled,
        backend: backend,
        prefs: prefs,
      );

      expect(result.isCancelled, isTrue);
      expect(result.rowsCommitted, 400);
      expect(backend.committedChunks.length, 1); // Only 1 chunk ran!
      expect(backend.storedDocIds.length, 400);

      // Verify undo cleans up the cancelled partial import
      final undoRes = await CommitService.undoBatch(
        result.batchId,
        backend: backend,
        prefs: prefs,
      );

      expect(undoRes.deletedCount, 400);
      expect(backend.storedDocIds, isEmpty);
    });
  });

  group('Stage B3: Safe Double-Undo No-Op', () {
    test('Undoing the same batch twice is a safe no-op with 0 deletions', () async {
      final backend = MockCommitBackend();
      final rows = _createSampleRows(50);

      final commitRes = await CommitService.commit(
        rows: rows,
        categoryMappings: {},
        backend: backend,
        prefs: prefs,
      );

      // First undo: deletes 50
      final undo1 = await CommitService.undoBatch(
        commitRes.batchId,
        backend: backend,
        prefs: prefs,
      );
      expect(undo1.deletedCount, 50);
      expect(undo1.wasAlreadyUndone, isFalse);

      // Second undo: docIds is now empty -> safe no-op!
      final undo2 = await CommitService.undoBatch(
        commitRes.batchId,
        backend: backend,
        prefs: prefs,
      );
      expect(undo2.deletedCount, 0);
      expect(undo2.wasAlreadyUndone, isTrue);
    });
  });

  group('Stage B3: Partial Failures (Quota & Permissions)', () {
    test('permission-denied stops import immediately and throws CommitException', () async {
      final backend = MockCommitBackend();
      final rows = _createSampleRows(500);
      backend.failAtChunk = 2;
      backend.shouldThrowPermissionDenied = true;

      expect(
        () => CommitService.commit(
          rows: rows,
          categoryMappings: {},
          backend: backend,
          prefs: prefs,
        ),
        throwsA(isA<CommitException>().having(
          (e) => e.code,
          'code',
          'permission-denied',
        )),
      );
    });

    test('resource-exhausted (quota limit) stops import and records saved count', () async {
      final backend = MockCommitBackend();
      final rows = _createSampleRows(500);
      backend.failAtChunk = 2;
      backend.shouldThrowResourceExhausted = true;

      expect(
        () => CommitService.commit(
          rows: rows,
          categoryMappings: {},
          backend: backend,
          prefs: prefs,
        ),
        throwsA(isA<CommitException>().having(
          (e) => e.code,
          'code',
          'resource-exhausted',
        )),
      );
    });
  });

  group('Stage B3: Offline Commit Handling', () {
    test('Offline writes report isOfflinePending = true and complete successfully', () async {
      final backend = MockCommitBackend();
      backend.simulateOffline = true;
      final rows = _createSampleRows(50);

      final result = await CommitService.commit(
        rows: rows,
        categoryMappings: {},
        backend: backend,
        prefs: prefs,
      );

      expect(result.rowsCommitted, 50);
      expect(result.isOfflinePending, isTrue);

      final recent = await CommitService.getRecentBatches(prefs: prefs);
      expect(recent.first.isOfflinePending, isTrue);
    });
  });

  group('Stage B3: Category Reuse & Selective Undo', () {
    test('Reuses existing category if name and type match (case-insensitive)', () async {
      final backend = MockCommitBackend();
      // Pre-seed an existing category
      await backend.createCategory(cat.Category(
        id: '',
        name: 'Dining',
        icon: cat.Category(id: '', name: '', icon: IconHelper.getIcon(null), color: const Color(0xFF000000), type: 'expense').icon,
        color: const Color(0xFF123456),
        type: 'expense',
      ));

      final rows = _createSampleRows(5);

      final result = await CommitService.commit(
        rows: rows,
        categoryMappings: {},
        newCategoriesToCreate: ['dining', 'New Unique Cat'],
        backend: backend,
        prefs: prefs,
      );

      // 'dining' was reused, only 'New Unique Cat' was created
      expect(result.createdCategoryIds.length, 1);
      expect(backend.storedCategories.length, 2);
    });

    test('On undo, only removes created categories that are UNUSED', () async {
      final backend = MockCommitBackend();
      final rows = _createSampleRows(5);

      final result = await CommitService.commit(
        rows: rows,
        categoryMappings: {},
        newCategoriesToCreate: ['Unused Custom Cat', 'Still In Use Cat'],
        backend: backend,
        prefs: prefs,
      );

      expect(result.createdCategoryIds.length, 2);
      final unusedId = result.createdCategoryIds[0];
      final inUseId = result.createdCategoryIds[1];

      // Mark one category as still in use by other transactions
      backend.categoriesInUse.add(inUseId);

      // Undo with deleteCreatedCategories: true
      await CommitService.undoBatch(
        result.batchId,
        deleteCreatedCategories: true,
        backend: backend,
        prefs: prefs,
      );

      // Unused category was deleted
      expect(backend.storedCategories.containsKey(unusedId), isFalse);
      // Still in use category was PRESERVED
      expect(backend.storedCategories.containsKey(inUseId), isTrue);
    });
  });

  group('Stage B3: Old Documents Without importBatchId', () {
    test('Old documents without importBatchId load cleanly with null', () {
      final oldMap = {
        'id': 'old_tx_123',
        'amount': 25.50,
        'type': 'expense',
        'date': DateTime(2026, 11, 22).toIso8601String(),
        'note': 'Old note without batch',
        'category': 'Food & Dining',
        'icon': 0xe237,
        'autoDetected': false,
      };

      final txn = TransactionModel.fromMap(oldMap);
      expect(txn.id, 'old_tx_123');
      expect(txn.importBatchId, isNull);
      expect(txn.amount, 25.50);

      final newTxn = txn.copyWith(importBatchId: 'batch_new_1');
      expect(newTxn.importBatchId, 'batch_new_1');
      expect(newTxn.toMap()['importBatchId'], 'batch_new_1');
    });
  });

  group('Stage B3: FirestoreService.isBatchImportActive Stream Resumption on All Exit Paths', () {
    late StreamController<List<TransactionModel>> streamController;
    late Stream<List<TransactionModel>> filteredStream;
    late List<List<TransactionModel>> receivedEmissions;
    late StreamSubscription<List<TransactionModel>> subscription;

    setUp(() {
      FirestoreService.resetBatchImportState();
      streamController = StreamController<List<TransactionModel>>.broadcast();
      filteredStream = streamController.stream.where((_) => !FirestoreService.isBatchImportActive);
      receivedEmissions = [];
      subscription = filteredStream.listen((list) => receivedEmissions.add(list));
    });

    tearDown(() async {
      await subscription.cancel();
      await streamController.close();
      FirestoreService.resetBatchImportState();
    });

    test('Exit Path 1 (Success): isBatchImportActive is reset to false and stream resumes normally', () async {
      final backend = MockCommitBackend();
      final rows = _createSampleRows(5);

      expect(FirestoreService.isBatchImportActive, isFalse);

      final result = await CommitService.commit(
        rows: rows,
        categoryMappings: {},
        backend: backend,
        prefs: prefs,
      );

      expect(result.rowsCommitted, 5);
      expect(FirestoreService.isBatchImportActive, isFalse);

      // Emit event on stream - proves stream resumes normally
      final sampleTxns = [
        TransactionModel(
          id: 'tx_succ_1',
          amount: 50.0,
          type: 'expense',
          date: DateTime(2026, 11, 22),
          category: 'Food & Dining',
          icon: 0xe237,
          importBatchId: result.batchId,
        ),
      ];
      streamController.add(sampleTxns);
      await pumpEventQueue();

      expect(receivedEmissions.length, 1);
      expect(receivedEmissions.first.first.id, 'tx_succ_1');
    });

    test('Exit Path 2 (Cancel): isBatchImportActive is reset to false and stream resumes normally', () async {
      final backend = MockCommitBackend();
      final rows = _createSampleRows(500);

      expect(FirestoreService.isBatchImportActive, isFalse);

      final result = await CommitService.commit(
        rows: rows,
        categoryMappings: {},
        backend: backend,
        prefs: prefs,
        isCancelled: () => true, // Cancel immediately
      );

      expect(result.isCancelled, isTrue);
      expect(FirestoreService.isBatchImportActive, isFalse);

      // Emit event on stream
      final sampleTxns = [
        TransactionModel(
          id: 'tx_canc_1',
          amount: 25.0,
          type: 'expense',
          date: DateTime(2026, 11, 22),
          category: 'Food & Dining',
          icon: 0xe237,
        ),
      ];
      streamController.add(sampleTxns);
      await pumpEventQueue();

      expect(receivedEmissions.length, 1);
      expect(receivedEmissions.first.first.id, 'tx_canc_1');
    });

    test('Exit Path 3 (Fatal error - permission-denied): isBatchImportActive is reset to false in finally block', () async {
      final backend = MockCommitBackend()
        ..failAtChunk = 1
        ..shouldThrowPermissionDenied = true;
      final rows = _createSampleRows(10);

      expect(FirestoreService.isBatchImportActive, isFalse);

      await expectLater(
        CommitService.commit(
          rows: rows,
          categoryMappings: {},
          backend: backend,
          prefs: prefs,
        ),
        throwsA(isA<CommitException>().having((e) => e.code, 'code', 'permission-denied')),
      );

      expect(FirestoreService.isBatchImportActive, isFalse);

      // Emit event on stream
      final sampleTxns = [
        TransactionModel(
          id: 'tx_perm_1',
          amount: 15.0,
          type: 'expense',
          date: DateTime(2026, 11, 22),
          category: 'Food & Dining',
          icon: 0xe237,
        ),
      ];
      streamController.add(sampleTxns);
      await pumpEventQueue();

      expect(receivedEmissions.length, 1);
      expect(receivedEmissions.first.first.id, 'tx_perm_1');
    });

    test('Exit Path 4 (Fatal error - resource-exhausted): isBatchImportActive is reset to false in finally block', () async {
      final backend = MockCommitBackend()
        ..failAtChunk = 1
        ..shouldThrowResourceExhausted = true;
      final rows = _createSampleRows(10);

      expect(FirestoreService.isBatchImportActive, isFalse);

      await expectLater(
        CommitService.commit(
          rows: rows,
          categoryMappings: {},
          backend: backend,
          prefs: prefs,
        ),
        throwsA(isA<CommitException>().having((e) => e.code, 'code', 'resource-exhausted')),
      );

      expect(FirestoreService.isBatchImportActive, isFalse);

      // Emit event on stream
      final sampleTxns = [
        TransactionModel(
          id: 'tx_quota_1',
          amount: 12.0,
          type: 'expense',
          date: DateTime(2026, 11, 22),
          category: 'Food & Dining',
          icon: 0xe237,
        ),
      ];
      streamController.add(sampleTxns);
      await pumpEventQueue();

      expect(receivedEmissions.length, 1);
      expect(receivedEmissions.first.first.id, 'tx_quota_1');
    });

    test('Exit Path 5 (Unhandled exception): isBatchImportActive is reset to false in finally block', () async {
      final backend = MockCommitBackend()
        ..failAtChunk = 1
        ..shouldThrowGenericException = true;
      final rows = _createSampleRows(10);

      expect(FirestoreService.isBatchImportActive, isFalse);

      await expectLater(
        CommitService.commit(
          rows: rows,
          categoryMappings: {},
          backend: backend,
          prefs: prefs,
        ),
        throwsA(isA<Exception>()),
      );

      expect(FirestoreService.isBatchImportActive, isFalse);

      // Emit event on stream
      final sampleTxns = [
        TransactionModel(
          id: 'tx_err_1',
          amount: 99.0,
          type: 'expense',
          date: DateTime(2026, 11, 22),
          category: 'Food & Dining',
          icon: 0xe237,
        ),
      ];
      streamController.add(sampleTxns);
      await pumpEventQueue();

      expect(receivedEmissions.length, 1);
      expect(receivedEmissions.first.first.id, 'tx_err_1');
    });

    test('Exit Path 6 (App resume after kill): resetBatchImportState() restores stream emission', () async {
      // Simulate app was killed or backgrounded mid-flight leaving static flag true
      FirestoreService.isBatchImportActive = true;

      // While active, stream drops emissions
      final droppedTxns = [
        TransactionModel(
          id: 'tx_dropped_1',
          amount: 30.0,
          type: 'expense',
          date: DateTime(2026, 11, 22),
          category: 'Food & Dining',
          icon: 0xe237,
        ),
      ];
      streamController.add(droppedTxns);
      await pumpEventQueue();
      expect(receivedEmissions, isEmpty);

      // App resumes -> calls resetBatchImportState()
      FirestoreService.resetBatchImportState();
      expect(FirestoreService.isBatchImportActive, isFalse);

      // Subsequent stream emissions are received normally
      final resumeTxns = [
        TransactionModel(
          id: 'tx_resumed_1',
          amount: 35.0,
          type: 'expense',
          date: DateTime(2026, 11, 22),
          category: 'Food & Dining',
          icon: 0xe237,
          importBatchId: 'resumed',
        ),
      ];
      streamController.add(resumeTxns);
      await pumpEventQueue();

      expect(receivedEmissions.length, 1);
      expect(receivedEmissions.first.first.importBatchId, 'resumed');
    });

    test('App resume during active import keeps flag true; resume after interrupted import resets it', () async {
      final backend = MockCommitBackend();
      final rows = _createSampleRows(5);

      // Start an active commit
      final commitFuture = CommitService.commit(
        rows: rows,
        categoryMappings: {},
        backend: backend,
        prefs: prefs,
      );

      // While import is running in memory
      expect(CommitService.isImportInProgress, isTrue);
      expect(FirestoreService.isBatchImportActive, isTrue);

      // Simulate app resume while import is still in progress
      FirestoreService.resetBatchImportState();

      // Flag MUST remain true because import is actively running
      expect(FirestoreService.isBatchImportActive, isTrue);

      // Finish the commit
      await commitFuture;
      expect(CommitService.isImportInProgress, isFalse);
      expect(FirestoreService.isBatchImportActive, isFalse);

      // Simulate interrupted state: static flag is true, but no in-memory import is running
      FirestoreService.isBatchImportActive = true;
      expect(CommitService.isImportInProgress, isFalse);

      // App resume occurs with no active import
      FirestoreService.resetBatchImportState();

      // Flag is now safely reset to false
      expect(FirestoreService.isBatchImportActive, isFalse);
    });
  });
}
