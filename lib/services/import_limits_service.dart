import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';

import '../utils/app_clock.dart';
import 'atomic_file_store.dart';
import 'user_profile_repository.dart';

/// Validated configuration parameters for CSV import & export budgets.
@immutable
class ImportLimitsConfig {
  final bool importEnabled;
  final int maxRowsPerImport;
  final int maxRowsPerDay;
  final int minSecondsBetweenImports;
  final int commitChunkSize;
  final int chunkDelayMs;
  final int exportMinIntervalSeconds;
  final bool windowedListenerEnabled;
  final int windowDays;

  const ImportLimitsConfig({
    this.importEnabled = defaultImportEnabled,
    this.maxRowsPerImport = defaultMaxRowsPerImport,
    this.maxRowsPerDay = defaultMaxRowsPerDay,
    this.minSecondsBetweenImports = defaultMinSecondsBetweenImports,
    this.commitChunkSize = defaultCommitChunkSize,
    this.chunkDelayMs = defaultChunkDelayMs,
    this.exportMinIntervalSeconds = defaultExportMinIntervalSeconds,
    this.windowedListenerEnabled = defaultWindowedListenerEnabled,
    this.windowDays = defaultWindowDays,
  });

  static const bool defaultImportEnabled = true;
  static const int defaultMaxRowsPerImport = 1000;
  static const int defaultMaxRowsPerDay = 1500;
  static const int defaultMinSecondsBetweenImports = 60;
  static const int defaultCommitChunkSize = 500;
  static const int defaultChunkDelayMs = 0;
  static const int defaultExportMinIntervalSeconds = 3;
  static const bool defaultWindowedListenerEnabled = false;
  static const int defaultWindowDays = 90;
  static const int minWindowDays = 30;
  static const int maxWindowDays = 365;

  /// Hard upper clamp for Remote Config caps so invalid/oversized values cannot blow Spark quota.
  static const int hardMaxRowsCap = 2000;
  static const int hardMaxFirestoreBatchSize = 500;

  factory ImportLimitsConfig.validated({
    bool? importEnabled,
    int? maxRowsPerImport,
    int? maxRowsPerDay,
    int? minSecondsBetweenImports,
    int? commitChunkSize,
    int? chunkDelayMs,
    int? exportMinIntervalSeconds,
    bool? windowedListenerEnabled,
    int? windowDays,
  }) {
    final rowsPerImport = (maxRowsPerImport != null && maxRowsPerImport > 0)
        ? maxRowsPerImport.clamp(1, hardMaxRowsCap)
        : defaultMaxRowsPerImport;
    final rowsPerDay = (maxRowsPerDay != null && maxRowsPerDay > 0)
        ? maxRowsPerDay.clamp(1, hardMaxRowsCap)
        : defaultMaxRowsPerDay;
    final cooldown = (minSecondsBetweenImports != null && minSecondsBetweenImports >= 0)
        ? minSecondsBetweenImports.clamp(0, 3600)
        : defaultMinSecondsBetweenImports;
    final chunkSize = (commitChunkSize != null && commitChunkSize > 0)
        ? commitChunkSize.clamp(10, hardMaxFirestoreBatchSize)
        : defaultCommitChunkSize;
    final chunkDelay = (chunkDelayMs != null && chunkDelayMs >= 0)
        ? chunkDelayMs.clamp(0, 5000)
        : defaultChunkDelayMs;
    final exportMin =
        (exportMinIntervalSeconds != null && exportMinIntervalSeconds >= 0)
            ? exportMinIntervalSeconds.clamp(0, 60)
            : defaultExportMinIntervalSeconds;
    final resolvedWindowDays = (windowDays != null && windowDays > 0)
        ? windowDays.clamp(minWindowDays, maxWindowDays)
        : defaultWindowDays;

    return ImportLimitsConfig(
      importEnabled: importEnabled ?? defaultImportEnabled,
      maxRowsPerImport: rowsPerImport,
      maxRowsPerDay: rowsPerDay,
      minSecondsBetweenImports: cooldown,
      commitChunkSize: chunkSize,
      chunkDelayMs: chunkDelay,
      exportMinIntervalSeconds: exportMin,
      windowedListenerEnabled:
          windowedListenerEnabled ?? defaultWindowedListenerEnabled,
      windowDays: resolvedWindowDays,
    );
  }
}

