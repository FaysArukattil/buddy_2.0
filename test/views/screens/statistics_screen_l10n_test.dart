import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/statistics_screen.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/l10n/app_localizations.dart';

Widget _buildStatsTestApp({
  Locale locale = const Locale('en'),
}) {
  return MaterialApp(
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: const StatisticsScreen(),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    LocaleService.resetForTesting();
    CurrencyService.resetForTesting();
  });

  group('StatisticsScreen L10n Tests', () {
    testWidgets('Renders statistics screen in English with exact strings',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildStatsTestApp(locale: const Locale('en')));
      await tester.pump(const Duration(milliseconds: 600));

      expect(find.text('Statistics'), findsOneWidget);
      expect(find.text('Expense'), findsOneWidget);
      expect(find.text('Income'), findsOneWidget);
      expect(find.text('Day'), findsOneWidget);
      expect(find.text('Week'), findsOneWidget);
      expect(find.text('Month'), findsOneWidget);
      expect(find.text('Year'), findsOneWidget);
      expect(find.text('Chart'), findsOneWidget);
      expect(find.text('Calendar'), findsOneWidget);
    });

    testWidgets('Renders statistics screen in Arabic with localized strings',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildStatsTestApp(locale: const Locale('ar')));
      await tester.pump(const Duration(milliseconds: 600));

      expect(find.text('الإحصائيات'), findsOneWidget);
      expect(find.text('مصروف'), findsOneWidget);
      expect(find.text('دخل'), findsOneWidget);
      expect(find.text('يوم'), findsOneWidget);
      expect(find.text('أسبوع'), findsOneWidget);
      expect(find.text('شهر'), findsOneWidget);
      expect(find.text('سنة'), findsOneWidget);
      expect(find.text('رسم بياني'), findsOneWidget);
      expect(find.text('التقويم'), findsOneWidget);
    });

    testWidgets('Renders statistics screen in Hindi with localized strings',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildStatsTestApp(locale: const Locale('hi')));
      await tester.pump(const Duration(milliseconds: 600));

      expect(find.text('आँकड़े'), findsOneWidget);
      expect(find.text('व्यय'), findsOneWidget);
      expect(find.text('आय'), findsOneWidget);
      expect(find.text('दिन'), findsOneWidget);
      expect(find.text('सप्ताह'), findsOneWidget);
      expect(find.text('महीना'), findsOneWidget);
      expect(find.text('वर्ष'), findsOneWidget);
      expect(find.text('चार्ट'), findsOneWidget);
      expect(find.text('कैलेंडर'), findsOneWidget);
    });

    testWidgets('Renders statistics screen in Malayalam with localized strings',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildStatsTestApp(locale: const Locale('ml')));
      await tester.pump(const Duration(milliseconds: 600));

      expect(find.text('സ്ഥിതിവിവരക്കണക്കുകൾ'), findsOneWidget);
      expect(find.text('ചെലവ്'), findsOneWidget);
      expect(find.text('വരുമാനം'), findsOneWidget);
      expect(find.text('ദിവസം'), findsOneWidget);
      expect(find.text('ആഴ്ച'), findsOneWidget);
      expect(find.text('മാസം'), findsOneWidget);
      expect(find.text('വർഷം'), findsOneWidget);
      expect(find.text('ചാർട്ട്'), findsOneWidget);
      expect(find.text('കലണ്ടർ'), findsOneWidget);
    });
  });
}
