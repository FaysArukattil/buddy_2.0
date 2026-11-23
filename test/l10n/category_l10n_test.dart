import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:buddy/services/firestore_service.dart';
import 'package:buddy/services/csv_import/category_mapper.dart';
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
  group('Category L10n Mapping Tests (Real Source from FirestoreService)', () {
    // 15 Brand/merchant categories defined on main that stay untranslated by design
    const brandMerchantCategories = <String>{
      'Swiggy',
      'Zomato',
      'Zepto',
      'Instamart',
      'Amazon',
      'Flipkart',
      'Myntra',
      'Uber',
      'Ola',
      'Rapido',
      'Netflix',
      'YouTube',
      'Spotify',
      'Hotstar',
      'Jio Internet',
    };

    test('Real source contains exactly 34 expense and 11 income categories (45 total)', () {
      final defaultExpenses = FirestoreService.defaultExpenseCategories;
      final defaultIncomes = FirestoreService.defaultIncomeCategories;

      expect(defaultExpenses.length, 34);
      expect(defaultIncomes.length, 11);
      expect(defaultExpenses.length + defaultIncomes.length, 45);

      final expenseNames = FirestoreService.defaultExpenseCategoryNames;
      final incomeNames = FirestoreService.defaultIncomeCategoryNames;

      // Parity checks for verified names on main
      expect(expenseNames.contains('Food & Dining'), isTrue);
      expect(expenseNames.contains('Food & Drinks'), isFalse); // Old erroneous name must not exist
      expect(expenseNames.contains('Groceries'), isTrue);
      expect(expenseNames.contains('Grocery'), isFalse); // Single singular form must not be in defaults
      expect(expenseNames.contains('Shopping'), isFalse); // Erroneous name must not exist
      expect(expenseNames.contains('Transport'), isTrue);
      expect(expenseNames.contains('Transportation'), isFalse);
      expect(expenseNames.contains('Local Food'), isTrue);
      expect(expenseNames.contains('Lending'), isTrue);
      expect(incomeNames.contains('Borrowing'), isTrue);
      expect(incomeNames.contains('Salary'), isTrue);
    });

    testWidgets(
        'Every default category from real source has a localized label in ar, hi, and ml (or is an explicit brand)',
        (WidgetTester tester) async {
      final defaultExpenses = FirestoreService.defaultExpenseCategoryNames;
      final defaultIncomes = FirestoreService.defaultIncomeCategoryNames;
      final allDefaults = {...defaultExpenses, ...defaultIncomes};

      for (final locale in [const Locale('ar'), const Locale('hi'), const Locale('ml')]) {
        late BuildContext testContext;
        await tester.pumpWidget(_buildCategoryTestApp((ctx) => testContext = ctx, locale: locale));

        for (final catName in allDefaults) {
          final localized = localizedCategoryName(testContext, catName);

          if (brandMerchantCategories.contains(catName)) {
            // Brand/merchant names stay untranslated by design
            expect(
              localized,
              catName,
              reason: 'Brand category "$catName" should remain untranslated in $locale',
            );
          } else {
            // Generic categories MUST be translated and differ from the English canonical name
            expect(
              localized,
              isNot(catName),
              reason: 'Default generic category "$catName" must have a localized label in $locale',
            );
            expect(
              localized.trim(),
              isNotEmpty,
              reason: 'Localized category label for "$catName" cannot be empty in $locale',
            );
          }
        }
      }
    });

    testWidgets('Custom and brand categories return their exact string unchanged',
        (WidgetTester tester) async {
      late BuildContext testContext;
      await tester.pumpWidget(
        _buildCategoryTestApp((ctx) => testContext = ctx, locale: const Locale('ar')),
      );

      // Explicit brands
      for (final brand in brandMerchantCategories) {
        expect(localizedCategoryName(testContext, brand), brand);
      }

      // User custom categories
      expect(localizedCategoryName(testContext, 'Starbucks Coffee'), 'Starbucks Coffee');
      expect(localizedCategoryName(testContext, 'Personal Gym Bag'), 'Personal Gym Bag');
      expect(localizedCategoryName(testContext, 'Custom Hobby 123'), 'Custom Hobby 123');
      expect(localizedCategoryName(testContext, 'Crypto Trading'), 'Crypto Trading');
    });

    test('CSV CategoryMapper alias targets all exist in real FirestoreService defaults', () {
      final realDefaults = {
        ...FirestoreService.defaultExpenseCategoryNames,
        ...FirestoreService.defaultIncomeCategoryNames,
      };

      final aliasMap = CategoryMapper.aliasMap;
      expect(aliasMap, isNotEmpty);

      for (final entry in aliasMap.entries) {
        final aliasKey = entry.key;
        final aliasTarget = entry.value;

        // 'Transfer' is special because transfers are not categories stored in Firestore (they are skipped during import)
        if (aliasTarget == 'Transfer') {
          continue;
        }

        expect(
          realDefaults.contains(aliasTarget),
          isTrue,
          reason: 'Alias "$aliasKey" maps to "$aliasTarget" which does NOT exist in FirestoreService default categories!',
        );
      }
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
