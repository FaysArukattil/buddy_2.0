import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:buddy/views/screens/add_transaction_screen.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/l10n/app_localizations.dart';

Widget _buildAddTxnTestApp({Locale locale = const Locale('en')}) {
  return MaterialApp(
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: const AddTransactionScreen(),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'prompted_country_selection_popup': true,
      'name': 'Test User',
    });
    LocaleService.resetForTesting();
    CurrencyService.resetForTesting();
  });

  group('AddTransactionScreen L10n & RTL Tests', () {
    testWidgets('Renders AddTransactionScreen in English with exact matching strings',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildAddTxnTestApp(locale: const Locale('en')));
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('New Transaction'), findsOneWidget);
      expect(find.text('Record an expense you made'), findsOneWidget);
      expect(find.text('Expense'), findsOneWidget);
      expect(find.text('Income'), findsOneWidget);
      expect(find.text('Category'), findsOneWidget);
      expect(find.text('Note (optional)'), findsOneWidget);
      expect(find.text('Date'), findsOneWidget);
      expect(find.text('Save Expense'), findsOneWidget);
    });

    testWidgets('Renders AddTransactionScreen in Arabic with RTL text and strings',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildAddTxnTestApp(locale: const Locale('ar')));
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('معاملة جديدة'), findsOneWidget);
      expect(find.text('سجل مصروفاً قمت به'), findsOneWidget);
      expect(find.text('مصروف'), findsOneWidget);
      expect(find.text('دخل'), findsOneWidget);
      expect(find.text('الفئة'), findsOneWidget);
      expect(find.text('ملاحظة (اختياري)'), findsOneWidget);
      expect(find.text('التاريخ'), findsOneWidget);
      expect(find.text('حفظ المصروف'), findsOneWidget);
    });

    testWidgets('Renders AddTransactionScreen in Hindi with localized strings',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildAddTxnTestApp(locale: const Locale('hi')));
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('नया लेनदेन'), findsOneWidget);
      expect(find.text('अपना किया गया खर्च दर्ज करें'), findsOneWidget);
      expect(find.text('व्यय'), findsOneWidget);
      expect(find.text('आय'), findsOneWidget);
      expect(find.text('श्रेणी'), findsOneWidget);
      expect(find.text('नोट (वैकल्पिक)'), findsOneWidget);
      expect(find.text('तारीख'), findsOneWidget);
      expect(find.text('खर्च सहेजें'), findsOneWidget);
    });

    testWidgets('Renders AddTransactionScreen in Malayalam with localized strings',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildAddTxnTestApp(locale: const Locale('ml')));
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('പുതിയ ഇടപാട്'), findsOneWidget);
      expect(find.text('നിങ്ങൾ നടത്തിയ ഒരു ചെലവ് രേഖപ്പെടുത്തുക'), findsOneWidget);
      expect(find.text('ചെലവ്'), findsOneWidget);
      expect(find.text('വരുമാനം'), findsOneWidget);
      expect(find.text('വിഭാഗം'), findsOneWidget);
      expect(find.text('കുറിപ്പ് (ഓപ്ഷണൽ)'), findsOneWidget);
      expect(find.text('തീയതി'), findsOneWidget);
      expect(find.text('ചെലവ് സംരക്ഷിക്കുക'), findsOneWidget);
    });
  });
}
