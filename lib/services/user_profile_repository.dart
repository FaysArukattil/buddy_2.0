import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

/// Backend abstraction for `users/{uid}` document operations so production
/// shares one Firestore read/listener while tests can inject a counting fake.
abstract class UserProfileBackend {
  Stream<Map<String, dynamic>?> watchProfile(String uid);
  Future<Map<String, dynamic>?> getProfile(
    String uid, {
    bool cacheOnly = false,
  });
  Future<void> mergeProfile(String uid, Map<String, dynamic> data);
  Future<void> incrementUsageAndPrune(
    String uid, {
    required String dateKey,
    required int delta,
    List<String> expiredKeys = const [],
  });
}

class CloudFirestoreUserProfileBackend implements UserProfileBackend {
  CloudFirestoreUserProfileBackend([FirebaseFirestore? db]) : _db = db;

  final FirebaseFirestore? _db;
  FirebaseFirestore get _firestore => _db ?? FirebaseFirestore.instance;

  DocumentReference<Map<String, dynamic>> _doc(String uid) =>
      _firestore.collection('users').doc(uid);

  @override
  Stream<Map<String, dynamic>?> watchProfile(String uid) {
    return _doc(uid).snapshots().map((snap) => snap.data());
  }

  @override
  Future<Map<String, dynamic>?> getProfile(
    String uid, {
    bool cacheOnly = false,
  }) async {
    final snap = await _doc(uid).get(
      GetOptions(source: cacheOnly ? Source.cache : Source.serverAndCache),
    );
    return snap.data();
  }

  @override
  Future<void> mergeProfile(String uid, Map<String, dynamic> data) async {
    await _doc(uid).set(data, SetOptions(merge: true));
  }

  @override
  Future<void> incrementUsageAndPrune(
    String uid, {
    required String dateKey,
    required int delta,
    List<String> expiredKeys = const [],
  }) async {
    final payload = <String, dynamic>{
      'importUsage': {
        dateKey: FieldValue.increment(delta),
        for (final oldKey in expiredKeys) oldKey: FieldValue.delete(),
      },
    };
    await _doc(uid).set(payload, SetOptions(merge: true));
  }
}

/// Single shared `users/{uid}` cache + listener consumed by PreferenceService,
/// CurrencyService, LocaleService, AuthService, and ImportLimitsService.
/// Replaces separate per-service `.get()` calls with 1 shared listen/read.
class UserProfileRepository {
  UserProfileRepository._();

  static final UserProfileRepository instance = UserProfileRepository._();

  UserProfileBackend? _backend;
  UserProfileBackend get backend =>
      _backend ??= CloudFirestoreUserProfileBackend();

  String? _listeningUid;
  int _listenEpoch = 0;
  StreamSubscription<Map<String, dynamic>?>? _sub;
  Map<String, dynamic>? _cachedData;
  bool _hasLoadedForCurrentUid = false;
  Future<Map<String, dynamic>?>? _inFlightLoad;
  Completer<Map<String, dynamic>?>? _initialEmissionCompleter;

  final StreamController<Map<String, dynamic>?> _controller =
      StreamController<Map<String, dynamic>?>.broadcast();

  Stream<Map<String, dynamic>?> get stream => _controller.stream;

  Map<String, dynamic>? get cachedData =>
      _cachedData == null ? null : Map<String, dynamic>.unmodifiable(_cachedData!);

  String? get activeUid => _listeningUid;

  @visibleForTesting
  void setBackendForTesting(UserProfileBackend? testBackend) {
    _backend = testBackend;
    reset();
  }

  /// Starts a single shared snapshot listener for [uid] (idempotent per uid).
  void startListening(String uid) {
    if (uid.isEmpty) return;
    if (_listeningUid == uid && _sub != null) return;

    unawaited(_sub?.cancel());
    _sub = null;
    _listenEpoch++;
    _listeningUid = uid;
    _cachedData = null;
    _hasLoadedForCurrentUid = false;
    _inFlightLoad = null;
    _initialEmissionCompleter = Completer<Map<String, dynamic>?>();

    final expectedUid = uid;
    final epoch = _listenEpoch;
    try {
      _sub = backend.watchProfile(uid).listen(
        (data) {
          if (_listeningUid != expectedUid || _listenEpoch != epoch) return;
          _cachedData = data == null ? null : Map<String, dynamic>.from(data);
          _hasLoadedForCurrentUid = true;
          if (_initialEmissionCompleter != null &&
              !_initialEmissionCompleter!.isCompleted) {
            _initialEmissionCompleter!.complete(_cachedData);
          }
          if (!_controller.isClosed) {
            _controller.add(_cachedData);
          }
        },
        onError: (Object e) {
          if (_listeningUid != expectedUid || _listenEpoch != epoch) return;
          debugPrint('⚠️ UserProfileRepository listener error: $e');
          if (_initialEmissionCompleter != null &&
              !_initialEmissionCompleter!.isCompleted) {
            _initialEmissionCompleter!.complete(_cachedData);
          }
        },
      );
    } catch (e) {
      debugPrint('⚠️ UserProfileRepository startListening error: $e');
      if (_initialEmissionCompleter != null &&
          !_initialEmissionCompleter!.isCompleted) {
        _initialEmissionCompleter!.complete(null);
      }
    }
  }

