// test/csv/csv_import_test.dart
import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:buddy/models/transaction.dart';
import 'package:buddy/services/csv_service.dart';
import 'package:buddy/services/csv_import/csv_models.dart';
import 'package:buddy/services/csv_import/csv_reader.dart';
import 'package:buddy/services/csv_import/date_parser.dart';
import 'package:buddy/services/csv_import/amount_parser.dart';
import 'package:buddy/services/csv_import/row_mapper.dart';
import 'package:buddy/services/csv_import/category_mapper.dart';
import 'package:buddy/services/csv_import/import_service.dart';

void main() {
  group('Stage B1: Formula Injection Reversal', () {
    test('unescapeFormulaPrefix strips leading quote ONLY when followed by =, +, -, @', () {
      expect(RowMapper.unescapeFormulaPrefix("'=SUM(A1:B10)"), '=SUM(A1:B10)');
      expect(RowMapper.unescapeFormulaPrefix("'+1234567890"), '+1234567890');
      expect(RowMapper.unescapeFormulaPrefix("'-50.00 discount"), '-50.00 discount');
      expect(RowMapper.unescapeFormulaPrefix("'@channel announcement"), '@channel announcement');

      // These must NOT be modified
      expect(RowMapper.unescapeFormulaPrefix("'Twas the night"), "'Twas the night");
      expect(RowMapper.unescapeFormulaPrefix("'90s music"), "'90s music");
      expect(RowMapper.unescapeFormulaPrefix("'hello"), "'hello");
      expect(RowMapper.unescapeFormulaPrefix("''double quote"), "''double quote");
      expect(RowMapper.unescapeFormulaPrefix("normal text"), "normal text");
      expect(RowMapper.unescapeFormulaPrefix(""), "");
      expect(RowMapper.unescapeFormulaPrefix("'"), "'");
    });
  });

  group('Stage B1: 2,000-Row Safety Limit', () {
    test('Throws CsvRowLimitExceededException when file exceeds 2,000 data rows (boundary: 2,001)', () {
      final buffer = StringBuffer('Date,Amount,Category\n');
      for (int i = 0; i < 2001; i++) {
        buffer.writeln('2026-11-22,10.00,Food & Dining');
      }

      expect(
        () => CsvReader.parseString(buffer.toString()),
        throwsA(isA<CsvRowLimitExceededException>()
            .having((e) => e.rowCount, 'rowCount', 2001)
            .having((e) => e.maxLimit, 'maxLimit', 2000)),
      );
    });

    test('Passes when data rows are within safe limit (boundary: 2,000)', () {
      final buffer = StringBuffer('Date,Amount,Category\n');
      for (int i = 0; i < 2000; i++) {
        buffer.writeln('2026-11-22,10.00,Food & Dining');
      }

      final rows = CsvReader.parseString(buffer.toString());
      expect(rows.length, 2001); // 1 header + 2000 data rows
    });
  });

  group('Stage B1: Round-Trip Export and Import', () {
    test('Exporting and then importing transactions yields identical records', () {
      final originalTransactions = [
        TransactionModel(
          id: 'tx_1',
          amount: 45.50,
          type: 'expense',
          date: DateTime(2026, 11, 22, 14, 30),
          category: 'Food & Dining',
          icon: 0xe237,
          note: 'Dinner with friends, pizza',
          autoDetected: false,
          notificationSource: 'manual',
        ),
        TransactionModel(
          id: 'tx_2',
          amount: 3500.00,
          type: 'income',
          date: DateTime(2026, 11, 22, 10, 15),
          category: 'Salary',
          icon: 0xe237,
          note: 'Monthly Paycheck',
          autoDetected: true,
          notificationSource: 'com.bank.app',
        ),
        TransactionModel(
          id: 'tx_3',
          amount: 120.00,
          type: 'expense',
          date: DateTime(2026, 11, 22, 9, 0),
          category: 'Groceries',
          icon: 0xe237,
          note: 'Apples, oranges, and "fresh milk"\nSecond line note',
          autoDetected: false,
        ),
        TransactionModel(
          id: 'tx_4',
          amount: 85.00,
          type: 'expense',
          date: DateTime(2026, 11, 21, 18, 0),
          category: 'Food & Dining',
          icon: 0xe237,
          note: 'عشاء مع العائلة في دبي',
          autoDetected: false,
        ),
        TransactionModel(
          id: 'tx_5',
          amount: 50.00,
          type: 'expense',
          date: DateTime(2026, 11, 20, 12, 0),
          category: 'Entertainment',
          icon: 0xe237,
          note: '=SUM(A1:A10)', // Starts with formula character
          autoDetected: false,
        ),
        TransactionModel(
          id: 'tx_6',
          amount: 15.00,
          type: 'expense',
          date: DateTime(2026, 11, 20, 12, 5),
          category: 'Transport',
          icon: 0xe237,
          note: '+1234567890', // Starts with +
          autoDetected: false,
        ),
        TransactionModel(
          id: 'tx_7',
          amount: 25.00,
          type: 'expense',
          date: DateTime(2026, 11, 20, 12, 10),
          category: 'Other',
          icon: 0xe237,
          note: '-50 discount', // Starts with -
          autoDetected: false,
        ),
        TransactionModel(
          id: 'tx_8',
          amount: 30.00,
          type: 'expense',
          date: DateTime(2026, 11, 20, 12, 15),
          category: 'Other',
          icon: 0xe237,
          note: '@channel promo', // Starts with @
          autoDetected: false,
        ),
        TransactionModel(
          id: 'tx_9',
          amount: 10.00,
          type: 'expense',
          date: DateTime(2026, 11, 20, 13, 0),
          category: 'Other',
          icon: 0xe237,
          note: "'Twas a good day", // Starts with apostrophe
          autoDetected: false,
        ),
      ];

      // 1. Export
      final exportedCsv = CsvService.buildCsv(originalTransactions);
      expect(exportedCsv.startsWith('\uFEFF'), isTrue);

      // 2. Import
      final preview = CsvImportService.processString(exportedCsv);

      expect(preview.format, ImportFormat.buddy);
      expect(preview.delimiter, ',');
      expect(preview.validRowsCount, originalTransactions.length);
      expect(preview.errorRowsCount, 0);

      // 3. Verify all fields match exactly
      for (int i = 0; i < originalTransactions.length; i++) {
        final orig = originalTransactions[i];
        final imported = preview.rows[i];

        expect(imported.isValid, isTrue);
        expect(imported.amount, orig.amount);
        expect(imported.type, orig.type);
        expect(imported.category, orig.category);
        expect(imported.note, orig.note);
        expect(imported.date?.year, orig.date.year);
        expect(imported.date?.month, orig.date.month);
        expect(imported.date?.day, orig.date.day);
        expect(imported.date?.hour, orig.date.hour);
        expect(imported.date?.minute, orig.date.minute);
      }
    });
  });

  group('Stage B1: Encoding and Delimiter Detection', () {
    test('Decodes UTF-8 with BOM and without BOM', () {
      final text = 'Date,Amount\n2026-11-22,50';
      final utf8Bom = [0xEF, 0xBB, 0xBF, ...utf8.encode(text)];
      final utf8Plain = utf8.encode(text);

      expect(CsvReader.decodeBytes(utf8Bom), text);
      expect(CsvReader.decodeBytes(utf8Plain), text);
    });

    test('Decodes UTF-16 LE with BOM', () {
      final text = 'Date,Amount';
      final units = text.codeUnits;
      final bytes = <int>[0xFF, 0xFE];
      for (final u in units) {
        bytes.add(u & 0xFF);
        bytes.add((u >> 8) & 0xFF);
      }
      expect(CsvReader.decodeBytes(bytes), text);
    });

    test('Detects comma, semicolon, tab, and pipe delimiters correctly', () {
      expect(CsvReader.detectDelimiter('Date,Time,Amount\n2026-11-22,12:00,50'), ',');
      expect(CsvReader.detectDelimiter('Date;Time;Amount\n2026-11-22;12:00;50'), ';');
      expect(CsvReader.detectDelimiter('Date\tTime\tAmount\n2026-11-22\t12:00\t50'), '\t');
      expect(CsvReader.detectDelimiter('Date|Time|Amount\n2026-11-22|12:00|50'), '|');
    });
  });

  group('Stage B1: Date & Time Parsing and Ambiguity Resolution', () {
    test('Ambiguity resolution discovers dayFirst when day > 12', () {
      final samples = ['05/06/2026', '25/03/2026', '10/01/2026'];
      expect(CsvDateParser.resolveAmbiguity(samples), DateFormatPreference.dayFirst);
    });

    test('Ambiguity resolution discovers monthFirst when month > 12', () {
      final samples = ['05/06/2026', '03/25/2026', '10/01/2026'];
      expect(CsvDateParser.resolveAmbiguity(samples), DateFormatPreference.monthFirst);
    });

    test('Parses Excel numeric serial date (e.g. 45252 = Nov 22, 2023)', () {
      final parsed = CsvDateParser.parse(rawDate: '45252');
      expect(parsed, isNotNull);
      expect(parsed?.year, 2023);
      expect(parsed?.month, 11);
      expect(parsed?.day, 22);
    });

    test('Parses ISO-8601 with time and timezone', () {
      final parsed = CsvDateParser.parse(rawDate: '2026-11-22T14:30:00Z');
      expect(parsed, isNotNull);
      expect(parsed?.year, 2026);
      expect(parsed?.month, 11);
      expect(parsed?.day, 22);
      expect(parsed?.hour, 14);
      expect(parsed?.minute, 30);
    });
  });

  group('Stage B1: Amount Parsing', () {
    test('Parses European comma decimal numbers (1.234,56)', () {
      final res = CsvAmountParser.parse('1.234,56');
      expect(res.isValid, isTrue);
      expect(res.value, 1234.56);
      expect(res.isNegative, isFalse);
    });

    test('Parses parentheses negative amounts ((50.00) -> 50.00 with isNegative=true)', () {
      final res = CsvAmountParser.parse('(50.00)');
      expect(res.isValid, isTrue);
      expect(res.value, 50.00);
      expect(res.isNegative, isTrue);
    });

    test('Parses Arabic-Indic numerals and decimal separator', () {
      // ١٢٥٠٫٥٠ = 1250.50
      final res = CsvAmountParser.parse('١٢٥٠٫٥٠');
      expect(res.isValid, isTrue);
      expect(res.value, 1250.50);
    });

    test('Strips currency symbols like AED, SAR, \$, €, £, ₹', () {
      expect(CsvAmountParser.parse('AED 250.00').value, 250.00);
      expect(CsvAmountParser.parse('SAR 100.50').value, 100.50);
      expect(CsvAmountParser.parse('\$45.00').value, 45.00);
      expect(CsvAmountParser.parse('€120,00').value, 120.00);
      expect(CsvAmountParser.parse('₹1,500.00').value, 1500.00);
    });

    test('Rejects non-numeric strings', () {
      expect(CsvAmountParser.parse('N/A').isValid, isFalse);
      expect(CsvAmountParser.parse('').isValid, isFalse);
      expect(CsvAmountParser.parse('---').isValid, isFalse);
    });
  });

  group('Stage B1: Edge Cases (2B.8)', () {
    test('Empty file produces 0 rows without crashing', () {
      final preview = CsvImportService.processString('');
      expect(preview.totalRows, 0);
      expect(preview.validRowsCount, 0);
    });

    test('Header-only file produces 0 rows without crashing', () {
      final preview = CsvImportService.processString('Date,Amount,Category\n');
      expect(preview.totalRows, 0);
      expect(preview.validRowsCount, 0);
    });

    test('Future dates are flagged with isFutureDate = true', () {
      final futureDate = DateTime.now().add(const Duration(days: 30));
      final dateStr = '${futureDate.year}-${futureDate.month.toString().padLeft(2, '0')}-${futureDate.day.toString().padLeft(2, '0')}';
      final csv = 'Date,Amount,Category\n$dateStr,100,Other\n';

      final preview = CsvImportService.processString(csv);
      expect(preview.rows.first.isFutureDate, isTrue);
      expect(preview.rows.first.isValid, isTrue);
    });

    test('Huge notes over 500 characters are safely truncated to 500', () {
      final longNote = 'A' * 600;
      final csv = 'Date,Amount,Category,Note\n2026-11-22,10,Other,"$longNote"\n';

      final preview = CsvImportService.processString(csv);
      expect(preview.rows.first.note?.length, 500);
    });

    test('Multi-wallet files detect wallets and flag hasMultipleWallets', () {
      final csv = '''Date,Category,Amount,Wallet
22/11/2026,Food & Dining,50.00,Cash
21/11/2026,Transport,20.00,Credit Card
''';
      final preview = CsvImportService.processString(csv);
      expect(preview.hasMultipleWallets, isTrue);
      expect(preview.detectedWallets, containsAll(['Cash', 'Credit Card']));
    });

    test('Transfers between wallets are skipped from valid count', () {
      final csv = '''Date,Category,Amount,Note
22/11/2026,Food & Dining,50.00,Lunch
21/11/2026,Transfer,500.00,Transfer to Savings
''';
      final preview = CsvImportService.processString(csv);
      expect(preview.totalRows, 2);
      expect(preview.transfersSkippedCount, 1);
      expect(preview.validRowsCount, 1);
      expect(preview.rows[1].isTransfer, isTrue);
    });

    test('Debts/loans are mapped to Borrowing or Lending with type safety', () {
      final csv = '''Date,Category,Amount,Type
22/11/2026,Lend,1000.00,expense
21/11/2026,Borrow,500.00,income
''';
      final preview = CsvImportService.processString(csv);
      expect(preview.rows[0].category, 'Lending');
      expect(preview.rows[0].isDebt, isTrue);
      expect(preview.rows[1].category, 'Borrowing');
      expect(preview.rows[1].isDebt, isTrue);
    });

    test('Two identical same-day rows in one file are BOTH kept', () {
      final csv = '''Date,Category,Amount,Note
2026-11-22,Food & Dining,15.00,Coffee
2026-11-22,Food & Dining,15.00,Coffee
''';

      final preview = CsvImportService.processString(
        csv,
        existingTransactions: const [],
      );

      expect(preview.rows.length, 2);
      expect(preview.rows[0].isDuplicate, isFalse);
      expect(preview.rows[1].isDuplicate, isFalse);
      expect(preview.duplicateRowsCount, 0);
      expect(preview.validRowsCount, 2);
    });

    test('Row matching existing Buddy transaction on same calendar day is flagged', () {
      final existing = [
        TransactionModel(
          amount: 15.00,
          type: 'expense',
          date: DateTime(2026, 11, 22, 14, 30), // has time 14:30
          category: 'Food & Dining',
          icon: 0xe237,
          note: 'Coffee',
        ),
      ];

      // File is date-only (no time column)
      final csv = '''Date,Category,Amount,Note
2026-11-22,Food & Dining,15.00,Coffee
''';

      final preview = CsvImportService.processString(
        csv,
        existingTransactions: existing,
      );

      expect(preview.rows.first.isDuplicate, isTrue);
      expect(preview.duplicateRowsCount, 1);
      expect(preview.validRowsCount, 0);
    });

    test('Same-day same-amount row with different category or note is NOT flagged', () {
      final existing = [
        TransactionModel(
          amount: 15.00,
          type: 'expense',
          date: DateTime(2026, 11, 22, 10, 0),
          category: 'Food & Dining',
          icon: 0xe237,
          note: 'Coffee',
        ),
      ];

      final csv = '''Date,Category,Amount,Note
2026-11-22,Transport,15.00,Coffee
2026-11-22,Food & Dining,15.00,Tea
2026-11-22,Food & Dining,20.00,Coffee
2026-11-23,Food & Dining,15.00,Coffee
''';

      final preview = CsvImportService.processString(
        csv,
        existingTransactions: existing,
      );

      for (int i = 0; i < 4; i++) {
        expect(preview.rows[i].isDuplicate, isFalse, reason: 'Row $i should not be duplicate');
      }
      expect(preview.duplicateRowsCount, 0);
      expect(preview.validRowsCount, 4);
    });

    test('File with real time matches existing transaction within the same minute', () {
      final existing = [
        TransactionModel(
          amount: 50.00,
          type: 'expense',
          date: DateTime(2026, 11, 22, 12, 15),
          category: 'Food & Dining',
          icon: 0xe237,
          note: 'Pizza',
        ),
      ];

      final csv = '''Date,Time,Type,Category,Amount,Note
2026-11-22,12:15,expense,Food & Dining,50.00,Pizza
2026-11-22,12:45,expense,Food & Dining,50.00,Pizza
''';

      final preview = CsvImportService.processString(
        csv,
        existingTransactions: existing,
      );

      expect(preview.rows[0].isDuplicate, isTrue);
      expect(preview.rows[1].isDuplicate, isFalse);
      expect(preview.duplicateRowsCount, 1);
      expect(preview.validRowsCount, 1);
    });

    test('Windows-1256 encoding decodes Arabic characters and is auto-detected', () {
      // "قهوة" in Windows-1256: 0xDE (ق), 0xE5 (ه), 0xE6 (و), 0xC9 (ة)
      // CSV: Date,Amount,Category,Note\n2026-11-22,15,Food & Dining,قهوة\n
      final prefix = utf8.encode('Date,Amount,Category,Note\n2026-11-22,15,Food & Dining,');
      final arabicBytes = [0xDE, 0xE5, 0xE6, 0xC9];
      final suffix = utf8.encode('\n');
      final allBytes = [...prefix, ...arabicBytes, ...suffix];

      expect(CsvReader.detectEncoding(allBytes), CsvEncoding.windows1256);

      final decoded = CsvReader.decodeBytes(allBytes, encoding: CsvEncoding.windows1256);
      expect(decoded.contains('قهوة'), isTrue);

      final preview = CsvImportService.processBytes(allBytes);
      expect(preview.encoding, CsvEncoding.windows1256);
      expect(preview.rows.first.note, 'قهوة');
    });
  });

  group('Stage B1: Money Lover Fixture (Assumption-labeled)', () {
    test('Parses Money Lover assumption fixture correctly', () {
      final csv = '''# NOTE: THIS IS AN ASSUMPTION SAMPLE PENDING REAL USER EXPORT.
Date,Category,Amount,Note,Wallet,Currency
22/11/2026,Food & Beverage,150.00,Dinner at Italian Place,Cash,USD
21/11/2026,Transportation,25.50,Uber ride to airport,Credit Card,USD
20/11/2026,Salary,5000.00,Monthly salary,Bank Account,USD
19/11/2026,Transfer,1000.00,Transfer from Bank to Cash,Bank Account,USD
''';

      final preview = CsvImportService.processString(csv);
      expect(preview.format, ImportFormat.moneyLover);
      expect(preview.hasMultipleWallets, isTrue);
      expect(preview.transfersSkippedCount, 1);
      // Food & Beverage mapped to Food & Dining
      expect(preview.rows[0].category, 'Food & Dining');
      // Transportation mapped to Transport
      expect(preview.rows[1].category, 'Transport');
      // Salary mapped to Salary
      expect(preview.rows[2].category, 'Salary');
    });
  });

  group('Stage B2 Fix 1: Category Mapping Rules & Type Separation', () {
    test('Strict type separation: Expense rows only map to expense categories', () {
      // "Salary" is an income category. When mapped with type: 'expense', it must NOT exact-match income Salary
      final resultExpense = CategoryMapper.map('Salary', type: 'expense');
      expect(resultExpense.isExactMatch, isFalse);
      // It becomes a custom category candidate
      expect(resultExpense.mappedCategory, 'Salary');

      // But when mapped with type: 'income', it exact-matches Salary
      final resultIncome = CategoryMapper.map('Salary', type: 'income');
      expect(resultIncome.isExactMatch, isTrue);
      expect(resultIncome.mappedCategory, 'Salary');
    });

    test('Strict type separation: Income rows only map to income categories', () {
      // "Groceries" is an expense category. When mapped with type: 'income', it must NOT exact-match expense Groceries
      final resultIncome = CategoryMapper.map('Groceries', type: 'income');
      expect(resultIncome.isExactMatch, isFalse);
      expect(resultIncome.mappedCategory, 'Groceries');

      // But when mapped with type: 'expense', it exact-matches Groceries
      final resultExpense = CategoryMapper.map('Groceries', type: 'expense');
      expect(resultExpense.isExactMatch, isTrue);
      expect(resultExpense.mappedCategory, 'Groceries');
    });

    test('Custom user categories are recognized for the matching type', () {
      final userExpenseCats = ['Pet Care', 'Gardening', 'Gym Membership'];
      final userIncomeCats = ['YouTube Ads', 'Consulting', 'Dividends'];

      // Expense with custom user category
      final petExpense = CategoryMapper.map('pet care', type: 'expense', userCategories: userExpenseCats);
      expect(petExpense.isExactMatch, isTrue);
      expect(petExpense.mappedCategory, 'Pet Care');

      // Income with custom user category
      final adsIncome = CategoryMapper.map('YOUTUBE ADS', type: 'income', userCategories: userIncomeCats);
      expect(adsIncome.isExactMatch, isTrue);
      expect(adsIncome.mappedCategory, 'YouTube Ads');

      // Cross-type custom user category is NOT matched
      final petIncome = CategoryMapper.map('pet care', type: 'income', userCategories: userIncomeCats);
      expect(petIncome.isExactMatch, isFalse);
    });

    test('Alias mapping respects type validity', () {
      // 'taxi' aliases to 'Transport' which is an expense category
      final taxiExpense = CategoryMapper.map('taxi', type: 'expense');
      expect(taxiExpense.isAliasMatch, isTrue);
      expect(taxiExpense.mappedCategory, 'Transport');

      // 'paycheck' aliases to 'Salary' which is an income category
      final paycheckIncome = CategoryMapper.map('paycheck', type: 'income');
      expect(paycheckIncome.isAliasMatch, isTrue);
      expect(paycheckIncome.mappedCategory, 'Salary');
    });

    test('Unmatched raw categories are preserved as custom category candidates', () {
      final result = CategoryMapper.map('Vintage Antiques & Curios', type: 'expense');
      expect(result.isExactMatch, isFalse);
      expect(result.isAliasMatch, isFalse);
      expect(result.mappedCategory, 'Vintage Antiques & Curios');

      // Unrelated categories (shopping, clothing, electronics) must stay unmatched
      for (final term in ['Shopping', 'clothing', 'electronics', 'Books', 'تسوق']) {
        final res = CategoryMapper.map(term, type: 'expense');
        expect(res.isExactMatch, isFalse, reason: '$term must not be exact match');
        expect(res.isAliasMatch, isFalse, reason: '$term must not be alias match');
        expect(res.mappedCategory, term);
      }
    });
  });

  group('Stage B2 Fix 2: Windows-1256 Full Reference & Sentence Decoding', () {
    test('Decodes all 128 high bytes (0x80-0xFF) identically to Python cp1256 reference table', () {
      final expectedCodePoints = [
        8364, 1662, 8218, 402, 8222, 8230, 8224, 8225, 710, 8240, 1657, 8249, 338, 1670, 1688, 1672,
        1711, 8216, 8217, 8220, 8221, 8226, 8211, 8212, 1705, 8482, 1681, 8250, 339, 8204, 8205, 1722,
        160, 1548, 162, 163, 164, 165, 166, 167, 168, 169, 1726, 171, 172, 173, 174, 175,
        176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 1563, 187, 188, 189, 190, 1567,
        1729, 1569, 1570, 1571, 1572, 1573, 1574, 1575, 1576, 1577, 1578, 1579, 1580, 1581, 1582, 1583,
        1584, 1585, 1586, 1587, 1588, 1589, 1590, 215, 1591, 1592, 1593, 1594, 1600, 1601, 1602, 1603,
        224, 1604, 226, 1605, 1606, 1607, 1608, 231, 232, 233, 234, 235, 1609, 1610, 238, 239,
        1611, 1612, 1613, 1614, 244, 1615, 1616, 247, 1617, 249, 1618, 251, 252, 8206, 8207, 1746
      ];

      final highBytes = List<int>.generate(128, (i) => 0x80 + i);
      final decodedString = CsvReader.decodeBytes(highBytes, encoding: CsvEncoding.windows1256);
      final actualCodePoints = decodedString.runes.toList();

      expect(actualCodePoints.length, 128);
      expect(actualCodePoints, equals(expectedCodePoints));
    });

    test('Decodes a real Arabic sentence in Windows-1256 correctly', () {
      const sentence = 'تم شراء قهوة ووجبة غداء';
      final encodedBytes = [
        202, 227, 32, 212, 209, 199, 193, 32, 222, 229, 230, 201, 32, 230, 230, 204, 200, 201, 32, 219, 207, 199, 193
      ];

      final decoded = CsvReader.decodeBytes(encodedBytes, encoding: CsvEncoding.windows1256);
      expect(decoded, sentence);
    });
  });

  group('Part 5B Transfers and Banking Aliases Handling', () {
    test('Transfer keywords are flagged as transfers and mapped to Transfer', () {
      final transferKeywords = [
        'transfer',
        'internal transfer',
        'wallet transfer',
        'account transfer',
        'تحويل',
        'अंतरण',
        'കൈമാറ്റം',
      ];

      for (final kw in transferKeywords) {
        final result = CategoryMapper.map(kw, type: 'expense');
        expect(result.isTransfer, isTrue, reason: '$kw must be flagged as transfer');
        expect(result.mappedCategory, 'Transfer');
      }
    });

    test('User custom category named "Transfer" is imported normally and NOT skipped', () {
      // User has custom category named 'Transfer'
      final resultExpense = CategoryMapper.map(
        'Transfer',
        type: 'expense',
        userCategories: ['Transfer', 'Bills'],
      );
      expect(resultExpense.isExactMatch, isTrue);
      expect(resultExpense.isTransfer, isFalse, reason: 'Custom category must NOT be skipped as transfer');
      expect(resultExpense.mappedCategory, 'Transfer');

      final resultIncome = CategoryMapper.map(
        'transfer',
        type: 'income',
        userCategories: ['Transfer', 'Salary'],
      );
      expect(resultIncome.isExactMatch, isTrue);
      expect(resultIncome.isTransfer, isFalse);
      expect(resultIncome.mappedCategory, 'Transfer');
    });

    test('Transfer keywords match CATEGORY column only, never note/description', () {
      const csvData = '''Date,Category,Amount,Note
22/11/2026,Rent,1500.00,Paid via IMPS transfer to landlord
22/11/2026,Transfer,500.00,Transfer to savings account''';

      final preview = CsvImportService.processString(csvData);

      // Total rows: 2
      expect(preview.totalRows, 2);

      // Row 1: Category "Rent", Note mentions "transfer" -> Must import normally (NOT skipped as transfer)
      final rentRow = preview.rows.firstWhere((r) => r.category == 'Rent');
      expect(rentRow.isTransfer, isFalse, reason: 'Rent category with transfer note must NOT be flagged as transfer');
      expect(rentRow.category, 'Rent');
      expect(rentRow.note, 'Paid via IMPS transfer to landlord');
      expect(rentRow.isValid, isTrue);

      // Row 2: Category "Transfer" -> Must be flagged as transfer and skipped
      final transferRow = preview.rows.firstWhere((r) => r.category == 'Transfer');
      expect(transferRow.isTransfer, isTrue, reason: 'Category "Transfer" must be flagged as transfer');
      expect(transferRow.category, 'Transfer');
      expect(transferRow.note, 'Transfer to savings account');

      // Check preview counts
      expect(preview.transfersSkippedCount, 1);
      expect(preview.transferRows.length, 1);
      expect(preview.transferRows.first.category, 'Transfer');

      // Ready count by default excludes transfers: only the Rent row is ready
      expect(preview.readyCount(includeTransfers: false), 1);
      expect(preview.readyRows(includeTransfers: false).first.category, 'Rent');

      // Including transfers allows importing both
      expect(preview.readyCount(includeTransfers: true), 2);
    });

    test('ATM withdrawals and card payments are NOT skipped as transfers', () {
      final bankingTerms = [
        'ATM withdrawal',
        'atm withdrawal',
        'card payment',
        'credit card bill payment',
        'cc payment',
        'POS purchase',
        'Online transaction',
      ];

      for (final term in bankingTerms) {
        final resExpense = CategoryMapper.map(term, type: 'expense');
        expect(resExpense.isTransfer, isFalse, reason: '$term must not be a transfer');
        expect(resExpense.mappedCategory, term);

        final resIncome = CategoryMapper.map(term, type: 'income');
        expect(resIncome.isTransfer, isFalse, reason: '$term must not be a transfer');
        expect(resIncome.mappedCategory, term);
      }
    });

    test('ImportPreviewData transfer rows, skipped counts, and toggle support', () {
      final rows = [
        ImportRow(
          rawRowIndex: 1,
          date: DateTime(2026, 11, 22),
          category: 'Food & Dining',
          amount: 50.0,
          type: 'expense',
          isDuplicate: false,
          isTransfer: false,
        ),
        ImportRow(
          rawRowIndex: 2,
          date: DateTime(2026, 11, 22),
          category: 'Transfer',
          amount: 200.0,
          type: 'expense',
          isDuplicate: false,
          isTransfer: true,
        ),
        ImportRow(
          rawRowIndex: 3,
          date: DateTime(2026, 11, 22),
          category: 'Transfer',
          amount: 300.0,
          type: 'income',
          isDuplicate: false,
          isTransfer: true,
        ),
        ImportRow(
          rawRowIndex: 4,
          date: DateTime(2026, 11, 22),
          category: 'Salary',
          amount: 1000.0,
          type: 'income',
          isDuplicate: true,
          isTransfer: false,
        ),
      ];

      final preview = ImportPreviewData(
        format: ImportFormat.generic,
        delimiter: ',',
        dateFormatPreference: DateFormatPreference.dayFirst,
        rows: rows,
      );

      expect(preview.transfersSkippedCount, 2);
      expect(preview.transferRows.length, 2);
      expect(preview.duplicateRowsCount, 1);

      // Default: exclude duplicates and exclude transfers -> 1 valid row (Food & Dining)
      expect(preview.readyCount(includeDuplicates: false, includeTransfers: false), 1);
      expect(preview.readyRows(includeDuplicates: false, includeTransfers: false).length, 1);

      // Toggle transfers on -> 1 + 2 = 3 ready rows
      expect(preview.readyCount(includeDuplicates: false, includeTransfers: true), 3);
      expect(preview.readyRows(includeDuplicates: false, includeTransfers: true).length, 3);

      // Toggle duplicates on -> 1 + 1 = 2 ready rows
      expect(preview.readyCount(includeDuplicates: true, includeTransfers: false), 2);

      // Both toggles on -> 1 + 2 + 1 = 4 ready rows
      expect(preview.readyCount(includeDuplicates: true, includeTransfers: true), 4);
      expect(preview.readyRows(includeDuplicates: true, includeTransfers: true).length, 4);
    });
  });
}
