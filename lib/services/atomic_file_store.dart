import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show MissingPluginException;
import 'package:path_provider/path_provider.dart';

/// Atomic file-backed persistence helper using temp-file write + rename
/// so crash/kill mid-write never corrupts primary state files.
class AtomicFileStore {
  AtomicFileStore._();

  static Future<Directory> Function()? _baseDirProviderForTesting;
  static final Map<String, Future<void>> _writeLocks = {};
  static Map<String, String>? _inMemoryForTesting;

  /// Overrides the root storage directory in tests.
  @visibleForTesting
  static void setBaseDirectoryForTesting(
    Future<Directory> Function()? provider,
  ) {
    _baseDirProviderForTesting = provider;
  }

  /// Uses an in-memory map instead of dart:io in tests (prevents FakeAsync deadlocks
  /// inside `testWidgets` while testing full persistence logic).
  @visibleForTesting
  static void setInMemoryForTesting(bool enabled) {
    _inMemoryForTesting = enabled ? <String, String>{} : null;
  }

  /// Awaits all in-flight atomic file writes (for deterministic test teardown).
  @visibleForTesting
  static Future<void> flushPendingWritesForTesting() async {
    while (_writeLocks.isNotEmpty) {
      await Future.wait(_writeLocks.values.toList()).catchError((_) => <void>[]);
    }
  }

  static Future<Directory?> _resolveBaseDir() async {
    if (_baseDirProviderForTesting != null) {
      return _baseDirProviderForTesting!();
    }
    if (Platform.environment.containsKey('FLUTTER_TEST')) {
      return null;
    }
    try {
      return await getApplicationSupportDirectory();
    } on MissingPluginException {
      // Headless unit test without path_provider registered; callers fall back cleanly.
      return null;
    }
  }

  static Future<File?> resolveFile(String relativePath) async {
    final base = await _resolveBaseDir();
    if (base == null) return null;
    final sep = Platform.pathSeparator;
    final cleanRel = relativePath
        .replaceAll('\\', sep)
        .replaceAll('/', sep)
        .replaceFirst(RegExp('^${RegExp.escape(sep)}+'), '');
    return File('${base.path}$sep$cleanRel');
  }

  /// Atomically writes [content] to [relativePath]:
  /// Serialized per-file so concurrent async writes never race on `<file>.tmp`.
  static Future<File?> writeString(String relativePath, String content) async {
    if (_inMemoryForTesting != null) {
      _inMemoryForTesting![relativePath] = content;
      return null;
    }
    final target = await resolveFile(relativePath);
    if (target == null) return null;

    final key = target.path;
    final previous = _writeLocks[key] ?? Future<void>.value();
    final completer = Completer<void>();
    _writeLocks[key] = completer.future;

    try {
      await previous.catchError((_) {});
      if (!await target.parent.exists()) {
        await target.parent.create(recursive: true);
      }
      final tmp = File('${target.path}.tmp');
      await tmp.writeAsString(content, flush: true);
      try {
        return await tmp.rename(target.path);
      } on FileSystemException {
        if (await target.exists()) {
          await target.delete();
        }
        return await tmp.rename(target.path);
      }
    } finally {
      if (identical(_writeLocks[key], completer.future)) {
        _writeLocks.remove(key);
      }
      completer.complete();
    }
  }

  /// Atomically writes JSON-encodable [data] to [relativePath].
  static Future<File?> writeJson(String relativePath, Object? data) async {
    return writeString(relativePath, jsonEncode(data));
  }

  /// Reads UTF-8 string from [relativePath], or returns null if missing.
  static Future<String?> readString(String relativePath) async {
    if (_inMemoryForTesting != null) {
      return _inMemoryForTesting![relativePath];
    }
    try {
      final target = await resolveFile(relativePath);
      if (target == null || !await target.exists()) return null;
      return await target.readAsString();
    } catch (e) {
      debugPrint('⚠️ AtomicFileStore.readString($relativePath) error: $e');
      return null;
    }
  }

  /// Reads & decodes JSON object from [relativePath], or returns null on miss/corruption.
  static Future<Map<String, dynamic>?> readJsonMap(String relativePath) async {
    final raw = await readString(relativePath);
    if (raw == null || raw.trim().isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) return decoded;
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
      return null;
    } catch (e) {
      debugPrint('⚠️ AtomicFileStore.readJsonMap($relativePath) corrupt JSON: $e');
      return null;
    }
  }

  /// Reads & decodes JSON list from [relativePath], or returns empty list on miss/corruption.
  static Future<List<dynamic>> readJsonList(String relativePath) async {
    final raw = await readString(relativePath);
    if (raw == null || raw.trim().isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) return decoded;
      return const [];
    } catch (e) {
      debugPrint('⚠️ AtomicFileStore.readJsonList($relativePath) corrupt JSON: $e');
      return const [];
    }
  }

  /// Removes [relativePath] and any leftover `.tmp` file.
  static Future<void> delete(String relativePath) async {
    if (_inMemoryForTesting != null) {
      _inMemoryForTesting!.remove(relativePath);
      return;
    }
    try {
      final target = await resolveFile(relativePath);
      if (target == null) return;
      if (await target.exists()) {
        await target.delete();
      }
      final tmp = File('${target.path}.tmp');
      if (await tmp.exists()) {
        await tmp.delete();
      }
    } catch (e) {
      debugPrint('⚠️ AtomicFileStore.delete($relativePath) error: $e');
    }
  }
}
