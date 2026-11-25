// lib/services/csv_import/csv_reader.dart
import 'dart:convert';
import 'package:csv/csv.dart';
import 'package:flutter/foundation.dart';
import 'csv_models.dart';

/// Parsed CSV rows together with structural parse diagnostics (e.g. unclosed quotes).
class CsvParseOutput {
  final List<List<dynamic>> rows;
  final int? unclosedQuoteRowIndex; // 0-based index into [rows]

  const CsvParseOutput({
    required this.rows,
    this.unclosedQuoteRowIndex,
  });
}

/// Reads raw CSV bytes or strings with encoding and delimiter auto-detection.
class CsvReader {
  static const int maxRowLimit = 2000;

  CsvReader._();

  static const List<int> _cp1256Table = [
    0x20ac, 0x67e, 0x201a, 0x192, 0x201e, 0x2026, 0x2020, 0x2021, 0x2c6, 0x2030, 0x679, 0x2039, 0x152, 0x686, 0x698, 0x688,
    0x6af, 0x2018, 0x2019, 0x201c, 0x201d, 0x2022, 0x2013, 0x2014, 0x6a9, 0x2122, 0x691, 0x203a, 0x153, 0x200c, 0x200d, 0x6ba,
    0xa0, 0x60c, 0xa2, 0xa3, 0xa4, 0xa5, 0xa6, 0xa7, 0xa8, 0xa9, 0x6be, 0xab, 0xac, 0xad, 0xae, 0xaf,
    0xb0, 0xb1, 0xb2, 0xb3, 0xb4, 0xb5, 0xb6, 0xb7, 0xb8, 0xb9, 0x61b, 0xbb, 0xbc, 0xbd, 0xbe, 0x61f,
    0x6c1, 0x621, 0x622, 0x623, 0x624, 0x625, 0x626, 0x627, 0x628, 0x629, 0x62a, 0x62b, 0x62c, 0x62d, 0x62e, 0x62f,
    0x630, 0x631, 0x632, 0x633, 0x634, 0x635, 0x636, 0xd7, 0x637, 0x638, 0x639, 0x63a, 0x640, 0x641, 0x642, 0x643,
    0xe0, 0x644, 0xe2, 0x645, 0x646, 0x647, 0x648, 0xe7, 0xe8, 0xe9, 0xea, 0xeb, 0x649, 0x64a, 0xee, 0xef,
    0x64b, 0x64c, 0x64d, 0x64e, 0xf4, 0x64f, 0x650, 0xf7, 0x651, 0xf9, 0x652, 0xfb, 0xfc, 0x200e, 0x200f, 0x6d2
  ];

  static const List<int> _cp1252Table = [
    0x20ac, 0xfffd, 0x201a, 0x192, 0x201e, 0x2026, 0x2020, 0x2021, 0x2c6, 0x2030, 0x160, 0x2039, 0x152, 0xfffd, 0x17d, 0xfffd,
    0xfffd, 0x2018, 0x2019, 0x201c, 0x201d, 0x2022, 0x2013, 0x2014, 0x2dc, 0x2122, 0x161, 0x203a, 0x153, 0xfffd, 0x17e, 0x178,
    0xa0, 0xa1, 0xa2, 0xa3, 0xa4, 0xa5, 0xa6, 0xa7, 0xa8, 0xa9, 0xaa, 0xab, 0xac, 0xad, 0xae, 0xaf,
    0xb0, 0xb1, 0xb2, 0xb3, 0xb4, 0xb5, 0xb6, 0xb7, 0xb8, 0xb9, 0xba, 0xbb, 0xbc, 0xbd, 0xbe, 0xbf,
    0xc0, 0xc1, 0xc2, 0xc3, 0xc4, 0xc5, 0xc6, 0xc7, 0xc8, 0xc9, 0xca, 0xcb, 0xcc, 0xcd, 0xce, 0xcf,
    0xd0, 0xd1, 0xd2, 0xd3, 0xd4, 0xd5, 0xd6, 0xd7, 0xd8, 0xd9, 0xda, 0xdb, 0xdc, 0xdd, 0xde, 0xdf,
    0xe0, 0xe1, 0xe2, 0xe3, 0xe4, 0xe5, 0xe6, 0xe7, 0xe8, 0xe9, 0xea, 0xeb, 0xec, 0xed, 0xee, 0xef,
    0xf0, 0xf1, 0xf2, 0xf3, 0xf4, 0xf5, 0xf6, 0xf7, 0xf8, 0xf9, 0xfa, 0xfb, 0xfc, 0xfd, 0xfe, 0xff
  ];

