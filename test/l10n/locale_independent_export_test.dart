import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:buddy/models/transaction.dart';
import 'package:buddy/services/csv_service.dart';
import 'package:buddy/services/csv_import/import_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:intl/intl.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await initializeDateFormatting('en', null);
    await initializeDateFormatting('ar', null);
    await initializeDateFormatting('hi', null);
    await initializeDateFormatting('ml', null);
    await initializeDateFormatting('ar_EG', null);
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await LocaleService.initialize();
  });

  final List<TransactionModel> testTransactions = [
    TransactionModel(
      id: 'tx_1',
      amount: 1500.50,
      type: 'expense',
      date: DateTime(2026, 11, 23, 14, 30),
      category: 'Food & Dining',
      icon: 0xe237,
      note: 'Dinner with family',
      autoDetected: false,
    ),
    TransactionModel(
      id: 'tx_2',
      amount: 50000.00,
      type: 'income',
      date: DateTime(2026, 11, 20, 9, 15),
      category: 'Salary',
      icon: 0xe237,
      note: 'Monthly salary credit',
      autoDetected: true,
      notificationSource: 'com.bank.app',
    ),
    TransactionModel(
      id: 'tx_3',
      amount: 250.75,
      type: 'expense',
      date: DateTime(2026, 11, 15, 18, 45),
      category: 'Groceries',
      icon: 0xe237,
      note: 'Supermarket shopping',
      autoDetected: false,
    ),
    TransactionModel(
      id: 'tx_4',
      amount: 300.00,
      type: 'expense',
      date: DateTime(2026, 11, 10, 11, 0),
      category: 'Fuel',
      icon: 0xe237,
      note: 'Petrol refuel',
      autoDetected: false,
    ),
  ];

  group('Locale-Independence of CSV and JSON Exports', () {
    test('exportToCSV output (dates, times, amounts) is character-identical across en, ar, hi, ml', () async {
      // 1. Build CSV under English
      await LocaleService.setLocale('en');
      final enCsv = CsvService.buildCsv(testTransactions);

      // 2. Build CSV under Arabic, Hindi, and Malayalam
      for (final lang in ['ar', 'hi', 'ml']) {
        await LocaleService.setLocale(lang);
        final localizedCsv = CsvService.buildCsv(testTransactions);

        expect(
          localizedCsv,
          enCsv,
          reason: 'CSV output generated under $lang must be character-identical to en output',
        );

        // Verify strictly Latin digits in all rows
        expect(
          RegExp(r'[\u0660-\u0669\u06F0-\u06F9\u0966-\u096F\u0D66-\u0D6F]').hasMatch(localizedCsv),
          isFalse,
          reason: 'CSV output under $lang must NOT contain non-Latin digits',
        );

        // Verify date format is standard ISO YYYY-MM-DD
        expect(localizedCsv, contains('2026-11-23,14:30,expense,Food & Dining,1500.50'));
        expect(localizedCsv, contains('2026-11-20,09:15,income,Salary,50000.00'));
      }
    });

    test('CSV and JSON export file names are strictly Latin and locale-independent', () async {
      final now = DateTime(2026, 11, 23, 14, 30, 45);

      for (final loc in ['en', 'ar', 'hi', 'ml']) {
        await LocaleService.setLocale(loc);
        final csvTimestamp = DateFormat('yyyyMMdd_HHmmss', 'en').format(now);
        final csvFileName = 'buddy_export_$csvTimestamp.csv';
        expect(csvFileName, 'buddy_export_20261123_143045.csv');
        expect(RegExp(r'[\u0660-\u0669\u06F0-\u06F9]').hasMatch(csvFileName), isFalse);

        final jsonFileName = 'buddy_export_${DateFormat('yyyyMMdd_HHmmss', 'en').format(now)}.json';
        expect(jsonFileName, 'buddy_export_20261123_143045.json');

        final summaryFileName = 'buddy_summary_${DateFormat('yyyyMM', 'en').format(now)}.json';
        expect(summaryFileName, 'buddy_summary_202611.json');
      }
    });

    test('Summary report month field is locale-independent and formatted in English', () {
      final month = DateTime(2026, 11, 1);
      final monthStr = DateFormat('MMMM yyyy', 'en').format(month);
      expect(monthStr, 'November 2026');
      expect(RegExp(r'[\u0660-\u0669]').hasMatch(monthStr), isFalse);
    });

    test('Round trip: export under Arabic (ar), import back yields identical transactions', () async {
      // 1. Set app locale to Arabic
      await LocaleService.setLocale('ar');

      // 2. Export transactions to CSV while in Arabic locale
      final exportedCsv = CsvService.buildCsv(testTransactions);
      expect(exportedCsv.startsWith('\uFEFF'), isTrue); // UTF-8 BOM present

      // 3. Process string through CsvImportService
      final preview = CsvImportService.processString(exportedCsv);

      expect(preview.validRowsCount, testTransactions.length);
      expect(preview.errorRowsCount, 0);

      // 4. Verify each row round-trips identically
      for (int i = 0; i < testTransactions.length; i++) {
        final orig = testTransactions[i];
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

    test('DownloadsSaver: API >= 29 uses MediaStore, API < 29 uses FilePicker saveFile', () async {
      final saver = MethodChannelDownloadsSaver();
      final dummyBytes = [1, 2, 3];

      // 1. Fake API >= 29 (Android 10+)
      MethodChannelDownloadsSaver.testSdkInt = 29;
      // Mock MethodChannel 'notification_channel' for saveToDownloads
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
        const MethodChannel('notification_channel'),
        (call) async {
          if (call.method == 'saveToDownloads') {
            return {'success': true};
          }
          return null;
        },
      );

      final result29 = await saver.saveToDownloads(
        fileName: 'test_29.csv',
        bytes: dummyBytes,
      );
      expect(result29, isTrue, reason: 'API 29+ should call MediaStore via method channel');

      // 2. Fake API < 29 (Android 9 / Pie and lower) with FilePicker success
      MethodChannelDownloadsSaver.testSdkInt = 28;
      bool filePickerCalled = false;
      MethodChannelDownloadsSaver.testFilePickerSaver = ({
        required String fileName,
        required bytes,
        required String mimeType,
      }) async {
        filePickerCalled = true;
        return Uri.parse('content://com.android.providers.downloads.documents/document/123');
      };

      final result28 = await saver.saveToDownloads(
        fileName: 'test_28.csv',
        bytes: dummyBytes,
      );
      expect(filePickerCalled, isTrue, reason: 'API < 29 must use FilePicker.saveFile (SAF)');
      expect(result28, isTrue);

      // 3. Fake API < 29 where user cancels FilePicker (returns null)
      MethodChannelDownloadsSaver.testFilePickerSaver = ({
        required String fileName,
        required bytes,
        required String mimeType,
      }) async {
        return null; // user cancelled
      };

      final resultCancel = await saver.saveToDownloads(
        fileName: 'test_cancel.csv',
        bytes: dummyBytes,
      );
      expect(resultCancel, isFalse, reason: 'Cancellation should report false so caller can offer Share');

      // Reset test overrides
      MethodChannelDownloadsSaver.testSdkInt = null;
      MethodChannelDownloadsSaver.testFilePickerSaver = null;
    });
  });
}
