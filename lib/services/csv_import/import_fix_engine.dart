// lib/services/csv_import/import_fix_engine.dart
import '../../utils/app_clock.dart';
import 'amount_parser.dart';
import 'category_mapper.dart';
import 'csv_models.dart';
import 'csv_text_utils.dart';
import 'row_mapper.dart';

/// Grouped issue summary presented in the redesigned "Needs attention" card.
class ImportIssueGroup {
  final ImportIssueGroupType type;
  final List<ImportRow> rows;

  const ImportIssueGroup({
    required this.type,
    required this.rows,
  });

  int get count => rows.length;
}

/// Snapshot enabling 1-tap Undo after any bulk/group/row fix.
class ImportFixSnapshot {
  final ImportPreviewData preview;
  final Map<String, String> categoryMappings;
  final String description;

  const ImportFixSnapshot({
    required this.preview,
    required this.categoryMappings,
    required this.description,
  });
}

/// Output of applying all safe automatic fixes in one tap.
class FixEverythingResult {
  final ImportPreviewData preview;
  final int fixedCount;
  final int skippedCount;

  const FixEverythingResult({
    required this.preview,
    required this.fixedCount,
    required this.skippedCount,
  });

  int get totalChanged => fixedCount + skippedCount;
}

/// Pure engine powering grouped 1-tap fixes, "Fix everything I can",
/// transfer inclusion, category mapping to Other, and per-row editing.
class ImportFixEngine {
  ImportFixEngine._();

  /// Groups all non-skipped error rows by root issue type.
  static List<ImportIssueGroup> buildIssueGroups(ImportPreviewData preview) {
    final errors = preview.errorRows;
    if (errors.isEmpty) return const [];

    final unknownType = <ImportRow>[];
    final negativeIncome = <ImportRow>[];
    final invalidDate = <ImportRow>[];
    final tooManyColumns = <ImportRow>[];
    final unclosedQuote = <ImportRow>[];
    final invalidAmount = <ImportRow>[];

    for (final row in errors) {
      if (row.isUnclosedQuote) {
        unclosedQuote.add(row);
      } else if (row.hasTooManyColumnsError) {
        tooManyColumns.add(row);
      } else if (row.hasNegativeIncomeError) {
        negativeIncome.add(row);
      } else if (row.hasInvalidDateError) {
        invalidDate.add(row);
      } else if (row.hasUnknownTypeError && !row.hasInvalidAmountError) {
        unknownType.add(row);
      } else {
        // Missing, invalid, or zero amount (or remaining non-auto-fixable errors)
        invalidAmount.add(row);
      }
    }

    return [
      if (unknownType.isNotEmpty)
        ImportIssueGroup(type: ImportIssueGroupType.unknownType, rows: unknownType),
      if (negativeIncome.isNotEmpty)
        ImportIssueGroup(
          type: ImportIssueGroupType.negativeIncome,
          rows: negativeIncome,
        ),
      if (invalidDate.isNotEmpty)
        ImportIssueGroup(type: ImportIssueGroupType.invalidDate, rows: invalidDate),
      if (invalidAmount.isNotEmpty)
        ImportIssueGroup(
          type: ImportIssueGroupType.invalidAmount,
          rows: invalidAmount,
        ),
      if (tooManyColumns.isNotEmpty)
        ImportIssueGroup(
          type: ImportIssueGroupType.tooManyColumns,
          rows: tooManyColumns,
        ),
      if (unclosedQuote.isNotEmpty)
        ImportIssueGroup(
          type: ImportIssueGroupType.unclosedQuote,
          rows: unclosedQuote,
        ),
    ];
  }

