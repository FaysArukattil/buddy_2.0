// lib/services/csv_import/type_resolver.dart

/// Determines whether an imported row is an 'income' or 'expense'.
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
    'refund',
    'salary',
    'ingreso',
    'دخل',
    'إيداع',
    'आय',
    'വരവ്',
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
    'سحب',
    'व्यय',
    'खर्च',
    'ചിലവ്',
  };

  /// Resolves transaction type with priority cascade:
  /// 1. Explicit cell value
  /// 2. Category hint (e.g. Salary -> income)
  /// 3. Amount negativity flag (negative -> expense)
  /// 4. Fallback -> 'expense'
  static String resolve({
    String? explicitType,
    String? categoryName,
    bool isAmountNegative = false,
  }) {
    // 1. Explicit cell value
    if (explicitType != null && explicitType.trim().isNotEmpty) {
      final clean = explicitType.trim().toLowerCase();
      if (_incomeKeywords.contains(clean)) return 'income';
      if (_expenseKeywords.contains(clean)) return 'expense';
      if (clean.contains('inc') || clean.contains('cred')) return 'income';
      if (clean.contains('exp') || clean.contains('deb')) return 'expense';
    }

    // 2. Category hint
    if (categoryName != null && categoryName.trim().isNotEmpty) {
      final catLower = categoryName.trim().toLowerCase();
      if (catLower.contains('salary') ||
          catLower.contains('income') ||
          catLower.contains('interest') ||
          catLower.contains('dividend') ||
          catLower.contains('راتب') ||
          catLower.contains('دخل') ||
          catLower.contains('वेतन')) {
        return 'income';
      }
    }

    // 3. Amount negativity flag
    if (isAmountNegative) {
      return 'expense';
    }

    // 4. Default fallback
    return 'expense';
  }
}
