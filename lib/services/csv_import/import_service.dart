// lib/services/csv_import/import_service.dart
import '../../models/transaction.dart';
import 'csv_models.dart';
import 'csv_reader.dart';
import 'format_detector.dart';
import 'date_parser.dart';
import 'amount_parser.dart';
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
    Map<String, int>? forcedColumnMap,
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
      forcedColumnMap: forcedColumnMap,
    );
  }

  /// Parses raw file bytes into an [ImportPreviewData] model.
  static ImportPreviewData processBytes(
    List<int> bytes, {
    String? fileName,
    List<TransactionModel> existingTransactions = const [],
    DateFormatPreference? forcedDatePreference,
    ImportFormat? forcedFormat,
    String? forcedDelimiter,
    CsvEncoding? forcedEncoding,
    Map<String, String>? customCategoryMappings,
    Map<String, int>? forcedColumnMap,
  }) {
    // 1. Check for Excel file rejection
    if (CsvReader.isExcelBytes(bytes) ||
        (fileName != null &&
            (fileName.toLowerCase().endsWith('.xlsx') ||
                fileName.toLowerCase().endsWith('.xls')))) {
      throw const CsvExcelFileException();
    }

    final encoding = forcedEncoding ?? CsvReader.detectEncoding(bytes);
    final text = CsvReader.decodeBytes(bytes, encoding: encoding);
    final preview = processString(
      text,
      existingTransactions: existingTransactions,
      forcedDatePreference: forcedDatePreference,
      forcedFormat: forcedFormat,
      forcedDelimiter: forcedDelimiter,
      customCategoryMappings: customCategoryMappings,
      forcedColumnMap: forcedColumnMap,
    );
    return preview.copyWith(
      encoding: encoding,
      rawBytes: bytes,
    );
  }

  /// Convenience wrapper to generate an [ImportPreviewData] directly from bytes.
  static ImportPreviewData generatePreview(
    List<int> bytes, {
    String? fileName,
    List<TransactionModel> existingTransactions = const [],
    DateFormatPreference? forcedDatePreference,
    ImportFormat? forcedFormat,
    String? forcedDelimiter,
    CsvEncoding? forcedEncoding,
    Map<String, String>? customCategoryMappings,
    Map<String, int>? forcedColumnMap,
  }) {
    return processBytes(
      bytes,
      fileName: fileName,
      existingTransactions: existingTransactions,
      forcedDatePreference: forcedDatePreference,
      forcedFormat: forcedFormat,
      forcedDelimiter: forcedDelimiter,
      forcedEncoding: forcedEncoding,
      customCategoryMappings: customCategoryMappings,
      forcedColumnMap: forcedColumnMap,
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
    Map<String, int>? forcedColumnMap,
  }) {
    if (rawRows.isEmpty) {
      return ImportPreviewData(
        format: forcedFormat ?? ImportFormat.other,
        delimiter: delimiter,
        dateFormatPreference: forcedDatePreference ?? DateFormatPreference.auto,
        rows: const [],
      );
    }

    // 1. Analyze rows for headers, preambles, and trailing totals
    final analysis = FormatDetector.analyzeRows(rawRows, delimiter: delimiter);
    var formatResult = analysis.result;

    if (forcedFormat != null) {
      formatResult = FormatDetectionResult(
        format: forcedFormat,
        confidence: 1.0,
        delimiter: delimiter,
        rawHeaders: formatResult.rawHeaders,
        columnMap: forcedColumnMap ?? formatResult.columnMap,
      );
    } else if (forcedColumnMap != null) {
      formatResult = FormatDetectionResult(
        format: formatResult.format,
        confidence: 1.0,
        delimiter: delimiter,
        rawHeaders: formatResult.rawHeaders,
        columnMap: forcedColumnMap,
      );
    }

    final dataRows = analysis.dataRows;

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

    // Detect if file uses signed amounts (negative = expense, positive = income)
    bool hasSignedAmounts = false;
    if (!formatResult.columnMap.containsKey('type') &&
        !formatResult.columnMap.containsKey('incomeAmount') &&
        !formatResult.columnMap.containsKey('expenseAmount') &&
        formatResult.columnMap.containsKey('amount')) {
      final amtCol = formatResult.columnMap['amount']!;
      for (final r in dataRows) {
        if (r.length > amtCol) {
          final parsed = CsvAmountParser.parse(r[amtCol]?.toString() ?? '');
          if (parsed.isValid && parsed.isNegative) {
            hasSignedAmounts = true;
            break;
          }
        }
      }
    }

    // 4. Map data rows and detect duplicates against existing transactions ONLY.
    final mappedRows = <ImportRow>[];
    final detectedWallets = <String>{};
    final detectedCurrencies = <String>{};

    for (int i = 0; i < dataRows.length; i++) {
      final rawRow = dataRows[i];
      if (rawRow.every((cell) => cell == null || cell.toString().trim().isEmpty)) {
        continue;
      }

      final mapped = RowMapper.mapRow(
        row: rawRow,
        rawRowIndex: analysis.skippedPreambleRows + i + 2,
        formatResult: formatResult,
        datePreference: datePreference,
        customCategoryMappings: customCategoryMappings,
        hasSignedAmounts: hasSignedAmounts,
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
      columnMap: formatResult.columnMap,
      rawHeaders: formatResult.rawHeaders,
      confidence: formatResult.confidence,
      skippedPreambleRows: analysis.skippedPreambleRows,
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

  /// For files without time: matches within the same calendar day.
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
}
