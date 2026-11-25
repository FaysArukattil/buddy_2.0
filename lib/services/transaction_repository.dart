import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart' hide Category;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/category.dart';
import '../models/transaction.dart';
import '../services/Network_services.dart';
import '../services/sync_status_service.dart';
import '../services/widget_service.dart';
import '../utils/colors.dart';

List<TransactionModel> _deduplicateAndSortTxns(List<TransactionModel> items) {
  final deduped = TransactionModel.deduplicate(items);
  deduped.sort((a, b) => b.date.compareTo(a.date));
  return deduped;
}

/// Snapshot batch emitted by a collection listener with per-document pending-write flags.
class RepoQuerySnapshot<T> {
  final List<T> items;
  final Set<String> pendingWriteIds;
  final bool hasPendingWrites;
  final bool isFromCache;

  /// When non-null, `false` means Firestore reported a metadata-only update
  /// (`docChanges.isEmpty` after initial snapshot) so callers can skip recomputation.
  final bool? hasDataChanges;

  const RepoQuerySnapshot({
    required this.items,
    this.pendingWriteIds = const {},
    this.hasPendingWrites = false,
    this.isFromCache = false,
    this.hasDataChanges,
  });
}

enum FirestoreBatchWriteStatus {
  committedOnline,
  queuedOfflineOrQuota,
}

/// Abstract Firestore backend for transactions and categories.
/// Default implementation talks to Cloud Firestore; tests inject a counting fake.
abstract class TransactionDataBackend {
  Stream<RepoQuerySnapshot<TransactionModel>> watchTransactions(String uid);
  Future<List<TransactionModel>> getTransactions(
    String uid, {
    bool cacheOnly = false,
  });
  String newTransactionId(String uid);
  Future<FirestoreBatchWriteStatus> upsertTransactionsBatch(
    String uid,
    List<TransactionModel> transactions, {
    Duration ackTimeout = const Duration(seconds: 6),
  });
  Future<FirestoreBatchWriteStatus> updateTransaction(
    String uid,
    TransactionModel transaction, {
    Duration ackTimeout = const Duration(seconds: 4),
  });
  Future<void> deleteTransactionsBatch(
    String uid,
    List<String> docIds, {
    Duration ackTimeout = const Duration(seconds: 6),
  });

  Stream<RepoQuerySnapshot<Category>> watchCategories(String uid);
  Future<List<Category>> getCategories(
    String uid, {
    bool cacheOnly = false,
  });
  String newCategoryId(String uid);
  Future<void> upsertCategoriesBatch(String uid, List<Category> categories);
  Future<void> deleteCategoriesBatch(String uid, List<String> docIds);

  Future<bool> waitForPendingWrites({
    Duration timeout = const Duration(seconds: 5),
  });
}

class CloudFirestoreTransactionBackend implements TransactionDataBackend {
  CloudFirestoreTransactionBackend([FirebaseFirestore? db]) : _db = db;

  final FirebaseFirestore? _db;
  FirebaseFirestore get _firestore => _db ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _txnCol(String uid) =>
      _firestore.collection('users').doc(uid).collection('transactions');

  CollectionReference<Map<String, dynamic>> _catCol(String uid) =>
      _firestore.collection('users').doc(uid).collection('categories');

  static bool _isTransientQuotaOrOfflineError(Object error) {
    if (error is TimeoutException) return true;
    if (error is FirebaseException) {
      return error.code == 'unavailable' ||
          error.code == 'deadline-exceeded' ||
          error.code == 'resource-exhausted' ||
          error.code == 'cancelled';
    }
    return false;
  }

  @override
  Stream<RepoQuerySnapshot<TransactionModel>> watchTransactions(String uid) {
    bool isFirst = true;
    return _txnCol(uid)
        .orderBy('date', descending: true)
        .snapshots(includeMetadataChanges: true)
        .map((snap) {
      final hasDataChanges = isFirst || snap.docChanges.isNotEmpty;
      isFirst = false;
      final items = <TransactionModel>[];
      final pendingIds = <String>{};
      for (final doc in snap.docs) {
        final model = TransactionModel.fromFirestore(doc);
        items.add(model);
        if (doc.metadata.hasPendingWrites && model.id != null) {
          pendingIds.add(model.id!);
        }
      }
      return RepoQuerySnapshot<TransactionModel>(
        items: items,
        pendingWriteIds: pendingIds,
        hasPendingWrites: snap.metadata.hasPendingWrites || pendingIds.isNotEmpty,
        isFromCache: snap.metadata.isFromCache,
        hasDataChanges: hasDataChanges,
      );
    });
  }

  @override
  Future<List<TransactionModel>> getTransactions(
    String uid, {
    bool cacheOnly = false,
  }) async {
    final snap = await _txnCol(uid)
        .orderBy('date', descending: true)
        .get(GetOptions(source: cacheOnly ? Source.cache : Source.serverAndCache));
    return snap.docs.map(TransactionModel.fromFirestore).toList();
  }

  @override
  String newTransactionId(String uid) => _txnCol(uid).doc().id;

