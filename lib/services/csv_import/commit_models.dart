// lib/services/csv_import/commit_models.dart

/// Represents a recorded import batch stored in SharedPreferences.
/// Buddy keeps up to the most recent 5 batches to support undo from Settings.
class ImportBatchRecord {
  final String batchId;
  final DateTime startedAt;
  final int count;
  final int committedCount;
  final List<String> createdCategoryIds;
  final bool isOfflinePending;
  final bool isCompleted;

  ImportBatchRecord({
    required this.batchId,
    required this.startedAt,
    required this.count,
    this.committedCount = 0,
    this.createdCategoryIds = const [],
    this.isOfflinePending = false,
    this.isCompleted = false,
  });

  Map<String, dynamic> toJson() => {
        'batchId': batchId,
        'startedAt': startedAt.toIso8601String(),
        'count': count,
        'committedCount': committedCount,
        'createdCategoryIds': createdCategoryIds,
        'isOfflinePending': isOfflinePending,
        'isCompleted': isCompleted,
      };

  factory ImportBatchRecord.fromJson(Map<String, dynamic> json) =>
      ImportBatchRecord(
        batchId: json['batchId'] as String,
        startedAt: DateTime.tryParse(json['startedAt'] as String? ?? '') ??
            DateTime.now(),
        count: json['count'] as int? ?? 0,
        committedCount: json['committedCount'] as int? ?? 0,
        createdCategoryIds: (json['createdCategoryIds'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            const [],
        isOfflinePending: json['isOfflinePending'] as bool? ?? false,
        isCompleted: json['isCompleted'] as bool? ?? false,
      );

  ImportBatchRecord copyWith({
    int? committedCount,
    bool? isOfflinePending,
    bool? isCompleted,
    List<String>? createdCategoryIds,
  }) {
    return ImportBatchRecord(
      batchId: batchId,
      startedAt: startedAt,
      count: count,
      committedCount: committedCount ?? this.committedCount,
      createdCategoryIds: createdCategoryIds ?? this.createdCategoryIds,
      isOfflinePending: isOfflinePending ?? this.isOfflinePending,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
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
  final bool wasAlreadyUndone;

  UndoResult({
    required this.batchId,
    required this.deletedCount,
    required this.wasAlreadyUndone,
  });
}

/// Thrown when a non-recoverable error occurs during import commit
/// (e.g. permission-denied, resource-exhausted).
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
  String toString() => 'CommitException($code): $message (Saved $savedCount rows in batch $batchId)';
}
