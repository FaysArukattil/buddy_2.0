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
import 'package:buddy/services/atomic_file_store.dart';
import 'package:buddy/services/firestore_service.dart';
import 'package:buddy/services/import_limits_service.dart';
import 'package:buddy/services/transaction_repository.dart';
import 'package:buddy/services/widget_service.dart';
import 'package:buddy/utils/app_clock.dart';
import 'package:buddy/utils/colors.dart';
import 'package:buddy/utils/icon_helper.dart';
import 'commit_models.dart';
import 'csv_models.dart';
import 'category_mapper.dart';

/// Optional capability interface for backends that preserve pre-assigned
/// client document IDs so undo never needs a Firestore collection query.
abstract class ClientIdAwareCommitBackend {
  bool get honorsClientDocIds;
}

/// Pluggable backend for commit operations, allowing deterministic unit testing
/// without external Firestore emulator dependencies.
abstract class CommitBackend {
  /// Check if user has an existing category matching [name] and [type] (case-insensitive).
  /// Returns the category ID if found, or null.
  Future<String?> findExistingCategory(String name, String type);

  /// Create a new category and return its generated ID.
  Future<String> createCategory(cat.Category category);

  /// Commit a single chunk (up to 400-500 docs).
  /// Returns true if committed online, false if saved offline/pending.
  /// Throws [CommitException] on unrecoverable errors (permission-denied, resource-exhausted).
  Future<bool> commitChunk(List<TransactionModel> chunk);

  /// Query all transaction doc IDs with importBatchId == [batchId].
  /// Used only as a legacy fallback when local `committedDocIds` are absent.
  Future<List<String>> queryTransactionIdsByBatch(String batchId);

  /// Delete a chunk of transaction doc IDs.
  Future<void> deleteTransactionChunk(List<String> docIds);

  /// Delete a category document by its ID.
  Future<void> deleteCategory(String categoryId);

  /// Check if any transactions (across the entire account) currently use [categoryName].
  Future<bool> isCategoryInUse(String categoryName);

  /// Refresh transaction cache with offline fallback (zero server reads).
  Future<List<TransactionModel>> refreshCache();

  /// Debounced home screen widget update.
  void updateWidget(List<TransactionModel> transactions);
}

/// Production implementation of [CommitBackend] backed by Firestore & shared repository.
class FirestoreCommitBackend implements CommitBackend, ClientIdAwareCommitBackend {
  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  FirestoreCommitBackend({
    FirebaseFirestore? firestore,
    FirebaseAuth? auth,
  })  : _db = firestore ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance;

  @override
  bool get honorsClientDocIds => true;

  String? get _uid => _auth.currentUser?.uid;

  CollectionReference<Map<String, dynamic>> get _txnCol {
    final uid = _uid;
    if (uid == null) throw Exception('User not authenticated');
    return _db.collection('users').doc(uid).collection('transactions');
  }

  @override
  Future<String?> findExistingCategory(String name, String type) async {
    final targetLower = name.trim().toLowerCase();

    // Check shared category cache first (0 Firestore server reads)
    try {
      final cachedCats = await FirestoreService.instance.getCategories(type);
      for (final c in cachedCats) {
        if (c.name.trim().toLowerCase() == targetLower) {
          return c.id.isNotEmpty ? c.id : 'default_${c.name}';
        }
      }
    } catch (_) {}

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
    final docId = await FirestoreService.instance.addCategory(category);
    AppColors.registerCategoryColor(category.name, category.color);
    debugPrint('✅ COMMIT: Category "${category.name}" created with ID: $docId');
    return docId;
  }

