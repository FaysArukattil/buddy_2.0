// lib/services/csv_import/commit_service.dart
import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:buddy/models/transaction.dart';
import 'package:buddy/models/category.dart' as cat;
import 'package:buddy/services/Network_services.dart';
import 'package:buddy/services/firestore_service.dart';
import 'package:buddy/services/widget_service.dart';
import 'package:buddy/utils/colors.dart';
import 'package:buddy/utils/icon_helper.dart';
import 'commit_models.dart';
import 'csv_models.dart';
import 'category_mapper.dart';

/// Pluggable backend for commit operations, allowing deterministic unit testing
/// without external Firestore emulator dependencies.
abstract class CommitBackend {
  /// Check if user has an existing category matching [name] and [type] (case-insensitive).
  /// Returns the category ID if found, or null.
  Future<String?> findExistingCategory(String name, String type);

  /// Create a new category and return its generated ID.
  Future<String> createCategory(cat.Category category);

  /// Commit a single chunk (up to 400 docs).
  /// Returns true if committed online, false if saved offline/pending.
  /// Throws [CommitException] on unrecoverable errors (permission-denied, resource-exhausted).
  Future<bool> commitChunk(List<TransactionModel> chunk);

  /// Query all transaction doc IDs with importBatchId == [batchId].
  Future<List<String>> queryTransactionIdsByBatch(String batchId);

  /// Delete a chunk of transaction doc IDs (up to 400).
  Future<void> deleteTransactionChunk(List<String> docIds);

  /// Delete a category document by its ID.
  Future<void> deleteCategory(String categoryId);

  /// Check if any transactions (across the entire account) currently use [categoryName].
  Future<bool> isCategoryInUse(String categoryName);

  /// Refresh transaction cache with offline fallback.
  Future<List<TransactionModel>> refreshCache();

  /// Debounced home screen widget update.
  void updateWidget(List<TransactionModel> transactions);
}

/// Production implementation of [CommitBackend] backed by Firestore.
class FirestoreCommitBackend implements CommitBackend {
  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  FirestoreCommitBackend({
    FirebaseFirestore? firestore,
    FirebaseAuth? auth,
  })  : _db = firestore ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance;

  String? get _uid => _auth.currentUser?.uid;

  CollectionReference<Map<String, dynamic>> get _txnCol {
    final uid = _uid;
    if (uid == null) throw Exception('User not authenticated');
    return _db.collection('users').doc(uid).collection('transactions');
  }

  CollectionReference<Map<String, dynamic>> get _catCol {
    final uid = _uid;
    if (uid == null) throw Exception('User not authenticated');
    return _db.collection('users').doc(uid).collection('categories');
  }

  @override
  Future<String?> findExistingCategory(String name, String type) async {
    final targetLower = name.trim().toLowerCase();

    // Check custom categories in Firestore
    try {
      final snapshot = await _catCol
          .where('type', isEqualTo: type.toLowerCase())
          .get()
          .timeout(const Duration(seconds: 4));
      for (final doc in snapshot.docs) {
        final docName = (doc.data()['name'] as String? ?? '').trim().toLowerCase();
        if (docName == targetLower) {
          return doc.id;
        }
      }
    } catch (_) {
      // Offline fallback: check default categories
    }

    final defaultCats = FirestoreService.getDefaultCategories(type);
    for (final def in defaultCats) {
      if (def.name.trim().toLowerCase() == targetLower) {
        return 'default_${def.name}';
      }
    }

    return null;
  }

  @override
  Future<String> createCategory(cat.Category category) async {
    final doc = await _catCol.add(category.toFirestore());
    AppColors.registerCategoryColor(category.name, category.color);
    FirestoreService.clearCategoryCache();
    debugPrint('✅ COMMIT: Category "${category.name}" created with ID: ${doc.id}');
    return doc.id;
  }

