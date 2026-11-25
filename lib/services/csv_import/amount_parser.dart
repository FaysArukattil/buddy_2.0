// lib/services/csv_import/amount_parser.dart
import 'csv_models.dart';
import 'csv_text_utils.dart';

/// Specific reason an amount cell failed validation.
enum AmountErrorKind {
  empty,
  nanOrInfinity,
  scientificNotation,
  exceedsLimit,
  invalidFormat,
}

class ParsedAmount {
  final double value;
  final bool isNegative;
  final bool isValid;
  final String? rawText;
  final AmountErrorKind? errorKind;
  final bool wasRounded;
  final double? originalUnroundedValue;

  const ParsedAmount({
    required this.value,
    required this.isNegative,
    required this.isValid,
    this.rawText,
    this.errorKind,
    this.wasRounded = false,
    this.originalUnroundedValue,
  });

  const ParsedAmount.invalid([
    this.rawText,
    this.errorKind = AmountErrorKind.invalidFormat,
  ])  : value = 0.0,
        isNegative = false,
        isValid = false,
        wasRounded = false,
        originalUnroundedValue = null;
}

/// Parses monetary amounts across global notations, currency symbols,
/// Arabic-Indic numerals, rounding (2 decimals half-up), and strict sanity bounds.
class CsvAmountParser {
  CsvAmountParser._();

  static const double maxAllowedAmount = 1000000000.0; // 1 billion

  static const Map<String, String> _digitNormalizationMap = {
    '٠': '0', '١': '1', '٢': '2', '٣': '3', '٤': '4',
    '٥': '5', '٦': '6', '٧': '7', '٨': '8', '٩': '9',
    '۰': '0', '۱': '1', '۲': '2', '۳': '3', '۴': '4',
    '۵': '5', '۶': '6', '۷': '7', '۸': '8', '۹': '9',
  };

  static final RegExp _scientificRegex = RegExp(
    r'^[+-]?\s*\d+(?:[.,]\d+)?[eE][+-]?\d+$',
  );

  // Dotted or multi-letter currency tokens stripped BEFORE dot/comma parsing.
  static final RegExp _currencyTokenRegex = RegExp(
    r'(?:rs\.|re\.|sr\.|qr\.|د\.إ|ر\.س|ج\.م|\b(?:usd|eur|gbp|inr|aed|sar|cad|aud|sgd|jpy|cny|chf|pkr|bdt|lkr|egp|kwd|qar|bhd|omr|idr|vnd|try|rub|krw|brl|mxn|myr|thb|php|hkd|nzd|zar|rs|rm)\b)',
    caseSensitive: false,
  );

  static final RegExp _currencySymbolsRegex = RegExp(
    r'[\$€£¥₹₽₺₩₫฿₪₱₦₲₴₵₸]',
  );

  /// Scans all values in an amount column to determine whether comma or dot is the decimal separator.
  static NumberConvention detectColumnConvention(List<String> rawAmounts) {
    int dotEvidence = 0;
    int commaEvidence = 0;

    for (final raw in rawAmounts) {
      var s = CsvTextUtils.stripInvisible(raw);
      if (s.isEmpty) continue;
      _digitNormalizationMap.forEach((k, v) => s = s.replaceAll(k, v));
      s = s.replaceAll('٫', '.').replaceAll('٬', ',');
      s = s
          .replaceAll(_currencyTokenRegex, '')
          .replaceAll(_currencySymbolsRegex, '')
          .replaceAll(RegExp(r'[\s\u00A0()+-]'), '');
      if (s.isEmpty || RegExp(r'[A-Za-z]').hasMatch(s)) continue;

      final hasDot = s.contains('.');
      final hasComma = s.contains(',');
      if (hasDot && hasComma) {
        if (s.lastIndexOf('.') > s.lastIndexOf(',')) {
          dotEvidence += 5;
        } else {
          commaEvidence += 5;
        }
      } else if (hasComma && !hasDot) {
        final parts = s.split(',');
        if (parts.length == 2 && parts[1].isNotEmpty && parts[1].length != 3) {
          commaEvidence += 2;
        } else if (parts.length > 2) {
          dotEvidence += 2; // 1,000,000 -> comma thousands -> dot decimal
        }
      } else if (hasDot && !hasComma) {
        final parts = s.split('.');
        if (parts.length == 2 && parts[1].isNotEmpty && parts[1].length != 3) {
          dotEvidence += 2;
        } else if (parts.length > 2 && _areValidThreeDigitGroups(parts)) {
          commaEvidence += 2; // 1.000.000 -> dot thousands -> comma decimal
        }
      }
    }

    if (dotEvidence > 0 && commaEvidence > 0) {
      // Mixed notations in one column (e.g. edge-case test file) fall back to per-cell
      return NumberConvention.auto;
    }
    if (commaEvidence > dotEvidence) return NumberConvention.commaDecimal;
    if (dotEvidence > commaEvidence) return NumberConvention.dotDecimal;
    return NumberConvention.auto;
  }