  @override
  Future<bool> commitChunk(List<TransactionModel> chunk) async {
    final batch = _db.batch();
    for (final txn in chunk) {
      final docRef = _txnCol.doc(txn.id ?? _txnCol.doc().id);
      batch.set(docRef, txn.toFirestore(), SetOptions(merge: true));
    }

    final isDeviceOnline = NetworkHelper.isOnline.value;

    try {
      if (!isDeviceOnline) {
        await batch.commit().timeout(
          const Duration(seconds: 2),
          onTimeout: () => null,
        );
        return false; // Offline pending
      }

      await batch.commit().timeout(const Duration(seconds: 6));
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
    // Check in-memory cached repository first to avoid query reads
    final cached = FirestoreService.cachedTransactions
        .where((t) => t.importBatchId == batchId && t.id != null)
        .map((t) => t.id!)
        .toList();
    if (cached.isNotEmpty) return cached;

    final snapshot = await _txnCol
        .where('importBatchId', isEqualTo: batchId)
        .get()
        .timeout(const Duration(seconds: 8));
    return snapshot.docs.map((d) => d.id).toList();
  }

  @override
  Future<void> deleteTransactionChunk(List<String> docIds) async {
    await FirestoreService.instance.deleteTransactionsBatch(docIds);
  }

  @override
  Future<void> deleteCategory(String categoryId) async {
    await FirestoreService.instance.deleteCategory(categoryId);
  }

  @override
  Future<bool> isCategoryInUse(String categoryName) async {
    try {
      // Check in-memory transaction cache first (0 Firestore reads)
      final cached = await FirestoreService.instance.getAllTransactions();
      final targetLower = categoryName.trim().toLowerCase();
      if (cached.any((t) => t.category.trim().toLowerCase() == targetLower)) {
        return true;
      }
      return false;
    } catch (_) {
      try {
        final snapshot = await _txnCol
            .where('category', isEqualTo: categoryName)
            .limit(1)
            .get()
            .timeout(const Duration(seconds: 4));
        return snapshot.docs.isNotEmpty;
      } catch (_) {
        return true; // Fail-safe: do not delete category on uncertainty
      }
    }
  }

  @override
  Future<List<TransactionModel>> refreshCache() async {
    // Reads shared repository cache / listener — ZERO server forceRefresh reads.
    return FirestoreService.instance.getAllTransactions();
  }

  @override
  void updateWidget(List<TransactionModel> transactions) {
    WidgetService.updateFromTransactions(transactions);
  }
}

/// Service that coordinates chunked CSV import commits, crash recovery, and zero-read undo.
class CommitService {
  static const int maxChunkSize = 400;
  static const String prefRecentBatchesKey = 'csv_import_recent_batches';

  static String? Function()? uidProviderForTesting;
  static bool _isImportInProgress = false;

  /// Reactive notifiers for crash-interrupted imports and deferred over-cap imports.
  static final ValueNotifier<PendingImportSnapshot?> interruptedImportNotifier =
      ValueNotifier<PendingImportSnapshot?>(null);
  static final ValueNotifier<PendingImportSnapshot?> pendingImportNotifier =
      ValueNotifier<PendingImportSnapshot?>(null);

  static bool get isImportInProgress => _isImportInProgress;

  static String? resolveCurrentUid([String? uidOverride]) {
    if (uidOverride != null) return uidOverride.isEmpty ? null : uidOverride;
    if (uidProviderForTesting != null) return uidProviderForTesting!();
    if (TransactionRepository.instance.hasUidOverride) {
      return TransactionRepository.instance.resolveUid(null);
    }
    try {
      return FirebaseAuth.instance.currentUser?.uid;
    } catch (_) {
      return null;
    }
  }

  static String _safeUidSegment(String uid) =>
      uid.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');

  static String _effectiveScope([String? uidOverride]) {
    final uid = resolveCurrentUid(uidOverride);
    if (uid == null || uid.isEmpty) return '_anonymous';
    return _safeUidSegment(uid);
  }

  static String _recentBatchesPathFor(String scope) =>
      'import_state/${scope}_recent_batches.json';

  static String _interruptedImportPathFor(String scope) =>
      'import_state/${scope}_interrupted_import.json';

  static String _pendingImportPathFor(String scope) =>
      'import_state/${scope}_pending_import.json';