/// Result of checking import eligibility against Remote Config + budget + cooldown.
@immutable
class ImportEligibility {
  final bool canImportFull;
  final bool canImportPartial;
  final bool importDisabled;
  final int cooldownRemainingSeconds;
  final int usedToday;
  final int dailyCap;
  final int perImportCap;
  final int remainingDailyBudget;
  final int maxAllowedNow;
  final int requestedRows;

  const ImportEligibility({
    required this.canImportFull,
    required this.canImportPartial,
    required this.importDisabled,
    required this.cooldownRemainingSeconds,
    required this.usedToday,
    required this.dailyCap,
    required this.perImportCap,
    required this.remainingDailyBudget,
    required this.maxAllowedNow,
    required this.requestedRows,
  });

  bool get isDailyBudgetExhausted => remainingDailyBudget <= 0;
  bool get isOverCap => !importDisabled && cooldownRemainingSeconds <= 0 && requestedRows > maxAllowedNow;
}

/// Manages Firebase Remote Config limits, daily import quotas (`local + users/{uid}.importUsage.<yyyy-MM-dd>`),
/// import cooldowns, export debouncing, and atomic local usage persistence.
class ImportLimitsService {
  ImportLimitsService._();

  static final ImportLimitsService instance = ImportLimitsService._();

  static String _safeUidSegment(String uid) =>
      uid.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');

  static String _budgetFilePathFor(String uid) => uid.isEmpty
      ? 'import_state/import_budget_state.json'
      : 'import_state/${_safeUidSegment(uid)}_import_budget_state.json';

  static const Duration minimumFetchInterval = Duration(hours: 1);

  static const String rcKeyImportEnabled = 'import_enabled';
  static const String rcKeyMaxRowsPerImport = 'import_max_rows_per_import';
  static const String rcKeyMaxRowsPerDay = 'import_max_rows_per_day';
  static const String rcKeyMinSecondsBetween = 'import_min_seconds_between';
  static const String rcKeyChunkSize = 'import_chunk_size';
  static const String rcKeyChunkDelayMs = 'import_chunk_delay_ms';
  static const String rcKeyExportMinInterval = 'export_min_interval_seconds';
  static const String rcKeyWindowedListenerEnabled = 'windowed_listener_enabled';
  static const String rcKeyWindowDays = 'window_days';

  /// Shared Remote Config defaults map containing both import limits & global parsing keys
  /// so calling `setDefaults` from either service never clobbers the other.
  static Map<String, Object> get combinedRemoteConfigDefaults => {
        'enable_global_native_parsing': false,
        'global_parsing_countries': '',
        'global_parsing_rules_json': '',
        rcKeyImportEnabled: ImportLimitsConfig.defaultImportEnabled,
        rcKeyMaxRowsPerImport: ImportLimitsConfig.defaultMaxRowsPerImport,
        rcKeyMaxRowsPerDay: ImportLimitsConfig.defaultMaxRowsPerDay,
        rcKeyMinSecondsBetween:
            ImportLimitsConfig.defaultMinSecondsBetweenImports,
        rcKeyChunkSize: ImportLimitsConfig.defaultCommitChunkSize,
        rcKeyChunkDelayMs: ImportLimitsConfig.defaultChunkDelayMs,
        rcKeyExportMinInterval:
            ImportLimitsConfig.defaultExportMinIntervalSeconds,
        rcKeyWindowedListenerEnabled:
            ImportLimitsConfig.defaultWindowedListenerEnabled,
        rcKeyWindowDays: ImportLimitsConfig.defaultWindowDays,
      };

  ImportLimitsConfig _config = const ImportLimitsConfig();
  bool _remoteConfigLoaded = false;
  DateTime? _lastFetchAttemptAt;
  DateTime? _lastExportAt;

  ImportLimitsConfig? _configOverrideForTesting;
  String? _uidOverrideForTesting;
  FirebaseRemoteConfig? _remoteConfigOverrideForTesting;

  /// Reactive notifier emitted whenever [windowedListenerEnabled] or [windowDays]
  /// changes (via Remote Config refresh or tests) so the repository can swap listeners live.
  final ValueNotifier<({bool enabled, int windowDays})> windowConfigNotifier =
      ValueNotifier<({bool enabled, int windowDays})>((
    enabled: ImportLimitsConfig.defaultWindowedListenerEnabled,
    windowDays: ImportLimitsConfig.defaultWindowDays,
  ));

  ImportLimitsConfig get config => _configOverrideForTesting ?? _config;
  DateTime? get lastFetchAttemptAt => _lastFetchAttemptAt;