  /// Parses raw amount string into a clean positive [ParsedAmount] with negativity flag,
  /// rounded half-up to 2 decimal places.
  static ParsedAmount parse(
    dynamic rawInput, {
    NumberConvention convention = NumberConvention.auto,
  }) {
    if (rawInput == null) {
      return const ParsedAmount.invalid(null, AmountErrorKind.empty);
    }

    if (rawInput is num) {
      final double val = rawInput.toDouble();
      if (val.isNaN || val.isInfinite) {
        return ParsedAmount.invalid(
          rawInput.toString(),
          AmountErrorKind.nanOrInfinity,
        );
      }
      final absVal = val.abs();
      if (absVal > maxAllowedAmount) {
        return ParsedAmount.invalid(
          rawInput.toString(),
          AmountErrorKind.exceedsLimit,
        );
      }
      final rounded = _roundHalfUp(absVal);
      final changed = (rounded - absVal).abs() > 1e-9;
      return ParsedAmount(
        value: rounded,
        isNegative: val < 0,
        isValid: true,
        rawText: rawInput.toString(),
        wasRounded: changed,
        originalUnroundedValue: changed ? absVal : null,
      );
    }

    final rawStr = rawInput.toString();
    var text = CsvTextUtils.stripInvisible(rawStr);
    if (text.isEmpty) {
      return ParsedAmount.invalid(rawStr, AmountErrorKind.empty);
    }

    // Reject explicit NaN / Infinity
    final lowerText = text.toLowerCase();
    if (lowerText == 'nan' ||
        lowerText == '+nan' ||
        lowerText == '-nan' ||
        lowerText == 'infinity' ||
        lowerText == '+infinity' ||
        lowerText == '-infinity' ||
        lowerText == 'inf' ||
        lowerText == '+inf' ||
        lowerText == '-inf') {
      return ParsedAmount.invalid(rawStr, AmountErrorKind.nanOrInfinity);
    }

    // 1. Normalize Arabic-Indic and Persian digits
    _digitNormalizationMap.forEach((nonLat, lat) {
      text = text.replaceAll(nonLat, lat);
    });

    // 2. Normalize Arabic decimal (٫) and thousands (٬) separators
    text = text.replaceAll('٫', '.');
    text = text.replaceAll('٬', ',');

    // 3. Detect scientific notation BEFORE stripping letters (e.g. 1e3, 1.5E-2)
    final sciCheck = text
        .replaceAll(_currencySymbolsRegex, '')
        .replaceAll('(', '')
        .replaceAll(')', '')
        .trim();
    if (_scientificRegex.hasMatch(sciCheck)) {
      return ParsedAmount.invalid(rawStr, AmountErrorKind.scientificNotation);
    }

    // 4. Strip currency symbols and dotted currency codes BEFORE sign/dot inspection
    // (Wait: preserve sign before/after symbol, e.g. '-$ 30', '($50)', '$-30', 'Rs. 49')
    bool isNegative = false;
    text = text.trim();
    if (text.startsWith('(') && text.endsWith(')')) {
      isNegative = true;
      text = text.substring(1, text.length - 1).trim();
    }

    text = text.replaceAll(_currencyTokenRegex, '').replaceAll(_currencySymbolsRegex, '').trim();

    if (text.startsWith('-') || text.startsWith('+')) {
      if (text.startsWith('-')) isNegative = true;
      text = text.substring(1).trim();
    } else if (text.endsWith('-')) {
      isNegative = true;
      text = text.substring(0, text.length - 1).trim();
    }

    // Strip any currency symbol again in case it sat right after '-' like '-$12.99' (already stripped above, safe guard)
    text = text.replaceAll(_currencyTokenRegex, '').replaceAll(_currencySymbolsRegex, '').trim();

    if (text.isEmpty) {
      return ParsedAmount.invalid(rawStr, AmountErrorKind.invalidFormat);
    }

    // 5. Reject if any unexpected letters remain (e.g. 'abc', '12abc34')
    if (RegExp(r'[A-Za-z]').hasMatch(text)) {
      return ParsedAmount.invalid(rawStr, AmountErrorKind.invalidFormat);
    }

    // 6. Validate characters: only digits, '.', ',', spaces/NBSP allowed
    final strippedSpaces = text.replaceAll(RegExp(r'[\s\u00A0]+'), '');
    if (strippedSpaces.isEmpty ||
        !RegExp(r'^[0-9.,]+$').hasMatch(strippedSpaces)) {
      return ParsedAmount.invalid(rawStr, AmountErrorKind.invalidFormat);
    }

    // 7. Resolve and validate decimal vs thousands separators
    final numStr = _normalizeDecimals(strippedSpaces, convention: convention);
    if (numStr == null || numStr.isEmpty) {
      return ParsedAmount.invalid(rawStr, AmountErrorKind.invalidFormat);
    }

    final parsedRaw = double.tryParse(numStr);
    if (parsedRaw == null || parsedRaw.isNaN || parsedRaw.isInfinite) {
      return ParsedAmount.invalid(rawStr, AmountErrorKind.invalidFormat);
    }

    final absVal = parsedRaw.abs();

    // 8. Check absurdly large amounts (> 1,000,000,000)
    if (absVal > maxAllowedAmount) {
      return ParsedAmount.invalid(rawStr, AmountErrorKind.exceedsLimit);
    }

    // 9. Exact decimal half-up rounding to 2 decimal places
    final roundedResult = _roundHalfUpDecimalString(numStr, absVal);

    return ParsedAmount(
      value: roundedResult.rounded,
      isNegative: isNegative && roundedResult.rounded > 0,
      isValid: true,
      rawText: rawStr,
      wasRounded: roundedResult.wasRounded,
      originalUnroundedValue: roundedResult.wasRounded ? absVal : null,
    );
  }

