// lib/views/widgets/import_csv/import_match_columns_view.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../services/locale_service.dart';
import '../../../utils/app_snackbar.dart';
import '../../../utils/colors.dart';
import '../adaptive_label.dart';

/// Friendly LOW-confidence column matching screen showing each column header,
/// up to 3 sample values, and plain-language role options ("This is the Date", etc.).
class ImportMatchColumnsView extends StatefulWidget {
  final List<String> rawHeaders;
  final Map<String, int> initialColumnMap;
  final List<List<String>> sampleRows;
  final VoidCallback onBack;
  final ValueChanged<Map<String, int>> onApply;

  const ImportMatchColumnsView({
    super.key,
    required this.rawHeaders,
    required this.initialColumnMap,
    required this.sampleRows,
    required this.onBack,
    required this.onApply,
  });

  @override
  State<ImportMatchColumnsView> createState() => _ImportMatchColumnsViewState();
}

class _ImportMatchColumnsViewState extends State<ImportMatchColumnsView> {
  late Map<int, String> _assignments;

  @override
  void initState() {
    super.initState();
    _assignments = {};
    for (int i = 0; i < widget.rawHeaders.length; i++) {
      _assignments[i] = 'ignore';
    }
    widget.initialColumnMap.forEach((fieldKey, colIndex) {
      if (colIndex >= 0 && colIndex < widget.rawHeaders.length) {
        _assignments[colIndex] = fieldKey;
      }
    });
  }

  List<String> _samplesForColumn(int colIndex) {
    final samples = <String>[];
    for (final row in widget.sampleRows) {
      if (colIndex < row.length) {
        final v = row[colIndex].trim();
        if (v.isNotEmpty && !samples.contains(v)) {
          samples.add(v);
        }
      }
      if (samples.length == 3) break;
    }
    return samples;
  }

  void _submit() {
    final newMap = <String, int>{};
    _assignments.forEach((colIndex, fieldKey) {
      if (fieldKey != 'ignore') {
        newMap[fieldKey] = colIndex;
      }
    });

    final hasDate = newMap.containsKey('date');
    final hasAmount = newMap.containsKey('amount') ||
        (newMap.containsKey('incomeAmount') &&
            newMap.containsKey('expenseAmount'));

    if (!hasDate || !hasAmount) {
      AppSnackbar.showWarning(
        context,
        context.l10n.csv_import_column_required_error,
      );
      return;
    }

    HapticFeedback.lightImpact();
    widget.onApply(newMap);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    final roleOptions = <MapEntry<String, String>>[
      MapEntry('date', l10n.csv_import_match_this_is(l10n.csv_import_column_col_date)),
      MapEntry('time', l10n.csv_import_match_this_is(l10n.csv_import_column_col_time)),
      MapEntry('amount', l10n.csv_import_match_this_is(l10n.csv_import_column_col_amount)),
      MapEntry('incomeAmount', l10n.csv_import_match_this_is(l10n.csv_import_column_col_income)),
      MapEntry('expenseAmount', l10n.csv_import_match_this_is(l10n.csv_import_column_col_expense)),
      MapEntry('type', l10n.csv_import_match_this_is(l10n.csv_import_column_col_type)),
      MapEntry('category', l10n.csv_import_match_this_is(l10n.csv_import_column_col_category)),
      MapEntry('note', l10n.csv_import_match_this_is(l10n.csv_import_column_col_note)),
      MapEntry('wallet', l10n.csv_import_column_col_wallet),
      MapEntry('currency', l10n.csv_import_column_col_currency),
      MapEntry('ignore', l10n.csv_import_column_col_ignore),
    ];

    return Scaffold(
      key: const ValueKey('match_columns_screen'),
      backgroundColor: AppColors.backgroundOf(context),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: widget.onBack,
        ),
        title: Text(
          l10n.csv_import_match_title,
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimaryOf(context),
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: Text(
              l10n.csv_import_match_subtitle,
              style: TextStyle(
                fontSize: 13.5,
                color: AppColors.textSecondaryOf(context),
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
              itemCount: widget.rawHeaders.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, idx) {
                final title = widget.rawHeaders[idx].trim().isNotEmpty
                    ? widget.rawHeaders[idx].trim()
                    : '${l10n.csv_import_column_col_ignore} #${idx + 1}';
                final samples = _samplesForColumn(idx);
                final currentRole = _assignments[idx] ?? 'ignore';

                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.cardOf(context),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: currentRole == 'ignore'
                          ? AppColors.borderOf(context)
                          : AppColors.primary.withValues(alpha: 0.45),
                    ),
                    boxShadow: AppColors.cardShadowOf(context),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimaryOf(context),
                        ),
                      ),
                      if (samples.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          l10n.csv_import_sample_values_label(samples.join(' • ')),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis, // ellipsis-ok: user data
                          style: TextStyle(
                            fontSize: 12.5,
                            color: AppColors.textSecondaryOf(context),
                          ),
                        ),
                      ],
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        key: ValueKey('match_col_dropdown_$idx'),
                        initialValue: currentRole,
                        isExpanded: true,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: AppColors.surfaceOf(context),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        items: roleOptions
                            .map(
                              (opt) => DropdownMenuItem<String>(
                                value: opt.key,
                                child: Text(
                                  opt.value,
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (val) {
                          if (val != null) {
                            HapticFeedback.selectionClick();
                            setState(() => _assignments[idx] = val);
                          }
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            padding: EdgeInsets.fromLTRB(20, 12, 20, 16 + bottomInset),
            decoration: BoxDecoration(
              color: AppColors.cardOf(context),
              border: Border(
                top: BorderSide(color: AppColors.borderOf(context)),
              ),
            ),
            child: SizedBox(
              width: double.infinity,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 52),
                child: ElevatedButton(
                  key: const ValueKey('match_columns_continue_button'),
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: AdaptiveLabel(
                    text: l10n.csv_import_match_continue,
                    style: const TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
