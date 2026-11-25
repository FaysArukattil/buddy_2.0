// lib/views/widgets/import_csv/import_categories_and_extras_cards.dart
import 'package:flutter/material.dart';
import '../../../services/csv_import/category_mapper.dart';
import '../../../services/csv_import/csv_models.dart';
import '../../../services/locale_service.dart';
import '../../../utils/colors.dart';
import '../adaptive_label.dart';
import 'import_transaction_tile.dart';

/// Clean Categories card showing new categories to create + "Put all unmatched in Other".
class ImportCategoriesCard extends StatelessWidget {
  final ImportPreviewData preview;
  final Map<String, String> customMappings;
  final VoidCallback onOpenMappingSheet;
  final VoidCallback onPutAllUnmatchedInOther;

  const ImportCategoriesCard({
    super.key,
    required this.preview,
    required this.customMappings,
    required this.onOpenMappingSheet,
    required this.onPutAllUnmatchedInOther,
  });

  int _effectiveNewCategoriesCount() {
    final activeNew = <String>{};
    for (final cat in preview.newCategoriesToCreate) {
      final mapped = customMappings[cat];
      if (mapped == null || mapped.trim() == cat.trim()) {
        activeNew.add(cat);
      }
    }
    return activeNew.length;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final newCount = _effectiveNewCategoriesCount();

    return Container(
      key: const ValueKey('import_categories_card'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardOf(context),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.borderOf(context),
          width: 0.9,
        ),
        boxShadow: AppColors.cardShadowOf(context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.category_outlined,
                  color: AppColors.primary,
                  size: 19,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.csv_import_category_mapping_title,
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimaryOf(context),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.csv_import_new_categories_summary(newCount),
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: newCount > 0
                                ? AppColors.primary
                                : AppColors.textSecondaryOf(context),
                          ),
                        ),
                      ],
                    ),
                    TextButton(
                      key: const ValueKey('category_mapping_button'),
                      onPressed: onOpenMappingSheet,
                      child: Text(
                        l10n.common_edit,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (newCount > 0) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: preview.newCategoriesToCreate
                  .where(
                    (c) =>
                        customMappings[c] == null ||
                        customMappings[c]!.trim() == c.trim(),
                  )
                  .take(6)
                  .map(
                    (c) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        c,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48),
                child: OutlinedButton(
                  key: const ValueKey('put_all_other_button'),
                  onPressed: onPutAllUnmatchedInOther,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textPrimaryOf(context),
                    side: BorderSide(color: AppColors.borderOf(context)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: AdaptiveLabel(
                    text: l10n.csv_import_put_all_other,
                    shortText: l10n.csv_import_put_all_other_short,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Transfers card shown when CSV contains transfer rows (skipped by default),
/// allowing Keep skipped, Import as expense, Import as income, or per-row tap.
class ImportTransfersCard extends StatefulWidget {
  final List<ImportRow> transferRows;
  final Map<String, String> categoryMappings;
  final VoidCallback onKeepSkipped;
  final VoidCallback onImportAsExpense;
  final VoidCallback onImportAsIncome;
  final ValueChanged<ImportRow> onTapRow;

  const ImportTransfersCard({
    super.key,
    required this.transferRows,
    required this.categoryMappings,
    required this.onKeepSkipped,
    required this.onImportAsExpense,
    required this.onImportAsIncome,
    required this.onTapRow,
  });

  @override
  State<ImportTransfersCard> createState() => _ImportTransfersCardState();
}

class _ImportTransfersCardState extends State<ImportTransfersCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final activeSkipped = widget.transferRows.where((r) => r.isTransfer).toList();
    if (activeSkipped.isEmpty) return const SizedBox.shrink();

    return Container(
      key: const ValueKey('import_transfers_card'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardOf(context),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderOf(context), width: 0.9),
        boxShadow: AppColors.cardShadowOf(context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            borderRadius: BorderRadius.circular(8),
            child: Row(
              children: [
                Icon(
                  Icons.swap_horiz_rounded,
                  color: AppColors.textSecondaryOf(context),
                  size: 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.csv_import_transfers_title(activeSkipped.length),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimaryOf(context),
                    ),
                  ),
                ),
                Icon(
                  _expanded
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  color: AppColors.textSecondaryOf(context),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton(
                key: const ValueKey('transfers_keep_skipped_btn'),
                onPressed: widget.onKeepSkipped,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.textSecondaryOf(context),
                  side: BorderSide(color: AppColors.borderOf(context)),
                  minimumSize: const Size(48, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  l10n.csv_import_action_keep_skipped,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              OutlinedButton(
                key: const ValueKey('transfers_as_expense_btn'),
                onPressed: widget.onImportAsExpense,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.expense,
                  side: BorderSide(
                    color: AppColors.expense.withValues(alpha: 0.45),
                  ),
                  minimumSize: const Size(48, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  l10n.csv_import_action_as_expense,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              OutlinedButton(
                key: const ValueKey('transfers_as_income_btn'),
                onPressed: widget.onImportAsIncome,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.income,
                  side: BorderSide(
                    color: AppColors.income.withValues(alpha: 0.45),
                  ),
                  minimumSize: const Size(48, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  l10n.csv_import_action_as_income,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          if (_expanded) ...[
            const SizedBox(height: 10),
            const Divider(height: 1),
            const SizedBox(height: 8),
            ...activeSkipped.map(
              (r) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: ImportTransactionTile(
                  row: r,
                  mappedCategoryOverride:
                      widget.categoryMappings[r.rawCategory] ?? r.category,
                  onTap: () => widget.onTapRow(r),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Quiet Duplicates card collapsed by default with toggle to import anyway.
class ImportDuplicatesCard extends StatefulWidget {
  final List<ImportRow> duplicateRows;
  final Map<String, String> categoryMappings;
  final bool importDuplicatesAnyway;
  final ValueChanged<bool> onChanged;
  final ValueChanged<ImportRow> onTapRow;

  const ImportDuplicatesCard({
    super.key,
    required this.duplicateRows,
    required this.categoryMappings,
    required this.importDuplicatesAnyway,
    required this.onChanged,
    required this.onTapRow,
  });

  @override
  State<ImportDuplicatesCard> createState() => _ImportDuplicatesCardState();
}

class _ImportDuplicatesCardState extends State<ImportDuplicatesCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (widget.duplicateRows.isEmpty) return const SizedBox.shrink();

    return Container(
      key: const ValueKey('import_duplicates_card'),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.cardOf(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFD97706).withValues(alpha: 0.35),
          width: 0.8,
        ),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  const Icon(
                    Icons.copy_all_rounded,
                    size: 18,
                    color: Color(0xFFD97706),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      l10n.csv_import_duplicates_quiet_title(
                        widget.duplicateRows.length,
                      ),
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimaryOf(context),
                      ),
                    ),
                  ),
                  Switch.adaptive(
                    key: const ValueKey('duplicates_toggle_switch'),
                    value: widget.importDuplicatesAnyway,
                    activeTrackColor: AppColors.primary,
                    onChanged: widget.onChanged,
                  ),
                  Icon(
                    _expanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: AppColors.textSecondaryOf(context),
                  ),
                ],
              ),
            ),
          ),
          if (_expanded) ...[
            const Divider(height: 1),
            const SizedBox(height: 8),
            ...widget.duplicateRows.take(20).map(
                  (r) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: ImportTransactionTile(
                      row: r,
                      mappedCategoryOverride:
                          widget.categoryMappings[r.rawCategory] ?? r.category,
                      onTap: () => widget.onTapRow(r),
                    ),
                  ),
                ),
          ],
        ],
      ),
    );
  }
}

/// Bottom sheet for remapping source categories to Buddy categories.
class ImportCategoryMappingSheet extends StatefulWidget {
  final List<String> sourceExpenseCategories;
  final List<String> sourceIncomeCategories;
  final List<String> userExpenseCategories;
  final List<String> userIncomeCategories;
  final Map<String, String> currentMappings;

  const ImportCategoryMappingSheet({
    super.key,
    required this.sourceExpenseCategories,
    required this.sourceIncomeCategories,
    required this.userExpenseCategories,
    required this.userIncomeCategories,
    required this.currentMappings,
  });

  @override
  State<ImportCategoryMappingSheet> createState() =>
      _ImportCategoryMappingSheetState();
}

class _ImportCategoryMappingSheetState
    extends State<ImportCategoryMappingSheet> {
  late Map<String, String> _mappings;
  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _mappings = Map<String, String>.from(widget.currentMappings);
    for (final cat in widget.sourceExpenseCategories) {
      _mappings.putIfAbsent(
        cat,
        () => CategoryMapper.map(
          cat,
          type: 'expense',
          userCategories: widget.userExpenseCategories,
        ).mappedCategory,
      );
    }
    for (final cat in widget.sourceIncomeCategories) {
      _mappings.putIfAbsent(
        cat,
        () => CategoryMapper.map(
          cat,
          type: 'income',
          userCategories: widget.userIncomeCategories,
        ).mappedCategory,
      );
    }
    if (widget.sourceExpenseCategories.isEmpty &&
        widget.sourceIncomeCategories.isNotEmpty) {
      _selectedTabIndex = 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isDark = AppColors.isDark(context);
    final isExpenseTab = _selectedTabIndex == 0;
    final currentSourceList = isExpenseTab
        ? widget.sourceExpenseCategories
        : widget.sourceIncomeCategories;
    final currentTargetList = isExpenseTab
        ? widget.userExpenseCategories
        : widget.userIncomeCategories;
    final currentType = isExpenseTab ? 'expense' : 'income';

    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      padding: EdgeInsets.fromLTRB(
        20,
        16,
        20,
        16 + MediaQuery.paddingOf(context).bottom,
      ),
      decoration: BoxDecoration(
        color: AppColors.cardOf(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.csv_import_category_mapping_title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimaryOf(context),
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            l10n.csv_import_category_mapping_subtitle,
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textSecondaryOf(context),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _buildTabButton(
                  title:
                      '${l10n.csv_import_cat_mapping_expense_section} (${widget.sourceExpenseCategories.length})',
                  isSelected: isExpenseTab,
                  onTap: () => setState(() => _selectedTabIndex = 0),
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildTabButton(
                  title:
                      '${l10n.csv_import_cat_mapping_income_section} (${widget.sourceIncomeCategories.length})',
                  isSelected: !isExpenseTab,
                  onTap: () => setState(() => _selectedTabIndex = 1),
                  isDark: isDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Expanded(
            child: currentSourceList.isEmpty
                ? Center(
                    child: Text(
                      l10n.csv_import_no_categories_type,
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondaryOf(context),
                      ),
                    ),
                  )
                : ListView.separated(
                    itemCount: currentSourceList.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (ctx, idx) {
                      final sourceCat = currentSourceList[idx];
                      final matchResult = CategoryMapper.map(
                        sourceCat,
                        type: currentType,
                        userCategories: currentTargetList,
                      );
                      final currentMapped =
                          _mappings[sourceCat] ?? matchResult.mappedCategory;
                      final availableOptions = <String>{
                        ...currentTargetList,
                        'Other',
                        currentMapped,
                      }.toList()..sort();

                      String statusText;
                      Color statusColor;
                      if (matchResult.isExactMatch) {
                        statusText = l10n.csv_import_cat_status_exact;
                        statusColor = AppColors.income;
                      } else if (matchResult.isAliasMatch) {
                        statusText = l10n.csv_import_cat_status_alias;
                        statusColor = AppColors.info;
                      } else {
                        statusText = l10n.csv_import_cat_status_unmatched;
                        statusColor = Colors.amber.shade700;
                      }

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 5,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    sourceCat,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textPrimaryOf(context),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: statusColor.withValues(alpha: 0.14),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      statusText,
                                      style: TextStyle(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w700,
                                        color: statusColor,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.arrow_forward_rounded,
                              size: 16,
                              color: Colors.grey,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              flex: 6,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? Colors.white.withValues(alpha: 0.05)
                                      : const Color(0xFFF1F5F9),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: AppColors.borderOf(context),
                                    width: 0.8,
                                  ),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: availableOptions.contains(currentMapped)
                                        ? currentMapped
                                        : 'Other',
                                    isExpanded: true,
                                    dropdownColor: AppColors.cardOf(context),
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textPrimaryOf(context),
                                    ),
                                    items: availableOptions
                                        .map(
                                          (cat) => DropdownMenuItem(
                                            value: cat,
                                            child: Text(
                                              cat,
                                              maxLines: 1,
                                              overflow: TextOverflow
                                                  .ellipsis, // ellipsis-ok: user data
                                            ),
                                          ),
                                        )
                                        .toList(),
                                    onChanged: (newCat) {
                                      if (newCat != null) {
                                        setState(() {
                                          _mappings[sourceCat] = newCat;
                                        });
                                      }
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context, _mappings),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: AdaptiveLabel(
                  text: l10n.common_save,
                  shortText: l10n.common_save_short,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary
              : (isDark
                  ? Colors.white.withValues(alpha: 0.05)
                  : const Color(0xFFF1F5F9)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: isSelected
                ? Colors.white
                : AppColors.textSecondaryOf(context),
          ),
        ),
      ),
    );
  }
}