  static double _roundHalfUp(double val) {
    return ((val * 100.0) + 1e-9).floorToDouble() / 100.0 ==
            ((val * 100.0) + 0.5 + 1e-9).floorToDouble() / 100.0
        ? ((val * 100.0) + 1e-9).floorToDouble() / 100.0
        : ((val * 100.0) + 0.5 + 1e-9).floorToDouble() / 100.0;
  }

  static ({double rounded, bool wasRounded}) _roundHalfUpDecimalString(
    String normalizedNum,
    double absVal,
  ) {
    final dotIdx = normalizedNum.indexOf('.');
    if (dotIdx == -1) {
      return (rounded: absVal, wasRounded: false);
    }
    final intPartStr = dotIdx == 0 ? '0' : normalizedNum.substring(0, dotIdx);
    final fracPartStr = normalizedNum.substring(dotIdx + 1);
    if (fracPartStr.length <= 2) {
      return (rounded: absVal, wasRounded: false);
    }

    // Check if trailing digits after 2 decimals are all zeros (e.g. 12.500 -> unchanged)
    final remaining = fracPartStr.substring(2);
    if (RegExp(r'^0+$').hasMatch(remaining)) {
      final rounded = double.tryParse('$intPartStr.${fracPartStr.substring(0, 2)}') ?? absVal;
      return (rounded: rounded, wasRounded: false);
    }

    // Round half-up using integer cents
    final baseInt = int.tryParse(intPartStr) ?? 0;
    final twoDigits = int.tryParse(fracPartStr.substring(0, 2)) ?? 0;
    final thirdDigit = int.tryParse(fracPartStr[2]) ?? 0;

    int totalCents = baseInt * 100 + twoDigits;
    if (thirdDigit >= 5) {
      totalCents += 1;
    }
    final rounded = totalCents / 100.0;
    return (rounded: rounded, wasRounded: true);
  }

