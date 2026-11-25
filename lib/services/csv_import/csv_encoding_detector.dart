// lib/services/csv_import/csv_encoding_detector.dart
import 'dart:convert';
import 'dart:typed_data';
import 'csv_models.dart';
import 'date_parser.dart';
import 'amount_parser.dart';

/// Scores and decodes CSV byte streams without external dependencies.
///
/// Order: BOM -> UTF-16 (BOM or NUL cadence) -> strict UTF-8 -> scored single-byte
/// encodings (`windows1256`, `windows1252`, `windows1251`, `windows1254`, `iso8859_1`).
class CsvEncodingDetector {
  CsvEncodingDetector._();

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

  static const List<int> _cp1251Table = [
    0x0402, 0x0403, 0x201a, 0x0453, 0x201e, 0x2026, 0x2020, 0x2021, 0x20ac, 0x2030, 0x0409, 0x2039, 0x040a, 0x040c, 0x040b, 0x040f,
    0x0452, 0x2018, 0x2019, 0x201c, 0x201d, 0x2022, 0x2013, 0x2014, 0xfffd, 0x2122, 0x0459, 0x203a, 0x045a, 0x045c, 0x045b, 0x045f,
    0x00a0, 0x040e, 0x045e, 0x0408, 0x00a4, 0x0490, 0x00a6, 0x00a7, 0x0401, 0x00a9, 0x0404, 0x00ab, 0x00ac, 0x00ad, 0x00ae, 0x0407,
    0x00b0, 0x00b1, 0x0406, 0x0456, 0x0491, 0x00b5, 0x00b6, 0x00b7, 0x0451, 0x2116, 0x0454, 0x00bb, 0x0458, 0x0405, 0x0455, 0x0457,
    0x0410, 0x0411, 0x0412, 0x0413, 0x0414, 0x0415, 0x0416, 0x0417, 0x0418, 0x0419, 0x041a, 0x041b, 0x041c, 0x041d, 0x041e, 0x041f,
    0x0420, 0x0421, 0x0422, 0x0423, 0x0424, 0x0425, 0x0426, 0x0427, 0x0428, 0x0429, 0x042a, 0x042b, 0x042c, 0x042d, 0x042e, 0x042f,
    0x0430, 0x0431, 0x0432, 0x0433, 0x0434, 0x0435, 0x0436, 0x0437, 0x0438, 0x0439, 0x043a, 0x043b, 0x043c, 0x043d, 0x043e, 0x043f,
    0x0440, 0x0441, 0x0442, 0x0443, 0x0444, 0x0445, 0x0446, 0x0447, 0x0448, 0x0449, 0x044a, 0x044b, 0x044c, 0x044d, 0x044e, 0x044f,
  ];

  static const List<int> _cp1254Table = [
    0x20ac, 0xfffd, 0x201a, 0x192, 0x201e, 0x2026, 0x2020, 0x2021, 0x2c6, 0x2030, 0x160, 0x2039, 0x152, 0xfffd, 0xfffd, 0xfffd,
    0xfffd, 0x2018, 0x2019, 0x201c, 0x201d, 0x2022, 0x2013, 0x2014, 0x2dc, 0x2122, 0x161, 0x203a, 0x153, 0xfffd, 0xfffd, 0x178,
    0xa0, 0xa1, 0xa2, 0xa3, 0xa4, 0xa5, 0xa6, 0xa7, 0xa8, 0xa9, 0xaa, 0xab, 0xac, 0xad, 0xae, 0xaf,
    0xb0, 0xb1, 0xb2, 0xb3, 0xb4, 0xb5, 0xb6, 0xb7, 0xb8, 0xb9, 0xba, 0xbb, 0xbc, 0xbd, 0xbe, 0xbf,
    0xc0, 0xc1, 0xc2, 0xc3, 0xc4, 0xc5, 0xc6, 0xc7, 0xc8, 0xc9, 0xca, 0xcb, 0xcc, 0xcd, 0xce, 0xcf,
    0x011e, 0xd1, 0xd2, 0xd3, 0xd4, 0xd5, 0xd6, 0xd7, 0xd8, 0xd9, 0xda, 0xdb, 0xdc, 0x0130, 0x015e, 0xdf,
    0xe0, 0xe1, 0xe2, 0xe3, 0xe4, 0xe5, 0xe6, 0xe7, 0xe8, 0xe9, 0xea, 0xeb, 0xec, 0xed, 0xee, 0xef,
    0x011f, 0xf1, 0xf2, 0xf3, 0xf4, 0xf5, 0xf6, 0xf7, 0xf8, 0xf9, 0xfa, 0xfb, 0xfc, 0x0131, 0x015f, 0xff
  ];