  @override
  Future<bool> commitChunk(List<TransactionModel> chunk) async {
    final batch = _db.batch();
    for (final txn in chunk) {
      final docRef = _txnCol.doc(txn.id ?? _txnCol.doc().id);
      batch.set(docRef, txn.toFirestore());
    }

    final isDeviceOnline = NetworkHelper.isOnline.value;

    try {
      // If NetworkHelper already knows we are offline, commit locally with short timeout
      if (!isDeviceOnline) {
        await batch.commit().timeout(
          const Duration(seconds: 2),
          onTimeout: () => null,
        );
        return false; // Offline pending
      }

      await batch.commit().timeout(const Duration(seconds: 5));
      return true; // Online committed
    } on TimeoutException {
      debugPrint('⚠️ COMMIT: Chunk commit timed out (offline pending)');
      return false; // Offline pending
    } on FirebaseException catch (e) {
      if (e.code == 'unavailable') {
        debugPrint('⚠️ COMMIT: Firestore unavailable (offline pending)');
        return false;
      }
      if (e.code == 'permission-denied' || e.code == 'resource-exhausted') {
        debugPrint('❌ COMMIT: Unrecoverable Firestore error (${e.code}): ${e.message}');
        throw CommitException(
          message: e.message ?? e.code,
          code: e.code,
          savedCount: 0,
          batchId: '',
        );
      }
      // Other Firebase errors
      throw CommitException(
        message: e.message ?? e.toString(),
        code: e.code,
        savedCount: 0,
        batchId: '',
      );
    } catch (e) {
      throw CommitException(
        message: e.toString(),
        code: 'unknown',
        savedCount: 0,
        batchId: '',
      );
    }
  }

  @override
  Future<List<String>> queryTransactionIdsByBatch(String batchId) async {
    final snapshot = await _txnCol
        .where('importBatchId', isEqualTo: batchId)
        .get()
        .timeout(const Duration(seconds: 8));
    return snapshot.docs.map((d) => d.id).toList();
  }

  @override
  Future<void> deleteTransactionChunk(List<String> docIds) async {
    final batch = _db.batch();
    for (final id in docIds) {
      batch.delete(_txnCol.doc(id));
    }
    await batch.commit();
  }

  @override
  Future<void> deleteCategory(String categoryId) async {
    await _catCol.doc(categoryId).delete();
    FirestoreService.clearCategoryCache();
  }

  @override
  Future<bool> isCategoryInUse(String categoryName) async {
    try {
      final snapshot = await _txnCol
          .where('category', isEqualTo: categoryName)
          .limit(1)
          .get()
          .timeout(const Duration(seconds: 4));
      return snapshot.docs.isNotEmpty;
    } catch (_) {
      return true; // On error, fail-safe: do not delete category
    }
  }

  @override
  Future<List<TransactionModel>> refreshCache() async {
    return await FirestoreService.instance.getAllTransactions(forceRefresh: true);
  }

  @override
  void updateWidget(List<TransactionModel> transactions) {
    WidgetService.updateFromTransactions(transactions);
  }
}

/// Service that coordinates chunked CSV import commits and multi-batch undo.
class CommitService {
  static const int maxChunkSize = 400;
  static const String prefRecentBatchesKey = 'csv_import_recent_batches';

  static bool _isImportInProgress = false;

  /// Whether an import commit is actively executing in memory.
  static bool get isImportInProgress => _isImportInProgress;

  /// Generates a unique, collision-resistant batch ID.
  static String generateBatchId() {
    final now = DateTime.now().millisecondsSinceEpoch;
    final rand = Random().nextInt(999999).toString().padLeft(6, '0');
    return 'import_${now}_$rand';
  }

