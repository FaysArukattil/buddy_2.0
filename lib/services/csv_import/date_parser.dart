// lib/services/csv_import/date_parser.dart
import 'package:intl/intl.dart';
import 'csv_models.dart';
import 'csv_text_utils.dart';

/// Result of date parsing including time component and invalid-time warning flag.
class ParsedDateResult {
  final DateTime date;
  final bool hasTime;
  final bool hasInvalidTime;
  final String? invalidTimeRaw;

  const ParsedDateResult({
    required this.date,
    required this.hasTime,
    this.hasInvalidTime = false,
    this.invalidTimeRaw,
  });
}

/// Robust date & time parser supporting global calendar formats, strict calendar
/// bounds, 2-digit years (`20yy`), Excel serial dates (2000..2064), and ambiguity resolution.
class CsvDateParser {
  CsvDateParser._();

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

  static const Map<String, int> _monthNames = {
    'jan': 1, 'january': 1,
    'feb': 2, 'february': 2,
    'mar': 3, 'march': 3,
    'apr': 4, 'april': 4,
    'may': 5,
    'jun': 6, 'june': 6,
    'jul': 7, 'july': 7,
    'aug': 8, 'august': 8,
    'sep': 9, 'sept': 9, 'september': 9,
    'oct': 10, 'october': 10,
    'nov': 11, 'november': 11,
    'dec': 12, 'december': 12,
  };

  /// Strips invisible chars, converts Arabic-Indic/Persian digits and Arabic months.
  static String normalizeDateString(String input) {
    var s = CsvTextUtils.stripInvisible(input);
    _digitMap.forEach((k, v) => s = s.replaceAll(k, v));
    _arabicMonths.forEach((k, v) => s = s.replaceAll(k, v));
    return s;
  }

  static const Set<String> _monthFirstCountries = {'US', 'FM', 'PW', 'MH'};

