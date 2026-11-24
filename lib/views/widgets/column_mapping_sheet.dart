// lib/views/widgets/column_mapping_sheet.dart
import 'package:flutter/material.dart';
import '../../services/locale_service.dart';
import '../../utils/colors.dart';

class ColumnMappingSheet extends StatefulWidget {
  final List<String> rawHeaders;
  final Map<String, int> currentColumnMap;
  final List<List<dynamic>> sampleRows;
  final void Function(Map<String, int> newColumnMap) onApply;

  const ColumnMappingSheet({
    super.key,
    required this.rawHeaders,
    required this.currentColumnMap,
    required this.sampleRows,
    required this.onApply,
  });

  @override
  State<ColumnMappingSheet> createState() => _ColumnMappingSheetState();
}

class _ColumnMappingSheetState extends State<ColumnMappingSheet> {
  late Map<int, String> _assignments; // colIndex -> targetFieldKey

  @override
  void initState() {
    super.initState();
    _assignments = {};
    for (int i = 0; i < widget.rawHeaders.length; i++) {
      _assignments[i] = 'ignore';
    }
    // Reverse map currentColumnMap
    widget.currentColumnMap.forEach((fieldKey, colIndex) {
      if (colIndex >= 0 && colIndex < widget.rawHeaders.length) {
        _assignments[colIndex] = fieldKey;
      }
    });
  }

  void _onApplyPressed() {
    final newMap = <String, int>{};
    _assignments.forEach((colIndex, fieldKey) {
      if (fieldKey != 'ignore') {
        newMap[fieldKey] = colIndex;
      }
    });

    final hasDate = newMap.containsKey('date');
    final hasAmount = newMap.containsKey('amount') ||
        (newMap.containsKey('incomeAmount') && newMap.containsKey('expenseAmount'));

    if (!hasDate || !hasAmount) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.csv_import_column_required_error),
          backgroundColor: Colors.red.shade700,
        ),
      );
      return;
    }

    widget.onApply(newMap);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final targetOptions = [
      MapEntry('date', l10n.csv_import_column_col_date),
      MapEntry('time', l10n.csv_import_column_col_time),
      MapEntry('amount', l10n.csv_import_column_col_amount),
      MapEntry('incomeAmount', l10n.csv_import_column_col_income),
      MapEntry('expenseAmount', l10n.csv_import_column_col_expense),
      MapEntry('type', l10n.csv_import_column_col_type),
      MapEntry('category', l10n.csv_import_column_col_category),
      MapEntry('note', l10n.csv_import_column_col_note),
      MapEntry('wallet', l10n.csv_import_column_col_wallet),
      MapEntry('currency', l10n.csv_import_column_col_currency),
      MapEntry('ignore', l10n.csv_import_column_col_ignore),
    ];

    return Container(
      padding: EdgeInsets.only(
        top: 20,
        left: 20,
        right: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      decoration: BoxDecoration(
        color: AppColors.cardOf(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  l10n.csv_import_column_mapping_title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimaryOf(context),
                  ),
                  maxLines: 2,
                  softWrap: true,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: widget.rawHeaders.length,
              separatorBuilder: (_, __) => const Divider(height: 16),
              itemBuilder: (context, idx) {
                final headerTitle = widget.rawHeaders[idx];
                String sampleValue = '';
                if (widget.sampleRows.isNotEmpty &&
                    idx < widget.sampleRows.first.length) {
                  sampleValue = widget.sampleRows.first[idx]?.toString() ?? '';
                }

                return Row(
                  children: [
                    Expanded(
                      flex: 4,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            headerTitle.isNotEmpty
                                ? headerTitle
                                : 'Column ${idx + 1}',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: AppColors.textPrimaryOf(context),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis, // ellipsis-ok: user data
                          ),
                          if (sampleValue.isNotEmpty)
                            Text(
                              sampleValue,
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondaryOf(context),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis, // ellipsis-ok: user data
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 5,
                      child: DropdownButtonFormField<String>(
                        key: ValueKey('column_dropdown_$idx'),
                        initialValue: _assignments[idx] ?? 'ignore',
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        isExpanded: true,
                        items: targetOptions
                            .map(
                              (opt) => DropdownMenuItem<String>(
                                value: opt.key,
                                child: Text(
                                  opt.value,
                                  style: const TextStyle(fontSize: 13),
                                  softWrap: true,
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (val) {
                          if (val != null) {
                            setState(() {
                              _assignments[idx] = val;
                            });
                          }
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            key: const ValueKey('apply_column_mapping_button'),
            onPressed: _onApplyPressed,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              backgroundColor: AppColors.primary,
            ),
            child: Text(
              l10n.csv_import_column_apply,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