  /// Retrieves the list of recent import batches (up to 5), newest first.
  static Future<List<ImportBatchRecord>> getRecentBatches({
    SharedPreferences? prefs,
  }) async {
    prefs ??= await SharedPreferences.getInstance();
    final rawList = prefs.getStringList(prefRecentBatchesKey);
    if (rawList == null || rawList.isEmpty) return [];
    return rawList
        .map((str) {
          try {
            return ImportBatchRecord.fromJson(
                jsonDecode(str) as Map<String, dynamic>);
          } catch (_) {
            return null;
          }
        })
        .whereType<ImportBatchRecord>()
        .toList();
  }

  /// Saves or updates a batch record in SharedPreferences, keeping at most 5 batches.
  static Future<void> saveBatchRecord(
    ImportBatchRecord record, {
    SharedPreferences? prefs,
  }) async {
    prefs ??= await SharedPreferences.getInstance();
    final list = await getRecentBatches(prefs: prefs);
    final existingIndex = list.indexWhere((b) => b.batchId == record.batchId);
    if (existingIndex != -1) {
      list[existingIndex] = record;
    } else {
      list.insert(0, record);
    }
    if (list.length > 5) {
      list.removeRange(5, list.length);
    }
    await prefs.setStringList(
      prefRecentBatchesKey,
      list.map((b) => jsonEncode(b.toJson())).toList(),
    );
  }

  /// Removes a batch record from SharedPreferences.
  static Future<void> removeBatchRecord(
    String batchId, {
    SharedPreferences? prefs,
  }) async {
    prefs ??= await SharedPreferences.getInstance();
    final list = await getRecentBatches(prefs: prefs);
    list.removeWhere((b) => b.batchId == batchId);
    await prefs.setStringList(
      prefRecentBatchesKey,
      list.map((b) => jsonEncode(b.toJson())).toList(),
    );
  }

