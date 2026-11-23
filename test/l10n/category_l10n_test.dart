import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:buddy/services/firestore_service.dart';
import 'package:buddy/utils/category_l10n.dart';
import 'package:buddy/l10n/app_localizations.dart';

Widget _buildCategoryTestApp(void Function(BuildContext) callback, {Locale locale = const Locale('en')}) {
  return MaterialApp(
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Builder(
      builder: (context) {
        callback(context);
        return const SizedBox();
      },
    ),
  );
}

void main() {
  group('Category L10n Mapping Tests', () {
    testWidgets('Every default category from FirestoreService is resolved or safely falls back',
        (WidgetTester tester) async {
      late BuildContext testContext;
      await tester.pumpWidget(_buildCategoryTestApp((ctx) => testContext = ctx));

      final defaultExpense = FirestoreService.getDefaultCategories('expense');
      final defaultIncome = FirestoreService.getDefaultCategories('income');

      expect(defaultExpense, isNotEmpty);
      expect(defaultIncome, isNotEmpty);

      // Verify canonical 'Food & Dining' is present in default categories
      expect(defaultExpense.any((c) => c.name == 'Food & Dining'), isTrue);
      // Verify 'Food & Drinks' is NOT a canonical category
      expect(defaultExpense.any((c) => c.name == 'Food & Drinks'), isFalse);

      for (final cat in [...defaultExpense, ...defaultIncome]) {
        final localized = localizedCategoryName(testContext, cat.name);
        expect(localized, isNotEmpty);
      }
    });

    testWidgets('Generic categories are translated in Arabic, Hindi, and Malayalam',
        (WidgetTester tester) async {
      for (final locale in [const Locale('ar'), const Locale('hi'), const Locale('ml')]) {
        late BuildContext testContext;
        await tester.pumpWidget(_buildCategoryTestApp((ctx) => testContext = ctx, locale: locale));

        final foodDining = localizedCategoryName(testContext, 'Food & Dining');
        final salary = localizedCategoryName(testContext, 'Salary');
        final other = localizedCategoryName(testContext, 'Other');

        // Should NOT equal English canonical name
        expect(foodDining, isNot('Food & Dining'));
        expect(salary, isNot('Salary'));
        expect(other, isNot('Other'));
      }
    });

    testWidgets('Custom and brand categories return their exact string unchanged',
        (WidgetTester tester) async {
      late BuildContext testContext;
      await tester.pumpWidget(
        _buildCategoryTestApp((ctx) => testContext = ctx, locale: const Locale('ar')),
      );

      // Brands
      expect(localizedCategoryName(testContext, 'Swiggy'), 'Swiggy');
      expect(localizedCategoryName(testContext, 'Zomato'), 'Zomato');
      expect(localizedCategoryName(testContext, 'Netflix'), 'Netflix');
      expect(localizedCategoryName(testContext, 'Uber'), 'Uber');

      // User custom categories
      expect(localizedCategoryName(testContext, 'Starbucks Coffee'), 'Starbucks Coffee');
      expect(localizedCategoryName(testContext, 'Personal Gym Bag'), 'Personal Gym Bag');
      expect(localizedCategoryName(testContext, 'Custom Hobby 123'), 'Custom Hobby 123');
    });

    testWidgets('Transaction types are localized and fallback safely',
        (WidgetTester tester) async {
      late BuildContext testContext;
      await tester.pumpWidget(
        _buildCategoryTestApp((ctx) => testContext = ctx, locale: const Locale('en')),
      );

      expect(localizedTransactionType(testContext, 'expense'), 'Expense');
      expect(localizedTransactionType(testContext, 'income'), 'Income');
      expect(localizedTransactionType(testContext, 'transfer'), 'transfer');
    });
  });
}
