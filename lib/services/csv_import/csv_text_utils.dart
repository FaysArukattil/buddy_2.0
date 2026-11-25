// lib/services/csv_import/csv_text_utils.dart

/// Utilities for stripping invisible Unicode bidi/zero-width characters
/// and truncating category/note text without breaking UTF-16 surrogate pairs.
class CsvTextUtils {
  CsvTextUtils._();

  static final RegExp _allInvisibleRegex = RegExp(
    r'[\u200B-\u200F\u202A-\u202E\u2066-\u2069\uFEFF]',
  );

  static final RegExp _bidiAndZeroWidthNonJoinerRegex = RegExp(
    r'[\u200B\u200C\u200E\u200F\u202A-\u202E\u2066-\u2069\uFEFF]',
  );

  static final RegExp _leadingInvisibleRegex = RegExp(
    r'^[\u200B-\u200F\u202A-\u202E\u2066-\u2069\uFEFF\s]+',
  );

  static final RegExp _trailingInvisibleRegex = RegExp(
    r'[\u200B-\u200F\u202A-\u202E\u2066-\u2069\uFEFF\s]+$',
  );

  /// Strips all invisible bidi and zero-width characters from scalar fields
  /// (amount, date, type, time) and trims whitespace.
  static String stripInvisible(String input) {
    if (input.isEmpty) return '';
    return input.replaceAll(_allInvisibleRegex, '').trim();
  }

  /// Strips invisible bidi/zero-width characters and whitespace ONLY from
  /// the start and end of free-form text such as notes.
  static String stripInvisibleEnds(String input) {
    if (input.isEmpty) return '';
    return input
        .replaceFirst(_leadingInvisibleRegex, '')
        .replaceFirst(_trailingInvisibleRegex, '');
  }

  /// Cleans category text of invisible bidi/zero-width marks (preserving
  /// internal ZWJ `\u200D` if used in compound emojis), trims, and cuts at
  /// [maxLength] grapheme/scalar characters.
  static ({String clean, bool wasTruncated}) cleanCategory(
    String input, {
    int maxLength = 40,
  }) {
    if (input.isEmpty) return (clean: '', wasTruncated: false);
    var cleaned = input
        .replaceAll(_bidiAndZeroWidthNonJoinerRegex, '')
        .replaceFirst(RegExp(r'^\u200D+'), '')
        .replaceFirst(RegExp(r'\u200D+$'), '')
        .trim();

    if (cleaned.length <= maxLength) {
      return (clean: cleaned, wasTruncated: false);
    }

    // Surrogate-pair-safe truncation capped at [maxLength] UTF-16 code units.
    var end = maxLength;
    while (end > 0) {
      final prev = cleaned.codeUnitAt(end - 1);
      // Do not split a UTF-16 high surrogate from its low surrogate,
      // and do not leave a trailing ZWJ (\u200D).
      if ((prev >= 0xD800 && prev <= 0xDBFF) || prev == 0x200D) {
        end--;
      } else {
        break;
      }
    }
    return (
      clean: cleaned.substring(0, end).trimRight(),
      wasTruncated: true,
    );
  }
}