  void _emitWindowConfigIfChanged() {
    final effective = config;
    final next = (
      enabled: effective.windowedListenerEnabled,
      windowDays: effective.windowDays,
    );
    if (windowConfigNotifier.value != next) {
      windowConfigNotifier.value = next;
    }
  }

  @visibleForTesting
  void setConfigForTesting(ImportLimitsConfig? override) {
    _configOverrideForTesting = override;
    _emitWindowConfigIfChanged();
  }

  @visibleForTesting
  void setUidForTesting(String? uid) {
    _uidOverrideForTesting = uid;
  }

  @visibleForTesting
  void setRemoteConfigForTesting(FirebaseRemoteConfig? remoteConfig) {
    _remoteConfigOverrideForTesting = remoteConfig;
  }

  @visibleForTesting
  void resetForTesting() {
    _config = const ImportLimitsConfig();
    _configOverrideForTesting = null;
    _uidOverrideForTesting = null;
    _remoteConfigOverrideForTesting = null;
    _remoteConfigLoaded = false;
    _lastFetchAttemptAt = null;
    _lastExportAt = null;
    _emitWindowConfigIfChanged();
  }

  /// Clears transient session state (cooldown/export debounce) on sign-out / account switch.
  void resetSession() {
    _lastExportAt = null;
  }

  /// Removes persisted budget state for [uid] (used on account deletion).
  Future<void> clearAllStateForUid(String uid) async {
    resetSession();
    if (uid.isEmpty) return;
    await AtomicFileStore.delete(_budgetFilePathFor(uid));
  }

  String? get _currentUid {
    if (_uidOverrideForTesting != null) return _uidOverrideForTesting;
    try {
      return FirebaseAuth.instance.currentUser?.uid;
    } catch (_) {
      return null;
    }
  }

