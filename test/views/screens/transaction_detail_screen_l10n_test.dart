import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:buddy/views/screens/transaction_detail_screen.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/l10n/app_localizations.dart';

Widget _buildDetailTestApp({
  required Map<String, dynamic> data,
  Locale locale = const Locale('en'),
}) {
  return MaterialApp(
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: TransactionDetailScreen(data: data),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final sampleData = <String, dynamic>{
    'id': 'test_txn_123',
    'title': 'Lunch with Team',
    'amount': 45.50,
    'type': 'expense',
    'category': 'Food & Dining',
    'date': DateTime(2026, 11, 23, 13, 30).toIso8601String(),
    'note': 'Company treated lunch',
    'icon': 0,
  };

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    LocaleService.resetForTesting();
    CurrencyService.resetForTesting();
  });

  group('TransactionDetailScreen L10n Tests', () {
    testWidgets('Renders detail screen in English with exact strings',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        _buildDetailTestApp(data: sampleData, locale: const Locale('en')),
      );
      await tester.pumpAndSettle();

      expect(find.text('Transaction Details'), findsOneWidget);
      expect(find.text('Expense • Recorded in Buddy'), findsOneWidget);
      expect(find.text('Total Amount Spent'), findsOneWidget);
      expect(find.text('Recorded in Buddy'), findsOneWidget);
      expect(find.text('Time'), findsOneWidget);
      expect(find.text('Classification'), findsOneWidget);
      expect(find.text('Transaction ID'), findsOneWidget);
      expect(find.text('ENTRY SOURCE'), findsOneWidget);
      expect(find.text('Manual Entry'), findsOneWidget);
      expect(find.text('Created manually in Buddy'), findsOneWidget);
      expect(find.text('NOTES & REMARKS'), findsOneWidget);
      expect(find.text('Open Receipt'), findsOneWidget);
      expect(find.text('Food & Dining'), findsWidgets);
    });

    testWidgets('Renders detail screen in Arabic with localized strings and category',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        _buildDetailTestApp(data: sampleData, locale: const Locale('ar')),
      );
      await tester.pumpAndSettle();

      expect(find.text('تفاصيل المعاملة'), findsOneWidget);
      expect(find.text('مصروف • مسجل في بدي'), findsOneWidget);
      expect(find.text('إجمالي المبلغ المنفق'), findsOneWidget);
      expect(find.text('مسجل في بدي'), findsOneWidget);
      expect(find.text('الوقت'), findsOneWidget);
      expect(find.text('التصنيف'), findsOneWidget);
      expect(find.text('معرف المعاملة'), findsOneWidget);
      expect(find.text('مصدر الإدخال'), findsOneWidget);
      expect(find.text('إدخال يدوي'), findsOneWidget);
      expect(find.text('تم إنشاؤه يدوياً في بدي'), findsOneWidget);
      expect(find.text('الملاحظات والتعليقات'), findsOneWidget);
      expect(find.text('فتح الإيصال'), findsOneWidget);
      expect(find.text('الطعام وتناول الطعام'), findsWidgets);
    });

    testWidgets('Renders detail screen in Hindi with localized strings and category',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        _buildDetailTestApp(data: sampleData, locale: const Locale('hi')),
      );
      await tester.pumpAndSettle();

      expect(find.text('लेनदेन विवरण'), findsOneWidget);
      expect(find.text('खर्च • बडी में दर्ज'), findsOneWidget);
      expect(find.text('खर्च की गई कुल राशि'), findsOneWidget);
      expect(find.text('बडी में दर्ज'), findsOneWidget);
      expect(find.text('समय'), findsOneWidget);
      expect(find.text('रसीद खोलें'), findsOneWidget);
      expect(find.text('भोजन व खानपान'), findsWidgets);
    });

    testWidgets('Renders detail screen in Malayalam with localized strings and category',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        _buildDetailTestApp(data: sampleData, locale: const Locale('ml')),
      );
      await tester.pumpAndSettle();

      expect(find.text('ഇടപാട് വിവരങ്ങൾ'), findsOneWidget);
      expect(find.text('ചെലവ് • ബഡിയിൽ രേഖപ്പെടുത്തിയത്'), findsOneWidget);
      expect(find.text('ചെലവഴിച്ച ആകെ തുക'), findsOneWidget);
      expect(find.text('ബഡിയിൽ രേഖപ്പെടുത്തിയത്'), findsOneWidget);
      expect(find.text('സമയം'), findsOneWidget);
      expect(find.text('രസീത് തുറക്കുക'), findsOneWidget);
      expect(find.text('ഭക്ഷണവും ഡൈനിംഗും'), findsWidgets);
    });
  });
}
