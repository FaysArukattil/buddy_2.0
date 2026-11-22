// lib/services/csv_import/date_parser.dart
import 'package:intl/intl.dart';
import 'csv_models.dart';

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

  /// Scans a list of date string samples from the CSV to detect if any date
  /// proves day-first (token 1 > 12) or month-first (token 2 > 12).
  static DateFormatPreference resolveAmbiguity(List<String> rawDateStrings) {
    bool hasDayFirstEvidence = false;
    bool hasMonthFirstEvidence = false;

    final slashDashDotPattern = RegExp(r'^(\d{1,2})[/\.-](\d{1,2})[/\.-](\d{2,4})');

    for (final raw in rawDateStrings) {
      final trimmed = raw.trim();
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

  /// Parses date string and optional time string into a valid [DateTime].
  static DateTime? parse({
    required String rawDate,
    String? rawTime,
    DateFormatPreference preference = DateFormatPreference.auto,
  }) {
    final cleanDate = rawDate.trim();
    if (cleanDate.isEmpty) return null;

    // 1. Try Excel numeric serial date (e.g. 45252 or 45252.5)
    final numVal = double.tryParse(cleanDate);
    if (numVal != null && numVal > 20000 && numVal < 100000) {
      // Excel epoch begins Dec 30, 1899 (accounting for 1900 leap year bug)
      final excelEpoch = DateTime(1899, 12, 30);
      final days = numVal.floor();
      final fraction = numVal - days;
      final millis = (fraction * 86400000).round();
      return excelEpoch
          .add(Duration(days: days))
          .add(Duration(milliseconds: millis));
    }

    // 2. Try native ISO-8601 parser (e.g. 2026-11-22T14:30:00Z)
    try {
      final isoParsed = DateTime.tryParse(cleanDate);
      if (isoParsed != null) {
        return _applyTime(isoParsed, rawTime);
      }
    } catch (_) {}

    // 3. Try standard ISO/unambiguous patterns
    for (final fmt in _isoAndStandardFormats) {
      try {
        final parsed = fmt.parseLoose(cleanDate);
        return _applyTime(parsed, rawTime);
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
        return _applyTime(parsed, rawTime);
      } catch (_) {}
    }

    return null;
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
