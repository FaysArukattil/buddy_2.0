// lib/views/screens/import_csv_screen.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import '../../models/transaction.dart';
import '../../services/csv_service.dart';
import '../../services/csv_import/csv_models.dart';
import '../../services/csv_import/csv_reader.dart';
import '../../services/csv_import/commit_models.dart';
import '../../services/csv_import/commit_service.dart';
import '../../services/csv_import/import_service.dart';
import '../../services/csv_import/category_mapper.dart';
import '../../services/currency_service.dart';
import '../../services/firestore_service.dart';
import '../../services/locale_service.dart';
import '../../utils/app_snackbar.dart';
import '../../utils/app_date_format.dart';
import '../../utils/app_clock.dart';
import '../../utils/colors.dart';
import '../widgets/adaptive_label.dart';
import '../widgets/column_mapping_sheet.dart';

/// Screen displaying pre-import CSV preview, format/encoding selectors,
/// duplicate inspection, category mapping, reconciliation, and exact write count.
class ImportCsvScreen extends StatefulWidget {
  final List<int> rawBytes;
  final String fileName;
  final List<TransactionModel> existingTransactions;
  final ImportPreviewData? initialPreview;
  final CommitBackend? commitBackend;
  final DownloadsSaver? downloadsSaver;

  const ImportCsvScreen({
    super.key,
    required this.rawBytes,
    required this.fileName,
    this.existingTransactions = const [],
    this.initialPreview,
    this.commitBackend,
    this.downloadsSaver,
  });

  @override
  State<ImportCsvScreen> createState() => ImportCsvScreenState();
}

class ImportCsvScreenState extends State<ImportCsvScreen> {
  @visibleForTesting
  void openColumnMappingSheetForTesting() => _openColumnMappingSheet();

  @visibleForTesting
  void openCategoryMappingSheetForTesting() => _openCategoryMappingSheet();

  @visibleForTesting
  void openSkippedRowsSheetForTesting() => _showSkippedRowsSheet();

  late ImportPreviewData _preview;
  late ImportFormat _selectedFormat;
  late CsvEncoding _selectedEncoding;
  late String _selectedDelimiter;
  late DateFormatPreference _selectedDateFormat;

  bool _importDuplicatesAnyway = false;
  bool _importTransfersAnyway = false;
  Map<String, String> _customCategoryMappings = {};
  Map<String, int>? _customColumnMap;
  Map<int, String> _forcedRowTypes = {};
  String? _excelErrorMessage;
  CsvRowLimitExceededException? _rowLimitExceeded;
  bool _isDuplicatesExpanded = false;
  bool _isTransfersExpanded = false;
  bool _isErrorsExpanded = false;

  bool _isImporting = false;
  bool _isCancelled = false;
  CommitProgress? _commitProgress;
  StateSetter? _progressDialogSetter;
  BuildContext? _dialogContext;

  @override
  void initState() {
    super.initState();
    try {
      _preview =
          widget.initialPreview ??
          CsvImportService.processBytes(
            widget.rawBytes,
            fileName: widget.fileName,
            existingTransactions: widget.existingTransactions,
          );
    } on CsvExcelFileException catch (e) {
      _excelErrorMessage = e.message;
      _preview = const ImportPreviewData(
        format: ImportFormat.other,
        delimiter: ',',
        dateFormatPreference: DateFormatPreference.auto,
        rows: [],
      );
    } on CsvRowLimitExceededException catch (e) {
      _rowLimitExceeded = e;
      _preview = const ImportPreviewData(
        format: ImportFormat.other,
        delimiter: ',',
        dateFormatPreference: DateFormatPreference.auto,
        rows: [],
      );
    }
    _selectedFormat = ImportFormat.autoDetect;
    _selectedEncoding = _preview.encoding;
    _selectedDelimiter = _preview.delimiter;
    _selectedDateFormat = _preview.dateFormatPreference;
    _customCategoryMappings = Map<String, String>.from(
      _preview.categoryMappings,
    );
    _customColumnMap = Map<String, int>.from(_preview.columnMap);
  }

  void _recompute({
    ImportFormat? format,
    CsvEncoding? encoding,
    String? delimiter,
    DateFormatPreference? dateFormat,
    Map<String, String>? categoryMappings,
    Map<String, int>? columnMap,
    Map<int, String>? forcedRowTypes,
  }) {
    final newFormat = format ?? _selectedFormat;
    final newEncoding = encoding ?? _selectedEncoding;
    final newDelimiter = delimiter ?? _selectedDelimiter;
    final newDateFormat = dateFormat ?? _selectedDateFormat;
    final newMappings = categoryMappings ?? _customCategoryMappings;
    final newColMap = columnMap ?? _customColumnMap;
    final newForcedRowTypes = forcedRowTypes ?? _forcedRowTypes;

    setState(() {
      _selectedFormat = newFormat;
      _selectedEncoding = newEncoding;
      _selectedDelimiter = newDelimiter;
      _selectedDateFormat = newDateFormat;
      _customCategoryMappings = newMappings;
      _customColumnMap = newColMap;
      _forcedRowTypes = newForcedRowTypes;

      if (_rowLimitExceeded != null || _excelErrorMessage != null) return;

      _preview = CsvImportService.processBytes(
        widget.rawBytes,
        fileName: widget.fileName,
        existingTransactions: widget.existingTransactions,
        forcedFormat: newFormat == ImportFormat.autoDetect ? null : newFormat,
        forcedEncoding: newEncoding,
        forcedDelimiter: newDelimiter,
        forcedDatePreference: newDateFormat,
        customCategoryMappings: newMappings,
        forcedColumnMap: newColMap,
        forcedRowTypes: newForcedRowTypes.isEmpty ? null : newForcedRowTypes,
      );
    });
  }

