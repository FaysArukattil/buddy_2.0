import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:buddy/utils/app_date_format.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/l10n/app_localizations_ar.dart';
import 'package:buddy/l10n/app_localizations_en.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await initializeDateFormatting('en', null);
    await initializeDateFormatting('ar', null);
    await initializeDateFormatting('hi', null);
    await initializeDateFormatting('ml', null);
    await initializeDateFormatting('ar_EG', null);
    await initializeDateFormatting('ar_SA', null);
  });

  group('AppDateFormat.toLatinDigits', () {
    test('converts Arabic-Indic digits (٠-٩) to Latin (0-9)', () {
      expect(AppDateFormat.toLatinDigits('٠١٢٣٤٥٦٧٨٩'), '0123456789');
      expect(
        AppDateFormat.toLatinDigits('التاريخ: ٢٣ نوفمبر ٢٠٢٦'),
        'التاريخ: 23 نوفمبر 2026',
      );
    });

    test('converts Eastern Arabic-Indic digits (۰-۹) to Latin (0-9)', () {
      expect(AppDateFormat.toLatinDigits('۰۱۲۳۴۵۶۷۸۹'), '0123456789');
      expect(
        AppDateFormat.toLatinDigits('مجموع: ۱۲۵۰'),
        'مجموع: 1250',
      );
    });

    test('converts Devanagari digits (०-९) to Latin (0-9)', () {
      expect(AppDateFormat.toLatinDigits('०१२३४५६७८९'), '0123456789');
      expect(
        AppDateFormat.toLatinDigits('कुल: १२५० रुपये'),
        'कुल: 1250 रुपये',
      );
    });

    test('converts Malayalam digits (൦-൯) to Latin (0-9)', () {
      expect(AppDateFormat.toLatinDigits('൦൧൨൩൪൫൬൭൮൯'), '0123456789');
      expect(
        AppDateFormat.toLatinDigits('ആകെ: ൧൨൫൦'),
        'ആകെ: 1250',
      );
    });

    test('preserves ASCII Latin digits and non-digit characters', () {
      expect(AppDateFormat.toLatinDigits('ABC 12345 !@#'), 'ABC 12345 !@#');
      expect(AppDateFormat.toLatinDigits(''), '');
    });
  });

  group('Localized Date & Time Formatting (Latin Digits Policy)', () {
    final testDate = DateTime(2026, 11, 23, 14, 30); // Monday, Nov 23, 2026 2:30 PM

    for (final lang in ['en', 'ar', 'hi', 'ml']) {
      test('formatDate ($lang) keeps digits strictly Latin [0-9]', () {
        final formatted = AppDateFormat.formatDate(testDate, locale: lang);
        final digitsOnly = formatted.replaceAll(RegExp(r'[^\d]'), '');
        expect(digitsOnly, contains('23'));
        expect(digitsOnly, contains('2026'));
        // Assert no Arabic-Indic or Eastern digits
        expect(RegExp(r'[\u0660-\u0669\u06F0-\u06F9\u0966-\u096F\u0D66-\u0D6F]').hasMatch(formatted), isFalse);
      });

      test('formatTime ($lang) keeps digits strictly Latin [0-9]', () {
        final formatted = AppDateFormat.formatTime(testDate, locale: lang);
        final digitsOnly = formatted.replaceAll(RegExp(r'[^\d]'), '');
        expect(digitsOnly, contains('0230'));
        expect(RegExp(r'[\u0660-\u0669\u06F0-\u06F9\u0966-\u096F\u0D66-\u0D6F]').hasMatch(formatted), isFalse);
      });

      test('formatMonthYear ($lang) keeps digits strictly Latin [0-9]', () {
        final formatted = AppDateFormat.formatMonthYear(testDate, locale: lang);
        expect(formatted, contains('2026'));
        expect(RegExp(r'[\u0660-\u0669\u06F0-\u06F9\u0966-\u096F\u0D66-\u0D6F]').hasMatch(formatted), isFalse);
      });
    }

    test('weekday names follow the active UI language', () {
      expect(AppDateFormat.formatDayOfWeek(testDate, locale: 'en'), 'Monday');
      expect(AppDateFormat.formatDayOfWeek(testDate, locale: 'ar'), 'الاثنين');
      expect(AppDateFormat.formatDayOfWeek(testDate, locale: 'hi'), 'सोमवार');
      expect(AppDateFormat.formatDayOfWeek(testDate, locale: 'ml'), 'തിങ്കളാഴ്‌ച');
    });

    test('regional Arabic (ar_EG) with Arabic-Indic numerals is converted to Latin', () {
      // In ar_EG, DateFormat defaults to Eastern Arabic digits: '٢٣ نوفمبر ٢٠٢٦'
      final rawArEg = DateFormat.yMMMd('ar_EG').format(testDate);
      expect(rawArEg, contains('٢٣')); // confirms raw intl produces Indic numerals
      final latinized = AppDateFormat.toLatinDigits(rawArEg);
      expect(latinized, contains('23'));
      expect(latinized, contains('2026'));
      expect(RegExp(r'[\u0660-\u0669]').hasMatch(latinized), isFalse);
    });
  });

  group('CurrencyService Formatting Policy', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('formatFull and formatCompact use strictly Latin digits [0-9]', () {
      const amount = 1234567.89;
      final full = CurrencyService.formatFull(amount);
      final compact = CurrencyService.formatCompact(amount);

      // Verify no non-Latin digits in any output
      expect(RegExp(r'[\u0660-\u0669\u06F0-\u06F9\u0966-\u096F\u0D66-\u0D6F]').hasMatch(full), isFalse);
      expect(RegExp(r'[\u0660-\u0669\u06F0-\u06F9\u0966-\u096F\u0D66-\u0D6F]').hasMatch(compact), isFalse);

      // Assert English output format is exactly preserved
      expect(full, contains('12,34,568')); // Default INR Indian numbering (rounds 1234567.89 to 1234568)
    });

    test('formatSigned uses strictly Latin digits [0-9]', () {
      final signedExpense = CurrencyService.formatSigned(500, isIncome: false);
      final signedIncome = CurrencyService.formatSigned(500, isIncome: true);

      expect(signedExpense, startsWith('-'));
      expect(signedIncome, startsWith('+'));
      expect(signedExpense, contains('500'));
      expect(signedIncome, contains('500'));
      expect(RegExp(r'[\u0660-\u0669\u06F0-\u06F9\u0966-\u096F\u0D66-\u0D6F]').hasMatch(signedExpense), isFalse);
      expect(RegExp(r'[\u0660-\u0669\u06F0-\u06F9\u0966-\u096F\u0D66-\u0D6F]').hasMatch(signedIncome), isFalse);
    });
  });

  group('ICU Plural & Numeric ARB Messages in Arabic', () {
    final l10nAr = AppLocalizationsAr();
    final l10nEn = AppLocalizationsEn();

    test('stats_category_count formats counts with Latin digits', () {
      final arOutput1 = l10nAr.stats_category_count(1);
      final arOutput5 = l10nAr.stats_category_count(5);
      final arOutput1000 = l10nAr.stats_category_count(1000);

      expect(arOutput1, 'فئة واحدة');
      expect(arOutput5, contains('5'));
      expect(arOutput1000, contains('1'));
      expect(RegExp(r'[\u0660-\u0669\u06F0-\u06F9]').hasMatch(arOutput5), isFalse);
      expect(RegExp(r'[\u0660-\u0669\u06F0-\u06F9]').hasMatch(arOutput1000), isFalse);
    });

    test('csv_import_writes_count formats count with Latin digits', () {
      final arOutput = l10nAr.csv_import_writes_count(450);
      expect(arOutput, contains('450'));
      expect(RegExp(r'[\u0660-\u0669\u06F0-\u06F9]').hasMatch(arOutput), isFalse);
    });

    test('csv_import_button formats plural counts with Latin digits', () {
      final arOutputFew = l10nAr.csv_import_button(4);
      final arOutputMany = l10nAr.csv_import_button(25);
      final arOutputOther = l10nAr.csv_import_button(100);

      expect(arOutputFew, contains('4'));
      expect(arOutputMany, contains('25'));
      expect(arOutputOther, contains('100'));
      expect(RegExp(r'[\u0660-\u0669\u06F0-\u06F9]').hasMatch(arOutputFew), isFalse);
      expect(RegExp(r'[\u0660-\u0669\u06F0-\u06F9]').hasMatch(arOutputMany), isFalse);
      expect(RegExp(r'[\u0660-\u0669\u06F0-\u06F9]').hasMatch(arOutputOther), isFalse);
    });

    test('English plural outputs match expectations', () {
      expect(l10nEn.stats_category_count(1), '1 category');
      expect(l10nEn.stats_category_count(5), '5 categories');
      expect(l10nEn.csv_import_writes_count(450), 'Writes to perform: 450');
      expect(l10nEn.csv_import_button(1), 'Import 1 transaction');
      expect(l10nEn.csv_import_button(25), 'Import 25 transactions');
    });
  });
}
