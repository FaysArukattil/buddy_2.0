// lib/services/csv_import/row_mapper.dart
import '../../utils/app_clock.dart';
import 'csv_models.dart';
import 'csv_text_utils.dart';
import 'date_parser.dart';
import 'amount_parser.dart';
import 'type_resolver.dart';
import 'category_mapper.dart';

/// Maps raw CSV row values into an [ImportRow] model with error collection,
/// warnings, invisible character stripping, and sanity checks.
class RowMapper {
  static const int maxNoteLength = 500;
  static const int maxCategoryLength = 40;

  RowMapper._();

  /// Maps a single CSV [row] using the detected [formatResult] column mapping.
  static ImportRow mapRow({
    required List<dynamic> row,
    required int rawRowIndex,
    required FormatDetectionResult formatResult,
    DateFormatPreference datePreference = DateFormatPreference.auto,
    NumberConvention numberConvention = NumberConvention.auto,
    Map<String, String>? customCategoryMappings,
    bool hasSignedAmounts = false,
    String? forcedRowType,
    bool isUnclosedQuoteRow = false,
  }) {
    final errors = <String>[];
    final warnings = <String>[];
    final colMap = formatResult.columnMap;

    String getRawCell(String key) {
      final idx = colMap[key];
      if (idx == null || idx >= row.length) return '';
      return row[idx]?.toString() ?? '';
    }

    final rawDateRaw = getRawCell('date');
    final rawTimeRaw = getRawCell('time');
    final rawAmountRaw = getRawCell('amount');
    final rawTypeRaw = getRawCell('type');
    final rawCategoryRaw = getRawCell('category');
    final rawNoteRaw = getRawCell('note');
    final rawSourceRaw = getRawCell('source');
    final rawWalletRaw = getRawCell('wallet');

    // Clean invisible chars from scalar fields (4k) and trim
    final rawDateStr = CsvTextUtils.stripInvisible(rawDateRaw);
    final rawTimeStr = CsvTextUtils.stripInvisible(rawTimeRaw);
    final rawAmountStr = CsvTextUtils.stripInvisible(rawAmountRaw);
    final rawTypeStr = CsvTextUtils.stripInvisible(rawTypeRaw);
    final rawSourceStr = CsvTextUtils.stripInvisibleEnds(rawSourceRaw).trim();
    final rawWalletStr = CsvTextUtils.stripInvisibleEnds(rawWalletRaw).trim();

    // Unclosed quote check (4a) — halt/reject row so nothing from damaged section imports silently
    if (isUnclosedQuoteRow) {
      final dataRowNum = formatResult.isHeaderAssumed
          ? rawRowIndex
          : (rawRowIndex > 1 ? rawRowIndex - 1 : rawRowIndex);
      return ImportRow(
        rawRowIndex: rawRowIndex,
        rawDate: rawDateStr,
        rawTime: rawTimeStr,
        rawType: rawTypeStr,
        rawAmount: rawAmountStr,
        rawCategory: CsvTextUtils.cleanCategory(rawCategoryRaw).clean,
        note: CsvTextUtils.stripInvisibleEnds(rawNoteRaw),
        source: rawSourceStr.isNotEmpty ? rawSourceStr : null,
        wallet: rawWalletStr.isNotEmpty ? rawWalletStr : null,
        isUnclosedQuote: true,
        errors: [
          'Possible unclosed quote near row $dataRowNum (line $rawRowIndex)',
        ],
      );
    }

    // Check structural column count mismatch against header (4l)
    final expectedColCount = formatResult.rawHeaders.length;
    final extraCells = <String>[];
    if (expectedColCount > 0) {
      if (row.length < expectedColCount) {
        warnings.add(
          'Too few columns: expected $expectedColCount, found ${row.length}',
        );
      } else if (row.length > expectedColCount) {
        errors.add(
          'Too many columns: expected $expectedColCount, found ${row.length}',
        );
        for (int idx = expectedColCount; idx < row.length; idx++) {
          final extra =
              CsvTextUtils.stripInvisibleEnds(row[idx]?.toString() ?? '').trim();
          if (extra.isNotEmpty) extraCells.add(extra);
        }
      }
    }

    // 1. Formula injection reversal & category cleaning (4h, 4k)
    var cleanedNoteStr = CsvTextUtils.stripInvisibleEnds(rawNoteRaw);
    if (formatResult.format == ImportFormat.buddy ||
        cleanedNoteStr.startsWith("'")) {
      cleanedNoteStr = unescapeFormulaPrefix(cleanedNoteStr);
    }
    // Re-strip ends after removing formula prefix if leading/trailing spaces/marks remain
    cleanedNoteStr = CsvTextUtils.stripInvisibleEnds(cleanedNoteStr);

    final unescapedCat = unescapeFormulaPrefix(rawCategoryRaw);
    final catRes = CsvTextUtils.cleanCategory(
      unescapedCat,
      maxLength: maxCategoryLength,
    );
    final cleanCategoryStr = catRes.clean;
    if (catRes.wasTruncated) {
      warnings.add('Category name truncated to $maxCategoryLength characters');
    }

    // 2. Note length truncation (max 500 chars) and newline normalization
    String? note;
    if (cleanedNoteStr.isNotEmpty) {
      final normalizedNote = cleanedNoteStr.replaceAll('\r\n', '\n');
      if (normalizedNote.length > maxNoteLength) {
        note = normalizedNote.substring(0, maxNoteLength);
        warnings.add('Note truncated to $maxNoteLength characters');
      } else {
        note = normalizedNote;
      }
    }

    // 3. Amount & separate income/expense columns
    final rawIncomeStr = CsvTextUtils.stripInvisible(getRawCell('incomeAmount'));
    final rawExpenseStr =
        CsvTextUtils.stripInvisible(getRawCell('expenseAmount'));
    final hasSeparateCols =
        colMap.containsKey('incomeAmount') || colMap.containsKey('expenseAmount');

    double? amount;
    bool isAmountNegative = false;
    String? resolvedTypeInput = rawTypeStr.isNotEmpty ? rawTypeStr : null;

    if (hasSeparateCols) {
      final parsedIncome =
          CsvAmountParser.parse(rawIncomeStr, convention: numberConvention);
      final parsedExpense =
          CsvAmountParser.parse(rawExpenseStr, convention: numberConvention);

      final incomePos = parsedIncome.isValid && parsedIncome.value > 0;
      final expensePos = parsedExpense.isValid && parsedExpense.value > 0;

      if (incomePos && expensePos) {
        errors.add(
          'Both Income ($rawIncomeStr) and Expense ($rawExpenseStr) columns are filled',
        );
      } else if (!parsedIncome.isValid && rawIncomeStr.isNotEmpty) {
        errors.add(
          _formatAmountError(rawIncomeStr, parsedIncome.errorKind,
              label: 'Income'),
        );
      } else if (!parsedExpense.isValid && rawExpenseStr.isNotEmpty) {
        errors.add(
          _formatAmountError(rawExpenseStr, parsedExpense.errorKind,
              label: 'Expense'),
        );
      } else if (incomePos) {
        if (parsedIncome.isNegative) {
          errors.add('Negative amount is not valid for income');
        } else {
          amount = parsedIncome.value;
          resolvedTypeInput = 'income';
          if (parsedIncome.wasRounded) {
            warnings.add(
              'Amount rounded from ${parsedIncome.originalUnroundedValue} to ${amount.toStringAsFixed(2)}',
            );
          }
        }
      } else if (expensePos) {
        amount = parsedExpense.value;
        resolvedTypeInput = 'expense';
        if (parsedExpense.isNegative) {
          warnings.add('Negative amount converted to positive for expense');
        }
        if (parsedExpense.wasRounded) {
          warnings.add(
            'Amount rounded from ${parsedExpense.originalUnroundedValue} to ${amount.toStringAsFixed(2)}',
          );
        }
      } else if (rawIncomeStr.isEmpty && rawExpenseStr.isEmpty) {
        errors.add('Both Income and Expense columns are empty');
      } else {
        amount = 0.0;
        errors.add('Amount is zero');
      }
    } else {
      final parsedAmount =
          CsvAmountParser.parse(rawAmountStr, convention: numberConvention);
      isAmountNegative = parsedAmount.isNegative;
      if (!parsedAmount.isValid) {
        errors.add(_formatAmountError(rawAmountStr, parsedAmount.errorKind));
      } else if (parsedAmount.value == 0.0) {
        amount = 0.0;
        errors.add('Amount is zero');
      } else {
        amount = parsedAmount.value;
        if (parsedAmount.wasRounded) {
          warnings.add(
            'Amount rounded from ${parsedAmount.originalUnroundedValue} to ${amount.toStringAsFixed(2)}',
          );
        }
      }
    }

    // 4. Date & Time parsing (4i, 4j)
    final parsedDateResult = CsvDateParser.parseWithMeta(
      rawDate: rawDateStr,
      rawTime: rawTimeStr,
      preference: datePreference,
    );
    DateTime? date;
    bool hasTime = false;
    bool isFuture = false;
    if (parsedDateResult == null) {
      errors.add(
        rawDateStr.isEmpty
            ? 'Date is missing'
            : 'Invalid or unparseable date: "$rawDateStr"',
      );
    } else {
      date = parsedDateResult.date;
      hasTime = parsedDateResult.hasTime;
      if (parsedDateResult.hasInvalidTime) {
        warnings.add(
          'Invalid time "${parsedDateResult.invalidTimeRaw}", defaulted to 00:00',
        );
      }
      final tomorrow = AppClock.now().add(const Duration(days: 1));
      if (date.isAfter(tomorrow)) {
        isFuture = true;
        warnings.add('Future date');
      }
    }

    // 5. Type resolution & negative-amount conflict checks (4e, 4f)
    final hasTypeColumn = colMap.containsKey('type');
    final typeResolution = TypeResolver.resolveWithMeta(
      explicitType: resolvedTypeInput,
      categoryName: cleanCategoryStr,
      hasTypeColumn: hasTypeColumn && !hasSeparateCols,
      isAmountNegative: isAmountNegative,
      hasSignedAmounts: hasSignedAmounts,
      forcedType: forcedRowType,
    );

    String? type = typeResolution.type;
    bool hasUnknownTypeError = false;
    bool isTransferFromType = typeResolution.isTransfer;

    if (typeResolution.isUnknown) {
      hasUnknownTypeError = true;
      errors.add(
        resolvedTypeInput != null && resolvedTypeInput.isNotEmpty
            ? 'Unknown transaction type: "$resolvedTypeInput"'
            : 'Transaction type is missing or unknown',
      );
    } else if (!hasSeparateCols && forcedRowType == null) {
      // Single amount column: check explicit Type vs negative sign (4f)
      if (type == 'income' && isAmountNegative) {
        errors.add('Negative amount is not valid for income');
      } else if (type == 'expense' &&
          isAmountNegative &&
          resolvedTypeInput != null &&
          resolvedTypeInput.isNotEmpty) {
        warnings.add('Negative amount converted to positive for expense');
      }
    }

    // 6. Category mapping (4g, R17, R18, R24)
    if (cleanCategoryStr.isEmpty) {
      warnings.add('Empty category defaulted to Other');
    }
    final initialCategory =
        cleanCategoryStr.isNotEmpty ? cleanCategoryStr : 'Other';
    final userMappedCategory = customCategoryMappings?[initialCategory];

    final mappingResult = CategoryMapper.map(
      userMappedCategory ?? initialCategory,
      type: type ?? 'expense',
    );
    final category = isTransferFromType ? 'Transfer' : mappingResult.mappedCategory;
    final isTransfer = isTransferFromType || mappingResult.isTransfer;

    return ImportRow(
      rawRowIndex: rawRowIndex,
      date: date,
      hasTime: hasTime,
      amount: amount,
      type: type,
      category: category,
      rawCategory: cleanCategoryStr.isNotEmpty ? cleanCategoryStr : null,
      note: note,
      source: rawSourceStr.isNotEmpty ? rawSourceStr : null,
      wallet: rawWalletStr.isNotEmpty ? rawWalletStr : null,
      isTransfer: isTransfer,
      isDebt: mappingResult.isDebt,
      isFutureDate: isFuture,
      errors: errors,
      warnings: warnings,
      hasUnknownTypeError: hasUnknownTypeError,
      rawDate: rawDateStr,
      rawTime: rawTimeStr,
      rawType: rawTypeStr.isNotEmpty ? rawTypeStr : resolvedTypeInput,
      rawAmount: hasSeparateCols
          ? (rawIncomeStr.isNotEmpty ? rawIncomeStr : rawExpenseStr)
          : rawAmountStr,
      extraCells: extraCells,
    );
  }

  static String _formatAmountError(
    String raw,
    AmountErrorKind? kind, {
    String label = 'Amount',
  }) {
    switch (kind) {
      case AmountErrorKind.empty:
        return '$label is missing';
      case AmountErrorKind.nanOrInfinity:
        return 'Invalid $label ($raw)';
      case AmountErrorKind.scientificNotation:
        return 'Scientific notation is not supported: "$raw"';
      case AmountErrorKind.exceedsLimit:
        return '$label exceeds maximum allowed (1,000,000,000): "$raw"';
      case AmountErrorKind.invalidFormat:
      case null:
        return 'Invalid or missing amount: "$raw"';
    }
  }

  /// Strips leading single quote `'` ONLY when immediately followed by `=`, `+`, `-`, or `@`.
  static String unescapeFormulaPrefix(String text) {
    if (text.length >= 2 && text.startsWith("'")) {
      final secondChar = text[1];
      if (secondChar == '=' ||
          secondChar == '+' ||
          secondChar == '-' ||
          secondChar == '@') {
        return text.substring(1);
      }
    }
    return text;
  }
}
