// lib/views/screens/import_csv_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import '../../models/transaction.dart';
import '../../services/csv_import/category_mapper.dart';
import '../../services/csv_import/commit_models.dart';
import '../../services/csv_import/commit_service.dart';
import '../../services/csv_import/csv_models.dart';
import '../../services/csv_import/csv_reader.dart';
import '../../services/csv_import/import_fix_engine.dart';
import '../../services/csv_import/import_service.dart';
import '../../services/csv_service.dart';
import '../../services/currency_service.dart';
import '../../services/firestore_service.dart';
import '../../services/import_limits_service.dart';
import '../../services/locale_service.dart';
import '../../utils/app_clock.dart';
import '../../utils/app_date_format.dart';
import '../../utils/app_snackbar.dart';
import '../../utils/colors.dart';
import '../widgets/adaptive_label.dart';
import '../widgets/column_mapping_sheet.dart';
import '../widgets/import_csv/import_all_transactions_screen.dart';
import '../widgets/import_csv/import_categories_and_extras_cards.dart';
import '../widgets/import_csv/import_edit_row_sheet.dart';
import '../widgets/import_csv/import_hero_summary_card.dart';
import '../widgets/import_csv/import_issues_card.dart';
import '../widgets/import_csv/import_match_columns_view.dart';
import '../widgets/import_csv/import_success_and_advanced.dart';
import '../widgets/import_csv/import_transaction_tile.dart';

/// Zero-jargon, confidence-adaptive CSV import screen matching Buddy's design system.
class ImportCsvScreen extends StatefulWidget {
  final List<int> rawBytes;
  final String fileName;
  final List<TransactionModel> existingTransactions;
  final ImportPreviewData? initialPreview;
  final CommitBackend? commitBackend;
  final DownloadsSaver? downloadsSaver;
  final bool useAsyncParsing;

  @visibleForTesting
  final Future<ImportPreviewData> Function()? asyncParserOverride;

