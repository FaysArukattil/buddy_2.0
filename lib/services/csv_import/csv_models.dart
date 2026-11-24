// lib/services/csv_import/csv_models.dart

/// Detected CSV format.
enum ImportFormat {
  autoDetect,
  buddy,
  other,
}

/// Encoding of CSV file.
enum CsvEncoding {
  utf8,
  windows1256,
  windows1252,
  utf16,
}

/// Strategy for ambiguous formats (e.g. 05/06/2026).
enum DateFormatPreference {
  auto,
  dayFirst,   // dd/MM/yyyy
  monthFirst, // MM/dd/yyyy
}

/// Standard column assignments for CSV mapping.
enum CsvColumnType {
  date,
  time,
  amount,
  incomeAmount,
  expenseAmount,
  type,
  category,
  note,
  wallet,
  currency,
  ignore,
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
  final bool hasTime;
  final double? amount;
  final String? type; // 'expense' or 'income'
  final String? category;
  final String? rawCategory;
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
    this.hasTime = false,
    this.amount,
    this.type,
    this.category,
    this.rawCategory,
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
      category != null;

  ImportRow copyWith({
    int? rawRowIndex,
    DateTime? date,
    bool? hasTime,
    double? amount,
    String? type,
    String? category,
    String? rawCategory,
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
      hasTime: hasTime ?? this.hasTime,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      category: category ?? this.category,
      rawCategory: rawCategory ?? this.rawCategory,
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
  final CsvEncoding encoding;
  final List<int>? rawBytes;
  final List<ImportRow> rows;
  final Set<String> detectedWallets;
  final Set<String> detectedCurrencies;
  final Map<String, String> categoryMappings; // sourceCat -> buddyCat
  final Map<String, int> columnMap;
  final List<String> rawHeaders;
  final double confidence;
  final int skippedPreambleRows;

  const ImportPreviewData({
    required this.format,
    required this.delimiter,
    required this.dateFormatPreference,
    required this.rows,
    this.encoding = CsvEncoding.utf8,
    this.rawBytes,
    this.detectedWallets = const {},
    this.detectedCurrencies = const {},
    this.categoryMappings = const {},
    this.columnMap = const {},
    this.rawHeaders = const [],
    this.confidence = 1.0,
    this.skippedPreambleRows = 0,
  });

  /// True if essential columns are missing or detection confidence is low (< 0.70).
  bool get isLowConfidence =>
      confidence < 0.70 ||
      !columnMap.containsKey('date') ||
      (!columnMap.containsKey('amount') &&
          !columnMap.containsKey('incomeAmount') &&
          !columnMap.containsKey('expenseAmount'));

  int get totalRows => rows.length;

  int get validRowsCount =>
      rows.where((r) => r.isValid && !r.isDuplicate && !r.isTransfer).length;

  int get readyToImportCount => validRowsCount;

  int get duplicateRowsCount => rows.where((r) => r.isDuplicate).length;

  int get duplicateCount => duplicateRowsCount;

  int get errorRowsCount => rows.where((r) => !r.isValid).length;

  int get errorCount => errorRowsCount;

  int get transfersSkippedCount => rows.where((r) => r.isTransfer).length;

  double get totalIncome => rows
      .where((r) =>
          r.isValid &&
          !r.isDuplicate &&
          !r.isTransfer &&
          r.type == 'income' &&
          r.amount != null)
      .fold(0.0, (sum, r) => sum + r.amount!);

  double get totalExpense => rows
      .where((r) =>
          r.isValid &&
          !r.isDuplicate &&
          !r.isTransfer &&
          r.type == 'expense' &&
          r.amount != null)
      .fold(0.0, (sum, r) => sum + r.amount!);

  bool get hasMultipleWallets => detectedWallets.length > 1;

  bool get hasMultipleCurrencies => detectedCurrencies.length > 1;

  List<ImportRow> get sampleRows => rows.take(20).toList();

  List<ImportRow> get errorRows =>
      rows.where((r) => !r.isValid).toList();

  List<ImportRow> get duplicateRows =>
      rows.where((r) => r.isDuplicate && r.isValid && !r.isTransfer).toList();

  List<ImportRow> get transferRows =>
      rows.where((r) => r.isTransfer && r.isValid).toList();

  int readyCount({bool includeDuplicates = false, bool includeTransfers = false}) {
    return rows
        .where((r) =>
            r.isValid &&
            (!r.isDuplicate || includeDuplicates) &&
            (!r.isTransfer || includeTransfers))
        .length;
  }

  List<ImportRow> readyRows({bool includeDuplicates = false, bool includeTransfers = false}) {
    return rows
        .where((r) =>
            r.isValid &&
            (!r.isDuplicate || includeDuplicates) &&
            (!r.isTransfer || includeTransfers))
        .toList();
  }

  ImportPreviewData copyWith({
    ImportFormat? format,
    String? delimiter,
    DateFormatPreference? dateFormatPreference,
    CsvEncoding? encoding,
    List<int>? rawBytes,
    List<ImportRow>? rows,
    Set<String>? detectedWallets,
    Set<String>? detectedCurrencies,
    Map<String, String>? categoryMappings,
    Map<String, int>? columnMap,
    List<String>? rawHeaders,
    double? confidence,
    int? skippedPreambleRows,
  }) {
    return ImportPreviewData(
      format: format ?? this.format,
      delimiter: delimiter ?? this.delimiter,
      dateFormatPreference: dateFormatPreference ?? this.dateFormatPreference,
      encoding: encoding ?? this.encoding,
      rawBytes: rawBytes ?? this.rawBytes,
      rows: rows ?? this.rows,
      detectedWallets: detectedWallets ?? this.detectedWallets,
      detectedCurrencies: detectedCurrencies ?? this.detectedCurrencies,
      categoryMappings: categoryMappings ?? this.categoryMappings,
      columnMap: columnMap ?? this.columnMap,
      rawHeaders: rawHeaders ?? this.rawHeaders,
      confidence: confidence ?? this.confidence,
      skippedPreambleRows: skippedPreambleRows ?? this.skippedPreambleRows,
    );
  }
}

/// Thrown when user supplies an Excel .xlsx or .xls file instead of CSV.
class CsvExcelFileException implements Exception {
  final String message;
  const CsvExcelFileException([
    this.message =
        'This is an Excel file. Open it and use Save As > CSV, then import the CSV.',
  ]);

  @override
  String toString() => message;
}

/// General CSV import exception.
class CsvImportException implements Exception {
  final String message;
  final String? code;

  const CsvImportException(this.message, {this.code});

  @override
  String toString() => 'CsvImportException: $message';
}

/// Exception thrown when file exceeds the maximum allowed row limit (2,000 rows).
class CsvRowLimitExceededException extends CsvImportException {
  final int rowCount;
  final int maxLimit;

  const CsvRowLimitExceededException({
    required this.rowCount,
    this.maxLimit = 2000,
  }) : super(
          'File contains $rowCount rows, which exceeds the safe limit of $maxLimit rows.',
          code: 'ROW_LIMIT_EXCEEDED',
        );
}
