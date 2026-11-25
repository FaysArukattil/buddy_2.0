// lib/views/widgets/import_csv/import_edit_row_sheet.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../services/csv_import/amount_parser.dart';
import '../../../services/csv_import/category_mapper.dart';
import '../../../services/csv_import/csv_models.dart';
import '../../../services/locale_service.dart';
import '../../../utils/app_clock.dart';
import '../../../utils/app_date_format.dart';
import '../../../utils/category_l10n.dart';
import '../../../utils/colors.dart';
import '../adaptive_label.dart';
import '../sliding_segmented_control.dart';

/// Modal bottom sheet to edit any row's date, amount, type, category (type-filtered), and note.
class ImportEditRowSheet extends StatefulWidget {
  final ImportRow row;

  const ImportEditRowSheet({super.key, required this.row});

  static Future<ImportRowEdit?> show(BuildContext context, ImportRow row) {
    return showModalBottomSheet<ImportRowEdit>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ImportEditRowSheet(row: row),
    );
  }

  @override
  State<ImportEditRowSheet> createState() => _ImportEditRowSheetState();
}

class _ImportEditRowSheetState extends State<ImportEditRowSheet> {
  late int _typeIndex; // 0 = expense, 1 = income
  late DateTime _selectedDate;
  late bool _hasTime;
  late TextEditingController _amountController;
  late TextEditingController _noteController;
  late String _selectedCategory;
  String? _amountError;

  @override
  void initState() {
    super.initState();
    _typeIndex = widget.row.type == 'income' ? 1 : 0;
    _selectedDate = widget.row.date ?? AppClock.now();
    _hasTime = widget.row.hasTime;
    final initAmt = widget.row.amount;
    _amountController = TextEditingController(
      text: (initAmt != null && initAmt > 0) ? initAmt.toStringAsFixed(2) : '',
    );
    _noteController = TextEditingController(text: widget.row.note ?? '');
    _selectedCategory = _resolveInitialCategory();
    _validateAmount(_amountController.text, setStateNow: false);
  }

  String _resolveInitialCategory() {
    final cats = _availableCategories;
    final current = widget.row.category ?? 'Other';
    if (cats.contains(current)) return current;
    return cats.contains('Other') ? 'Other' : cats.first;
  }

  List<String> get _availableCategories {
    final base = _typeIndex == 1
        ? CategoryMapper.canonicalIncomeCategories
        : CategoryMapper.canonicalExpenseCategories;
    final extra = widget.row.rawCategory;
    if (extra != null &&
        extra.trim().isNotEmpty &&
        extra.trim().toLowerCase() != 'transfer' &&
        !base.contains(extra.trim())) {
      return [extra.trim(), ...base];
    }
    return base;
  }

  void _validateAmount(String value, {bool setStateNow = true}) {
    final parsed = CsvAmountParser.parse(value);
    final valid = parsed.isValid && parsed.value > 0;
    final err = valid ? null : 'invalid';
    if (setStateNow) {
      setState(() => _amountError = err);
    } else {
      _amountError = err;
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2064),
    );
    if (picked != null && mounted) {
      setState(() {
        _selectedDate = DateTime(
          picked.year,
          picked.month,
          picked.day,
          _hasTime ? _selectedDate.hour : 0,
          _hasTime ? _selectedDate.minute : 0,
        );
      });
    }
  }

  void _save() {
    final parsed = CsvAmountParser.parse(_amountController.text);
    if (!parsed.isValid || parsed.value <= 0) {
      setState(() => _amountError = 'invalid');
      return;
    }
    HapticFeedback.lightImpact();
    Navigator.of(context).pop(
      ImportRowEdit(
        date: _selectedDate,
        hasTime: _hasTime,
        amount: parsed.value,
        type: _typeIndex == 1 ? 'income' : 'expense',
        category: _selectedCategory,
        note: _noteController.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isDark = AppColors.isDark(context);
    final categories = _availableCategories;
    if (!categories.contains(_selectedCategory)) {
      _selectedCategory = categories.contains('Other') ? 'Other' : categories.first;
    }

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.88,
      ),
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 14,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 20,
      ),
      decoration: BoxDecoration(
        color: AppColors.cardOf(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: isDark ? Colors.white24 : Colors.black12,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${l10n.csv_import_edit_row_title} • ${l10n.csv_import_row_number(widget.row.rawRowIndex)}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimaryOf(context),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SlidingSegmentedControl(
              height: 44,
              selectedIndex: _typeIndex,
              onValueChanged: (idx) {
                HapticFeedback.selectionClick();
                setState(() {
                  _typeIndex = idx;
                  _selectedCategory = _resolveInitialCategory();
                });
              },
              segments: [
                SlidingSegment(
                  label: l10n.home_tab_expense,
                  activeColor: AppColors.expense,
                ),
                SlidingSegment(
                  label: l10n.home_tab_income,
                  activeColor: AppColors.income,
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: const ValueKey('edit_row_amount_field'),
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              onChanged: (v) => _validateAmount(v),
              decoration: InputDecoration(
                labelText: l10n.csv_import_column_col_amount,
                errorText: _amountError != null ? l10n.csv_import_edit_amount_error : null,
                filled: true,
                fillColor: AppColors.surfaceOf(context),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),
            InkWell(
              key: const ValueKey('edit_row_date_button'),
              onTap: _pickDate,
              borderRadius: BorderRadius.circular(14),
              child: Container(
                constraints: const BoxConstraints(minHeight: 52),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.surfaceOf(context),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today_rounded, size: 18, color: AppColors.primary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        AppDateFormat.formatDate(
                          _selectedDate,
                          pattern: 'dd MMM yyyy',
                          locale: Localizations.localeOf(context).toLanguageTag(),
                        ),
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimaryOf(context),
                        ),
                      ),
                    ),
                    const Icon(Icons.edit_calendar_rounded, size: 18),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              l10n.csv_import_column_col_category,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: AppColors.textSecondaryOf(context),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: categories.map((catName) {
                final isSelected = _selectedCategory == catName;
                final color = AppColors.getCategoryColor(catName);
                return ChoiceChip(
                  selected: isSelected,
                  label: Text(localizedCategoryName(context, catName)),
                  selectedColor: color.withValues(alpha: 0.22),
                  onSelected: (_) {
                    HapticFeedback.selectionClick();
                    setState(() => _selectedCategory = catName);
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 14),
            TextFormField(
              key: const ValueKey('edit_row_note_field'),
              controller: _noteController,
              maxLength: 500,
              maxLines: 2,
              decoration: InputDecoration(
                labelText: l10n.csv_import_column_col_note,
                filled: true,
                fillColor: AppColors.surfaceOf(context),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),
            ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 52),
              child: ElevatedButton(
                key: const ValueKey('edit_row_save_button'),
                onPressed: _amountError == null ? _save : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: AdaptiveLabel(
                  text: l10n.csv_import_edit_save_include,
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