  /// Returns cached `users/{uid}` data without issuing extra Firestore reads.
  /// Concurrent cold callers share a single in-flight listener/cache await.
  Future<Map<String, dynamic>?> ensureLoaded(
    String uid, {
    Duration timeout = const Duration(seconds: 3),
  }) async {
    if (uid.isEmpty) return null;
    if (_listeningUid != uid || _sub == null) {
      startListening(uid);
    }
    if (_hasLoadedForCurrentUid) {
      return cachedData;
    }
    if (_inFlightLoad != null) {
      return _inFlightLoad!;
    }

    _inFlightLoad = _awaitInitialLoad(uid, timeout).whenComplete(() {
      _inFlightLoad = null;
    });
    return _inFlightLoad!;
  }

  Future<Map<String, dynamic>?> _awaitInitialLoad(
    String uid,
    Duration timeout,
  ) async {
    final epoch = _listenEpoch;
    try {
      final completer = _initialEmissionCompleter;
      if (completer != null) {
        await completer.future.timeout(timeout);
        if (_listeningUid != uid || _listenEpoch != epoch) return null;
        return cachedData;
      }
    } catch (_) {
      // Timed out waiting for server listener — try local persistence cache only.
    }

    if (_listeningUid != uid || _listenEpoch != epoch) return null;

    try {
      final cacheDoc = await backend.getProfile(uid, cacheOnly: true);
      if (_listeningUid != uid || _listenEpoch != epoch) return null;
      if (cacheDoc != null) {
        _cachedData = Map<String, dynamic>.from(cacheDoc);
        _hasLoadedForCurrentUid = true;
        return cachedData;
      }
    } catch (_) {}

    return (_listeningUid == uid && _listenEpoch == epoch) ? cachedData : null;
  }

  /// Merges [fields] into `users/{uid}` and updates local cache immediately.
  Future<void> mergeFields(String uid, Map<String, dynamic> fields) async {
    if (uid.isEmpty) return;
    if (_listeningUid == uid) {
      final next = <String, dynamic>{...?_cachedData, ...fields};
      _cachedData = next;
      _hasLoadedForCurrentUid = true;
    }
    await backend.mergeProfile(uid, fields);
  }

  /// Atomically increments daily `importUsage.<dateKey>` in Firestore and prunes
  /// stale day keys in the same `set(merge: true)` call.
  Future<void> incrementUsageAndPrune(
    String uid, {
    required String dateKey,
    required int delta,
    List<String> expiredKeys = const [],
  }) async {
    if (uid.isEmpty) return;
    if (_listeningUid == uid) {
      final currentMap = <String, dynamic>{
        ...(_cachedData?['importUsage'] as Map<String, dynamic>? ?? const {}),
      };
      final prev = (currentMap[dateKey] as num?)?.toInt() ?? 0;
      final nextVal = prev + delta;
      currentMap[dateKey] = nextVal < 0 ? 0 : nextVal;
      for (final k in expiredKeys) {
        currentMap.remove(k);
      }
      _cachedData = <String, dynamic>{
        ...?_cachedData,
        'importUsage': currentMap,
      };
    }
    await backend.incrementUsageAndPrune(
      uid,
      dateKey: dateKey,
      delta: delta,
      expiredKeys: expiredKeys,
    );
  }

  /// Stops active listener and resets in-memory profile state cleanly.
  Future<void> reset() async {
    _listenEpoch++;
    await _sub?.cancel();
    _sub = null;
    _listeningUid = null;
    _cachedData = null;
    _hasLoadedForCurrentUid = false;
    _inFlightLoad = null;
    _initialEmissionCompleter = null;
  }
}
