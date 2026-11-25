// lib/views/widgets/import_csv/import_success_and_advanced.dart
import 'package:flutter/material.dart';
import '../../../services/csv_import/csv_models.dart';
import '../../../services/locale_service.dart';
import '../../../utils/colors.dart';
import '../adaptive_label.dart';
import '../buddy_loading_indicator.dart';

/// Reading-file progress screen shown while parsing runs off the UI thread.
class ImportReadingView extends StatelessWidget {
  final String fileName;
  final VoidCallback onCancel;

  const ImportReadingView({
    super.key,
    required this.fileName,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      key: const ValueKey('import_reading_view'),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const BuddyLoadingIndicator(size: 72),
              const SizedBox(height: 18),
              Text(
                l10n.csv_import_reading_file,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimaryOf(context),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                fileName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis, // ellipsis-ok: user data
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondaryOf(context),
                ),
              ),
              const SizedBox(height: 24),
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48, minWidth: 140),
                child: OutlinedButton(
                  key: const ValueKey('reading_cancel_button'),
                  onPressed: onCancel,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textPrimaryOf(context),
                    side: BorderSide(color: AppColors.borderOf(context)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: AdaptiveLabel(
                    text: l10n.csv_import_cancel_button,
                    shortText: l10n.common_cancel_short,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Emerald celebration screen shown after committing transactions.
class ImportSuccessView extends StatelessWidget {
  final int rowsCommitted;
  final bool isOfflinePending;
  final String batchId;
  final VoidCallback onViewTransactions;
  final VoidCallback onUndo;

  const ImportSuccessView({
    super.key,
    required this.rowsCommitted,
    required this.isOfflinePending,
    required this.batchId,
    required this.onViewTransactions,
    required this.onUndo,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isDark = AppColors.isDark(context);

    return Scaffold(
      key: const ValueKey('import_success_view'),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                  color: AppColors.income.withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle_rounded,
                  size: 50,
                  color: AppColors.income,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                l10n.csv_import_success_title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                  color: AppColors.textPrimaryOf(context),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                isOfflinePending
                    ? l10n.csv_import_success_offline_message(rowsCommitted)
                    : l10n.csv_import_success_message(rowsCommitted),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.45,
                  color: isDark ? Colors.white70 : AppColors.textSecondary,
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 52),
                  child: ElevatedButton(
                    key: const ValueKey('view_transactions_button'),
                    onPressed: onViewTransactions,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      l10n.csv_import_view_transactions,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: OutlinedButton(
                    key: const ValueKey('success_undo_button'),
                    onPressed: onUndo,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.textPrimaryOf(context),
                      side: BorderSide(color: AppColors.borderOf(context)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      l10n.csv_import_undo_action,
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Technical Advanced Sheet opened only from overflow "Not reading it right?".
class ImportAdvancedOptionsSheet extends StatefulWidget {
  final ImportFormat format;
  final CsvEncoding encoding;
  final String delimiter;
  final DateFormatPreference datePreference;
  final NumberConvention numberConvention;
  final VoidCallback onOpenMatchColumns;
  final void Function({
    required ImportFormat format,
    required CsvEncoding encoding,
    required String delimiter,
    required DateFormatPreference datePreference,
    required NumberConvention numberConvention,
  }) onApply;

  const ImportAdvancedOptionsSheet({
    super.key,
    required this.format,
    required this.encoding,
    required this.delimiter,
    required this.datePreference,
    required this.numberConvention,
    required this.onOpenMatchColumns,
    required this.onApply,
  });

  @override
  State<ImportAdvancedOptionsSheet> createState() =>
      _ImportAdvancedOptionsSheetState();
}

class _ImportAdvancedOptionsSheetState
    extends State<ImportAdvancedOptionsSheet> {
  late ImportFormat _format;
  late CsvEncoding _encoding;
  late String _delimiter;
  late DateFormatPreference _datePreference;
  late NumberConvention _numberConvention;

  @override
  void initState() {
    super.initState();
    _format = widget.format;
    _encoding = widget.encoding;
    _delimiter = widget.delimiter;
    _datePreference = widget.datePreference;
    _numberConvention = widget.numberConvention;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Container(
      key: const ValueKey('import_advanced_sheet'),
      padding: EdgeInsets.fromLTRB(20, 14, 20, 20 + bottomInset),
      decoration: BoxDecoration(
        color: AppColors.cardOf(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.csv_import_advanced_title,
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
            const SizedBox(height: 12),
            _dropdownRow<ImportFormat>(
              label: l10n.csv_import_format,
              value: _format,
              items: {
                ImportFormat.autoDetect: l10n.csv_import_format_autodetect,
                ImportFormat.buddy: l10n.csv_import_format_buddy,
                ImportFormat.other: l10n.csv_import_format_generic,
              },
              onChanged: (v) => setState(() => _format = v),
            ),
            const SizedBox(height: 10),
            _dropdownRow<CsvEncoding>(
              label: l10n.csv_import_encoding,
              value: _encoding,
              items: {
                CsvEncoding.utf8: l10n.csv_import_encoding_utf8,
                CsvEncoding.utf16: l10n.csv_import_encoding_utf16,
                CsvEncoding.windows1256: l10n.csv_import_encoding_windows1256,
                CsvEncoding.windows1252: l10n.csv_import_encoding_windows1252,
                CsvEncoding.windows1251: 'Windows-1251 (Cyrillic)',
                CsvEncoding.windows1254: 'Windows-1254 (Turkish)',
                CsvEncoding.iso8859_1: 'ISO-8859-1',
              },
              onChanged: (v) => setState(() => _encoding = v),
            ),
            const SizedBox(height: 10),
            _dropdownRow<String>(
              label: l10n.csv_import_delimiter,
              value: _delimiter,
              items: {
                ',': l10n.csv_import_delimiter_comma,
                ';': l10n.csv_import_delimiter_semicolon,
                '\t': l10n.csv_import_delimiter_tab,
                '|': l10n.csv_import_delimiter_pipe,
              },
              onChanged: (v) => setState(() => _delimiter = v),
            ),
            const SizedBox(height: 10),
            _dropdownRow<DateFormatPreference>(
              label: l10n.csv_import_date_format,
              value: _datePreference,
              items: {
                DateFormatPreference.auto: l10n.csv_import_date_auto,
                DateFormatPreference.dayFirst: l10n.csv_import_date_day_first,
                DateFormatPreference.monthFirst: l10n.csv_import_date_month_first,
              },
              onChanged: (v) => setState(() => _datePreference = v),
            ),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: () {
                Navigator.pop(context);
                widget.onOpenMatchColumns();
              },
              icon: const Icon(Icons.view_column_rounded, size: 18),
              label: Text(l10n.csv_import_match_title),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    widget.onApply(
                      format: _format,
                      encoding: _encoding,
                      delimiter: _delimiter,
                      datePreference: _datePreference,
                      numberConvention: _numberConvention,
                    );
                  },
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
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dropdownRow<T>({
    required String label,
    required T value,
    required Map<T, String> items,
    required ValueChanged<T> onChanged,
  }) {
    final safeValue = items.containsKey(value) ? value : items.keys.first;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: AppColors.textSecondaryOf(context),
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderOf(context)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<T>(
              value: safeValue,
              isExpanded: true,
              dropdownColor: AppColors.cardOf(context),
              items: items.entries
                  .map(
                    (e) => DropdownMenuItem<T>(
                      value: e.key,
                      child: Text(e.value),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                if (v != null) onChanged(v);
              },
            ),
          ),
        ),
      ],
    );
  }
}
