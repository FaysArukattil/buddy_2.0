// lib/services/csv_import/import_service.dart
import '../../models/transaction.dart';
import 'csv_models.dart';
import 'csv_reader.dart';
import 'format_detector.dart';
import 'date_parser.dart';
import 'row_mapper.dart';

/// Orchestrates pure CSV parsing, format detection, row mapping,
/// and duplicate detection without performing any database writes.
class CsvImportService {
  CsvImportService._();

  /// Parses raw CSV string into an [ImportPreviewData] model.
  static ImportPreviewData processString(
    String content, {
    List<TransactionModel> existingTransactions = const [],
    DateFormatPreference? forcedDatePreference,
    ImportFormat? forcedFormat,
    String? forcedDelimiter,
    Map<String, String>? customCategoryMappings,
  }) {
    final rawRows = CsvReader.parseString(
      content,
      explicitDelimiter: forcedDelimiter,
    );

    return _processParsedRows(
      rawRows: rawRows,
      delimiter: forcedDelimiter ?? CsvReader.detectDelimiter(content),
      existingTransactions: existingTransactions,
      forcedDatePreference: forcedDatePreference,
      forcedFormat: forcedFormat,
      customCategoryMappings: customCategoryMappings,
    );
  }

  /// Parses raw file bytes into an [ImportPreviewData] model.
  static ImportPreviewData processBytes(
    List<int> bytes, {
    List<TransactionModel> existingTransactions = const [],
    DateFormatPreference? forcedDatePreference,
    ImportFormat? forcedFormat,
    String? forcedDelimiter,
    CsvEncoding? forcedEncoding,
    Map<String, String>? customCategoryMappings,
  }) {
    final encoding = forcedEncoding ?? CsvReader.detectEncoding(bytes);
    final text = CsvReader.decodeBytes(bytes, encoding: encoding);
    final preview = processString(
      text,
      existingTransactions: existingTransactions,
      forcedDatePreference: forcedDatePreference,
      forcedFormat: forcedFormat,
      forcedDelimiter: forcedDelimiter,
      customCategoryMappings: customCategoryMappings,
    );
    return preview.copyWith(
      encoding: encoding,
      rawBytes: bytes,
    );
  }