  @override
  Future<FirestoreBatchWriteStatus> upsertTransactionsBatch(
    String uid,
    List<TransactionModel> transactions, {
    Duration ackTimeout = const Duration(seconds: 6),
  }) async {
    if (transactions.isEmpty) return FirestoreBatchWriteStatus.committedOnline;
    const chunkSize = 400;
    var queuedOffline = false;
    final col = _txnCol(uid);

    for (var i = 0; i < transactions.length; i += chunkSize) {
      final end =
          (i + chunkSize < transactions.length) ? i + chunkSize : transactions.length;
      final chunk = transactions.sublist(i, end);
      final batch = _firestore.batch();
      for (final txn in chunk) {
        final docRef = (txn.id != null && txn.id!.isNotEmpty)
            ? col.doc(txn.id!)
            : col.doc();
        batch.set(docRef, txn.toFirestore(), SetOptions(merge: true));
      }

      if (!NetworkHelper.isOnline.value) {
        // Queue locally in Firestore persistence; SDK syncs automatically online.
        unawaited(batch.commit().catchError((_) {}));
        queuedOffline = true;
        continue;
      }

      try {
        await batch.commit().timeout(ackTimeout);
      } catch (e) {
        if (_isTransientQuotaOrOfflineError(e)) {
          queuedOffline = true;
        } else {
          rethrow;
        }
      }
    }

    return queuedOffline
        ? FirestoreBatchWriteStatus.queuedOfflineOrQuota
        : FirestoreBatchWriteStatus.committedOnline;
  }

  @override
  Future<FirestoreBatchWriteStatus> updateTransaction(
    String uid,
    TransactionModel transaction, {
    Duration ackTimeout = const Duration(seconds: 4),
  }) async {
    if (transaction.id == null || transaction.id!.isEmpty) {
      throw ArgumentError('Cannot update transaction without id');
    }
    final data = transaction.toFirestore()..remove('createdAt');
    final future = _txnCol(uid).doc(transaction.id!).update(data);
    if (!NetworkHelper.isOnline.value) {
      unawaited(future.catchError((_) {}));
      return FirestoreBatchWriteStatus.queuedOfflineOrQuota;
    }
    try {
      await future.timeout(ackTimeout);
      return FirestoreBatchWriteStatus.committedOnline;
    } catch (e) {
      if (_isTransientQuotaOrOfflineError(e)) {
        return FirestoreBatchWriteStatus.queuedOfflineOrQuota;
      }
      rethrow;
    }
  }

  @override
  Future<void> deleteTransactionsBatch(
    String uid,
    List<String> docIds, {
    Duration ackTimeout = const Duration(seconds: 6),
  }) async {
    if (docIds.isEmpty) return;
    const chunkSize = 400;
    final col = _txnCol(uid);
    for (var i = 0; i < docIds.length; i += chunkSize) {
      final end = (i + chunkSize < docIds.length) ? i + chunkSize : docIds.length;
      final batch = _firestore.batch();
      for (final id in docIds.sublist(i, end)) {
        batch.delete(col.doc(id));
      }
      if (!NetworkHelper.isOnline.value) {
        unawaited(batch.commit().catchError((_) {}));
        continue;
      }
      try {
        await batch.commit().timeout(ackTimeout);
      } catch (e) {
        if (!_isTransientQuotaOrOfflineError(e)) rethrow;
      }
    }
  }

  @override
  Stream<RepoQuerySnapshot<Category>> watchCategories(String uid) {
    return _catCol(uid)
        .orderBy('order')
        .snapshots(includeMetadataChanges: true)
        .map((snap) {
      final items = <Category>[];
      final pendingIds = <String>{};
      for (final doc in snap.docs) {
        final cat = Category.fromFirestore(doc);
        items.add(cat);
        if (doc.metadata.hasPendingWrites && cat.id.isNotEmpty) {
          pendingIds.add(cat.id);
        }
      }
      return RepoQuerySnapshot<Category>(
        items: items,
        pendingWriteIds: pendingIds,
        hasPendingWrites: snap.metadata.hasPendingWrites || pendingIds.isNotEmpty,
        isFromCache: snap.metadata.isFromCache,
      );
    });
  }

  @override
  Future<List<Category>> getCategories(
    String uid, {
    bool cacheOnly = false,
  }) async {
    final snap = await _catCol(uid)
        .orderBy('order')
        .get(GetOptions(source: cacheOnly ? Source.cache : Source.serverAndCache));
    return snap.docs.map(Category.fromFirestore).toList();
  }

  @override
  String newCategoryId(String uid) => _catCol(uid).doc().id;

  @override
  Future<void> upsertCategoriesBatch(
    String uid,
    List<Category> categories,
  ) async {
    if (categories.isEmpty) return;
    const chunkSize = 400;
    final col = _catCol(uid);
    for (var i = 0; i < categories.length; i += chunkSize) {
      final end =
          (i + chunkSize < categories.length) ? i + chunkSize : categories.length;
      final batch = _firestore.batch();
      for (final c in categories.sublist(i, end)) {
        final docRef = c.id.isNotEmpty ? col.doc(c.id) : col.doc();
        batch.set(docRef, c.toFirestore(), SetOptions(merge: true));
      }
      if (!NetworkHelper.isOnline.value) {
        unawaited(batch.commit().catchError((_) {}));
        continue;
      }
      try {
        await batch.commit().timeout(const Duration(seconds: 6));
      } catch (e) {
        if (!_isTransientQuotaOrOfflineError(e)) rethrow;
      }
    }
  }

  @override
  Future<void> deleteCategoriesBatch(String uid, List<String> docIds) async {
    if (docIds.isEmpty) return;
    const chunkSize = 400;
    final col = _catCol(uid);
    for (var i = 0; i < docIds.length; i += chunkSize) {
      final end = (i + chunkSize < docIds.length) ? i + chunkSize : docIds.length;
      final batch = _firestore.batch();
      for (final id in docIds.sublist(i, end)) {
        batch.delete(col.doc(id));
      }
      if (!NetworkHelper.isOnline.value) {
        unawaited(batch.commit().catchError((_) {}));
        continue;
      }
      try {
        await batch.commit().timeout(const Duration(seconds: 6));
      } catch (e) {
        if (!_isTransientQuotaOrOfflineError(e)) rethrow;
      }
    }
  }