  /// Scans date samples from CSV to detect whether day-first or month-first is proven,
  /// falling back to monotonic sequence inference, then country/locale convention.
  static DateAmbiguityInfo analyzeAmbiguity(
    List<String> rawDateStrings, {
    String? countryCode,
    String? localeCode,
  }) {
    bool hasDayFirstEvidence = false;
    bool hasMonthFirstEvidence = false;
    String? ambiguousSampleRaw;
    int? sampleT1;
    int? sampleT2;
    int? sampleYear;
    bool hasAmbiguous2Digit = false;
    String? twoDigitSample;

    final slashDashDotPattern =
        RegExp(r'^(\d{1,2})[/\.-](\d{1,2})[/\.-](\d{2,4})\b');

    for (final raw in rawDateStrings) {
      final trimmed = normalizeDateString(raw);
      if (trimmed.isEmpty) continue;
      // Exclude ISO yyyy-MM-dd
      if (RegExp(r'^\d{4}[-/\.]\d{1,2}[-/\.]\d{1,2}').hasMatch(trimmed)) {
        continue;
      }
      final match = slashDashDotPattern.firstMatch(trimmed);
      if (match != null) {
        final token1 = int.tryParse(match.group(1)!);
        final token2 = int.tryParse(match.group(2)!);
        final yGroup = match.group(3)!;
        final yRaw = int.tryParse(yGroup);
        if (yGroup.length == 2 && yRaw != null && yRaw > 50) {
          hasAmbiguous2Digit = true;
          twoDigitSample ??= trimmed;
        }
        if (token1 != null && token2 != null) {
          if (token1 > 12 && token2 >= 1 && token2 <= 12) {
            hasDayFirstEvidence = true;
          } else if (token2 > 12 && token1 >= 1 && token1 <= 12) {
            hasMonthFirstEvidence = true;
          } else if (token1 <= 12 && token2 <= 12 && token1 != token2) {
            ambiguousSampleRaw ??= trimmed;
            sampleT1 ??= token1;
            sampleT2 ??= token2;
            if (yRaw != null) {
              sampleYear ??= yGroup.length == 2 ? 2000 + yRaw : yRaw;
            }
          }
        }
      }
    }

    if (hasDayFirstEvidence && !hasMonthFirstEvidence) {
      return DateAmbiguityInfo(
        resolvedPreference: DateFormatPreference.dayFirst,
        isAmbiguous: false,
        hasAmbiguousTwoDigitYear: hasAmbiguous2Digit,
        twoDigitYearSampleRaw: twoDigitSample,
      );
    }
    if (hasMonthFirstEvidence && !hasDayFirstEvidence) {
      return DateAmbiguityInfo(
        resolvedPreference: DateFormatPreference.monthFirst,
        isAmbiguous: false,
        hasAmbiguousTwoDigitYear: hasAmbiguous2Digit,
        twoDigitYearSampleRaw: twoDigitSample,
      );
    }

    // Pass 2: Monotonic sequence check when ambiguous pairs exist
    if (ambiguousSampleRaw != null) {
      final dayDates = <DateTime?>[];
      final monthDates = <DateTime?>[];
      for (final raw in rawDateStrings) {
        final norm = normalizeDateString(raw);
        if (norm.isEmpty) continue;
        dayDates.add(parse(rawDate: norm, preference: DateFormatPreference.dayFirst));
        monthDates.add(parse(rawDate: norm, preference: DateFormatPreference.monthFirst));
      }

      final dayValidAndMono = _isStrictlyMonotonicSequence(dayDates);
      final monthValidAndMono = _isStrictlyMonotonicSequence(monthDates);

      if (dayValidAndMono && !monthValidAndMono) {
        return DateAmbiguityInfo(
          resolvedPreference: DateFormatPreference.dayFirst,
          isAmbiguous: false,
          hasAmbiguousTwoDigitYear: hasAmbiguous2Digit,
          twoDigitYearSampleRaw: twoDigitSample,
        );
      }
      if (monthValidAndMono && !dayValidAndMono) {
        return DateAmbiguityInfo(
          resolvedPreference: DateFormatPreference.monthFirst,
          isAmbiguous: false,
          hasAmbiguousTwoDigitYear: hasAmbiguous2Digit,
          twoDigitYearSampleRaw: twoDigitSample,
        );
      }
    }

    // Pass 3: Fall back to CurrencyService country / device locale convention
    final cc = (countryCode ?? '').trim().toUpperCase();
    final lc = (localeCode ?? '').trim().toUpperCase();
    final isMonthDefault =
        _monthFirstCountries.contains(cc) || lc == 'EN_US' || lc.endsWith('_US');
    final fallbackPref =
        isMonthDefault ? DateFormatPreference.monthFirst : DateFormatPreference.dayFirst;

    DateTime? currentSampleDate;
    DateTime? alternateSampleDate;
    if (ambiguousSampleRaw != null &&
        sampleT1 != null &&
        sampleT2 != null &&
        sampleYear != null) {
      final dFirst = _validatedDate(sampleYear, sampleT2, sampleT1);
      final mFirst = _validatedDate(sampleYear, sampleT1, sampleT2);
      currentSampleDate =
          fallbackPref == DateFormatPreference.monthFirst ? mFirst : dFirst;
      alternateSampleDate =
          fallbackPref == DateFormatPreference.monthFirst ? dFirst : mFirst;
    }

    return DateAmbiguityInfo(
      resolvedPreference: fallbackPref,
      isAmbiguous: ambiguousSampleRaw != null &&
          currentSampleDate != null &&
          alternateSampleDate != null,
      sampleRawDate: ambiguousSampleRaw,
      currentDate: currentSampleDate,
      alternateDate: alternateSampleDate,
      hasAmbiguousTwoDigitYear: hasAmbiguous2Digit,
      twoDigitYearSampleRaw: twoDigitSample,
    );
  }

