// lib/services/csv_import/format_detector.dart
import 'csv_models.dart';
import 'date_parser.dart';
import 'amount_parser.dart';
import 'csv_text_utils.dart';

/// Indexed CSV data row preserving original 1-based record index.
class IndexedCsvRow {
  final int rawRowIndex; // 1-based row index in parsed CSV
  final List<dynamic> cells;

  const IndexedCsvRow({
    required this.rawRowIndex,
    required this.cells,
  });
}

/// Result of complete file analysis including preamble, blank lines,
/// summary rows, repeated headers, and headerless fallback.
class DetectionAnalysis {
  final FormatDetectionResult result;
  final int headerRowIndex; // 0 if no preamble, >0 if preamble skipped, -1 if headerless
  final List<IndexedCsvRow> dataRows;
  final List<SkippedRow> skippedRows;

  const DetectionAnalysis({
    required this.result,
    required this.headerRowIndex,
    required this.dataRows,
    this.skippedRows = const [],
  });

  int get skippedPreambleRows => headerRowIndex > 0 ? headerRowIndex : 0;
}

/// Detects whether a CSV matches Buddy or Other CSV formats,
/// resolving column indices with multilingual aliases and handling preambles.
class FormatDetector {
  FormatDetector._();

  static const Map<String, List<String>> _columnAliases = {
    'date': [
      'date',
      'transaction date',
      'txn date',
      'date & time',
      'datetime',
      'trans date',
      'fecha',
      'datum',
      'تاريخ',
      'التاريخ',
      'تاريخ المعاملة',
      'تاريخ العملية',
      'तारीख',
      'दिनांक',
      'तिथि',
      'തീയതി',
      'തിയ്യതി',
      'дата',
      'tarih',
    ],
    'time': [
      'time',
      'transaction time',
      'hora',
      'zeit',
      'وقت',
      'الوقت',
      'समय',
      'സമയം',
      'время',
      'zaman',
      'saat',
    ],
    'amount': [
      'amount',
      'amt',
      'total',
      'value',
      'sum',
      'betrag',
      'importe',
      'monto',
      'сумма',
      'tutar',
      'miktar',
      'مبلغ',
      'المبلغ',
      'القيمة',
      'राशि',
      'रकम',
      'मूल्य',
      'തുക',
      'ആകെ തുക',
    ],
    'incomeAmount': [
      'income',
      'credit',
      'cr',
      'deposit',
      'received',
      'دخل',
      'الدخل',
      'إيراد',
      'ايراد',
      'الإيراد',
      'وارد',
      'مقبوضات',
      'دائن',
      'आय',
      'जमा',
      'आमदनी',
      'വരവ്',
      'നിക്ഷേപം',
    ],
    'expenseAmount': [
      'expense',
      'debit',
      'dr',
      'withdrawal',
      'withdrawn',
      'paid',
      'payment',
      'مصروف',
      'المصروف',
      'مصروفات',
      'المصروفات',
      'نفقات',
      'سحب',
      'صادر',
      'مدين',
      'खर्च',
      'व्यय',
      'निकासी',
      'ചിലവ്',
      'ചെലവ്',
      'പിൻവലിക്കൽ',
    ],
    'type': [
      'type',
      'transaction type',
      'income/expense',
      'flow',
      'dr/cr',
      'debit/credit',
      'نوع',
      'النوع',
      'نوع العملية',
      'نوع المعاملة',
      'प्रकार',
      'തരം',
      'ഇനം',
      'тип',
      'tür',
    ],
    'category': [
      'category',
      'category name',
      'categoria',
      'kategorie',
      'rubrique',
      'فئة',
      'الفئة',
      'تصنيف',
      'التصنيف',
      'श्रेणी',
      'वर्ग',
      'വിഭാഗം',
      'категория',
      'kategori',
    ],
    'note': [
      'note',
      'notes',
      'description',
      'memo',
      'narration',
      'remark',
      'remarks',
      'details',
      'ملاحظة',
      'الملاحظة',
      'ملاحظات',
      'الملاحظات',
      'وصف',
      'الوصف',
      'بيان',
      'البيان',
      'تفاصيل',
      'विवरण',
      'नोट',
      'टिप्पणी',
      'വിവരണം',
      'കുറിപ്പ്',
      'примечание',
      'описание',
      'заметка',
      'not',
      'açıklama',
    ],
    'source': [
      'source',
      'account source',
      'channel',
      'payment method',
      'مصدر',
      'المصدر',
    ],
    'wallet': [
      'wallet',
      'account',
      'account name',
      'bank',
      'ledger',
      'محفظة',
      'المحفظة',
      'حساب',
      'الحساب',
      'بنك',
      'البنك',
      'खाता',
      'बटुआ',
      'बैंक',
      'അക്കൗണ്ട്',
      'വാലറ്റ്',
      'ബാങ്ക്',
    ],
    'currency': [
      'currency',
      'curr',
      'currency code',
      'عملة',
      'العملة',
      'मुद्रा',
      'കറൻസി',
    ],
    'ignore': [
      'balance',
      'running balance',
      'closing balance',
      'account balance',
      'current balance',
      'net balance',
      'avail balance',
      'available balance',
      'opening balance',
      'ledger balance',
      'bal',
      'reason',
      'الرصيد',
      'رصيد',
      'الرصيد الختامي',
      'الرصيد المتبقي',
      'رصيد الحساب',
      'رصيد الإغلاق',
      'الرصيد الافتتاحي',
      'الرصيد الجاري',
      'शेष',
      'बकाया',
      'खाता शेष',
      'अंतिम शेष',
      'प्रारंभिक शेष',
      'ബാക്കി',
      'ശിഷ്ടം',
      'അക്കൗണ്ട് ബാലൻസ്',
      'ബാലൻസ്',
    ],
  };

