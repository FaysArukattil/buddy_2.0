import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart' hide Category;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/category.dart';
import '../models/transaction.dart';
import '../services/Network_services.dart';
import '../services/atomic_file_store.dart';
import '../services/import_limits_service.dart';
import '../services/sync_status_service.dart';
import '../services/widget_service.dart';
import '../utils/app_clock.dart';
import '../utils/colors.dart';

List<TransactionModel> _deduplicateAndSortTxns(List<TransactionModel> items) {
  final deduped = TransactionModel.deduplicate(items);
  deduped.sort((a, b) => b.date.compareTo(a.date));
  return deduped;
}

class _DateInterval {
  final DateTime start;
  final DateTime end;

  const _DateInterval(this.start, this.end);

  Map<String, dynamic> toJson() => {
        'startMs': start.millisecondsSinceEpoch,
        'endMs': end.millisecondsSinceEpoch,
      };

  static _DateInterval? fromJson(dynamic raw) {
    if (raw is! Map) return null;
    final startMs = (raw['startMs'] as num?)?.toInt();
    final endMs = (raw['endMs'] as num?)?.toInt();
    if (startMs == null || endMs == null || endMs <= startMs) return null;
    return _DateInterval(
      DateTime.fromMillisecondsSinceEpoch(startMs),
      DateTime.fromMillisecondsSinceEpoch(endMs),
    );
  }
}

List<_DateInterval> _mergeIntervals(List<_DateInterval> intervals) {
  if (intervals.isEmpty) return [];
  final sorted = intervals.where((r) => r.start.isBefore(r.end)).toList()
    ..sort((a, b) => a.start.compareTo(b.start));
  if (sorted.isEmpty) return [];
  final merged = <_DateInterval>[sorted.first];
  for (var i = 1; i < sorted.length; i++) {
    final prev = merged.last;
    final cur = sorted[i];
    if (!cur.start.isAfter(prev.end)) {
      final newEnd = cur.end.isAfter(prev.end) ? cur.end : prev.end;
      merged[merged.length - 1] = _DateInterval(prev.start, newEnd);
    } else {
      merged.add(cur);
    }
  }
  return merged;
}

List<_DateInterval> _uncoveredGaps(
  List<_DateInterval> covered,
  DateTime start,
  DateTime end,
) {
  if (!start.isBefore(end)) return const [];
  var cursor = start;
  final gaps = <_DateInterval>[];
  for (final range in covered) {
    if (!range.end.isAfter(cursor)) continue;
    if (!range.start.isBefore(end)) break;
    if (cursor.isBefore(range.start)) {
      gaps.add(_DateInterval(cursor, range.start));
    }
    cursor = range.end.isAfter(end) ? end : range.end;
    if (!cursor.isBefore(end)) break;
  }
  if (cursor.isBefore(end)) {
    gaps.add(_DateInterval(cursor, end));
  }
  return gaps;
}

class _DocTotal {
  final String type;
  final double amount;

  const _DocTotal(this.type, this.amount);
}

class _UnackedOp {
  final String kind; // 'upsert' or 'delete'
  final String type;
  final double amount;

  const _UnackedOp({
    required this.kind,
    required this.type,
    required this.amount,
  });

  Map<String, dynamic> toJson() => {
        'kind': kind,
        'type': type,
        'amount': amount,
      };

  static _UnackedOp? fromJson(dynamic raw) {
    if (raw is! Map) return null;
    final kind = raw['kind'] as String?;
    final type = raw['type'] as String?;
    final amount = (raw['amount'] as num?)?.toDouble();
    if (kind == null || type == null || amount == null) return null;
    return _UnackedOp(kind: kind, type: type, amount: amount);
  }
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

/// Server-computed or delta-adjusted lifetime income/expense totals + counts.
@immutable
class LifetimeSummary {
  final double totalIncome;
  final double totalExpense;
  final int incomeCount;
  final int expenseCount;
  final DateTime fetchedAt;
  final bool isFromAggregate;

  const LifetimeSummary({
    required this.totalIncome,
    required this.totalExpense,
    required this.incomeCount,
    required this.expenseCount,
    required this.fetchedAt,
    this.isFromAggregate = true,
  });

  double get balance => totalIncome - totalExpense;
  int get totalCount => incomeCount + expenseCount;

  Map<String, dynamic> toJson() => {
        'totalIncome': totalIncome,
        'totalExpense': totalExpense,
        'incomeCount': incomeCount,
        'expenseCount': expenseCount,
        'fetchedAtMs': fetchedAt.millisecondsSinceEpoch,
        'isFromAggregate': isFromAggregate,
      };

  factory LifetimeSummary.fromJson(Map<String, dynamic> json) =>
      LifetimeSummary(
        totalIncome: (json['totalIncome'] as num?)?.toDouble() ?? 0.0,
        totalExpense: (json['totalExpense'] as num?)?.toDouble() ?? 0.0,
        incomeCount: (json['incomeCount'] as num?)?.toInt() ?? 0,
        expenseCount: (json['expenseCount'] as num?)?.toInt() ?? 0,
        fetchedAt: DateTime.fromMillisecondsSinceEpoch(
          (json['fetchedAtMs'] as num?)?.toInt() ?? 0,
        ),
        isFromAggregate: json['isFromAggregate'] as bool? ?? true,
      );
}

/// Abstract Firestore backend for transactions and categories.
/// Default implementation talks to Cloud Firestore; tests inject a counting fake.
abstract class TransactionDataBackend {
  Stream<RepoQuerySnapshot<TransactionModel>> watchTransactions(
    String uid, {
    DateTime? windowStart,
  });
  Future<List<TransactionModel>> getTransactions(
    String uid, {
    bool cacheOnly = false,
    DateTime? startInclusive,
    DateTime? endExclusive,
    int? limit,
  });
  Future<TransactionModel?> getTransactionById(String uid, String docId);
  Future<TransactionModel?> findTransactionByNotificationHash(
    String uid,
    String hash,
  );
  Future<LifetimeSummary> aggregateIncomeExpense(String uid);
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
  Stream<RepoQuerySnapshot<TransactionModel>> watchTransactions(
    String uid, {
    DateTime? windowStart,
  }) {
    bool isFirst = true;
    Query<Map<String, dynamic>> query = _txnCol(uid);
    if (windowStart != null) {
      query = query.where(
        'date',
        isGreaterThanOrEqualTo: Timestamp.fromDate(windowStart),
      );
    }
    return query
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
    DateTime? startInclusive,
    DateTime? endExclusive,
    int? limit,
  }) async {
    Query<Map<String, dynamic>> query = _txnCol(uid);
    if (startInclusive != null) {
      query = query.where(
        'date',
        isGreaterThanOrEqualTo: Timestamp.fromDate(startInclusive),
      );
    }
    if (endExclusive != null) {
      query = query.where(
        'date',
        isLessThan: Timestamp.fromDate(endExclusive),
      );
    }
    query = query.orderBy('date', descending: true);
    if (limit != null && limit > 0) {
      query = query.limit(limit);
    }
    final snap = await query.get(
      GetOptions(source: cacheOnly ? Source.cache : Source.serverAndCache),
    );
    return snap.docs.map(TransactionModel.fromFirestore).toList();
  }

  @override
  Future<TransactionModel?> getTransactionById(String uid, String docId) async {
    if (docId.isEmpty) return null;
    final snap = await _txnCol(uid)
        .doc(docId)
        .get(const GetOptions(source: Source.serverAndCache));
    if (!snap.exists || snap.data() == null) return null;
    return TransactionModel.fromFirestore(snap);
  }

  @override
  Future<TransactionModel?> findTransactionByNotificationHash(
    String uid,
    String hash,
  ) async {
    if (hash.isEmpty) return null;
    final snap = await _txnCol(uid)
        .where('notificationHash', isEqualTo: hash)
        .limit(1)
        .get(const GetOptions(source: Source.serverAndCache));
    if (snap.docs.isEmpty) return null;
    return TransactionModel.fromFirestore(snap.docs.first);
  }

