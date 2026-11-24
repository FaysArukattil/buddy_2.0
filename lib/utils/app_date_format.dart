import 'package:intl/intl.dart';
import 'package:buddy/services/locale_service.dart';

/// Centralized date, time, and numeric digit formatting utility for Buddy.
///
/// Guaranteed policies:
/// 1. Digits: Latin (0-9) in ALL languages, including Arabic, Hindi, and Malayalam.
/// 2. Month and weekday names: localized according to active UI language.
/// 3. Fallback: English formatting if locale data is uninitialized or missing.
class AppDateFormat {
  AppDateFormat._();

  /// Converts any non-Latin digits (Arabic-Indic ٠-٩, Eastern Arabic-Indic ۰-۹,
  /// Devanagari ०-९, Bengali ০-৯, Tamil ௦-௯, Telugu dev-dev, Malayalam ൦-൯) to standard ASCII Latin digits (0-9).
  static String toLatinDigits(String input) {
    if (input.isEmpty) return input;
    final codeUnits = input.codeUnits;
    var hasNonLatin = false;
    for (final unit in codeUnits) {
      if ((unit >= 0x0660 && unit <= 0x0669) ||
          (unit >= 0x06F0 && unit <= 0x06F9) ||
          (unit >= 0x0966 && unit <= 0x096F) ||
          (unit >= 0x09E6 && unit <= 0x09EF) ||
          (unit >= 0x0BE6 && unit <= 0x0BEF) ||
          (unit >= 0x0C66 && unit <= 0x0C6F) ||
          (unit >= 0x0D66 && unit <= 0x0D6F)) {
        hasNonLatin = true;
        break;
      }
    }
    if (!hasNonLatin) return input;

    final buffer = StringBuffer();
    for (final unit in codeUnits) {
      if (unit >= 0x0660 && unit <= 0x0669) {
        buffer.writeCharCode(0x0030 + (unit - 0x0660));
      } else if (unit >= 0x06F0 && unit <= 0x06F9) {
        buffer.writeCharCode(0x0030 + (unit - 0x06F0));
      } else if (unit >= 0x0966 && unit <= 0x096F) {
        buffer.writeCharCode(0x0030 + (unit - 0x0966));
      } else if (unit >= 0x09E6 && unit <= 0x09EF) {
        buffer.writeCharCode(0x0030 + (unit - 0x09E6));
      } else if (unit >= 0x0BE6 && unit <= 0x0BEF) {
        buffer.writeCharCode(0x0030 + (unit - 0x0BE6));
      } else if (unit >= 0x0C66 && unit <= 0x0C6F) {
        buffer.writeCharCode(0x0030 + (unit - 0x0C66));
      } else if (unit >= 0x0D66 && unit <= 0x0D6F) {
        buffer.writeCharCode(0x0030 + (unit - 0x0D66));
      } else {
        buffer.writeCharCode(unit);
      }
    }
    return buffer.toString();
  }

  /// Formats date with localized month/weekday name and strictly Latin digits.
  /// Example: '23 Nov 2026' (en) / '23 نوفمبر 2026' (ar) / '23 नव॰ 2026' (hi) / '2026 നവം 23' (ml)
  static String formatDate(DateTime dt, {String? locale, String pattern = 'dd MMM yyyy'}) {
    final loc = locale ?? LocaleService.currentCode;
    try {
      final formatted = DateFormat(pattern, loc).format(dt);
      return toLatinDigits(formatted);
    } catch (_) {
      final fallback = DateFormat(pattern, 'en').format(dt);
      return toLatinDigits(fallback);
    }
  }

  /// Formats day of the week in active UI language (e.g. Monday / الاثنين / सोमवार / തിങ്കളാഴ്‌ച).
  static String formatDayOfWeek(DateTime dt, {String? locale}) {
    final loc = locale ?? LocaleService.currentCode;
    try {
      return DateFormat('EEEE', loc).format(dt);
    } catch (_) {
      return DateFormat('EEEE', 'en').format(dt);
    }
  }

  /// Formats time in active UI language with Latin digits.
  /// Example: '02:30 PM' (en) / '02:30 م' (ar) / '02:30 pm' (hi) / '02:30 PM' (ml)
  static String formatTime(DateTime dt, {String? locale, String pattern = 'hh:mm a'}) {
    final loc = locale ?? LocaleService.currentCode;
    try {
      final formatted = DateFormat(pattern, loc).format(dt);
      return toLatinDigits(formatted);
    } catch (_) {
      final fallback = DateFormat(pattern, 'en').format(dt);
      return toLatinDigits(fallback);
    }
  }

  /// Formats month and year with localized month name and Latin digits.
  /// Example: 'Nov 2026' (en) / 'نوفمبر 2026' (ar)
  static String formatMonthYear(DateTime dt, {String? locale, String pattern = 'MMM yyyy'}) {
    final loc = locale ?? LocaleService.currentCode;
    try {
      final formatted = DateFormat(pattern, loc).format(dt);
      return toLatinDigits(formatted);
    } catch (_) {
      final fallback = DateFormat(pattern, 'en').format(dt);
      return toLatinDigits(fallback);
    }
  }

  /// Formats a compact number (e.g. 1.2K, 500) ensuring strictly Latin digits.
  static String formatCompactNumber(num value, {String? locale}) {
    final loc = locale ?? LocaleService.currentCode;
    try {
      final formatted = NumberFormat.compact(locale: loc).format(value);
      return toLatinDigits(formatted);
    } catch (_) {
      return toLatinDigits(NumberFormat.compact(locale: 'en').format(value));
    }
  }

  /// Wraps any custom [DateFormat] format call to ensure strictly Latin digits.
  static String formatWith(DateFormat formatter, DateTime dt) {
    return toLatinDigits(formatter.format(dt));
  }
}
