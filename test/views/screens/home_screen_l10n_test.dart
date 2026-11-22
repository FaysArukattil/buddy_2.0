import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/home_screen.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/l10n/app_localizations.dart';

Widget _buildHomeTestApp({Locale locale = const Locale('en')}) {
  return MaterialApp(
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: const HomeScreen(),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'prompted_country_selection_popup': true,
      'prompted_auto_tracking_popup': true,
      'name': 'Test User',
    });
    LocaleService.resetForTesting();
    CurrencyService.resetForTesting();
  });

  group('HomeScreen L10n & RTL Tests', () {
    testWidgets('Renders home screen in English with exact matching strings',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildHomeTestApp(locale: const Locale('en')));
      await tester.pump(const Duration(milliseconds: 700));

      // Balance, Income, Expense tabs
      expect(find.text('Balance'), findsWidgets);
      expect(find.text('Income'), findsWidgets);
      expect(find.text('Expense'), findsWidgets);

      // Hero label
      expect(find.text('Balance'), findsWidgets);

      // Empty state
      expect(find.text('No transactions yet'), findsOneWidget);
      expect(find.text('Tap to add your first transaction'), findsOneWidget);
    });

    testWidgets('Renders home screen in Arabic with RTL layout',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildHomeTestApp(locale: const Locale('ar')));
      await tester.pump(const Duration(milliseconds: 700));

      // Arabic tabs and labels
      expect(find.text('الرصيد'), findsWidgets);
      expect(find.text('الدخل'), findsWidgets);
      expect(find.text('المصاريف'), findsWidgets);

      // Empty state in Arabic
      expect(find.text('لا توجد معاملات بعد'), findsOneWidget);
      expect(find.text('اضغط لإضافة معاملتك الأولى'), findsOneWidget);
    });

    testWidgets('Renders home screen in Hindi with localized strings',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildHomeTestApp(locale: const Locale('hi')));
      await tester.pump(const Duration(milliseconds: 700));

      expect(find.text('बैलेंस'), findsWidgets);
      expect(find.text('आय'), findsWidgets);
      expect(find.text('खर्च'), findsWidgets);
      expect(find.text('अभी तक कोई लेनदेन नहीं'), findsOneWidget);
    });

    testWidgets('Renders home screen in Malayalam with localized strings',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildHomeTestApp(locale: const Locale('ml')));
      await tester.pump(const Duration(milliseconds: 700));

      expect(find.text('ബാക്കി തുക'), findsWidgets);
      expect(find.text('വരുമാനം'), findsWidgets);
      expect(find.text('ചെലവ്'), findsWidgets);
      expect(find.text('ഇടപാടുകളൊന്നും ഇതുവരെയില്ല'), findsOneWidget);
    });
  });
}
