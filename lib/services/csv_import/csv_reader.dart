// lib/services/csv_import/csv_reader.dart
import 'dart:convert';
import 'package:csv/csv.dart';
import 'package:flutter/foundation.dart';
import 'csv_models.dart';

/// Reads raw CSV bytes or strings with encoding and delimiter auto-detection.
class CsvReader {
  static const int maxRowLimit = 20000;

  CsvReader._();

  /// Decodes raw file bytes to string by checking BOM and falling back gracefully.
  static String decodeBytes(List<int> bytes) {
    if (bytes.isEmpty) return '';

    // 1. UTF-8 with BOM (0xEF, 0xBB, 0xBF)
    if (bytes.length >= 3 &&
        bytes[0] == 0xEF &&
        bytes[1] == 0xBB &&
        bytes[2] == 0xBF) {
      return utf8.decode(bytes.sublist(3), allowMalformed: true);
    }

    // 2. UTF-16 LE with BOM (0xFF, 0xFE)
    if (bytes.length >= 2 && bytes[0] == 0xFF && bytes[1] == 0xFE) {
      final buffer = Uint8List.fromList(bytes.sublist(2)).buffer;
      final codeUnits = buffer.asUint16List();
      return String.fromCharCodes(codeUnits);
    }

    // 3. UTF-16 BE with BOM (0xFE, 0xFF)
    if (bytes.length >= 2 && bytes[0] == 0xFE && bytes[1] == 0xFF) {
      final bytesSub = bytes.sublist(2);
      final codeUnits = <int>[];
      for (int i = 0; i < bytesSub.length - 1; i += 2) {
        codeUnits.add((bytesSub[i] << 8) | bytesSub[i + 1]);
      }
      return String.fromCharCodes(codeUnits);
    }

    // 4. Try UTF-8 without BOM (strict first)
    try {
      return utf8.decode(bytes, allowMalformed: false);
    } catch (_) {
      // 5. Fallback to Latin-1 / Windows-1252
      return latin1.decode(bytes);
    }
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

  /// Parses CSV string into rows with delimiter detection and limits check.
  static List<List<dynamic>> parseString(
    String content, {
    String? explicitDelimiter,
  }) {
    if (content.trim().isEmpty) return [];

    // Strip BOM if present
    var cleanContent = content.startsWith('\uFEFF') ? content.substring(1) : content;
    
    // Strip only leading comment lines starting with '#'
    while (cleanContent.startsWith('#')) {
      final nextNewline = cleanContent.indexOf(RegExp(r'\r\n|\n|\r'));
      if (nextNewline != -1) {
        // Skip over the newline
        final isCrlf = cleanContent.startsWith('\r\n', nextNewline);
        cleanContent = cleanContent.substring(nextNewline + (isCrlf ? 2 : 1)).trimLeft();
      } else {
        cleanContent = '';
        break;
      }
    }

    final delimiter = explicitDelimiter ?? detectDelimiter(cleanContent);

    final csvParser = Csv(
      fieldDelimiter: delimiter,
      autoDetect: false,
      skipEmptyLines: true,
    );

    final rows = csvParser.decode(cleanContent);
    if (rows.isEmpty) return [];

    // Check 20,000 row safety limit (data rows excluding header)
    final dataRowCount = rows.length > 1 ? rows.length - 1 : 0;
    if (dataRowCount > maxRowLimit) {
      throw CsvRowLimitExceededException(
        rowCount: dataRowCount,
        maxLimit: maxRowLimit,
      );
    }

    return rows;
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
