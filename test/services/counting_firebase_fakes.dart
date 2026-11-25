// ignore_for_file: depend_on_referenced_packages, implementation_imports
import 'dart:async';
import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_firestore_platform_interface/cloud_firestore_platform_interface.dart';
import 'package:firebase_auth_platform_interface/firebase_auth_platform_interface.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_remote_config_platform_interface/firebase_remote_config_platform_interface.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

class CountingFirestoreStats {
  int serverReads = 0;
  int cacheReads = 0;
  int writes = 0;
  int deletes = 0;
  int queryGetCalls = 0;
  int docGetCalls = 0;
  int listenerAttaches = 0;
  int batchCommits = 0;
  int snapshotEventsEmitted = 0;
  int aggregateCalls = 0;

  void reset() {
    serverReads = 0;
    cacheReads = 0;
    writes = 0;
    deletes = 0;
    queryGetCalls = 0;
    docGetCalls = 0;
    listenerAttaches = 0;
    batchCommits = 0;
    snapshotEventsEmitted = 0;
    aggregateCalls = 0;
  }

  Map<String, int> toMap() => {
        'serverReads': serverReads,
        'cacheReads': cacheReads,
        'writes': writes,
        'deletes': deletes,
        'queryGetCalls': queryGetCalls,
        'docGetCalls': docGetCalls,
        'listenerAttaches': listenerAttaches,
        'batchCommits': batchCommits,
        'aggregateCalls': aggregateCalls,
      };
}

class _ListenerRegistration {
  final String collectionPath;
  final Map<String, dynamic> params;
  final bool includeMetadataChanges;
  final StreamController<QuerySnapshotPlatform> controller;
  List<DocumentSnapshotPlatform> lastDocs = const [];

  _ListenerRegistration({
    required this.collectionPath,
    required this.params,
    required this.includeMetadataChanges,
    required this.controller,
  });
}

class CountingFirestorePlatform extends FirebaseFirestorePlatform {
  CountingFirestorePlatform({super.appInstance});

  final CountingFirestoreStats stats = CountingFirestoreStats();
  final Map<String, Map<String, dynamic>> docs = {};
  final Set<String> pendingPaths = {};
  final List<_ListenerRegistration> _listeners = [];
  int _autoIdCounter = 0;
  bool simulatePendingWrites = false;
  final List<({String path, Map<String, dynamic>? params})> recordedQueries = [];

  @override
  FirebaseFirestorePlatform delegateFor({
    required FirebaseApp app,
    required String databaseId,
  }) =>
      this;

  Settings _settings = const Settings(persistenceEnabled: true);

  @override
  Settings get settings => _settings;

  @override
  set settings(Settings settings) {
    _settings = settings;
  }

  void resetAll() {
    docs.clear();
    pendingPaths.clear();
    recordedQueries.clear();
    stats.reset();
    _autoIdCounter = 0;
    simulatePendingWrites = false;
  }

  @override
  Future<void> enablePersistence([PersistenceSettings? persistenceSettings]) async {}

  @override
  Future<void> clearPersistence() async {}

  @override
  Future<void> waitForPendingWrites() async {
    acknowledgePendingWrites();
  }

  void acknowledgePendingWrites() {
    if (pendingPaths.isEmpty) return;
    final affectedCols = pendingPaths.map(_parentCollectionOf).toSet();
    pendingPaths.clear();
    for (final reg in List<_ListenerRegistration>.from(_listeners)) {
      if (!reg.includeMetadataChanges) continue;
      if (affectedCols.contains(reg.collectionPath)) {
        final nextDocs = _queryDocs(reg.collectionPath, reg.params);
        final snap = QuerySnapshotPlatform(
          nextDocs,
          const [], // Metadata-only ACK: zero document data changes
          SnapshotMetadataPlatform(false, false),
        );
        stats.snapshotEventsEmitted++;
        reg.lastDocs = nextDocs;
        if (!reg.controller.isClosed) {
          reg.controller.add(snap);
        }
      }
    }
  }

  static String _parentCollectionOf(String docPath) {
    final idx = docPath.lastIndexOf('/');
    return idx <= 0 ? '' : docPath.substring(0, idx);
  }

  String nextId() => 'auto_id_${++_autoIdCounter}';

  @override
  CollectionReferencePlatform collection(String collectionPath) {
    return _FakeCollectionReferencePlatform(this, collectionPath);
  }

  @override
  DocumentReferencePlatform doc(String documentPath) {
    return _FakeDocumentReferencePlatform(this, documentPath);
  }

  @override
  WriteBatchPlatform batch() {
    return _FakeWriteBatchPlatform(this);
  }

