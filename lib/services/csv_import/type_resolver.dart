// lib/services/csv_import/type_resolver.dart
import 'csv_text_utils.dart';
import 'category_mapper.dart';

/// Result of resolving a row's transaction type ('expense' / 'income' / transfer / unknown).
class TypeResolution {
  final String? type; // 'expense', 'income', or null when unknown
  final bool isTransfer;
  final bool isUnknown;

  const TypeResolution({
    required this.type,
    this.isTransfer = false,
    this.isUnknown = false,
  });
}

/// Determines whether an imported row is an 'income', 'expense', transfer, or unknown type.
class TypeResolver {
  TypeResolver._();

  static const Set<String> _incomeKeywords = {
    'income',
    'credit',
    'cr',
    'in',
    'deposit',
    'deposited',
    'received',
    'salary',
    'ingreso',
    'دخل',
    'إيراد',
    'ايراد',
    'إيداع',
    'ايداع',
    'وارد',
    'مقبوضات',
    'دائن',
    'आय',
    'जमा',
    'आमदनी',
    'വരവ്',
    'നിക്ഷേപം',
  };

  static const Set<String> _expenseKeywords = {
    'expense',
    'debit',
    'dr',
    'out',
    'payment',
    'paid',
    'withdrawal',
    'withdrawn',
    'purchase',
    'gasto',
    'مصروف',
    'مصروفات',
    'نفقات',
    'سحب',
    'صادر',
    'مدين',
    'व्यय',
    'खर्च',
    'निकासी',
    'ചിലവ്',
    'ചെലവ്',
    'പിൻവലിക്കൽ',
  };

  static const Set<String> _transferKeywords = {
    'transfer',
    'internal transfer',
    'wallet transfer',
    'account transfer',
    'self transfer',
    'self-transfer',
    'تحويل',
    'تحويل ذاتي',
    'अंतरण',
    'കൈമാറ്റം',
  };

  /// Resolves transaction type and detects unknown types or transfers in Type column.
  static TypeResolution resolveWithMeta({
    String? explicitType,
    String? categoryName,
    bool hasTypeColumn = false,
    bool isAmountNegative = false,
    bool hasSignedAmounts = false,
    String? forcedType,
  }) {
    if (forcedType == 'expense' || forcedType == 'income') {
      return TypeResolution(type: forcedType);
    }

    // 1. Explicit cell value
    final cleanExplicit =
        explicitType != null ? CsvTextUtils.stripInvisible(explicitType) : '';
    if (cleanExplicit.isNotEmpty) {
      final lower = cleanExplicit.toLowerCase();
      if (_transferKeywords.contains(lower)) {
        return const TypeResolution(type: 'expense', isTransfer: true);
      }
      if (_incomeKeywords.contains(lower)) {
        return const TypeResolution(type: 'income');
      }
      if (_expenseKeywords.contains(lower)) {
        return const TypeResolution(type: 'expense');
      }
      if (lower.contains('income') || lower.contains('credit')) {
        return const TypeResolution(type: 'income');
      }
      if (lower.contains('expense') || lower.contains('debit')) {
        return const TypeResolution(type: 'expense');
      }
      // Explicit unrecognized word (e.g. 'refund') -> unknown error, never guess
      return const TypeResolution(type: null, isUnknown: true);
    }

    // 2. Signed amounts (if file uses negative=expense / positive=income)
    if (hasSignedAmounts) {
      return TypeResolution(type: isAmountNegative ? 'expense' : 'income');
    }

    // 3. Explicit negative sign infers expense
    if (isAmountNegative) {
      return const TypeResolution(type: 'expense');
    }

    // 4. Category hint (only unmistakable income/expense categories, never 'Other')
    if (categoryName != null && categoryName.trim().isNotEmpty) {
      final catLower = CsvTextUtils.stripInvisible(categoryName).toLowerCase();
      if (catLower != 'other') {
        final incomeMatch = CategoryMapper.canonicalIncomeCategories
            .any((c) => c.toLowerCase() == catLower);
        if (incomeMatch ||
            catLower.contains('salary') ||
            catLower.contains('income') ||
            catLower.contains('interest') ||
            catLower.contains('dividend') ||
            catLower.contains('راتب') ||
            catLower.contains('دخل') ||
            catLower.contains('वेतन')) {
          return const TypeResolution(type: 'income');
        }

        final expenseMatch = CategoryMapper.canonicalExpenseCategories
            .any((c) => c.toLowerCase() == catLower);
        if (expenseMatch) {
          return const TypeResolution(type: 'expense');
        }
      }
    }

    // 5. File has a Type column whose cell is empty and category gave no clear hint:
    //    do NOT silently guess -> unknown type error so user can resolve via bulk action.
    if (hasTypeColumn) {
      return const TypeResolution(type: null, isUnknown: true);
    }

    // 6. Typeless files (no Type column at all) fall back to expense
    return const TypeResolution(type: 'expense');
  }

  /// Backward-compatible wrapper returning a non-null string.
  static String resolve({
    String? explicitType,
    String? categoryName,
    bool isAmountNegative = false,
    bool hasSignedAmounts = false,
  }) {
    return resolveWithMeta(
          explicitType: explicitType,
          categoryName: categoryName,
          isAmountNegative: isAmountNegative,
          hasSignedAmounts: hasSignedAmounts,
        ).type ??
        'expense';
  }
}
