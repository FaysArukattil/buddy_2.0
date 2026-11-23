import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:buddy/views/screens/filtered_transactions_screen.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/l10n/app_localizations.dart';

Widget _buildFilteredTestApp({
  String type = 'All',
  Locale locale = const Locale('en'),
}) {
  return MaterialApp(
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: FilteredTransactionsScreen(type: type),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    LocaleService.resetForTesting();
    CurrencyService.resetForTesting();
  });

  group('FilteredTransactionsScreen L10n Tests', () {
    testWidgets('Renders filtered screen in English with exact matching strings',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildFilteredTestApp(type: 'All', locale: const Locale('en')));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('All Transactions'), findsOneWidget);
      expect(find.text('Today'), findsOneWidget);
      expect(find.text('This Month'), findsOneWidget);
      expect(find.text('Total'), findsOneWidget);
      expect(find.text('No transactions'), findsOneWidget);
    });

    testWidgets('Renders filtered screen in Arabic with localized strings',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildFilteredTestApp(type: 'All', locale: const Locale('ar')));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('جميع المعاملات'), findsOneWidget);
      expect(find.text('اليوم'), findsOneWidget);
      expect(find.text('هذا الشهر'), findsOneWidget);
      expect(find.text('الإجمالي'), findsOneWidget);
      expect(find.text('لا توجد معاملات'), findsOneWidget);
    });

    testWidgets('Renders filtered screen in Hindi with localized strings',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildFilteredTestApp(type: 'Income', locale: const Locale('hi')));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('आय लेनदेन'), findsOneWidget);
      expect(find.text('आज'), findsOneWidget);
      expect(find.text('इस महीने'), findsOneWidget);
      expect(find.text('कुल'), findsOneWidget);
      expect(find.text('कोई आय लेनदेन नहीं'), findsOneWidget);
    });

    testWidgets('Renders filtered screen in Malayalam with localized strings',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildFilteredTestApp(type: 'Expense', locale: const Locale('ml')));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('ചെലവ് ഇടപാടുകൾ'), findsOneWidget);
      expect(find.text('ഇന്ന്'), findsOneWidget);
      expect(find.text('ഈ മാസം'), findsOneWidget);
      expect(find.text('ആകെ'), findsOneWidget);
      expect(find.text('ചെലവ് ഇടപാടുകളൊന്നുമില്ല'), findsOneWidget);
    });
  });
}
