// lib/services/csv_import/category_mapper.dart

class CategoryMappingResult {
  final String mappedCategory;
  final bool isExactMatch;
  final bool isAliasMatch;
  final bool isTransfer;
  final bool isDebt;
  final String rawSourceCategory;

  const CategoryMappingResult({
    required this.mappedCategory,
    required this.rawSourceCategory,
    this.isExactMatch = false,
    this.isAliasMatch = false,
    this.isTransfer = false,
    this.isDebt = false,
  });
}

/// Maps external source categories (e.g. from Money Lover or generic CSVs)
/// to Buddy canonical categories or flags transfers/debts.
class CategoryMapper {
  CategoryMapper._();

  static const List<String> canonicalExpenseCategories = [
    'Food & Dining',
    'Groceries',
    'Swiggy',
    'Zomato',
    'Zepto',
    'Instamart',
    'Amazon',
    'Flipkart',
    'Myntra',
    'Transport',
    'Uber',
    'Ola',
    'Rapido',
    'Fuel',
    'Netflix',
    'YouTube',
    'Spotify',
    'Hotstar',
    'Gym & Fitness',
    'Medical',
    'Education',
    'Rent',
    'Bills & Utilities',
    'Recharge',
    'Coffee',
    'Travel',
    'Party',
    'Gifts & Charity',
    'Subscriptions',
    'Local Food',
    'Jio Internet',
    'WiFi',
    'Lending',
    'Other',
  ];

  static const List<String> canonicalIncomeCategories = [
    'Salary',
    'Freelance',
    'Business',
    'Investment',
    'Interest',
    'Refund',
    'Gift',
    'Cashback',
    'Rental Income',
    'Borrowing',
    'Other',
  ];

  static Set<String> get allCanonicalCategories => {
        ...canonicalExpenseCategories,
        ...canonicalIncomeCategories,
      };

  // Common aliases from other apps
  static const Map<String, String> _aliasMap = {
    // Food & Dining
    'food': 'Food & Dining',
    'food & beverage': 'Food & Dining',
    'food & drink': 'Food & Dining',
    'dining': 'Food & Dining',
    'restaurant': 'Food & Dining',
    'restaurants': 'Food & Dining',
    'café': 'Coffee',
    'cafe': 'Coffee',
    'eating out': 'Food & Dining',
    'مطعم': 'Food & Dining',
    'طعام': 'Food & Dining',
    'भोजन': 'Food & Dining',
    'ഭക്ഷണം': 'Food & Dining',

    // Groceries
    'groceries': 'Groceries',
    'grocery': 'Groceries',
    'supermarket': 'Groceries',
    'market': 'Groceries',
    'بقالة': 'Groceries',
    'किराना': 'Groceries',
    'പലചരക്ക്': 'Groceries',

    // Transport
    'transportation': 'Transport',
    'transit': 'Transport',
    'taxi': 'Transport',
    'cab': 'Transport',
    'fuel': 'Fuel',
    'gas': 'Fuel',
    'petrol': 'Fuel',
    'مواصلات': 'Transport',
    'وقود': 'Fuel',
    'परिवहन': 'Transport',
    'യാത്ര': 'Transport',

    // Bills & Utilities
    'bills': 'Bills & Utilities',
    'utilities': 'Bills & Utilities',
    'bills & utilities': 'Bills & Utilities',
    'utility': 'Bills & Utilities',
    'electricity': 'Bills & Utilities',
    'water': 'Bills & Utilities',
    'phone': 'Recharge',
    'mobile': 'Recharge',
    'recharge': 'Recharge',
    'internet': 'WiFi',
    'فاتورة': 'Bills & Utilities',
    'كهرباء': 'Bills & Utilities',
    'बिल': 'Bills & Utilities',

    // Housing / Rent
    'rent': 'Rent',
    'housing': 'Rent',
    'إيجار': 'Rent',
    'किराया': 'Rent',
    'വാടക': 'Rent',

    // Health
    'health': 'Medical',
    'healthcare': 'Medical',
    'medical': 'Medical',
    'pharmacy': 'Medical',
    'doctor': 'Medical',
    'صحة': 'Medical',
    'علاج': 'Medical',
    'दवा': 'Medical',
    'ചികിത്സ': 'Medical',

    // Gym & Fitness
    'fitness': 'Gym & Fitness',
    'gym': 'Gym & Fitness',
    'sport': 'Gym & Fitness',
    'sports': 'Gym & Fitness',
    'رياضة': 'Gym & Fitness',

    // Travel
    'travel': 'Travel',
    'trip': 'Travel',
    'flight': 'Travel',
    'hotel': 'Travel',
    'سفر': 'Travel',
    'यात्रा': 'Travel',

    // Education
    'education': 'Education',
    'school': 'Education',
    'books': 'Education',
    'tuition': 'Education',
    'تعليم': 'Education',
    'शिक्षा': 'Education',

    // Shopping
    'shopping': 'Shopping',
    'clothing': 'Shopping',
    'clothes': 'Shopping',
    'electronics': 'Shopping',
    'تسوق': 'Shopping',
    'खरीदारी': 'Shopping',

    // Income
    'salary': 'Salary',
    'wages': 'Salary',
    'paycheck': 'Salary',
    'راتب': 'Salary',
    'वेतन': 'Salary',
    'ശമ്പളം': 'Salary',
    'bonus': 'Salary',
    'freelance': 'Freelance',
    'business': 'Business',
    'investment': 'Investment',
    'investments': 'Investment',
    'interest': 'Interest',
    'dividend': 'Investment',
    'cashback': 'Cashback',
    'refund': 'Refund',
    'gift': 'Gift',

    // Debts & Loans
    'debt': 'Borrowing',
    'loan': 'Borrowing',
    'lend': 'Lending',
    'borrow': 'Borrowing',
    'debt collection': 'Lending',
    'repay': 'Lending',
    'سلفة': 'Borrowing',
    'قرض': 'Borrowing',

    // Transfers
    'transfer': 'Transfer',
    'internal transfer': 'Transfer',
    'wallet transfer': 'Transfer',
    'account transfer': 'Transfer',
    'تحويل': 'Transfer',
    'अंतरण': 'Transfer',
  };

