// lib/services/csv_import/csv_reader.dart
import 'package:csv/csv.dart';
import 'package:flutter/foundation.dart';
import 'csv_encoding_detector.dart';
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

  /// Detects encoding using BOM, UTF-16 NUL pattern, strict UTF-8, and plausibility scoring.
  static EncodingDetectionResult detectEncodingWithMeta(List<int> bytes) =>
      CsvEncodingDetector.detect(bytes);

  /// Detects the most probable encoding from file bytes.
  static CsvEncoding detectEncoding(List<int> bytes) =>
      CsvEncodingDetector.detect(bytes).encoding;

  /// Decodes raw file bytes with optional explicit encoding.
  static String decodeBytes(List<int> bytes, {CsvEncoding? encoding}) {
    if (bytes.isEmpty) return '';
    final enc = encoding ?? detectEncoding(bytes);
    return CsvEncodingDetector.decode(bytes, enc);
  }

  /// Auto-detects the most probable delimiter (',', ';', '\t', '|') by modal column-count
  /// consistency across quote-aware lines.
  static String detectDelimiter(String content) {
    final text = content.startsWith('\uFEFF') ? content.substring(1) : content;
    final lines = text
        .split(RegExp(r'\r\n|\n|\r'))
        .where((l) => l.trim().isNotEmpty && !l.trim().startsWith('#'))
        .take(25)
        .toList();

    if (lines.isEmpty) return ',';

    const candidateDelimiters = [',', ';', '\t', '|'];
    String bestDelimiter = ',';
    double bestScore = -1.0;

    for (final delim in candidateDelimiters) {
      final colCounts = <int>[];
      for (final line in lines) {
        final c = _countDelimiterOutsideQuotes(line, delim) + 1;
        if (c >= 2) colCounts.add(c);
      }

      if (colCounts.isEmpty) continue;

      final freq = <int, int>{};
      for (final c in colCounts) {
        freq[c] = (freq[c] ?? 0) + 1;
      }
      int modalCount = colCounts.first;
      int modalFreq = 0;
      freq.forEach((cols, count) {
        if (count > modalFreq || (count == modalFreq && cols > modalCount)) {
          modalFreq = count;
          modalCount = cols;
        }
      });

      final totalNonTrivial = colCounts.length;
      final consistency = modalFreq / lines.length;
      final inLineConsistency = modalFreq / totalNonTrivial;
      final avgCols = colCounts.reduce((a, b) => a + b) / totalNonTrivial;

      // Strongly reward multi-column consistency across all lines; tie-break by modal columns
      final score = (consistency * 100.0) +
          (inLineConsistency * 50.0) +
          (avgCols.clamp(1.0, 12.0) * 2.0) +
          (colCounts.every((c) => c == modalCount) && colCounts.length >= 2
              ? 25.0
              : 0.0);

      if (score > bestScore) {
        bestScore = score;
        bestDelimiter = delim;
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
