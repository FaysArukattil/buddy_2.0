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

    // Hardcoded ground-truth snapshot from f918024:lib/services/firestore_service.dart
    const groundTruthExpenseCategories = <String>[
      'Food & Dining', 'Groceries', 'Swiggy', 'Zomato', 'Zepto', 'Instamart',
      'Amazon', 'Flipkart', 'Myntra', 'Transport', 'Uber', 'Ola', 'Rapido',
      'Fuel', 'Netflix', 'YouTube', 'Spotify', 'Hotstar', 'Gym & Fitness',
      'Medical', 'Education', 'Rent', 'Bills & Utilities', 'Recharge',
      'Coffee', 'Travel', 'Party', 'Gifts & Charity', 'Subscriptions',
      'Local Food', 'Jio Internet', 'WiFi', 'Lending', 'Other',
    ];

    const groundTruthIncomeCategories = <String>[
      'Salary', 'Freelance', 'Business', 'Investment', 'Interest',
      'Refund', 'Gift', 'Cashback', 'Rental Income', 'Borrowing', 'Other',
    ];

    const groundTruthDistinctNames = <String>{
      'Food & Dining', 'Groceries', 'Swiggy', 'Zomato', 'Zepto', 'Instamart',
      'Amazon', 'Flipkart', 'Myntra', 'Transport', 'Uber', 'Ola', 'Rapido',
      'Fuel', 'Netflix', 'YouTube', 'Spotify', 'Hotstar', 'Gym & Fitness',
      'Medical', 'Education', 'Rent', 'Bills & Utilities', 'Recharge',
      'Coffee', 'Travel', 'Party', 'Gifts & Charity', 'Subscriptions',
      'Local Food', 'Jio Internet', 'WiFi', 'Lending', 'Other',
      'Salary', 'Freelance', 'Business', 'Investment', 'Interest',
      'Refund', 'Gift', 'Cashback', 'Rental Income', 'Borrowing',
    };

    test('Hardcoded snapshot guard: 44 distinct names against FirestoreService constants', () {
      expect(groundTruthExpenseCategories.length, 34);
      expect(groundTruthIncomeCategories.length, 11);
      expect(groundTruthDistinctNames.length, 44);

      final actualExpenses = FirestoreService.defaultExpenseCategoryNames;
      final actualIncomes = FirestoreService.defaultIncomeCategoryNames;
      final actualDistinct = {...actualExpenses, ...actualIncomes};

      expect(actualExpenses, groundTruthExpenseCategories);
      expect(actualIncomes, groundTruthIncomeCategories);
      expect(actualDistinct, groundTruthDistinctNames);
    });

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

      // Unrelated terms must NOT be in aliasMap; they must remain unmatched
      const unrelatedTerms = ['shopping', 'clothing', 'clothes', 'electronics', 'books', 'تسوق', 'खरीदारी'];
      for (final term in unrelatedTerms) {
        expect(
          aliasMap.containsKey(term),
          isFalse,
          reason: 'Unrelated term "$term" must NOT be in aliasMap so it remains unmatched in CSV import!',
        );
      }
    });

    test('Alias type safety: every alias tested for BOTH expense and income produces valid category for that type or UNMATCHED', () {
      final defaultExpenses = FirestoreService.defaultExpenseCategoryNames.toSet();
      final defaultIncomes = FirestoreService.defaultIncomeCategoryNames.toSet();
      final aliasMap = CategoryMapper.aliasMap;

      for (final entry in aliasMap.entries) {
        final alias = entry.key;
        final target = entry.value;

        final resExpense = CategoryMapper.map(alias, type: 'expense');
        final resIncome = CategoryMapper.map(alias, type: 'income');

        if (target == 'Transfer') {
          expect(resExpense.isTransfer, isTrue);
          expect(resIncome.isTransfer, isTrue);
          expect(resExpense.mappedCategory, 'Transfer');
          expect(resIncome.mappedCategory, 'Transfer');
          continue;
        }

        final isTargetExpense = defaultExpenses.contains(target);
        final isTargetIncome = defaultIncomes.contains(target);

        // Expense type check
        if (isTargetExpense) {
          expect(
            resExpense.mappedCategory,
            target,
            reason: 'Alias "$alias" should map to expense category "$target"',
          );
          expect(resExpense.isAliasMatch || resExpense.isExactMatch, isTrue);
          expect(defaultExpenses.contains(resExpense.mappedCategory), isTrue);
        } else {
          // Cross-type: alias target is income-only (e.g. Investment, Interest, Gift, Borrowing)
          // When type is expense, it MUST be unmatched!
          expect(
            resExpense.isAliasMatch,
            isFalse,
            reason: 'Income-only alias "$alias" (targets "$target") must NOT match as an expense!',
          );
          expect(
            resExpense.isExactMatch,
            isFalse,
            reason: 'Income-only alias "$alias" must NOT exact-match as an expense!',
          );
          expect(
            resExpense.mappedCategory,
            alias,
            reason: 'Income-only alias "$alias" must return raw name when type is expense',
          );
        }

        // Income type check
        if (isTargetIncome) {
          expect(
            resIncome.mappedCategory,
            target,
            reason: 'Alias "$alias" should map to income category "$target"',
          );
          expect(resIncome.isAliasMatch || resIncome.isExactMatch, isTrue);
          expect(defaultIncomes.contains(resIncome.mappedCategory), isTrue);
        } else {
          // Cross-type: alias target is expense-only (e.g. Lending, Food & Dining, Groceries)
          // When type is income, it MUST be unmatched!
          expect(
            resIncome.isAliasMatch,
            isFalse,
            reason: 'Expense-only alias "$alias" (targets "$target") must NOT match as an income!',
          );
          expect(
            resIncome.isExactMatch,
            isFalse,
            reason: 'Expense-only alias "$alias" must NOT exact-match as an income!',
          );
          expect(
            resIncome.mappedCategory,
            alias,
            reason: 'Expense-only alias "$alias" must return raw name when type is income',
          );
        }
      }
    });

    test('Transfer handling: custom category named "Transfer" vs skip classification', () {
      // 1. Without user custom category, "Transfer" is classified as a transfer to skip
      final defaultMapping = CategoryMapper.map('Transfer', type: 'expense');
      expect(defaultMapping.isTransfer, isTrue);
      expect(defaultMapping.mappedCategory, 'Transfer');
      expect(defaultMapping.isExactMatch, isFalse);

      // Multilingual transfer keywords are also flagged as transfer to skip
      expect(CategoryMapper.map('تحويل', type: 'expense').isTransfer, isTrue);
      expect(CategoryMapper.map('अंतरण', type: 'income').isTransfer, isTrue);

      // 2. When a user has an explicit custom category named "Transfer", it is treated as a NORMAL category
      final userCustomMapping = CategoryMapper.map(
        'Transfer',
        type: 'expense',
        userCategories: ['Transfer', 'Pet Care'],
      );
      expect(userCustomMapping.isTransfer, isFalse);
      expect(userCustomMapping.isExactMatch, isTrue);
      expect(userCustomMapping.mappedCategory, 'Transfer');

      final userIncomeMapping = CategoryMapper.map(
        'Transfer',
        type: 'income',
        userCategories: ['Salary', 'Transfer'],
      );
      expect(userIncomeMapping.isTransfer, isFalse);
      expect(userIncomeMapping.isExactMatch, isTrue);
      expect(userIncomeMapping.mappedCategory, 'Transfer');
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