  const ImportCsvScreen({
    super.key,
    required this.rawBytes,
    required this.fileName,
    this.existingTransactions = const [],
    this.initialPreview,
    this.commitBackend,
    this.downloadsSaver,
    this.useAsyncParsing = false,
    this.asyncParserOverride,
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
  void openSkippedRowsSheetForTesting() =>
      _openAllTransactions(ImportListFilter.skipped);

  late ImportPreviewData _preview;
  late List<TransactionModel> _effectiveExistingTransactions;
  bool _isParsing = false;
  bool _isReadingCancelled = false;

  ImportFormat _selectedFormat = ImportFormat.autoDetect;
  CsvEncoding _selectedEncoding = CsvEncoding.utf8;
  String _selectedDelimiter = ',';
  DateFormatPreference _selectedDateFormat = DateFormatPreference.auto;
  NumberConvention _selectedNumberConvention = NumberConvention.auto;

  bool _importDuplicatesAnyway = false;
  Map<String, String> _customCategoryMappings = {};
  Map<String, int>? _customColumnMap;
  bool _columnMappingConfirmed = false;
  bool _dateQuestionDismissed = false;
  bool _encodingTieDismissed = false;

  String? _excelErrorMessage;
  CsvRowLimitExceededException? _rowLimitExceeded;
  ImportFixSnapshot? _lastFixSnapshot;

  bool _isImporting = false;
  bool _isCommitCancelled = false;
  bool _isUndoing = false;
  bool _progressDialogDismissRequested = false;
  CommitProgress? _commitProgress;
  CommitResult? _commitResult;
  StateSetter? _progressDialogSetter;
  BuildContext? _dialogContext;

  @override
  void initState() {
    super.initState();
    _effectiveExistingTransactions = widget.existingTransactions;
    _preview = const ImportPreviewData(
      format: ImportFormat.other,
      delimiter: ',',
      dateFormatPreference: DateFormatPreference.auto,
      rows: [],
    );

    if (widget.initialPreview != null) {
      _applyLoadedPreview(widget.initialPreview!);
    } else if (widget.useAsyncParsing || widget.asyncParserOverride != null) {
      _startAsyncParsing();
    } else {
      _runSyncParsing();
    }
  }

  void _runSyncParsing() {
    try {
      final parsed = CsvImportService.processBytes(
        widget.rawBytes,
        fileName: widget.fileName,
        existingTransactions: widget.existingTransactions,
        countryCode: CurrencyService.countryCode,
      );
      _applyLoadedPreview(parsed);
    } on CsvExcelFileException catch (e) {
      _excelErrorMessage = e.message;
    } on CsvRowLimitExceededException catch (e) {
      _rowLimitExceeded = e;
    }
  }

  Future<void> _startAsyncParsing() async {
    setState(() => _isParsing = true);
    try {
      var parsed = await (widget.asyncParserOverride?.call() ??
          CsvImportService.processBytesAsync(
            widget.rawBytes,
            fileName: widget.fileName,
            existingTransactions: _effectiveExistingTransactions,
            countryCode: CurrencyService.countryCode,
          ));
      if (!mounted || _isReadingCancelled) return;

      // In windowed mode, fetch ONLY the parsed CSV's older date range for duplicate detection.
      final ws = FirestoreService.instance.windowStart;
      if (widget.asyncParserOverride == null &&
          FirestoreService.instance.isWindowedMode &&
          ws != null) {
        DateTime? minDate;
        DateTime? maxDate;
        for (final r in parsed.rows) {
          final d = r.date;
          if (d == null) continue;
          if (minDate == null || d.isBefore(minDate)) minDate = d;
          if (maxDate == null || d.isAfter(maxDate)) maxDate = d;
        }
        if (minDate != null && minDate.isBefore(ws)) {
          final rangeStart =
              DateTime(minDate.year, minDate.month, minDate.day);
          final rangeEnd = maxDate != null
              ? DateTime(maxDate.year, maxDate.month, maxDate.day + 1)
              : ws;
          final effectiveEnd = rangeEnd.isBefore(ws) ? rangeEnd : ws;
          await FirestoreService.instance.ensureRangeLoaded(
            rangeStart,
            effectiveEnd,
          );
          if (!mounted || _isReadingCancelled) return;
          _effectiveExistingTransactions =
              await FirestoreService.instance.getAllTransactions();
          if (!mounted || _isReadingCancelled) return;
          parsed = await CsvImportService.processBytesAsync(
            widget.rawBytes,
            fileName: widget.fileName,
            existingTransactions: _effectiveExistingTransactions,
            countryCode: CurrencyService.countryCode,
          );
          if (!mounted || _isReadingCancelled) return;
        }
      }

      setState(() {
        _isParsing = false;
        _applyLoadedPreview(parsed);
      });
    } on CsvExcelFileException catch (e) {
      if (!mounted || _isReadingCancelled) return;
      setState(() {
        _isParsing = false;
        _excelErrorMessage = e.message;
      });
    } on CsvRowLimitExceededException catch (e) {
      if (!mounted || _isReadingCancelled) return;
      setState(() {
        _isParsing = false;
        _rowLimitExceeded = e;
      });
    } catch (e) {
      if (!mounted || _isReadingCancelled) return;
      setState(() {
        _isParsing = false;
        _excelErrorMessage = e.toString();
      });
    }
  }

  void _applyLoadedPreview(ImportPreviewData parsed) {
    if (parsed.rows.length > CsvReader.maxRowLimit) {
      _rowLimitExceeded = CsvRowLimitExceededException(
        rowCount: parsed.rows.length,
        maxLimit: CsvReader.maxRowLimit,
      );
      return;
    }
    _preview = parsed;
    _selectedEncoding = parsed.encoding;
    _selectedDelimiter = parsed.delimiter;
    _selectedDateFormat = parsed.dateFormatPreference;
    _selectedNumberConvention = parsed.numberConvention;
    _customCategoryMappings = Map<String, String>.from(parsed.categoryMappings);
    _customColumnMap = Map<String, int>.from(parsed.columnMap);
  }

  void _recompute({
    ImportFormat? format,
    CsvEncoding? encoding,
    String? delimiter,
    DateFormatPreference? dateFormat,
    NumberConvention? numberConvention,
    Map<String, String>? categoryMappings,
    Map<String, int>? columnMap,
    bool resetQuestionFlags = false,
  }) {
    final newFormat = format ?? _selectedFormat;
    final newEncoding = encoding ?? _selectedEncoding;
    final newDelimiter = delimiter ?? _selectedDelimiter;
    final newDateFormat = dateFormat ?? _selectedDateFormat;
    final newNumConv = numberConvention ?? _selectedNumberConvention;
    final newMappings = categoryMappings ?? _customCategoryMappings;
    final newColMap = columnMap ?? _customColumnMap;

    setState(() {
      _selectedFormat = newFormat;
      _selectedEncoding = newEncoding;
      _selectedDelimiter = newDelimiter;
      _selectedDateFormat = newDateFormat;
      _selectedNumberConvention = newNumConv;
      _customCategoryMappings = newMappings;
      _customColumnMap = newColMap;
      if (resetQuestionFlags) {
        _dateQuestionDismissed = false;
        _encodingTieDismissed = false;
      }

      if (_rowLimitExceeded != null || _excelErrorMessage != null) return;

      _preview = CsvImportService.processBytes(
        widget.rawBytes,
        fileName: widget.fileName,
        existingTransactions: _effectiveExistingTransactions,
        forcedFormat: newFormat == ImportFormat.autoDetect ? null : newFormat,
        forcedEncoding: newEncoding,
        forcedDelimiter: newDelimiter,
        forcedDatePreference: newDateFormat,
        customCategoryMappings: newMappings,
        forcedColumnMap: newColMap,
        countryCode: CurrencyService.countryCode,
      );
    });
  }

  int get _readyCount {
    return _preview.rows.where((r) {
      if (!r.isValid) return false;
      if (r.isTransfer) return false;
      if (!_importDuplicatesAnyway && r.isDuplicate) return false;
      return true;
    }).length;
  }

  int get _skippedSummaryCount => _preview.effectiveSkippedCount(
        includeTransfers: false,
      );

  void _applyFixWithUndo(
    String description,
    ImportPreviewData Function(ImportPreviewData current) transform,
  ) {
    final snapshot = ImportFixSnapshot(
      preview: _preview,
      categoryMappings: Map<String, String>.from(_customCategoryMappings),
      description: description,
    );
    final updated = transform(_preview);
    setState(() {
      _lastFixSnapshot = snapshot;
      _preview = updated;
      _customCategoryMappings = Map<String, String>.from(updated.categoryMappings);
    });

    if (!mounted) return;
    AppSnackbar.showSuccess(
      context,
      description,
      actionLabel: context.l10n.csv_import_undo_action,
      onAction: _undoLastFix,
    );
  }

  void _undoLastFix() {
    final snap = _lastFixSnapshot;
    if (snap == null || !mounted) return;
    setState(() {
      _preview = snap.preview;
      _customCategoryMappings = Map<String, String>.from(snap.categoryMappings);
      _lastFixSnapshot = null;
    });
  }

  void _handleFixEverything() {
    final result = ImportFixEngine.fixEverythingSafe(_preview);
    if (result.totalChanged == 0) return;

    final snapshot = ImportFixSnapshot(
      preview: _preview,
      categoryMappings: Map<String, String>.from(_customCategoryMappings),
      description: context.l10n.csv_import_fix_applied_summary(
        result.totalChanged,
      ),
    );
    setState(() {
      _lastFixSnapshot = snapshot;
      _preview = result.preview;
    });

    AppSnackbar.showSuccess(
      context,
      context.l10n.csv_import_fix_applied_summary(result.totalChanged),
      actionLabel: context.l10n.csv_import_undo_action,
      onAction: _undoLastFix,
    );
  }

  Future<void> _editRow(ImportRow row) async {
    final edit = await ImportEditRowSheet.show(context, row);
    if (edit == null || !mounted) return;
    HapticFeedback.selectionClick();
    _applyFixWithUndo(
      context.l10n.csv_import_fix_applied_summary(1),
      (p) => ImportFixEngine.applyRowEdit(p, row.rawRowIndex, edit),
    );
  }

  void _openAllTransactions(ImportListFilter initialFilter) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ImportAllTransactionsScreen(
          initialPreview: _preview,
          categoryMappings: _customCategoryMappings,
          importDuplicatesAnyway: _importDuplicatesAnyway,
          initialFilter: initialFilter,
          onPreviewUpdated: (updated) {
            if (!mounted) return;
            setState(() => _preview = updated);
          },
        ),
      ),
    );
  }

  List<List<String>> _sampleMatrixForMatchColumns() {
    if (widget.rawBytes.isNotEmpty) {
      final decoded = CsvReader.decodeBytes(
        widget.rawBytes,
        encoding: _preview.encoding,
      );
      final parsed = CsvReader.parseStringWithMeta(
        decoded,
        explicitDelimiter: _preview.delimiter,
        keepBlankLines: true,
      ).rows;
      final startIdx = _preview.skippedPreambleRows + 1;
      if (startIdx < parsed.length) {
        return parsed
            .skip(startIdx)
            .take(3)
            .map((r) => r.map((c) => c?.toString() ?? '').toList())
            .toList();
      }
    }
    return _preview.rows
        .take(3)
        .map(
          (r) => [
            r.rawDate ?? r.date?.toIso8601String() ?? '',
            r.rawAmount ?? r.amount?.toString() ?? '',
            r.rawCategory ?? r.category ?? '',
            r.note ?? '',
          ],
        )
        .toList();
  }

  void _openColumnMappingSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ColumnMappingSheet(
        rawHeaders: _preview.rawHeaders,
        currentColumnMap: _customColumnMap ?? _preview.columnMap,
        sampleRows: _sampleMatrixForMatchColumns(),
        onApply: (newMap) {
          _columnMappingConfirmed = true;
          _recompute(columnMap: newMap);
        },
      ),
    );
  }

  Future<void> _openCategoryMappingSheet() async {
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
      final userExpenses =
          await FirestoreService.instance.getCategories('expense');
      final userIncomes =
          await FirestoreService.instance.getCategories('income');
      userExpenseList = userExpenses.map((c) => c.name).toList();
      userIncomeList = userIncomes.map((c) => c.name).toList();
    } catch (_) {
      userExpenseList = CategoryMapper.canonicalExpenseCategories.toList();
      userIncomeList = CategoryMapper.canonicalIncomeCategories.toList();
    }

    if (!mounted) return;
    final updated = await showModalBottomSheet<Map<String, String>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ImportCategoryMappingSheet(
        sourceExpenseCategories: expenseCats.toList()..sort(),
        sourceIncomeCategories: incomeCats.toList()..sort(),
        userExpenseCategories: userExpenseList,
        userIncomeCategories: userIncomeList,
        currentMappings: _customCategoryMappings,
      ),
    );
    if (updated != null && mounted) {
      setState(() => _customCategoryMappings = updated);
    }
  }

  void _openAdvancedSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ImportAdvancedOptionsSheet(
        format: _selectedFormat,
        encoding: _selectedEncoding,
        delimiter: _selectedDelimiter,
        datePreference: _selectedDateFormat,
        numberConvention: _selectedNumberConvention,
        onOpenMatchColumns: _openColumnMappingSheet,
        onApply: ({
          required format,
          required encoding,
          required delimiter,
          required datePreference,
          required numberConvention,
        }) {
          _recompute(
            format: format,
            encoding: encoding,
            delimiter: delimiter,
            dateFormat: datePreference,
            numberConvention: numberConvention,
            resetQuestionFlags: true,
          );
        },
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

  Future<void> _onImportPressed() async {
    if (_isImporting) return;

    final allRowsToCommit = _preview.rows
        .where(
          (r) =>
              r.isValid &&
              !r.isTransfer &&
              (_importDuplicatesAnyway || !r.isDuplicate),
        )
        .toList();
    if (allRowsToCommit.isEmpty) return;

    final l10n = context.l10n;
    if (allRowsToCommit.length > CsvReader.maxRowLimit) {
      AppSnackbar.showError(
        context,
        l10n.csv_import_row_limit_exceeded(
          allRowsToCommit.length,
          CsvReader.maxRowLimit,
        ),
      );
      return;
    }

    var rowsToCommit = allRowsToCommit;
    List<ImportRow> deferredRows = const [];
    final isRealBackend = widget.commitBackend == null;

    if (isRealBackend) {
      final elig = await ImportLimitsService.instance
          .evaluateEligibility(allRowsToCommit.length);
      if (!mounted) return;

      if (elig.importDisabled) {
        AppSnackbar.showError(context, l10n.import_limit_disabled_msg);
        return;
      }
      if (elig.cooldownRemainingSeconds > 0) {
        AppSnackbar.showInfo(
          context,
          l10n.import_limit_cooldown_msg(elig.cooldownRemainingSeconds),
        );
        return;
      }
      if (elig.isDailyBudgetExhausted) {
        final savePending = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(l10n.import_limit_over_cap_title),
            content: Text(
              l10n.import_limit_daily_exhausted_msg(
                elig.usedToday,
                elig.dailyCap,
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l10n.common_cancel),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(
                  l10n.import_limit_save_pending_btn(allRowsToCommit.length),
                ),
              ),
            ],
          ),
        );
        if (savePending == true) {
          await CommitService.savePendingImport(
            fileName: widget.fileName,
            rows: allRowsToCommit,
            categoryMappings: _customCategoryMappings,
          );
          if (mounted) Navigator.pop(context);
        }
        return;
      }
      if (elig.isOverCap) {
        final remaining = allRowsToCommit.length - elig.maxAllowedNow;
        final choice = await showDialog<String>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(l10n.import_limit_over_cap_title),
            content: Text(
              l10n.import_limit_over_cap_msg(
                elig.maxAllowedNow,
                allRowsToCommit.length,
                elig.usedToday,
                elig.dailyCap,
                remaining,
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, 'cancel'),
                child: Text(l10n.common_cancel),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, 'pending'),
                child: Text(
                  l10n.import_limit_save_pending_btn(allRowsToCommit.length),
                ),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(ctx, 'split'),
                child: Text(
                  l10n.import_limit_import_part_btn(elig.maxAllowedNow),
                ),
              ),
            ],
          ),
        );
        if (choice == 'pending') {
          await CommitService.savePendingImport(
            fileName: widget.fileName,
            rows: allRowsToCommit,
            categoryMappings: _customCategoryMappings,
          );
          if (mounted) Navigator.pop(context);
          return;
        }
        if (choice != 'split') return;
        rowsToCommit = allRowsToCommit.sublist(0, elig.maxAllowedNow);
        deferredRows = allRowsToCommit.sublist(elig.maxAllowedNow);
      }
    }

    final cfg = ImportLimitsService.instance.config;
    final chunkSize = isRealBackend ? cfg.commitChunkSize : CommitService.maxChunkSize;
    final totalChunks = (rowsToCommit.length / chunkSize).ceil();

    setState(() {
      _isImporting = true;
      _isCommitCancelled = false;
      _progressDialogDismissRequested = false;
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
        fileName: widget.fileName,
        chunkSize: chunkSize,
        chunkDelayMs: isRealBackend ? cfg.chunkDelayMs : 0,
        enforceLimits: isRealBackend,
        onProgress: (prog) {
          if (mounted) {
            setState(() => _commitProgress = prog);
            _progressDialogSetter?.call(() {});
          }
        },
        isCancelled: () => _isCommitCancelled,
        backend: widget.commitBackend,
      );

      if (deferredRows.isNotEmpty) {
        await CommitService.savePendingImport(
          fileName: widget.fileName,
          rows: deferredRows,
          categoryMappings: _customCategoryMappings,
        );
      }

      if (!mounted) return;
      _dismissProgressDialog();

      if (result.isCancelled) {
        setState(() => _isImporting = false);
        AppSnackbar.showInfo(
          context,
          l10n.csv_import_cancelled_message(result.rowsCommitted),
          actionLabel: l10n.csv_import_undo_action,
          onAction: () => _confirmAndUndoBatch(
            result.batchId,
            rowCount: result.rowsCommitted,
          ),
        );
      } else {
        HapticFeedback.mediumImpact();
        setState(() {
          _isImporting = false;
          _commitResult = result;
        });
      }
    } on CommitException catch (e) {
      if (deferredRows.isNotEmpty) {
        await CommitService.savePendingImport(
          fileName: widget.fileName,
          rows: deferredRows,
          categoryMappings: _customCategoryMappings,
        );
      }
      if (!mounted) return;
      _dismissProgressDialog();
      setState(() => _isImporting = false);
      if (e.code == 'resource-exhausted') {
        AppSnackbar.showError(
          context,
          l10n.import_quota_paused_msg(e.savedCount),
        );
      } else {
        _showCommitErrorDialog(e);
      }
    } catch (e) {
      if (!mounted) return;
      _dismissProgressDialog();
      setState(() => _isImporting = false);
      AppSnackbar.showError(
        context,
        l10n.csv_import_err_prefix(e.toString()),
      );
    }
  }

  void _dismissProgressDialog() {
    _progressDialogDismissRequested = true;
    if (_dialogContext != null && _dialogContext!.mounted) {
      Navigator.of(_dialogContext!, rootNavigator: true).pop();
      _dialogContext = null;
    }
  }

  void _showProgressDialog() {
    if (_progressDialogDismissRequested) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      useRootNavigator: true,
      builder: (ctx) {
        if (_progressDialogDismissRequested) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (ctx.mounted) {
              Navigator.of(ctx, rootNavigator: true).pop();
            }
          });
          return const SizedBox.shrink();
        }
        _dialogContext = ctx;
        final isDark = AppColors.isDark(ctx);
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
                              fontSize: 11.5,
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
                  onPressed: () => _isCommitCancelled = true,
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

  void _showCommitErrorDialog(CommitException e) {
    final l10n = context.l10n;
    final isDark = AppColors.isDark(context);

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
            Expanded(
              child: Text(
                l10n.common_error,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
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
            if (e.savedCount > 0 && e.batchId.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                '${e.savedCount}',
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
              Navigator.of(context).maybePop();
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

  Future<void> _confirmAndUndoBatch(String batchId, {int? rowCount}) async {
    if (_isUndoing) return;
    final l10n = context.l10n;
    final count = rowCount ?? 0;
    final dateStr =
        AppDateFormat.formatDate(AppClock.now(), pattern: 'MMM d, yyyy');

    final isDark = AppColors.isDark(context);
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
            child: Text(l10n.common_cancel),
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
            child: Text(l10n.common_delete),
          ),
        ],
      ),
    );

    if (confirmed != true) return;
    _isUndoing = true;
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
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (!mounted) return;
      AppSnackbar.showError(context, l10n.csv_import_undo_failed(e.toString()));
    } finally {
      if (mounted) _isUndoing = false;
    }
  }

  String _plainDetectedCaption(BuildContext context) {
    final l10n = context.l10n;
    final delimWord = switch (_preview.delimiter) {
      ';' => l10n.csv_import_delimiter_word_semicolon,
      '\t' => l10n.csv_import_delimiter_word_tab,
      '|' => l10n.csv_import_delimiter_word_pipe,
      _ => l10n.csv_import_delimiter_word_comma,
    };
    final dateWord =
        _preview.dateFormatPreference == DateFormatPreference.monthFirst
            ? l10n.csv_import_date_word_mdy
            : l10n.csv_import_date_word_dmy;
    return l10n.csv_import_detected_caption(delimWord, dateWord);
  }

  String _encodingSnippet(CsvEncoding enc) {
    final decoded = CsvReader.decodeBytes(widget.rawBytes, encoding: enc);
    final firstNonEmpty = decoded
        .split(RegExp(r'\r?\n'))
        .map((l) => l.trim())
        .firstWhere((l) => l.isNotEmpty, orElse: () => '');
    return firstNonEmpty.length > 48
        ? '${firstNonEmpty.substring(0, 48)}…'
        : firstNonEmpty;
  }

  String _encodingLabel(CsvEncoding enc, dynamic l10n) {
    switch (enc) {
      case CsvEncoding.utf8:
        return l10n.csv_import_encoding_utf8 as String;
      case CsvEncoding.utf16:
        return l10n.csv_import_encoding_utf16 as String;
      case CsvEncoding.windows1256:
        return l10n.csv_import_encoding_windows1256 as String;
      case CsvEncoding.windows1252:
        return l10n.csv_import_encoding_windows1252 as String;
      case CsvEncoding.windows1251:
        return 'Windows-1251';
      case CsvEncoding.windows1254:
        return 'Windows-1254';
      case CsvEncoding.iso8859_1:
        return 'ISO-8859-1';
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    if (_commitResult != null) {
      return ImportSuccessView(
        rowsCommitted: _commitResult!.rowsCommitted,
        isOfflinePending: _commitResult!.isOfflinePending,
        batchId: _commitResult!.batchId,
        onViewTransactions: () {
          if (Navigator.of(context).canPop()) {
            Navigator.of(context).popUntil((r) => r.isFirst);
          }
        },
        onUndo: () => _confirmAndUndoBatch(
          _commitResult!.batchId,
          rowCount: _commitResult!.rowsCommitted,
        ),
      );
    }

    if (_isParsing) {
      return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: ImportReadingView(
          fileName: widget.fileName,
          onCancel: () {
            _isReadingCancelled = true;
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              setState(() => _isParsing = false);
            }
          },
        ),
      );
    }

    if (_excelErrorMessage != null || _rowLimitExceeded != null) {
      return _buildFatalFileErrorScreen(context);
    }

    final shouldShowMatchColumns =
        _preview.confidenceLevel == ImportConfidenceLevel.low &&
            !_columnMappingConfirmed &&
            _preview.rawHeaders.isNotEmpty;

    if (shouldShowMatchColumns) {
      return ImportMatchColumnsView(
        rawHeaders: _preview.rawHeaders,
        initialColumnMap: _customColumnMap ?? _preview.columnMap,
        sampleRows: _sampleMatrixForMatchColumns(),
        onBack: () => Navigator.of(context).maybePop(),
        onApply: (newMap) {
          _columnMappingConfirmed = true;
          _recompute(columnMap: newMap);
        },
      );
    }

    return _buildSummaryScaffold(context, l10n);
  }

  Widget _buildFatalFileErrorScreen(BuildContext context) {
    final l10n = context.l10n;
    final message = _excelErrorMessage ??
        l10n.csv_import_row_limit_exceeded(
          _rowLimitExceeded!.rowCount,
          _rowLimitExceeded!.maxLimit,
        );
    return Scaffold(
      key: const ValueKey('import_fatal_error_view'),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.cardOf(context),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppColors.expense.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.error_outline_rounded,
                          size: 46,
                          color: AppColors.expense,
                        ),
                        const SizedBox(height: 14),
                        Text(
                          message,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimaryOf(context),
                          ),
                        ),
                        const SizedBox(height: 20),
                        ConstrainedBox(
                          constraints: const BoxConstraints(minHeight: 48),
                          child: OutlinedButton(
                            onPressed: () => Navigator.of(context).maybePop(),
                            child: Text(l10n.common_cancel),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            _buildStickyBottomBar(context, 0),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryScaffold(BuildContext context, dynamic l10n) {
    final readyCount = _readyCount;
    final attentionCount = _preview.errorRowsCount;
    final skippedCount = _skippedSummaryCount;
    final issueGroups = ImportFixEngine.buildIssueGroups(_preview);

    double totalIncome = 0;
    double totalExpense = 0;
    for (final row in _preview.rows) {
      if (!row.isValid || row.isTransfer) continue;
      if (!_importDuplicatesAnyway && row.isDuplicate) continue;
      if (row.type == 'income') {
        totalIncome += row.amount ?? 0;
      } else {
        totalExpense += row.amount ?? 0;
      }
    }

    final previewRows = _preview.rows.take(5).toList();
    final hasAnySourceCategories = _preview.rows.any(
      (r) =>
          !r.isSkippedByUser &&
          (r.rawCategory ?? r.category ?? '').trim().isNotEmpty,
    );

    return Scaffold(
      key: const ValueKey('import_summary_screen'),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ImportHeroSummaryCard(
                    fileName: widget.fileName,
                    transactionsFound: _preview.rows.length,
                    dateRange: _preview.dateRange,
                    totalIncome: totalIncome,
                    totalExpense: totalExpense,
                    detectedCaption: _plainDetectedCaption(context),
                    onBack: () => Navigator.of(context).maybePop(),
                    onSaveRejected:
                        _preview.errorRowsCount > 0 ? _saveRejectedRows : null,
                    onOpenAdvanced: _openAdvancedSheet,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                if (_preview.tiedEncodings.length > 1 &&
                    !_encodingTieDismissed) ...[
                  _buildEncodingTieCard(context),
                  const SizedBox(height: 12),
                ],
                if (_preview.dateAmbiguity.isAmbiguous &&
                    !_dateQuestionDismissed) ...[
                  _buildDateAmbiguityCard(context),
                  const SizedBox(height: 12),
                ],
                _buildStatusCards(
                  context,
                  readyCount: readyCount,
                  attentionCount: attentionCount,
                  skippedCount: skippedCount,
                ),
                const SizedBox(height: 14),
                if (_preview.rows.isEmpty) ...[
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.cardOf(context),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.borderOf(context)),
                    ),
                    child: Text(
                      context.l10n.csv_import_no_transactions_found,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondaryOf(context),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                if (issueGroups.isNotEmpty ||
                    _preview.minorAdjustmentRows.isNotEmpty ||
                    _preview.skippedCount > 0) ...[
                  ImportIssuesSection(
                    preview: _preview,
                    issueGroups: issueGroups,
                    categoryMappings: _customCategoryMappings,
                    onFixEverything: _handleFixEverything,
                    onFixUnknownType: (action) {
                      final count = _preview.unknownTypeErrorRows.length;
                      _applyFixWithUndo(
                        context.l10n.csv_import_fix_applied_summary(count),
                        (p) => ImportFixEngine.fixUnknownType(p, action),
                      );
                    },
                    onTreatNegativeIncomeAsExpense: () {
                      final count = _preview.errorRows
                          .where((r) => r.hasNegativeIncomeError)
                          .length;
                      _applyFixWithUndo(
                        context.l10n.csv_import_fix_applied_summary(count),
                        (p) => ImportFixEngine.fixNegativeIncome(
                          p,
                          treatAsExpense: true,
                        ),
                      );
                    },
                    onSkipNegativeIncome: () {
                      final count = _preview.errorRows
                          .where((r) => r.hasNegativeIncomeError)
                          .length;
                      _applyFixWithUndo(
                        context.l10n.csv_import_fix_applied_summary(count),
                        (p) => ImportFixEngine.fixNegativeIncome(
                          p,
                          treatAsExpense: false,
                        ),
                      );
                    },
                    onPickDateForInvalidDates: (date) {
                      final count = _preview.errorRows
                          .where((r) => r.hasInvalidDateError)
                          .length;
                      _applyFixWithUndo(
                        context.l10n.csv_import_fix_applied_summary(count),
                        (p) => ImportFixEngine.fixInvalidDates(
                          p,
                          pickedDate: date,
                        ),
                      );
                    },
                    onUsePreviousValidDate: () {
                      final count = _preview.errorRows
                          .where((r) => r.hasInvalidDateError)
                          .length;
                      _applyFixWithUndo(
                        context.l10n.csv_import_fix_applied_summary(count),
                        (p) => ImportFixEngine.fixInvalidDates(
                          p,
                          usePreviousValidDate: true,
                        ),
                      );
                    },
                    onSkipInvalidDates: () {
                      final count = _preview.errorRows
                          .where((r) => r.hasInvalidDateError)
                          .length;
                      _applyFixWithUndo(
                        context.l10n.csv_import_fix_applied_summary(count),
                        (p) => ImportFixEngine.fixInvalidDates(p, skip: true),
                      );
                    },
                    onSkipInvalidAmounts: () {
                      final count = _preview.errorRows
                          .where((r) => r.hasInvalidAmountError)
                          .length;
                      _applyFixWithUndo(
                        context.l10n.csv_import_fix_applied_summary(count),
                        ImportFixEngine.skipInvalidAmounts,
                      );
                    },
                    onMergeTooManyColumns: () {
                      final count = _preview.errorRows
                          .where((r) => r.hasTooManyColumnsError)
                          .length;
                      _applyFixWithUndo(
                        context.l10n.csv_import_fix_applied_summary(count),
                        (p) => ImportFixEngine.fixTooManyColumns(
                          p,
                          mergeIntoNote: true,
                        ),
                      );
                    },
                    onSkipTooManyColumns: () {
                      final count = _preview.errorRows
                          .where((r) => r.hasTooManyColumnsError)
                          .length;
                      _applyFixWithUndo(
                        context.l10n.csv_import_fix_applied_summary(count),
                        (p) => ImportFixEngine.fixTooManyColumns(
                          p,
                          mergeIntoNote: false,
                        ),
                      );
                    },
                    onSkipUnclosedQuote: () {
                      _applyFixWithUndo(
                        context.l10n.csv_import_fix_applied_summary(1),
                        ImportFixEngine.skipUnclosedQuote,
                      );
                    },
                    onCancelFile: () => Navigator.of(context).maybePop(),
                    onTapRow: _editRow,
                    onTapStructuralSkipped: () =>
                        _openAllTransactions(ImportListFilter.skipped),
                  ),
                  const SizedBox(height: 12),
                ],
                if (_preview.transferRows.isNotEmpty) ...[
                  ImportTransfersCard(
                    transferRows: _preview.transferRows,
                    categoryMappings: _customCategoryMappings,
                    onKeepSkipped: () => _applyFixWithUndo(
                      context.l10n.csv_import_action_keep_skipped,
                      (p) => ImportFixEngine.setTransferInclusion(
                        p,
                        keepSkipped: true,
                      ),
                    ),
                    onImportAsExpense: () => _applyFixWithUndo(
                      context.l10n.csv_import_action_as_expense,
                      (p) => ImportFixEngine.setTransferInclusion(
                        p,
                        keepSkipped: false,
                        asType: 'expense',
                      ),
                    ),
                    onImportAsIncome: () => _applyFixWithUndo(
                      context.l10n.csv_import_action_as_income,
                      (p) => ImportFixEngine.setTransferInclusion(
                        p,
                        keepSkipped: false,
                        asType: 'income',
                      ),
                    ),
                    onTapRow: _editRow,
                  ),
                  const SizedBox(height: 12),
                ],
                if (hasAnySourceCategories) ...[
                  ImportCategoriesCard(
                    preview: _preview,
                    customMappings: _customCategoryMappings,
                    onOpenMappingSheet: _openCategoryMappingSheet,
                    onPutAllUnmatchedInOther: () {
                      _applyFixWithUndo(
                        context.l10n.csv_import_put_all_other_short,
                        ImportFixEngine.putAllUnmatchedInOther,
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                ],
                if (_preview.duplicatesCount > 0) ...[
                  ImportDuplicatesCard(
                    duplicateRows:
                        _preview.rows.where((r) => r.isDuplicate).toList(),
                    categoryMappings: _customCategoryMappings,
                    importDuplicatesAnyway: _importDuplicatesAnyway,
                    onChanged: (v) => setState(() => _importDuplicatesAnyway = v),
                    onTapRow: _editRow,
                  ),
                  const SizedBox(height: 12),
                ],
                if (previewRows.isNotEmpty) ...[
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.l10n.csv_import_preview_top_title,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimaryOf(context),
                            ),
                          ),
                          Text(
                            context.l10n.csv_import_sample_rows_hint,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondaryOf(context),
                            ),
                          ),
                        ],
                      ),
                      TextButton(
                        key: const ValueKey('see_all_transactions_button'),
                        onPressed: () =>
                            _openAllTransactions(ImportListFilter.all),
                        child: Text(
                          context.l10n.csv_import_see_all,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ...previewRows.map(
                    (r) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: ImportTransactionTile(
                        row: r,
                        mappedCategoryOverride:
                            _customCategoryMappings[r.rawCategory] ??
                                r.category,
                        onTap: () => _editRow(r),
                      ),
                    ),
                  ),
                ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          _buildStickyBottomBar(context, readyCount),
        ],
      ),
    );
  }

  Widget _buildStatusCards(
    BuildContext context, {
    required int readyCount,
    required int attentionCount,
    required int skippedCount,
  }) {
    final l10n = context.l10n;
    final textScale = MediaQuery.textScalerOf(context).scale(1.0);

    Widget card({
      required Key key,
      required String label,
      String? shortLabel,
      required int count,
      required Color accent,
      required VoidCallback onTap,
    }) {
      return Semantics(
        button: true,
        label: '$label: $count',
        child: Material(
          color: AppColors.cardOf(context),
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            key: key,
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              constraints: const BoxConstraints(minHeight: 74),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: count > 0
                      ? accent.withValues(alpha: 0.38)
                      : AppColors.borderOf(context),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$count',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: count > 0
                          ? accent
                          : AppColors.textPrimaryOf(context),
                    ),
                  ),
                  const SizedBox(height: 4),
                  AdaptiveLabel(
                    text: label,
                    shortText: shortLabel,
                    maxLines: 2,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondaryOf(context),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final canFitThreeAcross =
            textScale <= 1.05 && constraints.maxWidth >= 340;
        if (canFitThreeAcross) {
          return Row(
            children: [
              Expanded(
                child: card(
                  key: const ValueKey('status_card_ready'),
                  label: l10n.csv_import_status_ready,
                  count: readyCount,
                  accent: AppColors.income,
                  onTap: () => _openAllTransactions(ImportListFilter.ready),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: card(
                  key: const ValueKey('status_card_attention'),
                  label: l10n.csv_import_status_attention,
                  shortLabel: l10n.csv_import_status_attention_short,
                  count: attentionCount,
                  accent: AppColors.expense,
                  onTap: () => _openAllTransactions(ImportListFilter.attention),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: card(
                  key: const ValueKey('status_card_skipped'),
                  label: l10n.csv_import_status_skipped,
                  count: skippedCount,
                  accent: AppColors.textSecondaryOf(context),
                  onTap: () => _openAllTransactions(ImportListFilter.skipped),
                ),
              ),
            ],
          );
        }

        final halfWidth = (constraints.maxWidth - 8) / 2;
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            SizedBox(
              width: halfWidth,
              child: card(
                key: const ValueKey('status_card_ready'),
                label: l10n.csv_import_status_ready,
                count: readyCount,
                accent: AppColors.income,
                onTap: () => _openAllTransactions(ImportListFilter.ready),
              ),
            ),
            SizedBox(
              width: halfWidth,
              child: card(
                key: const ValueKey('status_card_attention'),
                label: l10n.csv_import_status_attention,
                shortLabel: l10n.csv_import_status_attention_short,
                count: attentionCount,
                accent: AppColors.expense,
                onTap: () => _openAllTransactions(ImportListFilter.attention),
              ),
            ),
            SizedBox(
              width: constraints.maxWidth,
              child: card(
                key: const ValueKey('status_card_skipped'),
                label: l10n.csv_import_status_skipped,
                count: skippedCount,
                accent: AppColors.textSecondaryOf(context),
                onTap: () => _openAllTransactions(ImportListFilter.skipped),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDateAmbiguityCard(BuildContext context) {
    final l10n = context.l10n;
    final info = _preview.dateAmbiguity;
    final isCurrentlyMdy =
        _preview.dateFormatPreference == DateFormatPreference.monthFirst;
    final currentDate = isCurrentlyMdy ? info.alternateDate : info.currentDate;
    final altDate = isCurrentlyMdy ? info.currentDate : info.alternateDate;

    final localeTag = Localizations.localeOf(context).toLanguageTag();
    final currStr = currentDate != null
        ? AppDateFormat.formatDate(
            currentDate,
            pattern: 'dd MMM yyyy',
            locale: localeTag,
          )
        : '';
    final altStr = altDate != null
        ? AppDateFormat.formatDate(
            altDate,
            pattern: 'dd MMM yyyy',
            locale: localeTag,
          )
        : '';

    return Container(
      key: const ValueKey('date_ambiguity_card'),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.info.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.info.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.csv_import_date_question(
              info.sampleRawDate ?? '',
              currStr,
              altStr,
            ),
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimaryOf(context),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ElevatedButton(
                key: const ValueKey('date_ambiguity_switch_btn'),
                onPressed: () {
                  final nextPref = isCurrentlyMdy
                      ? DateFormatPreference.dayFirst
                      : DateFormatPreference.monthFirst;
                  _dateQuestionDismissed = true;
                  _recompute(dateFormat: nextPref);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(48, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(l10n.csv_import_switch_btn),
              ),
              OutlinedButton(
                key: const ValueKey('date_ambiguity_keep_btn'),
                onPressed: () => setState(() => _dateQuestionDismissed = true),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(48, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(l10n.csv_import_keep_btn),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEncodingTieCard(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      key: const ValueKey('encoding_tie_card'),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.info.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.info.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.csv_import_encoding_tie_question,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimaryOf(context),
            ),
          ),
          const SizedBox(height: 10),
          ..._preview.tiedEncodings.map(
            (enc) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: OutlinedButton(
                onPressed: () {
                  _encodingTieDismissed = true;
                  _recompute(encoding: enc);
                },
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                  alignment: AlignmentDirectional.centerStart,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  '${_encodingLabel(enc, l10n)}: ${_encodingSnippet(enc)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis, // ellipsis-ok: user data
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStickyBottomBar(BuildContext context, int readyCount) {
    final l10n = context.l10n;
    final bottomPad = MediaQuery.paddingOf(context).bottom;
    final isEnabled = readyCount > 0 && !_isImporting;

    return Container(
      padding: EdgeInsets.fromLTRB(16, 12, 16, 12 + bottomPad),
      decoration: BoxDecoration(
        color: AppColors.cardOf(context),
        border: Border(top: BorderSide(color: AppColors.borderOf(context))),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (readyCount == 0)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                l10n.csv_import_zero_disabled_reason,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondaryOf(context),
                ),
              ),
            ),
          SizedBox(
            width: double.infinity,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 52),
              child: ElevatedButton(
                key: const ValueKey('primary_import_button'),
                onPressed: isEnabled ? _onImportPressed : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor:
                      AppColors.primary.withValues(alpha: 0.28),
                  disabledForegroundColor: Colors.white70,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  l10n.csv_import_button(readyCount),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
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
