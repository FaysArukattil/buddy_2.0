import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import 'atomic_file_store.dart';
import 'transaction_repository.dart';

/// Persists form drafts atomically per-UID with a 500ms debounce so interrupted
/// Add Transaction and Add Debt sessions resume safely without cross-account leaks.
class DraftService {
  DraftService._();

  static const int isolateOffloadThreshold = 2000;

  static String? Function()? uidProviderForTesting;
  static Timer? _txnTimer;
  static Timer? _debtTimer;

  static String? resolveCurrentUid([String? uidOverride]) {
    if (uidOverride != null) {
      return uidOverride.isEmpty ? null : uidOverride;
    }
    if (uidProviderForTesting != null) {
      return uidProviderForTesting!();
    }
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

  static String _txnDraftPathFor(String uid) =>
      'drafts/${_safeUidSegment(uid)}_add_transaction_draft.json';

  static String _debtDraftPathFor(String uid) =>
      'drafts/${_safeUidSegment(uid)}_add_debt_draft.json';

  static void scheduleTransactionDraft(
    Map<String, dynamic> draft, {
    Duration debounce = const Duration(milliseconds: 500),
    String? uidOverride,
  }) {
    final capturedUid = resolveCurrentUid(uidOverride);
    if (capturedUid == null || capturedUid.isEmpty) return;
    _txnTimer?.cancel();
    _txnTimer = Timer(debounce, () {
      // Ignore if account changed or signed out before debounce fired
      if (resolveCurrentUid(uidOverride) != capturedUid) return;
      unawaited(saveTransactionDraftNow(draft, uidOverride: capturedUid));
    });
  }

  static Future<void> saveTransactionDraftNow(
    Map<String, dynamic> draft, {
    String? uidOverride,
  }) async {
    _txnTimer?.cancel();
    final uid = resolveCurrentUid(uidOverride);
    if (uid == null || uid.isEmpty) return;

    final amountStr = (draft['amount'] as String? ?? '').trim();
    final noteStr = (draft['note'] as String? ?? '').trim();
    if (amountStr.isEmpty && noteStr.isEmpty) {
      await clearTransactionDraft(uidOverride: uid);
      return;
    }
    try {
      await AtomicFileStore.writeJson(_txnDraftPathFor(uid), {
        ...draft,
        'uid': uid,
        'savedAt': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      debugPrint('⚠️ DraftService.saveTransactionDraftNow error: $e');
    }
  }

  static Future<Map<String, dynamic>?> loadTransactionDraft({
    String? uidOverride,
  }) async {
    final uid = resolveCurrentUid(uidOverride);
    if (uid == null || uid.isEmpty) return null;
    final map = await AtomicFileStore.readJsonMap(_txnDraftPathFor(uid));
    if (map == null) return null;
    final storedUid = map['uid'] as String?;
    if (storedUid != null && storedUid.isNotEmpty && storedUid != uid) {
      return null;
    }
    final amount = (map['amount'] as String? ?? '').trim();
    final note = (map['note'] as String? ?? '').trim();
    if (amount.isEmpty && note.isEmpty) return null;
    return map;
  }

  static Future<void> clearTransactionDraft({String? uidOverride}) async {
    _txnTimer?.cancel();
    final uid = resolveCurrentUid(uidOverride);
    if (uid == null || uid.isEmpty) return;
    await AtomicFileStore.delete(_txnDraftPathFor(uid));
  }

  static void scheduleDebtDraft(
    Map<String, dynamic> draft, {
    Duration debounce = const Duration(milliseconds: 500),
    String? uidOverride,
  }) {
    final capturedUid = resolveCurrentUid(uidOverride);
    if (capturedUid == null || capturedUid.isEmpty) return;
    _debtTimer?.cancel();
    _debtTimer = Timer(debounce, () {
      if (resolveCurrentUid(uidOverride) != capturedUid) return;
      unawaited(saveDebtDraftNow(draft, uidOverride: capturedUid));
    });
  }

  static Future<void> saveDebtDraftNow(
    Map<String, dynamic> draft, {
    String? uidOverride,
  }) async {
    _debtTimer?.cancel();
    final uid = resolveCurrentUid(uidOverride);
    if (uid == null || uid.isEmpty) return;

    final person = (draft['personName'] as String? ?? '').trim();
    final amount = (draft['amount'] as String? ?? '').trim();
    final note = (draft['note'] as String? ?? '').trim();
    if (person.isEmpty && amount.isEmpty && note.isEmpty) {
      await clearDebtDraft(uidOverride: uid);
      return;
    }
    try {
      await AtomicFileStore.writeJson(_debtDraftPathFor(uid), {
        ...draft,
        'uid': uid,
        'savedAt': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      debugPrint('⚠️ DraftService.saveDebtDraftNow error: $e');
    }
  }

  static Future<Map<String, dynamic>?> loadDebtDraft({
    String? uidOverride,
  }) async {
    final uid = resolveCurrentUid(uidOverride);
    if (uid == null || uid.isEmpty) return null;
    final map = await AtomicFileStore.readJsonMap(_debtDraftPathFor(uid));
    if (map == null) return null;
    final storedUid = map['uid'] as String?;
    if (storedUid != null && storedUid.isNotEmpty && storedUid != uid) {
      return null;
    }
    final person = (map['personName'] as String? ?? '').trim();
    final amount = (map['amount'] as String? ?? '').trim();
    final note = (map['note'] as String? ?? '').trim();
    if (person.isEmpty && amount.isEmpty && note.isEmpty) return null;
    return map;
  }

  static Future<void> clearDebtDraft({String? uidOverride}) async {
    _debtTimer?.cancel();
    final uid = resolveCurrentUid(uidOverride);
    if (uid == null || uid.isEmpty) return;
    await AtomicFileStore.delete(_debtDraftPathFor(uid));
  }

  /// Cancels any pending timers on sign-out / account switch without touching another user's files.
  static Future<void> resetSession() async {
    cancelPendingTimers();
  }

  /// Permanently removes all draft files belonging to [uid] (used on account deletion).
  static Future<void> clearAllForUid(String uid) async {
    cancelPendingTimers();
    if (uid.isEmpty) return;
    await AtomicFileStore.delete(_txnDraftPathFor(uid));
    await AtomicFileStore.delete(_debtDraftPathFor(uid));
  }

  @visibleForTesting
  static void cancelPendingTimers() {
    _txnTimer?.cancel();
    _txnTimer = null;
    _debtTimer?.cancel();
    _debtTimer = null;
  }
}
