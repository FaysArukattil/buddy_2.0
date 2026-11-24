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

  /// Resolves transaction type with priority cascade:
  /// 1. Explicit cell value
  /// 2. Signed amount flag (if file uses signed amounts)
  /// 3. Category hint (e.g. Salary -> income)
  /// 4. Amount negativity flag (negative -> expense)
  /// 5. Fallback -> 'expense'
  static String resolve({
    String? explicitType,
    String? categoryName,
    bool isAmountNegative = false,
    bool hasSignedAmounts = false,
  }) {
    // 1. Explicit cell value
    if (explicitType != null && explicitType.trim().isNotEmpty) {
      final clean = explicitType.trim().toLowerCase();
      if (_incomeKeywords.contains(clean)) return 'income';
      if (_expenseKeywords.contains(clean)) return 'expense';
      if (clean.contains('inc') || clean.contains('cred')) return 'income';
      if (clean.contains('exp') || clean.contains('deb')) return 'expense';
    }

    // 2. If the file uses signed amounts (negative = expense, positive = income)
    if (hasSignedAmounts) {
      return isAmountNegative ? 'expense' : 'income';
    }

    // 3. Category hint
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

    // 4. Amount negativity flag
    if (isAmountNegative) {
      return 'expense';
    }

    // 5. Default fallback
    return 'expense';
  }
}