  @override
  Future<LifetimeSummary> aggregateIncomeExpense(String uid) async {
    final now = AppClock.now();
    final incFuture = _txnCol(uid)
        .where('type', isEqualTo: 'income')
        .aggregate(sum('amount'), count())
        .get(source: AggregateSource.server);
    final expFuture = _txnCol(uid)
        .where('type', isEqualTo: 'expense')
        .aggregate(sum('amount'), count())
        .get(source: AggregateSource.server);
    final results = await Future.wait([incFuture, expFuture]);
    return LifetimeSummary(
      totalIncome: results[0].getSum('amount') ?? 0.0,
      totalExpense: results[1].getSum('amount') ?? 0.0,
      incomeCount: results[0].count ?? 0,
      expenseCount: results[1].count ?? 0,
      fetchedAt: now,
      isFromAggregate: true,
    );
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
  int _txnListenerGen = 0;
  int _txnProcessSeq = 0;
  String? Function()? _uidProviderForTesting;

  StreamSubscription<RepoQuerySnapshot<TransactionModel>>? _txnSub;
  StreamSubscription<RepoQuerySnapshot<Category>>? _catSub;
  VoidCallback? _windowConfigListener;

  bool _windowedEnabled = ImportLimitsConfig.defaultWindowedListenerEnabled;
  int _windowDays = ImportLimitsConfig.defaultWindowDays;
  DateTime? _windowStart;

  List<TransactionModel> _windowTransactions = [];
  final Map<String, TransactionModel> _olderTransactions = {};
  List<_DateInterval> _loadedRanges = [];
  bool _hasLoadedCompleteHistory = false;
  bool _hasReceivedFirstWindowSnapshot = false;
  Future<void>? _persistedCacheLoadFuture;
  String? _persistedCacheLoadedUid;

  List<TransactionModel> _cachedTransactions = [];
  List<TransactionModel> _lastRawTransactions = [];
  bool _hasLoadedTransactions = false;
  final Set<String> _notificationHashes = <String>{};
  final List<String> _negativeNotificationHashesOrder = <String>[];
  final Set<String> _negativeNotificationHashes = <String>{};
  static const int _maxNegativeHashCache = 500;

  final Set<String> _localPendingTxnIds = <String>{};
  Set<String> _serverReportedPendingTxnIds = <String>{};
  final Set<String> _locallyCreatedIds = <String>{};
  final Set<String> _locallyDeletedIds = <String>{};
  final Set<String> _locallyMovedOutIds = <String>{};

  // Lifetime aggregate state & deterministic per-doc accounting for delta updates
  static const Duration lifetimeSummaryTtl = Duration(minutes: 15);
  LifetimeSummary? _lifetimeSummary;
  bool _lifetimeDirty = false;
  Future<LifetimeSummary>? _inFlightLifetimeLoad;
  final Map<String, _DocTotal> _accountedDocTotals = {};
  final Map<String, _UnackedOp> _unackedLocalOps = {};
  final Map<String, Future<void>> _inFlightRangeLoads = {};
  Future<List<TransactionModel>>? _inFlightFullHistoryLoad;
  final Set<Future<void>> _activePersists = {};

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
  final StreamController<LifetimeSummary?> _lifetimeController =
      StreamController<LifetimeSummary?>.broadcast();

  static DateTime computeWindowStart(DateTime now, int windowDays) {
    final clamped = windowDays.clamp(
      ImportLimitsConfig.minWindowDays,
      ImportLimitsConfig.maxWindowDays,
    );
    // Calendar-day arithmetic guarantees exact local midnight (00:00:00) even across DST.
    return DateTime(now.year, now.month, now.day - clamped);
  }

  static String _safeUidSegment(String uid) =>
      uid.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');

  static String _olderCachePathFor(String uid) =>
      'txn_cache/${_safeUidSegment(uid)}_older_transactions.json';

  static String _lifetimeCachePathFor(String uid) =>
      'txn_cache/${_safeUidSegment(uid)}_lifetime_summary.json';

  bool get isWindowedMode => _windowedEnabled;
  int get windowDays => _windowDays;
  DateTime? get windowStart => _windowedEnabled ? _windowStart : null;
  bool get hasLoadedCompleteHistory =>
      !_windowedEnabled ? _hasLoadedTransactions : _hasLoadedCompleteHistory;
  LifetimeSummary? get cachedLifetimeSummary => _lifetimeSummary;
  Stream<LifetimeSummary?> get lifetimeSummaryStream =>
      _lifetimeController.stream;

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

  void _attachWindowConfigListener() {
    if (_windowConfigListener != null) return;
    _windowConfigListener = () {
      final next = ImportLimitsService.instance.windowConfigNotifier.value;
      updateWindowConfig(enabled: next.enabled, windowDays: next.windowDays);
    };
    ImportLimitsService.instance.windowConfigNotifier
        .addListener(_windowConfigListener!);
  }

  /// Syncs repository window config immediately from [ImportLimitsService.instance.config].
  void syncWindowConfigFromLimits() {
    _attachWindowConfigListener();
    final cfg = ImportLimitsService.instance.config;
    updateWindowConfig(
      enabled: cfg.windowedListenerEnabled,
      windowDays: cfg.windowDays,
    );
  }

  /// Dynamically enables/disables or resizes the windowed listener without app restart
  /// or Firestore migrations.
  void updateWindowConfig({
    required bool enabled,
    required int windowDays,
  }) {
    final clampedDays = windowDays.clamp(
      ImportLimitsConfig.minWindowDays,
      ImportLimitsConfig.maxWindowDays,
    );
    final changed =
        _windowedEnabled != enabled || _windowDays != clampedDays;
    final wasEnabled = _windowedEnabled;
    final oldStart = _windowStart;

    _windowedEnabled = enabled;
    _windowDays = clampedDays;
    _windowStart =
        enabled ? computeWindowStart(AppClock.now(), clampedDays) : null;

    if (!changed) return;

    final uid = _activeUid;
    if (uid == null || uid.isEmpty) return;

    final epoch = _listenEpoch;
    _txnListenerGen++;
    final prevSub = _txnSub;
    _txnSub = null;
    if (prevSub != null) {
      unawaited(prevSub.cancel());
    }

    if (!wasEnabled && enabled) {
      // Transition Full -> Windowed: preserve in-memory full history in older cache!
      if (_hasLoadedTransactions) {
        final ws = _windowStart!;
        final inside = <TransactionModel>[];
        for (final t in _cachedTransactions) {
          if (!t.date.isBefore(ws)) {
            inside.add(t);
          } else if (t.id != null && t.id!.isNotEmpty) {
            _olderTransactions[t.id!] = t;
          }
        }
        _windowTransactions = inside;
        _hasLoadedCompleteHistory = true;
        _loadedRanges = _mergeIntervals([
          ..._loadedRanges,
          _DateInterval(DateTime(1970, 1, 1), ws),
        ]);
        _lifetimeSummary ??= _synthesizeSummaryFromList(
          _cachedTransactions,
          isFromAggregate: false,
        );
      }
      _hasReceivedFirstWindowSnapshot = false;
    } else if (wasEnabled && !enabled) {
      // Transition Windowed -> Full: clear window restriction and keep current items visible until full emission
      _hasLoadedCompleteHistory = false;
      _hasReceivedFirstWindowSnapshot = false;
    } else if (wasEnabled && enabled && oldStart != null && _windowStart != null) {
      // Window size changed while staying windowed
      if (_windowStart!.isAfter(oldStart) && _hasLoadedTransactions) {
        // Window shrank: any old window items in [oldStart, _windowStart) are already known
        for (final t in _windowTransactions) {
          if (t.date.isBefore(_windowStart!) &&
              t.id != null &&
              t.id!.isNotEmpty) {
            _olderTransactions[t.id!] = t;
          }
        }
        _windowTransactions = _windowTransactions
            .where((t) => !t.date.isBefore(_windowStart!))
            .toList();
        _loadedRanges = _mergeIntervals([
          ..._loadedRanges,
          _DateInterval(oldStart, _windowStart!),
        ]);
      }
      _hasReceivedFirstWindowSnapshot = false;
    }

    _hasLoadedTransactions = false;
    _initialTxnCompleter = Completer<List<TransactionModel>>();
    _inFlightTxnLoad = null;
    _startTxnListener(uid, epoch);
  }

  /// Idempotently starts shared transaction + category listeners for [uid].
  void ensureListenersStarted(String uid) {
    if (uid.isEmpty) return;
    _attachWindowConfigListener();
    final cfg = ImportLimitsService.instance.config;
    _windowedEnabled = cfg.windowedListenerEnabled;
    _windowDays = cfg.windowDays;
    _windowStart = _windowedEnabled
        ? computeWindowStart(AppClock.now(), _windowDays)
        : null;

    if (_activeUid != uid) {
      unawaited(_cancelSubscriptionsOnly());
      _listenEpoch++;
      _txnListenerGen++;
      _txnProcessSeq = 0;
      _activeUid = uid;
      _windowTransactions = [];
      _olderTransactions.clear();
      _loadedRanges = [];
      _hasLoadedCompleteHistory = false;
      _hasReceivedFirstWindowSnapshot = false;
      _persistedCacheLoadedUid = null;
      _persistedCacheLoadFuture = null;
      _cachedTransactions = [];
      _lastRawTransactions = [];
      _hasLoadedTransactions = false;
      _notificationHashes.clear();
      _negativeNotificationHashes.clear();
      _negativeNotificationHashesOrder.clear();
      _localPendingTxnIds.clear();
      _serverReportedPendingTxnIds = <String>{};
      _locallyCreatedIds.clear();
      _locallyDeletedIds.clear();
      _locallyMovedOutIds.clear();
      _lifetimeSummary = null;
      _lifetimeDirty = false;
      _inFlightLifetimeLoad = null;
      _accountedDocTotals.clear();
      _unackedLocalOps.clear();
      _inFlightRangeLoads.clear();
      _inFlightFullHistoryLoad = null;
      _initialTxnCompleter = Completer<List<TransactionModel>>();
      _inFlightTxnLoad = null;

      _cachedCategories = [];
      _hasLoadedCategories = false;
      _initialCatCompleter = Completer<List<Category>>();
      _inFlightCatLoad = null;

      if (_windowedEnabled) {
        unawaited(_ensurePersistedCachesLoaded(uid));
      }
    }

    if (_txnSub == null) {
      _startTxnListener(uid, _listenEpoch);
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

  void _startTxnListener(String uid, int epoch) {
    _initialTxnCompleter ??= Completer<List<TransactionModel>>();
    final gen = ++_txnListenerGen;
    final effectiveWindowStart = _windowedEnabled ? _windowStart : null;
    try {
      _txnSub = backend
          .watchTransactions(uid, windowStart: effectiveWindowStart)
          .listen(
        (snap) => _onTransactionSnapshot(snap, uid, epoch, gen),
        onError: (Object e) {
          if (_activeUid != uid ||
              _listenEpoch != epoch ||
              _txnListenerGen != gen) {
            return;
          }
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
    int epoch, [
    int? listenerGen,
  ]) {
    if (_activeUid != expectedUid ||
        _listenEpoch != epoch ||
        (listenerGen != null && _txnListenerGen != listenerGen)) {
      // Drop late/in-flight emission from a previous account or replaced listener cleanly.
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
      _reconcileConfirmedPendingOps(expectedUid, snap.pendingWriteIds);
      _syncPendingCountToStatusService(snap.hasPendingWrites);
      return;
    }

    final seq = ++_txnProcessSeq;
    final gen = listenerGen ?? _txnListenerGen;
    lastSnapshotComputeCalls++;

    if (snap.items.length >= isolateOffloadThreshold) {
      lastIsolateOffloads++;
      unawaited(
        compute(_deduplicateAndSortTxns, snap.items).then((deduped) {
          if (_activeUid != expectedUid ||
              _listenEpoch != epoch ||
              _txnListenerGen != gen ||
              _txnProcessSeq != seq) {
            return;
          }
          _applyComputedTransactionSnapshot(snap, deduped, expectedUid, epoch);
        }),
      );
      return;
    }

    final deduped = _deduplicateAndSortTxns(snap.items);
    _applyComputedTransactionSnapshot(snap, deduped, expectedUid, epoch);
  }

  void _reconcileConfirmedPendingOps(String uid, Set<String> pendingIds) {
    if (_unackedLocalOps.isEmpty) return;
    final toRemove = <String>[];
    for (final id in _unackedLocalOps.keys) {
      if (!pendingIds.contains(id) && !_localPendingTxnIds.contains(id)) {
        toRemove.add(id);
      }
    }
    if (toRemove.isNotEmpty) {
      for (final id in toRemove) {
        _unackedLocalOps.remove(id);
      }
      unawaited(_persistLifetimeSummaryForUid(uid));
    }
  }

  void _applyComputedTransactionSnapshot(
    RepoQuerySnapshot<TransactionModel> snap,
    List<TransactionModel> deduped,
    String expectedUid,
    int epoch,
  ) {
    if (_activeUid != expectedUid || _listenEpoch != epoch) return;

    final prevWindowById = <String, TransactionModel>{
      for (final t in _windowTransactions)
        if (t.id != null && t.id!.isNotEmpty) t.id!: t,
    };

    // Suppress items that have an in-flight local delete so stale snapshots never resurrect them.
    final filteredWindow = deduped
        .where((t) => t.id == null || !_locallyDeletedIds.contains(t.id))
        .toList();

    _lastRawTransactions = List<TransactionModel>.from(snap.items);
    _windowTransactions = filteredWindow;

    // Live window docs supersede any older-cache copy (e.g., if a txn moved into the window).
    for (final t in filteredWindow) {
      if (t.id != null) {
        _olderTransactions.remove(t.id!);
      }
    }

    if (_windowedEnabled) {
      _reconcileWindowDeltaWithLifetime(
        expectedUid,
        epoch,
        prevWindowById,
        filteredWindow,
        snap.pendingWriteIds,
      );
    }

    _rebuildMergedCacheAndHashes();
    _hasLoadedTransactions = true;

    _serverReportedPendingTxnIds = Set<String>.from(snap.pendingWriteIds);
    // Once server confirms (not pending anymore) remove from local optimistic sets.
    final confirmedIds = <String>[];
    _localPendingTxnIds.removeWhere((id) {
      final confirmed =
          !snap.pendingWriteIds.contains(id) &&
          filteredWindow.any((t) => t.id == id);
      if (confirmed) confirmedIds.add(id);
      return confirmed;
    });
    for (final id in confirmedIds) {
      _locallyCreatedIds.remove(id);
    }
    _reconcileConfirmedPendingOps(expectedUid, snap.pendingWriteIds);
    _syncPendingCountToStatusService(snap.hasPendingWrites);

    if (_initialTxnCompleter != null && !_initialTxnCompleter!.isCompleted) {
      _initialTxnCompleter!.complete(cachedTransactions);
    }

    if (!isBatchImportActive) {
      WidgetService.updateFromTransactions(_cachedTransactions);
    }

    if (!_txnController.isClosed) {
      lastSnapshotEmitCalls++;
      _txnController.add(cachedTransactions);
    }
  }

  void _reconcileWindowDeltaWithLifetime(
    String uid,
    int epoch,
    Map<String, TransactionModel> prevWindowById,
    List<TransactionModel> newWindowList,
    Set<String> pendingIds,
  ) {
    final isFirstWindowEmission = !_hasReceivedFirstWindowSnapshot;
    _hasReceivedFirstWindowSnapshot = true;

    final newWindowById = <String, TransactionModel>{
      for (final t in newWindowList)
        if (t.id != null && t.id!.isNotEmpty) t.id!: t,
    };

    if (_lifetimeSummary == null) {
      // No aggregate snapshot active yet; still seed known window docs if non-pending.
      for (final t in newWindowList) {
        final id = t.id;
        if (id != null &&
            id.isNotEmpty &&
            !_accountedDocTotals.containsKey(id)) {
          _accountedDocTotals[id] = _DocTotal(t.type, t.amount);
        }
      }
      return;
    }

    var summaryChanged = false;
    var needsAggregateRefresh = false;
    final aggFetchedAt = _lifetimeSummary!.fetchedAt;

    if (isFirstWindowEmission) {
      // Initial window load reflects server baseline already included in AggregateQuery;
      // only ensure docs not yet tracked get registered without altering totals.
      for (final t in newWindowList) {
        final id = t.id;
        if (id == null || id.isEmpty) continue;
        final existing = _accountedDocTotals[id];
        if (existing == null) {
          _accountedDocTotals[id] = _DocTotal(t.type, t.amount);
        } else if (!pendingIds.contains(id) &&
            (existing.type != t.type || existing.amount != t.amount)) {
          _applyDocDeltaToLifetime(existing, _DocTotal(t.type, t.amount));
          _accountedDocTotals[id] = _DocTotal(t.type, t.amount);
          summaryChanged = true;
        }
      }
      if (summaryChanged) {
        _emitAndPersistLifetimeSummary(uid);
      }
      return;
    }

    // Subsequent emissions: diff against _accountedDocTotals & prevWindowById
    for (final t in newWindowList) {
      final id = t.id;
      if (id == null || id.isEmpty) continue;
      final existing = _accountedDocTotals[id];
      final next = _DocTotal(t.type, t.amount);
      if (existing != null) {
        if (existing.type != next.type || existing.amount != next.amount) {
          _applyDocDeltaToLifetime(existing, next);
          _accountedDocTotals[id] = next;
          summaryChanged = true;
        }
      } else {
        // Newly observed doc in window: distinguish brand-new remote create vs old doc moved into window.
        final createdAt = t.createdAt;
        final createdAfterAgg = createdAt != null &&
            !createdAt.isBefore(aggFetchedAt.subtract(const Duration(seconds: 10)));
        if (_locallyCreatedIds.contains(id) || createdAfterAgg) {
          _applyDocDeltaToLifetime(null, next);
          _accountedDocTotals[id] = next;
          summaryChanged = true;
        } else {
          // Ambiguous (old createdAt or null createdAt — may already be counted in server aggregate)
          _accountedDocTotals[id] = next;
          needsAggregateRefresh = true;
        }
      }
    }

    // Check docs removed from window listener
    for (final entry in prevWindowById.entries) {
      final id = entry.key;
      if (newWindowById.containsKey(id)) continue;
      if (_locallyDeletedIds.remove(id)) continue;
      if (_locallyMovedOutIds.remove(id)) continue;

      // Unexpected removal from window (Device 2 either deleted it or moved date < windowStart).
      unawaited(_handleUnexpectedWindowRemoval(uid, epoch, id, entry.value));
    }

    if (needsAggregateRefresh) {
      _lifetimeDirty = true;
      if (NetworkHelper.isOnline.value) {
        unawaited(getLifetimeSummary(uid, forceRefresh: true));
      }
    } else if (summaryChanged) {
      _emitAndPersistLifetimeSummary(uid);
    }
  }

  Future<void> _handleUnexpectedWindowRemoval(
    String uid,
    int epoch,
    String docId,
    TransactionModel prevModel,
  ) async {
    try {
      final fetched = await backend.getTransactionById(uid, docId);
      if (_activeUid != uid || _listenEpoch != epoch) return;

      final prevTotal =
          _accountedDocTotals[docId] ?? _DocTotal(prevModel.type, prevModel.amount);
      if (fetched == null) {
        // Remote Device 2 deleted this doc
        if (_lifetimeSummary != null) {
          _applyDocDeltaToLifetime(prevTotal, null);
          _accountedDocTotals.remove(docId);
          _olderTransactions.remove(docId);
          _emitAndPersistLifetimeSummary(uid);
        }
      } else {
        // Remote Device 2 edited date outside the window (still exists on server!)
        final nextTotal = _DocTotal(fetched.type, fetched.amount);
        if (_lifetimeSummary != null &&
            (prevTotal.type != nextTotal.type ||
                prevTotal.amount != nextTotal.amount)) {
          _applyDocDeltaToLifetime(prevTotal, nextTotal);
          _emitAndPersistLifetimeSummary(uid);
        }
        _accountedDocTotals[docId] = nextTotal;
        _olderTransactions[docId] = fetched;
        _rebuildMergedCacheAndHashes();
        unawaited(_persistOlderCacheForUid(uid));
        if (!_txnController.isClosed) {
          _txnController.add(cachedTransactions);
        }
      }
    } catch (e) {
      debugPrint('⚠️ _handleUnexpectedWindowRemoval fallback: $e');
      _lifetimeDirty = true;
    }
  }

  void _applyDocDeltaToLifetime(_DocTotal? prev, _DocTotal? next) {
    final current = _lifetimeSummary;
    if (current == null) return;
    var inc = current.totalIncome;
    var exp = current.totalExpense;
    var incCount = current.incomeCount;
    var expCount = current.expenseCount;

    if (prev != null) {
      if (prev.type == 'income') {
        inc -= prev.amount;
        incCount -= 1;
      } else {
        exp -= prev.amount;
        expCount -= 1;
      }
    }
    if (next != null) {
      if (next.type == 'income') {
        inc += next.amount;
        incCount += 1;
      } else {
        exp += next.amount;
        expCount += 1;
      }
    }
    _lifetimeSummary = LifetimeSummary(
      totalIncome: inc < 0 && inc > -1e-6 ? 0.0 : inc,
      totalExpense: exp < 0 && exp > -1e-6 ? 0.0 : exp,
      incomeCount: incCount < 0 ? 0 : incCount,
      expenseCount: expCount < 0 ? 0 : expCount,
      fetchedAt: current.fetchedAt,
      isFromAggregate: current.isFromAggregate,
    );
  }

  void _emitAndPersistLifetimeSummary(String uid) {
    if (!_lifetimeController.isClosed) {
      _lifetimeController.add(_lifetimeSummary);
    }
    unawaited(_persistLifetimeSummaryForUid(uid));
  }

  void _rebuildMergedCacheAndHashes() {
    final combined = _windowedEnabled
        ? <TransactionModel>[..._windowTransactions, ..._olderTransactions.values]
        : List<TransactionModel>.from(_windowTransactions);
    final deduped = _deduplicateAndSortTxns(
      combined
          .where((t) => t.id == null || !_locallyDeletedIds.contains(t.id))
          .toList(),
    );
    _cachedTransactions = deduped;
    _notificationHashes.clear();
    for (final t in deduped) {
      final h = t.notificationHash;
      if (h != null && h.isNotEmpty) {
        _notificationHashes.add(h);
      }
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
    final windowFilterStart = _windowedEnabled ? _windowStart : null;
    if (_windowedEnabled) {
      await _ensurePersistedCachesLoaded(uid);
      if (_activeUid != uid || _listenEpoch != epoch) return const [];
    }

    try {
      final completer = _initialTxnCompleter;
      if (completer != null) {
        await completer.future.timeout(const Duration(seconds: 3));
        if (_activeUid != uid || _listenEpoch != epoch) return const [];
        if (_hasLoadedTransactions) return cachedTransactions;
      }
    } catch (_) {}

    if (_activeUid != uid || _listenEpoch != epoch) return const [];

    // Fallback to local SQLite persistence cache (0 server reads, bounded by windowStart when windowed)
    try {
      final cached = await backend.getTransactions(
        uid,
        cacheOnly: true,
        startInclusive: windowFilterStart,
      );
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
            .getTransactions(
              uid,
              cacheOnly: false,
              startInclusive: windowFilterStart,
            )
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
    _windowTransactions = deduped
        .where((t) => t.id == null || !_locallyDeletedIds.contains(t.id))
        .toList();
    _rebuildMergedCacheAndHashes();
    _hasLoadedTransactions = true;
    if (!isBatchImportActive) {
      WidgetService.updateFromTransactions(_cachedTransactions);
    }
    if (!_txnController.isClosed) {
      lastSnapshotEmitCalls++;
      _txnController.add(cachedTransactions);
    }
  }

  /// Loads per-UID atomic older-page cache and lifetime aggregate cache from disk once per UID.
  Future<void> _ensurePersistedCachesLoaded(String uid) {
    if (uid.isEmpty) return Future.value();
    if (_persistedCacheLoadedUid == uid && _persistedCacheLoadFuture != null) {
      return _persistedCacheLoadFuture!;
    }
    if (_persistedCacheLoadedUid == uid) return Future.value();

    final epoch = _listenEpoch;
    final future = () async {
      final olderMap = await AtomicFileStore.readJsonMap(_olderCachePathFor(uid));
      if (_activeUid != uid || _listenEpoch != epoch) return;
      if (olderMap != null && olderMap['uid'] == uid) {
        final rawTxns = olderMap['transactions'];
        if (rawTxns is List) {
          for (final entry in rawTxns) {
            if (entry is Map) {
              final model = TransactionModel.fromCacheJson(
                Map<String, dynamic>.from(entry),
              );
              final id = model.id;
              if (id != null && id.isNotEmpty) {
                _olderTransactions.putIfAbsent(id, () => model);
              }
            }
          }
        }
        final rawRanges = olderMap['loadedRanges'];
        if (rawRanges is List) {
          final parsed = rawRanges
              .map(_DateInterval.fromJson)
              .whereType<_DateInterval>()
              .toList();
          _loadedRanges = _mergeIntervals([..._loadedRanges, ...parsed]);
        }
        if (olderMap['hasCompleteHistory'] == true) {
          _hasLoadedCompleteHistory = true;
        }
      }

      final lifeMap = await AtomicFileStore.readJsonMap(_lifetimeCachePathFor(uid));
      if (_activeUid != uid || _listenEpoch != epoch) return;
      if (lifeMap != null && lifeMap['uid'] == uid) {
        final rawSummary = lifeMap['summary'];
        if (_lifetimeSummary == null && rawSummary is Map) {
          _lifetimeSummary = LifetimeSummary.fromJson(
            Map<String, dynamic>.from(rawSummary),
          );
        }
        final rawOps = lifeMap['unackedOps'];
        if (rawOps is Map) {
          for (final e in rawOps.entries) {
            final op = _UnackedOp.fromJson(e.value);
            if (op == null) continue;
            final id = e.key.toString();
            _unackedLocalOps.putIfAbsent(id, () => op);
            if (op.kind == 'upsert') {
              _accountedDocTotals.putIfAbsent(
                id,
                () => _DocTotal(op.type, op.amount),
              );
            } else if (op.kind == 'delete') {
              _locallyDeletedIds.add(id);
            }
          }
        }
        if (_lifetimeSummary != null && !_lifetimeController.isClosed) {
          _lifetimeController.add(_lifetimeSummary);
        }
      }

      if (_olderTransactions.isNotEmpty) {
        _rebuildMergedCacheAndHashes();
        if (_hasLoadedTransactions && !_txnController.isClosed) {
          _txnController.add(cachedTransactions);
        }
      }
      _persistedCacheLoadedUid = uid;
    }();

    _persistedCacheLoadFuture = future;
    return future;
  }

  Future<void> _trackPersist(Future<void> future) {
    _activePersists.add(future);
    return future.whenComplete(() => _activePersists.remove(future));
  }

  Future<void> _persistOlderCacheForUid(String uid) {
    if (uid.isEmpty || _activeUid != uid) return Future.value();
    final path = _olderCachePathFor(uid);
    final payload = {
      'uid': uid,
      'version': 1,
      'hasCompleteHistory': _hasLoadedCompleteHistory,
      'loadedRanges': _loadedRanges.map((r) => r.toJson()).toList(),
      'transactions':
          _olderTransactions.values.map((t) => t.toCacheJson()).toList(),
    };
    return _trackPersist(() async {
      try {
        await AtomicFileStore.writeJson(path, payload);
      } catch (e) {
        debugPrint('⚠️ Failed to persist older txn cache: $e');
      }
    }());
  }

  Future<void> _persistLifetimeSummaryForUid(String uid) {
    if (uid.isEmpty || _activeUid != uid || _lifetimeSummary == null) {
      return Future.value();
    }
    final path = _lifetimeCachePathFor(uid);
    final payload = {
      'uid': uid,
      'summary': _lifetimeSummary!.toJson(),
      'unackedOps': {
        for (final entry in _unackedLocalOps.entries)
          entry.key: entry.value.toJson(),
      },
    };
    return _trackPersist(() async {
      try {
        await AtomicFileStore.writeJson(path, payload);
      } catch (e) {
        debugPrint('⚠️ Failed to persist lifetime summary cache: $e');
      }
    }());
  }

  static LifetimeSummary _synthesizeSummaryFromList(
    List<TransactionModel> txns, {
    bool isFromAggregate = false,
  }) {
    var inc = 0.0;
    var exp = 0.0;
    var incCount = 0;
    var expCount = 0;
    for (final t in txns) {
      if (t.type == 'income') {
        inc += t.amount;
        incCount++;
      } else {
        exp += t.amount;
        expCount++;
      }
    }
    return LifetimeSummary(
      totalIncome: inc,
      totalExpense: exp,
      incomeCount: incCount,
      expenseCount: expCount,
      fetchedAt: AppClock.now(),
      isFromAggregate: isFromAggregate,
    );
  }

  /// Synchronously reports whether `[start, end)` is already available in memory
  /// without needing a cold Firestore fetch.
  bool isRangeLoaded(DateTime start, DateTime end) {
    if (!_windowedEnabled || _hasLoadedCompleteHistory) {
      return _hasLoadedTransactions;
    }
    final ws = _windowStart;
    if (ws == null) return _hasLoadedTransactions;
    if (!start.isBefore(ws)) return _hasLoadedTransactions;
    final clipEnd = end.isAfter(ws) ? ws : end;
    final olderCovered = _uncoveredGaps(_loadedRanges, start, clipEnd).isEmpty;
    if (!olderCovered) return false;
    return !end.isAfter(ws) || _hasLoadedTransactions;
  }

  /// Ensures transactions in `[start, end)` are loaded locally (cache-first, lazy older paging).
  Future<void> ensureRangeLoaded(
    String uid,
    DateTime start,
    DateTime end,
  ) async {
    if (uid.isEmpty || !start.isBefore(end)) return;
    ensureListenersStarted(uid);
    if (!hasLoadedTransactions) {
      await getAllTransactions(uid);
    }
    if (!_windowedEnabled) return;
    await _ensurePersistedCachesLoaded(uid);
    if (_activeUid != uid) return;
    if (_hasLoadedCompleteHistory) return;

    final ws = _windowStart;
    if (ws == null || !start.isBefore(ws)) return;
    final clipEnd = end.isAfter(ws) ? ws : end;
    final gaps = _uncoveredGaps(_loadedRanges, start, clipEnd);
    if (gaps.isEmpty) return;

    final requestKey =
        '${uid}_${start.millisecondsSinceEpoch}_${clipEnd.millisecondsSinceEpoch}';
    final inFlight = _inFlightRangeLoads[requestKey];
    if (inFlight != null) {
      return inFlight;
    }

    final epoch = _listenEpoch;
    final loadFuture = () async {
      for (final gap in gaps) {
        if (_activeUid != uid || _listenEpoch != epoch) return;
        List<TransactionModel> fetched = const [];
        if (NetworkHelper.isOnline.value) {
          fetched = await backend.getTransactions(
            uid,
            cacheOnly: false,
            startInclusive: gap.start,
            endExclusive: gap.end,
          );
        } else {
          // Offline fallback: read local SQLite cache only without marking gap fetched from server
          fetched = await backend.getTransactions(
            uid,
            cacheOnly: true,
            startInclusive: gap.start,
            endExclusive: gap.end,
          );
          if (_activeUid != uid || _listenEpoch != epoch) return;
          for (final t in fetched) {
            final id = t.id;
            if (id != null &&
                id.isNotEmpty &&
                !_locallyDeletedIds.contains(id) &&
                !_windowTransactions.any((w) => w.id == id)) {
              _olderTransactions[id] = t;
            }
          }
          _rebuildMergedCacheAndHashes();
          if (!_txnController.isClosed) {
            _txnController.add(cachedTransactions);
          }
          return;
        }
        if (_activeUid != uid || _listenEpoch != epoch) return;

        final fetchedIds = <String>{};
        for (final t in fetched) {
          final id = t.id;
          if (id == null || id.isEmpty) continue;
          fetchedIds.add(id);
          if (_locallyDeletedIds.contains(id)) continue;
          if (_windowTransactions.any((w) => w.id == id)) continue;
          _olderTransactions[id] = t;
          _accountedDocTotals.putIfAbsent(id, () => _DocTotal(t.type, t.amount));
        }
        // Remove stale un-synced/deleted docs inside the freshly-queried server gap.
        _olderTransactions.removeWhere((id, t) =>
            !t.date.isBefore(gap.start) &&
            t.date.isBefore(gap.end) &&
            !fetchedIds.contains(id) &&
            !pendingTransactionIds.contains(id) &&
            !_locallyCreatedIds.contains(id));
        _loadedRanges = _mergeIntervals([..._loadedRanges, gap]);
      }

      _rebuildMergedCacheAndHashes();
      await _persistOlderCacheForUid(uid);
      if (!_txnController.isClosed) {
        _txnController.add(cachedTransactions);
      }
    }().whenComplete(() {
      _inFlightRangeLoads.remove(requestKey);
    });

    _inFlightRangeLoads[requestKey] = loadFuture;
    return loadFuture;
  }

  /// Loads all older transactions once (e.g. for full CSV/JSON export or Clear All),
  /// caching the result in memory and [AtomicFileStore] so repeat calls cost 0 reads.
  Future<List<TransactionModel>> loadFullHistory(String uid) async {
    if (uid.isEmpty) return const [];
    ensureListenersStarted(uid);
    if (!hasLoadedTransactions) {
      await getAllTransactions(uid);
    }
    if (!_windowedEnabled) return cachedTransactions;
    await _ensurePersistedCachesLoaded(uid);
    if (_activeUid != uid) return const [];
    if (_hasLoadedCompleteHistory) return cachedTransactions;

    if (_inFlightFullHistoryLoad != null) {
      return _inFlightFullHistoryLoad!;
    }

    final epoch = _listenEpoch;
    final ws = _windowStart;
    final future = () async {
      final fetched = await backend.getTransactions(
        uid,
        cacheOnly: !NetworkHelper.isOnline.value,
        endExclusive: ws,
      );
      if (_activeUid != uid || _listenEpoch != epoch) return const <TransactionModel>[];

      for (final t in fetched) {
        final id = t.id;
        if (id == null || id.isEmpty) continue;
        if (_locallyDeletedIds.contains(id)) continue;
        if (_windowTransactions.any((w) => w.id == id)) continue;
        _olderTransactions[id] = t;
        _accountedDocTotals.putIfAbsent(id, () => _DocTotal(t.type, t.amount));
      }

      if (NetworkHelper.isOnline.value && ws != null) {
        _hasLoadedCompleteHistory = true;
        _loadedRanges = _mergeIntervals([
          ..._loadedRanges,
          _DateInterval(DateTime(1970, 1, 1), ws),
        ]);
      }
      _rebuildMergedCacheAndHashes();
      await _persistOlderCacheForUid(uid);
      if (!_txnController.isClosed) {
        _txnController.add(cachedTransactions);
      }
      return cachedTransactions;
    }().whenComplete(() {
      _inFlightFullHistoryLoad = null;
    });

    _inFlightFullHistoryLoad = future;
    return future;
  }

  /// Returns cached/delta-adjusted lifetime totals + counts, refreshing via
  /// Firestore `AggregateQuery` (`sum` + `count`) only when missing, dirty, or TTL-expired.
  Future<LifetimeSummary> getLifetimeSummary(
    String uid, {
    bool forceRefresh = false,
  }) async {
    if (uid.isEmpty) {
      return LifetimeSummary(
        totalIncome: 0,
        totalExpense: 0,
        incomeCount: 0,
        expenseCount: 0,
        fetchedAt: AppClock.now(),
        isFromAggregate: false,
      );
    }
    ensureListenersStarted(uid);
    if (!_hasLoadedTransactions) {
      await getAllTransactions(uid);
    }
    if (!_windowedEnabled || _hasLoadedCompleteHistory) {
      final exact = _synthesizeSummaryFromList(
        _cachedTransactions,
        isFromAggregate: false,
      );
      _lifetimeSummary = exact;
      return exact;
    }

    await _ensurePersistedCachesLoaded(uid);
    final now = AppClock.now();
    final cached = _lifetimeSummary;
    if (!forceRefresh &&
        !_lifetimeDirty &&
        cached != null &&
        now.difference(cached.fetchedAt) < lifetimeSummaryTtl) {
      return cached;
    }

    if (!NetworkHelper.isOnline.value) {
      return cached ??
          _synthesizeSummaryFromList(
            _cachedTransactions,
            isFromAggregate: false,
          );
    }

    if (_inFlightLifetimeLoad != null && !forceRefresh) {
      return _inFlightLifetimeLoad!;
    }

    final epoch = _listenEpoch;
    final future = () async {
      try {
        final agg = await backend.aggregateIncomeExpense(uid);
        if (_activeUid != uid || _listenEpoch != epoch) {
          return agg;
        }
        _lifetimeSummary = agg;
        _lifetimeDirty = false;

        // Reconcile any still-pending local un-acked offline writes on top of server aggregate
        for (final entry in _unackedLocalOps.entries) {
          final id = entry.key;
          if (!pendingTransactionIds.contains(id)) continue;
          final op = entry.value;
          if (op.kind == 'upsert') {
            _applyDocDeltaToLifetime(null, _DocTotal(op.type, op.amount));
          } else if (op.kind == 'delete') {
            _applyDocDeltaToLifetime(_DocTotal(op.type, op.amount), null);
          }
        }

        // Seed _accountedDocTotals with all known docs so future deltas stay exact
        for (final t in _windowTransactions) {
          final id = t.id;
          if (id != null && id.isNotEmpty) {
            _accountedDocTotals[id] = _DocTotal(t.type, t.amount);
          }
        }
        for (final t in _olderTransactions.values) {
          final id = t.id;
          if (id != null && id.isNotEmpty) {
            _accountedDocTotals[id] = _DocTotal(t.type, t.amount);
          }
        }

        _emitAndPersistLifetimeSummary(uid);
        return _lifetimeSummary!;
      } catch (e) {
        debugPrint('⚠️ getLifetimeSummary aggregate fallback: $e');
        return _lifetimeSummary ??
            _synthesizeSummaryFromList(
              _cachedTransactions,
              isFromAggregate: false,
            );
      }
    }().whenComplete(() {
      _inFlightLifetimeLoad = null;
    });

    _inFlightLifetimeLoad = future;
    return future;
  }

  /// Zero-read O(1) duplicate hash check against in-memory repository index.
  bool containsNotificationHash(String hash) {
    if (hash.isEmpty) return false;
    return _notificationHashes.contains(hash) ||
        _cachedTransactions.any((t) => t.id == 'auto_$hash');
  }

  /// Windowed-aware notification deduplication:
  /// 1) O(1) memory check across window + loaded older cache
  /// 2) In windowed mode (when complete history isn't loaded), checks bounded negative
  ///    cache then performs at most ONE targeted `notificationHash` query on a miss.
  Future<bool> isNotificationHashDuplicate(String uid, String hash) async {
    if (uid.isEmpty || hash.isEmpty) return false;
    ensureListenersStarted(uid);
    if (!_hasLoadedTransactions) {
      await getAllTransactions(uid);
    }
    if (containsNotificationHash(hash)) return true;
    if (!_windowedEnabled || _hasLoadedCompleteHistory) return false;
    if (_negativeNotificationHashes.contains(hash)) return false;
    if (!NetworkHelper.isOnline.value) return false;

    try {
      final hit = await backend.findTransactionByNotificationHash(uid, hash);
      if (_activeUid != uid) return false;
      if (hit != null) {
        final id = hit.id;
        if (id != null &&
            id.isNotEmpty &&
            !_locallyDeletedIds.contains(id) &&
            !_windowTransactions.any((w) => w.id == id)) {
          _olderTransactions[id] = hit;
          _accountedDocTotals.putIfAbsent(
            id,
            () => _DocTotal(hit.type, hit.amount),
          );
          _rebuildMergedCacheAndHashes();
        }
        _notificationHashes.add(hash);
        return true;
      }
      _rememberNegativeNotificationHash(hash);
      return false;
    } catch (e) {
      debugPrint('⚠️ isNotificationHashDuplicate query error: $e');
      return false;
    }
  }

  void _rememberNegativeNotificationHash(String hash) {
    if (_negativeNotificationHashes.add(hash)) {
      _negativeNotificationHashesOrder.add(hash);
      if (_negativeNotificationHashesOrder.length > _maxNegativeHashCache) {
        final oldest = _negativeNotificationHashesOrder.removeAt(0);
        _negativeNotificationHashes.remove(oldest);
      }
    }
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
    final rollbackTotals = <String, _DocTotal?>{
      docId: _accountedDocTotals[docId],
    };
    _insertOptimistic(uid, [model]);

    try {
      final status = await backend.upsertTransactionsBatch(uid, [model]);
      if (_activeUid != uid || _listenEpoch != epoch) return docId;
      if (status == FirestoreBatchWriteStatus.committedOnline) {
        _localPendingTxnIds.remove(docId);
        _unackedLocalOps.remove(docId);
        unawaited(_persistLifetimeSummaryForUid(uid));
        _syncPendingCountToStatusService();
      }
      return docId;
    } catch (_) {
      if (_activeUid == uid && _listenEpoch == epoch) {
        _rollbackOptimistic(uid, [model], rollbackTotals);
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
    final rollbackTotals = <String, _DocTotal?>{};
    for (final t in transactions) {
      final docId = (t.id != null && t.id!.isNotEmpty)
          ? t.id!
          : (t.autoDetected &&
                  t.notificationHash != null &&
                  t.notificationHash!.isNotEmpty
              ? 'auto_${t.notificationHash}'
              : backend.newTransactionId(uid));
      ids.add(docId);
      rollbackTotals[docId] = _accountedDocTotals[docId];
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

    final epoch = _listenEpoch;
    _insertOptimistic(uid, prepared);
    try {
      final status = await backend.upsertTransactionsBatch(uid, prepared);
      if (_activeUid != uid || _listenEpoch != epoch) {
        return (writtenIds: ids, status: status);
      }
      if (status == FirestoreBatchWriteStatus.committedOnline) {
        for (final id in ids) {
          _localPendingTxnIds.remove(id);
          _unackedLocalOps.remove(id);
        }
        unawaited(_persistLifetimeSummaryForUid(uid));
        _syncPendingCountToStatusService();
      }
      return (writtenIds: ids, status: status);
    } catch (_) {
      if (_activeUid == uid && _listenEpoch == epoch) {
        _rollbackOptimistic(uid, prepared, rollbackTotals);
      }
      rethrow;
    }
  }

  void _rollbackOptimistic(
    String uid,
    List<TransactionModel> items,
    Map<String, _DocTotal?> priorTotals,
  ) {
    final removeIds =
        items.map((t) => t.id).whereType<String>().where((s) => s.isNotEmpty).toSet();
    _windowTransactions = _windowTransactions
        .where((t) => t.id == null || !removeIds.contains(t.id))
        .toList();
    var touchedOlder = false;
    for (final id in removeIds) {
      if (_olderTransactions.remove(id) != null) {
        touchedOlder = true;
      }
      _locallyCreatedIds.remove(id);
      _unackedLocalOps.remove(id);
      final currentTotal = _accountedDocTotals[id];
      final priorTotal = priorTotals[id];
      if (_lifetimeSummary != null && currentTotal != null) {
        _applyDocDeltaToLifetime(currentTotal, priorTotal);
      }
      if (priorTotal == null) {
        _accountedDocTotals.remove(id);
      } else {
        _accountedDocTotals[id] = priorTotal;
      }
    }
    _localPendingTxnIds.removeWhere(removeIds.contains);
    _rebuildMergedCacheAndHashes();
    _syncPendingCountToStatusService();
    if (_windowedEnabled && _lifetimeSummary != null) {
      _emitAndPersistLifetimeSummary(uid);
    }
    if (touchedOlder) {
      unawaited(_persistOlderCacheForUid(uid));
    }
    if (!_txnController.isClosed) {
      _txnController.add(cachedTransactions);
    }
  }

  void _insertOptimistic(String uid, List<TransactionModel> items) {
    final winById = <String, TransactionModel>{
      for (final t in _windowTransactions)
        if (t.id != null) t.id!: t,
    };
    final ws = _windowedEnabled ? _windowStart : null;
    var touchedOlder = false;
    var touchedSummary = false;

    for (final t in items) {
      final id = t.id;
      if (id != null && id.isNotEmpty) {
        _locallyCreatedIds.add(id);
        _locallyDeletedIds.remove(id);
        _localPendingTxnIds.add(id);

        if (ws != null && t.date.isBefore(ws)) {
          winById.remove(id);
          _olderTransactions[id] = t;
          touchedOlder = true;
        } else {
          winById[id] = t;
          if (_olderTransactions.remove(id) != null) {
            touchedOlder = true;
          }
        }

        final nextTotal = _DocTotal(t.type, t.amount);
        final prevTotal = _accountedDocTotals[id];
        if (_lifetimeSummary != null) {
          _applyDocDeltaToLifetime(prevTotal, nextTotal);
          touchedSummary = true;
        }
        _accountedDocTotals[id] = nextTotal;
        _unackedLocalOps[id] =
            _UnackedOp(kind: 'upsert', type: t.type, amount: t.amount);
      }
      final h = t.notificationHash;
      if (h != null && h.isNotEmpty) {
        _notificationHashes.add(h);
        _negativeNotificationHashes.remove(h);
      }
    }

    _windowTransactions = winById.values.toList()
      ..sort((a, b) => b.date.compareTo(a.date));
    _rebuildMergedCacheAndHashes();
    _hasLoadedTransactions = true;
    _syncPendingCountToStatusService();

    if (touchedOlder) {
      unawaited(_persistOlderCacheForUid(uid));
    }
    if (touchedSummary) {
      _emitAndPersistLifetimeSummary(uid);
    }
    if (!isBatchImportActive) {
      WidgetService.updateFromTransactions(_cachedTransactions);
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
    final id = transaction.id;
    final ws = _windowedEnabled ? _windowStart : null;
    var touchedOlder = false;
    var touchedSummary = false;

    if (id != null && id.isNotEmpty) {
      final prevKnown = _windowTransactions.cast<TransactionModel?>().firstWhere(
            (t) => t?.id == id,
            orElse: () => _olderTransactions[id],
          );
      final prevTotal = _accountedDocTotals[id] ??
          (prevKnown != null ? _DocTotal(prevKnown.type, prevKnown.amount) : null);
      final nextTotal = _DocTotal(transaction.type, transaction.amount);

      if (_lifetimeSummary != null) {
        if (prevTotal != null) {
          _applyDocDeltaToLifetime(prevTotal, nextTotal);
        } else {
          _lifetimeDirty = true;
        }
        touchedSummary = true;
      }
      _accountedDocTotals[id] = nextTotal;
      _unackedLocalOps[id] = _UnackedOp(
        kind: 'upsert',
        type: transaction.type,
        amount: transaction.amount,
      );

      final winIdx = _windowTransactions.indexWhere((t) => t.id == id);
      if (ws != null && transaction.date.isBefore(ws)) {
        if (winIdx != -1) {
          final copy = List<TransactionModel>.from(_windowTransactions)
            ..removeAt(winIdx);
          _windowTransactions = copy;
          _locallyMovedOutIds.add(id);
        }
        _olderTransactions[id] = transaction;
        touchedOlder = true;
      } else {
        if (winIdx != -1) {
          final copy = List<TransactionModel>.from(_windowTransactions);
          copy[winIdx] = transaction;
          copy.sort((a, b) => b.date.compareTo(a.date));
          _windowTransactions = copy;
        } else if (ws == null || !transaction.date.isBefore(ws)) {
          final copy = List<TransactionModel>.from(_windowTransactions)
            ..add(transaction)
            ..sort((a, b) => b.date.compareTo(a.date));
          _windowTransactions = copy;
          _locallyCreatedIds.add(id);
        }
        if (_olderTransactions.remove(id) != null) {
          touchedOlder = true;
        }
      }
      _localPendingTxnIds.add(id);
      _rebuildMergedCacheAndHashes();
      _syncPendingCountToStatusService();
    }

    if (touchedOlder) {
      unawaited(_persistOlderCacheForUid(uid));
    }
    if (touchedSummary) {
      _emitAndPersistLifetimeSummary(uid);
    }
    if (!isBatchImportActive) {
      WidgetService.updateFromTransactions(_cachedTransactions);
    }
    if (!_txnController.isClosed) {
      _txnController.add(cachedTransactions);
    }

    final status = await backend.updateTransaction(uid, transaction);
    if (status == FirestoreBatchWriteStatus.committedOnline && id != null) {
      _localPendingTxnIds.remove(id);
      _unackedLocalOps.remove(id);
      unawaited(_persistLifetimeSummaryForUid(uid));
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
    _lifetimeDirty = true;
    await backend.updateTransaction(uid, fallbackModel);
  }

  Future<void> deleteTransactionsBatch(String uid, List<String> docIds) async {
    if (docIds.isEmpty) return;
    ensureListenersStarted(uid);
    final toDelete = docIds.toSet();
    var touchedOlder = false;
    var touchedSummary = false;

    for (final id in toDelete) {
      final inWindow = _windowTransactions.cast<TransactionModel?>().firstWhere(
            (t) => t?.id == id,
            orElse: () => null,
          );
      final inOlder = _olderTransactions.remove(id);
      if (inOlder != null) touchedOlder = true;

      if (inWindow != null) {
        _locallyDeletedIds.add(id);
      }

      final knownTotal = _accountedDocTotals.remove(id) ??
          (inWindow != null
              ? _DocTotal(inWindow.type, inWindow.amount)
              : (inOlder != null
                  ? _DocTotal(inOlder.type, inOlder.amount)
                  : null));
      if (_lifetimeSummary != null) {
        if (knownTotal != null) {
          _applyDocDeltaToLifetime(knownTotal, null);
          _unackedLocalOps[id] = _UnackedOp(
            kind: 'delete',
            type: knownTotal.type,
            amount: knownTotal.amount,
          );
        } else {
          _lifetimeDirty = true;
        }
        touchedSummary = true;
      }
      _locallyCreatedIds.remove(id);
    }

    _windowTransactions = _windowTransactions
        .where((t) => t.id == null || !toDelete.contains(t.id))
        .toList();
    _rebuildMergedCacheAndHashes();
    _localPendingTxnIds.removeWhere(toDelete.contains);
    _syncPendingCountToStatusService();

    if (touchedOlder) {
      unawaited(_persistOlderCacheForUid(uid));
    }
    if (touchedSummary) {
      _emitAndPersistLifetimeSummary(uid);
    }
    if (!isBatchImportActive) {
      WidgetService.updateFromTransactions(_cachedTransactions);
    }
    if (!_txnController.isClosed) {
      _txnController.add(cachedTransactions);
    }

    await backend.deleteTransactionsBatch(uid, docIds);
    for (final id in toDelete) {
      _unackedLocalOps.remove(id);
    }
    if (touchedSummary) {
      unawaited(_persistLifetimeSummaryForUid(uid));
    }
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

  /// Deletes persisted windowed caches (older pages + lifetime summary) for [uid].
  Future<void> clearAllStateForUid(String uid) async {
    if (uid.isEmpty) return;
    await AtomicFileStore.delete(_olderCachePathFor(uid));
    await AtomicFileStore.delete(_lifetimeCachePathFor(uid));
  }

  /// Clears active listeners and in-memory state on sign-out / account switch.
  /// NEVER clears SQLite persistence while writes may still be pending.
  Future<void> reset() async {
    _listenEpoch++;
    _txnListenerGen++;
    _txnProcessSeq = 0;
    await _cancelSubscriptionsOnly();
    while (_activePersists.isNotEmpty) {
      await Future.wait(_activePersists.toList()).catchError((_) => <void>[]);
    }
    _activeUid = null;
    _windowTransactions = [];
    _olderTransactions.clear();
    _loadedRanges = [];
    _hasLoadedCompleteHistory = false;
    _hasReceivedFirstWindowSnapshot = false;
    _persistedCacheLoadedUid = null;
    _persistedCacheLoadFuture = null;
    _cachedTransactions = [];
    _lastRawTransactions = [];
    _hasLoadedTransactions = false;
    _notificationHashes.clear();
    _negativeNotificationHashes.clear();
    _negativeNotificationHashesOrder.clear();
    _localPendingTxnIds.clear();
    _serverReportedPendingTxnIds = <String>{};
    _locallyCreatedIds.clear();
    _locallyDeletedIds.clear();
    _locallyMovedOutIds.clear();
    _lifetimeSummary = null;
    _lifetimeDirty = false;
    _inFlightLifetimeLoad = null;
    _accountedDocTotals.clear();
    _unackedLocalOps.clear();
    _inFlightRangeLoads.clear();
    _inFlightFullHistoryLoad = null;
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
    final cfg = ImportLimitsService.instance.config;
    _windowedEnabled = cfg.windowedListenerEnabled;
    _windowDays = cfg.windowDays;
    _windowStart = _windowedEnabled
        ? computeWindowStart(AppClock.now(), _windowDays)
        : null;
  }

  String? resolveUid(String? fallbackUid) =>
      _uidProviderForTesting != null ? _uidProviderForTesting!() : fallbackUid;
}