  static bool _isStrictlyMonotonicSequence(List<DateTime?> dates) {
    final valid = dates.whereType<DateTime>().toList();
    if (valid.length != dates.length || valid.length < 2) return false;
    bool nonDecreasing = true;
    bool nonIncreasing = true;
    bool hasDistinct = false;
    for (int i = 1; i < valid.length; i++) {
      final cmp = valid[i].compareTo(valid[i - 1]);
      if (cmp != 0) hasDistinct = true;
      if (cmp < 0) nonDecreasing = false;
      if (cmp > 0) nonIncreasing = false;
    }
    return hasDistinct && (nonDecreasing || nonIncreasing);
  }

  /// Scans date samples from CSV to detect whether day-first or month-first is proven.
  static DateFormatPreference resolveAmbiguity(List<String> rawDateStrings) {
    final info = analyzeAmbiguity(rawDateStrings);
    if (info.isAmbiguous) return DateFormatPreference.auto;
    return info.resolvedPreference;
  }

  /// Strictly constructs a [DateTime] verifying NO calendar rollover (e.g. 2026-02-31, 2026-13-45).
  static DateTime? _validatedDate(
    int year,
    int month,
    int day, [
    int hour = 0,
    int minute = 0,
    int second = 0,
  ]) {
    if (year < 1900 || year > 2100) return null;
    if (month < 1 || month > 12) return null;
    if (day < 1 || day > 31) return null;
    if (hour < 0 || hour > 23) return null;
    if (minute < 0 || minute > 59) return null;
    if (second < 0 || second > 59) return null;

    final dt = DateTime(year, month, day, hour, minute, second);
    if (dt.year != year ||
        dt.month != month ||
        dt.day != day ||
        dt.hour != hour ||
        dt.minute != minute ||
        dt.second != second) {
      return null;
    }
    return dt;
  }

