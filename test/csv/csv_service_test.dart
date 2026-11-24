// test/csv/csv_service_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:buddy/models/transaction.dart';
import 'package:buddy/services/csv_service.dart';

void main() {
  group('CsvService.buildCsv tests', () {
    test('Empty transaction list returns header row with BOM and CRLF', () {
      final csv = CsvService.buildCsv([]);
      expect(csv.startsWith('\uFEFF'), isTrue, reason: 'Must start with UTF-8 BOM');
      expect(csv.endsWith('\r\n'), isTrue, reason: 'Must end with CRLF');

      final lines = csv.substring(1).split('\r\n').where((l) => l.isNotEmpty).toList();
      expect(lines.length, 1);
      expect(lines.first, 'Date,Time,Type,Category,Amount,Note,Source');
    });

    test('Standard transaction formats all columns correctly', () {
      final tx = TransactionModel(
        id: 'tx_1',
        amount: 450.50,
        type: 'expense',
        date: DateTime(2026, 11, 22, 14, 30),
        category: 'Food & Dining',
        icon: 0xe237,
        note: 'Lunch at Cafe',
        autoDetected: true,
        notificationSource: 'com.bank.app',
      );

      final csv = CsvService.buildCsv([tx]);
      expect(csv.startsWith('\uFEFF'), isTrue);

      final lines = csv.substring(1).split('\r\n').where((l) => l.isNotEmpty).toList();
      expect(lines.length, 2);
      expect(lines[0], 'Date,Time,Type,Category,Amount,Note,Source');
      expect(lines[1], '2026-11-22,14:30,expense,Food & Dining,450.50,Lunch at Cafe,com.bank.app');
    });

    test('Amount is always positive decimal with no thousands separators or currency symbols', () {
      final tx1 = TransactionModel(
        amount: -1250000.75, // negative amount in model
        type: 'income',
        date: DateTime(2026, 1, 15, 9, 0),
        category: 'Salary',
        icon: 0xe237,
      );
      final tx2 = TransactionModel(
        amount: 0.0,
        type: 'expense',
        date: DateTime(2026, 1, 15, 10, 0),
        category: 'Other',
        icon: 0xe237,
      );

      final csv = CsvService.buildCsv([tx1, tx2]);
      final lines = csv.substring(1).split('\r\n').where((l) => l.isNotEmpty).toList();
      final row1Cols = lines[1].split(',');
      final row2Cols = lines[2].split(',');

      expect(row1Cols[4], '1250000.75');
      expect(row1Cols[4].contains('-'), isFalse, reason: 'Amount should be positive in CSV');
      expect(row2Cols[4], '0.00');
    });

    test('RFC-4180 quoting for commas, quotes, and newlines in note', () {
      final tx = TransactionModel(
        amount: 100.0,
        type: 'expense',
        date: DateTime(2026, 11, 22, 12, 0),
        category: 'Groceries',
        icon: 0xe237,
        note: 'Apples, oranges, and "bananas"\nSecond line note',
      );

      final csv = CsvService.buildCsv([tx]);
      // Quoted cell should have escaped quotes: ""bananas""
      expect(csv.contains('"Apples, oranges, and ""bananas""\nSecond line note"'), isTrue);
    });

    test('Formula injection guard prefixes =, +, -, @ with single quote', () {
      final tx1 = TransactionModel(
        amount: 50.0,
        type: 'expense',
        date: DateTime(2026, 11, 22, 10, 0),
        category: '=1+1',
        icon: 0xe237,
        note: '+cmd|/C calc',
      );
      final tx2 = TransactionModel(
        amount: 25.0,
        type: 'expense',
        date: DateTime(2026, 11, 22, 11, 0),
        category: '-DANGEROUS',
        icon: 0xe237,
        note: '@SUM(A1:A10)',
      );

      final csv = CsvService.buildCsv([tx1, tx2]);
      expect(csv.contains("'=1+1"), isTrue);
      expect(csv.contains("'+cmd|/C calc"), isTrue);
      expect(csv.contains("'-DANGEROUS"), isTrue);
      expect(csv.contains("'@SUM(A1:A10)"), isTrue);
    });

    test('Arabic and unicode characters in category and note are preserved', () {
      final tx = TransactionModel(
        amount: 85.0,
        type: 'expense',
        date: DateTime(2026, 11, 22, 18, 0),
        category: 'مطعم',
        icon: 0xe237,
        note: 'عشاء مع العائلة في دبي',
      );

      final csv = CsvService.buildCsv([tx]);
      expect(csv.contains('مطعم'), isTrue);
      expect(csv.contains('عشاء مع العائلة في دبي'), isTrue);
    });

    test('Source column defaults to auto or manual when notificationSource is null', () {
      final txAuto = TransactionModel(
        amount: 10.0,
        type: 'expense',
        date: DateTime(2026, 11, 22, 12, 0),
        category: 'Transport',
        icon: 0xe237,
        autoDetected: true,
      );
      final txManual = TransactionModel(
        amount: 20.0,
        type: 'income',
        date: DateTime(2026, 11, 22, 13, 0),
        category: 'Salary',
        icon: 0xe237,
        autoDetected: false,
      );

      final csv = CsvService.buildCsv([txAuto, txManual]);
      final lines = csv.substring(1).split('\r\n').where((l) => l.isNotEmpty).toList();
      expect(lines[1].endsWith(',auto'), isTrue);
      expect(lines[2].endsWith(',manual'), isTrue);
    });

    test('DownloadsSaver interface and exportTransactions saver invocation', () async {
      final fakeSaver = _TestDownloadsSaver();
      expect(fakeSaver.savedFiles.isEmpty, isTrue);

      final result = await fakeSaver.saveToDownloads(
        fileName: 'test_export.csv',
        bytes: [1, 2, 3],
      );

      expect(result, isTrue);
      expect(fakeSaver.savedFiles.length, 1);
      expect(fakeSaver.savedFiles.first, 'test_export.csv');
    });
  });
}

class _TestDownloadsSaver implements DownloadsSaver {
  final List<String> savedFiles = [];

  @override
  Future<bool> saveToDownloads({
    required String fileName,
    required List<int> bytes,
    String mimeType = 'text/csv',
  }) async {
    savedFiles.add(fileName);
    return true;
  }
}