  /// Resolves unknown/missing type rows to 'expense', 'income', or 'skip'.
  static ImportPreviewData fixUnknownType(
    ImportPreviewData preview,
    String action, // 'expense' | 'income' | 'skip'
  ) {
    final newRows = preview.rows.map((r) {
      if (r.isSkippedByUser || r.isValid || !r.hasUnknownTypeError || r.isUnclosedQuote) {
        return r;
      }
      if (action == 'skip') {
        return r.copyWith(isSkippedByUser: true);
      }
      final remainingErrors = r.errors
          .where((e) =>
              !e.toLowerCase().contains('transaction type is missing') &&
              !e.toLowerCase().startsWith('unknown transaction type'))
          .toList();
      final rawCat = r.rawCategory ?? r.category ?? 'Other';
      final mapRes = CategoryMapper.map(rawCat, type: action);
      return r.copyWith(
        type: action,
        category: mapRes.mappedCategory,
        isTransfer: mapRes.isTransfer,
        errors: remainingErrors,
        hasUnknownTypeError: false,
        isUserEdited: true,
      );
    }).toList();

    return preview.copyWith(rows: newRows);
  }

  /// Fixes negative amounts with explicit Type income ('Treat as expense' or 'Skip').
  static ImportPreviewData fixNegativeIncome(
    ImportPreviewData preview, {
    required bool treatAsExpense,
  }) {
    final newRows = preview.rows.map((r) {
      if (r.isSkippedByUser || r.isValid || !r.hasNegativeIncomeError) {
        return r;
      }
      if (!treatAsExpense) {
        return r.copyWith(isSkippedByUser: true);
      }
      final remainingErrors = r.errors
          .where((e) => !e.toLowerCase().contains('negative amount is not valid for income'))
          .toList();
      final rawCat = r.rawCategory ?? r.category ?? 'Other';
      final mapRes = CategoryMapper.map(rawCat, type: 'expense');
      final warnings = [...r.warnings, 'Negative amount converted to positive for expense'];
      return r.copyWith(
        type: 'expense',
        category: mapRes.mappedCategory,
        isTransfer: mapRes.isTransfer,
        errors: remainingErrors,
        warnings: warnings,
        isUserEdited: true,
      );
    }).toList();

    return preview.copyWith(rows: newRows);
  }

  /// Fixes missing/invalid dates using a picked date, the previous valid row's date, or skipping.
  static ImportPreviewData fixInvalidDates(
    ImportPreviewData preview, {
    DateTime? pickedDate,
    bool usePreviousValidDate = false,
    bool skip = false,
  }) {
    DateTime? lastValidDate;
    final tomorrow = AppClock.now().add(const Duration(days: 1));
    final newRows = <ImportRow>[];

    for (final r in preview.rows) {
      if (!r.isSkippedByUser && r.date != null && !r.hasInvalidDateError) {
        lastValidDate = r.date;
      }
      if (r.isSkippedByUser || r.isValid || !r.hasInvalidDateError) {
        newRows.add(r);
        continue;
      }
      if (skip) {
        newRows.add(r.copyWith(isSkippedByUser: true));
        continue;
      }
      final targetDate = pickedDate ?? (usePreviousValidDate ? lastValidDate : null);
      if (targetDate == null) {
        newRows.add(r);
        continue;
      }
      final remainingErrors = r.errors
          .where((e) =>
              !e.toLowerCase().contains('date is missing') &&
              !e.toLowerCase().contains('invalid or unparseable date'))
          .toList();
      final isFuture = targetDate.isAfter(tomorrow);
      final warnings = List<String>.from(r.warnings);
      if (isFuture && !warnings.contains('Future date')) {
        warnings.add('Future date');
      }
      newRows.add(
        r.copyWith(
          date: targetDate,
          hasTime: r.date != null ? r.hasTime : false,
          isFutureDate: isFuture,
          errors: remainingErrors,
          warnings: warnings,
          isUserEdited: true,
        ),
      );
      lastValidDate = targetDate;
    }

    return preview.copyWith(rows: newRows);
  }

  /// Skips rows with missing, invalid, or zero amounts (no safe auto-fix).
  static ImportPreviewData skipInvalidAmounts(ImportPreviewData preview) {
    final newRows = preview.rows.map((r) {
      if (r.isSkippedByUser || r.isValid || !r.hasInvalidAmountError) {
        return r;
      }
      return r.copyWith(isSkippedByUser: true);
    }).toList();
    return preview.copyWith(rows: newRows);
  }

