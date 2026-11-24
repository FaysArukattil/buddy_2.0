// lib/services/csv_import/date_parser.dart
import 'package:intl/intl.dart';
import 'csv_models.dart';

/// Result of date parsing including presence of a real time component.
class ParsedDateResult {
  final DateTime date;
  final bool hasTime;

  const ParsedDateResult({
    required this.date,
    required this.hasTime,
  });
}

/// Robust date & time parser supporting global calendar formats,
/// Excel serial dates, and ambiguity resolution.
class CsvDateParser {
  CsvDateParser._();

  static final List<DateFormat> _isoAndStandardFormats = [
    DateFormat('yyyy-MM-dd HH:mm:ss'),
    DateFormat('yyyy-MM-dd HH:mm'),
    DateFormat('yyyy-MM-dd'),
    DateFormat('yyyy/MM/dd HH:mm:ss'),
    DateFormat('yyyy/MM/dd HH:mm'),
    DateFormat('yyyy/MM/dd'),
    DateFormat('d MMM yyyy HH:mm'),
    DateFormat('d MMM yyyy'),
    DateFormat('d MMMM yyyy'),
    DateFormat('MMM d, yyyy'),
    DateFormat('MMMM d, yyyy'),
  ];

  static final List<DateFormat> _dayFirstFormats = [
    DateFormat('dd/MM/yyyy HH:mm:ss'),
    DateFormat('dd/MM/yyyy HH:mm'),
    DateFormat('dd/MM/yyyy'),
    DateFormat('dd-MM-yyyy HH:mm:ss'),
    DateFormat('dd-MM-yyyy HH:mm'),
    DateFormat('dd-MM-yyyy'),
    DateFormat('dd.MM.yyyy HH:mm:ss'),
    DateFormat('dd.MM.yyyy HH:mm'),
    DateFormat('dd.MM.yyyy'),
  ];

  static final List<DateFormat> _monthFirstFormats = [
    DateFormat('MM/dd/yyyy HH:mm:ss'),
    DateFormat('MM/dd/yyyy HH:mm'),
    DateFormat('MM/dd/yyyy'),
    DateFormat('MM-dd-yyyy HH:mm:ss'),
    DateFormat('MM-dd-yyyy HH:mm'),
    DateFormat('MM-dd-yyyy'),
  ];

  static const Map<String, String> _digitMap = {
    '٠': '0', '١': '1', '٢': '2', '٣': '3', '٤': '4',
    '٥': '5', '٦': '6', '٧': '7', '٨': '8', '٩': '9',
    '۰': '0', '۱': '1', '۲': '2', '۳': '3', '۴': '4',
    '۵': '5', '۶': '6', '۷': '7', '۸': '8', '۹': '9',
  };

  static const Map<String, String> _arabicMonths = {
    'يناير': 'January',
    'فبراير': 'February',
    'مارس': 'March',
    'إبريل': 'April',
    'ابريل': 'April',
    'مايو': 'May',
    'يونيو': 'June',
    'يوليو': 'July',
    'أغسطس': 'August',
    'اغسطس': 'August',
    'سبتمبر': 'September',
    'أكتوبر': 'October',
    'اكتوبر': 'October',
    'نوفمبر': 'November',
    'ديسمبر': 'December',
  };

  /// Normalizes Arabic-Indic digits, Persian digits, and Arabic month names.
  static String normalizeDateString(String input) {
    var s = input.trim();
    _digitMap.forEach((k, v) => s = s.replaceAll(k, v));
    _arabicMonths.forEach((k, v) => s = s.replaceAll(k, v));
    return s;
  }

  /// Scans a list of date string samples from the CSV to detect if any date
  /// proves day-first (token 1 > 12) or month-first (token 2 > 12).
  static DateFormatPreference resolveAmbiguity(List<String> rawDateStrings) {
    bool hasDayFirstEvidence = false;
    bool hasMonthFirstEvidence = false;

    final slashDashDotPattern = RegExp(r'^(\d{1,2})[/\.-](\d{1,2})[/\.-](\d{2,4})');

    for (final raw in rawDateStrings) {
      final trimmed = normalizeDateString(raw);
      final match = slashDashDotPattern.firstMatch(trimmed);
      if (match != null) {
        final token1 = int.tryParse(match.group(1)!);
        final token2 = int.tryParse(match.group(2)!);

        if (token1 != null && token2 != null) {
          if (token1 > 12 && token2 <= 12) {
            hasDayFirstEvidence = true;
          } else if (token2 > 12 && token1 <= 12) {
            hasMonthFirstEvidence = true;
          }
        }
      }
    }

    if (hasDayFirstEvidence && !hasMonthFirstEvidence) {
      return DateFormatPreference.dayFirst;
    }
    if (hasMonthFirstEvidence && !hasDayFirstEvidence) {
      return DateFormatPreference.monthFirst;
    }
    return DateFormatPreference.auto;
  }