  static const Set<String> _balanceKeywords = {
    'balance',
    'running balance',
    'closing balance',
    'account balance',
    'current balance',
    'net balance',
    'avail balance',
    'available balance',
    'opening balance',
    'ledger balance',
    'bal',
    'الرصيد',
    'رصيد',
    'الرصيد الختامي',
    'الرصيد المتبقي',
    'رصيد الحساب',
    'رصيد الإغلاق',
    'الرصيد الافتتاحي',
    'الرصيد الجاري',
    'शेष',
    'बकाया',
    'खाता शेष',
    'अंतिम शेष',
    'प्रारंभिक शेष',
    'ബാക്കി',
    'ശിഷ്ടം',
    'അക്കൗണ്ട് ബാലൻസ്',
    'ബാലൻസ്',
  };

  /// Checks if a header indicates a balance or running total column.
  static bool isBalanceHeader(String header) {
    final norm = _normalizeHeader(header);
    if (norm.isEmpty) return false;
    for (final kw in _balanceKeywords) {
      if (norm == kw || norm.startsWith('$kw ') || norm.contains(kw)) {
        return true;
      }
    }
    return false;
  }

  /// Checks if a row is blank or contains only empty/whitespace cells (e.g. `,,,,,,`).
  static bool isBlankRow(List<dynamic> row) {
    if (row.isEmpty) return true;
    return row.every((c) => c == null || CsvTextUtils.stripInvisible(c.toString()).isEmpty);
  }

  /// Checks if a row represents a trailing summary, totals, or closing balance row.
  static bool isTrailingTotalRow(List<dynamic> row, {int? dateColIndex}) {
    if (isBlankRow(row)) return false;

    // Never classify a row as summary if its Date cell is a valid date.
    if (dateColIndex != null && dateColIndex >= 0 && dateColIndex < row.length) {
      final dateCell = CsvTextUtils.stripInvisible(row[dateColIndex]?.toString() ?? '');
      if (dateCell.isNotEmpty && CsvDateParser.parse(rawDate: dateCell) != null) {
        return false;
      }
    }

    final cellsLower = row
        .map((e) => CsvTextUtils.stripInvisible(e?.toString() ?? '').toLowerCase())
        .where((s) => s.isNotEmpty)
        .toList();
    if (cellsLower.isEmpty) return false;

    final firstCell = cellsLower.first;
    final rowText = cellsLower.join(' ');

    const exactSummaryLabels = {
      'total',
      'totals',
      'grand total',
      'subtotal',
      'summary',
      'closing balance',
      'ending balance',
      'final balance',
      'opening balance',
      'net total',
      'المجموع',
      'الإجمالي',
      'الاجمالي',
      'الرصيد النهائي',
      'الرصيد الختامي',
      'कुल',
      'ആകെ',
    };

    if (exactSummaryLabels.contains(firstCell)) {
      return true;
    }

    for (final kw in exactSummaryLabels) {
      if (firstCell.startsWith(kw) || rowText.contains(kw)) {
        // Ensure a valid date isn't present in col 0
        if (CsvDateParser.parse(rawDate: firstCell) == null) {
          return true;
        }
      }
    }
    return false;
  }

