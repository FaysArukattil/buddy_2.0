// lib/services/csv_import/csv_models.dart

/// Detected CSV format.
enum ImportFormat {
  buddy,
  moneyLover,
  generic,
}

/// Date parsing strategy for ambiguous formats (e.g. 05/06/2026).
enum DateFormatPreference {
  auto,
  dayFirst,   // dd/MM/yyyy
  monthFirst, // MM/dd/yyyy
}

/// Result of automatic format and header detection.
class FormatDetectionResult {
  final ImportFormat format;
  final double confidence;
  final String delimiter;
  final List<String> rawHeaders;
  final Map<String, int> columnMap;
  final bool isHeaderAssumed;

  const FormatDetectionResult({
    required this.format,
    required this.confidence,
    required this.delimiter,
    required this.rawHeaders,
    required this.columnMap,
    this.isHeaderAssumed = false,
  });
}

/// Represents a single mapped row from a CSV file.
class ImportRow {
  final int rawRowIndex;
  final DateTime? date;
  final double? amount;
  final String? type; // 'expense' or 'income'
  final String? category;
  final String? note;
  final String? source;
  final String? wallet;
  final bool isDuplicate;
  final bool isTransfer;
  final bool isDebt;
  final bool isFutureDate;
  final List<String> errors;

  const ImportRow({
    required this.rawRowIndex,
    this.date,
    this.amount,
    this.type,
    this.category,
    this.note,
    this.source,
    this.wallet,
    this.isDuplicate = false,
    this.isTransfer = false,
    this.isDebt = false,
    this.isFutureDate = false,
    this.errors = const [],
  });

  bool get isValid =>
      errors.isEmpty &&
      date != null &&
      amount != null &&
      type != null &&
      category != null &&
      !isTransfer;

  ImportRow copyWith({
    int? rawRowIndex,
    DateTime? date,
    double? amount,
    String? type,
    String? category,
    String? note,
    String? source,
    String? wallet,
    bool? isDuplicate,
    bool? isTransfer,
    bool? isDebt,
    bool? isFutureDate,
    List<String>? errors,
  }) {
    return ImportRow(
      rawRowIndex: rawRowIndex ?? this.rawRowIndex,
      date: date ?? this.date,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      category: category ?? this.category,
      note: note ?? this.note,
      source: source ?? this.source,
      wallet: wallet ?? this.wallet,
      isDuplicate: isDuplicate ?? this.isDuplicate,
      isTransfer: isTransfer ?? this.isTransfer,
      isDebt: isDebt ?? this.isDebt,
      isFutureDate: isFutureDate ?? this.isFutureDate,
      errors: errors ?? this.errors,
    );
  }
}

/// Preview model encapsulating parsed file summary before user confirmation.
class ImportPreviewData {
  final ImportFormat format;
  final String delimiter;
  final DateFormatPreference dateFormatPreference;
  final List<ImportRow> rows;
  final Set<String> detectedWallets;
  final Set<String> detectedCurrencies;
  final Map<String, String> categoryMappings; // sourceCat -> buddyCat

  const ImportPreviewData({
    required this.format,
    required this.delimiter,
    required this.dateFormatPreference,
    required this.rows,
    this.detectedWallets = const {},
    this.detectedCurrencies = const {},
    this.categoryMappings = const {},
  });

  int get totalRows => rows.length;

  int get validRowsCount =>
      rows.where((r) => r.isValid && !r.isDuplicate && !r.isTransfer).length;

  int get duplicateRowsCount => rows.where((r) => r.isDuplicate).length;

  int get errorRowsCount => rows.where((r) => !r.isValid && !r.isTransfer).length;

  int get transfersSkippedCount => rows.where((r) => r.isTransfer).length;

  bool get hasMultipleWallets => detectedWallets.length > 1;

  bool get hasMultipleCurrencies => detectedCurrencies.length > 1;

  List<ImportRow> get sampleRows => rows.take(20).toList();

  List<ImportRow> get errorRows =>
      rows.where((r) => !r.isValid && !r.isTransfer).toList();
}

/// General CSV import exception.
class CsvImportException implements Exception {
  final String message;
  final String? code;

  const CsvImportException(this.message, {this.code});

  @override
  String toString() => 'CsvImportException: $message';
}

/// Exception thrown when file exceeds the maximum allowed row limit (20,000 rows).
class CsvRowLimitExceededException extends CsvImportException {
  final int rowCount;
  final int maxLimit;

  const CsvRowLimitExceededException({
    required this.rowCount,
    this.maxLimit = 20000,
  }) : super(
          'File contains $rowCount rows, which exceeds the safe limit of $maxLimit rows.',
          code: 'ROW_LIMIT_EXCEEDED',
        );
}