  /// Parses date string and optional time string, returning the parsed date and whether time was present.
  static ParsedDateResult? parseWithMeta({
    required String rawDate,
    String? rawTime,
    DateFormatPreference preference = DateFormatPreference.auto,
  }) {
    final cleanDate = normalizeDateString(rawDate);
    final cleanTime = rawTime != null ? normalizeDateString(rawTime) : null;
    if (cleanDate.isEmpty) return null;

    final hasExplicitTime = _hasValidTime(cleanTime);

    // 1. Try Excel numeric serial date (e.g. 45252 or 45252.5)
    final numVal = double.tryParse(cleanDate);
    if (numVal != null && numVal > 20000 && numVal < 100000) {
      // Excel epoch begins Dec 30, 1899 (accounting for 1900 leap year bug)
      final excelEpoch = DateTime(1899, 12, 30);
      final days = numVal.floor();
      final fraction = numVal - days;
      final millis = (fraction * 86400000).round();
      final dt = excelEpoch
          .add(Duration(days: days))
          .add(Duration(milliseconds: millis));
      final hasFractionTime = fraction > 0.0001;
      return ParsedDateResult(
        date: _applyTime(dt, cleanTime),
        hasTime: hasFractionTime || hasExplicitTime,
      );
    }

    // 2. Try native ISO-8601 parser (e.g. 2026-11-22T14:30:00Z)
    try {
      final isoParsed = DateTime.tryParse(cleanDate);
      if (isoParsed != null) {
        final dateHasTime = cleanDate.contains('T') || cleanDate.contains(':');
        return ParsedDateResult(
          date: _applyTime(isoParsed, cleanTime),
          hasTime: dateHasTime || hasExplicitTime,
        );
      }
    } catch (_) {}

    // 3. Try standard ISO/unambiguous patterns
    for (final fmt in _isoAndStandardFormats) {
      try {
        final parsed = fmt.parseLoose(cleanDate);
        final patternHasTime = fmt.pattern?.contains('HH') ?? false;
        return ParsedDateResult(
          date: _applyTime(parsed, cleanTime),
          hasTime: patternHasTime || hasExplicitTime,
        );
      } catch (_) {}
    }

    // 4. Try order based on DateFormatPreference
    final orderedFormats = <DateFormat>[];
    if (preference == DateFormatPreference.dayFirst || preference == DateFormatPreference.auto) {
      orderedFormats.addAll(_dayFirstFormats);
      orderedFormats.addAll(_monthFirstFormats);
    } else {
      orderedFormats.addAll(_monthFirstFormats);
      orderedFormats.addAll(_dayFirstFormats);
    }

    for (final fmt in orderedFormats) {
      try {
        final parsed = fmt.parseLoose(cleanDate);
        final patternHasTime = fmt.pattern?.contains('HH') ?? false;
        return ParsedDateResult(
          date: _applyTime(parsed, cleanTime),
          hasTime: patternHasTime || hasExplicitTime,
        );
      } catch (_) {}
    }

    return null;
  }

  /// Parses date string and optional time string into a valid [DateTime].
  static DateTime? parse({
    required String rawDate,
    String? rawTime,
    DateFormatPreference preference = DateFormatPreference.auto,
  }) {
    return parseWithMeta(
      rawDate: rawDate,
      rawTime: rawTime,
      preference: preference,
    )?.date;
  }

  /// Checks if [rawTime] represents a non-empty, valid time string.
  static bool _hasValidTime(String? rawTime) {
    if (rawTime == null || rawTime.trim().isEmpty) return false;
    final dummy = DateTime(2000, 1, 1);
    final applied = _applyTime(dummy, rawTime);
    return applied != dummy || rawTime.trim().contains('00:00');
  }

  /// Merges optional time string (HH:mm, HH:mm:ss, hh:mm a) into base [date].
  static DateTime _applyTime(DateTime date, String? rawTime) {
    if (rawTime == null || rawTime.trim().isEmpty) return date;

    final cleanTime = rawTime.trim();
    final timeFormats = [
      DateFormat('HH:mm:ss'),
      DateFormat('HH:mm'),
      DateFormat('h:mm:ss a'),
      DateFormat('h:mm a'),
      DateFormat('hh:mm a'),
    ];

    for (final tf in timeFormats) {
      try {
        final parsedTime = tf.parseLoose(cleanTime);
        return DateTime(
          date.year,
          date.month,
          date.day,
          parsedTime.hour,
          parsedTime.minute,
          parsedTime.second,
        );
      } catch (_) {}
    }

    return date;
  }
}