  dynamic _resolveFieldValues(dynamic value, dynamic existing) {
    if (value is FieldValuePlatform) {
      return _resolveFieldValueDelegate(
        FieldValuePlatform.getDelegate(value),
        existing,
      );
    }
    if (value is FieldValue) {
      return Timestamp.now();
    }
    if (value is Map) {
      final out = Map<String, dynamic>.from(
        existing is Map ? existing.cast<String, dynamic>() : const {},
      );
      value.forEach((k, v) {
        final key = k.toString();
        final resolved = _resolveFieldValues(v, out[key]);
        if (resolved == _DeleteFieldMarker.instance) {
          out.remove(key);
        } else {
          out[key] = resolved;
        }
      });
      return out;
    }
    return value;
  }

  dynamic _resolveFieldValueDelegate(dynamic delegate, dynamic existing) {
    final s = delegate.toString();
    if (s.contains('delete')) {
      return _DeleteFieldMarker.instance;
    }
    if (s.contains('increment')) {
      num delta = 1;
      try {
        delta = (delegate as dynamic).value as num? ?? 1;
      } catch (_) {}
      return (existing is num ? existing : 0) + delta;
    }
    try {
      final typeStr = (delegate as dynamic).type.toString();
      if (typeStr.contains('delete')) return _DeleteFieldMarker.instance;
      if (typeStr.contains('increment')) {
        final delta = (delegate as dynamic).value as num? ?? 1;
        return (existing is num ? existing : 0) + delta;
      }
      if (typeStr.contains('serverTimestamp')) return Timestamp.now();
    } catch (_) {}
    return Timestamp.now();
  }

  void _setDoc(String path, Map<String, dynamic> data, {bool merge = false}) {
    final existing = docs[path];
    Map<String, dynamic> next;
    if (merge && existing != null) {
      next = _resolveFieldValues(data, existing) as Map<String, dynamic>;
    } else {
      next = _resolveFieldValues(data, null) as Map<String, dynamic>;
    }
    docs[path] = next;
    if (simulatePendingWrites) {
      pendingPaths.add(path);
    }
    stats.writes++;
  }

  void _updateDoc(String path, Map<dynamic, dynamic> data) {
    final flat = <String, dynamic>{};
    data.forEach((k, v) {
      flat[k is FieldPath ? k.components.join('.') : k.toString()] = v;
    });
    _setDoc(path, flat, merge: true);
  }

  void _deleteDoc(String path) {
    docs.remove(path);
    pendingPaths.remove(path);
    stats.deletes++;
  }

  void _notifyListenersForPaths(Set<String> modifiedDocPaths) {
    final affectedCols = modifiedDocPaths.map(_parentCollectionOf).toSet();
    for (final reg in List<_ListenerRegistration>.from(_listeners)) {
      if (reg.controller.isClosed) continue;
      if (!affectedCols.contains(reg.collectionPath)) continue;
      final nextDocs = _queryDocs(reg.collectionPath, reg.params);
      final changes = _diffDocChanges(reg.lastDocs, nextDocs);
      reg.lastDocs = nextDocs;
      final anyPending = nextDocs.any((d) => d.metadata.hasPendingWrites);
      final snap = QuerySnapshotPlatform(
        nextDocs,
        changes,
        SnapshotMetadataPlatform(anyPending, simulatePendingWrites),
      );
      stats.snapshotEventsEmitted++;
      // Real Firestore bills 1 read per modified/added document delivered to active listener
      stats.serverReads += changes.where((c) => c.type != DocumentChangeType.removed).length;
      reg.controller.add(snap);
    }
  }

  List<DocumentChangePlatform> _diffDocChanges(
    List<DocumentSnapshotPlatform> prev,
    List<DocumentSnapshotPlatform> next,
  ) {
    final prevIds = {for (var i = 0; i < prev.length; i++) prev[i].id: i};
    final nextIds = {for (var i = 0; i < next.length; i++) next[i].id: i};
    final changes = <DocumentChangePlatform>[];

    for (var i = 0; i < prev.length; i++) {
      final id = prev[i].id;
      if (!nextIds.containsKey(id)) {
        changes.add(DocumentChangePlatform(DocumentChangeType.removed, i, -1, prev[i]));
      }
    }
    for (var i = 0; i < next.length; i++) {
      final id = next[i].id;
      final oldIdx = prevIds[id];
      if (oldIdx == null) {
        changes.add(DocumentChangePlatform(DocumentChangeType.added, -1, i, next[i]));
      } else if (!_mapEquals(prev[oldIdx].data(), next[i].data())) {
        changes.add(DocumentChangePlatform(DocumentChangeType.modified, oldIdx, i, next[i]));
      }
    }
    return changes;
  }

