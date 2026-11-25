// lib/views/widgets/import_csv/import_all_transactions_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../services/csv_import/csv_models.dart';
import '../../../services/csv_import/import_fix_engine.dart';
import '../../../services/locale_service.dart';
import '../../../utils/colors.dart';
import 'import_edit_row_sheet.dart';
import 'import_transaction_tile.dart';

enum ImportListFilter { all, ready, attention, duplicates, skipped }

/// Virtualized "See all" transaction list with category-consistent tiles & filters.
class ImportAllTransactionsScreen extends StatefulWidget {
  final ImportPreviewData initialPreview;
  final Map<String, String> categoryMappings;
  final bool importDuplicatesAnyway;
  final ImportListFilter initialFilter;
  final ValueChanged<ImportPreviewData> onPreviewUpdated;

  const ImportAllTransactionsScreen({
    super.key,
    required this.initialPreview,
    required this.categoryMappings,
    required this.importDuplicatesAnyway,
    this.initialFilter = ImportListFilter.all,
    required this.onPreviewUpdated,
  });

  @override
  State<ImportAllTransactionsScreen> createState() =>
      _ImportAllTransactionsScreenState();
}

class _ImportAllTransactionsScreenState
    extends State<ImportAllTransactionsScreen> {
  late ImportPreviewData _preview;
  late ImportListFilter _filter;

  @override
  void initState() {
    super.initState();
    _preview = widget.initialPreview;
    _filter = widget.initialFilter;
  }

  List<ImportRow> get _filteredRows {
    switch (_filter) {
      case ImportListFilter.all:
        return _preview.rows;
      case ImportListFilter.ready:
        return _preview.rows
            .where((r) =>
                r.isValid &&
                !r.isTransfer &&
                (!r.isDuplicate || widget.importDuplicatesAnyway))
            .toList();
      case ImportListFilter.attention:
        return _preview.errorRows;
      case ImportListFilter.duplicates:
        return _preview.duplicateRows;
      case ImportListFilter.skipped:
        return _preview.rows
            .where((r) => r.isSkippedByUser || r.isTransfer)
            .toList();
    }
  }

  Future<void> _openRowEditor(ImportRow row) async {
    final edit = await ImportEditRowSheet.show(context, row);
    if (edit == null || !mounted) return;
    final updated = ImportFixEngine.applyRowEdit(_preview, row.rawRowIndex, edit);
    setState(() => _preview = updated);
    widget.onPreviewUpdated(updated);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final rows = _filteredRows;
    final structural = _filter == ImportListFilter.skipped
        ? _preview.skippedRows
        : const <SkippedRow>[];

    final filters = [
      (ImportListFilter.all, l10n.csv_import_filter_all, _preview.rows.length),
      (
        ImportListFilter.ready,
        l10n.csv_import_status_ready,
        _preview.readyCount(includeDuplicates: widget.importDuplicatesAnyway),
      ),
      (
        ImportListFilter.attention,
        l10n.csv_import_status_attention_short,
        _preview.errorRowsCount,
      ),
      (
        ImportListFilter.duplicates,
        l10n.csv_import_duplicates_count(_preview.duplicateRowsCount),
        _preview.duplicateRowsCount,
      ),
      (
        ImportListFilter.skipped,
        l10n.csv_import_status_skipped,
        _preview.totalSkippedCount,
      ),
    ];

    return Scaffold(
      key: const ValueKey('see_all_transactions_screen'),
      backgroundColor: AppColors.backgroundOf(context),
      appBar: AppBar(
        toolbarHeight:
            MediaQuery.textScalerOf(context).scale(1.0) > 1.3 ? 72 : null,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          l10n.csv_import_preview_top_title,
          maxLines: 2,
          softWrap: true,
          overflow: TextOverflow.visible,
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimaryOf(context),
          ),
        ),
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
            child: Row(
              children: filters.map((f) {
                final selected = _filter == f.$1;
                return Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: ChoiceChip(
                    key: ValueKey('filter_chip_${f.$1.name}'),
                    selected: selected,
                    label: Text('${f.$2} (${f.$3})'),
                    selectedColor: AppColors.primary.withValues(alpha: 0.2),
                    onSelected: (_) {
                      HapticFeedback.selectionClick();
                      setState(() => _filter = f.$1);
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: rows.isEmpty && structural.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        l10n.csv_import_no_transactions_found,
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondaryOf(context),
                        ),
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: rows.length + structural.length,
                    itemBuilder: (context, index) {
                      if (index < rows.length) {
                        final row = rows[index];
                        final mappedCat = row.rawCategory != null
                            ? (widget.categoryMappings[row.rawCategory] ??
                                row.category)
                            : row.category;
                        return ImportTransactionTile(
                          row: row,
                          mappedCategoryOverride: mappedCat,
                          onTap: () => _openRowEditor(row),
                        );
                      }
                      final sk = structural[index - rows.length];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.cardOf(context),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.borderOf(context)),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.skip_next_rounded,
                              size: 20,
                              color: AppColors.textSecondaryOf(context),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${l10n.csv_import_row_number(sk.rawRowIndex)} • ${_skipLabel(l10n, sk.reason)}',
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textPrimaryOf(context),
                                    ),
                                  ),
                                  if (sk.previewText != null &&
                                      sk.previewText!.isNotEmpty)
                                    Text(
                                      sk.previewText!,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis, // ellipsis-ok: user data
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppColors.textSecondaryOf(context),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  String _skipLabel(dynamic l10n, SkipReason reason) {
    switch (reason) {
      case SkipReason.blank:
        return l10n.csv_import_skipped_blank;
      case SkipReason.summary:
        return l10n.csv_import_skipped_summary;
      case SkipReason.repeatedHeader:
        return l10n.csv_import_skipped_header;
      case SkipReason.preamble:
        return l10n.csv_import_skipped_preamble;
    }
  }
}
