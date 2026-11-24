// lib/services/csv_import/row_mapper.dart
import 'csv_models.dart';
import 'date_parser.dart';
import 'amount_parser.dart';
import 'type_resolver.dart';
import 'category_mapper.dart';

/// Maps raw CSV row values into an [ImportRow] model with error collection and sanity checks.
class RowMapper {
  static const int maxNoteLength = 500;

  RowMapper._();

  /// Maps a single CSV [row] using the detected [formatResult] column mapping.
  static ImportRow mapRow({
    required List<dynamic> row,
    required int rawRowIndex,
    required FormatDetectionResult formatResult,
    DateFormatPreference datePreference = DateFormatPreference.auto,
    Map<String, String>? customCategoryMappings,
    bool hasSignedAmounts = false,
  }) {
    final errors = <String>[];
    final colMap = formatResult.columnMap;

    // Helper to safely get cell string
    String getCell(String key) {
      final idx = colMap[key];
      if (idx == null || idx >= row.length) return '';
      return row[idx]?.toString().trim() ?? '';
    }

    final rawDateStr = getCell('date');
    final rawTimeStr = getCell('time');
    final rawAmountStr = getCell('amount');
    final rawTypeStr = getCell('type');
    final rawCategoryStr = getCell('category');
    var rawNoteStr = getCell('note');
    final rawSourceStr = getCell('source');
    final rawWalletStr = getCell('wallet');

    // 1. Formula injection reversal (strip leading ' only if followed by =, +, -, @)
    if (formatResult.format == ImportFormat.buddy || rawNoteStr.startsWith("'")) {
      rawNoteStr = unescapeFormulaPrefix(rawNoteStr);
    }
    final cleanCategoryStr = unescapeFormulaPrefix(rawCategoryStr);

    // 2. Note length truncation (max 500 chars) and newline normalization
    String? note;
    if (rawNoteStr.isNotEmpty) {
      // Normalize CRLF in notes to standard \n
      var cleanNote = rawNoteStr.replaceAll('\r\n', '\n');
      note = cleanNote.length > maxNoteLength
          ? cleanNote.substring(0, maxNoteLength)
          : cleanNote;
    }

    // 3. Amount & separate column handling
    final rawIncomeStr = getCell('incomeAmount');
    final rawExpenseStr = getCell('expenseAmount');

    double? amount;
    bool isAmountNegative = false;
    String? resolvedType = rawTypeStr.isNotEmpty ? rawTypeStr : null;

    if (colMap.containsKey('incomeAmount') || colMap.containsKey('expenseAmount')) {
      final parsedIncome = CsvAmountParser.parse(rawIncomeStr);
      final parsedExpense = CsvAmountParser.parse(rawExpenseStr);

      if (parsedIncome.isValid && parsedIncome.value > 0) {
        amount = parsedIncome.value;
        resolvedType = 'income';
      } else if (parsedExpense.isValid && parsedExpense.value > 0) {
        amount = parsedExpense.value;
        resolvedType = 'expense';
      } else if (!parsedIncome.isValid && !parsedExpense.isValid) {
        errors.add('Invalid or missing amount');
      } else {
        amount = 0.0;
        errors.add('Amount is zero');
      }
    } else {
      final parsedAmount = CsvAmountParser.parse(rawAmountStr);
      isAmountNegative = parsedAmount.isNegative;
      if (!parsedAmount.isValid) {
        errors.add('Invalid or missing amount: "$rawAmountStr"');
      } else {
        amount = parsedAmount.value;
        if (amount == 0.0) {
          errors.add('Amount is zero');
        }
      }
    }

    // 4. Date & Time parsing
    final parsedDateResult = CsvDateParser.parseWithMeta(
      rawDate: rawDateStr,
      rawTime: rawTimeStr,
      preference: datePreference,
    );
    DateTime? date;
    bool hasTime = false;
    bool isFuture = false;
    if (parsedDateResult == null) {
      errors.add('Invalid or unparseable date: "$rawDateStr"');
    } else {
      date = parsedDateResult.date;
      hasTime = parsedDateResult.hasTime;
      final tomorrow = DateTime.now().add(const Duration(days: 1));
      if (date.isAfter(tomorrow)) {
        isFuture = true;
      }
    }

    // 5. Type resolution
    final type = TypeResolver.resolve(
      explicitType: resolvedType,
      categoryName: cleanCategoryStr,
      isAmountNegative: isAmountNegative,
      hasSignedAmounts: hasSignedAmounts,
    );

    // 6. Category mapping
    final initialCategory = cleanCategoryStr.isNotEmpty ? cleanCategoryStr : 'Other';
    final userMappedCategory = customCategoryMappings?[initialCategory];

    final mappingResult = CategoryMapper.map(
      userMappedCategory ?? initialCategory,
      type: type,
    );
    final category = mappingResult.mappedCategory;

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
      isTransfer: mappingResult.isTransfer,
      isDebt: mappingResult.isDebt,
      isFutureDate: isFuture,
      errors: errors,
    );
  }

  /// Strips leading single quote `'` ONLY when immediately followed by `=`, `+`, `-`, or `@`.
  /// All other leading apostrophes (e.g. `'Twas`, `'90s`) remain unchanged.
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
