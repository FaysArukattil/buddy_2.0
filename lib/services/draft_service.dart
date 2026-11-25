import 'dart:async';

import 'package:flutter/foundation.dart';

import 'atomic_file_store.dart';

/// Persists form drafts atomically with a 500ms debounce so interrupted Add
/// Transaction and Add Debt sessions can be resumed without losing user input.
class DraftService {
  DraftService._();

  static const String _txnDraftPath = 'drafts/add_transaction_draft.json';
  static const String _debtDraftPath = 'drafts/add_debt_draft.json';

  static Timer? _txnTimer;
  static Timer? _debtTimer;

  static void scheduleTransactionDraft(
    Map<String, dynamic> draft, {
    Duration debounce = const Duration(milliseconds: 500),
  }) {
    _txnTimer?.cancel();
    _txnTimer = Timer(debounce, () {
      unawaited(saveTransactionDraftNow(draft));
    });
  }

  static Future<void> saveTransactionDraftNow(
    Map<String, dynamic> draft,
  ) async {
    _txnTimer?.cancel();
    final amountStr = (draft['amount'] as String? ?? '').trim();
    final noteStr = (draft['note'] as String? ?? '').trim();
    if (amountStr.isEmpty && noteStr.isEmpty) {
      await clearTransactionDraft();
      return;
    }
    try {
      await AtomicFileStore.writeJson(_txnDraftPath, {
        ...draft,
        'savedAt': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      debugPrint('⚠️ DraftService.saveTransactionDraftNow error: $e');
    }
  }

  static Future<Map<String, dynamic>?> loadTransactionDraft() async {
    final map = await AtomicFileStore.readJsonMap(_txnDraftPath);
    if (map == null) return null;
    final amount = (map['amount'] as String? ?? '').trim();
    final note = (map['note'] as String? ?? '').trim();
    if (amount.isEmpty && note.isEmpty) return null;
    return map;
  }

  static Future<void> clearTransactionDraft() async {
    _txnTimer?.cancel();
    await AtomicFileStore.delete(_txnDraftPath);
  }

  static void scheduleDebtDraft(
    Map<String, dynamic> draft, {
    Duration debounce = const Duration(milliseconds: 500),
  }) {
    _debtTimer?.cancel();
    _debtTimer = Timer(debounce, () {
      unawaited(saveDebtDraftNow(draft));
    });
  }

  static Future<void> saveDebtDraftNow(Map<String, dynamic> draft) async {
    _debtTimer?.cancel();
    final person = (draft['personName'] as String? ?? '').trim();
    final amount = (draft['amount'] as String? ?? '').trim();
    final note = (draft['note'] as String? ?? '').trim();
    if (person.isEmpty && amount.isEmpty && note.isEmpty) {
      await clearDebtDraft();
      return;
    }
    try {
      await AtomicFileStore.writeJson(_debtDraftPath, {
        ...draft,
        'savedAt': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      debugPrint('⚠️ DraftService.saveDebtDraftNow error: $e');
    }
  }

  static Future<Map<String, dynamic>?> loadDebtDraft() async {
    final map = await AtomicFileStore.readJsonMap(_debtDraftPath);
    if (map == null) return null;
    final person = (map['personName'] as String? ?? '').trim();
    final amount = (map['amount'] as String? ?? '').trim();
    final note = (map['note'] as String? ?? '').trim();
    if (person.isEmpty && amount.isEmpty && note.isEmpty) return null;
    return map;
  }

  static Future<void> clearDebtDraft() async {
    _debtTimer?.cancel();
    await AtomicFileStore.delete(_debtDraftPath);
  }

  @visibleForTesting
  static void cancelPendingTimers() {
    _txnTimer?.cancel();
    _debtTimer?.cancel();
  }
}