  static final RegExp _swallowedRowPattern = RegExp(
    r'(?:^|[\r\n])\s*(?:\d{4}[-/]\d{1,2}[-/]\d{1,2}|\d{1,2}[/\.-]\d{1,2}[/\.-]\d{2,4})\s*[,;\t|]',
  );

  /// Checks whether bytes match Excel file signatures (ZIP PK for .xlsx or OLE2 for .xls).
  static bool isExcelBytes(List<int> bytes) {
    if (bytes.length >= 4 &&
        bytes[0] == 0x50 &&
        bytes[1] == 0x4B &&
        bytes[2] == 0x03 &&
        bytes[3] == 0x04) {
      return true; // .xlsx (ZIP package)
    }
    if (bytes.length >= 8 &&
        bytes[0] == 0xD0 &&
        bytes[1] == 0xCF &&
        bytes[2] == 0x11 &&
        bytes[3] == 0xE0 &&
        bytes[4] == 0xA1 &&
        bytes[5] == 0xB1 &&
        bytes[6] == 0x1A &&
        bytes[7] == 0xE1) {
      return true; // .xls (Compound File Binary)
    }
    return false;
  }

  /// Detects the most probable encoding from file bytes.
  static CsvEncoding detectEncoding(List<int> bytes) {
    if (bytes.isEmpty) return CsvEncoding.utf8;

    // 1. UTF-8 BOM
    if (bytes.length >= 3 &&
        bytes[0] == 0xEF &&
        bytes[1] == 0xBB &&
        bytes[2] == 0xBF) {
      return CsvEncoding.utf8;
    }

    // 2. UTF-16 BOM
    if (bytes.length >= 2 &&
        ((bytes[0] == 0xFF && bytes[1] == 0xFE) ||
            (bytes[0] == 0xFE && bytes[1] == 0xFF))) {
      return CsvEncoding.utf16;
    }

    // 3. Try UTF-8 without BOM (strict first)
    try {
      utf8.decode(bytes, allowMalformed: false);
      return CsvEncoding.utf8;
    } catch (_) {}

    // 4. Check for Windows-1256 Arabic candidate bytes
    int arabicBytes = 0;
    for (final b in bytes) {
      if ((b >= 0xC1 && b <= 0xEA) || (b >= 0xEE && b <= 0xF3)) {
        arabicBytes++;
      }
    }
    if (arabicBytes > 0) {
      return CsvEncoding.windows1256;
    }

    // 5. Default fallback to Windows-1252
    return CsvEncoding.windows1252;
  }

  /// Decodes raw file bytes with optional explicit encoding.
  static String decodeBytes(List<int> bytes, {CsvEncoding? encoding}) {
    if (bytes.isEmpty) return '';

    final enc = encoding ?? detectEncoding(bytes);

    switch (enc) {
      case CsvEncoding.utf8:
        if (bytes.length >= 3 &&
            bytes[0] == 0xEF &&
            bytes[1] == 0xBB &&
            bytes[2] == 0xBF) {
          return utf8.decode(bytes.sublist(3), allowMalformed: true);
        }
        return utf8.decode(bytes, allowMalformed: true);

      case CsvEncoding.windows1256:
        return decodeCp1256(bytes);

      case CsvEncoding.windows1252:
        return decodeCp1252(bytes);

      case CsvEncoding.utf16:
        return decodeUtf16(bytes);
    }
  }

  /// Decodes Windows-1256 (Arabic) byte stream.
  static String decodeCp1256(List<int> bytes) {
    final codeUnits = <int>[];
    for (final b in bytes) {
      if (b < 128) {
        codeUnits.add(b);
      } else {
        codeUnits.add(_cp1256Table[b - 128]);
      }
    }
    return String.fromCharCodes(codeUnits);
  }

  /// Decodes Windows-1252 (Western European) byte stream.
  static String decodeCp1252(List<int> bytes) {
    final codeUnits = <int>[];
    for (final b in bytes) {
      if (b < 128) {
        codeUnits.add(b);
      } else {
        codeUnits.add(_cp1252Table[b - 128]);
      }
    }
    return String.fromCharCodes(codeUnits);
  }

