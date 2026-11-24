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

    test('converts Bengali digits (০-৯) to Latin (0-9)', () {
      expect(AppDateFormat.toLatinDigits('০১২৩৪৫৬৭৮৯'), '0123456789');
      expect(
        AppDateFormat.toLatinDigits('মোট: ১২৫০ টাকা'),
        'মোট: 1250 টাকা',
      );
    });

    test('converts Tamil digits (௦-௯) to Latin (0-9)', () {
      expect(AppDateFormat.toLatinDigits('௦௧௨௩௪௫௬௭௮௯'), '0123456789');
      expect(
        AppDateFormat.toLatinDigits('மொத்தம்: ௧௨௫௦'),
        'மொத்தம்: 1250',
      );
    });

    test('converts Telugu digits (౦-౯) to Latin (0-9)', () {
      expect(AppDateFormat.toLatinDigits('౦౧౨౩౪౫౬౭౮౯'), '0123456789');
      expect(
        AppDateFormat.toLatinDigits('మొత్తం: ౧౨౫౦'),
        'మొత్తం: 1250',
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

  group('English Identical Proof for Dates & Times (Comparing to main f918024 patterns)', () {
    final sampleDates = [
      DateTime(2026, 11, 23, 14, 30), // Mon, Nov 23, 2026 2:30 PM
      DateTime(2026, 1, 1, 0, 0),     // New Year midnight
      DateTime(2024, 2, 29, 23, 59),   // Leap day late night
      DateTime(2026, 7, 4, 9, 5),      // Single-digit month/day/time
      DateTime(2026, 12, 31, 12, 15),  // Year end noon
    ];

    for (final dt in sampleDates) {
      test('Date $dt produces character-identical output to main in English', () {
        // 1. Transaction Detail & Borrow/Lend: DateFormat('dd MMM yyyy') vs AppDateFormat.formatDate
        final oldDetailDate = DateFormat('dd MMM yyyy', 'en').format(dt);
        final newDetailDate = AppDateFormat.formatDate(dt, locale: 'en');
        expect(newDetailDate, oldDetailDate);

        // 2. Transaction Detail: DateFormat('hh:mm a') vs AppDateFormat.formatTime
        final oldDetailTime = DateFormat('hh:mm a', 'en').format(dt);
        final newDetailTime = AppDateFormat.formatTime(dt, locale: 'en');
        expect(newDetailTime, oldDetailTime);

        // 3. Transaction Detail & Borrow/Lend: DateFormat('EEEE') vs AppDateFormat.formatDayOfWeek
        final oldDayOfWeek = DateFormat('EEEE', 'en').format(dt);
        final newDayOfWeek = AppDateFormat.formatDayOfWeek(dt, locale: 'en');
        expect(newDayOfWeek, oldDayOfWeek);

        // 4. Profile: DateFormat('MMM yyyy') vs AppDateFormat.formatMonthYear
        final oldProfileMonth = DateFormat('MMM yyyy', 'en').format(dt);
        final newProfileMonth = AppDateFormat.formatMonthYear(dt, locale: 'en');
        expect(newProfileMonth, oldProfileMonth);

        // 5. Home: DateFormat.jm vs AppDateFormat.toLatinDigits(DateFormat.jm)
        final oldHomeTime = DateFormat.jm('en').format(dt);
        final newHomeTime = AppDateFormat.toLatinDigits(DateFormat.jm('en').format(dt));
        expect(newHomeTime, oldHomeTime);

        // 6. Home: DateFormat.MMMd vs AppDateFormat.toLatinDigits(DateFormat.MMMd)
        final oldHomeHeader = DateFormat.MMMd('en').format(dt);
        final newHomeHeader = AppDateFormat.toLatinDigits(DateFormat.MMMd('en').format(dt));
        expect(newHomeHeader, oldHomeHeader);

        // 7. Statistics buckets: DateFormat('MMM d') and DateFormat('h a')
        final oldStatBucketD = DateFormat('MMM d', 'en').format(dt);
        final newStatBucketD = AppDateFormat.toLatinDigits(DateFormat('MMM d', 'en').format(dt));
        expect(newStatBucketD, oldStatBucketD);

        final oldStatBucketT = DateFormat('h a', 'en').format(dt);
        final newStatBucketT = AppDateFormat.toLatinDigits(DateFormat('h a', 'en').format(dt));
        expect(newStatBucketT, oldStatBucketT);

        // 8. Statistics month: DateFormat('MMMM yyyy')
        final oldStatMonth = DateFormat('MMMM yyyy', 'en').format(dt);
        final newStatMonth = AppDateFormat.toLatinDigits(DateFormat('MMMM yyyy', 'en').format(dt));
        expect(newStatMonth, oldStatMonth);

        // 9. Statistics day: DateFormat('EEE, MMM d')
        final oldStatDay = DateFormat('EEE, MMM d', 'en').format(dt);
        final newStatDay = AppDateFormat.toLatinDigits(DateFormat('EEE, MMM d', 'en').format(dt));
        expect(newStatDay, oldStatDay);

        // 10. Statistics range: DateFormat.yMMMEd
        final oldStatRange = DateFormat.yMMMEd('en').format(dt);
        final newStatRange = AppDateFormat.toLatinDigits(DateFormat.yMMMEd('en').format(dt));
        expect(newStatRange, oldStatRange);

        // 11. Statistics sheet item: DateFormat('MMM dd, hh:mm a')
        final oldSheetItem = DateFormat('MMM dd, hh:mm a', 'en').format(dt);
        final newSheetItem = AppDateFormat.toLatinDigits(DateFormat('MMM dd, hh:mm a', 'en').format(dt));
        expect(newSheetItem, oldSheetItem);

        // 12. Filtered transactions: DateFormat.yMMM
        final oldFilteredMonth = DateFormat.yMMM('en').format(dt);
        final newFilteredMonth = AppDateFormat.formatMonthYear(dt, locale: 'en', pattern: DateFormat.yMMM('en').pattern!);
        expect(newFilteredMonth, oldFilteredMonth);

        // 13. Filtered transactions: DateFormat.yMMMd
        final oldFilteredFull = DateFormat.yMMMd('en').format(dt);
        final newFilteredFull = AppDateFormat.formatDate(dt, locale: 'en', pattern: DateFormat.yMMMd('en').pattern!);
        expect(newFilteredFull, oldFilteredFull);

        // 14. Setting modal undo dates: DateFormat.yMMMd().add_jm()
        final oldSettingBatchDate = DateFormat.yMMMd('en').add_jm().format(dt);
        final newSettingBatchDate = AppDateFormat.toLatinDigits(DateFormat.yMMMd('en').add_jm().format(dt));
        expect(newSettingBatchDate, oldSettingBatchDate);

        // 15. Borrow/Lend settled/paid date: DateFormat('dd MMM')
        final oldDebtPaidDate = DateFormat('dd MMM', 'en').format(dt);
        final newDebtPaidDate = AppDateFormat.formatDate(dt, locale: 'en', pattern: 'dd MMM');
        expect(newDebtPaidDate, oldDebtPaidDate);

        // 16. Borrow/Lend history item: DateFormat('dd MMMM yyyy')
        final oldDebtHistoryDate = DateFormat('dd MMMM yyyy', 'en').format(dt);
        final newDebtHistoryDate = AppDateFormat.formatDate(dt, locale: 'en', pattern: 'dd MMMM yyyy');
        expect(newDebtHistoryDate, oldDebtHistoryDate);
      });
    }
  });
}