  static bool _mapEquals(Map<String, dynamic>? a, Map<String, dynamic>? b) {
    if (identical(a, b)) return true;
    if (a == null || b == null || a.length != b.length) return false;
    for (final k in a.keys) {
      if (!b.containsKey(k)) return false;
      final va = a[k];
      final vb = b[k];
      if (va is Timestamp && vb is Timestamp) {
        if (va.millisecondsSinceEpoch != vb.millisecondsSinceEpoch) return false;
      } else if (va != vb) {
        return false;
      }
    }
    return true;
  }

  List<DocumentSnapshotPlatform> _queryDocs(
    String collectionPath,
    Map<String, dynamic> params,
  ) {
    final prefix = '$collectionPath/';
    final matches = <DocumentSnapshotPlatform>[];
    docs.forEach((path, rawData) {
      if (!path.startsWith(prefix)) return;
      final remainder = path.substring(prefix.length);
      if (remainder.contains('/')) return; // direct child only

      if (!_matchesWhere(rawData, params['where'])) return;
      final isPending = pendingPaths.contains(path);
      matches.add(
        DocumentSnapshotPlatform(
          this,
          path,
          Map<String?, Object?>.from(rawData),
          PigeonSnapshotMetadata(
            hasPendingWrites: isPending,
            isFromCache: isPending,
          ),
        ),
      );
    });

    final orders = params['orderBy'] as List<dynamic>?;
    if (orders != null && orders.isNotEmpty) {
      matches.sort((a, b) {
        final ma = a.data() ?? const {};
        final mb = b.data() ?? const {};
        for (final ord in orders) {
          final pair = ord as List<dynamic>;
          final field = pair[0].toString();
          final desc = pair.length > 1 && pair[1] == true;
          final va = ma[field];
          final vb = mb[field];
          final cmp = _compareValues(va, vb);
          if (cmp != 0) return desc ? -cmp : cmp;
        }
        return 0;
      });
    }

    final limit = params['limit'] as int?;
    if (limit != null && matches.length > limit) {
      return matches.sublist(0, limit);
    }
    return matches;
  }

  static bool _matchesWhere(Map<String, dynamic> data, dynamic whereParam) {
    if (whereParam is! List) return true;
    for (final clause in whereParam) {
      if (clause is! List || clause.length < 3) continue;
      final rawField = clause[0];
      final field = rawField is FieldPath
          ? rawField.components.join('.')
          : rawField.toString();
      final op = clause[1].toString();
      final expected = clause[2];
      final actual = data[field];
      switch (op) {
        case '==':
          if (!_valuesEqual(actual, expected)) return false;
          break;
        case '>=':
          if (actual == null || _compareValues(actual, expected) < 0) return false;
          break;
        case '<=':
          if (actual == null || _compareValues(actual, expected) > 0) return false;
          break;
        case '>':
          if (actual == null || _compareValues(actual, expected) <= 0) return false;
          break;
        case '<':
          if (actual == null || _compareValues(actual, expected) >= 0) return false;
          break;
      }
    }
    return true;
  }

  static bool _valuesEqual(dynamic a, dynamic b) {
    if (a is Timestamp && b is Timestamp) return a.millisecondsSinceEpoch == b.millisecondsSinceEpoch;
    return a == b;
  }

  static int _compareValues(dynamic a, dynamic b) {
    if (a == null && b == null) return 0;
    if (a == null) return -1;
    if (b == null) return 1;
    if (a is Timestamp && b is Timestamp) {
      return a.millisecondsSinceEpoch.compareTo(b.millisecondsSinceEpoch);
    }
    if (a is num && b is num) return a.compareTo(b);
    if (a is String && b is String) return a.compareTo(b);
    return a.toString().compareTo(b.toString());
  }

  Future<QuerySnapshotPlatform> _executeQueryGet(
    String path,
    Map<String, dynamic> params,
    GetOptions options,
  ) async {
    recordedQueries.add((path: path, params: params));
    stats.queryGetCalls++;
    final res = _queryDocs(path, params);
    final billed = res.isEmpty ? 1 : res.length;
    if (options.source == Source.cache) {
      stats.cacheReads += billed;
    } else {
      stats.serverReads += billed;
    }
    return QuerySnapshotPlatform(
      res,
      res
          .asMap()
          .entries
          .map((e) => DocumentChangePlatform(DocumentChangeType.added, -1, e.key, e.value))
          .toList(),
      SnapshotMetadataPlatform(false, options.source == Source.cache),
    );
  }