  /// Executes the chunked batch import.
  ///
  /// - Persists [batchId] and start time to SharedPreferences BEFORE the first chunk is committed.
  /// - Chunks rows into batches of at most 400 docs.
  /// - Checks [isCancelled] between chunks.
  /// - Handles offline status and timeouts without hanging.
  /// - Stops and reports error on permission-denied or resource-exhausted.
  static Future<CommitResult> commit({
    required List<ImportRow> rows,
    required Map<String, String> categoryMappings,
    List<String> newCategoriesToCreate = const [],
    void Function(CommitProgress progress)? onProgress,
    bool Function()? isCancelled,
    CommitBackend? backend,
    SharedPreferences? prefs,
  }) async {
    backend ??= FirestoreCommitBackend();
    final batchId = generateBatchId();
    final startTime = DateTime.now();
    final createdCategoryIds = <String>[];

    _isImportInProgress = true;
    FirestoreService.isBatchImportActive = true;
    try {
      // 1. Process custom category creations per (categoryName, type) pair
      //    (strict type separation: income 'Rent' never attaches to expense 'Rent').
      final allCatPairsToCreate = <({String name, String type})>{};
      for (final catName in newCategoriesToCreate) {
        final clean = catName.trim();
        if (clean.isEmpty) continue;
        final hasIncome = rows.any((r) {
          final mapped = categoryMappings[r.rawCategory ?? r.category] ?? r.category;
          return mapped?.trim().toLowerCase() == clean.toLowerCase() &&
              r.type == 'income';
        });
        final hasExpense = rows.any((r) {
          final mapped = categoryMappings[r.rawCategory ?? r.category] ?? r.category;
          return mapped?.trim().toLowerCase() == clean.toLowerCase() &&
              r.type != 'income';
        });
        if (hasIncome && !CategoryMapper.canonicalIncomeCategories.contains(clean)) {
          allCatPairsToCreate.add((name: clean, type: 'income'));
        }
        if ((hasExpense || !hasIncome) &&
            !CategoryMapper.canonicalExpenseCategories.contains(clean)) {
          allCatPairsToCreate.add((name: clean, type: 'expense'));
        }
      }
      for (final row in rows) {
        final rawCat = row.rawCategory ?? row.category;
        final mappedCat = categoryMappings[rawCat] ?? row.category ?? 'Other';
        final clean = mappedCat.trim();
        final rowType = row.type == 'income' ? 'income' : 'expense';
        final isCanonicalForType = rowType == 'income'
            ? CategoryMapper.canonicalIncomeCategories.contains(clean)
            : CategoryMapper.canonicalExpenseCategories.contains(clean);
        if (clean.isNotEmpty && !isCanonicalForType) {
          allCatPairsToCreate.add((name: clean, type: rowType));
        }
      }

      for (final pair in allCatPairsToCreate) {
        final clean = pair.name;
        final catType = pair.type;
        if (clean.isEmpty) continue;

        final existingId = await backend.findExistingCategory(clean, catType);
        if (existingId == null) {
          final newCat = cat.Category(
            id: '',
            name: clean,
            icon: IconHelper.getIcon(null),
            color: AppColors.getCategoryColor(clean),
            type: catType,
            isDefault: false,
          );
          final createdId = await backend.createCategory(newCat);
          createdCategoryIds.add(createdId);
        }
      }

      // 2. Persist batch record to SharedPreferences BEFORE the first chunk
      final initialRecord = ImportBatchRecord(
        batchId: batchId,
        startedAt: startTime,
        count: rows.length,
        committedCount: 0,
        createdCategoryIds: createdCategoryIds,
        isOfflinePending: false,
        isCompleted: false,
      );
      await saveBatchRecord(initialRecord, prefs: prefs);

      // 3. Prepare TransactionModels with explicit createdAt and importBatchId
      final now = DateTime.now();
      final transactions = rows.map((row) {
        final rawCat = row.rawCategory ?? row.category;
        final mappedCat = categoryMappings[rawCat] ?? row.category ?? 'Other';

        return TransactionModel(
          amount: row.amount ?? 0.0,
          type: row.type ?? 'expense',
          date: row.date ?? now,
          note: row.note,
          category: mappedCat,
          icon: 0xe237, // default category icon
          autoDetected: false, // EXPLICITLY false
          notificationSource: 'csv_import',
          createdAt: now, // EXPLICIT client timestamp
          importBatchId: batchId,
        );
      }).toList();

      // 4. Chunk into max 400 docs per chunk
      final chunks = <List<TransactionModel>>[];
      for (int i = 0; i < transactions.length; i += maxChunkSize) {
        final end = (i + maxChunkSize < transactions.length)
            ? i + maxChunkSize
            : transactions.length;
        chunks.add(transactions.sublist(i, end));
      }

      int committedCount = 0;
      bool hasOfflinePending = false;

      // 5. Commit chunks sequentially
      for (int i = 0; i < chunks.length; i++) {
        // Check cancellation before chunk execution
        if (isCancelled != null && isCancelled()) {
          final cancelledRecord = initialRecord.copyWith(
            committedCount: committedCount,
            isOfflinePending: hasOfflinePending,
            isCompleted: false,
          );
          await saveBatchRecord(cancelledRecord, prefs: prefs);

          if (committedCount > 0) {
            final refreshed = await backend.refreshCache();
            backend.updateWidget(refreshed);
          }

          return CommitResult(
            batchId: batchId,
            rowsCommitted: committedCount,
            totalRows: rows.length,
            isOfflinePending: hasOfflinePending,
            isCancelled: true,
            createdCategoryIds: createdCategoryIds,
          );
        }

        final chunk = chunks[i];
        try {
          final chunkOnline = await backend.commitChunk(chunk);
          if (!chunkOnline) {
            hasOfflinePending = true;
          }
          committedCount += chunk.length;

          // Update batch record progress
          final progressRecord = initialRecord.copyWith(
            committedCount: committedCount,
            isOfflinePending: hasOfflinePending,
          );
          await saveBatchRecord(progressRecord, prefs: prefs);

          onProgress?.call(CommitProgress(
            completed: committedCount,
            total: rows.length,
            currentChunk: i + 1,
            totalChunks: chunks.length,
            isOffline: hasOfflinePending,
          ));
        } on CommitException catch (e) {
          // Fatal failure: record partial count and rethrow with batchId
          final errorRecord = initialRecord.copyWith(
            committedCount: committedCount,
            isOfflinePending: hasOfflinePending,
            isCompleted: false,
          );
          await saveBatchRecord(errorRecord, prefs: prefs);

          if (committedCount > 0) {
            final refreshed = await backend.refreshCache();
            backend.updateWidget(refreshed);
          }

          throw CommitException(
            message: e.message,
            code: e.code,
            savedCount: committedCount,
            batchId: batchId,
          );
        }
      }

      // 6. Finalize batch record
      final finalRecord = initialRecord.copyWith(
        committedCount: committedCount,
        isOfflinePending: hasOfflinePending,
        isCompleted: true,
      );
      await saveBatchRecord(finalRecord, prefs: prefs);

      // 7. Refresh transaction cache and home widget
      final refreshed = await backend.refreshCache();
      backend.updateWidget(refreshed);

      return CommitResult(
        batchId: batchId,
        rowsCommitted: committedCount,
        totalRows: rows.length,
        isOfflinePending: hasOfflinePending,
        isCancelled: false,
        createdCategoryIds: createdCategoryIds,
      );
    } finally {
      _isImportInProgress = false;
      FirestoreService.isBatchImportActive = false;
    }
  }