  /// Decodes UTF-16 LE/BE bytes.
  static String decodeUtf16(List<int> bytes) {
    if (bytes.length < 2) return '';
    if (bytes[0] == 0xFF && bytes[1] == 0xFE) {
      final buffer = Uint8List.fromList(bytes.sublist(2)).buffer;
      return String.fromCharCodes(buffer.asUint16List());
    }
    if (bytes[0] == 0xFE && bytes[1] == 0xFF) {
      final bytesSub = bytes.sublist(2);
      final codeUnits = <int>[];
      for (int i = 0; i < bytesSub.length - 1; i += 2) {
        codeUnits.add((bytesSub[i] << 8) | bytesSub[i + 1]);
      }
      return String.fromCharCodes(codeUnits);
    }
    final buffer = Uint8List.fromList(bytes).buffer;
    return String.fromCharCodes(buffer.asUint16List());
  }

  /// Auto-detects the most probable delimiter (',', ';', '\t', '|') from CSV text.
  static String detectDelimiter(String content) {
    // Strip BOM if present in string
    final text = content.startsWith('\uFEFF') ? content.substring(1) : content;
    final lines = text
        .split(RegExp(r'\r\n|\n|\r'))
        .where((l) => l.trim().isNotEmpty && !l.trim().startsWith('#'))
        .take(10)
        .toList();

    if (lines.isEmpty) return ',';

    const candidateDelimiters = [',', ';', '\t', '|'];
    final delimiterScores = <String, double>{};

    for (final delim in candidateDelimiters) {
      final counts = <int>[];
      for (final line in lines) {
        counts.add(_countDelimiterOutsideQuotes(line, delim));
      }

      final nonZeroCounts = counts.where((c) => c > 0).toList();
      if (nonZeroCounts.isEmpty) {
        delimiterScores[delim] = 0;
        continue;
      }

      // Check consistency across lines
      final firstCount = nonZeroCounts.first;
      final isConsistent = nonZeroCounts.every((c) => c == firstCount);
      final avg = nonZeroCounts.reduce((a, b) => a + b) / nonZeroCounts.length;

      // Bonus for consistency across lines
      delimiterScores[delim] = avg * (isConsistent ? 2.0 : 1.0);
    }

    String bestDelimiter = ',';
    double maxScore = 0;

    for (final entry in delimiterScores.entries) {
      if (entry.value > maxScore) {
        maxScore = entry.value;
        bestDelimiter = entry.key;
      }
    }

    return bestDelimiter;
  }

  /// Counts occurrences of [delim] on a line ignoring quoted segments.
  static int _countDelimiterOutsideQuotes(String line, String delim) {
    int count = 0;
    bool inQuote = false;
    for (int i = 0; i < line.length; i++) {
      final char = line[i];
      if (char == '"') {
        inQuote = !inQuote;
      } else if (!inQuote && char == delim) {
        count++;
      }
    }
    return count;
  }

  /// Checks whether a quoted field started at a field boundary and remained open at EOF.
  static bool _hasUnclosedQuoteAtEof(String text, String delimiter) {
    bool inQuotedField = false;
    bool atFieldStart = true;

    for (int i = 0; i < text.length; i++) {
      final ch = text[i];
      if (inQuotedField) {
        if (ch == '"') {
          if (i + 1 < text.length && text[i + 1] == '"') {
            i++; // Escaped quote
          } else {
            inQuotedField = false;
          }
        }
      } else {
        if (ch == '"' && atFieldStart) {
          inQuotedField = true;
          atFieldStart = false;
        } else if (ch == delimiter || ch == '\n' || ch == '\r') {
          atFieldStart = true;
        } else {
          atFieldStart = false;
        }
      }
    }
    return inQuotedField;
  }

  static bool _isBlankRow(List<dynamic> row) =>
      row.isEmpty || row.every((c) => c == null || c.toString().trim().isEmpty);