  Future<AggregateQuerySnapshotPlatform> _executeAggregateGet(
    String path,
    Map<String, dynamic> params,
    List<AggregateField> fields,
  ) async {
    stats.aggregateCalls++;
    final matches = _queryDocs(path, params);
    // Spark billing: 1 read per batch of up to 1,000 matched index entries (min 1)
    final billed = matches.isEmpty ? 1 : ((matches.length + 999) ~/ 1000);
    stats.serverReads += billed;

    int? countVal;
    final sums = <AggregateQueryResponse>[];
    final avgs = <AggregateQueryResponse>[];
    for (final f in fields) {
      if (f is count) {
        countVal = matches.length;
      } else if (f is sum) {
        var total = 0.0;
        for (final doc in matches) {
          final v = doc.data()?[f.field];
          if (v is num) total += v.toDouble();
        }
        sums.add(
          AggregateQueryResponse(
            type: AggregateType.sum,
            field: f.field,
            value: total,
          ),
        );
      } else if (f is average) {
        var total = 0.0;
        var n = 0;
        for (final doc in matches) {
          final v = doc.data()?[f.field];
          if (v is num) {
            total += v.toDouble();
            n++;
          }
        }
        avgs.add(
          AggregateQueryResponse(
            type: AggregateType.average,
            field: f.field,
            value: n > 0 ? total / n : null,
          ),
        );
      }
    }

    return AggregateQuerySnapshotPlatform(
      count: countVal,
      sum: sums,
      average: avgs,
    );
  }

  Stream<QuerySnapshotPlatform> _attachQueryListener(
    String path,
    Map<String, dynamic> params,
    bool includeMetadataChanges,
  ) {
    stats.listenerAttaches++;
    final ctrl = StreamController<QuerySnapshotPlatform>.broadcast();
    final reg = _ListenerRegistration(
      collectionPath: path,
      params: params,
      includeMetadataChanges: includeMetadataChanges,
      controller: ctrl,
    );
    _listeners.add(reg);

    ctrl.onCancel = () {
      _listeners.remove(reg);
    };

    // Deliver initial snapshot on microtask (matches Firestore async initial delivery)
    Future.microtask(() {
      if (ctrl.isClosed) return;
      final initialDocs = _queryDocs(path, params);
      reg.lastDocs = initialDocs;
      final billed = initialDocs.isEmpty ? 1 : initialDocs.length;
      stats.serverReads += billed;
      stats.snapshotEventsEmitted++;
      final changes = initialDocs
          .asMap()
          .entries
          .map((e) => DocumentChangePlatform(DocumentChangeType.added, -1, e.key, e.value))
          .toList();
      final anyPending = initialDocs.any((d) => d.metadata.hasPendingWrites);
      ctrl.add(
        QuerySnapshotPlatform(
          initialDocs,
          changes,
          SnapshotMetadataPlatform(anyPending, false),
        ),
      );
    });

    return ctrl.stream;
  }

  Future<void> dispose() async {
    for (final reg in List<_ListenerRegistration>.from(_listeners)) {
      await reg.controller.close();
    }
    _listeners.clear();
  }
}

class _DeleteFieldMarker {
  static const _DeleteFieldMarker instance = _DeleteFieldMarker();
  const _DeleteFieldMarker();
}

AggregateField _makeCountField() => count();

class _FakeQueryPlatform extends QueryPlatform {
  final CountingFirestorePlatform db;
  final String collectionPath;

  static Map<String, dynamic> _normalizeParams(Map<String, dynamic>? raw) => {
        'where': List<List<dynamic>>.from(
          (raw?['where'] as List<dynamic>?)?.map((e) => List<dynamic>.from(e as List)) ??
              const [],
        ),
        'orderBy': List<List<dynamic>>.from(
          (raw?['orderBy'] as List<dynamic>?)
                  ?.map((e) => List<dynamic>.from(e as List)) ??
              const [],
        ),
        'limit': raw?['limit'],
        'limitToLast': raw?['limitToLast'],
      };

  _FakeQueryPlatform(this.db, this.collectionPath, Map<String, dynamic>? params)
      : super(db, _normalizeParams(params));

  QueryPlatform _copyWith(Map<String, dynamic> updates) {
    final next = _normalizeParams(parameters);
    updates.forEach((k, v) {
      if (k == 'where' && v is List) {
        next['where'] = [...(next['where'] as List), ...v];
      } else if (k == 'orderBy' && v is List) {
        next['orderBy'] = [...(next['orderBy'] as List), ...v];
      } else {
        next[k] = v;
      }
    });
    return _FakeQueryPlatform(db, collectionPath, next);
  }

  @override
  bool get isCollectionGroupQuery => false;

