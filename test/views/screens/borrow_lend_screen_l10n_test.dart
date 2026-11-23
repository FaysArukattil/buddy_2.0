import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/borrow_lend_screen.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/services/preference_service.dart';
import 'package:buddy/l10n/app_localizations.dart';

Widget _buildBorrowLendApp({Locale locale = const Locale('en')}) {
  return MaterialApp(
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: const BorrowLendScreen(),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'include_debts_in_home': true,
    });
    LocaleService.resetForTesting();
    CurrencyService.resetForTesting();
    await PreferenceService.init();
  });

  group('BorrowLendScreen L10n & RTL Tests', () {
    testWidgets('Renders BorrowLendScreen in English with exact matching strings',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildBorrowLendApp(locale: const Locale('en')));
      await tester.pump(const Duration(milliseconds: 700));

      // Header title and subtitle
      expect(find.text('Borrow & Lend'), findsOneWidget);
      expect(find.text('Track friend dues, debts & repayments'), findsOneWidget);
      expect(find.text('Separate'), findsOneWidget);

      // Hero balance
      expect(find.text('Net Balance'), findsWidgets);
      expect(find.text('All Settled'), findsOneWidget);

      // Type tabs
      expect(find.text('To Receive'), findsWidgets);
      expect(find.text('To Pay'), findsWidgets);

      // Status filters
      expect(find.text('All'), findsWidgets);
      expect(find.text('Pending'), findsWidgets);
      expect(find.text('Settled'), findsWidgets);

      // Empty state
      expect(find.text('No borrow or lend records yet'), findsOneWidget);
      expect(find.text('Add First Record'), findsOneWidget);
    });

    testWidgets('Renders BorrowLendScreen in Arabic with RTL layout',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildBorrowLendApp(locale: const Locale('ar')));
      await tester.pump(const Duration(milliseconds: 700));

      // RTL layout check
      final BuildContext screenContext = tester.element(find.byType(BorrowLendScreen));
      expect(Directionality.of(screenContext), equals(TextDirection.rtl));

      // Header title and subtitle
      expect(find.text('الاستدانة والإقراض'), findsOneWidget);
      expect(find.text('تتبع مستحقات الأصدقاء والديون والسدادات'), findsOneWidget);

      // Hero balance
      expect(find.text('صافي الرصيد'), findsWidgets);
      expect(find.text('تم تسوية الكل'), findsOneWidget);

      // Type tabs
      expect(find.text('للاستلام'), findsWidgets);
      expect(find.text('للدفع'), findsWidgets);

      // Status filters
      expect(find.text('الكل'), findsWidgets);
      expect(find.text('معلق'), findsWidgets);
      expect(find.text('تمت التسوية'), findsWidgets);

      // Empty state
      expect(find.text('لا توجد سجلات استدانة أو إقراض بعد'), findsOneWidget);
      expect(find.text('إضافة أول سجل'), findsOneWidget);
    });

    testWidgets('Renders BorrowLendScreen in Hindi with localized strings',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildBorrowLendApp(locale: const Locale('hi')));
      await tester.pump(const Duration(milliseconds: 700));

      // Header title and subtitle
      expect(find.text('उधार और ऋण'), findsOneWidget);
      expect(find.text('दोस्तों के बकाए, ऋण और पुनर्भुगतान को ट्रैक करें'), findsOneWidget);

      // Hero balance
      expect(find.text('शुद्ध शेष (नेट बैलेंस)'), findsWidgets);
      expect(find.text('सब चुकता'), findsOneWidget);

      // Type tabs
      expect(find.text('प्राप्त करना है'), findsWidgets);
      expect(find.text('भुगतान करना है'), findsWidgets);

      // Status filters
      expect(find.text('सभी'), findsWidgets);
      expect(find.text('लंबित'), findsWidgets);
      expect(find.text('चुकता'), findsWidgets);

      // Empty state
      expect(find.text('अभी तक कोई उधार या ऋण रिकॉर्ड नहीं है'), findsOneWidget);
      expect(find.text('पहला रिकॉर्ड जोड़ें'), findsOneWidget);
    });

    testWidgets('Renders BorrowLendScreen in Malayalam with localized strings',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildBorrowLendApp(locale: const Locale('ml')));
      await tester.pump(const Duration(milliseconds: 700));

      // Header title and subtitle
      expect(find.text('കടം വാങ്ങലും നൽകലും'), findsOneWidget);
      expect(find.text('സുഹൃത്തുക്കളുടെ കുടിശ്ശികകളും തിരിച്ചടവുകളും ട്രാക്ക് ചെയ്യുക'), findsOneWidget);

      // Hero balance
      expect(find.text('അറ്റ ബാലൻസ്'), findsWidgets);
      expect(find.text('എല്ലാം തീർപ്പാക്കി'), findsOneWidget);

      // Type tabs
      expect(find.text('ലഭിക്കാനുള്ളത്'), findsWidgets);
      expect(find.text('നൽകാനുള്ളത്'), findsWidgets);

      // Status filters
      expect(find.text('എല്ലാം'), findsWidgets);
      expect(find.text('തീർപ്പുകൽപ്പിക്കാത്തവ'), findsWidgets);
      expect(find.text('തീർപ്പാക്കിയവ'), findsWidgets);

      // Empty state
      expect(find.text('കടം വാങ്ങിയതോ നൽകിയതോ ആയ രേഖകൾ ഇതുവരെയില്ല'), findsOneWidget);
      expect(find.text('ആദ്യ റെക്കോർഡ് ചേർക്കുക'), findsOneWidget);
    });

    testWidgets(
        'Settlement history note displays localized label for canonical notes and preserves custom notes in English & Arabic',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildBorrowLendApp(locale: const Locale('en')));
      await tester.pump(const Duration(milliseconds: 500));

      final BuildContext enContext =
          tester.element(find.byType(BorrowLendScreen));
      expect(
          BorrowLendScreen.localizedSettlementNote(enContext, 'Full settlement'),
          'Full settlement');
      expect(
          BorrowLendScreen.localizedSettlementNote(
              enContext, 'Partial payment'),
          'Partial payment');
      expect(
          BorrowLendScreen.localizedSettlementNote(enContext, 'Paid via cash'),
          'Paid via cash');
      expect(BorrowLendScreen.localizedSettlementNote(enContext, null), isNull);

      await tester.pumpWidget(_buildBorrowLendApp(locale: const Locale('ar')));
      await tester.pump(const Duration(milliseconds: 500));

      final BuildContext arContext =
          tester.element(find.byType(BorrowLendScreen));
      expect(
          BorrowLendScreen.localizedSettlementNote(arContext, 'Full settlement'),
          'تسوية كاملة');
      expect(
          BorrowLendScreen.localizedSettlementNote(
              arContext, 'Partial payment'),
          'دفعة جزئية');
      expect(
          BorrowLendScreen.localizedSettlementNote(arContext, 'Paid via cash'),
          'Paid via cash');
      expect(BorrowLendScreen.localizedSettlementNote(arContext, null), isNull);
    });
  });
}