  /// Maps a raw [category] to a Buddy category name, respecting transaction [type].
  /// [userCategories] can supply the user's existing categories (default + custom) for this type.
  static CategoryMappingResult map(
    String rawCategory, {
    String type = 'expense',
    List<String>? userCategories,
  }) {
    final clean = rawCategory.trim();
    if (clean.isEmpty) {
      return CategoryMappingResult(
        mappedCategory: 'Other',
        rawSourceCategory: rawCategory,
        isExactMatch: false,
      );
    }

    final lower = clean.toLowerCase();
    final isIncome = type.toLowerCase() == 'income';

    // 1. Check for Transfer keywords
    if (lower == 'transfer' ||
        lower == 'internal transfer' ||
        lower == 'wallet transfer' ||
        lower == 'account transfer' ||
        lower == 'تحويل' ||
        lower == 'अंतरण') {
      return CategoryMappingResult(
        mappedCategory: 'Transfer',
        rawSourceCategory: rawCategory,
        isTransfer: true,
      );
    }

    // 2. Check for Debt / Loan keywords
    if (lower.contains('debt') ||
        lower.contains('loan') ||
        lower.contains('lend') ||
        lower.contains('borrow') ||
        lower.contains('قرض') ||
        lower.contains('سلفة')) {
      return CategoryMappingResult(
        mappedCategory: isIncome ? 'Borrowing' : 'Lending',
        rawSourceCategory: rawCategory,
        isDebt: true,
      );
    }

    // 3. Exact match against user's categories of the SAME type
    if (userCategories != null) {
      for (final userCat in userCategories) {
        if (userCat.toLowerCase() == lower) {
          return CategoryMappingResult(
            mappedCategory: userCat,
            rawSourceCategory: rawCategory,
            isExactMatch: true,
          );
        }
      }
    }

    // 4. Exact case-insensitive match against canonical list for this type ONLY
    final canonicals = isIncome
        ? canonicalIncomeCategories
        : canonicalExpenseCategories;

    for (final canonical in canonicals) {
      if (canonical.toLowerCase() == lower) {
        return CategoryMappingResult(
          mappedCategory: canonical,
          rawSourceCategory: rawCategory,
          isExactMatch: true,
        );
      }
    }

    // 5. Check Alias Map for matching type
    if (_aliasMap.containsKey(lower)) {
      final aliasTarget = _aliasMap[lower]!;
      // Verify that aliasTarget belongs to this type (or user categories of this type)
      final isValidForType = canonicals.contains(aliasTarget) ||
          (userCategories?.contains(aliasTarget) ?? false);
      if (isValidForType) {
        return CategoryMappingResult(
          mappedCategory: aliasTarget,
          rawSourceCategory: rawCategory,
          isAliasMatch: true,
        );
      }
    }

    // 6. No match -> Keep original category name as custom category candidate
    return CategoryMappingResult(
      mappedCategory: clean,
      rawSourceCategory: rawCategory,
      isExactMatch: false,
      isAliasMatch: false,
    );
  }
}
