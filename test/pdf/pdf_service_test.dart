// ignore_for_file: depend_on_referenced_packages, avoid_print
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:buddy/services/pdf_service.dart';
import 'package:buddy/l10n/app_localizations.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockPathProviderPlatform extends Fake
    with MockPlatformInterfaceMixin
    implements PathProviderPlatform {
  @override
  Future<String?> getApplicationDocumentsPath() async {
    final tempDir = Directory.systemTemp.createTempSync('pdf_unit_tests');
    return tempDir.path;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    PathProviderPlatform.instance = MockPathProviderPlatform();
    SharedPreferences.setMockInitialValues({'language_code': 'en'});
  });

  group('PdfService Comprehensive L10N Tests', () {
    final locales = ['en', 'ar', 'hi', 'ml'];

    test('1. Empty transaction list generates valid PDF across all 4 locales', () async {
      for (final code in locales) {
        final l10n = await AppLocalizations.delegate.load(Locale(code));
        final file = await PdfService.generateMultipleTransactionsPdf(
          transactions: [],
          title: 'Empty Statement ($code)',
          subtitle: 'No Transactions Logged',
          l10n: l10n,
        );
        expect(file.existsSync(), isTrue, reason: 'Failed for locale $code');
        expect(file.lengthSync(), greaterThan(1000), reason: 'PDF too small for $code');
      }
    });

    test('2. Single transaction receipt generates valid PDF across all 4 locales', () async {
      final txn = {
        'id': 'tx_receipt_test',
        'title': 'Test Transaction',
        'amount': 250.75,
        'type': 'expense',
        'category': 'Food & Dining',
        'date': DateTime(2026, 11, 23, 14, 30).toIso8601String(),
        'note': 'Executive Lunch Meeting',
      };

      for (final code in locales) {
        final l10n = await AppLocalizations.delegate.load(Locale(code));
        final file = await PdfService.generateSingleTransactionPdf(
          txn,
          l10n: l10n,
        );
        expect(file.existsSync(), isTrue, reason: 'Failed for locale $code');
        expect(file.lengthSync(), greaterThan(1000), reason: 'Receipt too small for $code');
      }
    });

    test('3. 500 transactions stress test: pagination, performance, and memory', () async {
      final now = DateTime(2026, 11, 23);
      final txns500 = List.generate(500, (i) {
        final isIncome = i % 4 == 0;
        return {
          'id': 'tx_stress_${i.toString().padLeft(4, '0')}',
          'title': isIncome ? 'Income Source $i' : 'Expense Item $i',
          'amount': 10.0 + (i * 3.5),
          'type': isIncome ? 'income' : 'expense',
          'category': isIncome ? 'Salary' : (i % 2 == 0 ? 'Food & Dining' : 'Groceries'),
          'date': now.subtract(Duration(hours: i * 3)).toIso8601String(),
          'note': 'Automated stress test row #$i with some standard note text',
        };
      });

      final stopwatch = Stopwatch()..start();
      final l10nEn = await AppLocalizations.delegate.load(const Locale('en'));
      final file500 = await PdfService.generateMultipleTransactionsPdf(
        transactions: txns500,
        title: '500 Transactions Financial Audit',
        subtitle: 'Comprehensive Multi-Page Stress Test',
        l10n: l10nEn,
      );
      stopwatch.stop();

      expect(file500.existsSync(), isTrue);
      expect(file500.lengthSync(), greaterThan(10000));
      // File size must remain reasonable (< 2 MB)
      expect(file500.lengthSync(), lessThan(2 * 1024 * 1024));
      print('500 txns PDF generated in ${stopwatch.elapsedMilliseconds} ms (${file500.lengthSync()} bytes)');
    });

    test('4. Mixed notes with Arabic, Devanagari, Malayalam, Latin, and special chars', () async {
      final complexTxns = [
        {
          'id': 'tx_mix_1',
          'title': 'Arabic & English Note',
          'amount': 120.00,
          'type': 'expense',
          'category': 'Food & Dining',
          'date': DateTime(2026, 11, 20).toIso8601String(),
          'note': 'غداء عمل مع الفريق at Starbucks Dubai Mall #42 (Total: \$32.50 / ₹2,700)',
        },
        {
          'id': 'tx_mix_2',
          'title': 'Hindi & English Note',
          'amount': 450.00,
          'type': 'expense',
          'category': 'Groceries',
          'date': DateTime(2026, 11, 21).toIso8601String(),
          'note': 'किराने का सामान & Fresh Vegetables from Reliance Smart (रसीद संख्या: #9872)',
        },
        {
          'id': 'tx_mix_3',
          'title': 'Malayalam & English Note',
          'amount': 850.00,
          'type': 'expense',
          'category': 'Transport',
          'date': DateTime(2026, 11, 22).toIso8601String(),
          'note': 'ഓഫീസ് യാത്ര & Airport Taxi transfer via Uber (Booking ref: #KL-07-AB)',
        },
        {
          'id': 'tx_mix_4',
          'title': 'Extreme length note',
          'amount': 1500.00,
          'type': 'income',
          'category': 'Freelance',
          'date': DateTime(2026, 11, 23).toIso8601String(),
          'note': 'A' * 350,
        },
      ];

      for (final code in locales) {
        final l10n = await AppLocalizations.delegate.load(Locale(code));
        final file = await PdfService.generateMultipleTransactionsPdf(
          transactions: complexTxns,
          title: 'Complex Scripts & Mixed Notes ($code)',
          subtitle: 'Multi-lingual User Data Robustness Check',
          l10n: l10n,
        );
        expect(file.existsSync(), isTrue);
        expect(file.lengthSync(), greaterThan(5000));
      }
    });

    test('5. Context-free lookup fallback works correctly', () async {
      SharedPreferences.setMockInitialValues({'language_code': 'ar'});
      final l10n = await PdfService.getL10nForTesting();
      expect(l10n.localeName, equals('ar'));
      expect(l10n.pdf_receipt_income, equals('إيصال دخل'));
    });

    test('6. Indic notes and custom categories rasterization with cache and size cap', () async {
      PdfService.clearIndicRasterCache();
      expect(PdfService.indicRasterCacheSize, 0);

      final indicTxn = {
        'id': 'tx_indic_test',
        'title': 'Indic Test',
        'amount': 500.0,
        'type': 'expense',
        'category': 'किराना सामान', // Custom category in Devanagari
        'date': DateTime(2026, 11, 23).toIso8601String(),
        'note': 'വീട്ടു സാധനങ്ങൾ വാങ്ങിയത്', // User note in Malayalam
      };

      final l10n = await AppLocalizations.delegate.load(const Locale('en'));
      final receiptFile = await PdfService.generateSingleTransactionPdf(
        indicTxn,
        l10n: l10n,
      );

      expect(receiptFile.existsSync(), isTrue);
      // Both category and note were Indic -> cached in raster cache
      expect(PdfService.indicRasterCacheSize, greaterThanOrEqualTo(2));

      // Statement with multiple Indic transactions
      final statementFile = await PdfService.generateMultipleTransactionsPdf(
        transactions: [indicTxn],
        title: 'Indic Statement',
        l10n: l10n,
      );
      expect(statementFile.existsSync(), isTrue);
      expect(PdfService.indicRasterCacheSize, greaterThanOrEqualTo(2));

      // Verify size cap: cache clears when exceeding max entries
      for (int i = 0; i < 160; i++) {
        await PdfService.rasterizeIndicTextForTesting('श्रेणी नंबर $i');
      }

      // Must be capped and not exceed 150
      expect(PdfService.indicRasterCacheSize, lessThanOrEqualTo(150));
    });

    test('7. Multi-script rasterization across Bengali, Tamil, Telugu, Chinese, Japanese, Korean, Thai, Urdu', () async {
      PdfService.clearIndicRasterCache();
      final l10n = await AppLocalizations.delegate.load(const Locale('en'));

      final multiScriptTxns = [
        {
          'id': 'tx_bn_01',
          'title': 'Bengali Test',
          'amount': 450.0,
          'type': 'expense',
          'category': 'মুদি বাজার', // Bengali
          'date': DateTime(2026, 11, 20).toIso8601String(),
          'note': 'অনলাইন কেনাকাটা সম্পন্ন হয়েছে',
        },
        {
          'id': 'tx_ta_01',
          'title': 'Tamil Test',
          'amount': 320.0,
          'type': 'expense',
          'category': 'மளிகை பொருட்கள்', // Tamil
          'date': DateTime(2026, 11, 21).toIso8601String(),
          'note': 'வாராந்திர வீட்டு மளிகை வாங்கியது',
        },
        {
          'id': 'tx_te_01',
          'title': 'Telugu Test',
          'amount': 890.0,
          'type': 'expense',
          'category': 'కిరాణా సామాన్లు', // Telugu
          'date': DateTime(2026, 11, 22).toIso8601String(),
          'note': 'నెలాఖరు ఇంటి ఖర్చులు',
        },
        {
          'id': 'tx_zh_01',
          'title': 'Chinese Test',
          'amount': 1250.0,
          'type': 'expense',
          'category': '超市日用', // Chinese
          'date': DateTime(2026, 11, 23).toIso8601String(),
          'note': '周日全家超市日常采购账单',
        },
        {
          'id': 'tx_ja_01',
          'title': 'Japanese Test',
          'amount': 2100.0,
          'type': 'expense',
          'category': '日用品・雑貨', // Japanese
          'date': DateTime(2026, 11, 24).toIso8601String(),
          'note': 'スーパーマーケットでの週次買い出し',
        },
        {
          'id': 'tx_ko_01',
          'title': 'Korean Test',
          'amount': 35000.0,
          'type': 'expense',
          'category': '식료품 및 마트', // Korean
          'date': DateTime(2026, 11, 25).toIso8601String(),
          'note': '주간 가족 장보기 및 생필품 구매',
        },
        {
          'id': 'tx_th_01',
          'title': 'Thai Test',
          'amount': 750.0,
          'type': 'expense',
          'category': 'ของใช้ในบ้าน', // Thai
          'date': DateTime(2026, 11, 26).toIso8601String(),
          'note': 'ซื้อของใช้ในบ้านและอาหารประจำสัปดาห์',
        },
        {
          'id': 'tx_ur_01',
          'title': 'Urdu Test',
          'amount': 1500.0,
          'type': 'expense',
          'category': 'گھریلو راشن', // Urdu
          'date': DateTime(2026, 11, 27).toIso8601String(),
          'note': 'ہفتہ وار گھریلو سودا سلف کی خریداری',
        },
      ];

      for (final txn in multiScriptTxns) {
        final receipt = await PdfService.generateSingleTransactionPdf(txn, l10n: l10n);
        expect(receipt.existsSync(), isTrue, reason: 'Failed receipt for ${txn['id']}');
        expect(receipt.lengthSync(), greaterThan(1000));
        expect(receipt.lengthSync(), lessThan(700000), reason: 'Receipt size exceeded 700KB for ${txn['id']}');
      }

      // Generate full multi-script ledger
      final statement = await PdfService.generateMultipleTransactionsPdf(
        transactions: multiScriptTxns,
        title: 'Multi-Script Global Statement',
        l10n: l10n,
      );
      expect(statement.existsSync(), isTrue);
      expect(statement.lengthSync(), greaterThan(5000));
      expect(statement.lengthSync(), lessThan(800000), reason: 'Statement size exceeded 800KB');

      // Cache should contain rasterized images for all categories and notes
      expect(PdfService.indicRasterCacheSize, greaterThanOrEqualTo(multiScriptTxns.length));
    });
  });
}
