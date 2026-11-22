// lib/services/csv_import/format_detector.dart
import 'csv_models.dart';

/// Detects whether a CSV matches Buddy, Money Lover, or a Generic format.
class FormatDetector {
  FormatDetector._();

  // Known header aliases for flexible column resolution
  static const Map<String, List<String>> _columnAliases = {
    'date': [
      'date',
      'transaction date',
      'txn date',
      'date & time',
      'datetime',
      'trans date',
      'fecha',
      'datum',
      'تاريخ',
    ],
    'time': [
      'time',
      'transaction time',
      'hora',
      'zeit',
      'وقت',
    ],
    'amount': [
      'amount',
      'amt',
      'total',
      'value',
      'sum',
      'betrag',
      'importe',
      'monto',
      'مبلغ',
      'الرصيد',
    ],
    'type': [
      'type',
      'transaction type',
      'income/expense',
      'flow',
      'dr/cr',
      'debit/credit',
      'نوع',
    ],
    'category': [
      'category',
      'category name',
      'categoria',
      'kategorie',
      'rubrique',
      'فئة',
      'التصنيف',
    ],
    'note': [
      'note',
      'notes',
      'description',
      'memo',
      'narration',
      'remark',
      'remarks',
      'details',
      'ملاحظات',
      'بيان',
    ],
    'source': [
      'source',
      'account source',
      'channel',
      'payment method',
      'مصدر',
    ],
    'wallet': [
      'wallet',
      'account',
      'account name',
      'bank',
      'ledger',
      'محفظة',
      'حساب',
    ],
    'currency': [
      'currency',
      'curr',
      'currency code',
      'عملة',
    ],
  };

  /// Inspects [headerRow] to detect format and resolve column indices.
  static FormatDetectionResult detect(
    List<dynamic> headerRow, {
    required String delimiter,
  }) {
    final rawHeaders = headerRow
        .map((e) => e?.toString().trim() ?? '')
        .toList();

    final normalizedHeaders = rawHeaders
        .map((h) => _normalizeHeader(h))
        .toList();

    final columnMap = <String, int>{};

    for (int colIndex = 0; colIndex < normalizedHeaders.length; colIndex++) {
      final norm = normalizedHeaders[colIndex];
      if (norm.isEmpty) continue;

      for (final entry in _columnAliases.entries) {
        final key = entry.key;
        final aliases = entry.value;

        if (!columnMap.containsKey(key)) {
          final isMatch = aliases.any(
            (alias) => norm == alias || norm.startsWith('$alias ') || norm.contains(alias),
          );
          if (isMatch) {
            columnMap[key] = colIndex;
            break;
          }
        }
      }
    }

    // 1. Check Buddy format: Date, Time, Type, Category, Amount, Note [, Source]
    final isBuddyExact =
        columnMap.containsKey('date') &&
        columnMap.containsKey('amount') &&
        columnMap.containsKey('type') &&
        columnMap.containsKey('category');

    final hasBuddySpecificHeaders =
        normalizedHeaders.contains('category') &&
        normalizedHeaders.contains('type') &&
        normalizedHeaders.contains('note') &&
        normalizedHeaders.contains('date') &&
        normalizedHeaders.contains('amount');

    if (hasBuddySpecificHeaders && !columnMap.containsKey('wallet')) {
      return FormatDetectionResult(
        format: ImportFormat.buddy,
        confidence: 1.0,
        delimiter: delimiter,
        rawHeaders: rawHeaders,
        columnMap: columnMap,
      );
    }

    // 2. Check Money Lover format (ASSUMPTION: tolerant detection)
    // Money Lover exports commonly feature: Wallet/Account, Category, Amount, Note, Date
    final isMoneyLoverCandidate =
        columnMap.containsKey('date') &&
        columnMap.containsKey('amount') &&
        columnMap.containsKey('category') &&
        (columnMap.containsKey('wallet') || columnMap.containsKey('currency'));

    if (isMoneyLoverCandidate) {
      return FormatDetectionResult(
        format: ImportFormat.moneyLover,
        confidence: 0.85,
        delimiter: delimiter,
        rawHeaders: rawHeaders,
        columnMap: columnMap,
        isHeaderAssumed: true,
      );
    }

    // 3. Generic fallback
    final confidence = isBuddyExact ? 0.75 : (columnMap.containsKey('amount') ? 0.5 : 0.2);

    return FormatDetectionResult(
      format: ImportFormat.generic,
      confidence: confidence,
      delimiter: delimiter,
      rawHeaders: rawHeaders,
      columnMap: columnMap,
    );
  }

  static String _normalizeHeader(String header) {
    var h = header.toLowerCase().trim();
    // Strip BOM if accidentally attached to first header
    if (h.startsWith('\uFEFF')) {
      h = h.substring(1).trim();
    }
    // Remove punctuation like quotes, parentheses, brackets
    h = h.replaceAll(RegExp(r'["\(\)\[\]\{\}]'), '');
    return h.trim();
  }
}
