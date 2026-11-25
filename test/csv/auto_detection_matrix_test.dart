// test/csv/auto_detection_matrix_test.dart
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:buddy/services/csv_import/amount_parser.dart';
import 'package:buddy/services/csv_import/csv_models.dart';
import 'package:buddy/services/csv_import/csv_reader.dart';
import 'package:buddy/services/csv_import/date_parser.dart';
import 'package:buddy/services/csv_import/import_service.dart';

List<int> _encodeSingleByte(String text, List<int> table) {
  final rev = <int, int>{};
  for (int i = 0; i < table.length; i++) {
    rev[table[i]] = 128 + i;
  }
  final out = <int>[];
  for (final code in text.codeUnits) {
    if (code < 128) {
      out.add(code);
    } else if (rev.containsKey(code)) {
      out.add(rev[code]!);
    } else {
      out.add(0x3F); // '?'
    }
  }
  return out;
}

const List<int> _cp1251Table = [
  0x0402, 0x0403, 0x201a, 0x0453, 0x201e, 0x2026, 0x2020, 0x2021, 0x20ac, 0x2030, 0x0409, 0x2039, 0x040a, 0x040c, 0x040b, 0x040f,
  0x0452, 0x2018, 0x2019, 0x201c, 0x201d, 0x2022, 0x2013, 0x2014, 0xfffd, 0x2122, 0x0459, 0x203a, 0x045a, 0x045c, 0x045b, 0x045f,
  0x00a0, 0x040e, 0x045e, 0x0408, 0x00a4, 0x0490, 0x00a6, 0x00a7, 0x0401, 0x00a9, 0x0404, 0x00ab, 0x00ac, 0x00ad, 0x00ae, 0x0407,
  0x00b0, 0x00b1, 0x0406, 0x0456, 0x0491, 0x00b5, 0x00b6, 0x00b7, 0x0451, 0x2116, 0x0454, 0x00bb, 0x0458, 0x0405, 0x0455, 0x0457,
  0x0410, 0x0411, 0x0412, 0x0413, 0x0414, 0x0415, 0x0416, 0x0417, 0x0418, 0x0419, 0x041a, 0x041b, 0x041c, 0x041d, 0x041e, 0x041f,
  0x0420, 0x0421, 0x0422, 0x0423, 0x0424, 0x0425, 0x0426, 0x0427, 0x0428, 0x0429, 0x042a, 0x042b, 0x042c, 0x042d, 0x042e, 0x042f,
  0x0430, 0x0431, 0x0432, 0x0433, 0x0434, 0x0435, 0x0436, 0x0437, 0x0438, 0x0439, 0x043a, 0x043b, 0x043c, 0x043d, 0x043e, 0x043f,
  0x0440, 0x0441, 0x0442, 0x0443, 0x0444, 0x0445, 0x0446, 0x0447, 0x0448, 0x0449, 0x044a, 0x044b, 0x044c, 0x044d, 0x044e, 0x044f,
];

const List<int> _cp1254Table = [
  0x20ac, 0xfffd, 0x201a, 0x192, 0x201e, 0x2026, 0x2020, 0x2021, 0x2c6, 0x2030, 0x160, 0x2039, 0x152, 0xfffd, 0xfffd, 0xfffd,
  0xfffd, 0x2018, 0x2019, 0x201c, 0x201d, 0x2022, 0x2013, 0x2014, 0x2dc, 0x2122, 0x161, 0x203a, 0x153, 0xfffd, 0xfffd, 0x178,
  0xa0, 0xa1, 0xa2, 0xa3, 0xa4, 0xa5, 0xa6, 0xa7, 0xa8, 0xa9, 0xaa, 0xab, 0xac, 0xad, 0xae, 0xaf,
  0xb0, 0xb1, 0xb2, 0xb3, 0xb4, 0xb5, 0xb6, 0xb7, 0xb8, 0xb9, 0xba, 0xbb, 0xbc, 0xbd, 0xbe, 0xbf,
  0xc0, 0xc1, 0xc2, 0xc3, 0xc4, 0xc5, 0xc6, 0xc7, 0xc8, 0xc9, 0xca, 0xcb, 0xcc, 0xcd, 0xce, 0xcf,
  0x011e, 0xd1, 0xd2, 0xd3, 0xd4, 0xd5, 0xd6, 0xd7, 0xd8, 0xd9, 0xda, 0xdb, 0xdc, 0x0130, 0x015e, 0xdf,
  0xe0, 0xe1, 0xe2, 0xe3, 0xe4, 0xe5, 0xe6, 0xe7, 0xe8, 0xe9, 0xea, 0xeb, 0xec, 0xed, 0xee, 0xef,
  0x011f, 0xf1, 0xf2, 0xf3, 0xf4, 0xf5, 0xf6, 0xf7, 0xf8, 0xf9, 0xfa, 0xfb, 0xfc, 0x0131, 0x015f, 0xff
];

