// ignore_for_file: depend_on_referenced_packages, avoid_print
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:buddy/services/pdf_service.dart';
import 'package:buddy/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockPathProviderPlatform extends Fake
    with MockPlatformInterfaceMixin
    implements PathProviderPlatform {
  @override
  Future<String?> getApplicationDocumentsPath() async {
    final dir = Directory('docs/agent/pdf_samples');
    if (!dir.existsSync()) {
      dir.createSync(recursive: true);
    }
    return dir.path;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    PathProviderPlatform.instance = MockPathProviderPlatform();
  });

  test('Generate Sample PDFs for en, ar, hi, ml', () async {
    final sampleDir = Directory('docs/agent/pdf_samples');
    if (!sampleDir.existsSync()) {
      sampleDir.createSync(recursive: true);
    }

    // 1. English Statement & Receipt
    final l10nEn = await AppLocalizations.delegate.load(const Locale('en'));
    final txnsEn = [
      {
        'id': 'tx_en_001',
        'title': 'Salary Credit',
        'amount': 5500.00,
        'type': 'income',
        'category': 'Salary',
        'date': DateTime(2026, 11, 1).toIso8601String(),
        'note': 'Monthly salary deposit from Tech Corp',
      },
      {
        'id': 'tx_en_002',
        'title': 'Whole Foods Market',
        'amount': 185.40,
        'type': 'expense',
        'category': 'Groceries',
        'date': DateTime(2026, 11, 5).toIso8601String(),
        'note': 'Weekly family groceries and fresh produce',
      },
      {
        'id': 'tx_en_003',
        'title': 'Team Lunch',
        'amount': 65.00,
        'type': 'expense',
        'category': 'Food & Dining',
        'date': DateTime(2026, 11, 12).toIso8601String(),
        'note': 'Quarterly team lunch with engineering team',
      },
      {
        'id': 'tx_en_004',
        'title': 'Netflix Subscription',
        'amount': 19.99,
        'type': 'expense',
        'category': 'Subscriptions',
        'date': DateTime(2026, 11, 15).toIso8601String(),
        'note': 'Monthly 4K streaming plan',
      },
      {
        'id': 'tx_en_005',
        'title': 'Freelance Project',
        'amount': 1200.00,
        'type': 'income',
        'category': 'Freelance',
        'date': DateTime(2026, 11, 20).toIso8601String(),
        'note': 'Mobile UI design consultation',
      },
    ];

    final fileEn = await PdfService.generateMultipleTransactionsPdf(
      transactions: txnsEn,
      title: 'November 2026 Financial Statement',
      subtitle: 'Executive Summary & Ledger',
      l10n: l10nEn,
    );
    final targetFileEn = File('${sampleDir.path}/sample_statement_en.pdf');
    await fileEn.copy(targetFileEn.path);
    print('Saved ${targetFileEn.path} (${targetFileEn.lengthSync()} bytes)');

    final receiptEn = await PdfService.generateSingleTransactionPdf(txnsEn[2], l10n: l10nEn);
    final targetReceiptEn = File('${sampleDir.path}/sample_receipt_en.pdf');
    await receiptEn.copy(targetReceiptEn.path);
    print('Saved ${targetReceiptEn.path} (${targetReceiptEn.lengthSync()} bytes)');

    // 2. Arabic Statement & Receipt (with Arabic user data and notes)
    final l10nAr = await AppLocalizations.delegate.load(const Locale('ar'));
    final txnsAr = [
      {
        'id': 'tx_ar_001',
        'title': 'إيداع الراتب',
        'amount': 15000.00,
        'type': 'income',
        'category': 'Salary',
        'date': DateTime(2026, 11, 1).toIso8601String(),
        'note': 'إيداع الراتب الشهري من شركة التقنية',
      },
      {
        'id': 'tx_ar_002',
        'title': 'سوبرماركت كارفور',
        'amount': 450.75,
        'type': 'expense',
        'category': 'Groceries',
        'date': DateTime(2026, 11, 6).toIso8601String(),
        'note': 'مشتريات البقالة الأسبوعية والخضار الطازجة',
      },
      {
        'id': 'tx_ar_003',
        'title': 'غداء عمل',
        'amount': 220.00,
        'type': 'expense',
        'category': 'Food & Dining',
        'date': DateTime(2026, 11, 14).toIso8601String(),
        'note': 'وجبة غداء عمل مع الفريق في مطعم الضيافة',
      },
      {
        'id': 'tx_ar_004',
        'title': 'فاتورة الكهرباء والماء',
        'amount': 380.00,
        'type': 'expense',
        'category': 'Bills & Utilities',
        'date': DateTime(2026, 11, 18).toIso8601String(),
        'note': 'سداد فاتورة المرافق الشهرية',
      },
    ];

    final fileAr = await PdfService.generateMultipleTransactionsPdf(
      transactions: txnsAr,
      title: 'Executive Financial Statement',
      subtitle: 'November 2026 - Official Report',
      l10n: l10nAr,
    );
    final targetFileAr = File('${sampleDir.path}/sample_statement_ar.pdf');
    await fileAr.copy(targetFileAr.path);
    print('Saved ${targetFileAr.path} (${targetFileAr.lengthSync()} bytes)');

    final receiptAr = await PdfService.generateSingleTransactionPdf(txnsAr[2], l10n: l10nAr);
    final targetReceiptAr = File('${sampleDir.path}/sample_receipt_ar.pdf');
    await receiptAr.copy(targetReceiptAr.path);
    print('Saved ${targetReceiptAr.path} (${targetReceiptAr.lengthSync()} bytes)');

    // 3. Hindi Statement & Receipt (with Devanagari user data and notes)
    final l10nHi = await AppLocalizations.delegate.load(const Locale('hi'));
    final txnsHi = [
      {
        'id': 'tx_hi_001',
        'title': 'वेतन जमा',
        'amount': 85000.00,
        'type': 'income',
        'category': 'Salary',
        'date': DateTime(2026, 11, 1).toIso8601String(),
        'note': 'कंपनी से मासिक वेतन क्रेडिट',
      },
      {
        'id': 'tx_hi_002',
        'title': 'रिलायंस फ्रेश किराना',
        'amount': 3450.00,
        'type': 'expense',
        'category': 'Groceries',
        'date': DateTime(2026, 11, 7).toIso8601String(),
        'note': 'महीने का राशन और सब्जियां',
      },
      {
        'id': 'tx_hi_003',
        'title': 'टीम लंच पार्टी',
        'amount': 1850.00,
        'type': 'expense',
        'category': 'Food & Dining',
        'date': DateTime(2026, 11, 13).toIso8601String(),
        'note': 'सहकर्मियों के साथ दोपहर का भोजन',
      },
      {
        'id': 'tx_hi_004',
        'title': 'बिजली बिल भुगतान',
        'amount': 2200.00,
        'type': 'expense',
        'category': 'Bills & Utilities',
        'date': DateTime(2026, 11, 19).toIso8601String(),
        'note': 'ऑनलाइन बिजली बिल का भुगतान किया',
      },
    ];

    final fileHi = await PdfService.generateMultipleTransactionsPdf(
      transactions: txnsHi,
      title: 'Executive Financial Statement',
      subtitle: 'November 2026 - Official Report',
      l10n: l10nHi,
    );
    final targetFileHi = File('${sampleDir.path}/sample_statement_hi.pdf');
    await fileHi.copy(targetFileHi.path);
    print('Saved ${targetFileHi.path} (${targetFileHi.lengthSync()} bytes)');

    final receiptHi = await PdfService.generateSingleTransactionPdf(txnsHi[2], l10n: l10nHi);
    final targetReceiptHi = File('${sampleDir.path}/sample_receipt_hi.pdf');
    await receiptHi.copy(targetReceiptHi.path);
    print('Saved ${targetReceiptHi.path} (${targetReceiptHi.lengthSync()} bytes)');

    // 4. Malayalam Statement & Receipt (with Malayalam user data and notes)
    final l10nMl = await AppLocalizations.delegate.load(const Locale('ml'));
    final txnsMl = [
      {
        'id': 'tx_ml_001',
        'title': 'ശമ്പളം ലഭിച്ചു',
        'amount': 75000.00,
        'type': 'income',
        'category': 'Salary',
        'date': DateTime(2026, 11, 1).toIso8601String(),
        'note': 'പ്രതിമാസ ശമ്പള തുക അക്കൗണ്ടിൽ എത്തി',
      },
      {
        'id': 'tx_ml_002',
        'title': 'പലചരക്ക് സാധനങ്ങൾ',
        'amount': 2850.00,
        'type': 'expense',
        'category': 'Groceries',
        'date': DateTime(2026, 11, 8).toIso8601String(),
        'note': 'വീട്ടിലേക്കുള്ള പച്ചക്കറികളും പലചരക്കും',
      },
      {
        'id': 'tx_ml_003',
        'title': 'ടീം ഉച്ചഭക്ഷണം',
        'amount': 1450.00,
        'type': 'expense',
        'category': 'Food & Dining',
        'date': DateTime(2026, 11, 15).toIso8601String(),
        'note': 'സുഹൃത്തുക്കളോടൊപ്പം റെസ്റ്റോറന്റിൽ ഭക്ഷണം',
      },
      {
        'id': 'tx_ml_004',
        'title': 'വൈദ്യുതി ബിൽ',
        'amount': 1950.00,
        'type': 'expense',
        'category': 'Bills & Utilities',
        'date': DateTime(2026, 11, 21).toIso8601String(),
        'note': 'കെഎസ്ഇബി വൈദ്യുതി ബിൽ അടച്ചു',
      },
    ];

    final fileMl = await PdfService.generateMultipleTransactionsPdf(
      transactions: txnsMl,
      title: 'Executive Financial Statement',
      subtitle: 'November 2026 - Official Report',
      l10n: l10nMl,
    );
    final targetFileMl = File('${sampleDir.path}/sample_statement_ml.pdf');
    await fileMl.copy(targetFileMl.path);
    print('Saved ${targetFileMl.path} (${targetFileMl.lengthSync()} bytes)');

    final receiptMl = await PdfService.generateSingleTransactionPdf(txnsMl[2], l10n: l10nMl);
    final targetReceiptMl = File('${sampleDir.path}/sample_receipt_ml.pdf');
    await receiptMl.copy(targetReceiptMl.path);
    print('Saved ${targetReceiptMl.path} (${targetReceiptMl.lengthSync()} bytes)');

    expect(targetFileEn.existsSync(), isTrue);
    expect(targetFileAr.existsSync(), isTrue);
    expect(targetFileHi.existsSync(), isTrue);
    expect(targetFileMl.existsSync(), isTrue);
    expect(targetReceiptEn.existsSync(), isTrue);
    expect(targetReceiptAr.existsSync(), isTrue);
    expect(targetReceiptHi.existsSync(), isTrue);
    expect(targetReceiptMl.existsSync(), isTrue);

    // 5. Additional script sample PDFs (bn, ta, te, zh, ja, ko, th, ur)
    final scriptSamples = [
      {
        'code': 'bn',
        'title': 'বেতন এবং বাজার খরচ',
        'note': 'বাংলা ফন্টে তৈরি নোট এবং বিবরণী',
        'category': 'কেনাকাটা',
      },
      {
        'code': 'ta',
        'title': 'மாத சம்பளம் மற்றும் பலசரக்கு',
        'note': 'தமிழ் உரை மற்றும் குறிப்பு',
        'category': 'மளிகை',
      },
      {
        'code': 'te',
        'title': 'నెలవారీ జీతం మరియు ఖర్చులు',
        'note': 'తెలుగు నోట్ మరియు వివరణ',
        'category': 'కిరాణా',
      },
      {
        'code': 'zh',
        'title': '月度工资与购物支出',
        'note': '中文备注说明与详细账单',
        'category': '日常餐饮',
      },
      {
        'code': 'ja',
        'title': '給与振込と食料品の買い物',
        'note': '日本語のメモと財務レポート',
        'category': '食費・外食',
      },
      {
        'code': 'ko',
        'title': '월급 입금 및 장보기 지출',
        'note': '한국어 메모와 거래 내역',
        'category': '식비',
      },
      {
        'code': 'ur',
        'title': 'ماہانہ تنخواہ اور گھریلو اخراجات',
        'note': 'اردو متن اور لین دین کی تفصیلات',
        'category': 'کھانا پینا',
      },
    ];

    for (final sample in scriptSamples) {
      final code = sample['code']!;
      final l10n = await AppLocalizations.delegate.load(Locale(code));
      final txns = [
        {
          'id': 'tx_${code}_001',
          'title': sample['title']!,
          'amount': 3500.00,
          'type': 'income',
          'category': sample['category']!,
          'date': DateTime(2026, 11, 1).toIso8601String(),
          'note': sample['note']!,
        },
        {
          'id': 'tx_${code}_002',
          'title': sample['title']!,
          'amount': 120.50,
          'type': 'expense',
          'category': sample['category']!,
          'date': DateTime(2026, 11, 5).toIso8601String(),
          'note': sample['note']!,
        },
      ];

      final file = await PdfService.generateMultipleTransactionsPdf(
        transactions: txns,
        title: 'Statement $code',
        subtitle: 'Multi-Script Ledger',
        l10n: l10n,
      );
      final target = File('${sampleDir.path}/sample_statement_$code.pdf');
      await file.copy(target.path);
      print('Saved ${target.path} (${target.lengthSync()} bytes)');
      expect(target.existsSync(), isTrue);
      expect(target.lengthSync(), lessThan(800000));
    }
  });
}