  /// Checks if a data row repeats the file's header row (e.g. merged CSV exports).
  static bool isRepeatedHeaderRow(
    List<dynamic> row,
    List<String> rawHeaders,
  ) {
    if (rawHeaders.isEmpty || isBlankRow(row)) return false;
    final normRow = row.map((e) => _normalizeHeader(e?.toString() ?? '')).toList();
    final normHeader = rawHeaders.map(_normalizeHeader).toList();

    // Trim trailing empty cells on either side before comparing
    while (normRow.isNotEmpty && normRow.last.isEmpty) {
      normRow.removeLast();
    }
    while (normHeader.isNotEmpty && normHeader.last.isEmpty) {
      normHeader.removeLast();
    }
    if (normRow.length != normHeader.length || normRow.isEmpty) return false;

    int exactMatches = 0;
    for (int i = 0; i < normRow.length; i++) {
      if (normRow[i] == normHeader[i]) exactMatches++;
    }
    return exactMatches == normHeader.length;
  }

  /// Evaluates rows from a CSV to find the true header row (skipping preambles)
  /// or inferring columns if the CSV is completely headerless, and records every skipped line.
  static DetectionAnalysis analyzeRows(
    List<List<dynamic>> rows, {
    required String delimiter,
    int? unclosedQuoteRowIndex,
  }) {
    if (rows.isEmpty) {
      return DetectionAnalysis(
        result: FormatDetectionResult(
          format: ImportFormat.other,
          confidence: 0.0,
          delimiter: delimiter,
          rawHeaders: const [],
          columnMap: const {},
        ),
        headerRowIndex: -1,
        dataRows: const [],
      );
    }

    // 1. Scan up to first 10 non-blank rows to locate best candidate header row
    int bestHeaderIndex = -1;
    FormatDetectionResult? bestResult;
    int bestScore = -1;

    final maxScan = rows.length < 12 ? rows.length : 12;
    for (int i = 0; i < maxScan; i++) {
      final candidateRow = rows[i];
      if (isBlankRow(candidateRow)) continue;

      final res = detect(candidateRow, delimiter: delimiter);
      final colMap = res.columnMap;

      int score = 0;
      if (colMap.containsKey('date')) score += 3;
      if (colMap.containsKey('amount')) score += 3;
      if (colMap.containsKey('incomeAmount') &&
          colMap.containsKey('expenseAmount')) {
        score += 4;
      }
      if (colMap.containsKey('category')) score += 2;
      if (colMap.containsKey('type')) score += 1;
      if (colMap.containsKey('note')) score += 1;

      final hasDate = colMap.containsKey('date');
      final hasAmount = colMap.containsKey('amount') ||
          (colMap.containsKey('incomeAmount') &&
              colMap.containsKey('expenseAmount'));

      if (hasDate && hasAmount && score > bestScore) {
        bestScore = score;
        bestHeaderIndex = i;
        bestResult = res;
      }
    }

    // 2. Valid header row found
    if (bestHeaderIndex >= 0 && bestResult != null) {
      final skipped = <SkippedRow>[];
      final dataRows = <IndexedCsvRow>[];

      for (int i = 0; i < bestHeaderIndex; i++) {
        final r = rows[i];
        skipped.add(SkippedRow(
          rawRowIndex: i + 1,
          reason: isBlankRow(r) ? SkipReason.blank : SkipReason.preamble,
          previewText: r.map((e) => e?.toString().trim() ?? '').where((s) => s.isNotEmpty).join(' '),
        ));
      }

      final dateCol = bestResult.columnMap['date'];
      for (int i = bestHeaderIndex + 1; i < rows.length; i++) {
        final r = rows[i];
        final isUnclosed = unclosedQuoteRowIndex == i;

        if (!isUnclosed && isBlankRow(r)) {
          skipped.add(SkippedRow(
            rawRowIndex: i + 1,
            reason: SkipReason.blank,
          ));
          continue;
        }
        if (!isUnclosed && isRepeatedHeaderRow(r, bestResult.rawHeaders)) {
          skipped.add(SkippedRow(
            rawRowIndex: i + 1,
            reason: SkipReason.repeatedHeader,
            previewText: r.map((e) => e?.toString().trim() ?? '').join(delimiter),
          ));
          continue;
        }
        if (!isUnclosed && isTrailingTotalRow(r, dateColIndex: dateCol)) {
          skipped.add(SkippedRow(
            rawRowIndex: i + 1,
            reason: SkipReason.summary,
            previewText: r.map((e) => e?.toString().trim() ?? '').where((s) => s.isNotEmpty).join(' '),
          ));
          continue;
        }
        dataRows.add(IndexedCsvRow(rawRowIndex: i + 1, cells: r));
      }

      return DetectionAnalysis(
        result: bestResult,
        headerRowIndex: bestHeaderIndex,
        dataRows: dataRows,
        skippedRows: skipped,
      );
    }

    // 2b. Check if first non-blank row looks like an unmapped/unknown header row:
    final firstNonBlankIdx = rows.indexWhere((r) => !isBlankRow(r));
    if (firstNonBlankIdx >= 0 && rows.length > firstNonBlankIdx + 1) {
      final firstRow = rows[firstNonBlankIdx];
      final bool firstRowHasDateOrAmount = firstRow.any((cell) {
        final str = CsvTextUtils.stripInvisible(cell?.toString() ?? '');
        if (str.isEmpty) return false;
        if (CsvDateParser.parse(rawDate: str) != null) return true;
        final amt = CsvAmountParser.parse(str);
        return amt.isValid && amt.value > 0;
      });

      if (!firstRowHasDateOrAmount) {
        final subsequentHasDateOrAmount =
            rows.skip(firstNonBlankIdx + 1).where((r) => !isBlankRow(r)).take(3).any((row) {
          return row.any((cell) {
            final str = CsvTextUtils.stripInvisible(cell?.toString() ?? '');
            if (str.isEmpty) return false;
            if (CsvDateParser.parse(rawDate: str) != null) return true;
            final amt = CsvAmountParser.parse(str);
            return amt.isValid && amt.value > 0;
          });
        });

        if (subsequentHasDateOrAmount) {
          final rawHeaders =
              firstRow.map((e) => CsvTextUtils.stripInvisible(e?.toString() ?? '')).toList();
          final detected = detect(firstRow, delimiter: delimiter);
          final unknownHeaderResult = FormatDetectionResult(
            format: ImportFormat.other,
            confidence: 0.3,
            delimiter: delimiter,
            rawHeaders: rawHeaders,
            columnMap: detected.columnMap,
            isHeaderAssumed: false,
          );

          final skipped = <SkippedRow>[];
          final dataRows = <IndexedCsvRow>[];
          for (int i = 0; i < firstNonBlankIdx; i++) {
            skipped.add(SkippedRow(
              rawRowIndex: i + 1,
              reason: SkipReason.blank,
            ));
          }
          final dateCol = unknownHeaderResult.columnMap['date'];
          for (int i = firstNonBlankIdx + 1; i < rows.length; i++) {
            final r = rows[i];
            if (unclosedQuoteRowIndex != i && isBlankRow(r)) {
              skipped.add(SkippedRow(rawRowIndex: i + 1, reason: SkipReason.blank));
              continue;
            }
            if (unclosedQuoteRowIndex != i && isTrailingTotalRow(r, dateColIndex: dateCol)) {
              skipped.add(SkippedRow(
                rawRowIndex: i + 1,
                reason: SkipReason.summary,
                previewText: r.map((e) => e?.toString().trim() ?? '').where((s) => s.isNotEmpty).join(' '),
              ));
              continue;
            }
            dataRows.add(IndexedCsvRow(rawRowIndex: i + 1, cells: r));
          }

          return DetectionAnalysis(
            result: unknownHeaderResult,
            headerRowIndex: firstNonBlankIdx,
            dataRows: dataRows,
            skippedRows: skipped,
          );
        }
      }
    }

    // 3. Headerless CSV detection: infer columns from non-blank data cells
    final nonBlankRows = rows.where((r) => !isBlankRow(r)).toList();
    final inferred = _inferHeaderlessColumns(nonBlankRows, delimiter: delimiter);

    final skipped = <SkippedRow>[];
    final dataRows = <IndexedCsvRow>[];
    final dateCol = inferred.columnMap['date'];
    for (int i = 0; i < rows.length; i++) {
      final r = rows[i];
      if (unclosedQuoteRowIndex != i && isBlankRow(r)) {
        skipped.add(SkippedRow(rawRowIndex: i + 1, reason: SkipReason.blank));
        continue;
      }
      if (unclosedQuoteRowIndex != i && isTrailingTotalRow(r, dateColIndex: dateCol)) {
        skipped.add(SkippedRow(
          rawRowIndex: i + 1,
          reason: SkipReason.summary,
          previewText: r.map((e) => e?.toString().trim() ?? '').where((s) => s.isNotEmpty).join(' '),
        ));
        continue;
      }
      dataRows.add(IndexedCsvRow(rawRowIndex: i + 1, cells: r));
    }

    return DetectionAnalysis(
      result: inferred,
      headerRowIndex: -1,
      dataRows: dataRows,
      skippedRows: skipped,
    );
  }