  static String _prefRecentBatchesKeyFor(String scope) =>
      '${prefRecentBatchesKey}_$scope';

  static Future<void> resetSession() async {
    _isImportInProgress = false;
    FirestoreService.isBatchImportActive = false;
    interruptedImportNotifier.value = null;
    pendingImportNotifier.value = null;
  }

  static Future<void> clearAllStateForUid(
    String uid, {
    SharedPreferences? prefs,
  }) async {
    await resetSession();
    if (uid.isEmpty) return;
    final scope = _safeUidSegment(uid);
    await AtomicFileStore.delete(_recentBatchesPathFor(scope));
    await AtomicFileStore.delete(_interruptedImportPathFor(scope));
    await AtomicFileStore.delete(_pendingImportPathFor(scope));
    try {
      prefs ??= await SharedPreferences.getInstance();
      await prefs.remove(_prefRecentBatchesKeyFor(scope));
    } catch (_) {}
  }

  static String generateBatchId() {
    final now = AppClock.now().millisecondsSinceEpoch;
    final rand = Random().nextInt(999999).toString().padLeft(6, '0');
    return 'import_${now}_$rand';
  }

  /// Generates deterministic, pre-assigned Firestore document IDs up front.
  static String buildPreassignedDocId(String batchId, int index) =>
      'imp_${batchId}_$index';

  static Future<void> refreshInterruptedAndPendingState({
    String? uidOverride,
  }) async {
    await getInterruptedImport(uidOverride: uidOverride);
    await getPendingImport(uidOverride: uidOverride);
  }

  static Future<List<ImportBatchRecord>> getRecentBatches({
    SharedPreferences? prefs,
    String? uidOverride,
  }) async {
    final scope = _effectiveScope(uidOverride);

    // 1. Prefer crash-safe UID-scoped atomic file store
    final atomicList =
        await AtomicFileStore.readJsonList(_recentBatchesPathFor(scope));
    if (atomicList.isNotEmpty) {
      final parsed = <ImportBatchRecord>[];
      for (final item in atomicList) {
        if (item is Map) {
          try {
            parsed.add(
              ImportBatchRecord.fromJson(Map<String, dynamic>.from(item)),
            );
          } catch (_) {}
        }
      }
      if (parsed.isNotEmpty) return parsed;
    }

    // 2. Fallback / migrate from UID-scoped SharedPreferences
    prefs ??= await SharedPreferences.getInstance();
    final rawList = prefs.getStringList(_prefRecentBatchesKeyFor(scope));
    if (rawList == null || rawList.isEmpty) return [];
    return rawList
        .map((str) {
          try {
            return ImportBatchRecord.fromJson(
              jsonDecode(str) as Map<String, dynamic>,
            );
          } catch (_) {
            return null;
          }
        })
        .whereType<ImportBatchRecord>()
        .toList();
  }

  static Future<void> _writeBatches(
    List<ImportBatchRecord> list, {
    SharedPreferences? prefs,
    String? uidOverride,
  }) async {
    final scope = _effectiveScope(uidOverride);

    final jsonList = list.map((b) => b.toJson()).toList();
    await AtomicFileStore.writeJson(_recentBatchesPathFor(scope), jsonList);
    try {
      prefs ??= await SharedPreferences.getInstance();
      await prefs.setStringList(
        _prefRecentBatchesKeyFor(scope),
        jsonList.map(jsonEncode).toList(),
      );
    } catch (_) {}
  }

  static Future<void> saveBatchRecord(
    ImportBatchRecord record, {
    SharedPreferences? prefs,
    String? uidOverride,
  }) async {
    prefs ??= await SharedPreferences.getInstance();
    final list = await getRecentBatches(prefs: prefs, uidOverride: uidOverride);
    final existingIndex = list.indexWhere((b) => b.batchId == record.batchId);
    if (existingIndex != -1) {
      list[existingIndex] = record;
    } else {
      list.insert(0, record);
    }
    if (list.length > 5) {
      list.removeRange(5, list.length);
    }
    await _writeBatches(list, prefs: prefs, uidOverride: uidOverride);
  }

