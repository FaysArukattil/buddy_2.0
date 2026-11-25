// lib/models/transaction.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class TransactionModel {
  final String? id;
  final double amount;
  final String type; // 'expense' or 'income'
  final DateTime date;
  final String? note;
  final String category;
  final int icon;
  final bool autoDetected;
  final String? notificationSource;
  final String? notificationHash;
  final DateTime? createdAt;
  final String? importBatchId;

  TransactionModel({
    this.id,
    required this.amount,
    required this.type,
    required this.date,
    this.note,
    required this.category,
    required this.icon,
    this.autoDetected = false,
    this.notificationSource,
    this.notificationHash,
    this.createdAt,
    this.importBatchId,
  });

  Map<String, dynamic> toFirestore() {
    return {
      'amount': amount,
      'type': type,
      'date': Timestamp.fromDate(date),
      'note': note,
      'category': category,
      'icon': icon,
      'autoDetected': autoDetected,
      'notificationSource': notificationSource,
      'notificationHash': notificationHash,
      'importBatchId': importBatchId,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
    };
  }

  factory TransactionModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return TransactionModel(
      id: doc.id,
      amount: (data['amount'] as num?)?.toDouble() ?? 0.0,
      type: data['type'] as String? ?? 'expense',
      date: (data['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
      note: data['note'] as String?,
      category: data['category'] as String? ?? 'Other',
      icon: (data['icon'] as num?)?.toInt() ?? 0xe237,
      autoDetected: data['autoDetected'] as bool? ?? false,
      notificationSource: data['notificationSource'] as String?,
      notificationHash: data['notificationHash'] as String?,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
      importBatchId: data['importBatchId'] as String?,
    );
  }

  static final RegExp _autoDetectedPrefixRegex = RegExp(
    r'^(?:Auto[- ]?detected(?:\s*(?:from\s+)?(?:notification|sms|app))?|AutoDetection)[\s:–—\-]*',
    caseSensitive: false,
  );

  /// Safely strips "Auto-detected:" or similar prefixes from transaction note text
  static String? cleanNoteText(String? raw) {
    if (raw == null) return null;
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;

    final stripped = trimmed.replaceFirst(_autoDetectedPrefixRegex, '').trim();
    return stripped.isNotEmpty ? stripped : null;
  }

  /// Note stripped of any "Auto-detected:" prefix
  String? get cleanNote => cleanNoteText(note);

  /// Clean title to display in transaction lists and cards
  String get displayTitle => cleanNote ?? category;

  /// Deduplicate a list of transactions in-memory.
  /// Deduplicates by:
  /// 1) Document ID (if present)
  /// 2) Notification Hash (if present)
  /// 3) Exact duplicate signature: amount + type + category + cleanNote + minute bucket
  static List<TransactionModel> deduplicate(List<TransactionModel> transactions) {
    if (transactions.isEmpty) return [];

    final seenIds = <String>{};
    final seenHashes = <String>{};
    final seenSignatures = <String>{};
    final result = <TransactionModel>[];

    for (final txn in transactions) {
      // 1. Doc ID deduplication
      final id = txn.id;
      if (id != null && id.isNotEmpty) {
        if (!seenIds.add(id)) continue;
      }

      // 2. Notification hash deduplication
      final hash = txn.notificationHash?.trim();
      if (hash != null && hash.isNotEmpty) {
        if (!seenHashes.add(hash)) continue;
      }

      // 3. Signature deduplication for same-minute duplicate additions
      final clean = (txn.cleanNote ?? '').toLowerCase();
      final d = txn.date;
      final minuteKey =
          ((d.year * 13 + d.month) * 32 + d.day) * 1440 + d.hour * 60 + d.minute;
      final signature =
          '${txn.type.toLowerCase().trim()}_${txn.category.toLowerCase().trim()}_${txn.amount.toStringAsFixed(2)}_${clean}_$minuteKey';

      if (!seenSignatures.add(signature)) {
        continue;
      }

      result.add(txn);
    }

    return result;
  }

  /// For backward compat with screens that use `Map<String, dynamic>`
  Map<String, dynamic> toDisplayMap() {
    final cn = cleanNote;
    return {
      'id': id,
      'amount': amount,
      'type': type,
      'date': date,
      'note': cn ?? note,
      'raw_note': note,
      'title': displayTitle,
      'category': category,
      'icon': icon,
      'auto_detected': autoDetected,
      'autoDetected': autoDetected,
      'notificationSource': notificationSource,
      'notificationHash': notificationHash,
      'importBatchId': importBatchId,
    };
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'amount': amount,
      'type': type,
      'date': date.toIso8601String(),
      'note': note,
      'category': category,
      'icon': icon,
      'autoDetected': autoDetected,
      'notificationSource': notificationSource,
      'notificationHash': notificationHash,
      'importBatchId': importBatchId,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'] as String?,
      amount: (map['amount'] as num).toDouble(),
      type: map['type'] as String,
      date: DateTime.parse(map['date'] as String),
      note: map['note'] as String?,
      category: map['category'] as String,
      icon: (map['icon'] as num).toInt(),
      autoDetected: map['autoDetected'] as bool? ?? false,
      notificationSource: map['notificationSource'] as String?,
      notificationHash: map['notificationHash'] as String?,
      importBatchId: map['importBatchId'] as String?,
    );
  }

  TransactionModel copyWith({
    String? id,
    double? amount,
    String? type,
    DateTime? date,
    String? note,
    String? category,
    int? icon,
    bool? autoDetected,
    String? notificationSource,
    String? notificationHash,
    DateTime? createdAt,
    String? importBatchId,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      date: date ?? this.date,
      note: note ?? this.note,
      category: category ?? this.category,
      icon: icon ?? this.icon,
      autoDetected: autoDetected ?? this.autoDetected,
      notificationSource: notificationSource ?? this.notificationSource,
      notificationHash: notificationHash ?? this.notificationHash,
      createdAt: createdAt ?? this.createdAt,
      importBatchId: importBatchId ?? this.importBatchId,
    );
  }

  Map<String, dynamic> toCacheJson() {
    return {
      'id': id,
      'amount': amount,
      'type': type,
      'dateMs': date.millisecondsSinceEpoch,
      'note': note,
      'category': category,
      'icon': icon,
      'autoDetected': autoDetected,
      'notificationSource': notificationSource,
      'notificationHash': notificationHash,
      'createdAtMs': createdAt?.millisecondsSinceEpoch,
      'importBatchId': importBatchId,
    };
  }

  factory TransactionModel.fromCacheJson(Map<String, dynamic> map) {
    final dateMs = (map['dateMs'] as num?)?.toInt();
    final createdAtMs = (map['createdAtMs'] as num?)?.toInt();
    return TransactionModel(
      id: map['id'] as String?,
      amount: (map['amount'] as num?)?.toDouble() ?? 0.0,
      type: map['type'] as String? ?? 'expense',
      date: dateMs != null
          ? DateTime.fromMillisecondsSinceEpoch(dateMs)
          : DateTime.now(),
      note: map['note'] as String?,
      category: map['category'] as String? ?? 'Other',
      icon: (map['icon'] as num?)?.toInt() ?? 0xe237,
      autoDetected: map['autoDetected'] as bool? ?? false,
      notificationSource: map['notificationSource'] as String?,
      notificationHash: map['notificationHash'] as String?,
      createdAt: createdAtMs != null
          ? DateTime.fromMillisecondsSinceEpoch(createdAtMs)
          : null,
      importBatchId: map['importBatchId'] as String?,
    );
  }
}