  /// Undoes an import batch by deleting all transactions matching [batchId].
  ///
  /// - Deletes transactions in chunks of at most 400.
  /// - Safe no-op if transactions are already deleted or batch doesn't exist.
  /// - Optionally removes categories that were created during this import AND are now unused.
  /// - Refreshes transaction cache and updates home widget.
  static Future<UndoResult> undoBatch(
    String batchId, {
    bool deleteCreatedCategories = false,
    CommitBackend? backend,
    SharedPreferences? prefs,
  }) async {
    backend ??= FirestoreCommitBackend();
    prefs ??= await SharedPreferences.getInstance();

    // 1. Query all doc IDs for this batch
    final docIds = await backend.queryTransactionIdsByBatch(batchId);

    // 2. Safe no-op if already undone
    if (docIds.isEmpty) {
      await removeBatchRecord(batchId, prefs: prefs);
      return UndoResult(
        batchId: batchId,
        deletedCount: 0,
        wasAlreadyUndone: true,
      );
    }

    // 3. Delete transaction docs in chunks of at most 400
    for (int i = 0; i < docIds.length; i += maxChunkSize) {
      final end = (i + maxChunkSize < docIds.length)
          ? i + maxChunkSize
          : docIds.length;
      final chunk = docIds.sublist(i, end);
      await backend.deleteTransactionChunk(chunk);
    }

    // 4. Optionally remove created categories if now unused
    if (deleteCreatedCategories) {
      final recentBatches = await getRecentBatches(prefs: prefs);
      final batch = recentBatches.cast<ImportBatchRecord?>().firstWhere(
            (b) => b?.batchId == batchId,
            orElse: () => null,
          );
      if (batch != null && batch.createdCategoryIds.isNotEmpty) {
        for (final catId in batch.createdCategoryIds) {
          final inUse = await backend.isCategoryInUse(catId);
          if (!inUse) {
            await backend.deleteCategory(catId);
          }
        }
      }
    }

    // 5. Remove batch from recent batches
    await removeBatchRecord(batchId, prefs: prefs);

    // 6. Refresh cache with offline fallback, then debounced widget update
    final refreshed = await backend.refreshCache();
    backend.updateWidget(refreshed);

    return UndoResult(
      batchId: batchId,
      deletedCount: docIds.length,
      wasAlreadyUndone: false,
    );
  }
}