  void _openColumnMappingSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => ColumnMappingSheet(
        rawHeaders: _preview.rawHeaders,
        currentColumnMap: _customColumnMap ?? _preview.columnMap,
        sampleRows: _preview.rows.take(3).map((r) => [
          r.date?.toIso8601String() ?? '',
          r.amount?.toString() ?? '',
          r.category ?? '',
          r.note ?? '',
        ]).toList(),
        onApply: (newMap) {
          _recompute(columnMap: newMap);
        },
      ),
    );
  }

  void _onImportPressed() async {
    if (_isImporting) return; // Prevent double-tap and re-entrancy

    final rowsToCommit = _preview.rows
        .where(
          (r) =>
              r.isValid &&
              (_importTransfersAnyway || !r.isTransfer) &&
              (_importDuplicatesAnyway || !r.isDuplicate),
        )
        .toList();

    if (rowsToCommit.isEmpty) return;

    final l10n = context.l10n;

    // Safety guard against exceeding row limit (Spark tier quota defense)
    if (rowsToCommit.length > CsvReader.maxRowLimit) {
      AppSnackbar.showError(
        context,
        l10n.csv_import_row_limit_exceeded(
          rowsToCommit.length,
          CsvReader.maxRowLimit,
        ),
      );
      return;
    }

    final totalChunks = (rowsToCommit.length / CommitService.maxChunkSize)
        .ceil();

    setState(() {
      _isImporting = true;
      _isCancelled = false;
      _commitProgress = CommitProgress(
        completed: 0,
        total: rowsToCommit.length,
        currentChunk: 0,
        totalChunks: totalChunks,
      );
    });

    _showProgressDialog();

    try {
      final result = await CommitService.commit(
        rows: rowsToCommit,
        categoryMappings: _customCategoryMappings,
        onProgress: (prog) {
          if (mounted) {
            setState(() => _commitProgress = prog);
            _progressDialogSetter?.call(() {});
          }
        },
        isCancelled: () => _isCancelled,
        backend: widget.commitBackend,
      );

      if (!mounted) return;

      // Close progress dialog
      _dismissProgressDialog();

      setState(() => _isImporting = false);

      if (result.isCancelled) {
        AppSnackbar.showInfo(
          context,
          l10n.csv_import_cancelled_message(result.rowsCommitted),
          actionLabel: l10n.csv_import_undo_action,
          onAction: () => _confirmAndUndoBatch(
            result.batchId,
            rowCount: result.rowsCommitted,
          ),
        );
      } else if (result.isOfflinePending) {
        AppSnackbar.showWarning(
          context,
          l10n.csv_import_success_offline_message(result.rowsCommitted),
          actionLabel: l10n.csv_import_undo_action,
          onAction: () => _confirmAndUndoBatch(
            result.batchId,
            rowCount: result.rowsCommitted,
          ),
        );
      } else {
        AppSnackbar.showSuccess(
          context,
          l10n.csv_import_success_message(result.rowsCommitted),
          actionLabel: l10n.csv_import_undo_action,
          onAction: () => _confirmAndUndoBatch(
            result.batchId,
            rowCount: result.rowsCommitted,
          ),
        );
      }

      if (mounted && Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }
    } on CommitException catch (e) {
      if (!mounted) return;

      _dismissProgressDialog();
      setState(() => _isImporting = false);

      _showCommitErrorDialog(e);
    } catch (e) {
      if (!mounted) return;

      _dismissProgressDialog();
      setState(() => _isImporting = false);

      AppSnackbar.showError(
        context,
        context.l10n.csv_import_err_prefix(e.toString()),
      );
    }
  }

  void _dismissProgressDialog() {
    if (_dialogContext != null && _dialogContext!.mounted) {
      Navigator.of(_dialogContext!).pop();
      _dialogContext = null;
    }
  }

  void _showProgressDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        _dialogContext = ctx;
        final isDark = Theme.of(ctx).brightness == Brightness.dark;
        final l10n = ctx.l10n;

        return StatefulBuilder(
          builder: (dialogCtx, setDialogState) {
            _progressDialogSetter = setDialogState;
            final prog = _commitProgress;
            final percent = prog?.percent ?? 0.0;
            final completed = prog?.completed ?? 0;
            final total = prog?.total ?? 0;
            final isOffline = prog?.isOffline ?? false;

            return AlertDialog(
              backgroundColor: isDark ? const Color(0xFF1E2832) : Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Text(
                l10n.csv_import_progress_title,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LinearProgressIndicator(
                    value: percent.clamp(0.0, 1.0),
                    backgroundColor: isDark ? Colors.white10 : Colors.black12,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppColors.primary,
                    ),
                    borderRadius: BorderRadius.circular(6),
                    minHeight: 8,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.csv_import_progress_status(completed, total),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white70 : AppColors.textSecondary,
                    ),
                  ),
                  if (isOffline) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.cloud_off_rounded,
                          size: 16,
                          color: Colors.amber,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            l10n.csv_import_progress_offline,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Colors.amber,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    _isCancelled = true;
                  },
                  child: Text(
                    l10n.csv_import_cancel_button,
                    style: const TextStyle(
                      color: Colors.redAccent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<bool?> _showCancelConfirmationDialog() {
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF1E2832) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Text(
          l10n.csv_import_cancel_confirm_title,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: isDark ? Colors.white : AppColors.textPrimary,
          ),
        ),
        content: Text(
          l10n.csv_import_cancel_confirm_message,
          style: TextStyle(
            fontSize: 13,
            color: isDark ? Colors.white70 : AppColors.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              l10n.csv_import_cancel_confirm_no,
              style: TextStyle(
                color: isDark ? Colors.white70 : AppColors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              l10n.csv_import_cancel_confirm_yes,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  void _showCommitErrorDialog(CommitException e) {
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF1E2832) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Row(
          children: [
            const Icon(
              Icons.error_outline_rounded,
              color: Colors.redAccent,
              size: 24,
            ),
            const SizedBox(width: 8),
            Text(
              l10n.common_error,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : AppColors.textPrimary,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.csv_import_failed_msg(e.message),
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : AppColors.textPrimary,
              ),
            ),
            if (e.savedCount > 0) ...[
              const SizedBox(height: 8),
              Text(
                '${e.savedCount} transactions were saved before the failure.',
                style: TextStyle(
                  fontSize: 12,
                  color: isDark ? Colors.white70 : AppColors.textSecondary,
                ),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            child: Text(l10n.csv_import_btn_keep_saved),
          ),
          if (e.savedCount > 0 && e.batchId.isNotEmpty)
            ElevatedButton(
              onPressed: () {
                Navigator.pop(ctx);
                _confirmAndUndoBatch(e.batchId, rowCount: e.savedCount);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(l10n.csv_import_btn_undo_now),
            ),
        ],
      ),
    );
  }

  bool _isUndoing = false;

  Future<void> _confirmAndUndoBatch(String batchId, {int? rowCount}) async {
    if (_isUndoing) return;
    final l10n = context.l10n;
    final count = rowCount ?? 0;
    final dateStr = AppDateFormat.formatDate(AppClock.now(), pattern: 'MMM d, yyyy');

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF1E2832) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Text(
          l10n.csv_import_undo_confirm_title,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: isDark ? Colors.white : AppColors.textPrimary,
          ),
        ),
        content: Text(
          l10n.csv_import_undo_confirm_message(count, dateStr),
          style: TextStyle(
            fontSize: 13,
            color: isDark ? Colors.white70 : AppColors.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx, false),
            child: Text(
              l10n.common_cancel,
              style: TextStyle(
                color: isDark ? Colors.white70 : AppColors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogCtx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              l10n.common_delete,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true) return;
    if (_isUndoing) return;
    _isUndoing = true;
    try {
      await _undoBatch(batchId);
    } finally {
      if (mounted) _isUndoing = false;
    }
  }

  Future<void> _undoBatch(String batchId) async {
    final l10n = context.l10n;
    try {
      final res = await CommitService.undoBatch(
        batchId,
        backend: widget.commitBackend,
      );
      if (!mounted) return;
      if (res.wasAlreadyUndone) {
        AppSnackbar.showInfo(context, l10n.csv_import_undo_already_undone);
      } else {
        AppSnackbar.showSuccess(
          context,
          l10n.csv_import_undo_success(res.deletedCount),
        );
      }
    } catch (e) {
      if (!mounted) return;
      AppSnackbar.showError(context, l10n.csv_import_undo_failed(e.toString()));
    }
  }

  void _openCategoryMappingSheet() async {
    final expenseCats = <String>{};
    final incomeCats = <String>{};

    for (final row in _preview.rows) {
      final cat = row.rawCategory ?? row.category;
      if (cat != null && cat.trim().isNotEmpty) {
        if (row.type == 'income') {
          incomeCats.add(cat.trim());
        } else {
          expenseCats.add(cat.trim());
        }
      }
    }

    if (expenseCats.isEmpty && incomeCats.isEmpty) return;

    List<String> userExpenseList = [];
    List<String> userIncomeList = [];

    try {
      final userExpenses = await FirestoreService.instance.getCategories(
        'expense',
      );
      final userIncomes = await FirestoreService.instance.getCategories(
        'income',
      );
      userExpenseList = userExpenses.map((c) => c.name).toList();
      userIncomeList = userIncomes.map((c) => c.name).toList();
    } catch (_) {
      userExpenseList = CategoryMapper.canonicalExpenseCategories.toList();
      userIncomeList = CategoryMapper.canonicalIncomeCategories.toList();
    }

    if (!mounted) return;

    showModalBottomSheet<Map<String, String>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _CategoryMappingSheet(
        sourceExpenseCategories: expenseCats.toList()..sort(),
        sourceIncomeCategories: incomeCats.toList()..sort(),
        userExpenseCategories: userExpenseList,
        userIncomeCategories: userIncomeList,
        currentMappings: _customCategoryMappings,
      ),
    ).then((updatedMappings) {
      if (updatedMappings != null) {
        _recompute(categoryMappings: updatedMappings);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final readyCount = _preview.readyCount(
      includeDuplicates: _importDuplicatesAnyway,
      includeTransfers: _importTransfersAnyway,
    );
    final totalWrites =
        (_rowLimitExceeded != null || _excelErrorMessage != null) ? 0 : readyCount;
    final isEmptyBytes = widget.initialPreview == null && widget.rawBytes.isEmpty;

    return PopScope(
      canPop: !_isImporting,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldCancel = await _showCancelConfirmationDialog();
        if (shouldCancel == true) {
          _isCancelled = true;
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.backgroundOf(context),
        appBar: AppBar(
          title: Text(
            l10n.csv_import_title,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 18,
              color: isDark ? Colors.white : const Color(0xFF0F172A),
            ),
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_rounded,
              color: isDark ? Colors.white : const Color(0xFF0F172A),
            ),
            onPressed: () async {
              if (_isImporting) {
                final shouldCancel = await _showCancelConfirmationDialog();
                if (shouldCancel == true) {
                  _isCancelled = true;
                }
              } else {
                Navigator.of(context).pop();
              }
            },
          ),
        ),
        body: _excelErrorMessage != null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.table_view_rounded,
                        size: 64,
                        color: Colors.orange.shade700,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.csv_excel_file_unsupported,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimaryOf(context),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        key: const ValueKey('excel_unsupported_back_button'),
                        onPressed: () => Navigator.of(context).pop(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          l10n.common_back,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : _rowLimitExceeded != null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.warning_amber_rounded,
                        size: 64,
                        color: AppColors.expense,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.csv_import_row_limit_exceeded(
                          _rowLimitExceeded!.rowCount,
                          _rowLimitExceeded!.maxLimit,
                        ),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimaryOf(context),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        key: const ValueKey('row_limit_back_button'),
                        onPressed: () => Navigator.of(context).pop(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          l10n.common_back,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : isEmptyBytes
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.insert_drive_file_outlined,
                        size: 64,
                        color: isDark ? Colors.white38 : Colors.black38,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.csv_import_empty_file,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimaryOf(context),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        key: const ValueKey('empty_file_back_button'),
                        onPressed: () => Navigator.of(context).pop(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          l10n.common_back,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // ── File Info Banner ──
                    _buildFileInfoCard(isDark),
                    const SizedBox(height: 14),

                    // ── No Transactions Banner (e.g. header-only file) ──
                    if (_preview.rowsReadCount == 0) ...[
                      _buildWarningBanner(
                        icon: Icons.info_outline_rounded,
                        message: l10n.csv_import_no_transactions_found,
                        isDark: isDark,
                      ),
                      const SizedBox(height: 10),
                    ],

                    // ── Possible Unclosed Quote Warning Banner (4a) ──
                    if (_preview.hasUnclosedQuoteError) ...[
                      _buildWarningBanner(
                        bannerKey: const ValueKey('unclosed_quote_banner'),
                        icon: Icons.error_outline_rounded,
                        message: l10n.csv_import_unclosed_quote_banner,
                        isDark: isDark,
                      ),
                      const SizedBox(height: 10),
                    ],

                    // ── Low Confidence / Missing Required Columns Warning ──
                    if (_preview.isLowConfidence && _preview.rowsReadCount > 0) ...[
                      _buildWarningBanner(
                        icon: Icons.warning_amber_rounded,
                        message: l10n.csv_import_column_required_error,
                        isDark: isDark,
                        actionLabel: l10n.csv_import_change_columns_button,
                        onAction: _openColumnMappingSheet,
                      ),
                      const SizedBox(height: 10),
                    ],

                    // ── Empty Category -> Other Notice (4g) ──
                    if (_preview.defaultedToOtherCount > 0) ...[
                      _buildWarningBanner(
                        icon: Icons.category_outlined,
                        message: l10n.csv_import_other_default_notice(
                          _preview.defaultedToOtherCount,
                        ),
                        isDark: isDark,
                      ),
                      const SizedBox(height: 10),
                    ],

                    // ── Multi-wallet / Multi-currency Warnings ──
                    if (_preview.hasMultipleWallets) ...[
                      _buildWarningBanner(
                        icon: Icons.account_balance_wallet_outlined,
                        message: l10n.csv_import_multi_wallet_warning(
                          _preview.detectedWallets.length,
                        ),
                        isDark: isDark,
                      ),
                      const SizedBox(height: 10),
                    ],
                    if (_preview.hasMultipleCurrencies) ...[
                      _buildWarningBanner(
                        icon: Icons.currency_exchange_rounded,
                        message: l10n.csv_import_multi_currency_warning(
                          _preview.detectedCurrencies.length,
                        ),
                        isDark: isDark,
                      ),
                      const SizedBox(height: 10),
                    ],

                    // ── Parsing Selectors Card ──
                    _buildSelectorsCard(isDark),
                    const SizedBox(height: 16),

              // ── Summary Chips / Metrics ──
              _buildSummaryMetrics(readyCount, isDark),
              const SizedBox(height: 16),

              // ── Category Mapping Action ──
              _buildCategoryMappingBanner(isDark),
              const SizedBox(height: 14),

              // ── Expandable Duplicates ──
              if (_preview.duplicateRowsCount > 0) ...[
                _buildDuplicatesCard(isDark),
                const SizedBox(height: 14),
              ],

              // ── Expandable Transfers ──
              if (_preview.transfersSkippedCount > 0) ...[
                _buildTransfersCard(isDark),
                const SizedBox(height: 14),
              ],

              // ── Expandable Errors ──
              if (_preview.errorRowsCount > 0) ...[
                _buildErrorsCard(isDark),
                const SizedBox(height: 14),
              ],

              // ── Data Preview Table ──
              _buildPreviewTable(isDark),
              const SizedBox(height: 12),

              // ── Full Reconciliation Line (tappable to view skipped rows) ──
              _buildReconciliationCard(readyCount, isDark),
              const SizedBox(height: 80),
            ],
          ),
        ),
        bottomSheet: _buildBottomCTA(totalWrites, isDark),
      ),
    );
  }

  // ── File Info ──
  Widget _buildFileInfoCard(bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.border,
          width: 0.8,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.insert_drive_file_outlined,
            size: 20,
            color: AppColors.primary,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              widget.fileName,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : AppColors.textPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis, // ellipsis-ok: user data
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              '${_preview.totalRows} rows',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Warning Banner ──
  Widget _buildWarningBanner({
    Key? bannerKey,
    required IconData icon,
    required String message,
    required bool isDark,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    return Container(
      key: bannerKey,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.amber.withValues(alpha: isDark ? 0.15 : 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.amber.withValues(alpha: 0.4),
          width: 0.8,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 20,
            color: Colors.amber,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark ? Colors.amber.shade200 : Colors.amber.shade900,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (actionLabel != null && onAction != null) ...[
                  const SizedBox(height: 6),
                  InkWell(
                    onTap: onAction,
                    child: Text(
                      actionLabel,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.amber.shade300 : Colors.amber.shade900,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Parsing Selectors ──
  Widget _buildSelectorsCard(bool isDark) {
    final l10n = context.l10n;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.border,
          width: 0.8,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row 1: Format & Encoding
          Row(
            children: [
              Expanded(
                child: _buildDropdown<ImportFormat>(
                  label: l10n.csv_import_format,
                  value: _selectedFormat,
                  items: [
                    DropdownMenuItem(
                      value: ImportFormat.autoDetect,
                      child: Text(l10n.csv_import_format_autodetect),
                    ),
                    DropdownMenuItem(
                      value: ImportFormat.buddy,
                      child: Text(l10n.csv_import_format_buddy),
                    ),
                    DropdownMenuItem(
                      value: ImportFormat.other,
                      child: Text(l10n.csv_import_format_other),
                    ),
                  ],
                  onChanged: (val) {
                    if (val != null) _recompute(format: val);
                  },
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildDropdown<CsvEncoding>(
                  label: l10n.csv_import_encoding,
                  value: _selectedEncoding,
                  items: [
                    DropdownMenuItem(
                      value: CsvEncoding.utf8,
                      child: Text(l10n.csv_import_encoding_utf8),
                    ),
                    DropdownMenuItem(
                      value: CsvEncoding.windows1256,
                      child: Text(l10n.csv_import_encoding_windows1256),
                    ),
                    DropdownMenuItem(
                      value: CsvEncoding.windows1252,
                      child: Text(l10n.csv_import_encoding_windows1252),
                    ),
                    DropdownMenuItem(
                      value: CsvEncoding.utf16,
                      child: Text(l10n.csv_import_encoding_utf16),
                    ),
                  ],
                  onChanged: (val) {
                    if (val != null) _recompute(encoding: val);
                  },
                  isDark: isDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Row 2: Delimiter & Date format
          Row(
            children: [
              Expanded(
                child: _buildDropdown<String>(
                  label: l10n.csv_import_delimiter,
                  value: _selectedDelimiter,
                  items: [
                    DropdownMenuItem(
                      value: ',',
                      child: Text(l10n.csv_import_delimiter_comma),
                    ),
                    DropdownMenuItem(
                      value: ';',
                      child: Text(l10n.csv_import_delimiter_semicolon),
                    ),
                    DropdownMenuItem(
                      value: '\t',
                      child: Text(l10n.csv_import_delimiter_tab),
                    ),
                    DropdownMenuItem(
                      value: '|',
                      child: Text(l10n.csv_import_delimiter_pipe),
                    ),
                  ],
                  onChanged: (val) {
                    if (val != null) _recompute(delimiter: val);
                  },
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildDropdown<DateFormatPreference>(
                  label: l10n.csv_import_date_format,
                  value: _selectedDateFormat,
                  items: [
                    DropdownMenuItem(
                      value: DateFormatPreference.auto,
                      child: Text(l10n.csv_import_date_auto),
                    ),
                    DropdownMenuItem(
                      value: DateFormatPreference.dayFirst,
                      child: Text(l10n.csv_import_date_day_first),
                    ),
                    DropdownMenuItem(
                      value: DateFormatPreference.monthFirst,
                      child: Text(l10n.csv_import_date_month_first),
                    ),
                  ],
                  onChanged: (val) {
                    if (val != null) _recompute(dateFormat: val);
                  },
                  isDark: isDark,
                ),
              ),
            ],
          ),
          if (_selectedFormat == ImportFormat.other || _preview.format == ImportFormat.other || _preview.isLowConfidence) ...[
            const SizedBox(height: 14),
            OutlinedButton.icon(
              key: const ValueKey('change_columns_button'),
              icon: const Icon(Icons.view_column_outlined, size: 18),
              label: Text(l10n.csv_import_change_columns_button),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: _openColumnMappingSheet,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDropdown<T>({
    required String label,
    required T value,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T?> onChanged,
    required bool isDark,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white60 : AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.border,
              width: 0.8,
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<T>(
              value: value,
              items: items,
              onChanged: onChanged,
              isExpanded: true,
              dropdownColor: isDark ? const Color(0xFF1E2832) : Colors.white,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : AppColors.textPrimary,
              ),
              icon: Icon(
                Icons.arrow_drop_down,
                size: 20,
                color: isDark ? Colors.white70 : AppColors.textSecondary,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ── Summary Metrics ──
  Widget _buildSummaryMetrics(int readyCount, bool isDark) {
    final l10n = context.l10n;

    return Row(
      children: [
        Expanded(
          child: _metricCard(
            label: l10n.csv_import_ready_count(readyCount),
            color: AppColors.income,
            icon: Icons.check_circle_outline_rounded,
            isDark: isDark,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _metricCard(
            label: l10n.csv_import_duplicates_count(
              _preview.duplicateRowsCount,
            ),
            color: Colors.amber.shade700,
            icon: Icons.copy_rounded,
            isDark: isDark,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _metricCard(
            label: l10n.csv_import_errors_count(_preview.errorRowsCount),
            color: AppColors.expense,
            icon: Icons.error_outline_rounded,
            isDark: isDark,
          ),
        ),
        if (_preview.transfersSkippedCount > 0) ...[
          const SizedBox(width: 8),
          Expanded(
            child: _metricCard(
              label: l10n.csv_import_transfers_skipped(
                _preview.transfersSkippedCount,
              ),
              color: Colors.blueGrey,
              icon: Icons.swap_horiz_rounded,
              isDark: isDark,
            ),
          ),
        ],
      ],
    );
  }

  Widget _metricCard({
    required String label,
    required Color color,
    required IconData icon,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isDark ? 0.15 : 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3), width: 0.8),
      ),
      child: Column(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  // ── Category Mapping Entry ──
  Widget _buildCategoryMappingBanner(bool isDark) {
    final l10n = context.l10n;
    final textScale = MediaQuery.textScalerOf(context).scale(14.0) / 14.0;
    final actionBtn =
        textScale < 1.5 && l10n.csv_import_category_mapping_button.length > 15
            ? ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 115),
                child: FittedBox( // fit-ok: bounded layout scale
                  fit: BoxFit.scaleDown,
                  child: TextButton(
                    onPressed: _openCategoryMappingSheet,
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      textStyle: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    child: Text(l10n.csv_import_category_mapping_button),
                  ),
                ),
              )
            : TextButton(
                onPressed: _openCategoryMappingSheet,
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  textStyle: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
                child: Text(l10n.csv_import_category_mapping_button),
              );

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.border,
          width: 0.8,
        ),
      ),
      child: textScale >= 1.5
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.alt_route_rounded,
                        color: AppColors.primary,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.csv_import_category_mapping_title,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: isDark ? Colors.white : AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            l10n.csv_import_category_mapping_subtitle,
                            style: TextStyle(
                              fontSize: 12,
                              color: isDark ? Colors.white60 : AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: actionBtn,
                ),
              ],
            )
          : Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.alt_route_rounded,
                    color: AppColors.primary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.csv_import_category_mapping_title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        l10n.csv_import_category_mapping_subtitle,
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark ? Colors.white60 : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                actionBtn,
              ],
            ),
    );
  }

  // ── Duplicates List ──
  Widget _buildDuplicatesCard(bool isDark) {
    final l10n = context.l10n;
    final duplicates = _preview.duplicateRows;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.amber.withValues(alpha: 0.4),
          width: 0.8,
        ),
      ),
      child: Column(
        children: [
          ListTile(
            title: Text(
              l10n.csv_import_duplicates_title(_preview.duplicateRowsCount),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Colors.amber.shade800,
              ),
            ),
            trailing: IconButton(
              icon: Icon(
                _isDuplicatesExpanded
                    ? Icons.keyboard_arrow_up_rounded
                    : Icons.keyboard_arrow_down_rounded,
                color: Colors.amber.shade800,
              ),
              onPressed: () {
                setState(() => _isDuplicatesExpanded = !_isDuplicatesExpanded);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    l10n.csv_import_duplicates_toggle,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white70 : AppColors.textPrimary,
                    ),
                  ),
                ),
                Switch(
                  value: _importDuplicatesAnyway,
                  activeTrackColor: AppColors.primary,
                  onChanged: (val) {
                    setState(() => _importDuplicatesAnyway = val);
                  },
                ),
              ],
            ),
          ),
          if (_isDuplicatesExpanded) ...[
            const Divider(height: 1),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: duplicates.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (ctx, idx) {
                final row = duplicates[idx];
                return _buildRowItem(row, isDark, isDuplicateItem: true);
              },
            ),
          ],
        ],
      ),
    );
  }

  // ── Transfers List ──
  Widget _buildTransfersCard(bool isDark) {
    final l10n = context.l10n;
    final transfers = _preview.transferRows;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.blueGrey.withValues(alpha: 0.4),
          width: 0.8,
        ),
      ),
      child: Column(
        children: [
          ListTile(
            title: Text(
              l10n.csv_import_transfers_title(_preview.transfersSkippedCount),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Colors.blueGrey,
              ),
            ),
            trailing: IconButton(
              icon: Icon(
                _isTransfersExpanded
                    ? Icons.keyboard_arrow_up_rounded
                    : Icons.keyboard_arrow_down_rounded,
                color: Colors.blueGrey,
              ),
              onPressed: () {
                setState(() => _isTransfersExpanded = !_isTransfersExpanded);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    l10n.csv_import_transfers_toggle,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white70 : AppColors.textPrimary,
                    ),
                  ),
                ),
                Switch(
                  value: _importTransfersAnyway,
                  activeTrackColor: AppColors.primary,
                  onChanged: (val) {
                    setState(() => _importTransfersAnyway = val);
                  },
                ),
              ],
            ),
          ),
          if (_isTransfersExpanded) ...[
            const Divider(height: 1),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: transfers.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (ctx, idx) {
                final row = transfers[idx];
                return _buildRowItem(row, isDark, isDuplicateItem: false);
              },
            ),
          ],
        ],
      ),
    );
  }

  // ── Errors List ──
  Widget _buildErrorsCard(bool isDark) {
    final l10n = context.l10n;
    final errors = _preview.errorRows;
    final unknownTypeRows = _preview.unknownTypeErrorRows;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.expense.withValues(alpha: 0.4),
          width: 0.8,
        ),
      ),
      child: Column(
        children: [
          ListTile(
            title: Text(
              l10n.csv_import_errors_title(_preview.errorRowsCount),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.expense,
              ),
            ),
            trailing: IconButton(
              icon: Icon(
                _isErrorsExpanded
                    ? Icons.keyboard_arrow_up_rounded
                    : Icons.keyboard_arrow_down_rounded,
                color: AppColors.expense,
              ),
              onPressed: () {
                setState(() => _isErrorsExpanded = !_isErrorsExpanded);
              },
            ),
          ),
          // Bulk action for rows whose only error is unknown type (4e)
          if (unknownTypeRows.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      key: const ValueKey('bulk_treat_expense_button'),
                      onPressed: () {
                        final updated = Map<int, String>.from(_forcedRowTypes);
                        for (final r in unknownTypeRows) {
                          updated[r.rawRowIndex] = 'expense';
                        }
                        _recompute(forcedRowTypes: updated);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.expense,
                        side: BorderSide(
                          color: AppColors.expense.withValues(alpha: 0.5),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 8,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: AdaptiveLabel(
                        text: l10n.csv_import_treat_as_expense(
                          unknownTypeRows.length,
                        ),
                        shortText: l10n.csv_import_treat_as_expense_short(
                          unknownTypeRows.length,
                        ),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      key: const ValueKey('bulk_treat_income_button'),
                      onPressed: () {
                        final updated = Map<int, String>.from(_forcedRowTypes);
                        for (final r in unknownTypeRows) {
                          updated[r.rawRowIndex] = 'income';
                        }
                        _recompute(forcedRowTypes: updated);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.income,
                        side: BorderSide(
                          color: AppColors.income.withValues(alpha: 0.5),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 8,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: AdaptiveLabel(
                        text: l10n.csv_import_treat_as_income(
                          unknownTypeRows.length,
                        ),
                        shortText: l10n.csv_import_treat_as_income_short(
                          unknownTypeRows.length,
                        ),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          // Save rejected rows CSV action (4m)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                key: const ValueKey('save_rejected_rows_button'),
                onPressed: _saveRejectedRows,
                icon: const Icon(Icons.download_rounded, size: 18),
                label: AdaptiveLabel(
                  text: l10n.csv_import_save_rejected_button,
                  shortText: l10n.csv_import_save_rejected_button_short,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: isDark ? Colors.white : AppColors.textPrimary,
                  side: BorderSide(
                    color: isDark ? AppColors.darkBorder : AppColors.border,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ),
          if (_isErrorsExpanded) ...[
            const Divider(height: 1),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: errors.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (ctx, idx) {
                final row = errors[idx];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.csv_import_row_number(row.rawRowIndex),
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.expense,
                        ),
                      ),
                      const SizedBox(height: 2),
                      ...row.errors.map(
                        (err) => Text(
                          '• $err',
                          style: TextStyle(
                            fontSize: 12,
                            color: isDark
                                ? Colors.white70
                                : AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _saveRejectedRows() async {
    final l10n = context.l10n;
    final errors = _preview.errorRows;
    if (errors.isEmpty) return;

    try {
      final result = await CsvService.saveRejectedRows(
        errors,
        customSaver: widget.downloadsSaver,
      );
      if (!mounted) return;
      if (result.savedToDownloads) {
        AppSnackbar.showSuccess(
          context,
          l10n.csv_import_rejected_saved_message(result.count, result.fileName),
        );
      } else {
        await SharePlus.instance.share(
          ShareParams(
            files: [XFile(result.localFilePath)],
            subject: l10n.csv_import_save_rejected_button,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      AppSnackbar.showError(context, l10n.csv_export_err_prefix(e.toString()));
    }
  }

  // ── Reconciliation Summary & Skipped Sheet ──
  Widget _buildReconciliationCard(int readyCount, bool isDark) {
    final l10n = context.l10n;
    final total = _preview.rowsReadCount;
    final duplicates = _preview.effectiveDuplicatesCount(
      includeDuplicates: _importDuplicatesAnyway,
      includeTransfers: _importTransfersAnyway,
    );
    final errors = _preview.errorRowsCount;
    final skipped = _preview.effectiveSkippedCount(
      includeTransfers: _importTransfersAnyway,
    );

    return Material(
      color: Colors.transparent,
      child: InkWell(
        key: const ValueKey('reconciliation_summary_card'),
        borderRadius: BorderRadius.circular(14),
        onTap: _showSkippedRowsSheet,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.cardBackground,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.border,
              width: 0.8,
            ),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.fact_check_outlined,
                size: 20,
                color: AppColors.primary,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.csv_import_reconciliation_summary(
                        total,
                        readyCount,
                        duplicates,
                        errors,
                        skipped,
                      ),
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.csv_import_reconciliation_tap_hint,
                      style: TextStyle(
                        fontSize: 11,
                        color: isDark ? Colors.white60 : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: isDark ? Colors.white54 : AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSkippedRowsSheet() {
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final skippedTransfers =
        _importTransfersAnyway ? <ImportRow>[] : _preview.transferRows;
    final structural = _preview.skippedRows;
    final totalSkipped = structural.length + skippedTransfers.length;

    String reasonLabel(SkipReason reason) {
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

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(ctx).size.height * 0.72,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF132228) : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    l10n.csv_import_skipped_sheet_title(totalSkipped),
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(ctx),
                ),
              ],
            ),
            const Divider(),
            if (totalSkipped == 0)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Center(
                  child: Text(
                    l10n.csv_import_skipped_sheet_title(0),
                    style: TextStyle(
                      color: isDark ? Colors.white60 : AppColors.textSecondary,
                    ),
                  ),
                ),
              )
            else
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    ...structural.map(
                      (s) => ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.skip_next_rounded, size: 18),
                        title: Text(
                          '${l10n.csv_import_row_number(s.rawRowIndex)} • ${reasonLabel(s.reason)}',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: isDark ? Colors.white : AppColors.textPrimary,
                          ),
                        ),
                        subtitle: s.previewText != null && s.previewText!.isNotEmpty
                            ? Text(
                                s.previewText!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis, // ellipsis-ok: user data
                              )
                            : null,
                      ),
                    ),
                    ...skippedTransfers.map(
                      (t) => ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(
                          Icons.swap_horiz_rounded,
                          size: 18,
                          color: Colors.blueGrey,
                        ),
                        title: Text(
                          '${l10n.csv_import_row_number(t.rawRowIndex)} • ${l10n.csv_import_skipped_transfer}',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: isDark ? Colors.white : AppColors.textPrimary,
                          ),
                        ),
                        subtitle: t.note != null && t.note!.isNotEmpty
                            ? Text(
                                t.note!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis, // ellipsis-ok: user data
                              )
                            : null,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ── Preview Table ──
  Widget _buildPreviewTable(bool isDark) {
    final l10n = context.l10n;
    final sampleRows = _preview.sampleRows;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.border,
          width: 0.8,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Text(
              l10n.csv_import_preview_header(
                sampleRows.length,
                _preview.totalRows,
              ),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : AppColors.textPrimary,
              ),
            ),
          ),
          const Divider(height: 1),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: sampleRows.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (ctx, idx) => _buildRowItem(sampleRows[idx], isDark),
          ),
        ],
      ),
    );
  }

  Widget _buildRowItem(
    ImportRow row,
    bool isDark, {
    bool isDuplicateItem = false,
  }) {
    final currencySymbol = CurrencyService.currencySymbol;
    final dateStr = row.date != null
        ? DateFormat('yyyy-MM-dd').format(row.date!)
        : 'Invalid date';
    final timeStr = row.hasTime && row.date != null
        ? ' ${DateFormat('HH:mm').format(row.date!)}'
        : '';

    Color badgeColor;
    String badgeText;

    if (!row.isValid) {
      badgeColor = AppColors.expense;
      badgeText = 'Error';
    } else if (row.isTransfer) {
      badgeColor = Colors.blueGrey;
      badgeText = 'Transfer';
    } else if (row.isDuplicate) {
      badgeColor = Colors.amber.shade700;
      badgeText = 'Duplicate';
    } else {
      badgeColor = AppColors.income;
      badgeText = 'Ready';
    }

    final isIncome = row.type == 'income';
    final amountColor = isIncome ? AppColors.income : AppColors.expense;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Row index & Status badge
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '#${row.rawRowIndex}',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white38 : Colors.black38,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: badgeColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  badgeText,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: badgeColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),

          // Date, Category, and Note
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$dateStr$timeStr • ${row.category ?? 'Unmapped'}',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : AppColors.textPrimary,
                  ),
                ),
                if (row.note != null && row.note!.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    row.note!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis, // ellipsis-ok: user data
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? Colors.white60 : AppColors.textSecondary,
                    ),
                  ),
                ],
                if (row.warnings.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    row.warnings.join(' • '),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: Colors.amber.shade800,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 10),

          // Amount
          Text(
            '${isIncome ? '+' : '-'}$currencySymbol${row.amount?.toStringAsFixed(2) ?? '0.00'}',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: amountColor,
            ),
          ),
        ],
      ),
    );
  }

  // ── Bottom CTA ──
  Widget _buildBottomCTA(int totalWrites, bool isDark) {
    final l10n = context.l10n;
    final bool isOverLimit = totalWrites > CsvReader.maxRowLimit;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF161F28) : Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isOverLimit) ...[
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: AppColors.expense.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppColors.expense.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.warning_amber_rounded,
                      size: 18,
                      color: AppColors.expense,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.csv_import_row_limit_exceeded(
                          totalWrites,
                          CsvReader.maxRowLimit,
                        ),
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.expense,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    l10n.csv_import_writes_count(totalWrites),
                    maxLines: 1,
                    softWrap: true,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white70 : AppColors.textSecondary,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    if (_isImporting) {
                      final shouldCancel =
                          await _showCancelConfirmationDialog();
                      if (shouldCancel == true) {
                        _isCancelled = true;
                      }
                    } else {
                      Navigator.of(context).pop();
                    }
                  },
                  child: Text(
                    l10n.common_cancel,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white60 : AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: (totalWrites > 0 && !_isImporting && !isOverLimit)
                    ? _onImportPressed
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: isDark
                      ? Colors.white.withValues(alpha: 0.1)
                      : Colors.black.withValues(alpha: 0.08),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  l10n.csv_import_button(totalWrites),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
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

/// Bottom sheet for remapping source categories to Buddy categories,
/// separating expense and income categories, auto-matching, and supporting custom categories.
class _CategoryMappingSheet extends StatefulWidget {
  final List<String> sourceExpenseCategories;
  final List<String> sourceIncomeCategories;
  final List<String> userExpenseCategories;
  final List<String> userIncomeCategories;
  final Map<String, String> currentMappings;

  const _CategoryMappingSheet({
    required this.sourceExpenseCategories,
    required this.sourceIncomeCategories,
    required this.userExpenseCategories,
    required this.userIncomeCategories,
    required this.currentMappings,
  });

  @override
  State<_CategoryMappingSheet> createState() => _CategoryMappingSheetState();
}

class _CategoryMappingSheetState extends State<_CategoryMappingSheet> {
  late Map<String, String> _mappings;
  int _selectedTabIndex = 0; // 0: expense, 1: income

  @override
  void initState() {
    super.initState();
    _mappings = Map<String, String>.from(widget.currentMappings);

    // Auto-match exact and alias matches initially for all source categories
    for (final cat in widget.sourceExpenseCategories) {
      if (!_mappings.containsKey(cat)) {
        final res = CategoryMapper.map(
          cat,
          type: 'expense',
          userCategories: widget.userExpenseCategories,
        );
        _mappings[cat] = res.mappedCategory;
      }
    }
    for (final cat in widget.sourceIncomeCategories) {
      if (!_mappings.containsKey(cat)) {
        final res = CategoryMapper.map(
          cat,
          type: 'income',
          userCategories: widget.userIncomeCategories,
        );
        _mappings[cat] = res.mappedCategory;
      }
    }

    // Default to income tab if expense is empty
    if (widget.sourceExpenseCategories.isEmpty &&
        widget.sourceIncomeCategories.isNotEmpty) {
      _selectedTabIndex = 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;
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
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF132228) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  l10n.csv_import_category_mapping_title,
                  maxLines: 1,
                  softWrap: true,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : const Color(0xFF0F172A),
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
              color: isDark ? Colors.white60 : const Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 14),

          // ── Type Tab Selector ──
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

          // ── Category List ──
          Expanded(
            child: currentSourceList.isEmpty
                ? Center(
                    child: Text(
                      l10n.csv_import_no_categories_type,
                      style: TextStyle(
                        fontSize: 13,
                        color: isDark
                            ? Colors.white54
                            : AppColors.textSecondary,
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

                      // Build dropdown options: user categories + "Create new" + "Other"
                      final availableOptions = <String>{
                        ...currentTargetList,
                        'Other',
                        currentMapped,
                      }.toList()..sort();

                      // Status badge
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
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Source category name & match status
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
                                      color: isDark
                                          ? Colors.white
                                          : AppColors.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 1,
                                    ),
                                    decoration: BoxDecoration(
                                      color: statusColor.withValues(
                                        alpha: 0.15,
                                      ),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      statusText,
                                      style: TextStyle(
                                        fontSize: 10,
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

                            // Target category dropdown
                            Expanded(
                              flex: 6,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? Colors.white.withValues(alpha: 0.05)
                                      : const Color(0xFFF1F5F9),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: isDark
                                        ? AppColors.darkBorder
                                        : AppColors.border,
                                    width: 0.8,
                                  ),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value:
                                        availableOptions.contains(currentMapped)
                                        ? currentMapped
                                        : 'Other',
                                    isExpanded: true,
                                    dropdownColor: isDark
                                        ? const Color(0xFF1E2832)
                                        : Colors.white,
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: isDark
                                          ? Colors.white
                                          : AppColors.textPrimary,
                                    ),
                                    items: [
                                      ...availableOptions.map((cat) {
                                        return DropdownMenuItem(
                                          value: cat,
                                          child: Text(
                                            cat,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis, // ellipsis-ok: user data
                                          ),
                                        );
                                      }),
                                    ],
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

          // Save button
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context, _mappings),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                l10n.common_save,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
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
        padding: const EdgeInsets.symmetric(vertical: 8),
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
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: isSelected
                ? Colors.white
                : (isDark ? Colors.white60 : AppColors.textSecondary),
          ),
        ),
      ),
    );
  }
}
