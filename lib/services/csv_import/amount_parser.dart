// lib/services/csv_import/amount_parser.dart

class ParsedAmount {
  final double value;
  final bool isNegative;
  final bool isValid;
  final String? rawText;

  const ParsedAmount({
    required this.value,
    required this.isNegative,
    required this.isValid,
    this.rawText,
  });

  const ParsedAmount.invalid([this.rawText])
      : value = 0.0,
        isNegative = false,
        isValid = false;
}

/// Parses monetary amounts across global notations, currency symbols, and Arabic-Indic numerals.
class CsvAmountParser {
  CsvAmountParser._();

  // Arabic-Indic and Persian digits conversion map
  static const Map<String, String> _digitNormalizationMap = {
    '٠': '0', '١': '1', '٢': '2', '٣': '3', '٤': '4',
    '٥': '5', '٦': '6', '٧': '7', '٨': '8', '٩': '9',
    '۰': '0', '۱': '1', '۲': '2', '۳': '3', '۴': '4',
    '۵': '5', '۶': '6', '۷': '7', '۸': '8', '۹': '9',
  };

  /// Parses raw amount string into a clean positive [ParsedAmount] with negativity flag.
  static ParsedAmount parse(dynamic rawInput) {
    if (rawInput == null) return const ParsedAmount.invalid();

    if (rawInput is num) {
      final double val = rawInput.toDouble();
      return ParsedAmount(
        value: val.abs(),
        isNegative: val < 0,
        isValid: true,
        rawText: rawInput.toString(),
      );
    }

    var text = rawInput.toString().trim();
    if (text.isEmpty) return const ParsedAmount.invalid();

    // 1. Normalize Arabic-Indic and Persian digits
    _digitNormalizationMap.forEach((nonLat, lat) {
      text = text.replaceAll(nonLat, lat);
    });

    // 2. Normalize Arabic decimal (٫) and thousands (٬) separators
    text = text.replaceAll('٫', '.');
    text = text.replaceAll('٬', ',');

    // 3. Detect negativity (parentheses or minus sign)
    bool isNegative = false;
    if (text.startsWith('(') && text.endsWith(')')) {
      isNegative = true;
      text = text.substring(1, text.length - 1).trim();
    } else if (text.startsWith('-') || text.startsWith('+')) {
      if (text.startsWith('-')) isNegative = true;
      text = text.substring(1).trim();
    } else if (text.endsWith('-')) {
      isNegative = true;
      text = text.substring(0, text.length - 1).trim();
    }

    // 4. Remove currency symbols, codes, spaces, and non-numeric noise
    // Keep only digits, dots, and commas
    final buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      final char = text[i];
      if ((char.codeUnitAt(0) >= 48 && char.codeUnitAt(0) <= 57) ||
          char == '.' ||
          char == ',') {
        buffer.write(char);
      }
    }

    var numStr = buffer.toString();
    if (numStr.isEmpty) {
      return ParsedAmount.invalid(rawInput.toString());
    }

    // 5. Resolve decimal vs thousands separator
    numStr = _normalizeDecimals(numStr);

    final finalVal = double.tryParse(numStr);
    if (finalVal == null) {
      return ParsedAmount.invalid(rawInput.toString());
    }

    return ParsedAmount(
      value: finalVal.abs(),
      isNegative: isNegative,
      isValid: true,
      rawText: rawInput.toString(),
    );
  }

  /// Normalizes dot and comma placements so standard double.parse can read it.
  static String _normalizeDecimals(String str) {
    final hasComma = str.contains(',');
    final hasDot = str.contains('.');

    // Both comma and dot present
    if (hasComma && hasDot) {
      final lastComma = str.lastIndexOf(',');
      final lastDot = str.lastIndexOf('.');

      if (lastDot > lastComma) {
        // Standard US/UK: 1,234,567.89 -> strip commas
        return str.replaceAll(',', '');
      } else {
        // European: 1.234.567,89 -> strip dots, replace comma with dot
        return str.replaceAll('.', '').replaceAll(',', '.');
      }
    }

    // Only comma present
    if (hasComma && !hasDot) {
      final parts = str.split(',');
      // If only one comma and fractional part is 1 or 2 digits, treat as decimal (e.g. 50,25)
      // Or if European format like 1250,50
      if (parts.length == 2 && parts[1].length <= 2) {
        return '${parts[0]}.${parts[1]}';
      }
      // If thousands delimiter (e.g. 1,000,000 with parts of length 3)
      if (parts.length > 1 && parts.sublist(1).every((p) => p.length == 3)) {
        return parts.join('');
      }
      // Default: treat single comma as decimal
      if (parts.length == 2) {
        return '${parts[0]}.${parts[1]}';
      }
      return str.replaceAll(',', '');
    }

    // Only dot present
    if (hasDot && !hasComma) {
      final parts = str.split('.');
      // If multiple dots (e.g. 1.000.000), treat as thousands
      if (parts.length > 2) {
        return parts.join('');
      }
      // If single dot and fractional length == 3 (e.g. 50.000 Indonesian/Latin thousands),
      // we check if it's integer thousands vs 3-decimal currency:
      // In standard amounts, single dot is usually decimal: 1250.50
      return str;
    }

    return str;
  }
}