  /// Core mapping and deduplication pipeline.
  static ImportPreviewData _processParsedRows({
    required List<List<dynamic>> rawRows,
    required String delimiter,
    List<TransactionModel> existingTransactions = const [],
    DateFormatPreference? forcedDatePreference,
    ImportFormat? forcedFormat,
    Map<String, String>? customCategoryMappings,
  }) {
    if (rawRows.isEmpty) {
      return ImportPreviewData(
        format: forcedFormat ?? ImportFormat.generic,
        delimiter: delimiter,
        dateFormatPreference: forcedDatePreference ?? DateFormatPreference.auto,
        rows: const [],
      );
    }

    // 1. Detect headers and format
    final headerRow = rawRows.first;
    var formatResult = FormatDetector.detect(headerRow, delimiter: delimiter);
    if (forcedFormat != null) {
      formatResult = FormatDetectionResult(
        format: forcedFormat,
        confidence: 1.0,
        delimiter: delimiter,
        rawHeaders: formatResult.rawHeaders,
        columnMap: formatResult.columnMap,
      );
    }

    final dataRows = rawRows.skip(1).toList();

    // 2. Scan date columns to resolve date ambiguity across the entire file
    DateFormatPreference datePreference =
        forcedDatePreference ?? DateFormatPreference.auto;

    if (datePreference == DateFormatPreference.auto &&
        formatResult.columnMap.containsKey('date')) {
      final dateColIdx = formatResult.columnMap['date']!;
      final dateSamples = dataRows
          .where((r) => r.length > dateColIdx)
          .map((r) => r[dateColIdx]?.toString() ?? '')
          .where((s) => s.trim().isNotEmpty)
          .toList();
      datePreference = CsvDateParser.resolveAmbiguity(dateSamples);
    }

    // 3. Build deduplication signature indexes from existing transactions ONLY
    final existingMinuteSignatures = <String>{};
    final existingDaySignatures = <String>{};

    for (final txn in existingTransactions) {
      existingMinuteSignatures.add(computeMinuteSignature(
        type: txn.type,
        category: txn.category,
        amount: txn.amount,
        note: txn.note,
        date: txn.date,
      ));
      existingDaySignatures.add(computeDaySignature(
        type: txn.type,
        category: txn.category,
        amount: txn.amount,
        note: txn.note,
        date: txn.date,
      ));
    }

    // 4. Map data rows and detect duplicates against existing transactions ONLY.
    // Rows within the same file are NEVER compared against each other.
    final mappedRows = <ImportRow>[];
    final detectedWallets = <String>{};
    final detectedCurrencies = <String>{};

    for (int i = 0; i < dataRows.length; i++) {
      final rawRow = dataRows[i];
      // Skip completely empty lines
      if (rawRow.every((cell) => cell == null || cell.toString().trim().isEmpty)) {
        continue;
      }

      final mapped = RowMapper.mapRow(
        row: rawRow,
        rawRowIndex: i + 2, // 1-based, accounts for header row
        formatResult: formatResult,
        datePreference: datePreference,
        customCategoryMappings: customCategoryMappings,
      );

      // Track wallets & currencies
      if (mapped.wallet != null && mapped.wallet!.isNotEmpty) {
        detectedWallets.add(mapped.wallet!);
      }
      if (formatResult.columnMap.containsKey('currency')) {
        final curIdx = formatResult.columnMap['currency']!;
        if (curIdx < rawRow.length) {
          final cur = rawRow[curIdx]?.toString().trim() ?? '';
          if (cur.isNotEmpty) detectedCurrencies.add(cur);
        }
      }

      // Check for duplicates ONLY against existing Buddy transactions
      bool isDuplicate = false;
      if (mapped.isValid && mapped.date != null && mapped.amount != null) {
        if (mapped.hasTime) {
          final sig = computeMinuteSignature(
            type: mapped.type!,
            category: mapped.category!,
            amount: mapped.amount!,
            note: mapped.note,
            date: mapped.date!,
          );
          isDuplicate = existingMinuteSignatures.contains(sig);
        } else {
          final sig = computeDaySignature(
            type: mapped.type!,
            category: mapped.category!,
            amount: mapped.amount!,
            note: mapped.note,
            date: mapped.date!,
          );
          isDuplicate = existingDaySignatures.contains(sig);
        }
      }

      mappedRows.add(mapped.copyWith(isDuplicate: isDuplicate));
    }

    return ImportPreviewData(
      format: formatResult.format,
      delimiter: delimiter,
      dateFormatPreference: datePreference,
      rows: mappedRows,
      detectedWallets: detectedWallets,
      detectedCurrencies: detectedCurrencies,
      categoryMappings: customCategoryMappings ?? const {},
    );
  }

  /// For files with a real time component: matches within the same minute.
  static String computeMinuteSignature({
    required String type,
    required String category,
    required double amount,
    required String? note,
    required DateTime date,
  }) {
    final clean = TransactionModel.cleanNoteText(note) ?? '';
    final minuteBucket = DateTime(
      date.year,
      date.month,
      date.day,
      date.hour,
      date.minute,
    ).millisecondsSinceEpoch;
    return '${type.toLowerCase().trim()}_${category.toLowerCase().trim()}_${amount.toStringAsFixed(2)}_${clean.toLowerCase()}_$minuteBucket';
  }

  /// For date-only files (no time component): matches within the same calendar day.
  static String computeDaySignature({
    required String type,
    required String category,
    required double amount,
    required String? note,
    required DateTime date,
  }) {
    final clean = TransactionModel.cleanNoteText(note) ?? '';
    final dayBucket = DateTime(
      date.year,
      date.month,
      date.day,
    ).millisecondsSinceEpoch;
    return '${type.toLowerCase().trim()}_${category.toLowerCase().trim()}_${amount.toStringAsFixed(2)}_${clean.toLowerCase()}_$dayBucket';
  }

  /// Deprecated alias for backwards compatibility.
  static String computeSignature({
    required String type,
    required String category,
    required double amount,
    required String? note,
    required DateTime date,
  }) =>
      computeMinuteSignature(
        type: type,
        category: category,
        amount: amount,
        note: note,
        date: date,
      );
}