  /// Parses date string and optional time string, returning parsed result and time warnings.
  static ParsedDateResult? parseWithMeta({
    required String rawDate,
    String? rawTime,
    DateFormatPreference preference = DateFormatPreference.auto,
  }) {
    final cleanDate = normalizeDateString(rawDate);
    final cleanTime = rawTime != null ? normalizeDateString(rawTime) : null;
    if (cleanDate.isEmpty) return null;

    DateTime? baseDate;
    bool embeddedHasTime = false;

    // 1. Excel numeric serial date: ONLY valid within years 2000 to 2064
    if (RegExp(r'^\d+(?:\.\d+)?$').hasMatch(cleanDate)) {
      final numVal = double.tryParse(cleanDate);
      if (numVal != null && numVal >= 36526 && numVal < 60267) {
        final excelEpoch = DateTime(1899, 12, 30);
        final days = numVal.floor();
        final fraction = numVal - days;
        final millis = (fraction * 86400000).round();
        final dt = excelEpoch
            .add(Duration(days: days))
            .add(Duration(milliseconds: millis));
        if (dt.year >= 2000 && dt.year <= 2064) {
          baseDate = dt;
          embeddedHasTime = fraction > 0.0001;
        }
      }
      if (baseDate == null) return null;
    }

    // 2. Year-first ISO / slash / dot with optional time: YYYY-M-D([T ]HH:mm(:ss)?(Z)?)?
    if (baseDate == null) {
      final isoMatch = RegExp(
        r'^(\d{4})[-/\.](\d{1,2})[-/\.](\d{1,2})(?:[T\s]+(.+))?$',
      ).firstMatch(cleanDate);
      if (isoMatch != null) {
        final y = int.parse(isoMatch.group(1)!);
        final m = int.parse(isoMatch.group(2)!);
        final d = int.parse(isoMatch.group(3)!);
        final timePartRaw = isoMatch.group(4)?.trim();

        var validated = _validatedDate(y, m, d);
        if (validated == null) return null;

        if (timePartRaw != null && timePartRaw.isNotEmpty) {
          // Strip trailing timezone offset or Z for local wall-clock preservation
          final timeClean = timePartRaw
              .replaceFirst(RegExp(r'(?:Z|[+-]\d{2}:?\d{2})$'), '')
              .trim();
          final parsedEmbedded = _parseTimeParts(timeClean);
          if (parsedEmbedded == null) return null;
          validated = _validatedDate(
            y,
            m,
            d,
            parsedEmbedded.hour,
            parsedEmbedded.minute,
            parsedEmbedded.second,
          );
          if (validated == null) return null;
          embeddedHasTime = true;
        }
        baseDate = validated;
      }
    }

    // 3. Day-first or Month-first numeric dates (with 2-digit 20yy or 4-digit year + optional embedded time)
    if (baseDate == null) {
      final dmyMatch = RegExp(
        r'^(\d{1,2})([/\.-])(\d{1,2})\2(\d{2}|\d{4})(?:\s+(.+))?$',
      ).firstMatch(cleanDate);
      if (dmyMatch != null) {
        final t1 = int.parse(dmyMatch.group(1)!);
        final t2 = int.parse(dmyMatch.group(3)!);
        final yRaw = int.parse(dmyMatch.group(4)!);
        final year = dmyMatch.group(4)!.length == 2 ? 2000 + yRaw : yRaw;
        final timePartRaw = dmyMatch.group(5)?.trim();

        DateTime? candidate;
        if (preference == DateFormatPreference.monthFirst) {
          candidate = _validatedDate(year, t1, t2) ?? _validatedDate(year, t2, t1);
        } else {
          // dayFirst or auto defaults to day-first when both <= 12
          candidate = _validatedDate(year, t2, t1) ?? _validatedDate(year, t1, t2);
        }
        if (candidate == null) return null;

        if (timePartRaw != null && timePartRaw.isNotEmpty) {
          final parsedEmbedded = _parseTimeParts(timePartRaw);
          if (parsedEmbedded == null) return null;
          candidate = _validatedDate(
            candidate.year,
            candidate.month,
            candidate.day,
            parsedEmbedded.hour,
            parsedEmbedded.minute,
            parsedEmbedded.second,
          );
          if (candidate == null) return null;
          embeddedHasTime = true;
        }
        baseDate = candidate;
      }
    }

    // 4. Textual month formats ('18 Nov 2026', 'Nov 18, 2026', '18 November 2026')
    if (baseDate == null) {
      final dMonY = RegExp(
        r'^(\d{1,2})\s+([A-Za-z]+),?\s+(\d{2}|\d{4})(?:\s+(.+))?$',
      ).firstMatch(cleanDate);
      if (dMonY != null) {
        final d = int.parse(dMonY.group(1)!);
        final m = _monthNames[dMonY.group(2)!.toLowerCase()];
        final yRaw = int.parse(dMonY.group(3)!);
        final year = dMonY.group(3)!.length == 2 ? 2000 + yRaw : yRaw;
        if (m != null) {
          var dt = _validatedDate(year, m, d);
          if (dt != null && dMonY.group(4) != null) {
            final t = _parseTimeParts(dMonY.group(4)!);
            if (t == null) return null;
            dt = _validatedDate(year, m, d, t.hour, t.minute, t.second);
            embeddedHasTime = true;
          }
          baseDate = dt;
        }
      }
    }

    if (baseDate == null) {
      final monDY = RegExp(
        r'^([A-Za-z]+)\s+(\d{1,2}),?\s+(\d{2}|\d{4})(?:\s+(.+))?$',
      ).firstMatch(cleanDate);
      if (monDY != null) {
        final m = _monthNames[monDY.group(1)!.toLowerCase()];
        final d = int.parse(monDY.group(2)!);
        final yRaw = int.parse(monDY.group(3)!);
        final year = monDY.group(3)!.length == 2 ? 2000 + yRaw : yRaw;
        if (m != null) {
          var dt = _validatedDate(year, m, d);
          if (dt != null && monDY.group(4) != null) {
            final t = _parseTimeParts(monDY.group(4)!);
            if (t == null) return null;
            dt = _validatedDate(year, m, d, t.hour, t.minute, t.second);
            embeddedHasTime = true;
          }
          baseDate = dt;
        }
      }
    }

    // 5. Fallback strict DateFormat attempts if none of the regexes matched
    if (baseDate == null) {
      final fallbackFormats = [
        DateFormat('d MMM yyyy HH:mm'),
        DateFormat('d MMM yyyy'),
        DateFormat('d MMMM yyyy'),
        DateFormat('MMM d, yyyy'),
        DateFormat('MMMM d, yyyy'),
      ];
      for (final fmt in fallbackFormats) {
        try {
          baseDate = fmt.parseStrict(cleanDate);
          if (fmt.pattern?.contains('HH') ?? false) {
            embeddedHasTime = true;
          }
          break;
        } catch (_) {}
      }
    }

    if (baseDate == null) return null;

    // 6. Apply separate time cell if present
    if (cleanTime != null && cleanTime.isNotEmpty) {
      final parsedTime = _parseTimeParts(cleanTime);
      if (parsedTime != null) {
        final withTime = _validatedDate(
          baseDate.year,
          baseDate.month,
          baseDate.day,
          parsedTime.hour,
          parsedTime.minute,
          parsedTime.second,
        );
        if (withTime != null) {
          return ParsedDateResult(date: withTime, hasTime: true);
        }
      }
      // Invalid time cell: fall back to 00:00 and attach warning flag
      return ParsedDateResult(
        date: DateTime(baseDate.year, baseDate.month, baseDate.day, 0, 0, 0),
        hasTime: false,
        hasInvalidTime: true,
        invalidTimeRaw: cleanTime,
      );
    }

    return ParsedDateResult(
      date: baseDate,
      hasTime: embeddedHasTime,
    );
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

  /// Strictly parses time strings including `9:5`, `3:45 PM`, `15.45`, `09:15:30`.
  /// Rejects invalid values such as `25:99`.
  static ({int hour, int minute, int second})? _parseTimeParts(String rawTime) {
    final s = rawTime.trim();
    if (s.isEmpty) return null;

    // 12-hour AM/PM format (with ':' or '.')
    final amPmMatch = RegExp(
      r'^(\d{1,2})[:.](\d{1,2})(?::(\d{1,2}))?\s*(AM|PM)$',
      caseSensitive: false,
    ).firstMatch(s);
    if (amPmMatch != null) {
      int h = int.parse(amPmMatch.group(1)!);
      final m = int.parse(amPmMatch.group(2)!);
      final sec = amPmMatch.group(3) != null ? int.parse(amPmMatch.group(3)!) : 0;
      final period = amPmMatch.group(4)!.toUpperCase();

      if (h < 1 || h > 12 || m < 0 || m > 59 || sec < 0 || sec > 59) {
        return null;
      }
      if (period == 'PM' && h != 12) h += 12;
      if (period == 'AM' && h == 12) h = 0;
      return (hour: h, minute: m, second: sec);
    }

    // 24-hour format (colon ':' or dot '.')
    final h24Match = RegExp(
      r'^(\d{1,2})[:.](\d{1,2})(?:[:.](\d{1,2}))?$',
    ).firstMatch(s);
    if (h24Match != null) {
      final h = int.parse(h24Match.group(1)!);
      final m = int.parse(h24Match.group(2)!);
      final sec = h24Match.group(3) != null ? int.parse(h24Match.group(3)!) : 0;
      if (h < 0 || h > 23 || m < 0 || m > 59 || sec < 0 || sec > 59) {
        return null;
      }
      return (hour: h, minute: m, second: sec);
    }

    return null;
  }
}