  @override
  QueryPlatform where(List<List<dynamic>> conditions) =>
      _copyWith({'where': conditions});

  @override
  QueryPlatform orderBy(Iterable<List<dynamic>> orders) =>
      _copyWith({'orderBy': orders.toList()});

  @override
  QueryPlatform limit(int limit) => _copyWith({'limit': limit});

  @override
  Future<QuerySnapshotPlatform> get([GetOptions options = const GetOptions()]) =>
      db._executeQueryGet(collectionPath, parameters, options);

  @override
  AggregateQueryPlatform count() => aggregate(_makeCountField());

  @override
  AggregateQueryPlatform aggregate(
    AggregateField aggregateField1, [
    AggregateField? aggregateField2,
    AggregateField? aggregateField3,
    AggregateField? aggregateField4,
    AggregateField? aggregateField5,
    AggregateField? aggregateField6,
    AggregateField? aggregateField7,
    AggregateField? aggregateField8,
    AggregateField? aggregateField9,
    AggregateField? aggregateField10,
    AggregateField? aggregateField11,
    AggregateField? aggregateField12,
    AggregateField? aggregateField13,
    AggregateField? aggregateField14,
    AggregateField? aggregateField15,
    AggregateField? aggregateField16,
    AggregateField? aggregateField17,
    AggregateField? aggregateField18,
    AggregateField? aggregateField19,
    AggregateField? aggregateField20,
    AggregateField? aggregateField21,
    AggregateField? aggregateField22,
    AggregateField? aggregateField23,
    AggregateField? aggregateField24,
    AggregateField? aggregateField25,
    AggregateField? aggregateField26,
    AggregateField? aggregateField27,
    AggregateField? aggregateField28,
    AggregateField? aggregateField29,
    AggregateField? aggregateField30,
  ]) {
    final fields = [
      aggregateField1,
      aggregateField2,
      aggregateField3,
      aggregateField4,
      aggregateField5,
    ].whereType<AggregateField>().toList();
    return _FakeAggregateQueryPlatform(this, db, collectionPath, parameters, fields);
  }

  @override
  Stream<QuerySnapshotPlatform> snapshots({
    bool includeMetadataChanges = false,
    required ListenSource listenSource,
  }) =>
      db._attachQueryListener(collectionPath, parameters, includeMetadataChanges);
}

class _FakeAggregateQueryPlatform extends AggregateQueryPlatform {
  final CountingFirestorePlatform db;
  final String collectionPath;
  final Map<String, dynamic> params;
  final List<AggregateField> fields;

  _FakeAggregateQueryPlatform(
    super.query,
    this.db,
    this.collectionPath,
    this.params,
    this.fields,
  );

  @override
  Future<AggregateQuerySnapshotPlatform> get({
    required AggregateSource source,
  }) =>
      db._executeAggregateGet(collectionPath, params, fields);
}

class _FakeCollectionReferencePlatform extends CollectionReferencePlatform {
  final CountingFirestorePlatform db;

  @override
  Map<String, dynamic> get parameters => _FakeQueryPlatform._normalizeParams(null);

  _FakeCollectionReferencePlatform(this.db, String path) : super(db, path);

  @override
  DocumentReferencePlatform doc([String? path]) {
    final id = (path == null || path.isEmpty) ? db.nextId() : path;
    return _FakeDocumentReferencePlatform(db, '${this.path}/$id');
  }

  @override
  bool get isCollectionGroupQuery => false;

  @override
  QueryPlatform where(List<List<dynamic>> conditions) =>
      _FakeQueryPlatform(db, path, {'where': conditions});

  @override
  QueryPlatform orderBy(Iterable<List<dynamic>> orders) =>
      _FakeQueryPlatform(db, path, {'orderBy': orders.toList()});

  @override
  QueryPlatform limit(int limit) =>
      _FakeQueryPlatform(db, path, {'limit': limit});

  @override
  Future<QuerySnapshotPlatform> get([GetOptions options = const GetOptions()]) =>
      db._executeQueryGet(path, parameters, options);

  @override
  AggregateQueryPlatform count() => aggregate(_makeCountField());