void main() {
  const edgeDir = 'test/csv/fixtures/edge_cases';

  group('Requirement 2h: Encoding Detection Matrix', () {
    test('04a (UTF-8 BOM), 04b (Windows-1256), 04c (UTF-16LE BOM)', () {
      final b4a = File('$edgeDir/04a_arabic_headers_digits_utf8_bom.csv').readAsBytesSync();
      final b4b = File('$edgeDir/04b_arabic_windows1256.csv').readAsBytesSync();
      final b4c = File('$edgeDir/04c_arabic_utf16le_bom.csv').readAsBytesSync();

      expect(CsvReader.detectEncoding(b4a), CsvEncoding.utf8);
      expect(CsvReader.detectEncoding(b4b), CsvEncoding.windows1256);
      expect(CsvReader.detectEncoding(b4c), CsvEncoding.utf16);
    });

    test('UTF-16LE without BOM via NUL pattern', () {
      const csv = 'Date,Category,Amount\r\n2026-11-01,Coffee,12.50\r\n';
      final leBytes = <int>[];
      for (final cu in csv.codeUnits) {
        leBytes.add(cu & 0xFF);
        leBytes.add((cu >> 8) & 0xFF);
      }
      expect(CsvReader.detectEncoding(leBytes), CsvEncoding.utf16);
      final preview = CsvImportService.processBytes(leBytes);
      expect(preview.readyToImportCount, 1);
      expect(preview.rows.first.amount, 12.50);
    });

    test('ASCII-only file resolves to strict UTF-8 with high confidence', () {
      final bytes = utf8.encode('Date,Category,Amount\n2026-11-05,Groceries,45.00\n');
      final preview = CsvImportService.processBytes(bytes);
      expect(preview.encoding, CsvEncoding.utf8);
      expect(preview.confidenceLevel, ImportConfidenceLevel.high);
      expect(preview.readyToImportCount, 1);
    });

    test('Windows-1251 (Cyrillic) scores and imports cleanly', () {
      const cyrillicCsv =
          'Дата,Категория,Сумма,Примечание\r\n2026-11-10,Продукты,250.00,Молоко и хлеб\r\n';
      final bytes = _encodeSingleByte(cyrillicCsv, _cp1251Table);
      final res = CsvReader.detectEncodingWithMeta(bytes);
      expect(res.encoding, CsvEncoding.windows1251);
      expect(res.hasTie, isFalse);

      final preview = CsvImportService.processBytes(bytes);
      expect(preview.encoding, CsvEncoding.windows1251);
      expect(preview.readyToImportCount, 1);
      expect(preview.rows.first.amount, 250.0);
      expect(preview.rows.first.note, 'Молоко и хлеб');
    });

    test('Windows-1254 (Turkish) scores cleanly over CP1252 and imports', () {
      const turkishCsv =
          'Tarih,Kategori,Tutar,Açıklama\r\n2026-11-12,Yemek,120.50,Akşam yemeği ve çay\r\n';
      final bytes = _encodeSingleByte(turkishCsv, _cp1254Table);
      final res = CsvReader.detectEncodingWithMeta(bytes);
      expect(res.encoding, CsvEncoding.windows1254);

      final preview = CsvImportService.processBytes(bytes);
      expect(preview.encoding, CsvEncoding.windows1254);
      expect(preview.readyToImportCount, 1);
      expect(preview.rows.first.note, 'Akşam yemeği ve çay');
    });

    test('Windows-1252 (Western with € and smart punctuation) wins over ISO-8859-1', () {
      // 0x80 = Euro sign (€) in Windows-1252 (control char in ISO-8859-1)
      final raw = [
        ...utf8.encode('Date,Category,Amount,Note\n2026-11-01,Coffee,12.50,'),
        0x80, // €
        ...utf8.encode(' Caf'),
        0xE9, // é
        ...utf8.encode('\n'),
      ];
      final res = CsvReader.detectEncodingWithMeta(raw);
      expect(res.encoding, CsvEncoding.windows1252);
    });
  });

  group('Requirement 2h: Date Ambiguity & Convention Matrix', () {
    test('day > 12 settles dayFirst with no inline question', () {
      final info = CsvDateParser.analyzeAmbiguity(['03/04/2026', '22/04/2026']);
      expect(info.resolvedPreference, DateFormatPreference.dayFirst);
      expect(info.isAmbiguous, isFalse);
    });

    test('month > 12 settles monthFirst with no inline question', () {
      final info = CsvDateParser.analyzeAmbiguity(['04/03/2026', '04/22/2026']);
      expect(info.resolvedPreference, DateFormatPreference.monthFirst);
      expect(info.isAmbiguous, isFalse);
    });

    test('monotonic ascending sequence settles dayFirst when US flips backward', () {
      // As d/m: Nov 3 -> Nov 4 -> Nov 5 (monotonic ascending!)
      // As m/d: Mar 11 -> Apr 11 -> May 11 (also monotonic!) -> wait use month wrap:
      // 30? No, ambiguous <=12: 09/11 -> 10/11 -> 11/11 -> 12/11 (both mono? Wait: Sep 11->Oct 11->Nov 11->Dec 11 vs Nov 9->Nov 10->Nov 11->Nov 12!)
      // Use non-monotonic-as-other: 12/01/2026 -> 01/02/2026 -> 02/02/2026:
      // As d/m: 12 Jan -> 1 Feb -> 2 Feb (strictly ascending!)
      // As m/d: 1 Dec -> 2 Jan -> 2 Feb (Dec 2026 > Jan 2026: NOT monotonic!)
      final info = CsvDateParser.analyzeAmbiguity(
        ['12/01/2026', '01/02/2026', '02/02/2026'],
      );
      expect(info.resolvedPreference, DateFormatPreference.dayFirst);
      expect(info.isAmbiguous, isFalse);
    });

    test('monotonic descending sequence settles monthFirst when dayFirst flips forward', () {
      // As m/d: Feb 02 -> Feb 01 -> Jan 12 (strictly descending!)
      // As d/m: 2 Feb -> 1 Feb -> 12 Jan?Wait 2 Feb > 1 Feb > 12 Jan is also descending!
      // Instead: 02/03/2026 -> 01/10/2026 -> 01/05/2026? Wait:
      // As m/d: Mar 2 -> ... vs Jan 10 -> Jan 5:
      // Let's try: 02/01/2026 -> 01/12/2026 -> 01/05/2026:
      // As m/d: Feb 1 -> Jan 12 -> Jan 5 (descending!)
      // As d/m: Jan 2 -> Dec 1 -> May 1 (up then down -> NOT monotonic!)
      final info = CsvDateParser.analyzeAmbiguity(
        ['02/01/2026', '01/12/2026', '01/05/2026'],
      );
      expect(info.resolvedPreference, DateFormatPreference.monthFirst);
      expect(info.isAmbiguous, isFalse);
    });

    test('truly ambiguous falls back to US vs IN country convention and surfaces sample question', () {
      final inInfo = CsvDateParser.analyzeAmbiguity(
        ['03/04/2026', '06/05/2026'],
        countryCode: 'IN',
      );
      expect(inInfo.resolvedPreference, DateFormatPreference.dayFirst);
      expect(inInfo.isAmbiguous, isTrue);
      expect(inInfo.sampleRawDate, '03/04/2026');
      expect(inInfo.currentDate, DateTime(2026, 4, 3));
      expect(inInfo.alternateDate, DateTime(2026, 3, 4));

      final usInfo = CsvDateParser.analyzeAmbiguity(
        ['03/04/2026', '06/05/2026'],
        countryCode: 'US',
      );
      expect(usInfo.resolvedPreference, DateFormatPreference.monthFirst);
      expect(usInfo.isAmbiguous, isTrue);
      expect(usInfo.currentDate, DateTime(2026, 3, 4));
      expect(usInfo.alternateDate, DateTime(2026, 4, 3));
    });
  });

  group('Requirement 2h: Delimiter & Number Convention Matrix', () {
    test('detects pipe, tab, semicolon, and comma consistently respecting quotes', () {
      expect(
        CsvReader.detectDelimiter('a|b|c\n"x,y;z"|2|3\n4|5|6'),
        '|',
      );
      expect(
        CsvReader.detectDelimiter('a\tb\tc\n"hello;world"\t2\t3\n4\t5\t6'),
        '\t',
      );
      expect(
        CsvReader.detectDelimiter('a;b;c\n"1,234.56";2;3\n4;5;6'),
        ';',
      );
    });

    test('detectColumnConvention handles EU 1.234 vs US 1,234 properly', () {
      final euConv = CsvAmountParser.detectColumnConvention(['10,50', '1.234']);
      expect(euConv, NumberConvention.commaDecimal);
      expect(CsvAmountParser.parse('1.234', convention: euConv).value, 1234.0);
      expect(CsvAmountParser.parse('10,50', convention: euConv).value, 10.5);

      final usConv = CsvAmountParser.detectColumnConvention(['10.50', '1,234']);
      expect(usConv, NumberConvention.dotDecimal);
      expect(CsvAmountParser.parse('1,234', convention: usConv).value, 1234.0);
      expect(CsvAmountParser.parse('10.50', convention: usConv).value, 10.5);
    });

    test('processBytesAsync runs off main isolate cleanly for 1500 rows', () async {
      final sb = StringBuffer('Date,Time,Type,Category,Amount,Note\r\n');
      for (int i = 0; i < 1500; i++) {
        sb.writeln('2026-11-01,10:00,expense,Food & Dining,15.50,Row $i');
      }
      final preview = await CsvImportService.processBytesAsync(
        Uint8List.fromList(utf8.encode(sb.toString())),
        fileName: 'large_1500.csv',
      );
      expect(preview.readyToImportCount, 1500);
      expect(preview.confidenceLevel, ImportConfidenceLevel.high);
    });
  });
}