  @override
  Future<bool> waitForPendingWrites({
    Duration timeout = const Duration(seconds: 5),
  }) async {
    try {
      await _firestore.waitForPendingWrites().timeout(timeout);
      return true;
    } catch (_) {
      return false;
    }
  }
}

/// Shared repository owning the single long-lived transaction & category listeners,
/// in-memory caches + notificationHash index, duplicate cleanup once/user/install,
/// and batched writes so screens never trigger redundant Firestore `.get()` reads.
class TransactionRepository {
  TransactionRepository._();

  static final TransactionRepository instance = TransactionRepository._();

  TransactionDataBackend? _backend;
  TransactionDataBackend get backend =>
      _backend ??= CloudFirestoreTransactionBackend();

  String? _activeUid;
  int _listenEpoch = 0;
  int _txnProcessSeq = 0;
  String? Function()? _uidProviderForTesting;

  StreamSubscription<RepoQuerySnapshot<TransactionModel>>? _txnSub;
  StreamSubscription<RepoQuerySnapshot<Category>>? _catSub;

  List<TransactionModel> _cachedTransactions = [];
  List<TransactionModel> _lastRawTransactions = [];
  bool _hasLoadedTransactions = false;
  final Set<String> _notificationHashes = <String>{};
  final Set<String> _localPendingTxnIds = <String>{};
  Set<String> _serverReportedPendingTxnIds = <String>{};
  Completer<List<TransactionModel>>? _initialTxnCompleter;
  Future<List<TransactionModel>>? _inFlightTxnLoad;

  List<Category> _cachedCategories = [];
  bool _hasLoadedCategories = false;
  Completer<List<Category>>? _initialCatCompleter;
  Future<List<Category>>? _inFlightCatLoad;

  bool isBatchImportActive = false;

  /// Offload snapshot deduplicate + sort to a background Isolate when item count
  /// exceeds this threshold so UI frame budgets (<16ms) stay protected at large M.
  static const int isolateOffloadThreshold = 2000;

  @visibleForTesting
  int lastSnapshotComputeCalls = 0;

  @visibleForTesting
  int lastSnapshotEmitCalls = 0;

  @visibleForTesting
  int lastIsolateOffloads = 0;

  final StreamController<List<TransactionModel>> _txnController =
      StreamController<List<TransactionModel>>.broadcast();
  final StreamController<List<Category>> _catController =
      StreamController<List<Category>>.broadcast();

  List<TransactionModel> get cachedTransactions =>
      List<TransactionModel>.unmodifiable(_cachedTransactions);

  List<Category> get cachedCategories =>
      List<Category>.unmodifiable(_cachedCategories);

  Set<String> get pendingTransactionIds =>
      {..._serverReportedPendingTxnIds, ..._localPendingTxnIds};

  bool get hasLoadedTransactions => _hasLoadedTransactions;
  bool get hasLoadedCategories => _hasLoadedCategories;

  bool get hasUidOverride => _uidProviderForTesting != null;

  @visibleForTesting
  Future<void> setBackendForTesting(
    TransactionDataBackend? testBackend, {
    String? Function()? uidProvider,
  }) async {
    _backend = testBackend;
    _uidProviderForTesting = uidProvider;
    await reset();
  }

  /// Idempotently starts shared transaction + category listeners for [uid].
  void ensureListenersStarted(String uid) {
    if (uid.isEmpty) return;
    if (_activeUid != uid) {
      unawaited(_cancelSubscriptionsOnly());
      _listenEpoch++;
      _txnProcessSeq = 0;
      _activeUid = uid;
      _cachedTransactions = [];
      _lastRawTransactions = [];
      _hasLoadedTransactions = false;
      _notificationHashes.clear();
      _localPendingTxnIds.clear();
      _serverReportedPendingTxnIds = <String>{};
      _initialTxnCompleter = Completer<List<TransactionModel>>();
      _inFlightTxnLoad = null;

      _cachedCategories = [];
      _hasLoadedCategories = false;
      _initialCatCompleter = Completer<List<Category>>();
      _inFlightCatLoad = null;
    }

    if (_txnSub == null) {
      _initialTxnCompleter ??= Completer<List<TransactionModel>>();
      final targetUid = uid;
      final epoch = _listenEpoch;
      try {
        _txnSub = backend.watchTransactions(uid).listen(
          (snap) => _onTransactionSnapshot(snap, targetUid, epoch),
          onError: (Object e) {
            if (_activeUid != targetUid || _listenEpoch != epoch) return;
            debugPrint('⚠️ TransactionRepository txn stream error: $e');
            if (_initialTxnCompleter != null &&
                !_initialTxnCompleter!.isCompleted) {
              _initialTxnCompleter!.complete(_cachedTransactions);
            }
          },
        );
      } catch (e) {
        debugPrint('⚠️ TransactionRepository start txn listener error: $e');
        if (_initialTxnCompleter != null &&
            !_initialTxnCompleter!.isCompleted) {
          _initialTxnCompleter!.complete(const []);
        }
      }
    }

    if (_catSub == null) {
      _initialCatCompleter ??= Completer<List<Category>>();
      final targetUid = uid;
      final epoch = _listenEpoch;
      try {
        _catSub = backend.watchCategories(uid).listen(
          (snap) => _onCategorySnapshot(snap, targetUid, epoch),
          onError: (Object e) {
            if (_activeUid != targetUid || _listenEpoch != epoch) return;
            debugPrint('⚠️ TransactionRepository category stream error: $e');
            if (_initialCatCompleter != null &&
                !_initialCatCompleter!.isCompleted) {
              _initialCatCompleter!.complete(_cachedCategories);
            }
          },
        );
      } catch (e) {
        debugPrint('⚠️ TransactionRepository start cat listener error: $e');
        if (_initialCatCompleter != null &&
            !_initialCatCompleter!.isCompleted) {
          _initialCatCompleter!.complete(const []);
        }
      }
    }
  }