  @override
  AggregateQueryPlatform aggregate(
    AggregateField aggregateField1, [
    AggregateField? aggregateField2,
    AggregateField? aggregateField3,
    AggregateField? aggregateField4,
    AggregateField? aggregateField5,
    AggregateField? aggregateField6,
    AggregateField? aggregateField7,
    AggregateField? aggregateField8,
    AggregateField? aggregateField9,
    AggregateField? aggregateField10,
    AggregateField? aggregateField11,
    AggregateField? aggregateField12,
    AggregateField? aggregateField13,
    AggregateField? aggregateField14,
    AggregateField? aggregateField15,
    AggregateField? aggregateField16,
    AggregateField? aggregateField17,
    AggregateField? aggregateField18,
    AggregateField? aggregateField19,
    AggregateField? aggregateField20,
    AggregateField? aggregateField21,
    AggregateField? aggregateField22,
    AggregateField? aggregateField23,
    AggregateField? aggregateField24,
    AggregateField? aggregateField25,
    AggregateField? aggregateField26,
    AggregateField? aggregateField27,
    AggregateField? aggregateField28,
    AggregateField? aggregateField29,
    AggregateField? aggregateField30,
  ]) {
    final fields = [
      aggregateField1,
      aggregateField2,
      aggregateField3,
      aggregateField4,
      aggregateField5,
    ].whereType<AggregateField>().toList();
    return _FakeAggregateQueryPlatform(this, db, path, parameters, fields);
  }

  @override
  Stream<QuerySnapshotPlatform> snapshots({
    bool includeMetadataChanges = false,
    required ListenSource listenSource,
  }) =>
      db._attachQueryListener(path, parameters, includeMetadataChanges);
}

class _FakeDocumentReferencePlatform extends DocumentReferencePlatform {
  final CountingFirestorePlatform db;

  _FakeDocumentReferencePlatform(this.db, String path) : super(db, path);

  @override
  Future<DocumentSnapshotPlatform> get([
    GetOptions options = const GetOptions(),
  ]) async {
    db.stats.docGetCalls++;
    if (options.source == Source.cache) {
      db.stats.cacheReads++;
    } else {
      db.stats.serverReads++;
    }
    final data = db.docs[path];
    return DocumentSnapshotPlatform(
      db,
      path,
      data == null ? null : Map<String?, Object?>.from(data),
      PigeonSnapshotMetadata(
        hasPendingWrites: db.pendingPaths.contains(path),
        isFromCache: options.source == Source.cache,
      ),
    );
  }

  @override
  Stream<DocumentSnapshotPlatform> snapshots({
    bool includeMetadataChanges = false,
    required ListenSource listenSource,
  }) {
    db.stats.listenerAttaches++;
    db.stats.serverReads++;
    final data = db.docs[path];
    return Stream.value(
      DocumentSnapshotPlatform(
        db,
        path,
        data == null ? null : Map<String?, Object?>.from(data),
        PigeonSnapshotMetadata(hasPendingWrites: false, isFromCache: false),
      ),
    );
  }

  @override
  Future<void> set(Map<String, dynamic> data, [SetOptions? options]) async {
    db._setDoc(path, data, merge: options?.merge ?? false);
    db._notifyListenersForPaths({path});
  }

  @override
  Future<void> update(Map<FieldPath, dynamic> data) async {
    db._updateDoc(path, data);
    db._notifyListenersForPaths({path});
  }

  @override
  Future<void> delete() async {
    db._deleteDoc(path);
    db._notifyListenersForPaths({path});
  }
}

class _FakeWriteBatchPlatform extends WriteBatchPlatform {
  final CountingFirestorePlatform db;
  final List<void Function()> _ops = [];
  final Set<String> _touchedPaths = {};
  bool _committed = false;

  _FakeWriteBatchPlatform(this.db);

  @override
  void set(String documentPath, Map<String, dynamic> data, [SetOptions? options]) {
    if (_committed) throw StateError('Batch already committed');
    _touchedPaths.add(documentPath);
    _ops.add(() => db._setDoc(documentPath, data, merge: options?.merge ?? false));
  }

  @override
  void update(String documentPath, Map<String, dynamic> data) {
    if (_committed) throw StateError('Batch already committed');
    _touchedPaths.add(documentPath);
    _ops.add(() => db._updateDoc(documentPath, data));
  }

  @override
  void delete(String documentPath) {
    if (_committed) throw StateError('Batch already committed');
    _touchedPaths.add(documentPath);
    _ops.add(() => db._deleteDoc(documentPath));
  }

  @override
  Future<void> commit() async {
    if (_committed) throw StateError('Batch already committed');
    _committed = true;
    db.stats.batchCommits++;
    for (final op in _ops) {
      op();
    }
    db._notifyListenersForPaths(_touchedPaths);
  }
}

class _FakeMultiFactorPlatform extends MultiFactorPlatform {
  _FakeMultiFactorPlatform(super.auth);
}

class FakeUserPlatform extends UserPlatform {
  final FakeFirebaseAuthPlatform fakeAuth;
  bool deleted = false;
  PigeonUserDetails details;