  /// Resolves "too many columns" errors by merging trailing cells into Note or skipping.
  static ImportPreviewData fixTooManyColumns(
    ImportPreviewData preview, {
    required bool mergeIntoNote,
  }) {
    final newRows = preview.rows.map((r) {
      if (r.isSkippedByUser || r.isValid || !r.hasTooManyColumnsError) {
        return r;
      }
      if (!mergeIntoNote) {
        return r.copyWith(isSkippedByUser: true);
      }
      final remainingErrors = r.errors
          .where((e) => !e.toLowerCase().startsWith('too many columns'))
          .toList();
      final mergedParts = <String>[
        if (r.note != null && r.note!.trim().isNotEmpty) r.note!.trim(),
        ...r.extraCells.where((e) => e.trim().isNotEmpty),
      ];
      var mergedNote = mergedParts.join(', ');
      final warnings = List<String>.from(r.warnings);
      if (mergedNote.length > RowMapper.maxNoteLength) {
        mergedNote = mergedNote.substring(0, RowMapper.maxNoteLength);
        if (!warnings.contains('Note truncated to ${RowMapper.maxNoteLength} characters')) {
          warnings.add('Note truncated to ${RowMapper.maxNoteLength} characters');
        }
      }
      return r.copyWith(
        note: mergedNote.isNotEmpty ? mergedNote : null,
        errors: remainingErrors,
        warnings: warnings,
        extraCells: const [],
        isUserEdited: true,
      );
    }).toList();
    return preview.copyWith(rows: newRows);
  }

  /// Skips damaged unclosed-quote rows so intact rows can be imported safely.
  static ImportPreviewData skipUnclosedQuote(ImportPreviewData preview) {
    final newRows = preview.rows.map((r) {
      if (r.isSkippedByUser || !r.isUnclosedQuote) return r;
      return r.copyWith(isSkippedByUser: true);
    }).toList();
    return ImportPreviewData(
      format: preview.format,
      delimiter: preview.delimiter,
      dateFormatPreference: preview.dateFormatPreference,
      encoding: preview.encoding,
      rawBytes: preview.rawBytes,
      rows: newRows,
      skippedRows: preview.skippedRows,
      detectedWallets: preview.detectedWallets,
      detectedCurrencies: preview.detectedCurrencies,
      categoryMappings: preview.categoryMappings,
      columnMap: preview.columnMap,
      rawHeaders: preview.rawHeaders,
      confidence: preview.confidence,
      skippedPreambleRows: preview.skippedPreambleRows,
      defaultedToOtherCount: preview.defaultedToOtherCount,
      unclosedQuoteRowIndex: null,
      tiedEncodings: preview.tiedEncodings,
      dateAmbiguity: preview.dateAmbiguity,
      numberConvention: preview.numberConvention,
      isHeaderAssumed: preview.isHeaderAssumed,
    );
  }

  /// Converts skipped transfer row(s) to expense/income, or keeps skipped.
  static ImportPreviewData setTransferInclusion(
    ImportPreviewData preview, {
    required bool keepSkipped,
    String asType = 'expense',
    int? singleRowIndex,
  }) {
    final newRows = preview.rows.map((r) {
      if (singleRowIndex != null && r.rawRowIndex != singleRowIndex) {
        return r;
      }
      if (!r.isTransfer && singleRowIndex == null) return r;
      if (keepSkipped) {
        return r.copyWith(isTransfer: true);
      }
      final cleanCat = (r.category == null || r.category == 'Transfer')
          ? 'Other'
          : r.category!;
      return r.copyWith(
        isTransfer: false,
        type: asType,
        category: cleanCat,
        isUserEdited: true,
      );
    }).toList();
    return preview.copyWith(rows: newRows);
  }