  static Future<void> removeBatchRecord(
    String batchId, {
    SharedPreferences? prefs,
    String? uidOverride,
  }) async {
    prefs ??= await SharedPreferences.getInstance();
    final list = await getRecentBatches(prefs: prefs, uidOverride: uidOverride);
    list.removeWhere((b) => b.batchId == batchId);
    await _writeBatches(list, prefs: prefs, uidOverride: uidOverride);
  }

  // ── Interrupted & Pending Import Atomic Storage ──

  static Future<PendingImportSnapshot?> getInterruptedImport({
    String? uidOverride,
  }) async {
    final scope = _effectiveScope(uidOverride);
    final map =
        await AtomicFileStore.readJsonMap(_interruptedImportPathFor(scope));
    if (map == null) {
      interruptedImportNotifier.value = null;
      return null;
    }
    try {
      final snap = PendingImportSnapshot.fromJson(map);
      if (snap.rows.isEmpty) {
        await clearInterruptedImport(uidOverride: uidOverride);
        return null;
      }
      interruptedImportNotifier.value = snap;
      return snap;
    } catch (_) {
      return null;
    }
  }

  static Future<void> saveInterruptedImport(
    PendingImportSnapshot snapshot, {
    String? uidOverride,
  }) async {
    final scope = _effectiveScope(uidOverride);
    await AtomicFileStore.writeJson(
      _interruptedImportPathFor(scope),
      snapshot.toJson(),
    );
    interruptedImportNotifier.value = snapshot;
  }

  static Future<void> clearInterruptedImport({String? uidOverride}) async {
    final scope = _effectiveScope(uidOverride);
    await AtomicFileStore.delete(_interruptedImportPathFor(scope));
    interruptedImportNotifier.value = null;
  }

  static Future<PendingImportSnapshot?> getPendingImport({
    String? uidOverride,
  }) async {
    final scope = _effectiveScope(uidOverride);
    final map = await AtomicFileStore.readJsonMap(_pendingImportPathFor(scope));
    if (map == null) {
      pendingImportNotifier.value = null;
      return null;
    }
    try {
      final snap = PendingImportSnapshot.fromJson(map);
      if (snap.rows.isEmpty) {
        await discardPendingImport(uidOverride: uidOverride);
        return null;
      }
      pendingImportNotifier.value = snap;
      return snap;
    } catch (_) {
      return null;
    }
  }

  static Future<void> savePendingImport({
    required String fileName,
    required List<ImportRow> rows,
    required Map<String, String> categoryMappings,
    String? uidOverride,
  }) async {
    final scope = _effectiveScope(uidOverride);
    final snap = PendingImportSnapshot(
      batchId: generateBatchId(),
      fileName: fileName,
      rows: rows,
      categoryMappings: categoryMappings,
      totalCount: rows.length,
      savedCount: 0,
      isInterrupted: false,
      savedAt: AppClock.now(),
    );
    await AtomicFileStore.writeJson(_pendingImportPathFor(scope), snap.toJson());
    pendingImportNotifier.value = snap;
  }

  static Future<void> discardPendingImport({String? uidOverride}) async {
    final scope = _effectiveScope(uidOverride);
    await AtomicFileStore.delete(_pendingImportPathFor(scope));
    pendingImportNotifier.value = null;
  }

  /// Marks an interrupted import batch as accepted as-is ("Keep what is saved")
  /// without deleting saved transactions.
  static Future<void> keepPartialInterruptedImport({
    SharedPreferences? prefs,
    String? uidOverride,
  }) async {
    final snap = await getInterruptedImport(uidOverride: uidOverride);
    if (snap == null) return;
    final batches =
        await getRecentBatches(prefs: prefs, uidOverride: uidOverride);
    final match = batches.cast<ImportBatchRecord?>().firstWhere(
          (b) => b?.batchId == snap.batchId,
          orElse: () => null,
        );
    if (match != null) {
      await saveBatchRecord(
        match.copyWith(
          state: ImportBatchState.completed,
          isCompleted: true,
        ),
        prefs: prefs,
        uidOverride: uidOverride,
      );
    }
    await clearInterruptedImport(uidOverride: uidOverride);
  }