  FakeUserPlatform(
    this.fakeAuth,
    this.details,
  ) : super(fakeAuth, _FakeMultiFactorPlatform(fakeAuth), details);

  @override
  String get uid => details.userInfo.uid;

  @override
  String? get email => details.userInfo.email;

  @override
  String? get displayName => details.userInfo.displayName;

  @override
  bool get isAnonymous => details.userInfo.isAnonymous;

  @override
  List<UserInfo> get providerData => details.providerData
      .nonNulls
      .map((m) => UserInfo.fromJson(m))
      .toList();

  @override
  Future<void> updateProfile(Map<String, String?> profile) async {
    final nextName = profile.containsKey('displayName')
        ? profile['displayName']
        : displayName;
    final nextPhoto =
        profile.containsKey('photoURL') ? profile['photoURL'] : photoURL;
    details = PigeonUserDetails(
      userInfo: PigeonUserInfo(
        uid: uid,
        email: email,
        displayName: nextName,
        photoUrl: nextPhoto,
        phoneNumber: phoneNumber,
        isAnonymous: isAnonymous,
        isEmailVerified: isEmailVerified,
        tenantId: null,
        providerId: details.userInfo.providerId,
        creationTimestamp: details.userInfo.creationTimestamp,
        lastSignInTimestamp: details.userInfo.lastSignInTimestamp,
        refreshToken: null,
      ),
      providerData: details.providerData,
    );
  }

  Future<void> updateDisplayName(String? displayName) =>
      updateProfile({'displayName': displayName});

  @override
  Future<UserCredentialPlatform> linkWithCredential(AuthCredential credential) async {
    String? credEmail;
    try {
      credEmail = (credential as dynamic).email as String?;
    } catch (_) {
      credEmail = credential.asMap()['email'] as String?;
    }
    details = PigeonUserDetails(
      userInfo: PigeonUserInfo(
        uid: uid,
        email: credEmail ?? 'linked@buddy.app',
        displayName: displayName ?? 'Linked User',
        photoUrl: null,
        phoneNumber: null,
        isAnonymous: false,
        isEmailVerified: true,
        tenantId: null,
        providerId: credential.providerId,
        creationTimestamp: details.userInfo.creationTimestamp,
        lastSignInTimestamp: DateTime.now().millisecondsSinceEpoch,
        refreshToken: null,
      ),
      providerData: [
        {
          'providerId': credential.providerId,
          'uid': uid,
          'email': credEmail ?? 'linked@buddy.app',
          'isAnonymous': false,
          'isEmailVerified': true,
        },
      ],
    );
    return _FakeUserCredentialPlatform(fakeAuth, this);
  }

  @override
  Future<void> delete() async {
    deleted = true;
    fakeAuth.setCurrentUser(null);
  }
}

class _FakeUserCredentialPlatform extends UserCredentialPlatform {
  _FakeUserCredentialPlatform(FirebaseAuthPlatform auth, FakeUserPlatform user)
      : super(auth: auth, user: user);
}

class FakeFirebaseAuthPlatform extends FirebaseAuthPlatform {
  FakeFirebaseAuthPlatform({super.appInstance});

  FakeUserPlatform? _user;
  final _authCtrl = StreamController<UserPlatform?>.broadcast();

  static PigeonUserDetails makeDetails({
    required String uid,
    String? email,
    String? displayName,
    bool isAnonymous = false,
  }) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return PigeonUserDetails(
      userInfo: PigeonUserInfo(
        uid: uid,
        email: email,
        displayName: displayName,
        photoUrl: null,
        phoneNumber: null,
        isAnonymous: isAnonymous,
        isEmailVerified: !isAnonymous,
        tenantId: null,
        providerId: isAnonymous ? 'anonymous' : 'password',
        creationTimestamp: now,
        lastSignInTimestamp: now,
        refreshToken: null,
      ),
      providerData: [
        {
          'providerId': isAnonymous ? 'anonymous' : 'password',
          'uid': uid,
          'email': email,
          'displayName': displayName,
          'isAnonymous': isAnonymous,
          'isEmailVerified': !isAnonymous,
        },
      ],
    );
  }

  void setCurrentUser(FakeUserPlatform? user) {
    _user = user;
    if (!_authCtrl.isClosed) _authCtrl.add(user);
  }

  void setSignedInUid(
    String uid, {
    String? email,
    String? displayName,
    bool isAnonymous = false,
  }) {
    setCurrentUser(
      FakeUserPlatform(
        this,
        makeDetails(
          uid: uid,
          email: email ?? '$uid@buddy.app',
          displayName: displayName ?? uid,
          isAnonymous: isAnonymous,
        ),
      ),
    );
  }

  @override
  FirebaseAuthPlatform delegateFor({required FirebaseApp app}) => this;

  @override
  FirebaseAuthPlatform setInitialValues({
    PigeonUserDetails? currentUser,
    String? languageCode,
  }) =>
      this;

  @override
  UserPlatform? get currentUser => _user;

  @override
  set currentUser(UserPlatform? userPlatform) {
    _user = userPlatform as FakeUserPlatform?;
  }

  @override
  Stream<UserPlatform?> authStateChanges() => _authCtrl.stream;

  @override
  Future<UserCredentialPlatform> signInAnonymously() async {
    final u = FakeUserPlatform(
      this,
      makeDetails(uid: 'guest_uid_1', isAnonymous: true, displayName: 'Guest'),
    );
    setCurrentUser(u);
    return _FakeUserCredentialPlatform(this, u);
  }

  @override
  Future<UserCredentialPlatform> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    final uid = email.split('@').first;
    final u = FakeUserPlatform(
      this,
      makeDetails(uid: uid, email: email, displayName: uid),
    );
    setCurrentUser(u);
    return _FakeUserCredentialPlatform(this, u);
  }

  @override
  Future<void> signOut() async {
    setCurrentUser(null);
  }
}