  static bool _transactionsDataEquals(
    List<TransactionModel> a,
    List<TransactionModel> b,
  ) {
    if (identical(a, b)) return true;
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      final x = a[i];
      final y = b[i];
      if (x.id != y.id ||
          x.amount != y.amount ||
          x.type != y.type ||
          x.date != y.date ||
          x.note != y.note ||
          x.category != y.category ||
          x.icon != y.icon ||
          x.autoDetected != y.autoDetected ||
          x.notificationSource != y.notificationSource ||
          x.notificationHash != y.notificationHash ||
          x.importBatchId != y.importBatchId) {
        return false;
      }
    }
    return true;
  }

  void _onTransactionSnapshot(
    RepoQuerySnapshot<TransactionModel> snap,
    String expectedUid,
    int epoch,
  ) {
    if (_activeUid != expectedUid || _listenEpoch != epoch) {
      // Drop late/in-flight emission from a previous account cleanly.
      return;
    }

    // Metadata-only snapshot fast path: update pending-write banner state ONLY;
    // skip deduplication, sorting, home widget IPC, and stream re-emission.
    final bool dataChanged;
    if (!_hasLoadedTransactions) {
      dataChanged = true;
    } else if (snap.hasDataChanges == false) {
      dataChanged = false;
    } else {
      dataChanged = !_transactionsDataEquals(_lastRawTransactions, snap.items);
    }

    if (!dataChanged) {
      _serverReportedPendingTxnIds = Set<String>.from(snap.pendingWriteIds);
      _localPendingTxnIds.removeWhere(
        (id) => !snap.pendingWriteIds.contains(id),
      );
      _syncPendingCountToStatusService(snap.hasPendingWrites);
      return;
    }

    final seq = ++_txnProcessSeq;
    lastSnapshotComputeCalls++;

    if (snap.items.length >= isolateOffloadThreshold) {
      lastIsolateOffloads++;
      unawaited(
        compute(_deduplicateAndSortTxns, snap.items).then((deduped) {
          if (_activeUid != expectedUid ||
              _listenEpoch != epoch ||
              _txnProcessSeq != seq) {
            return;
          }
          _applyComputedTransactionSnapshot(snap, deduped);
        }),
      );
      return;
    }

    final deduped = _deduplicateAndSortTxns(snap.items);
    _applyComputedTransactionSnapshot(snap, deduped);
  }

  void _applyComputedTransactionSnapshot(
    RepoQuerySnapshot<TransactionModel> snap,
    List<TransactionModel> deduped,
  ) {
    _lastRawTransactions = List<TransactionModel>.from(snap.items);
    _cachedTransactions = deduped;
    _hasLoadedTransactions = true;

    _notificationHashes.clear();
    for (final t in deduped) {
      final h = t.notificationHash;
      if (h != null && h.isNotEmpty) {
        _notificationHashes.add(h);
      }
    }

    _serverReportedPendingTxnIds = Set<String>.from(snap.pendingWriteIds);
    // Once server confirms (not pending anymore) remove from local optimistic set.
    _localPendingTxnIds.removeWhere(
      (id) =>
          !snap.pendingWriteIds.contains(id) &&
          deduped.any((t) => t.id == id),
    );
    _syncPendingCountToStatusService(snap.hasPendingWrites);

    if (_initialTxnCompleter != null && !_initialTxnCompleter!.isCompleted) {
      _initialTxnCompleter!.complete(cachedTransactions);
    }

    if (!isBatchImportActive) {
      WidgetService.updateFromTransactions(deduped);
    }

    if (!_txnController.isClosed) {
      lastSnapshotEmitCalls++;
      _txnController.add(cachedTransactions);
    }
  }

  void _onCategorySnapshot(
    RepoQuerySnapshot<Category> snap,
    String expectedUid,
    int epoch,
  ) {
    if (_activeUid != expectedUid || _listenEpoch != epoch) {
      return;
    }

    if (_hasLoadedCategories && snap.hasDataChanges == false) {
      SyncStatusService.instance.updateCategoryPending(snap.pendingWriteIds.length);
      return;
    }

    final sorted = List<Category>.from(snap.items)
      ..sort((a, b) => a.order.compareTo(b.order));
    for (final c in sorted) {
      AppColors.registerCategoryColor(c.name, c.color);
    }
    _cachedCategories = sorted;
    _hasLoadedCategories = true;

    SyncStatusService.instance.updateCategoryPending(snap.pendingWriteIds.length);

    if (_initialCatCompleter != null && !_initialCatCompleter!.isCompleted) {
      _initialCatCompleter!.complete(cachedCategories);
    }

    if (!_catController.isClosed) {
      _catController.add(cachedCategories);
    }
  }

  void _syncPendingCountToStatusService([bool snapshotHasPending = false]) {
    final combined = pendingTransactionIds.length;
    final effective =
        (combined == 0 && snapshotHasPending) ? 1 : combined;
    SyncStatusService.instance.updateTransactionPending(effective);
  }

  /// Broadcast stream of all transactions. Immediately emits cached list when
  /// warm so listeners don't stall waiting for a fresh network round trip.
  Stream<List<TransactionModel>> watchAllTransactions(String uid) async* {
    if (uid.isEmpty) {
      yield const [];
      return;
    }
    ensureListenersStarted(uid);
    if (_hasLoadedTransactions) {
      yield cachedTransactions;
    }
    yield* _txnController.stream;
  }

  /// Broadcast stream of categories filtered by [type] ('expense' or 'income').
  Stream<List<Category>> watchCategories(String uid, String type) async* {
    if (uid.isEmpty) {
      yield const [];
      return;
    }
    ensureListenersStarted(uid);
    if (_hasLoadedCategories) {
      yield _cachedCategories.where((c) => c.type == type).toList();
    }
    yield* _catController.stream.map(
      (all) => all.where((c) => c.type == type).toList(),
    );
  }

  /// Returns cached transactions immediately when available.
  /// When cold, awaits the single shared listener's initial emission (3s timeout)
  /// then local `Source.cache`, avoiding redundant server `.get()` calls.
  Future<List<TransactionModel>> getAllTransactions(
    String uid, {
    bool forceRefresh = false,
  }) async {
    if (uid.isEmpty) return [];
    ensureListenersStarted(uid);

    if (_hasLoadedTransactions) {
      if (forceRefresh && !_txnController.isClosed) {
        _txnController.add(cachedTransactions);
      }
      return cachedTransactions;
    }

    if (_inFlightTxnLoad != null) {
      return _inFlightTxnLoad!;
    }

    _inFlightTxnLoad = _loadInitialTransactions(uid).whenComplete(() {
      _inFlightTxnLoad = null;
    });
    return _inFlightTxnLoad!;
  }

  Future<List<TransactionModel>> _loadInitialTransactions(String uid) async {
    final epoch = _listenEpoch;
    try {
      final completer = _initialTxnCompleter;
      if (completer != null) {
        await completer.future.timeout(const Duration(seconds: 3));
        if (_activeUid != uid || _listenEpoch != epoch) return const [];
        if (_hasLoadedTransactions) return cachedTransactions;
      }
    } catch (_) {}

    if (_activeUid != uid || _listenEpoch != epoch) return const [];

    // Fallback to local SQLite persistence cache (0 server reads)
    try {
      final cached = await backend.getTransactions(uid, cacheOnly: true);
      if (_activeUid != uid || _listenEpoch != epoch) return const [];
      if (cached.isNotEmpty) {
        _setCachedTransactionsLocally(cached);
        return cachedTransactions;
      }
    } catch (_) {}

    if (_activeUid != uid || _listenEpoch != epoch) return const [];

    // Last resort: online fetch only if both listener and local cache yielded nothing
    if (NetworkHelper.isOnline.value) {
      try {
        final serverList = await backend
            .getTransactions(uid, cacheOnly: false)
            .timeout(const Duration(seconds: 5));
        if (_activeUid != uid || _listenEpoch != epoch) return const [];
        _setCachedTransactionsLocally(serverList);
        return cachedTransactions;
      } catch (_) {}
    }
    return (_activeUid == uid && _listenEpoch == epoch)
        ? cachedTransactions
        : const [];
  }

  void _setCachedTransactionsLocally(List<TransactionModel> list) {
    final deduped = _deduplicateAndSortTxns(list);
    _lastRawTransactions = List<TransactionModel>.from(list);
    _cachedTransactions = deduped;
    _hasLoadedTransactions = true;
    _notificationHashes.clear();
    for (final t in deduped) {
      if (t.notificationHash != null && t.notificationHash!.isNotEmpty) {
        _notificationHashes.add(t.notificationHash!);
      }
    }
    if (!isBatchImportActive) {
      WidgetService.updateFromTransactions(deduped);
    }
    if (!_txnController.isClosed) {
      lastSnapshotEmitCalls++;
      _txnController.add(cachedTransactions);
    }
  }

  /// Zero-read O(1) duplicate hash check against in-memory repository index.
  bool containsNotificationHash(String hash) {
    if (hash.isEmpty) return false;
    return _notificationHashes.contains(hash) ||
        _cachedTransactions.any((t) => t.id == 'auto_$hash');
  }

  /// Returns cached categories for [type] without per-screen server queries.
  Future<List<Category>> getCategories(String uid, String type) async {
    if (uid.isEmpty) return const [];
    ensureListenersStarted(uid);
    if (_hasLoadedCategories) {
      return _cachedCategories.where((c) => c.type == type).toList();
    }

    _inFlightCatLoad ??= _loadInitialCategories(uid).whenComplete(() {
      _inFlightCatLoad = null;
    });
    final all = await _inFlightCatLoad!;
    return all.where((c) => c.type == type).toList();
  }

  Future<List<Category>> _loadInitialCategories(String uid) async {
    try {
      final completer = _initialCatCompleter;
      if (completer != null) {
        await completer.future.timeout(const Duration(seconds: 3));
        if (_hasLoadedCategories) return cachedCategories;
      }
    } catch (_) {}

    try {
      final cached = await backend.getCategories(uid, cacheOnly: true);
      if (cached.isNotEmpty) {
        _cachedCategories = List<Category>.from(cached)
          ..sort((a, b) => a.order.compareTo(b.order));
        _hasLoadedCategories = true;
        if (!_catController.isClosed) {
          _catController.add(cachedCategories);
        }
        return cachedCategories;
      }
    } catch (_) {}

    if (NetworkHelper.isOnline.value) {
      try {
        final serverList = await backend
            .getCategories(uid, cacheOnly: false)
            .timeout(const Duration(seconds: 5));
        _cachedCategories = List<Category>.from(serverList)
          ..sort((a, b) => a.order.compareTo(b.order));
        _hasLoadedCategories = true;
        if (!_catController.isClosed) {
          _catController.add(cachedCategories);
        }
      } catch (_) {}
    }
    return cachedCategories;
  }

  /// Adds a single transaction optimistically with pre-assigned client ID.
  Future<String> addTransaction(
    String uid,
    TransactionModel transaction,
  ) async {
    ensureListenersStarted(uid);
    final docId = (transaction.id != null && transaction.id!.isNotEmpty)
        ? transaction.id!
        : (transaction.autoDetected &&
                transaction.notificationHash != null &&
                transaction.notificationHash!.isNotEmpty
            ? 'auto_${transaction.notificationHash}'
            : backend.newTransactionId(uid));

    final model = TransactionModel(
      id: docId,
      amount: transaction.amount,
      type: transaction.type,
      date: transaction.date,
      note: transaction.note,
      category: transaction.category,
      icon: transaction.icon,
      autoDetected: transaction.autoDetected,
      notificationSource: transaction.notificationSource,
      notificationHash: transaction.notificationHash,
      createdAt: transaction.createdAt ?? DateTime.now(),
      importBatchId: transaction.importBatchId,
    );

    final epoch = _listenEpoch;
    _insertOptimistic([model]);

    try {
      final status = await backend.upsertTransactionsBatch(uid, [model]);
      if (_activeUid != uid || _listenEpoch != epoch) return docId;
      if (status == FirestoreBatchWriteStatus.committedOnline) {
        _localPendingTxnIds.remove(docId);
        _syncPendingCountToStatusService();
      }
      return docId;
    } catch (_) {
      if (_activeUid == uid && _listenEpoch == epoch) {
        _rollbackOptimistic([model]);
      }
      rethrow;
    }
  }

  /// Batch-adds multiple transactions (e.g. native notification sync or CSV chunk)
  /// with zero duplicate Firestore queries. Uses deterministic IDs (`auto_<hash>`
  /// for notifications when not supplied) so retries are idempotent and safe.
  Future<({List<String> writtenIds, FirestoreBatchWriteStatus status})>
      addTransactionsBatch(
    String uid,
    List<TransactionModel> transactions,
  ) async {
    if (transactions.isEmpty) {
      return (
        writtenIds: const <String>[],
        status: FirestoreBatchWriteStatus.committedOnline,
      );
    }
    ensureListenersStarted(uid);
    final prepared = <TransactionModel>[];
    final ids = <String>[];
    for (final t in transactions) {
      final docId = (t.id != null && t.id!.isNotEmpty)
          ? t.id!
          : (t.autoDetected &&
                  t.notificationHash != null &&
                  t.notificationHash!.isNotEmpty
              ? 'auto_${t.notificationHash}'
              : backend.newTransactionId(uid));
      ids.add(docId);
      prepared.add(TransactionModel(
        id: docId,
        amount: t.amount,
        type: t.type,
        date: t.date,
        note: t.note,
        category: t.category,
        icon: t.icon,
        autoDetected: t.autoDetected,
        notificationSource: t.notificationSource,
        notificationHash: t.notificationHash,
        createdAt: t.createdAt ?? DateTime.now(),
        importBatchId: t.importBatchId,
      ));
    }

    _insertOptimistic(prepared);
    try {
      final status = await backend.upsertTransactionsBatch(uid, prepared);
      if (status == FirestoreBatchWriteStatus.committedOnline) {
        for (final id in ids) {
          _localPendingTxnIds.remove(id);
        }
        _syncPendingCountToStatusService();
      }
      return (writtenIds: ids, status: status);
    } catch (_) {
      _rollbackOptimistic(prepared);
      rethrow;
    }
  }

  void _rollbackOptimistic(List<TransactionModel> items) {
    final removeIds =
        items.map((t) => t.id).whereType<String>().where((s) => s.isNotEmpty).toSet();
    _cachedTransactions = _cachedTransactions
        .where((t) => t.id == null || !removeIds.contains(t.id))
        .toList();
    _notificationHashes.clear();
    for (final t in _cachedTransactions) {
      if (t.notificationHash != null && t.notificationHash!.isNotEmpty) {
        _notificationHashes.add(t.notificationHash!);
      }
    }
    _localPendingTxnIds.removeWhere(removeIds.contains);
    _syncPendingCountToStatusService();
    if (!_txnController.isClosed) {
      _txnController.add(cachedTransactions);
    }
  }

  void _insertOptimistic(List<TransactionModel> items) {
    final byId = <String, TransactionModel>{
      for (final t in _cachedTransactions)
        if (t.id != null) t.id!: t,
    };
    for (final t in items) {
      if (t.id != null) {
        byId[t.id!] = t;
        _localPendingTxnIds.add(t.id!);
      }
      if (t.notificationHash != null && t.notificationHash!.isNotEmpty) {
        _notificationHashes.add(t.notificationHash!);
      }
    }
    final next = byId.values.toList()..sort((a, b) => b.date.compareTo(a.date));
    _cachedTransactions = next;
    _hasLoadedTransactions = true;
    _syncPendingCountToStatusService();

    if (!isBatchImportActive) {
      WidgetService.updateFromTransactions(next);
    }
    if (!_txnController.isClosed) {
      _txnController.add(cachedTransactions);
    }
  }

  Future<void> updateTransaction(
    String uid,
    TransactionModel transaction,
  ) async {
    ensureListenersStarted(uid);
    final idx = _cachedTransactions.indexWhere((t) => t.id == transaction.id);
    if (idx != -1) {
      final copy = List<TransactionModel>.from(_cachedTransactions);
      copy[idx] = transaction;
      copy.sort((a, b) => b.date.compareTo(a.date));
      _cachedTransactions = copy;
    }
    if (transaction.id != null) {
      _localPendingTxnIds.add(transaction.id!);
      _syncPendingCountToStatusService();
    }
    if (!isBatchImportActive) {
      WidgetService.updateFromTransactions(_cachedTransactions);
    }
    if (!_txnController.isClosed) {
      _txnController.add(cachedTransactions);
    }

    final status = await backend.updateTransaction(uid, transaction);
    if (status == FirestoreBatchWriteStatus.committedOnline &&
        transaction.id != null) {
      _localPendingTxnIds.remove(transaction.id!);
      _syncPendingCountToStatusService();
    }
  }

  /// Updates fields by [id] and [updates] map on both cached model and Firestore.
  Future<void> updateTransactionMap(
    String uid,
    String id,
    Map<String, dynamic> updates,
  ) async {
    ensureListenersStarted(uid);
    final idx = _cachedTransactions.indexWhere((t) => t.id == id);
    TransactionModel? updatedModel;
    if (idx != -1) {
      final prev = _cachedTransactions[idx];
      final rawDate = updates['date'];
      final nextDate = rawDate is DateTime
          ? rawDate
          : (rawDate is Timestamp ? rawDate.toDate() : prev.date);
      updatedModel = TransactionModel(
        id: id,
        amount: (updates['amount'] as num?)?.toDouble() ?? prev.amount,
        type: updates['type'] as String? ?? prev.type,
        date: nextDate,
        note: updates.containsKey('note') ? updates['note'] as String? : prev.note,
        category: updates['category'] as String? ?? prev.category,
        icon: (updates['icon'] as num?)?.toInt() ?? prev.icon,
        autoDetected: updates['autoDetected'] as bool? ?? prev.autoDetected,
        notificationSource: updates['notificationSource'] as String? ?? prev.notificationSource,
        notificationHash: updates['notificationHash'] as String? ?? prev.notificationHash,
        createdAt: prev.createdAt,
        importBatchId: prev.importBatchId,
      );
      await updateTransaction(uid, updatedModel);
      return;
    }

    // Fallback when updating a doc not currently in memory cache
    final rawDate = updates['date'];
    final fallbackModel = TransactionModel(
      id: id,
      amount: (updates['amount'] as num?)?.toDouble() ?? 0.0,
      type: updates['type'] as String? ?? 'expense',
      date: rawDate is DateTime
          ? rawDate
          : (rawDate is Timestamp ? rawDate.toDate() : DateTime.now()),
      note: updates['note'] as String?,
      category: updates['category'] as String? ?? 'Other',
      icon: (updates['icon'] as num?)?.toInt() ?? 0xe237,
    );
    await backend.updateTransaction(uid, fallbackModel);
  }

  Future<void> deleteTransactionsBatch(String uid, List<String> docIds) async {
    if (docIds.isEmpty) return;
    ensureListenersStarted(uid);
    final toDelete = docIds.toSet();
    _cachedTransactions = _cachedTransactions
        .where((t) => t.id == null || !toDelete.contains(t.id))
        .toList();
    _notificationHashes.clear();
    for (final t in _cachedTransactions) {
      if (t.notificationHash != null && t.notificationHash!.isNotEmpty) {
        _notificationHashes.add(t.notificationHash!);
      }
    }
    _localPendingTxnIds.removeWhere(toDelete.contains);
    _syncPendingCountToStatusService();
    if (!isBatchImportActive) {
      WidgetService.updateFromTransactions(_cachedTransactions);
    }
    if (!_txnController.isClosed) {
      _txnController.add(cachedTransactions);
    }
    await backend.deleteTransactionsBatch(uid, docIds);
  }

  /// Adds or seeds categories through the shared repository cache + batch writer.
  Future<String> addCategory(String uid, Category category) async {
    ensureListenersStarted(uid);
    final id = category.id.isNotEmpty
        ? category.id
        : backend.newCategoryId(uid);
    final model = category.copyWith(id: id);
    _cachedCategories = [..._cachedCategories, model]
      ..sort((a, b) => a.order.compareTo(b.order));
    _hasLoadedCategories = true;
    if (!_catController.isClosed) {
      _catController.add(cachedCategories);
    }
    await backend.upsertCategoriesBatch(uid, [model]);
    return id;
  }

  Future<void> updateCategory(String uid, Category category) async {
    ensureListenersStarted(uid);
    final idx = _cachedCategories.indexWhere((c) => c.id == category.id);
    if (idx != -1) {
      final copy = List<Category>.from(_cachedCategories);
      copy[idx] = category;
      _cachedCategories = copy;
      if (!_catController.isClosed) {
        _catController.add(cachedCategories);
      }
    }
    await backend.upsertCategoriesBatch(uid, [category]);
  }

  Future<void> deleteCategory(String uid, String categoryId) async {
    ensureListenersStarted(uid);
    _cachedCategories =
        _cachedCategories.where((c) => c.id != categoryId).toList();
    if (!_catController.isClosed) {
      _catController.add(cachedCategories);
    }
    await backend.deleteCategoriesBatch(uid, [categoryId]);
  }

  /// Runs duplicate transaction cleanup AT MOST ONCE per user per install
  /// over the already-loaded in-memory repository list (0 extra Firestore reads).
  Future<int> cleanupDuplicateTransactionsOnce(
    String uid, {
    SharedPreferences? prefs,
  }) async {
    if (uid.isEmpty) return 0;
    prefs ??= await SharedPreferences.getInstance();
    final flagKey = 'cleanup_dups_done_$uid';
    if (prefs.getBool(flagKey) == true) {
      return 0;
    }

    final all = await getAllTransactions(uid);
    // Walk raw backend cache? The snapshot listener already kept all docs unless
    // deduped on emission; inspect backend cache/repo raw items when needed:
    final seenHashes = <String>{};
    final seenSignatures = <String>{};
    final duplicateIds = <String>[];

    // Check raw persisted/cache list once (0 server reads) so true duplicates in
    // Firestore are found even though in-memory cache deduplicates them!
    List<TransactionModel> raw = all;
    try {
      final cachedRaw = await backend.getTransactions(uid, cacheOnly: true);
      if (cachedRaw.length > all.length) {
        raw = cachedRaw;
      }
    } catch (_) {}

    for (final t in raw) {
      final id = t.id;
      if (id == null || id.isEmpty) continue;
      bool isDup = false;
      final hash = t.notificationHash;
      if (hash != null && hash.isNotEmpty) {
        if (!seenHashes.add(hash)) isDup = true;
      }
      final sig =
          '${t.amount.toStringAsFixed(2)}_${t.type}_${t.category}_${t.cleanNote ?? ""}_${t.date.year}-${t.date.month}-${t.date.day}_${t.date.hour}:${t.date.minute}';
      if (!seenSignatures.add(sig)) {
        isDup = true;
      }
      if (isDup) {
        duplicateIds.add(id);
      }
    }

    if (duplicateIds.isNotEmpty) {
      await deleteTransactionsBatch(uid, duplicateIds);
    }
    await prefs.setBool(flagKey, true);
    return duplicateIds.length;
  }

  /// Checks cached categories once per user per install (or when empty) and
  /// removes duplicate categories + seeds missing defaults in ONE batch.
  Future<void> ensureDefaultCategoriesAndDedupOnce(
    String uid,
    List<Category> Function(String type) defaultsProvider, {
    SharedPreferences? prefs,
  }) async {
    if (uid.isEmpty) return;
    prefs ??= await SharedPreferences.getInstance();
    final flagKey = 'categories_checked_v1_$uid';
    final alreadyChecked = prefs.getBool(flagKey) == true;

    // Await initial category load from shared listener/cache (0 server extra reads)
    await getCategories(uid, 'expense');
    if (alreadyChecked && _cachedCategories.isNotEmpty) {
      return;
    }

    final existing = List<Category>.from(_cachedCategories);
    final seen = <String>{};
    final duplicateIds = <String>[];
    final validCategories = <Category>[];

    for (final cat in existing) {
      final key = '${cat.type}_${cat.name.toLowerCase().trim()}';
      if (seen.add(key)) {
        validCategories.add(cat);
      } else if (cat.id.isNotEmpty) {
        duplicateIds.add(cat.id);
      }
    }

    final existingKeys = validCategories
        .map((c) => '${c.type}_${c.name.toLowerCase().trim()}')
        .toSet();

    final toSeed = <Category>[];
    for (final defaultCat in [
      ...defaultsProvider('expense'),
      ...defaultsProvider('income'),
    ]) {
      final key =
          '${defaultCat.type}_${defaultCat.name.toLowerCase().trim()}';
      if (!existingKeys.contains(key)) {
        final deterministicId =
            'default_${defaultCat.type}_${defaultCat.name.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_')}';
        toSeed.add(defaultCat.copyWith(id: deterministicId));
        existingKeys.add(key);
      }
    }

    if (duplicateIds.isNotEmpty) {
      await backend.deleteCategoriesBatch(uid, duplicateIds);
      _cachedCategories = validCategories;
    }
    if (toSeed.isNotEmpty) {
      _cachedCategories = [..._cachedCategories, ...toSeed]
        ..sort((a, b) => a.order.compareTo(b.order));
      await backend.upsertCategoriesBatch(uid, toSeed);
    }
    _hasLoadedCategories = true;
    if (!_catController.isClosed &&
        (duplicateIds.isNotEmpty || toSeed.isNotEmpty)) {
      _catController.add(cachedCategories);
    }
    await prefs.setBool(flagKey, true);
  }

  /// Waits up to [timeout] for all locally-queued writes to be acknowledged by server.
  /// Returns true if flushed cleanly; false if pending writes remain after timeout.
  Future<bool> waitForPendingWrites({
    Duration timeout = const Duration(seconds: 5),
  }) async {
    return backend.waitForPendingWrites(timeout: timeout);
  }

  Future<void> _cancelSubscriptionsOnly() async {
    final txnSub = _txnSub;
    final catSub = _catSub;
    _txnSub = null;
    _catSub = null;
    await txnSub?.cancel();
    await catSub?.cancel();
  }

  /// Clears active listeners and in-memory state on sign-out / account switch.
  /// NEVER clears SQLite persistence while writes may still be pending.
  Future<void> reset() async {
    _listenEpoch++;
    _txnProcessSeq = 0;
    await _cancelSubscriptionsOnly();
    _activeUid = null;
    _cachedTransactions = [];
    _lastRawTransactions = [];
    _hasLoadedTransactions = false;
    _notificationHashes.clear();
    _localPendingTxnIds.clear();
    _serverReportedPendingTxnIds = <String>{};
    _initialTxnCompleter = null;
    _inFlightTxnLoad = null;

    _cachedCategories = [];
    _hasLoadedCategories = false;
    _initialCatCompleter = null;
    _inFlightCatLoad = null;
    lastSnapshotComputeCalls = 0;
    lastSnapshotEmitCalls = 0;
    lastIsolateOffloads = 0;
    SyncStatusService.instance.reset();
  }

  String? resolveUid(String? fallbackUid) =>
      _uidProviderForTesting != null ? _uidProviderForTesting!() : fallbackUid;
}