  /// Resumes a previously interrupted import using the exact same `batchId` and
  /// remaining pre-assigned document IDs (idempotent, zero duplicates).
  static Future<CommitResult> resumeInterruptedImport({
    void Function(CommitProgress progress)? onProgress,
    bool Function()? isCancelled,
    CommitBackend? backend,
    SharedPreferences? prefs,
    bool enforceBudget = true,
    int? chunkSize,
    int? chunkDelayMs,
  }) async {
    final snap = await getInterruptedImport();
    if (snap == null || snap.rows.isEmpty) {
      await clearInterruptedImport();
      return CommitResult(
        batchId: '',
        rowsCommitted: 0,
        totalRows: 0,
      );
    }

    return commit(
      rows: snap.rows,
      categoryMappings: snap.categoryMappings,
      fileName: snap.fileName,
      onProgress: onProgress,
      isCancelled: isCancelled,
      backend: backend,
      prefs: prefs,
      chunkSize: chunkSize,
      chunkDelayMs: chunkDelayMs,
      enforceLimits: enforceBudget,
      resumeBatchId: snap.batchId,
      resumePlannedDocIds: snap.plannedDocIds,
      resumePreviouslySavedCount: snap.savedCount,
      resumeTotalCount: snap.totalCount,
      resumeCreatedCategoryIds: snap.createdCategoryIds,
    );
  }