class FakeRemoteConfigPlatform extends FirebaseRemoteConfigPlatform {
  FakeRemoteConfigPlatform({super.appInstance});

  int fetchAndActivateCalls = 0;
  bool failNextFetch = false;
  RemoteConfigSettings? lastConfigSettings;
  Map<String, dynamic> defaults = {};
  Map<String, dynamic> serverValues = {};
  Map<String, dynamic> activeValues = {};

  @override
  FirebaseRemoteConfigPlatform delegateFor({required FirebaseApp app}) => this;

  @override
  FirebaseRemoteConfigPlatform setInitialValues({
    required Map<dynamic, dynamic> remoteConfigValues,
  }) =>
      this;

  void resetAll() {
    fetchAndActivateCalls = 0;
    failNextFetch = false;
    lastConfigSettings = null;
    defaults.clear();
    serverValues.clear();
    activeValues.clear();
  }

  Object? _rawVal(String key) =>
      activeValues.containsKey(key) ? activeValues[key] : defaults[key];

  @override
  bool getBool(String key) {
    final v = _rawVal(key);
    if (v is bool) return v;
    if (v is String) return v.toLowerCase() == 'true';
    return false;
  }

  @override
  int getInt(String key) {
    final v = _rawVal(key);
    if (v is int) return v;
    if (v is num) return v.toInt();
    if (v is String) return int.tryParse(v) ?? 0;
    return 0;
  }

  @override
  double getDouble(String key) {
    final v = _rawVal(key);
    if (v is num) return v.toDouble();
    if (v is String) return double.tryParse(v) ?? 0.0;
    return 0.0;
  }

  @override
  String getString(String key) {
    final v = _rawVal(key);
    return v?.toString() ?? '';
  }

  @override
  RemoteConfigSettings get settings =>
      lastConfigSettings ??
      RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 60),
        minimumFetchInterval: const Duration(hours: 12),
      );

  @override
  Future<void> setConfigSettings(RemoteConfigSettings remoteConfigSettings) async {
    lastConfigSettings = remoteConfigSettings;
  }

  @override
  Future<void> setDefaults(Map<String, dynamic> defaultParameters) async {
    defaults = Map<String, dynamic>.from(defaultParameters);
  }

  @override
  Future<bool> fetchAndActivate() async {
    fetchAndActivateCalls++;
    if (failNextFetch) {
      throw Exception('Simulated RC fetch error');
    }
    activeValues = Map<String, dynamic>.from(serverValues);
    return true;
  }

  @override
  Map<String, RemoteConfigValue> getAll() {
    final merged = <String, dynamic>{...defaults, ...activeValues};
    return merged.map(
      (k, v) => MapEntry(
        k,
        RemoteConfigValue(
          Uint8List.fromList(utf8.encode(v.toString())),
          activeValues.containsKey(k)
              ? ValueSource.valueRemote
              : ValueSource.valueDefault,
        ),
      ),
    );
  }

  // Note: FirebaseRemoteConfig facade reads via getAll()[key] or getString/getBool/getInt
}

void setupFakeGoogleSignInAndMethodChannels() {
  const gsiChannel = MethodChannel('plugins.flutter.io/google_sign_in');
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(gsiChannel, (call) async {
    if (call.method == 'isSignedIn') return false;
    return null;
  });
  const widgetChannel = MethodChannel('com.faysarukattil.buddy/widget');
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(widgetChannel, (_) async => true);
}