  /// Parses CSV string into rows AND reports structural diagnostics (like unclosed quotes).
  static CsvParseOutput parseStringWithMeta(
    String content, {
    String? explicitDelimiter,
    bool keepBlankLines = true,
  }) {
    if (content.trim().isEmpty) {
      return const CsvParseOutput(rows: []);
    }

    // Strip BOM if present
    var cleanContent =
        content.startsWith('\uFEFF') ? content.substring(1) : content;

    // Strip only leading comment lines starting with '#'
    while (cleanContent.startsWith('#')) {
      final nextNewline = cleanContent.indexOf(RegExp(r'\r\n|\n|\r'));
      if (nextNewline != -1) {
        final isCrlf = cleanContent.startsWith('\r\n', nextNewline);
        cleanContent =
            cleanContent.substring(nextNewline + (isCrlf ? 2 : 1)).trimLeft();
      } else {
        cleanContent = '';
        break;
      }
    }

    if (cleanContent.trim().isEmpty) {
      return const CsvParseOutput(rows: []);
    }

    final delimiter = explicitDelimiter ?? detectDelimiter(cleanContent);

    final csvParser = Csv(
      fieldDelimiter: delimiter,
      autoDetect: false,
      skipEmptyLines: !keepBlankLines,
    );

    final rows = csvParser.decode(cleanContent).toList();
    if (rows.isEmpty) {
      return const CsvParseOutput(rows: []);
    }

    // If skipEmptyLines == false, a trailing newline at EOF produces one extra
    // empty artifact row at the very end; remove at most that trailing EOF artifact.
    if (keepBlankLines &&
        rows.isNotEmpty &&
        rows.last.length <= 1 &&
        (rows.last.isEmpty || (rows.last.first?.toString().isEmpty ?? true)) &&
        (cleanContent.endsWith('\n') || cleanContent.endsWith('\r'))) {
      rows.removeLast();
    }

    if (rows.isEmpty) {
      return const CsvParseOutput(rows: []);
    }

    // Check 2,000 row safety limit on non-empty data rows excluding header
    final nonEmptyDataCount =
        rows.length > 1 ? rows.skip(1).where((r) => !_isBlankRow(r)).length : 0;
    if (nonEmptyDataCount > maxRowLimit) {
      throw CsvRowLimitExceededException(
        rowCount: nonEmptyDataCount,
        maxLimit: maxRowLimit,
      );
    }

    // Detect unclosed quote swallowing subsequent CSV rows
    int? unclosedQuoteRowIndex;
    final openAtEof = _hasUnclosedQuoteAtEof(cleanContent, delimiter);
    for (int i = 0; i < rows.length; i++) {
      final row = rows[i];
      for (final cell in row) {
        final cellStr = cell?.toString() ?? '';
        if (cellStr.contains('\n') || cellStr.contains('\r')) {
          final hasSwallowedDateRow = _swallowedRowPattern.hasMatch(cellStr);
          final isLongOpenCell = openAtEof && i == rows.length - 1 && cellStr.length > 80;
          if (hasSwallowedDateRow || isLongOpenCell) {
            unclosedQuoteRowIndex = i;
            break;
          }
        }
      }
      if (unclosedQuoteRowIndex != null) break;
    }

    return CsvParseOutput(
      rows: rows,
      unclosedQuoteRowIndex: unclosedQuoteRowIndex,
    );
  }

  /// Parses CSV string into rows with delimiter detection and limits check.
  static List<List<dynamic>> parseString(
    String content, {
    String? explicitDelimiter,
  }) {
    return parseStringWithMeta(
      content,
      explicitDelimiter: explicitDelimiter,
      keepBlankLines: false,
    ).rows;
  }

  /// Parses raw bytes into CSV rows.
  static List<List<dynamic>> parseBytes(
    List<int> bytes, {
    String? explicitDelimiter,
  }) {
    final text = decodeBytes(bytes);
    return parseString(text, explicitDelimiter: explicitDelimiter);
  }

  /// Heavy parse wrapper that runs in an isolate using [compute].
  static Future<List<List<dynamic>>> parseBytesAsync(
    List<int> bytes, {
    String? explicitDelimiter,
  }) {
    return compute(
      _isolateParseHelper,
      _IsolateParseParam(bytes, explicitDelimiter),
    );
  }
}

class _IsolateParseParam {
  final List<int> bytes;
  final String? delimiter;

  _IsolateParseParam(this.bytes, this.delimiter);
}

List<List<dynamic>> _isolateParseHelper(_IsolateParseParam param) {
  return CsvReader.parseBytes(param.bytes, explicitDelimiter: param.delimiter);
}