  /// Normalizes dot and comma placements and rejects malformed multi-separator strings like `12.5.3`.
  static String? _normalizeDecimals(
    String str, {
    NumberConvention convention = NumberConvention.auto,
  }) {
    final hasComma = str.contains(',');
    final hasDot = str.contains('.');

    // Both comma and dot present
    if (hasComma && hasDot) {
      final lastComma = str.lastIndexOf(',');
      final lastDot = str.lastIndexOf('.');

      if (lastDot > lastComma) {
        // US/UK: integer part may have comma thousands, e.g. 1,234,567.89
        final intPart = str.substring(0, lastDot);
        final fracPart = str.substring(lastDot + 1);
        if (intPart.contains('.')) return null; // multiple dots
        final commaParts = intPart.split(',');
        if (commaParts.length > 1 && !_areValidCommaGroups(commaParts)) {
          return null;
        }
        return '${commaParts.join('')}.$fracPart';
      } else {
        // European: 1.234.567,89
        final intPart = str.substring(0, lastComma);
        final fracPart = str.substring(lastComma + 1);
        if (intPart.contains(',')) return null; // multiple commas
        final dotParts = intPart.split('.');
        if (dotParts.length > 1 && !_areValidThreeDigitGroups(dotParts)) {
          return null;
        }
        return '${dotParts.join('')}.$fracPart';
      }
    }

    // Only comma present
    if (hasComma && !hasDot) {
      final parts = str.split(',');
      if (parts.length == 2) {
        // Handle trailing comma e.g. "5," -> "5"
        if (parts[1].isEmpty) return parts[0].isEmpty ? null : parts[0];
        if (convention == NumberConvention.commaDecimal) {
          return '${parts[0]}.${parts[1]}';
        }
        if (parts[1].length == 3 &&
            parts[0].isNotEmpty &&
            parts[0].length <= 3 &&
            parts[0] != '0') {
          return '${parts[0]}${parts[1]}';
        }
        return '${parts[0]}.${parts[1]}';
      }
      // Multiple commas: must be valid thousands groups
      if (!_areValidCommaGroups(parts)) return null;
      return parts.join('');
    }

    // Only dot present
    if (hasDot && !hasComma) {
      final parts = str.split('.');
      if (parts.length == 2) {
        if (parts[0].isEmpty && parts[1].isEmpty) return null;
        if (parts[1].isEmpty) return parts[0];
        if (convention == NumberConvention.commaDecimal &&
            parts[1].length == 3 &&
            parts[0].isNotEmpty &&
            parts[0].length <= 3 &&
            parts[0] != '0') {
          return '${parts[0]}${parts[1]}';
        }
        return str;
      }
      // Multiple dots (e.g. 1.000.000): ONLY valid if proper 3-digit European thousands groups!
      // Malformed strings like "12.5.3" are rejected!
      if (!_areValidThreeDigitGroups(parts)) return null;
      return parts.join('');
    }

    return str;
  }

  static bool _areValidThreeDigitGroups(List<String> parts) {
    if (parts.isEmpty || parts.first.isEmpty || parts.first.length > 3) {
      return false;
    }
    return parts.sublist(1).every((p) => p.length == 3);
  }

  static bool _areValidCommaGroups(List<String> parts) {
    if (parts.isEmpty || parts.first.isEmpty || parts.first.length > 3) {
      return false;
    }
    if (parts.sublist(1).every((p) => p.length == 3)) {
      return true;
    }
    // Indian numbering (e.g. 12,34,567)
    if (parts.length >= 3 &&
        parts.last.length == 3 &&
        parts.sublist(1, parts.length - 1).every((p) => p.length == 2)) {
      return true;
    }
    return false;
  }
}
