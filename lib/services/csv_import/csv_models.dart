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
  windows1256, // Arabic
  windows1252, // Western European
  windows1251, // Cyrillic
  windows1254, // Turkish
  iso8859_1,   // Latin-1
  utf16,
}

/// Strategy for ambiguous formats (e.g. 05/06/2026).
enum DateFormatPreference {
  auto,
  dayFirst,   // dd/MM/yyyy
  monthFirst, // MM/dd/yyyy
}

/// Column-wide numeric decimal/thousands convention.
enum NumberConvention {
  auto,
  dotDecimal,
  commaDecimal,
}

/// Overall confidence bucket driving the streamlined UI flow.
enum ImportConfidenceLevel {
  high,
  medium,
  low,
}

/// Result of scoring candidate file encodings.
class EncodingDetectionResult {
  final CsvEncoding encoding;
  final List<CsvEncoding> tiedCandidates;
  final Map<CsvEncoding, double> scores;

  const EncodingDetectionResult({
    required this.encoding,
    this.tiedCandidates = const [],
    this.scores = const {},
  });

  bool get hasTie => tiedCandidates.length > 1;
}

/// Result of analyzing all dates in a CSV for day/month and 2-digit year ambiguity.
class DateAmbiguityInfo {
  final DateFormatPreference resolvedPreference;
  final bool isAmbiguous;
  final String? sampleRawDate;
  final DateTime? currentDate;
  final DateTime? alternateDate;
  final bool hasAmbiguousTwoDigitYear;
  final String? twoDigitYearSampleRaw;

  const DateAmbiguityInfo({
    this.resolvedPreference = DateFormatPreference.dayFirst,
    this.isAmbiguous = false,
    this.sampleRawDate,
    this.currentDate,
    this.alternateDate,
    this.hasAmbiguousTwoDigitYear = false,
    this.twoDigitYearSampleRaw,
  });
}

/// Category of fixable / skippable issue groups in the redesigned UI.
enum ImportIssueGroupType {
  unknownType,
  negativeIncome,
  invalidDate,
  invalidAmount,
  tooManyColumns,
  unclosedQuote,
}

/// Explicit per-row edits applied via the "Edit row" sheet.
class ImportRowEdit {
  final DateTime date;
  final bool hasTime;
  final double amount;
  final String type; // 'expense' | 'income'
  final String category;
  final String? note;

  const ImportRowEdit({
    required this.date,
    this.hasTime = false,
    required this.amount,
    required this.type,
    required this.category,
    this.note,
  });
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

/// Reason a non-error structural CSV line was skipped rather than imported.
enum SkipReason {
  blank,
  summary,
  repeatedHeader,
  preamble,
}

/// Represents a non-transaction CSV line intentionally skipped by the importer.
class SkippedRow {
  final int rawRowIndex;
  final SkipReason reason;
  final String? previewText;