  static String formatDateKey(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Loads Remote Config values on app start or on resume (at most once per hour),
  /// with safe in-app defaults whenever fetching fails or is throttled.
  Future<ImportLimitsConfig> refreshFromRemoteConfig({
    FirebaseRemoteConfig? remoteConfig,
    bool onResume = false,
    bool force = false,
  }) async {
    if (_configOverrideForTesting != null) return _configOverrideForTesting!;
    try {
      final rc =
          remoteConfig ?? _remoteConfigOverrideForTesting ?? FirebaseRemoteConfig.instance;
      try {
        await rc.setConfigSettings(
          RemoteConfigSettings(
            fetchTimeout: const Duration(seconds: 8),
            minimumFetchInterval: minimumFetchInterval,
          ),
        );
      } catch (_) {}
      await rc.setDefaults(combinedRemoteConfigDefaults);

      final now = AppClock.now();
      final elapsed = _lastFetchAttemptAt == null
          ? null
          : now.difference(_lastFetchAttemptAt!);
      final isWithinHourlyWindow =
          elapsed != null && elapsed >= Duration.zero && elapsed < minimumFetchInterval;
      final shouldFetch = force ||
          (!onResume && !_remoteConfigLoaded) ||
          (!isWithinHourlyWindow);

      if (shouldFetch) {
        _lastFetchAttemptAt = now;
        try {
          await rc.fetchAndActivate().timeout(
                const Duration(seconds: 6),
                onTimeout: () => false,
              );
        } catch (_) {}
        _remoteConfigLoaded = true;
      }

      _config = parseRemoteConfigValues(
        importEnabled: rc.getBool(rcKeyImportEnabled),
        maxRowsPerImport: rc.getInt(rcKeyMaxRowsPerImport),
        maxRowsPerDay: rc.getInt(rcKeyMaxRowsPerDay),
        minSecondsBetweenImports: rc.getInt(rcKeyMinSecondsBetween),
        commitChunkSize: rc.getInt(rcKeyChunkSize),
        chunkDelayMs: rc.getInt(rcKeyChunkDelayMs),
        exportMinIntervalSeconds: rc.getInt(rcKeyExportMinInterval),
        windowedListenerEnabled: rc.getBool(rcKeyWindowedListenerEnabled),
        windowDays: rc.getInt(rcKeyWindowDays),
      );
    } catch (e) {
      debugPrint('⚠️ ImportLimitsService RC fallback to defaults: $e');
      _config = const ImportLimitsConfig();
    }
    _emitWindowConfigIfChanged();
    return _config;
  }

  @visibleForTesting
  static ImportLimitsConfig parseRemoteConfigValues({
    bool? importEnabled,
    int? maxRowsPerImport,
    int? maxRowsPerDay,
    int? minSecondsBetweenImports,
    int? commitChunkSize,
    int? chunkDelayMs,
    int? exportMinIntervalSeconds,
    bool? windowedListenerEnabled,
    int? windowDays,
  }) {
    return ImportLimitsConfig.validated(
      importEnabled: importEnabled,
      maxRowsPerImport: maxRowsPerImport,
      maxRowsPerDay: maxRowsPerDay,
      minSecondsBetweenImports: minSecondsBetweenImports,
      commitChunkSize: commitChunkSize,
      chunkDelayMs: chunkDelayMs,
      exportMinIntervalSeconds: exportMinIntervalSeconds,
      windowedListenerEnabled: windowedListenerEnabled,
      windowDays: windowDays,
    );
  }

  Future<Map<String, dynamic>> _readLocalState(String todayKey, String uid) async {
    final map = await AtomicFileStore.readJsonMap(_budgetFilePathFor(uid));
    if (map == null) {
      return {
        'uid': uid,
        'dateKey': todayKey,
        'usedToday': 0,
        'lastImportAtIso': null,
      };
    }
    final storedUid = map['uid'] as String? ?? '';
    final storedDate = map['dateKey'] as String? ?? '';
    if (storedUid != uid && uid.isNotEmpty) {
      return {
        'uid': uid,
        'dateKey': todayKey,
        'usedToday': 0,
        'lastImportAtIso': null,
      };
    }
    if (storedDate != todayKey) {
      // New calendar day: reset daily count while preserving cooldown timestamp across midnight
      return {
        'uid': uid,
        'dateKey': todayKey,
        'usedToday': 0,
        'lastImportAtIso': map['lastImportAtIso'],
      };
    }
    return map;
  }

  /// Returns `max(localUsedToday, remoteUsedToday)` and remaining cooldown seconds.
  Future<({int usedToday, int cooldownRemainingSeconds})> getUsageSnapshot({
    String? uidOverride,
  }) async {
    final uid = uidOverride ?? _currentUid ?? '';
    final now = AppClock.now();
    final todayKey = formatDateKey(now);
    final local = await _readLocalState(todayKey, uid);
    int localUsed = (local['usedToday'] as num?)?.toInt() ?? 0;

    int remoteUsed = 0;
    if (uid.isNotEmpty) {
      try {
        final profile = await UserProfileRepository.instance.ensureLoaded(uid);
        final usageMap = profile?['importUsage'];
        if (usageMap is Map) {
          remoteUsed = (usageMap[todayKey] as num?)?.toInt() ?? 0;
        }
      } catch (_) {}
    }

    final effectiveUsed = localUsed > remoteUsed ? localUsed : remoteUsed;
    if (effectiveUsed > localUsed) {
      await AtomicFileStore.writeJson(_budgetFilePathFor(uid), {
        ...local,
        'uid': uid,
        'dateKey': todayKey,
        'usedToday': effectiveUsed,
      });
    }

    int cooldownRemaining = 0;
    final lastIso = local['lastImportAtIso'] as String?;
    if (lastIso != null) {
      final lastDt = DateTime.tryParse(lastIso);
      if (lastDt != null) {
        final elapsed = now.difference(lastDt).inSeconds;
        final requiredCooldown = config.minSecondsBetweenImports;
        if (elapsed >= 0 && elapsed < requiredCooldown) {
          cooldownRemaining = requiredCooldown - elapsed;
        }
      }
    }

    return (
      usedToday: effectiveUsed,
      cooldownRemainingSeconds: cooldownRemaining,
    );
  }

  /// Evaluates whether [rowCount] rows can be imported right now.
  Future<ImportEligibility> evaluateEligibility(
    int rowCount, {
    String? uidOverride,
  }) async {
    final cfg = config;
    final snap = await getUsageSnapshot(uidOverride: uidOverride);
    final remainingDaily =
        (cfg.maxRowsPerDay - snap.usedToday).clamp(0, cfg.maxRowsPerDay);
    final maxAllowedNow =
        remainingDaily < cfg.maxRowsPerImport ? remainingDaily : cfg.maxRowsPerImport;

    final disabled = !cfg.importEnabled;
    final inCooldown = snap.cooldownRemainingSeconds > 0;
    final canFull =
        !disabled && !inCooldown && rowCount > 0 && rowCount <= maxAllowedNow;
    final canPartial =
        !disabled && !inCooldown && maxAllowedNow > 0 && rowCount > maxAllowedNow;

    return ImportEligibility(
      canImportFull: canFull,
      canImportPartial: canPartial,
      importDisabled: disabled,
      cooldownRemainingSeconds: snap.cooldownRemainingSeconds,
      usedToday: snap.usedToday,
      dailyCap: cfg.maxRowsPerDay,
      perImportCap: cfg.maxRowsPerImport,
      remainingDailyBudget: remainingDaily,
      maxAllowedNow: maxAllowedNow,
      requestedRows: rowCount,
    );
  }

  /// Reserves [rowCount] slots BEFORE the first Firestore chunk write and
  /// prunes `importUsage` keys older than 7 days in the same update.
  Future<void> reserveBudget(int rowCount, {String? uidOverride}) async {
    if (rowCount <= 0) return;
    final uid = uidOverride ?? _currentUid ?? '';
    final now = AppClock.now();
    final todayKey = formatDateKey(now);
    final local = await _readLocalState(todayKey, uid);
    final prev = (local['usedToday'] as num?)?.toInt() ?? 0;

    await AtomicFileStore.writeJson(_budgetFilePathFor(uid), {
      'uid': uid,
      'dateKey': todayKey,
      'usedToday': prev + rowCount,
      'lastImportAtIso': now.toIso8601String(),
    });

    if (uid.isNotEmpty) {
      final expiredKeys = await _findExpiredUsageKeys(uid, now);
      try {
        await UserProfileRepository.instance.incrementUsageAndPrune(
          uid,
          dateKey: todayKey,
          delta: rowCount,
          expiredKeys: expiredKeys,
        );
      } catch (e) {
        debugPrint('⚠️ ImportLimitsService.reserveBudget remote sync error: $e');
      }
    }
  }

  /// Adjusts daily usage downward when an import is cancelled or fails before
  /// saving all reserved rows. Undo intentionally NEVER calls this method.
  Future<void> refundUncommitted(
    int uncommittedRows, {
    String? uidOverride,
  }) async {
    if (uncommittedRows <= 0) return;
    final uid = uidOverride ?? _currentUid ?? '';
    final now = AppClock.now();
    final todayKey = formatDateKey(now);
    final local = await _readLocalState(todayKey, uid);
    final prev = (local['usedToday'] as num?)?.toInt() ?? 0;
    final nextLocal = (prev - uncommittedRows).clamp(0, 1000000);

    await AtomicFileStore.writeJson(_budgetFilePathFor(uid), {
      ...local,
      'uid': uid,
      'dateKey': todayKey,
      'usedToday': nextLocal,
    });

    if (uid.isNotEmpty) {
      final delta = -(prev - nextLocal > 0 ? uncommittedRows : prev);
      if (delta < 0) {
        try {
          await UserProfileRepository.instance.incrementUsageAndPrune(
            uid,
            dateKey: todayKey,
            delta: delta,
          );
        } catch (e) {
          debugPrint('⚠️ ImportLimitsService.refundUncommitted error: $e');
        }
      }
    }
  }

  Future<List<String>> _findExpiredUsageKeys(String uid, DateTime now) async {
    try {
      final cached = UserProfileRepository.instance.cachedData;
      final usageMap = cached?['importUsage'];
      if (usageMap is! Map) return const [];
      final cutoff = DateTime(now.year, now.month, now.day)
          .subtract(const Duration(days: 7));
      final expired = <String>[];
      for (final rawKey in usageMap.keys) {
        final key = rawKey.toString();
        final parsed = DateTime.tryParse(key);
        if (parsed != null && parsed.isBefore(cutoff)) {
          expired.add(key);
        }
      }
      return expired;
    } catch (_) {
      return const [];
    }
  }

  /// Checks whether enough time (`exportMinIntervalSeconds`, default 3s) has
  /// elapsed since the previous export. If allowed, records the timestamp.
  bool tryAcquireExportSlot() {
    final now = AppClock.now();
    final minSeconds = config.exportMinIntervalSeconds;
    if (_lastExportAt != null && minSeconds > 0) {
      final elapsedMs = now.difference(_lastExportAt!).inMilliseconds;
      if (elapsedMs >= 0 && elapsedMs < minSeconds * 1000) {
        return false;
      }
    }
    _lastExportAt = now;
    return true;
  }

  int remainingExportCooldownSeconds() {
    final now = AppClock.now();
    final minSeconds = config.exportMinIntervalSeconds;
    if (_lastExportAt == null || minSeconds <= 0) return 0;
    final elapsedMs = now.difference(_lastExportAt!).inMilliseconds;
    final remainingMs = minSeconds * 1000 - elapsedMs;
    if (remainingMs <= 0) return 0;
    return (remainingMs / 1000).ceil();
  }
}