  /// Executes the crash-safe chunked batch import.
  static Future<CommitResult> commit({
    required List<ImportRow> rows,
    required Map<String, String> categoryMappings,
    List<String> newCategoriesToCreate = const [],
    String fileName = 'import.csv',
    void Function(CommitProgress progress)? onProgress,
    bool Function()? isCancelled,
    CommitBackend? backend,
    SharedPreferences? prefs,
    int? chunkSize,
    int? chunkDelayMs,
    bool enforceLimits = false,
    String? resumeBatchId,
    List<String>? resumePlannedDocIds,
    int resumePreviouslySavedCount = 0,
    int? resumeTotalCount,
    List<String>? resumeCreatedCategoryIds,
  }) async {
    backend ??= FirestoreCommitBackend();
    final batchId = resumeBatchId ?? generateBatchId();
    final startTime = AppClock.now();
    final createdCategoryIds = List<String>.from(resumeCreatedCategoryIds ?? const []);
    final effectiveChunkSize =
        (chunkSize ?? maxChunkSize).clamp(1, ImportLimitsConfig.hardMaxFirestoreBatchSize);
    final effectiveDelayMs = chunkDelayMs ?? 0;

    if (enforceLimits) {
      final eligibility = await ImportLimitsService.instance.evaluateEligibility(rows.length);
      if (eligibility.importDisabled) {
        throw CommitException(
          message: 'CSV import is temporarily disabled.',
          code: 'import-disabled',
          savedCount: 0,
          batchId: batchId,
        );
      }
      if (eligibility.cooldownRemainingSeconds > 0) {
        throw CommitException(
          message: 'Please wait ${eligibility.cooldownRemainingSeconds}s before importing again.',
          code: 'import-cooldown',
          savedCount: 0,
          batchId: batchId,
        );
      }
      if (rows.length > eligibility.maxAllowedNow) {
        throw CommitException(
          message: 'Daily or per-import row cap exceeded.',
          code: 'import-cap-exceeded',
          savedCount: 0,
          batchId: batchId,
        );
      }
      await ImportLimitsService.instance.reserveBudget(rows.length);
    }

    _isImportInProgress = true;
    FirestoreService.isBatchImportActive = true;
    int committedInThisRun = 0;

    try {
      // 1. Process custom category creations per (categoryName, type)
      if (resumeBatchId == null) {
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
      }

      // 2. Assign every row's Firestore document ID UP FRONT
      final plannedDocIds = (resumePlannedDocIds != null &&
              resumePlannedDocIds.length == rows.length)
          ? List<String>.from(resumePlannedDocIds)
          : List<String>.generate(
              rows.length,
              (i) => buildPreassignedDocId(batchId, i + resumePreviouslySavedCount),
            );

      final honorsIds = backend is ClientIdAwareCommitBackend &&
          (backend as ClientIdAwareCommitBackend).honorsClientDocIds;

      // Read prior committedDocIds if resuming
      final existingRecord = (await getRecentBatches(prefs: prefs))
          .cast<ImportBatchRecord?>()
          .firstWhere((b) => b?.batchId == batchId, orElse: () => null);
      final committedDocIds = List<String>.from(
        existingRecord?.committedDocIds ?? const [],
      );

      final overallTotal = resumeTotalCount ?? rows.length;

      // 3. Atomically persist batch record + interrupted recovery snapshot BEFORE chunk 0
      final initialRecord = ImportBatchRecord(
        batchId: batchId,
        startedAt: existingRecord?.startedAt ?? startTime,
        count: overallTotal,
        committedCount: resumePreviouslySavedCount,
        createdCategoryIds: createdCategoryIds,
        committedDocIds: committedDocIds,
        plannedDocIds: plannedDocIds,
        state: ImportBatchState.inProgress,
        fileName: fileName,
        isOfflinePending: existingRecord?.isOfflinePending ?? false,
        isCompleted: false,
      );
      await saveBatchRecord(initialRecord, prefs: prefs);

      if (rows.isNotEmpty) {
        await saveInterruptedImport(
          PendingImportSnapshot(
            batchId: batchId,
            fileName: fileName,
            rows: rows,
            categoryMappings: categoryMappings,
            plannedDocIds: plannedDocIds,
            createdCategoryIds: createdCategoryIds,
            totalCount: overallTotal,
            savedCount: resumePreviouslySavedCount,
            isInterrupted: true,
            savedAt: startTime,
          ),
        );
      }

      // 4. Prepare TransactionModels with deterministic IDs & explicit timestamps
      final now = AppClock.now();
      final transactions = List<TransactionModel>.generate(rows.length, (i) {
        final row = rows[i];
        final rawCat = row.rawCategory ?? row.category;
        final mappedCat = categoryMappings[rawCat] ?? row.category ?? 'Other';

        return TransactionModel(
          id: plannedDocIds[i],
          amount: row.amount ?? 0.0,
          type: row.type ?? 'expense',
          date: row.date ?? now,
          note: row.note,
          category: mappedCat,
          icon: 0xe237,
          autoDetected: false,
          notificationSource: 'csv_import',
          createdAt: now,
          importBatchId: batchId,
        );
      });

      // 5. Chunk and execute sequentially
      final chunks = <List<TransactionModel>>[];
      for (int i = 0; i < transactions.length; i += effectiveChunkSize) {
        final end = (i + effectiveChunkSize < transactions.length)
            ? i + effectiveChunkSize
            : transactions.length;
        chunks.add(transactions.sublist(i, end));
      }

      int totalCommitted = resumePreviouslySavedCount;
      bool hasOfflinePending = initialRecord.isOfflinePending;

      for (int i = 0; i < chunks.length; i++) {
        if (isCancelled != null && isCancelled()) {
          if (enforceLimits) {
            await ImportLimitsService.instance
                .refundUncommitted(rows.length - committedInThisRun);
          }
          await clearInterruptedImport();

          final cancelledRecord = initialRecord.copyWith(
            committedCount: totalCommitted,
            committedDocIds: committedDocIds,
            isOfflinePending: hasOfflinePending,
            state: ImportBatchState.cancelled,
            isCompleted: false,
          );
          await saveBatchRecord(cancelledRecord, prefs: prefs);

          if (totalCommitted > 0) {
            final refreshed = await backend.refreshCache();
            backend.updateWidget(refreshed);
          }

          return CommitResult(
            batchId: batchId,
            rowsCommitted: totalCommitted,
            totalRows: overallTotal,
            isOfflinePending: hasOfflinePending,
            isCancelled: true,
            createdCategoryIds: createdCategoryIds,
          );
        }

        if (i > 0 && effectiveDelayMs > 0) {
          await Future.delayed(Duration(milliseconds: effectiveDelayMs));
        }

        final chunk = chunks[i];
        try {
          final chunkOnline = await backend.commitChunk(chunk);
          if (!chunkOnline) {
            hasOfflinePending = true;
          }
          committedInThisRun += chunk.length;
          totalCommitted += chunk.length;
          if (honorsIds) {
            for (final t in chunk) {
              if (t.id != null) committedDocIds.add(t.id!);
            }
          }

          final progressRecord = initialRecord.copyWith(
            committedCount: totalCommitted,
            committedDocIds: committedDocIds,
            isOfflinePending: hasOfflinePending,
          );
          await saveBatchRecord(progressRecord, prefs: prefs);

          final remainingStart = committedInThisRun;
          if (remainingStart < rows.length) {
            await saveInterruptedImport(
              PendingImportSnapshot(
                batchId: batchId,
                fileName: fileName,
                rows: rows.sublist(remainingStart),
                categoryMappings: categoryMappings,
                plannedDocIds: plannedDocIds.sublist(remainingStart),
                createdCategoryIds: createdCategoryIds,
                totalCount: overallTotal,
                savedCount: totalCommitted,
                isInterrupted: true,
                savedAt: AppClock.now(),
              ),
            );
          }

          onProgress?.call(CommitProgress(
            completed: totalCommitted,
            total: overallTotal,
            currentChunk: i + 1,
            totalChunks: chunks.length,
            isOffline: hasOfflinePending,
          ));
        } on CommitException catch (e) {
          if (enforceLimits) {
            await ImportLimitsService.instance
                .refundUncommitted(rows.length - committedInThisRun);
          }
          final errorRecord = initialRecord.copyWith(
            committedCount: totalCommitted,
            committedDocIds: committedDocIds,
            isOfflinePending: hasOfflinePending,
            state: ImportBatchState.failed,
            isCompleted: false,
          );
          await saveBatchRecord(errorRecord, prefs: prefs);

          if (totalCommitted > 0) {
            final refreshed = await backend.refreshCache();
            backend.updateWidget(refreshed);
          }

          throw CommitException(
            message: e.message,
            code: e.code,
            savedCount: totalCommitted,
            batchId: batchId,
          );
        }
      }

      // 6. Finalize cleanly and remove interrupted recovery snapshot
      await clearInterruptedImport();
      final finalRecord = initialRecord.copyWith(
        committedCount: totalCommitted,
        committedDocIds: committedDocIds,
        isOfflinePending: hasOfflinePending,
        state: ImportBatchState.completed,
        isCompleted: true,
      );
      await saveBatchRecord(finalRecord, prefs: prefs);

      // 7. Refresh cache without forceRefresh & update home widget
      final refreshed = await backend.refreshCache();
      backend.updateWidget(refreshed);

      return CommitResult(
        batchId: batchId,
        rowsCommitted: totalCommitted,
        totalRows: overallTotal,
        isOfflinePending: hasOfflinePending,
        isCancelled: false,
        createdCategoryIds: createdCategoryIds,
      );
    } catch (e) {
      if (enforceLimits && e is! CommitException) {
        await ImportLimitsService.instance
            .refundUncommitted(rows.length - committedInThisRun);
      }
      rethrow;
    } finally {
      _isImportInProgress = false;
      FirestoreService.isBatchImportActive = false;
    }
  }

