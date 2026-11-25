import 'package:flutter/foundation.dart';

/// Immutable snapshot of local-to-cloud sync status derived from Firestore metadata.
@immutable
class SyncStatusSnapshot {
  final int pendingTransactionWrites;
  final int pendingCategoryWrites;
  final int pendingDebtWrites;
  final int pendingNativeQueueCount;
  final bool isOffline;
  final String? lastSyncError;

  const SyncStatusSnapshot({
    this.pendingTransactionWrites = 0,
    this.pendingCategoryWrites = 0,
    this.pendingDebtWrites = 0,
    this.pendingNativeQueueCount = 0,
    this.isOffline = false,
    this.lastSyncError,
  });

  int get firestorePendingCount =>
      pendingTransactionWrites + pendingCategoryWrites + pendingDebtWrites;

  int get totalPendingCount =>
      firestorePendingCount + pendingNativeQueueCount;

  bool get hasPendingWrites => totalPendingCount > 0;

  SyncStatusSnapshot copyWith({
    int? pendingTransactionWrites,
    int? pendingCategoryWrites,
    int? pendingDebtWrites,
    int? pendingNativeQueueCount,
    bool? isOffline,
    String? lastSyncError,
    bool clearLastSyncError = false,
  }) {
    return SyncStatusSnapshot(
      pendingTransactionWrites:
          pendingTransactionWrites ?? this.pendingTransactionWrites,
      pendingCategoryWrites:
          pendingCategoryWrites ?? this.pendingCategoryWrites,
      pendingDebtWrites: pendingDebtWrites ?? this.pendingDebtWrites,
      pendingNativeQueueCount:
          pendingNativeQueueCount ?? this.pendingNativeQueueCount,
      isOffline: isOffline ?? this.isOffline,
      lastSyncError: clearLastSyncError
          ? null
          : (lastSyncError ?? this.lastSyncError),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SyncStatusSnapshot &&
        other.pendingTransactionWrites == pendingTransactionWrites &&
        other.pendingCategoryWrites == pendingCategoryWrites &&
        other.pendingDebtWrites == pendingDebtWrites &&
        other.pendingNativeQueueCount == pendingNativeQueueCount &&
        other.isOffline == isOffline &&
        other.lastSyncError == lastSyncError;
  }

  @override
  int get hashCode => Object.hash(
        pendingTransactionWrites,
        pendingCategoryWrites,
        pendingDebtWrites,
        pendingNativeQueueCount,
        isOffline,
        lastSyncError,
      );
}

/// Centralized coordinator tracking un-synced local writes across Firestore
/// collections (`metadata.hasPendingWrites`) and the native notification queue.
class SyncStatusService {
  SyncStatusService._();

  static final SyncStatusService instance = SyncStatusService._();

  final ValueNotifier<SyncStatusSnapshot> notifier =
      ValueNotifier<SyncStatusSnapshot>(const SyncStatusSnapshot());

  SyncStatusSnapshot get current => notifier.value;

  void updateTransactionPending(int count) {
    final safe = count < 0 ? 0 : count;
    if (notifier.value.pendingTransactionWrites == safe) return;
    notifier.value = notifier.value.copyWith(pendingTransactionWrites: safe);
  }

  void updateCategoryPending(int count) {
    final safe = count < 0 ? 0 : count;
    if (notifier.value.pendingCategoryWrites == safe) return;
    notifier.value = notifier.value.copyWith(pendingCategoryWrites: safe);
  }

  void updateDebtPending(int count) {
    final safe = count < 0 ? 0 : count;
    if (notifier.value.pendingDebtWrites == safe) return;
    notifier.value = notifier.value.copyWith(pendingDebtWrites: safe);
  }

  void updateNativeQueuePending(int count) {
    final safe = count < 0 ? 0 : count;
    if (notifier.value.pendingNativeQueueCount == safe) return;
    notifier.value = notifier.value.copyWith(pendingNativeQueueCount: safe);
  }

  void setOffline(bool offline) {
    if (notifier.value.isOffline == offline) return;
    notifier.value = notifier.value.copyWith(isOffline: offline);
  }

  void setLastSyncError(String? error) {
    notifier.value = error == null
        ? notifier.value.copyWith(clearLastSyncError: true)
        : notifier.value.copyWith(lastSyncError: error);
  }

  void reset() {
    notifier.value = SyncStatusSnapshot(isOffline: notifier.value.isOffline);
  }
}
