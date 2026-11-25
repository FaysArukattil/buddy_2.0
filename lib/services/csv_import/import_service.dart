// lib/services/csv_import/import_service.dart
import 'dart:isolate';
import '../../models/transaction.dart';
import '../currency_service.dart';
import 'csv_models.dart';
import 'csv_reader.dart';
import 'csv_text_utils.dart';
import 'format_detector.dart';
import 'date_parser.dart';
import 'amount_parser.dart';
import 'row_mapper.dart';

/// Orchestrates pure CSV parsing, format detection, row mapping,
/// reconciliation tracking, and duplicate detection without performing any DB writes.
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
    Map<int, String>? forcedRowTypes,
    String? countryCode,
    String? localeCode,
  }) {
    final effectiveDelimiter = forcedDelimiter ?? CsvReader.detectDelimiter(content);
    final parseOutput = CsvReader.parseStringWithMeta(
      content,
      explicitDelimiter: effectiveDelimiter,
      keepBlankLines: true,
    );

    return _processParsedRows(
      rawRows: parseOutput.rows,
      unclosedQuoteRowIndex: parseOutput.unclosedQuoteRowIndex,
      delimiter: effectiveDelimiter,
      existingTransactions: existingTransactions,
      forcedDatePreference: forcedDatePreference,
      forcedFormat: forcedFormat,
      customCategoryMappings: customCategoryMappings,
      forcedColumnMap: forcedColumnMap,
      forcedRowTypes: forcedRowTypes,
      countryCode: countryCode,
      localeCode: localeCode,
    );
  }

  /// Asynchronous isolate wrapper so 2,000-row detection & mapping never block the UI thread.
  static Future<ImportPreviewData> processBytesAsync(
    List<int> bytes, {
    String? fileName,
    List<TransactionModel> existingTransactions = const [],
    DateFormatPreference? forcedDatePreference,
    ImportFormat? forcedFormat,
    String? forcedDelimiter,
    CsvEncoding? forcedEncoding,
    Map<String, String>? customCategoryMappings,
    Map<String, int>? forcedColumnMap,
    Map<int, String>? forcedRowTypes,
    String? countryCode,
    String? localeCode,
  }) {
    final effCountry = countryCode ?? CurrencyService.countryCode;
    final effLocale = localeCode ?? CurrencyService.localeCode;
    return Isolate.run(
      () => processBytes(
        bytes,
        fileName: fileName,
        existingTransactions: existingTransactions,
        forcedDatePreference: forcedDatePreference,
        forcedFormat: forcedFormat,
        forcedDelimiter: forcedDelimiter,
        forcedEncoding: forcedEncoding,
        customCategoryMappings: customCategoryMappings,
        forcedColumnMap: forcedColumnMap,
        forcedRowTypes: forcedRowTypes,
        countryCode: effCountry,
        localeCode: effLocale,
      ),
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
    Map<int, String>? forcedRowTypes,
    String? countryCode,
    String? localeCode,
  }) {
    // 1. Check for Excel file rejection
    if (CsvReader.isExcelBytes(bytes) ||
        (fileName != null &&
            (fileName.toLowerCase().endsWith('.xlsx') ||
                fileName.toLowerCase().endsWith('.xls')))) {
      throw const CsvExcelFileException();
    }

    final encResult = forcedEncoding != null
        ? EncodingDetectionResult(encoding: forcedEncoding)
        : CsvReader.detectEncodingWithMeta(bytes);
    final text = CsvReader.decodeBytes(bytes, encoding: encResult.encoding);
    final preview = processString(
      text,
      existingTransactions: existingTransactions,
      forcedDatePreference: forcedDatePreference,
      forcedFormat: forcedFormat,
      forcedDelimiter: forcedDelimiter,
      customCategoryMappings: customCategoryMappings,
      forcedColumnMap: forcedColumnMap,
      forcedRowTypes: forcedRowTypes,
      countryCode: countryCode,
      localeCode: localeCode,
    );
    return preview.copyWith(
      encoding: encResult.encoding,
      tiedEncodings: encResult.tiedCandidates,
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
    Map<int, String>? forcedRowTypes,
    String? countryCode,
    String? localeCode,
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
      forcedRowTypes: forcedRowTypes,
    );
  }

  /// Core mapping and deduplication pipeline.
  static ImportPreviewData _processParsedRows({
    required List<List<dynamic>> rawRows,
    required String delimiter,
    int? unclosedQuoteRowIndex,
    List<TransactionModel> existingTransactions = const [],
    DateFormatPreference? forcedDatePreference,
    ImportFormat? forcedFormat,
    Map<String, String>? customCategoryMappings,
    Map<String, int>? forcedColumnMap,
    Map<int, String>? forcedRowTypes,
    String? countryCode,
    String? localeCode,
  }) {
    if (rawRows.isEmpty) {
      return ImportPreviewData(
        format: forcedFormat ?? ImportFormat.other,
        delimiter: delimiter,
        dateFormatPreference: forcedDatePreference ?? DateFormatPreference.auto,
        rows: const [],
      );
    }

    // 1. Analyze rows for headers, preambles, blanks, repeated headers, and summaries
    final analysis = FormatDetector.analyzeRows(
      rawRows,
      delimiter: delimiter,
      unclosedQuoteRowIndex: unclosedQuoteRowIndex,
    );
    var formatResult = analysis.result;

    if (forcedFormat != null) {
      formatResult = FormatDetectionResult(
        format: forcedFormat,
        confidence: 1.0,
        delimiter: delimiter,
        rawHeaders: formatResult.rawHeaders,
        columnMap: forcedColumnMap ?? formatResult.columnMap,
        isHeaderAssumed: formatResult.isHeaderAssumed,
      );
    } else if (forcedColumnMap != null) {
      formatResult = FormatDetectionResult(
        format: formatResult.format,
        confidence: 1.0,
        delimiter: delimiter,
        rawHeaders: formatResult.rawHeaders,
        columnMap: forcedColumnMap,
        isHeaderAssumed: formatResult.isHeaderAssumed,
      );
    }

    final dataRows = analysis.dataRows;

    // 2. Scan date columns to resolve date ambiguity across the entire file
    final effCountry = countryCode ?? CurrencyService.countryCode;
    final effLocale = localeCode ?? CurrencyService.localeCode;
    DateAmbiguityInfo dateAmbiguity = const DateAmbiguityInfo();
    if (formatResult.columnMap.containsKey('date')) {
      final dateColIdx = formatResult.columnMap['date']!;
      final dateSamples = dataRows
          .where((r) => r.cells.length > dateColIdx)
          .map((r) => r.cells[dateColIdx]?.toString() ?? '')
          .where((s) => CsvTextUtils.stripInvisible(s).isNotEmpty)
          .toList();
      dateAmbiguity = CsvDateParser.analyzeAmbiguity(
        dateSamples,
        countryCode: effCountry,
        localeCode: effLocale,
      );
    }

    DateFormatPreference datePreference =
        forcedDatePreference ??
        (dateAmbiguity.isAmbiguous
            ? dateAmbiguity.resolvedPreference
            : dateAmbiguity.resolvedPreference);
    if (forcedDatePreference != null && forcedDatePreference != DateFormatPreference.auto) {
      dateAmbiguity = DateAmbiguityInfo(
        resolvedPreference: forcedDatePreference,
        isAmbiguous: false,
      );
      datePreference = forcedDatePreference;
    }

    // 2b. Scan amount columns once to infer column-wide decimal/thousands convention
    NumberConvention numberConvention = NumberConvention.auto;
    final rawAmtSamples = <String>[];
    for (final colKey in ['amount', 'incomeAmount', 'expenseAmount']) {
      final colIdx = formatResult.columnMap[colKey];
      if (colIdx != null) {
        for (final r in dataRows) {
          if (r.cells.length > colIdx) {
            final v = CsvTextUtils.stripInvisible(r.cells[colIdx]?.toString() ?? '');
            if (v.isNotEmpty) rawAmtSamples.add(v);
          }
        }
      }
    }
    if (rawAmtSamples.isNotEmpty) {
      numberConvention = CsvAmountParser.detectColumnConvention(rawAmtSamples);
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
        if (r.cells.length > amtCol) {
          final parsed = CsvAmountParser.parse(
            r.cells[amtCol]?.toString() ?? '',
            convention: numberConvention,
          );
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
    int defaultedToOtherCount = 0;

    for (final indexedRow in dataRows) {
      final rawRow = indexedRow.cells;
      final isUnclosed = unclosedQuoteRowIndex != null &&
          indexedRow.rawRowIndex == (unclosedQuoteRowIndex + 1);

      final mapped = RowMapper.mapRow(
        row: rawRow,
        rawRowIndex: indexedRow.rawRowIndex,
        formatResult: formatResult,
        datePreference: datePreference,
        numberConvention: numberConvention,
        customCategoryMappings: customCategoryMappings,
        hasSignedAmounts: hasSignedAmounts,
        forcedRowType: forcedRowTypes?[indexedRow.rawRowIndex],
        isUnclosedQuoteRow: isUnclosed,
      );

      if (mapped.isValid &&
          !mapped.isTransfer &&
          mapped.rawCategory == null &&
          mapped.category == 'Other') {
        defaultedToOtherCount++;
      }

      // Track wallets & currencies
      if (mapped.wallet != null && mapped.wallet!.isNotEmpty) {
        detectedWallets.add(mapped.wallet!);
      }
      if (formatResult.columnMap.containsKey('currency')) {
        final curIdx = formatResult.columnMap['currency']!;
        if (curIdx < rawRow.length) {
          final cur = CsvTextUtils.stripInvisible(rawRow[curIdx]?.toString() ?? '');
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
      skippedRows: analysis.skippedRows,
      detectedWallets: detectedWallets,
      detectedCurrencies: detectedCurrencies,
      categoryMappings: customCategoryMappings ?? const {},
      columnMap: formatResult.columnMap,
      rawHeaders: formatResult.rawHeaders,
      confidence: formatResult.confidence,
      skippedPreambleRows: analysis.skippedPreambleRows,
      defaultedToOtherCount: defaultedToOtherCount,
      unclosedQuoteRowIndex:
          unclosedQuoteRowIndex != null ? unclosedQuoteRowIndex + 1 : null,
      dateAmbiguity: dateAmbiguity,
      numberConvention: numberConvention,
      isHeaderAssumed: formatResult.isHeaderAssumed,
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