  /// Undoes an import batch using locally saved [committedDocIds] first (zero Firestore
  /// query reads), falling back to `queryTransactionIdsByBatch` only for legacy batches.
  /// Partial deletion failures retain only the remaining IDs so retry finishes cleanly.
  static Future<UndoResult> undoBatch(
    String batchId, {
    bool deleteCreatedCategories = false,
    CommitBackend? backend,
    SharedPreferences? prefs,
  }) async {
    backend ??= FirestoreCommitBackend();
    prefs ??= await SharedPreferences.getInstance();

    final recentBatches = await getRecentBatches(prefs: prefs);
    final batchRecord = recentBatches.cast<ImportBatchRecord?>().firstWhere(
          (b) => b?.batchId == batchId,
          orElse: () => null,
        );

    final honorsIds = backend is ClientIdAwareCommitBackend &&
        (backend as ClientIdAwareCommitBackend).honorsClientDocIds;

    // 1. Prefer saved local doc IDs (0 reads); for interrupted/in-progress batches
    //    where a crash may have landed the last chunk right before saveBatchRecord,
    //    union with any matching batch docs already in the shared repo cache.
    List<String> docIds;
    if (honorsIds && batchRecord != null) {
      final ids = <String>{...batchRecord.committedDocIds};
      if (batchRecord.state != ImportBatchState.completed) {
        for (final t in FirestoreService.cachedTransactions) {
          if (t.importBatchId == batchId && t.id != null) {
            ids.add(t.id!);
          }
        }
      }
      if (ids.isNotEmpty) {
        docIds = ids.toList();
      } else {
        docIds = await backend.queryTransactionIdsByBatch(batchId);
      }
    } else {
      docIds = await backend.queryTransactionIdsByBatch(batchId);
    }

    // 2. Clear any matching interrupted snapshot cleanly
    final interrupted = await getInterruptedImport();
    if (interrupted != null && interrupted.batchId == batchId) {
      await clearInterruptedImport();
    }

    // 3. Safe no-op if already undone
    if (docIds.isEmpty) {
      await removeBatchRecord(batchId, prefs: prefs);
      return UndoResult(
        batchId: batchId,
        deletedCount: 0,
        wasAlreadyUndone: true,
      );
    }

    // 4. Delete transaction docs in chunks with partial-failure tracking
    int deletedCount = 0;
    for (int i = 0; i < docIds.length; i += maxChunkSize) {
      final end = (i + maxChunkSize < docIds.length)
          ? i + maxChunkSize
          : docIds.length;
      final chunk = docIds.sublist(i, end);
      try {
        await backend.deleteTransactionChunk(chunk);
        deletedCount += chunk.length;
      } catch (e) {
        final remaining = docIds.sublist(i);
        if (batchRecord != null) {
          await saveBatchRecord(
            batchRecord.copyWith(
              committedDocIds: remaining,
              committedCount: remaining.length,
              isCompleted: false,
            ),
            prefs: prefs,
          );
        }
        final refreshed = await backend.refreshCache();
        backend.updateWidget(refreshed);
        return UndoResult(
          batchId: batchId,
          deletedCount: deletedCount,
          failedRemainingCount: remaining.length,
          wasAlreadyUndone: false,
        );
      }
    }

    // 5. Optionally remove created categories if now unused
    if (deleteCreatedCategories &&
        batchRecord != null &&
        batchRecord.createdCategoryIds.isNotEmpty) {
      for (final catId in batchRecord.createdCategoryIds) {
        final inUse = await backend.isCategoryInUse(catId);
        if (!inUse) {
          await backend.deleteCategory(catId);
        }
      }
    }

    // 6. Remove batch from recent batches (NOTE: daily import quota is NOT refunded)
    await removeBatchRecord(batchId, prefs: prefs);

    // 7. Refresh cache from shared repo and update home widget
    final refreshed = await backend.refreshCache();
    backend.updateWidget(refreshed);

    return UndoResult(
      batchId: batchId,
      deletedCount: deletedCount,
      failedRemainingCount: 0,
      wasAlreadyUndone: false,
    );
  }
}