  /// Maps all unmatched custom categories to 'Other' (type-safe).
  static ImportPreviewData putAllUnmatchedInOther(ImportPreviewData preview) {
    final updatedMappings = Map<String, String>.from(preview.categoryMappings);
    int newOtherCount = 0;

    for (final unmatchedRaw in preview.newCategoriesToCreate) {
      updatedMappings[unmatchedRaw] = 'Other';
    }

    final newRows = preview.rows.map((r) {
      if (r.isSkippedByUser || !r.isValid || r.isTransfer) return r;
      final rowType = r.type ?? 'expense';
      final canon = rowType == 'income'
          ? CategoryMapper.canonicalIncomeCategories
          : CategoryMapper.canonicalExpenseCategories;
      final currentCat = r.category ?? 'Other';
      final rawCat = r.rawCategory?.trim() ?? '';
      if (!canon.contains(currentCat)) {
        final rawKey = rawCat.isNotEmpty ? rawCat : currentCat;
        updatedMappings[rawKey] = 'Other';
        newOtherCount++;
        return r.copyWith(category: 'Other');
      }
      if (rawCat.isNotEmpty &&
          rawCat.toLowerCase() != 'other' &&
          currentCat == 'Other') {
        updatedMappings[rawCat] = 'Other';
        newOtherCount++;
      }
      return r;
    }).toList();

    return preview.copyWith(
      rows: newRows,
      categoryMappings: updatedMappings,
      defaultedToOtherCount: preview.defaultedToOtherCount + newOtherCount,
    );
  }

  /// Applies a manual edit from the "Edit row" sheet with full model validation.
  static ImportPreviewData applyRowEdit(
    ImportPreviewData preview,
    int rawRowIndex,
    ImportRowEdit edit,
  ) {
    final safeType = edit.type.toLowerCase().trim() == 'income'
        ? 'income'
        : 'expense';
    final cleanCatRes = CsvTextUtils.cleanCategory(
      edit.category.isNotEmpty ? edit.category : 'Other',
      maxLength: RowMapper.maxCategoryLength,
    );
    final catName = cleanCatRes.clean.isNotEmpty ? cleanCatRes.clean : 'Other';
    var cleanNote = edit.note == null
        ? null
        : CsvTextUtils.stripInvisibleEnds(edit.note!);
    if (cleanNote != null && cleanNote.length > RowMapper.maxNoteLength) {
      cleanNote = cleanNote.substring(0, RowMapper.maxNoteLength);
    }
    if (cleanNote != null && cleanNote.isEmpty) cleanNote = null;

    final validAmount = edit.amount > 0 && edit.amount <= CsvAmountParser.maxAllowedAmount;
    final errors = <String>[
      if (!validAmount) 'Invalid or missing amount: "${edit.amount}"',
    ];
    final tomorrow = AppClock.now().add(const Duration(days: 1));
    final isFuture = edit.date.isAfter(tomorrow);

    final newRows = preview.rows.map((r) {
      if (r.rawRowIndex != rawRowIndex) return r;
      return r.copyWith(
        date: edit.date,
        hasTime: edit.hasTime,
        amount: edit.amount,
        type: safeType,
        category: catName,
        rawCategory: catName,
        note: cleanNote,
        isTransfer: false,
        isFutureDate: isFuture,
        errors: errors,
        hasUnknownTypeError: false,
        isUnclosedQuote: false,
        isSkippedByUser: false,
        isUserEdited: true,
        extraCells: const [],
      );
    }).toList();

    return preview.copyWith(rows: newRows);
  }

  /// Applies every non-interactive safe automatic fix in one tap.
  static FixEverythingResult fixEverythingSafe(ImportPreviewData preview) {
    final beforeErrors = preview.errorRowsCount;
    final beforeSkipped = preview.userSkippedRowsCount;

    var current = fixNegativeIncome(preview, treatAsExpense: true);
    current = fixTooManyColumns(current, mergeIntoNote: true);
    current = fixUnknownType(current, 'expense');
    current = skipUnclosedQuote(current);
    current = fixInvalidDates(current, usePreviousValidDate: true);

    final skippedDelta = current.userSkippedRowsCount - beforeSkipped;
    final resolvedTotal = beforeErrors - current.errorRowsCount;
    final fixedCount = (resolvedTotal - skippedDelta).clamp(0, beforeErrors);

    return FixEverythingResult(
      preview: current,
      fixedCount: fixedCount,
      skippedCount: skippedDelta.clamp(0, beforeErrors),
    );
  }
}