  /// Inspects a single [headerRow] to detect format and resolve column indices.
  static FormatDetectionResult detect(
    List<dynamic> headerRow, {
    required String delimiter,
  }) {
    final rawHeaders = headerRow
        .map((e) => CsvTextUtils.stripInvisible(e?.toString() ?? ''))
        .toList();

    final normalizedHeaders = rawHeaders.map(_normalizeHeader).toList();
    final columnMap = <String, int>{};
    int unmappedNonEmptyHeaders = 0;

    for (int colIndex = 0; colIndex < normalizedHeaders.length; colIndex++) {
      final norm = normalizedHeaders[colIndex];
      if (norm.isEmpty) continue;

      if (isBalanceHeader(norm)) {
        if (!columnMap.containsKey('ignore')) {
          columnMap['ignore'] = colIndex;
        }
        continue;
      }

      bool matchedAny = false;
      for (final entry in _columnAliases.entries) {
        final key = entry.key;
        final aliases = entry.value;

        final isMatch = aliases.any((alias) {
          if (norm == alias) return true;
          if (alias.length <= 3) {
            return norm.startsWith('$alias ') ||
                norm.endsWith(' $alias') ||
                norm.contains(' $alias ');
          }
          return norm.startsWith('$alias ') ||
              norm.endsWith(' $alias') ||
              norm.contains(' $alias ') ||
              norm.contains(alias);
        });
        if (isMatch) {
          matchedAny = true;
          if (!columnMap.containsKey(key)) {
            columnMap[key] = colIndex;
          }
          break;
        }
      }
      if (!matchedAny) {
        unmappedNonEmptyHeaders++;
      }
    }

    // 1. Check Buddy format
    final isBuddyExact =
        columnMap.containsKey('date') &&
        columnMap.containsKey('amount') &&
        columnMap.containsKey('type') &&
        columnMap.containsKey('category');

    final hasBuddySpecificHeaders =
        normalizedHeaders.contains('category') &&
        normalizedHeaders.contains('type') &&
        normalizedHeaders.contains('note') &&
        normalizedHeaders.contains('date') &&
        normalizedHeaders.contains('amount');

    if (hasBuddySpecificHeaders && !columnMap.containsKey('wallet')) {
      return FormatDetectionResult(
        format: ImportFormat.buddy,
        confidence: 1.0,
        delimiter: delimiter,
        rawHeaders: rawHeaders,
        columnMap: columnMap,
      );
    }

    // 2. Check Other candidate format (e.g. has wallet or currency)
    final isOtherCandidate =
        columnMap.containsKey('date') &&
        columnMap.containsKey('amount') &&
        columnMap.containsKey('category') &&
        (columnMap.containsKey('wallet') || columnMap.containsKey('currency'));

    if (isOtherCandidate) {
      return FormatDetectionResult(
        format: ImportFormat.other,
        confidence: unmappedNonEmptyHeaders > 0 ? 0.65 : 0.85,
        delimiter: delimiter,
        rawHeaders: rawHeaders,
        columnMap: columnMap,
        isHeaderAssumed: false,
      );
    }

    // 3. Fallback
    double confidence = 0.2;
    if (unmappedNonEmptyHeaders > 0 && columnMap.containsKey('date')) {
      // File has unknown headers (e.g. German 'Beschreibung'): trigger Match columns flow
      confidence = 0.65;
    } else if (isBuddyExact) {
      confidence = 0.90;
    } else if (columnMap.containsKey('date') &&
        (columnMap.containsKey('amount') ||
            (columnMap.containsKey('incomeAmount') &&
                columnMap.containsKey('expenseAmount')))) {
      confidence = 0.85;
    } else if (columnMap.containsKey('amount') || columnMap.containsKey('date')) {
      confidence = 0.40;
    }

    return FormatDetectionResult(
      format: ImportFormat.other,
      confidence: confidence,
      delimiter: delimiter,
      rawHeaders: rawHeaders,
      columnMap: columnMap,
    );
  }

