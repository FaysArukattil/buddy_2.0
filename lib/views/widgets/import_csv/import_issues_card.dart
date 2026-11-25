// lib/views/widgets/import_csv/import_issues_card.dart
import 'package:flutter/material.dart';
import '../../../services/csv_import/csv_models.dart';
import '../../../services/csv_import/import_fix_engine.dart';
import '../../../services/locale_service.dart';
import '../../../utils/app_clock.dart';
import '../../../utils/colors.dart';
import '../adaptive_label.dart';
import 'import_transaction_tile.dart';

/// Card rendering grouped 1-tap fixable issues, "Fix everything I can",
/// expandable small adjustments, and quiet informational structural skipped count.
class ImportIssuesSection extends StatefulWidget {
  final ImportPreviewData preview;
  final List<ImportIssueGroup> issueGroups;
  final Map<String, String> categoryMappings;
  final VoidCallback onFixEverything;
  final ValueChanged<String> onFixUnknownType;
  final VoidCallback onTreatNegativeIncomeAsExpense;
  final VoidCallback onSkipNegativeIncome;
  final ValueChanged<DateTime> onPickDateForInvalidDates;
  final VoidCallback onUsePreviousValidDate;
  final VoidCallback onSkipInvalidDates;
  final VoidCallback onSkipInvalidAmounts;
  final VoidCallback onMergeTooManyColumns;
  final VoidCallback onSkipTooManyColumns;
  final VoidCallback onSkipUnclosedQuote;
  final VoidCallback onCancelFile;
  final ValueChanged<ImportRow> onTapRow;
  final VoidCallback? onTapStructuralSkipped;

  const ImportIssuesSection({
    super.key,
    required this.preview,
    required this.issueGroups,
    required this.categoryMappings,
    required this.onFixEverything,
    required this.onFixUnknownType,
    required this.onTreatNegativeIncomeAsExpense,
    required this.onSkipNegativeIncome,
    required this.onPickDateForInvalidDates,
    required this.onUsePreviousValidDate,
    required this.onSkipInvalidDates,
    required this.onSkipInvalidAmounts,
    required this.onMergeTooManyColumns,
    required this.onSkipTooManyColumns,
    required this.onSkipUnclosedQuote,
    required this.onCancelFile,
    required this.onTapRow,
    this.onTapStructuralSkipped,
  });

  @override
  State<ImportIssuesSection> createState() => _ImportIssuesSectionState();
}

class _ImportIssuesSectionState extends State<ImportIssuesSection> {
  final Set<ImportIssueGroupType> _expandedGroups = {};
  bool _adjustmentsExpanded = false;