  const SkippedRow({
    required this.rawRowIndex,
    required this.reason,
    this.previewText,
  });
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
  final List<String> warnings;
  final bool hasUnknownTypeError;
  final bool isUnclosedQuote;
  final String? rawDate;
  final String? rawTime;
  final String? rawType;
  final String? rawAmount;
  final List<String> extraCells;
  final bool isSkippedByUser;
  final bool isUserEdited;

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
    this.warnings = const [],
    this.hasUnknownTypeError = false,
    this.isUnclosedQuote = false,
    this.rawDate,
    this.rawTime,
    this.rawType,
    this.rawAmount,
    this.extraCells = const [],
    this.isSkippedByUser = false,
    this.isUserEdited = false,
  });

  bool get isValid =>
      !isSkippedByUser &&
      errors.isEmpty &&
      !isUnclosedQuote &&
      date != null &&
      amount != null &&
      type != null &&
      category != null;

  /// True if the row's ONLY problem is an unknown/missing transaction type.
  bool get isTypeOnlyError =>
      !isSkippedByUser &&
      hasUnknownTypeError &&
      !isUnclosedQuote &&
      errors.length == 1 &&
      date != null &&
      amount != null;

  bool get hasNegativeIncomeError =>
      errors.any((e) => e.toLowerCase().contains('negative amount is not valid for income'));

  bool get hasTooManyColumnsError =>
      errors.any((e) => e.toLowerCase().startsWith('too many columns'));

  bool get hasInvalidDateError =>
      errors.any((e) =>
          e.toLowerCase().contains('date is missing') ||
          e.toLowerCase().contains('invalid or unparseable date'));

  bool get hasInvalidAmountError =>
      errors.any((e) =>
          e.toLowerCase().contains('amount is missing') ||
          e.toLowerCase().contains('amount is zero') ||
          e.toLowerCase().contains('invalid or missing amount') ||
          e.toLowerCase().contains('invalid amount') ||
          e.toLowerCase().contains('scientific notation') ||
          e.toLowerCase().contains('exceeds maximum allowed') ||
          e.toLowerCase().contains('income and expense') ||
          e.toLowerCase().startsWith('invalid income') ||
          e.toLowerCase().startsWith('invalid expense'));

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
    List<String>? warnings,
    bool? hasUnknownTypeError,
    bool? isUnclosedQuote,
    String? rawDate,
    String? rawTime,
    String? rawType,
    String? rawAmount,
    List<String>? extraCells,
    bool? isSkippedByUser,
    bool? isUserEdited,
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
      warnings: warnings ?? this.warnings,
      hasUnknownTypeError: hasUnknownTypeError ?? this.hasUnknownTypeError,
      isUnclosedQuote: isUnclosedQuote ?? this.isUnclosedQuote,
      rawDate: rawDate ?? this.rawDate,
      rawTime: rawTime ?? this.rawTime,
      rawType: rawType ?? this.rawType,
      rawAmount: rawAmount ?? this.rawAmount,
      extraCells: extraCells ?? this.extraCells,
      isSkippedByUser: isSkippedByUser ?? this.isSkippedByUser,
      isUserEdited: isUserEdited ?? this.isUserEdited,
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
  final List<SkippedRow> skippedRows;
  final Set<String> detectedWallets;
  final Set<String> detectedCurrencies;
  final Map<String, String> categoryMappings; // sourceCat -> buddyCat
  final Map<String, int> columnMap;
  final List<String> rawHeaders;
  final double confidence;
  final int skippedPreambleRows;
  final int defaultedToOtherCount;
  final int? unclosedQuoteRowIndex;
  final List<CsvEncoding> tiedEncodings;
  final DateAmbiguityInfo dateAmbiguity;
  final NumberConvention numberConvention;
  final bool isHeaderAssumed;

  const ImportPreviewData({
    required this.format,
    required this.delimiter,
    required this.dateFormatPreference,
    required this.rows,
    this.skippedRows = const [],
    this.encoding = CsvEncoding.utf8,
    this.rawBytes,
    this.detectedWallets = const {},
    this.detectedCurrencies = const {},
    this.categoryMappings = const {},
    this.columnMap = const {},
    this.rawHeaders = const [],
    this.confidence = 1.0,
    this.skippedPreambleRows = 0,
    this.defaultedToOtherCount = 0,
    this.unclosedQuoteRowIndex,
    this.tiedEncodings = const [],
    this.dateAmbiguity = const DateAmbiguityInfo(),
    this.numberConvention = NumberConvention.auto,
    this.isHeaderAssumed = false,
  });

  /// True if essential columns are missing or detection confidence is low (< 0.70).
  bool get isLowConfidence =>
      confidence < 0.70 ||
      isHeaderAssumed ||
      !columnMap.containsKey('date') ||
      (!columnMap.containsKey('amount') &&
          !columnMap.containsKey('incomeAmount') &&
          !columnMap.containsKey('expenseAmount'));

  ImportConfidenceLevel get confidenceLevel {
    if (isLowConfidence) return ImportConfidenceLevel.low;
    if (dateAmbiguity.isAmbiguous ||
        tiedEncodings.length > 1 ||
        confidence < 0.75) {
      return ImportConfidenceLevel.medium;
    }
    return ImportConfidenceLevel.high;
  }

  bool get hasUnclosedQuoteError =>
      unclosedQuoteRowIndex != null ||
      rows.any((r) => !r.isSkippedByUser && r.isUnclosedQuote);

  int get totalRows => rows.length;

  int get validRowsCount =>
      rows.where((r) => r.isValid && !r.isDuplicate && !r.isTransfer).length;

  int get readyToImportCount => validRowsCount;

  int get duplicateRowsCount =>
      rows.where((r) => r.isValid && !r.isTransfer && r.isDuplicate).length;

  int get duplicateCount => duplicateRowsCount;

  int get errorRowsCount =>
      rows.where((r) => !r.isSkippedByUser && !r.isValid).length;

  int get errorCount => errorRowsCount;

  int get transfersSkippedCount =>
      rows.where((r) => r.isValid && r.isTransfer).length;

  int get userSkippedRowsCount => rows.where((r) => r.isSkippedByUser).length;

  int get structuralSkippedCount => skippedRows.length;

  int get skippedCount => structuralSkippedCount;

  int get duplicatesCount => duplicateRowsCount;

  /// Distinct unmatched source categories that would create new Buddy categories
  /// unless remapped to "Other" or an existing category.
  List<String> get newCategoriesToCreate {
    final seen = <String>{};
    final result = <String>[];
    for (final r in rows) {
      if (r.isSkippedByUser || !r.isValid) continue;
      final raw = r.rawCategory?.trim() ?? '';
      if (raw.isEmpty || raw.toLowerCase() == 'other') continue;
      final mapped = categoryMappings[raw];
      if (mapped != null) {
        // Already explicitly mapped (e.g., to Other or an existing category)
        continue;
      }
      if (r.category == 'Other' && raw.toLowerCase() != 'other') {
        if (seen.add(raw)) {
          result.add(raw);
        }
      }
    }
    return result;
  }

  int get totalSkippedCount =>
      structuralSkippedCount + transfersSkippedCount + userSkippedRowsCount;

  /// Total non-header rows read: ALWAYS equals
  /// ready + duplicates + errors + totalSkippedCount.
  int get rowsReadCount => rows.length + skippedRows.length;

  List<ImportRow> get unknownTypeErrorRows =>
      rows.where((r) => !r.isValid && r.isTypeOnlyError).toList();

  List<ImportRow> get minorAdjustmentRows => rows
      .where((r) =>
          !r.isSkippedByUser && r.isValid && !r.isTransfer && r.warnings.isNotEmpty)
      .toList();

  (DateTime, DateTime)? get dateRange {
    DateTime? minDate;
    DateTime? maxDate;
    for (final r in rows) {
      if (r.isSkippedByUser || r.date == null) continue;
      final d = r.date!;
      if (minDate == null || d.isBefore(minDate)) minDate = d;
      if (maxDate == null || d.isAfter(maxDate)) maxDate = d;
    }
    if (minDate == null || maxDate == null) return null;
    return (minDate, maxDate);
  }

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
      rows.where((r) => !r.isSkippedByUser && !r.isValid).toList();

  List<ImportRow> get duplicateRows =>
      rows.where((r) => r.isValid && !r.isTransfer && r.isDuplicate).toList();

  List<ImportRow> get transferRows =>
      rows.where((r) => r.isValid && r.isTransfer).toList();

  int readyCount({bool includeDuplicates = false, bool includeTransfers = false}) {
    return rows
        .where((r) =>
            r.isValid &&
            (!r.isDuplicate || includeDuplicates) &&
            (!r.isTransfer || includeTransfers))
        .length;
  }

  int effectiveDuplicatesCount({
    bool includeDuplicates = false,
    bool includeTransfers = false,
  }) {
    if (includeDuplicates) return 0;
    return duplicateRowsCount;
  }

  int effectiveSkippedCount({bool includeTransfers = false}) {
    return structuralSkippedCount +
        userSkippedRowsCount +
        (includeTransfers ? 0 : transfersSkippedCount);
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
    List<SkippedRow>? skippedRows,
    Set<String>? detectedWallets,
    Set<String>? detectedCurrencies,
    Map<String, String>? categoryMappings,
    Map<String, int>? columnMap,
    List<String>? rawHeaders,
    double? confidence,
    int? skippedPreambleRows,
    int? defaultedToOtherCount,
    int? unclosedQuoteRowIndex,
    List<CsvEncoding>? tiedEncodings,
    DateAmbiguityInfo? dateAmbiguity,
    NumberConvention? numberConvention,
    bool? isHeaderAssumed,
  }) {
    return ImportPreviewData(
      format: format ?? this.format,
      delimiter: delimiter ?? this.delimiter,
      dateFormatPreference: dateFormatPreference ?? this.dateFormatPreference,
      encoding: encoding ?? this.encoding,
      rawBytes: rawBytes ?? this.rawBytes,
      rows: rows ?? this.rows,
      skippedRows: skippedRows ?? this.skippedRows,
      detectedWallets: detectedWallets ?? this.detectedWallets,
      detectedCurrencies: detectedCurrencies ?? this.detectedCurrencies,
      categoryMappings: categoryMappings ?? this.categoryMappings,
      columnMap: columnMap ?? this.columnMap,
      rawHeaders: rawHeaders ?? this.rawHeaders,
      confidence: confidence ?? this.confidence,
      skippedPreambleRows: skippedPreambleRows ?? this.skippedPreambleRows,
      defaultedToOtherCount: defaultedToOtherCount ?? this.defaultedToOtherCount,
      unclosedQuoteRowIndex: unclosedQuoteRowIndex ?? this.unclosedQuoteRowIndex,
      tiedEncodings: tiedEncodings ?? this.tiedEncodings,
      dateAmbiguity: dateAmbiguity ?? this.dateAmbiguity,
      numberConvention: numberConvention ?? this.numberConvention,
      isHeaderAssumed: isHeaderAssumed ?? this.isHeaderAssumed,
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