  /// Infers column mapping for files with NO headers by inspecting cell contents.
  static FormatDetectionResult _inferHeaderlessColumns(
    List<List<dynamic>> rows, {
    required String delimiter,
  }) {
    final sampleRows = rows.take(5).toList();
    if (sampleRows.isEmpty) {
      return FormatDetectionResult(
        format: ImportFormat.other,
        confidence: 0.0,
        delimiter: delimiter,
        rawHeaders: const [],
        columnMap: const {},
        isHeaderAssumed: true,
      );
    }

    final numCols = sampleRows.first.length;
    final dummyHeaders = List.generate(numCols, (i) => 'Column ${i + 1}');
    final columnMap = <String, int>{};

    for (int col = 0; col < numCols; col++) {
      int dateMatches = 0;
      int amountMatches = 0;
      int typeMatches = 0;

      for (final r in sampleRows) {
        if (col >= r.length) continue;
        final cell = CsvTextUtils.stripInvisible(r[col]?.toString() ?? '');
        if (cell.isEmpty) continue;

        if (CsvDateParser.parse(rawDate: cell) != null) {
          dateMatches++;
        }
        final parsedAmt = CsvAmountParser.parse(cell);
        if (parsedAmt.isValid && parsedAmt.value > 0) {
          amountMatches++;
        }
        final lower = cell.toLowerCase();
        if (lower == 'expense' ||
            lower == 'income' ||
            lower == 'debit' ||
            lower == 'credit' ||
            lower == 'دخل' ||
            lower == 'مصروف') {
          typeMatches++;
        }
      }

      if (dateMatches >= 2 && !columnMap.containsKey('date')) {
        columnMap['date'] = col;
      } else if (amountMatches >= 2 && !columnMap.containsKey('amount')) {
        columnMap['amount'] = col;
      } else if (typeMatches >= 1 && !columnMap.containsKey('type')) {
        columnMap['type'] = col;
      }
    }

    for (int col = 0; col < numCols; col++) {
      if (!columnMap.values.contains(col)) {
        if (!columnMap.containsKey('category')) {
          columnMap['category'] = col;
        } else if (!columnMap.containsKey('note')) {
          columnMap['note'] = col;
        }
      }
    }

    final confidence =
        columnMap.containsKey('date') && columnMap.containsKey('amount')
            ? 0.65
            : 0.20;

    return FormatDetectionResult(
      format: ImportFormat.other,
      confidence: confidence,
      delimiter: delimiter,
      rawHeaders: dummyHeaders,
      columnMap: columnMap,
      isHeaderAssumed: true,
    );
  }

  static String _normalizeHeader(String header) {
    var h = CsvTextUtils.stripInvisible(header).toLowerCase();
    h = h.replaceAll(RegExp(r'["\(\)\[\]\{\}]'), '');
    return h.trim();
  }
}