  bool get _hasSafeFixes {
    return widget.issueGroups.any(
      (g) => g.type != ImportIssueGroupType.invalidAmount || g.count > 0,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isDark = AppColors.isDark(context);
    final minorRows = widget.preview.minorAdjustmentRows;
    final structuralCount = widget.preview.structuralSkippedCount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.issueGroups.isNotEmpty) ...[
          Container(
            decoration: BoxDecoration(
              color: AppColors.cardOf(context),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: AppColors.expense.withValues(alpha: 0.35),
                width: 1,
              ),
              boxShadow: AppColors.cardShadowOf(context),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: AppColors.expense.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.warning_amber_rounded,
                        color: AppColors.expense,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '${l10n.csv_import_status_attention} (${widget.preview.errorRowsCount})',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimaryOf(context),
                        ),
                      ),
                    ),
                  ],
                ),
                if (_hasSafeFixes) ...[
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 48),
                      child: ElevatedButton(
                        key: const ValueKey('fix_everything_button'),
                        onPressed: widget.onFixEverything,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.auto_fix_high_rounded, size: 18),
                            const SizedBox(width: 8),
                            Flexible(
                              child: AdaptiveLabel(
                                text: l10n.csv_import_fix_everything,
                                shortText: l10n.csv_import_fix_everything_short,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                ...widget.issueGroups.map((group) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _buildGroupCard(context, group, isDark),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],

        if (minorRows.isNotEmpty) ...[
          _buildExpandableInfoTile(
            context: context,
            key: const ValueKey('small_adjustments_card'),
            icon: Icons.tune_rounded,
            accentColor: const Color(0xFFD97706),
            title: l10n.csv_import_small_adjustments_title(minorRows.length),
            expanded: _adjustmentsExpanded,
            onToggle: () => setState(() {
              _adjustmentsExpanded = !_adjustmentsExpanded;
            }),
            children: minorRows
                .map(
                  (r) => ImportTransactionTile(
                    row: r,
                    mappedCategoryOverride:
                        widget.categoryMappings[r.rawCategory] ?? r.category,
                    onTap: () => widget.onTapRow(r),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 10),
        ],

        if (structuralCount > 0)
          Material(
            color: Colors.transparent,
            child: InkWell(
              key: const ValueKey('structural_ignored_tile'),
              onTap: widget.onTapStructuralSkipped,
              borderRadius: BorderRadius.circular(14),
              child: Container(
                constraints: const BoxConstraints(minHeight: 48),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.04)
                      : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.layers_clear_outlined,
                      size: 18,
                      color: AppColors.textSecondaryOf(context),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.csv_import_structural_ignored_title(
                          structuralCount,
                        ),
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondaryOf(context),
                        ),
                      ),
                    ),
                    if (widget.onTapStructuralSkipped != null)
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: AppColors.textSecondaryOf(context),
                      ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildGroupCard(
    BuildContext context,
    ImportIssueGroup group,
    bool isDark,
  ) {
    final l10n = context.l10n;
    final isExpanded = _expandedGroups.contains(group.type);

    String title;
    String desc;
    switch (group.type) {
      case ImportIssueGroupType.unknownType:
        title = l10n.csv_import_issue_unknown_type_title(group.count);
        desc = l10n.csv_import_issue_unknown_type_desc;
        break;
      case ImportIssueGroupType.negativeIncome:
        title = l10n.csv_import_issue_neg_income_title(group.count);
        desc = l10n.csv_import_issue_neg_income_desc;
        break;
      case ImportIssueGroupType.invalidDate:
        title = l10n.csv_import_issue_bad_date_title(group.count);
        desc = l10n.csv_import_issue_bad_date_desc;
        break;
      case ImportIssueGroupType.invalidAmount:
        title = l10n.csv_import_issue_bad_amount_title(group.count);
        desc = l10n.csv_import_issue_bad_amount_desc;
        break;
      case ImportIssueGroupType.tooManyColumns:
        title = l10n.csv_import_issue_extra_cols_title(group.count);
        desc = l10n.csv_import_issue_extra_cols_desc;
        break;
      case ImportIssueGroupType.unclosedQuote:
        title = l10n.csv_import_issue_unclosed_quote_title(group.count);
        desc = l10n.csv_import_issue_unclosed_quote_desc;
        break;
    }

    return Container(
      key: ValueKey('issue_group_${group.type.name}'),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.04)
            : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.borderOf(context),
          width: 0.8,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () => setState(() {
              if (isExpanded) {
                _expandedGroups.remove(group.type);
              } else {
                _expandedGroups.add(group.type);
              }
            }),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimaryOf(context),
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          desc,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondaryOf(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: AppColors.textSecondaryOf(context),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          _buildGroupActions(context, group),
          if (isExpanded) ...[
            const SizedBox(height: 10),
            const Divider(height: 1),
            const SizedBox(height: 8),
            ...group.rows.map(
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

  Widget _buildGroupActions(BuildContext context, ImportIssueGroup group) {
    final l10n = context.l10n;
    switch (group.type) {
      case ImportIssueGroupType.unknownType:
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _actionPill(
              context: context,
              key: const ValueKey('group_unknown_expense_btn'),
              label: l10n.csv_import_action_expense,
              color: AppColors.expense,
              onTap: () => widget.onFixUnknownType('expense'),
            ),
            _actionPill(
              context: context,
              key: const ValueKey('group_unknown_income_btn'),
              label: l10n.csv_import_action_income,
              color: AppColors.income,
              onTap: () => widget.onFixUnknownType('income'),
            ),
            _actionPill(
              context: context,
              key: const ValueKey('group_unknown_skip_btn'),
              label: l10n.csv_import_action_skip_these,
              color: AppColors.textSecondaryOf(context),
              onTap: () => widget.onFixUnknownType('skip'),
            ),
          ],
        );

      case ImportIssueGroupType.negativeIncome:
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _actionPill(
              context: context,
              key: const ValueKey('group_neg_income_expense_btn'),
              label: l10n.csv_import_action_treat_expense,
              color: AppColors.primary,
              onTap: widget.onTreatNegativeIncomeAsExpense,
            ),
            _actionPill(
              context: context,
              key: const ValueKey('group_neg_income_skip_btn'),
              label: l10n.csv_import_action_skip_these,
              color: AppColors.textSecondaryOf(context),
              onTap: widget.onSkipNegativeIncome,
            ),
          ],
        );

      case ImportIssueGroupType.invalidDate:
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _actionPill(
              context: context,
              key: const ValueKey('group_bad_date_pick_btn'),
              label: l10n.csv_import_action_pick_date,
              color: AppColors.primary,
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: AppClock.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (picked != null) {
                  widget.onPickDateForInvalidDates(picked);
                }
              },
            ),
            _actionPill(
              context: context,
              key: const ValueKey('group_bad_date_prev_btn'),
              label: l10n.csv_import_action_prev_date,
              color: AppColors.info,
              onTap: widget.onUsePreviousValidDate,
            ),
            _actionPill(
              context: context,
              key: const ValueKey('group_bad_date_skip_btn'),
              label: l10n.csv_import_action_skip_these,
              color: AppColors.textSecondaryOf(context),
              onTap: widget.onSkipInvalidDates,
            ),
          ],
        );

      case ImportIssueGroupType.invalidAmount:
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _actionPill(
              context: context,
              key: const ValueKey('group_bad_amount_skip_btn'),
              label: l10n.csv_import_action_skip_these,
              color: AppColors.textSecondaryOf(context),
              onTap: widget.onSkipInvalidAmounts,
            ),
          ],
        );

      case ImportIssueGroupType.tooManyColumns:
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _actionPill(
              context: context,
              key: const ValueKey('group_extra_cols_merge_btn'),
              label: l10n.csv_import_action_merge_note,
              color: AppColors.primary,
              onTap: widget.onMergeTooManyColumns,
            ),
            _actionPill(
              context: context,
              key: const ValueKey('group_extra_cols_skip_btn'),
              label: l10n.csv_import_action_skip_these,
              color: AppColors.textSecondaryOf(context),
              onTap: widget.onSkipTooManyColumns,
            ),
          ],
        );

      case ImportIssueGroupType.unclosedQuote:
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _actionPill(
              context: context,
              key: const ValueKey('group_unclosed_skip_btn'),
              label: l10n.csv_import_action_skip_damaged,
              color: AppColors.expense,
              onTap: widget.onSkipUnclosedQuote,
            ),
            _actionPill(
              context: context,
              key: const ValueKey('group_unclosed_cancel_btn'),
              label: l10n.csv_import_action_cancel_file,
              color: AppColors.textSecondaryOf(context),
              onTap: widget.onCancelFile,
            ),
          ],
        );
    }
  }

  Widget _actionPill({
    required BuildContext context,
    required Key key,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return OutlinedButton(
      key: key,
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        side: BorderSide(color: color.withValues(alpha: 0.45)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        minimumSize: const Size(48, 48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildExpandableInfoTile({
    required BuildContext context,
    required Key key,
    required IconData icon,
    required Color accentColor,
    required String title,
    required bool expanded,
    required VoidCallback onToggle,
    required List<Widget> children,
  }) {
    return Container(
      key: key,
      decoration: BoxDecoration(
        color: AppColors.cardOf(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: accentColor.withValues(alpha: 0.35),
          width: 0.8,
        ),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: onToggle,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Icon(icon, size: 18, color: accentColor),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimaryOf(context),
                      ),
                    ),
                  ),
                  Icon(
                    expanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: AppColors.textSecondaryOf(context),
                  ),
                ],
              ),
            ),
          ),
          if (expanded) ...[
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: children
                    .map(
                      (c) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: c,
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