  static const Set<String> _knownHeaderTokens = {
    'date', 'time', 'type', 'category', 'amount', 'note', 'notes', 'memo',
    'description', 'source', 'wallet', 'currency', 'balance', 'income',
    'expense', 'debit', 'credit',
    'التاريخ', 'الوقت', 'النوع', 'الفئة', 'المبلغ', 'ملاحظات', 'الوصف',
    'дата', 'время', 'тип', 'категория', 'сумма', 'примечание', 'описание',
    'tarih', 'zaman', 'tür', 'kategori', 'tutar', 'miktar', 'not', 'açıklama',
    'datum', 'betrag', 'kategorie', 'notiz',
  };

  /// Detects the best encoding and returns tied candidates if genuinely ambiguous.
  static EncodingDetectionResult detect(List<int> bytes) {
    if (bytes.isEmpty) {
      return const EncodingDetectionResult(encoding: CsvEncoding.utf8);
    }

    // 1. UTF-8 BOM
    if (bytes.length >= 3 &&
        bytes[0] == 0xEF &&
        bytes[1] == 0xBB &&
        bytes[2] == 0xBF) {
      return const EncodingDetectionResult(encoding: CsvEncoding.utf8);
    }

    // 2. UTF-16 BOM (LE / BE)
    if (bytes.length >= 2 &&
        ((bytes[0] == 0xFF && bytes[1] == 0xFE) ||
            (bytes[0] == 0xFE && bytes[1] == 0xFF))) {
      return const EncodingDetectionResult(encoding: CsvEncoding.utf16);
    }

    // 3. BOM-less UTF-16 via NUL-byte cadence
    if (_looksLikeUtf16WithoutBom(bytes) != 0) {
      return const EncodingDetectionResult(encoding: CsvEncoding.utf16);
    }

    // 4. Strict UTF-8 (handles ASCII-only too)
    try {
      utf8.decode(bytes, allowMalformed: false);
      return const EncodingDetectionResult(encoding: CsvEncoding.utf8);
    } catch (_) {}

    // 5. Score single-byte candidates
    const candidates = [
      CsvEncoding.windows1256,
      CsvEncoding.windows1252,
      CsvEncoding.windows1251,
      CsvEncoding.windows1254,
      CsvEncoding.iso8859_1,
    ];

    final scores = <CsvEncoding, double>{};
    for (final enc in candidates) {
      scores[enc] = _scoreSingleByteCandidate(bytes, enc);
    }

    final sorted = scores.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final bestScore = sorted.first.value;
    final bestEnc = sorted.first.key;

    // Genuine ties exclude iso8859_1 vs windows1252 when identical on 0xA0..0xFF
    final tied = sorted
        .where((e) => (bestScore - e.value).abs() < 0.01)
        .map((e) => e.key)
        .toList();

    return EncodingDetectionResult(
      encoding: bestEnc,
      tiedCandidates: tied,
      scores: scores,
    );
  }

  /// Returns `1` for BOM-less UTF-16LE, `-1` for UTF-16BE, or `0` for neither.
  static int _looksLikeUtf16WithoutBom(List<int> bytes) {
    if (bytes.length < 6 || bytes.length.isOdd) return 0;
    int evenNulls = 0;
    int oddNulls = 0;
    final pairs = bytes.length ~/ 2;
    for (int i = 0; i < bytes.length - 1; i += 2) {
      if (bytes[i] == 0x00) evenNulls++;
      if (bytes[i + 1] == 0x00) oddNulls++;
    }
    final evenRatio = evenNulls / pairs;
    final oddRatio = oddNulls / pairs;
    if (oddRatio >= 0.25 && evenRatio < 0.05) return 1; // LE
    if (evenRatio >= 0.25 && oddRatio < 0.05) return -1; // BE
    return 0;
  }

