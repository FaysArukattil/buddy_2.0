// lib/services/csv_import/commit_models.dart

import 'csv_models.dart';

/// Lifecycle states for crash-safe CSV import commits.
enum ImportBatchState {
  inProgress('in_progress'),
  completed('completed'),
  cancelled('cancelled'),
  failed('failed');

  final String wireValue;
  const ImportBatchState(this.wireValue);

  static ImportBatchState fromWire(String? raw, {bool isCompletedFallback = false}) {
    for (final v in values) {
      if (v.wireValue == raw) return v;
    }
    return isCompletedFallback
        ? ImportBatchState.completed
        : ImportBatchState.inProgress;
  }
}

/// Represents a recorded import batch stored atomically on disk for undo & crash recovery.
/// Buddy keeps up to the most recent 5 batches to support undo from Settings.
class ImportBatchRecord {
  final String batchId;
  final DateTime startedAt;
  final int count;
  final int committedCount;
  final List<String> createdCategoryIds;
  final List<String> committedDocIds;
  final List<String> plannedDocIds;
  final ImportBatchState state;
  final String? fileName;
  final bool isOfflinePending;
  final bool isCompleted;

  ImportBatchRecord({
    required this.batchId,
    required this.startedAt,
    required this.count,
    this.committedCount = 0,
    this.createdCategoryIds = const [],
    this.committedDocIds = const [],
    this.plannedDocIds = const [],
    ImportBatchState? state,
    this.fileName,
    this.isOfflinePending = false,
    this.isCompleted = false,
  }) : state = state ??
            (isCompleted
                ? ImportBatchState.completed
                : ImportBatchState.inProgress);

  Map<String, dynamic> toJson() => {
        'batchId': batchId,
        'startedAt': startedAt.toIso8601String(),
        'count': count,
        'committedCount': committedCount,
        'createdCategoryIds': createdCategoryIds,
        'committedDocIds': committedDocIds,
        'plannedDocIds': plannedDocIds,
        'state': state.wireValue,
        if (fileName != null) 'fileName': fileName,
        'isOfflinePending': isOfflinePending,
        'isCompleted': isCompleted,
      };

  factory ImportBatchRecord.fromJson(Map<String, dynamic> json) {
    final completed = json['isCompleted'] as bool? ?? false;
    return ImportBatchRecord(
      batchId: json['batchId'] as String,
      startedAt: DateTime.tryParse(json['startedAt'] as String? ?? '') ??
          DateTime.now(),
      count: json['count'] as int? ?? 0,
      committedCount: json['committedCount'] as int? ?? 0,
      createdCategoryIds: (json['createdCategoryIds'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      committedDocIds: (json['committedDocIds'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      plannedDocIds: (json['plannedDocIds'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      state: ImportBatchState.fromWire(
        json['state'] as String?,
        isCompletedFallback: completed,
      ),
      fileName: json['fileName'] as String?,
      isOfflinePending: json['isOfflinePending'] as bool? ?? false,
      isCompleted: completed,
    );
  }

  ImportBatchRecord copyWith({
    int? committedCount,
    bool? isOfflinePending,
    bool? isCompleted,
    ImportBatchState? state,
    List<String>? createdCategoryIds,
    List<String>? committedDocIds,
    List<String>? plannedDocIds,
  }) {
    final nextCompleted = isCompleted ?? this.isCompleted;
    final nextState = state ??
        (isCompleted != null
            ? (nextCompleted
                ? ImportBatchState.completed
                : this.state)
            : this.state);
    return ImportBatchRecord(
      batchId: batchId,
      startedAt: startedAt,
      count: count,
      committedCount: committedCount ?? this.committedCount,
      createdCategoryIds: createdCategoryIds ?? this.createdCategoryIds,
      committedDocIds: committedDocIds ?? this.committedDocIds,
      plannedDocIds: plannedDocIds ?? this.plannedDocIds,
      state: nextState,
      fileName: fileName,
      isOfflinePending: isOfflinePending ?? this.isOfflinePending,
      isCompleted: nextCompleted,
    );
  }
}

/// Crash-recoverable snapshot of an interrupted in-progress import OR an over-cap pending import.
class PendingImportSnapshot {
  final String batchId;
  final String fileName;
  final List<ImportRow> rows;
  final Map<String, String> categoryMappings;
  final List<String> plannedDocIds;
  final List<String> createdCategoryIds;
  final int totalCount;
  final int savedCount;
  final bool isInterrupted;
  final DateTime savedAt;

  const PendingImportSnapshot({
    required this.batchId,
    required this.fileName,
    required this.rows,
    required this.categoryMappings,
    this.plannedDocIds = const [],
    this.createdCategoryIds = const [],
    required this.totalCount,
    required this.savedCount,
    required this.isInterrupted,
    required this.savedAt,
  });

  Map<String, dynamic> toJson() => {
        'batchId': batchId,
        'fileName': fileName,
        'rows': rows.map((r) => _importRowToJson(r)).toList(),
        'categoryMappings': categoryMappings,
        'plannedDocIds': plannedDocIds,
        'createdCategoryIds': createdCategoryIds,
        'totalCount': totalCount,
        'savedCount': savedCount,
        'isInterrupted': isInterrupted,
        'savedAt': savedAt.toIso8601String(),
      };

  factory PendingImportSnapshot.fromJson(Map<String, dynamic> json) {
    final rawRows = (json['rows'] as List<dynamic>?) ?? const [];
    final rows = <ImportRow>[];
    for (final item in rawRows) {
      if (item is Map) {
        rows.add(_importRowFromJson(Map<String, dynamic>.from(item)));
      }
    }
    return PendingImportSnapshot(
      batchId: json['batchId'] as String? ?? '',
      fileName: json['fileName'] as String? ?? 'import.csv',
      rows: rows,
      categoryMappings: Map<String, String>.from(
        (json['categoryMappings'] as Map?) ?? const {},
      ),
      plannedDocIds: (json['plannedDocIds'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      createdCategoryIds: (json['createdCategoryIds'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      totalCount: (json['totalCount'] as num?)?.toInt() ?? rows.length,
      savedCount: (json['savedCount'] as num?)?.toInt() ?? 0,
      isInterrupted: json['isInterrupted'] as bool? ?? false,
      savedAt: DateTime.tryParse(json['savedAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  static Map<String, dynamic> _importRowToJson(ImportRow row) => {
        'rawRowIndex': row.rawRowIndex,
        'date': row.date?.toIso8601String(),
        'hasTime': row.hasTime,
        'amount': row.amount,
        'type': row.type,
        'rawCategory': row.rawCategory,
        'category': row.category,
        'note': row.note,
        'source': row.source,
        'wallet': row.wallet,
      };

  static ImportRow _importRowFromJson(Map<String, dynamic> json) => ImportRow(
        rawRowIndex: (json['rawRowIndex'] as num?)?.toInt() ?? 0,
        date: DateTime.tryParse(json['date'] as String? ?? ''),
        hasTime: json['hasTime'] as bool? ?? false,
        amount: (json['amount'] as num?)?.toDouble(),
        type: json['type'] as String? ?? 'expense',
        rawCategory: json['rawCategory'] as String?,
        category: json['category'] as String? ?? 'Other',
        note: json['note'] as String?,
        source: json['source'] as String?,
        wallet: json['wallet'] as String?,
      );
}

/// Progress state emitted during a chunked batch commit.
class CommitProgress {
  final int completed;
  final int total;
  final int currentChunk;
  final int totalChunks;
  final bool isOffline;

  CommitProgress({
    required this.completed,
    required this.total,
    required this.currentChunk,
    required this.totalChunks,
    this.isOffline = false,
  });

  double get percent => total > 0 ? (completed / total).clamp(0.0, 1.0) : 0.0;
}

/// The outcome of an import commit operation.
class CommitResult {
  final String batchId;
  final int rowsCommitted;
  final int totalRows;
  final bool isOfflinePending;
  final bool isCancelled;
  final List<String> createdCategoryIds;
  final String? errorMessage;

  CommitResult({
    required this.batchId,
    required this.rowsCommitted,
    required this.totalRows,
    this.isOfflinePending = false,
    this.isCancelled = false,
    this.createdCategoryIds = const [],
    this.errorMessage,
  });

  bool get isSuccess => !isCancelled && errorMessage == null && rowsCommitted > 0;
}

/// The outcome of an undo operation.
class UndoResult {
  final String batchId;
  final int deletedCount;
  final int failedRemainingCount;
  final bool wasAlreadyUndone;

  UndoResult({
    required this.batchId,
    required this.deletedCount,
    this.failedRemainingCount = 0,
    required this.wasAlreadyUndone,
  });

  bool get isPartial => failedRemainingCount > 0;
}

/// Thrown when a non-recoverable error occurs during import commit
/// (e.g. permission-denied, resource-exhausted, or budget/kill-switch block).
class CommitException implements Exception {
  final String message;
  final String code;
  final int savedCount;
  final String batchId;

  CommitException({
    required this.message,
    required this.code,
    required this.savedCount,
    required this.batchId,
  });

  @override
  String toString() =>
      'CommitException($code): $message (Saved $savedCount rows in batch $batchId)';
}