  static double _scoreSingleByteCandidate(
    List<int> bytes,
    CsvEncoding encoding,
  ) {
    final decoded = decode(bytes, encoding);
    double score = 0.0;

    // Byte-range control char checks & character script plausibility
    bool isAsciiLetter(int c) => (c >= 0x41 && c <= 0x5A) || (c >= 0x61 && c <= 0x7A);

    for (int i = 0; i < decoded.length; i++) {
      final code = decoded.codeUnitAt(i);
      final prev = i > 0 ? decoded.codeUnitAt(i - 1) : 0;
      final next = i + 1 < decoded.length ? decoded.codeUnitAt(i + 1) : 0;
      final adjacentAsciiLetter = isAsciiLetter(prev) || isAsciiLetter(next);

      if (code == 0xFFFD) {
        score -= 1000.0;
      } else if ((code < 0x20 && code != 0x09 && code != 0x0A && code != 0x0D) ||
          code == 0x7F ||
          (code >= 0x80 && code <= 0x9F)) {
        score -= 1000.0;
      } else if (encoding == CsvEncoding.windows1256 &&
          code >= 0x0600 &&
          code <= 0x06FF) {
        final hasNeighborArabic = (prev >= 0x0600 && prev <= 0x06FF) ||
            (next >= 0x0600 && next <= 0x06FF);
        score += adjacentAsciiLetter ? -12.0 : (hasNeighborArabic ? 5.0 : 2.0);
      } else if (encoding == CsvEncoding.windows1251 &&
          code >= 0x0400 &&
          code <= 0x04FF) {
        final hasNeighborCyrillic = (prev >= 0x0400 && prev <= 0x04FF) ||
            (next >= 0x0400 && next <= 0x04FF);
        score += adjacentAsciiLetter ? -12.0 : (hasNeighborCyrillic ? 5.0 : 1.0);
      } else if (encoding == CsvEncoding.windows1254 &&
          (code == 0x011E ||
              code == 0x011F ||
              code == 0x0130 ||
              code == 0x0131 ||
              code == 0x015E ||
              code == 0x015F)) {
        score += adjacentAsciiLetter ? 10.0 : 8.0;
      } else if (encoding == CsvEncoding.windows1252 &&
          (code == 0x20AC ||
              (code >= 0x2018 && code <= 0x2022) ||
              (code >= 0x00C0 && code <= 0x00FF))) {
        score += (code >= 0x00C0 && adjacentAsciiLetter) ? 10.0 : 3.5;
      } else if (encoding == CsvEncoding.iso8859_1 &&
          code >= 0x00A0 &&
          code <= 0x00FF) {
        score += 2.0;
      }
    }

    // Structural plausibility: recognised headers, valid date & amount cells
    final sampleLines = decoded
        .split(RegExp(r'\r\n|\n|\r'))
        .where((l) => l.trim().isNotEmpty)
        .take(12)
        .toList();

    for (final line in sampleLines) {
      final cells = line.split(RegExp(r'[,;\t|]'));
      for (final cell in cells) {
        final trimmed = cell.trim().replaceAll('"', '');
        if (trimmed.isEmpty) continue;
        final lower = trimmed.toLowerCase();
        if (_knownHeaderTokens.contains(lower)) {
          score += 50.0;
        } else if (CsvDateParser.parse(rawDate: trimmed) != null) {
          score += 8.0;
        } else {
          final amt = CsvAmountParser.parse(trimmed);
          if (amt.isValid && amt.value > 0) {
            score += 4.0;
          }
        }
      }
    }

    // Small preference for windows1252 over iso8859_1 when strictly equal on 0xA0..0xFF
    if (encoding == CsvEncoding.windows1252) {
      score += 0.5;
    }

    return score;
  }

  /// Decodes raw file bytes with [encoding].
  static String decode(List<int> bytes, CsvEncoding encoding) {
    if (bytes.isEmpty) return '';
    switch (encoding) {
      case CsvEncoding.utf8:
        if (bytes.length >= 3 &&
            bytes[0] == 0xEF &&
            bytes[1] == 0xBB &&
            bytes[2] == 0xBF) {
          return utf8.decode(bytes.sublist(3), allowMalformed: true);
        }
        return utf8.decode(bytes, allowMalformed: true);
      case CsvEncoding.windows1256:
        return _decodeTable(bytes, _cp1256Table);
      case CsvEncoding.windows1252:
        return _decodeTable(bytes, _cp1252Table);
      case CsvEncoding.windows1251:
        return _decodeTable(bytes, _cp1251Table);
      case CsvEncoding.windows1254:
        return _decodeTable(bytes, _cp1254Table);
      case CsvEncoding.iso8859_1:
        return String.fromCharCodes(bytes);
      case CsvEncoding.utf16:
        return _decodeUtf16(bytes);
    }
  }

  static String _decodeTable(List<int> bytes, List<int> upperTable) {
    final codeUnits = List<int>.filled(bytes.length, 0);
    for (int i = 0; i < bytes.length; i++) {
      final b = bytes[i] & 0xFF;
      codeUnits[i] = b < 128 ? b : upperTable[b - 128];
    }
    return String.fromCharCodes(codeUnits);
  }

  static String _decodeUtf16(List<int> bytes) {
    if (bytes.length < 2) return '';
    int offset = 0;
    bool littleEndian = true;

    if (bytes[0] == 0xFF && bytes[1] == 0xFE) {
      offset = 2;
      littleEndian = true;
    } else if (bytes[0] == 0xFE && bytes[1] == 0xFF) {
      offset = 2;
      littleEndian = false;
    } else if (_looksLikeUtf16WithoutBom(bytes) == -1) {
      littleEndian = false;
    }

    final sub = offset > 0 ? bytes.sublist(offset) : bytes;
    if (littleEndian) {
      final buffer = Uint8List.fromList(sub).buffer;
      return String.fromCharCodes(buffer.asUint16List(0, sub.length ~/ 2));
    }
    final codeUnits = <int>[];
    for (int i = 0; i < sub.length - 1; i += 2) {
      codeUnits.add((sub[i] << 8) | sub[i + 1]);
    }
    return String.fromCharCodes(codeUnits);
  }
}
