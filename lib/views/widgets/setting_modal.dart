// lib/views/widgets/setting_modal.dart
//
// Settings sheet — same visual language as Home / Statistics / Profile:
// deep-teal gradient header with a frosted profile card, then grouped
// rounded cards under quiet section labels. All behaviour is unchanged.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:buddy/services/notification_service.dart';
import 'package:buddy/services/notification_helper.dart';
import 'package:buddy/services/firestore_service.dart';
import 'package:buddy/services/theme_service.dart';
import 'package:buddy/services/feedback_service.dart';
import 'package:buddy/services/support_service.dart';
import 'package:buddy/services/auth_service.dart';
import 'package:buddy/utils/colors.dart';
import 'package:buddy/views/screens/onboarding/login_screen.dart';
import 'package:buddy/utils/app_snackbar.dart';
import 'package:buddy/services/preference_service.dart';
import 'package:buddy/views/widgets/buddy_loading_indicator.dart';
import 'package:buddy/views/widgets/save_guest_account_modal.dart';
import 'package:buddy/views/widgets/currency_picker_sheet.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/global_parsing_service.dart';
import 'package:buddy/services/legal_service.dart';
import 'package:buddy/services/csv_service.dart';
import 'package:buddy/services/csv_import/csv_models.dart';
import 'package:buddy/views/widgets/adaptive_label.dart';
import 'package:buddy/services/csv_import/commit_models.dart';
import 'package:buddy/services/csv_import/commit_service.dart';
import 'package:buddy/services/import_limits_service.dart';
import 'package:buddy/views/widgets/pending_writes_guard_dialog.dart';
import 'package:buddy/views/screens/import_csv_screen.dart';
import 'package:buddy/views/widgets/import_csv/import_intro_sheet.dart';
import 'package:buddy/utils/app_date_format.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/l10n/supported_languages.dart';
import 'package:buddy/l10n/app_localizations.dart';
import 'package:buddy/views/widgets/language_picker_sheet.dart';

class SettingsModal extends StatefulWidget {
  final VoidCallback onDataCleared;

  const SettingsModal({super.key, required this.onDataCleared});

  @visibleForTesting
  static Future<String?> showPasswordDialogForTesting(BuildContext context) {
    return showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (context) => const _PasswordDialog(),
    );
  }

  @visibleForTesting
  static Future<bool?> showConfirmDialogForTesting(
    BuildContext context, {
    required String title,
    required String message,
    String? confirmLabel,
    bool isDangerous = false,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (context) => _ConfirmDialog(
        title: title,
        message: message,
        confirmLabel: confirmLabel ??
            (isDangerous
                ? AppLocalizations.of(context).settings_btn_delete
                : AppLocalizations.of(context).settings_btn_confirm),
        isDangerous: isDangerous,
        icon: isDangerous
            ? Icons.delete_forever_rounded
            : Icons.help_outline_rounded,
      ),
    );
  }

  @visibleForTesting
  static Future<void> showExportBottomSheetForTesting(BuildContext context) {
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: isDark ? const Color(0xFF132228) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.file_download_outlined,
                        color: AppColors.primary,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.csv_export_title,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? Colors.white
                                  : const Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            l10n.csv_export_select_range,
                            style: TextStyle(
                              fontSize: 13,
                              color: isDark
                                  ? Colors.white60
                                  : const Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                ListTile(
                  leading: const Icon(Icons.all_inclusive_rounded),
                  title: Text(l10n.csv_export_range_all),
                ),
                ListTile(
                  leading: const Icon(Icons.calendar_month_rounded),
                  title: Text(l10n.csv_export_range_this_month),
                ),
                ListTile(
                  leading: const Icon(Icons.date_range_rounded),
                  title: Text(l10n.csv_export_range_custom),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  State<SettingsModal> createState() => _SettingsModalState();
}

class _SettingsModalState extends State<SettingsModal> {
  bool _autoDetectionEnabled = false;
  bool _includeDebtsInBalance = true;
  bool _isLoading = true;
  bool _isToggling = false; // Prevents rapid-fire toggle spam
  bool _isAccountActionLoading = false;
  bool _isUndoingImport = false;
  // Non-India auto-detection status (loaded asynchronously)
  bool _globalParsingEnabled = false;
  ImportBatchRecord? _latestImportBatch;
  PendingImportSnapshot? _pendingImport;
  String? _accountActionMessage;
  String _appVersion = 'v1.0.0';
  final AuthService _authService = AuthService();

  // ── Design tokens (shared with Home / Statistics / Profile) ──
  static const Color _mint = Color(0xFF69F0AE);
  static const Color _danger = Color(0xFFEF4444);
  static const Color _headerDark = Color(0xFF0F3632);

  @override
  void initState() {
    super.initState();
    _loadLatestImportBatch();
    _loadSettings();
  }

  Future<void> _loadLatestImportBatch() async {
    try {
      final batches = await CommitService.getRecentBatches();
      final pending = await CommitService.getPendingImport();
      if (mounted) {
        setState(() {
          if (batches.isNotEmpty) _latestImportBatch = batches.first;
          _pendingImport = pending;
        });
      }
    } catch (_) {}
  }

  Future<void> _loadSettings() async {
    try {
      final enabled = await NotificationService.isAutoDetectionEnabled();
      final hasAccess = await NotificationService.isNotificationAccessGranted();
      final includeDebts = PreferenceService.includeDebtsInHome;
      final versionStr = await FeedbackService.getAppVersionDisplay();
      final globalEnabled =
          await GlobalParsingService.isEnabledForCurrentUser();
      if (mounted) {
        setState(() {
          _autoDetectionEnabled = enabled && hasAccess;
          _includeDebtsInBalance = includeDebts;
          _appVersion = versionStr;
          _isLoading = false;
          _globalParsingEnabled = globalEnabled;
        });
      }
    } catch (e) {
      debugPrint('❌ Error loading settings: $e');
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _toggleIncludeDebts(bool value) async {
    await PreferenceService.setIncludeDebtsInHome(value);
    if (mounted) {
      setState(() => _includeDebtsInBalance = value);
      widget.onDataCleared();
    }
  }

  Future<void> _toggleAutoDetection(bool value) async {
    // Prevent rapid-fire toggling (fixes repeated snackbar on Nothing/Vivo)
    if (_isToggling) return;
    _isToggling = true;

    setState(() => _isLoading = true);

    // Clear any existing snackbars first
    if (mounted) {
      ScaffoldMessenger.of(context).clearSnackBars();
    }

    try {
      if (value) {
        // Request notification posting permission (Android 13+)
        await NotificationHelper.requestNotificationPermission();

        // Check if notification listener access is already granted
        final hasAccess =
            await NotificationService.isNotificationAccessGranted();

        if (!hasAccess) {
          // Open settings — DON'T show snackbar repeatedly
          NotificationService.awaitingPermissionReturn = true;
          await NotificationService.requestNotificationAccess();

          if (!mounted) {
            _isToggling = false;
            return;
          }

          // Show a single informative snackbar
          AppSnackbar.showWarning(
            context,
            context.l10n.settings_snack_enable_buddy,
            duration: const Duration(seconds: 4),
          );

          setState(() => _isLoading = false);
          _isToggling = false;
          return;
        }

        // Access is granted — enable auto-detection
        await NotificationService.setAutoDetectionEnabled(true);

        if (!mounted) {
          _isToggling = false;
          return;
        }

        setState(() {
          _autoDetectionEnabled = true;
          _isLoading = false;
        });

        AppSnackbar.showSuccess(
          context,
          context.l10n.settings_snack_auto_detect_enabled,
        );
      } else {
        await NotificationService.setAutoDetectionEnabled(false);

        if (!mounted) {
          _isToggling = false;
          return;
        }

        setState(() {
          _autoDetectionEnabled = false;
          _isLoading = false;
        });

        AppSnackbar.showInfo(
          context,
          context.l10n.settings_snack_auto_detect_disabled,
        );
      }
    } catch (e) {
      debugPrint('❌ Error toggling auto-detection: $e');
      if (mounted) {
        AppSnackbar.showError(
          context,
          context.l10n.settings_snack_error_toggle(e.toString()),
        );
        setState(() => _isLoading = false);
      }
    } finally {
      // Reset debounce after a short delay
      Future.delayed(const Duration(milliseconds: 800), () {
        _isToggling = false;
      });
    }
  }

  Future<void> _showExportCsvDialog() async {
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: isDark ? const Color(0xFF132228) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.file_download_outlined,
                        color: AppColors.primary,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.csv_export_title,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? Colors.white
                                  : const Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            l10n.csv_export_select_range,
                            style: TextStyle(
                              fontSize: 13,
                              color: isDark
                                  ? Colors.white60
                                  : const Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // 1. All time
                _exportRangeOption(
                  icon: Icons.all_inclusive_rounded,
                  title: l10n.csv_export_range_all,
                  onTap: () async {
                    Navigator.pop(sheetContext);
                    if (FirestoreService.instance.isWindowedMode &&
                        !FirestoreService.instance.hasLoadedCompleteHistory) {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (dialogCtx) => AlertDialog(
                          backgroundColor: isDark
                              ? const Color(0xFF1E2832)
                              : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          title: Text(
                            l10n.windowed_full_export_warn_title,
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color:
                                  isDark ? Colors.white : AppColors.textPrimary,
                            ),
                          ),
                          content: Text(
                            l10n.windowed_full_export_warn_body,
                            style: TextStyle(
                              fontSize: 13,
                              color: isDark
                                  ? Colors.white70
                                  : AppColors.textSecondary,
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(dialogCtx, false),
                              child: Text(
                                l10n.common_cancel,
                                style: TextStyle(
                                  color: isDark
                                      ? Colors.white70
                                      : AppColors.textSecondary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () => Navigator.pop(dialogCtx, true),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Text(
                                l10n.windowed_full_export_confirm_btn,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                      if (confirmed != true || !mounted) return;
                    }
                    await _executeExport(null);
                  },
                  isDark: isDark,
                ),
                const SizedBox(height: 10),
                // 2. This month
                _exportRangeOption(
                  icon: Icons.calendar_month_rounded,
                  title: l10n.csv_export_range_this_month,
                  onTap: () {
                    Navigator.pop(sheetContext);
                    final now = DateTime.now();
                    final startOfMonth = DateTime(now.year, now.month, 1);
                    final endOfMonth = DateTime(now.year, now.month + 1, 0);
                    _executeExport(
                      DateTimeRange(start: startOfMonth, end: endOfMonth),
                    );
                  },
                  isDark: isDark,
                ),
                const SizedBox(height: 10),
                // 3. Custom range
                _exportRangeOption(
                  icon: Icons.date_range_rounded,
                  title: l10n.csv_export_range_custom,
                  onTap: () async {
                    Navigator.pop(sheetContext);
                    final now = DateTime.now();
                    final picked = await showDateRangePicker(
                      context: context,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(now.year + 5),
                      initialDateRange: DateTimeRange(
                        start: DateTime(now.year, now.month, 1),
                        end: now,
                      ),
                      builder: (context, child) {
                        return Theme(
                          data: Theme.of(context).copyWith(
                            colorScheme: Theme.of(
                              context,
                            ).colorScheme.copyWith(primary: AppColors.primary),
                          ),
                          child: child!,
                        );
                      },
                    );
                    if (picked != null) {
                      _executeExport(picked);
                    }
                  },
                  isDark: isDark,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _exportRangeOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isDark
              ? Colors.white.withValues(alpha: 0.05)
              : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: isDark ? _mint : AppColors.primary),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : const Color(0xFF0F172A),
                ),
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              size: 20,
              color: isDark ? Colors.white38 : const Color(0xFF94A3B8),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _executeExport(DateTimeRange? range) async {
    final l10n = context.l10n;
    if (!ImportLimitsService.instance.tryAcquireExportSlot()) {
      final secs =
          ImportLimitsService.instance.remainingExportCooldownSeconds();
      AppSnackbar.showInfo(
        context,
        l10n.settings_export_cooldown_msg(secs > 0 ? secs : 1),
      );
      return;
    }
    try {
      HapticFeedback.lightImpact();
      final result = await CsvService.exportTransactions(
        dateRange: range,
        shareSubject: l10n.csv_export_share_subject,
        shareTextBuilder: (c) => l10n.csv_export_share_text(c),
      );
      if (!mounted) return;
      if (result.count == 0) {
        AppSnackbar.showInfo(context, l10n.csv_export_empty);
        return;
      }

      final isDark = Theme.of(context).brightness == Brightness.dark;
      if (result.savedToDownloads) {
        await showDialog<void>(
          context: context,
          builder: (dialogCtx) => AlertDialog(
            backgroundColor: isDark ? const Color(0xFF1E2832) : Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            title: Text(
              l10n.csv_export_saved_title,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : AppColors.textPrimary,
              ),
            ),
            content: Text(
              l10n.csv_export_saved_message(result.fileName),
              style: TextStyle(
                fontSize: 13,
                color: isDark ? Colors.white70 : AppColors.textSecondary,
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogCtx),
                child: Text(
                  l10n.common_done,
                  style: TextStyle(
                    color: isDark ? Colors.white70 : AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(dialogCtx);
                  SharePlus.instance.share(
                    ShareParams(
                      files: [XFile(result.localFilePath)],
                      subject: l10n.csv_export_share_subject,
                      text: l10n.csv_export_share_text(result.count),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  l10n.common_share,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        );
      } else {
        // Fallback when user cancelled SAF save or direct download write failed:
        // Offer Share directly so user doesn't lose the export
        SharePlus.instance.share(
          ShareParams(
            files: [XFile(result.localFilePath)],
            subject: l10n.csv_export_share_subject,
            text: l10n.csv_export_share_text(result.count),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      AppSnackbar.showError(context, l10n.csv_export_err_prefix(e.toString()));
    }
  }

  void _openImportIntroSheet() {
    ImportIntroSheet.show(
      context,
      onChooseFile: _pickAndImportCsv,
      onDownloadSample: _downloadSampleCsv,
    );
  }

  Future<void> _downloadSampleCsv() async {
    final l10n = context.l10n;
    try {
      final result = await CsvService.saveSampleCsv();
      if (!mounted) return;
      if (result.savedToDownloads) {
        AppSnackbar.showSuccess(
          context,
          l10n.csv_import_sample_saved(result.fileName),
        );
      } else {
        await SharePlus.instance.share(
          ShareParams(
            files: [XFile(result.localFilePath)],
            subject: l10n.csv_import_download_sample_btn,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      AppSnackbar.showError(context, l10n.csv_export_err_prefix(e.toString()));
    }
  }

  Future<void> _pickAndImportCsv() async {
    final l10n = context.l10n;
    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['csv', 'txt'],
      );
      if (files.isEmpty) return;

      final file = files.single;
      final bytes = await file.readAsBytes();

      if (bytes.isEmpty) {
        if (!mounted) return;
        AppSnackbar.showInfo(context, l10n.csv_import_empty_file);
        return;
      }

      final existing = await FirestoreService.instance.getAllTransactions();

      if (!mounted) return;

      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ImportCsvScreen(
            rawBytes: bytes,
            fileName: file.name,
            existingTransactions: existing,
            useAsyncParsing: true,
          ),
        ),
      );
      await _loadSettings();
    } on CsvRowLimitExceededException catch (e) {
      if (!mounted) return;
      AppSnackbar.showError(
        context,
        l10n.csv_import_row_limit_exceeded(e.rowCount, e.maxLimit),
      );
    } catch (e) {
      if (!mounted) return;
      AppSnackbar.showError(context, l10n.csv_import_err_prefix(e.toString()));
    }
  }

  Future<void> _showUndoImportDialog() async {
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final batches = await CommitService.getRecentBatches();
    if (!mounted) return;

    if (batches.isEmpty) {
      AppSnackbar.showInfo(context, l10n.csv_import_no_batches_to_undo);
      return;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) => Container(
        height: MediaQuery.of(sheetCtx).size.height * 0.55,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF161F28) : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.csv_import_select_batch_to_undo,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : AppColors.textPrimary,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(sheetCtx),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.separated(
                itemCount: batches.length,
                separatorBuilder: (_, __) => Divider(
                  color: isDark ? AppColors.darkBorder : AppColors.border,
                  height: 1,
                ),
                itemBuilder: (ctx, i) {
                  final batch = batches[i];
                  final dateFormatted = DateFormat.yMMMd().add_jm().format(
                    batch.startedAt,
                  );
                  final rowCount = batch.committedCount > 0
                      ? batch.committedCount
                      : batch.count;

                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 4,
                    ),
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.redAccent.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.history_rounded,
                        color: Colors.redAccent,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      dateFormatted,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                    subtitle: Text(
                      '$rowCount transactions${!batch.isCompleted ? ' • Partial' : ''}${batch.isOfflinePending ? ' • Saved locally' : ''}',
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark
                            ? Colors.white60
                            : AppColors.textSecondary,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 14,
                      color: Colors.grey,
                    ),
                    onTap: () {
                      Navigator.pop(sheetCtx);
                      _confirmAndUndoBatch(batch);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmAndUndoBatch(ImportBatchRecord batch) async {
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final rowCount = batch.committedCount > 0
        ? batch.committedCount
        : batch.count;
    final dateFormatted = DateFormat.yMMMd().format(batch.startedAt);

    bool deleteCategories = batch.createdCategoryIds.isNotEmpty;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          backgroundColor: isDark ? const Color(0xFF1E2832) : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: Text(
            l10n.csv_import_undo_confirm_title,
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
              Text(
                l10n.csv_import_undo_confirm_message(rowCount, dateFormatted),
                style: TextStyle(
                  fontSize: 13,
                  color: isDark ? Colors.white70 : AppColors.textSecondary,
                ),
              ),
              if (batch.createdCategoryIds.isNotEmpty) ...[
                const SizedBox(height: 14),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: deleteCategories,
                  onChanged: (val) {
                    setDialogState(() => deleteCategories = val ?? false);
                  },
                  title: Text(
                    l10n.csv_import_undo_delete_categories(
                      batch.createdCategoryIds.length,
                    ),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ],
            ],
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
      ),
    );

    if (confirmed != true) return;
    if (_isUndoingImport) return;
    _isUndoingImport = true;

    try {
      final res = await CommitService.undoBatch(
        batch.batchId,
        deleteCreatedCategories: deleteCategories,
      );
      if (!mounted) return;
      if (res.wasAlreadyUndone) {
        AppSnackbar.showInfo(context, l10n.csv_import_undo_already_undone);
      } else if (res.isPartial) {
        AppSnackbar.showInfo(
          context,
          l10n.csv_import_undo_partial(
            res.deletedCount,
            res.failedRemainingCount,
          ),
        );
      } else {
        AppSnackbar.showSuccess(
          context,
          l10n.csv_import_undo_success(res.deletedCount),
        );
      }
      await _loadLatestImportBatch();
      widget.onDataCleared();
    } catch (e) {
      if (!mounted) return;
      AppSnackbar.showError(
        context,
        context.l10n.settings_undo_import_failed(e.toString()),
      );
    } finally {
      if (mounted) _isUndoingImport = false;
    }
  }

  Future<void> _clearTodayData() async {
    final confirmed = await _showConfirmDialog(
      title: context.l10n.settings_clear_today_dialog_title,
      message: context.l10n.settings_clear_today_dialog_msg,
      icon: Icons.today_rounded,
    );

    if (!confirmed || !mounted) return;

    try {
      final firestore = FirestoreService.instance;
      final txns = await firestore.getAllTransactions();
      final today = DateTime.now();
      final idsToDelete = txns
          .where((txn) =>
              txn.id != null &&
              txn.date.year == today.year &&
              txn.date.month == today.month &&
              txn.date.day == today.day)
          .map((txn) => txn.id!)
          .toList();

      await firestore.deleteTransactionsBatch(idsToDelete);
      final int deletedCount = idsToDelete.length;

      if (!mounted) return;

      Navigator.pop(context);
      widget.onDataCleared();

      AppSnackbar.showSuccess(
        context,
        context.l10n.settings_snack_deleted_today(deletedCount),
      );
    } catch (e) {
      if (!mounted) return;
      AppSnackbar.showError(
        context,
        context.l10n.settings_snack_error_toggle(e.toString()),
      );
    }
  }

  Future<void> _clearThisMonthData() async {
    final confirmed = await _showConfirmDialog(
      title: context.l10n.settings_clear_month_dialog_title,
      message: context.l10n.settings_clear_month_dialog_msg,
      icon: Icons.calendar_month_rounded,
    );

    if (!confirmed || !mounted) return;

    try {
      final firestore = FirestoreService.instance;
      final txns = await firestore.getAllTransactions();
      final now = DateTime.now();
      final idsToDelete = txns
          .where((txn) =>
              txn.id != null &&
              txn.date.year == now.year &&
              txn.date.month == now.month)
          .map((txn) => txn.id!)
          .toList();

      await firestore.deleteTransactionsBatch(idsToDelete);
      final int deletedCount = idsToDelete.length;

      if (!mounted) return;

      Navigator.pop(context);
      widget.onDataCleared();

      AppSnackbar.showSuccess(
        context,
        context.l10n.settings_snack_deleted_month(deletedCount),
      );
    } catch (e) {
      if (!mounted) return;
      AppSnackbar.showError(
        context,
        context.l10n.settings_snack_error_toggle(e.toString()),
      );
    }
  }

  Future<void> _clearAllData() async {
    final confirmed = await _showConfirmDialog(
      title: context.l10n.settings_clear_all_dialog_title,
      message: context.l10n.settings_clear_all_dialog_msg,
      isDangerous: true,
      icon: Icons.delete_forever_rounded,
    );

    if (!confirmed || !mounted) return;

    try {
      await FirestoreService.instance.clearAllData();

      if (!mounted) return;

      Navigator.pop(context);
      widget.onDataCleared();

      AppSnackbar.showSuccess(
        context,
        context.l10n.settings_snack_all_data_cleared,
      );
    } catch (e) {
      if (!mounted) return;
      AppSnackbar.showError(
        context,
        context.l10n.settings_snack_error_toggle(e.toString()),
      );
    }
  }

  Future<void> _handlePendingImportTap() async {
    final snap = _pendingImport;
    if (snap == null) return;
    final l10n = context.l10n;
    final action = await showDialog<String>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: Text(l10n.settings_pending_import_title(snap.rows.length)),
        content: Text(snap.fileName),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx, 'cancel'),
            child: Text(l10n.common_cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx, 'discard'),
            style: TextButton.styleFrom(foregroundColor: AppColors.expense),
            child: Text(l10n.settings_pending_import_discard),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogCtx, 'resume'),
            child: Text(l10n.settings_pending_import_resume),
          ),
        ],
      ),
    );
    if (!mounted) return;
    if (action == 'discard') {
      await CommitService.discardPendingImport();
      await _loadLatestImportBatch();
      return;
    }
    if (action == 'resume') {
      final elig = await ImportLimitsService.instance
          .evaluateEligibility(snap.rows.length);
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
      if (elig.maxAllowedNow <= 0) {
        AppSnackbar.showInfo(
          context,
          l10n.import_limit_daily_exhausted_msg(elig.usedToday, elig.dailyCap),
        );
        return;
      }
      final countToRun = snap.rows.length <= elig.maxAllowedNow
          ? snap.rows.length
          : elig.maxAllowedNow;
      final toCommit = snap.rows.sublist(0, countToRun);
      final remaining = snap.rows.sublist(countToRun);
      try {
        final result = await CommitService.commit(
          rows: toCommit,
          categoryMappings: snap.categoryMappings,
          fileName: snap.fileName,
          chunkSize: ImportLimitsService.instance.config.commitChunkSize,
          chunkDelayMs: ImportLimitsService.instance.config.chunkDelayMs,
          enforceLimits: true,
        );
        if (remaining.isEmpty) {
          await CommitService.discardPendingImport();
        } else {
          await CommitService.savePendingImport(
            fileName: snap.fileName,
            rows: remaining,
            categoryMappings: snap.categoryMappings,
          );
        }
        await _loadLatestImportBatch();
        if (!mounted) return;
        widget.onDataCleared();
        if (result.rowsCommitted > 0) {
          AppSnackbar.showSuccess(
            context,
            l10n.csv_import_success_message(result.rowsCommitted),
          );
        }
      } catch (e) {
        if (!mounted) return;
        AppSnackbar.showError(context, l10n.csv_import_err_prefix(e.toString()));
      }
    }
  }

  // ── Logout ──

  Future<void> _handleLogout() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await _showConfirmDialog(
      title: l10n.settings_logout_dialog_title,
      message: l10n.settings_logout_dialog_msg,
      confirmLabel: l10n.settings_btn_logout,
      icon: Icons.logout_rounded,
    );

    if (!confirmed || !mounted) return;

    final safeToSignOut = await confirmProceedWithPendingWrites(
      context,
      authService: _authService,
    );
    if (!safeToSignOut || !mounted) return;

    setState(() {
      _isAccountActionLoading = true;
      _accountActionMessage = l10n.settings_action_msg_logging_out;
    });

    try {
      await _authService.signOut();

      if (!mounted) return;

      // Navigate to login and clear all routes
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _isAccountActionLoading = false);
      AppSnackbar.showError(
        context,
        context.l10n.settings_snack_error_toggle(e.toString()),
      );
    }
  }

  // ── Delete Account (2-step) ──

  Future<void> _handleDeleteAccount() async {
    final l10n = AppLocalizations.of(context);
    // Step 1: First confirmation
    final firstConfirm = await _showConfirmDialog(
      title: l10n.settings_delete_account_dialog_title,
      message: l10n.settings_delete_account_dialog_msg,
      isDangerous: true,
      icon: Icons.person_remove_rounded,
    );

    if (!firstConfirm || !mounted) return;

    // Step 2: Type "DELETE" confirmation
    final secondConfirm = await _showTypeToConfirmDialog();

    if (!secondConfirm || !mounted) return;

    setState(() {
      _isAccountActionLoading = true;
      _accountActionMessage = l10n.settings_action_msg_deleting;
    });

    try {
      await _authService.deleteAccount();

      if (!mounted) return;

      // Navigate to login and clear all routes
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) =>
              LoginScreen(infoMessage: l10n.settings_snack_account_deleted),
        ),
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _isAccountActionLoading = false);

      if (e.toString() == 'requires-recent-login') {
        // Handle re-authentication requirement
        await _handleReauthAndDelete();
      } else {
        AppSnackbar.showError(
          context,
          context.l10n.settings_snack_error_toggle(e.toString()),
        );
      }
    }
  }

  Future<void> _handleReauthAndDelete() async {
    final l10n = AppLocalizations.of(context);
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final providers = user.providerData.map((p) => p.providerId).toList();

    if (providers.contains('google.com')) {
      final proceed = await _showConfirmDialog(
        title: l10n.settings_reauth_dialog_title,
        message: l10n.settings_reauth_dialog_msg,
        confirmLabel: l10n.settings_btn_verify_delete,
        isDangerous: true,
        icon: Icons.security_rounded,
      );
      if (!proceed) {
        if (mounted) {
          AppSnackbar.showWarning(
            context,
            l10n.settings_snack_deletion_cancelled,
          );
        }
        return;
      }
      if (!mounted) return;

      setState(() {
        _isAccountActionLoading = true;
        _accountActionMessage = l10n.settings_action_msg_verifying_identity;
      });

      bool success = false;
      try {
        success = await _authService.reauthenticate(allowInteractive: true);
      } catch (e) {
        if (!mounted) return;
        setState(() => _isAccountActionLoading = false);
        AppSnackbar.showError(context, '$e');
        return;
      }

      if (!success) {
        if (!mounted) return;
        setState(() => _isAccountActionLoading = false);
        AppSnackbar.showWarning(context, l10n.settings_snack_google_cancelled);
        return;
      }

      if (mounted) {
        setState(() {
          _isAccountActionLoading = true;
          _accountActionMessage = l10n.settings_action_msg_deleting;
        });
        try {
          await _authService.deleteAccount(skipReauth: true);
          if (!mounted) return;
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) =>
                  LoginScreen(infoMessage: l10n.settings_snack_account_deleted),
            ),
            (route) => false,
          );
        } catch (e) {
          if (mounted) {
            setState(() => _isAccountActionLoading = false);
            AppSnackbar.showError(
              context,
              context.l10n.settings_snack_error_toggle(e.toString()),
            );
          }
        }
      }
    } else if (providers.contains('password')) {
      final password = await _showPasswordDialog();
      if (password == null) {
        if (mounted) {
          AppSnackbar.showWarning(
            context,
            l10n.settings_snack_deletion_cancelled,
          );
        }
        return;
      }
      if (!mounted) return;

      setState(() {
        _isAccountActionLoading = true;
        _accountActionMessage = l10n.settings_action_msg_verifying_password;
      });

      bool success = false;
      try {
        success = await _authService.reauthenticate(
          email: user.email,
          password: password,
        );
      } catch (e) {
        if (!mounted) return;
        setState(() => _isAccountActionLoading = false);
        AppSnackbar.showError(context, '$e');
        return;
      }

      if (!success) {
        if (mounted) {
          setState(() => _isAccountActionLoading = false);
          AppSnackbar.showError(
            context,
            l10n.settings_snack_incorrect_password,
          );
        }
        return;
      }

      if (mounted) {
        setState(() {
          _isAccountActionLoading = true;
          _accountActionMessage = l10n.settings_action_msg_deleting;
        });
        try {
          await _authService.deleteAccount(skipReauth: true);
          if (!mounted) return;
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) =>
                  LoginScreen(infoMessage: l10n.settings_snack_account_deleted),
            ),
            (route) => false,
          );
        } catch (e) {
          if (mounted) {
            setState(() => _isAccountActionLoading = false);
            AppSnackbar.showError(
              context,
              context.l10n.settings_snack_error_toggle(e.toString()),
            );
          }
        }
      }
    } else if (user.isAnonymous) {
      try {
        await _authService.deleteAccount(skipReauth: true);
        if (!mounted) return;
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (_) =>
                LoginScreen(infoMessage: l10n.settings_snack_account_deleted),
          ),
          (route) => false,
        );
      } catch (e) {
        if (mounted) {
          AppSnackbar.showError(
            context,
            context.l10n.settings_snack_error_toggle(e.toString()),
          );
        }
      }
    }
  }

  // ───────────────────────── Dialogs ─────────────────────────

  Future<bool> _showConfirmDialog({
    required String title,
    required String message,
    String? confirmLabel,
    bool isDangerous = false,
    IconData? icon,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => _ConfirmDialog(
        title: title,
        message: message,
        confirmLabel:
            confirmLabel ??
            (isDangerous
                ? AppLocalizations.of(context).settings_btn_delete
                : AppLocalizations.of(context).settings_btn_confirm),
        isDangerous: isDangerous,
        icon:
            icon ??
            (isDangerous
                ? Icons.delete_forever_rounded
                : Icons.help_outline_rounded),
      ),
    );

    return result ?? false;
  }

  Future<bool> _showTypeToConfirmDialog() async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => const _TypeToConfirmDialog(),
    );
    return result ?? false;
  }

  Future<String?> _showPasswordDialog() async {
    return showDialog<String>(
      context: context,
      builder: (context) => const _PasswordDialog(),
    );
  }

  // ───────────────────────── BUILD UI ─────────────────────────

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final maxHeight = MediaQuery.sizeOf(context).height * 0.92;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Container(
      constraints: BoxConstraints(maxHeight: maxHeight),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.backgroundOf(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Stack(
        children: [
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(isDark),
                Padding(
                  padding: EdgeInsets.fromLTRB(20, 22, 20, bottomInset + 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // ── Appearance & home ──
                      _sectionLabel(context.l10n.settings_section_appearance),
                      _card(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(14),
                            child: _buildThemeSelector(isDark),
                          ),
                        ],
                      ),
                      const SizedBox(height: 26),

                      // ── Currency & Region ──
                      _sectionLabel(
                        context.l10n.settings_section_currency_region,
                      ),
                      ValueListenableBuilder<int>(
                        valueListenable: CurrencyService.currencyNotifier,
                        builder: (context, _, __) {
                          final isNonIndia =
                              CurrencyService.countryCode != 'IN';
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _card(
                                children: [
                                  ValueListenableBuilder<Locale>(
                                    valueListenable:
                                        LocaleService.localeNotifier,
                                    builder: (context, currentLocale, _) {
                                      final currentLang = supportedLanguages
                                          .firstWhere(
                                            (l) =>
                                                l.code ==
                                                currentLocale.languageCode,
                                            orElse: () =>
                                                supportedLanguages.first,
                                          );
                                      return _tile(
                                        icon: Icons.translate_rounded,
                                        title: context.l10n.settings_language,
                                        subtitle: currentLang.nativeName,
                                        trailingIcon:
                                            Icons.chevron_right_rounded,
                                        onTap: () =>
                                            LanguagePickerSheet.show(context),
                                      );
                                    },
                                  ),
                                  _tile(
                                    icon: Icons.language_rounded,
                                    title: context
                                        .l10n
                                        .settings_country_currency_title,
                                    subtitle: context.l10n
                                        .settings_country_currency_subtitle(
                                          CurrencyService.currencyCode,
                                          CurrencyService.currencySymbol,
                                        ),
                                    trailingIcon: Icons.chevron_right_rounded,
                                    onTap: () =>
                                        CurrencyPickerSheet.show(context),
                                  ),
                                ],
                              ),
                              // Show info banner for non-India users
                              if (isNonIndia) ...[
                                const SizedBox(height: 10),
                                _nonIndiaTipBanner(),
                              ],
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 26),

                      // ── Home balance ──
                      _sectionLabel(context.l10n.settings_section_home_balance),
                      _card(
                        children: [
                          _buildSwitchRow(
                            icon: Icons.swap_horiz_rounded,
                            title:
                                context.l10n.settings_home_balance_debts_title,
                            subtitle: _includeDebtsInBalance
                                ? context
                                      .l10n
                                      .settings_home_balance_debts_sub_on
                                : context
                                      .l10n
                                      .settings_home_balance_debts_sub_off,
                            value: _includeDebtsInBalance,
                            onChanged: _toggleIncludeDebts,
                          ),
                        ],
                      ),
                      const SizedBox(height: 26),

                      // ── Smart tracking ──
                      _sectionLabel(
                        context.l10n.settings_section_smart_tracking,
                      ),
                      _card(
                        children: [
                          _buildSwitchRow(
                            icon: Icons.bolt_rounded,
                            title: context.l10n.settings_smart_tracking_title,
                            subtitle:
                                context.l10n.settings_smart_tracking_subtitle,
                            value: _autoDetectionEnabled,
                            isLoading: _isLoading,
                            onChanged: _toggleAutoDetection,
                          ),
                          AnimatedSize(
                            duration: const Duration(milliseconds: 260),
                            curve: Curves.easeInOutCubic,
                            alignment: Alignment.topCenter,
                            child: _autoDetectionEnabled
                                ? Column(
                                    children: [
                                      _divider(),
                                      _tile(
                                        icon:
                                            Icons.battery_charging_full_rounded,
                                        title: context
                                            .l10n
                                            .settings_battery_optimization_title,
                                        subtitle: context
                                            .l10n
                                            .settings_battery_optimization_subtitle,
                                        trailingIcon: Icons.open_in_new_rounded,
                                        onTap: () =>
                                            NotificationService.openBatteryOptimizationSettings(),
                                      ),
                                      _divider(),
                                      _tile(
                                        icon: Icons.rocket_launch_outlined,
                                        title: context
                                            .l10n
                                            .settings_autostart_title,
                                        subtitle: context
                                            .l10n
                                            .settings_autostart_subtitle,
                                        trailingIcon: Icons.open_in_new_rounded,
                                        onTap: () =>
                                            NotificationService.openAutoStartSettings(),
                                      ),
                                    ],
                                  )
                                : const SizedBox(width: double.infinity),
                          ),
                        ],
                      ),
                      const SizedBox(height: 26),

                      // ── Data ──
                      _sectionLabel(context.l10n.settings_section_data),
                      _card(
                        children: [
                          _tile(
                            icon: Icons.file_download_outlined,
                            title: context.l10n.settings_export_csv,
                            subtitle: context.l10n.settings_export_csv_subtitle,
                            onTap: _showExportCsvDialog,
                          ),
                          _divider(),
                          _tile(
                            icon: Icons.file_upload_outlined,
                            title: context.l10n.settings_import_csv,
                            subtitle: context.l10n.settings_import_csv_subtitle,
                            onTap: _openImportIntroSheet,
                          ),
                          if (_pendingImport != null) ...[
                            _divider(),
                            _tile(
                              icon: Icons.pending_actions_rounded,
                              title: context.l10n.settings_pending_import_title(
                                _pendingImport!.rows.length,
                              ),
                              subtitle: context.l10n.settings_pending_import_subtitle,
                              onTap: _handlePendingImportTap,
                            ),
                          ],
                          _divider(),
                          _tile(
                            icon: Icons.undo_rounded,
                            title: context.l10n.settings_undo_import,
                            subtitle: _latestImportBatch != null
                                ? context.l10n.settings_undo_import_last_batch(
                                    _latestImportBatch!.committedCount > 0
                                        ? _latestImportBatch!.committedCount
                                        : _latestImportBatch!.count,
                                    AppDateFormat.formatDate(
                                      _latestImportBatch!.startedAt,
                                      pattern: 'dd MMM yyyy',
                                      locale: Localizations.localeOf(
                                        context,
                                      ).toLanguageTag(),
                                    ),
                                  )
                                : context.l10n.settings_undo_import_subtitle,
                            onTap: _showUndoImportDialog,
                          ),
                          _divider(),
                          _tile(
                            icon: Icons.today_rounded,
                            title: context.l10n.settings_clear_today_title,
                            subtitle:
                                context.l10n.settings_clear_today_subtitle,
                            onTap: _clearTodayData,
                          ),
                          _divider(),
                          _tile(
                            icon: Icons.calendar_month_rounded,
                            title: context.l10n.settings_clear_month_title,
                            subtitle:
                                context.l10n.settings_clear_month_subtitle,
                            onTap: _clearThisMonthData,
                          ),
                          _divider(),
                          _tile(
                            icon: Icons.delete_sweep_rounded,
                            title: context.l10n.settings_clear_all_title,
                            subtitle: context.l10n.settings_clear_all_subtitle,
                            color: AppColors.expense,
                            onTap: _clearAllData,
                          ),
                        ],
                      ),
                      const SizedBox(height: 26),

                      // ── Help & support ──
                      _sectionLabel(context.l10n.settings_section_help_support),
                      _card(
                        children: [
                          _tile(
                            icon: Icons.star_rate_rounded,
                            title: context.l10n.settings_rate_play_title,
                            subtitle: context.l10n.settings_rate_play_subtitle,
                            color: const Color(0xFFFFB300),
                            tintOnly: true,
                            onTap: () => FeedbackService.openPlayStore(context),
                          ),
                          _divider(),
                          _tile(
                            icon: Icons.bug_report_outlined,
                            title: context.l10n.settings_report_bug_title,
                            subtitle: context.l10n.settings_report_bug_subtitle,
                            onTap: () => FeedbackService.reportBug(context),
                          ),
                          _divider(),
                          _tile(
                            icon: Icons.lightbulb_outline_rounded,
                            title: context.l10n.settings_request_feature_title,
                            subtitle:
                                context.l10n.settings_request_feature_subtitle,
                            onTap: () =>
                                FeedbackService.requestFeature(context),
                          ),
                          _divider(),
                          _tile(
                            icon: Icons.local_cafe_outlined,
                            title: context.l10n.settings_buy_chai_title,
                            subtitle: context.l10n.settings_buy_chai_subtitle,
                            color: const Color(0xFFFF9800),
                            tintOnly: true,
                            onTap: () => SupportService.openBuyMeChai(context),
                          ),
                          _divider(),
                          _tile(
                            icon: Icons.privacy_tip_outlined,
                            title: context.l10n.settings_privacy_policy_title,
                            subtitle:
                                context.l10n.settings_privacy_policy_subtitle,
                            trailingIcon: Icons.open_in_new_rounded,
                            onTap: () =>
                                LegalService.openPrivacyPolicy(context),
                          ),
                          _divider(),
                          _tile(
                            icon: Icons.description_outlined,
                            title: context.l10n.settings_terms_title,
                            subtitle: context.l10n.settings_terms_subtitle,
                            trailingIcon: Icons.open_in_new_rounded,
                            onTap: () => LegalService.openTerms(context),
                          ),
                        ],
                      ),
                      const SizedBox(height: 26),

                      // ── Account ──
                      _sectionLabel(context.l10n.settings_section_account),
                      _card(
                        children: [
                          if (FirebaseAuth.instance.currentUser?.isAnonymous ==
                              true) ...[
                            _tile(
                              icon: Icons.cloud_done_rounded,
                              title: context.l10n.settings_save_account_title,
                              subtitle:
                                  context.l10n.settings_save_account_subtitle,
                              color: AppColors.primary,
                              onTap: () {
                                Navigator.pop(context);
                                SaveGuestAccountModal.show(context);
                              },
                            ),
                            _divider(),
                          ],
                          _tile(
                            icon: Icons.logout_rounded,
                            title: context.l10n.settings_sign_out_title,
                            subtitle: context.l10n.settings_sign_out_subtitle,
                            onTap: _isAccountActionLoading
                                ? null
                                : _handleLogout,
                          ),
                          _divider(),
                          _tile(
                            icon: Icons.person_remove_outlined,
                            title: context.l10n.settings_delete_account_title,
                            subtitle:
                                context.l10n.settings_delete_account_subtitle,
                            color: AppColors.expense,
                            onTap: _isAccountActionLoading
                                ? null
                                : _handleDeleteAccount,
                          ),
                        ],
                      ),
                      const SizedBox(height: 26),

                      // ── Footer ──
                      Center(
                        child: Column(
                          children: [
                            Text(
                              context.l10n.settings_footer_version(_appVersion),
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.2,
                                color: AppColors.textSecondaryOf(
                                  context,
                                ).withValues(alpha: 0.8),
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              context.l10n.settings_footer_tagline,
                              style: TextStyle(
                                fontSize: 11,
                                color: AppColors.textSecondaryOf(
                                  context,
                                ).withValues(alpha: 0.55),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Loading overlay during account delete/logout
          if (_isAccountActionLoading)
            Positioned.fill(
              child: AbsorbPointer(
                child: Container(
                  color: Colors.black.withValues(alpha: 0.65),
                  child: Center(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 40),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 26,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.cardOf(context),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.35),
                            blurRadius: 28,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const BuddyLoadingIndicator(size: 72),
                          const SizedBox(height: 16),
                          Text(
                            _accountActionMessage ??
                                context.l10n.settings_action_msg_wait,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimaryOf(context),
                              letterSpacing: -0.3,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            context.l10n.settings_action_msg_wait_moment,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textSecondaryOf(context),
                            ),
                          ),
                        ],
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

  // ───────────────────────── Header ─────────────────────────

  Widget _buildHeader(bool isDark) {
    final user = FirebaseAuth.instance.currentUser;
    final email = user?.email ?? 'Logged In User';
    final displayName = user?.displayName;
    final hasName = displayName != null && displayName.isNotEmpty;
    final photoUrl = user?.photoURL;
    final hasPhoto = photoUrl != null && photoUrl.trim().isNotEmpty;
    final initial =
        (hasName ? displayName[0] : (email.isNotEmpty ? email[0] : 'U'))
            .toUpperCase();

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? const [Color(0xFF0F2624), Color(0xFF163E3B), Color(0xFF1E5D57)]
              : const [_headerDark, Color(0xFF1E5D57), Color(0xFF2C7A72)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: _headerDark.withValues(alpha: 0.28),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.32),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Title row
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.settings_title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.6,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      context.l10n.settings_subtitle,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.72),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  HapticFeedback.lightImpact();
                  Navigator.pop(context);
                },
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.14),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.28),
                      width: 1.2,
                    ),
                  ),
                  child: const Icon(
                    Icons.close_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // Frosted profile card
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: isDark ? 0.08 : 0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.18),
                width: 1.2,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.16),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.32),
                      width: 1.4,
                    ),
                    image: hasPhoto
                        ? DecorationImage(
                            image: NetworkImage(photoUrl),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: hasPhoto
                      ? null
                      : Text(
                          initial,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (hasName) ...[
                        Text(
                          displayName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis, // ellipsis-ok: user data
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 2),
                      ],
                      Text(
                        email,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis, // ellipsis-ok: user data
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // Status chips
          Row(
            children: [
              Expanded(
                child: _statusChip(
                  icon: Icons.bolt_rounded,
                  label: context.l10n.settings_chip_autodetect,
                  value: _autoDetectionEnabled
                      ? context.l10n.settings_chip_on
                      : context.l10n.settings_chip_off,
                  color: _autoDetectionEnabled ? _mint : Colors.white70,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ValueListenableBuilder<ThemeMode>(
                  valueListenable: ThemeService.themeModeNotifier,
                  builder: (context, mode, _) {
                    final label = mode == ThemeMode.system
                        ? context.l10n.profile_theme_system
                        : (mode == ThemeMode.light
                              ? context.l10n.profile_theme_light
                              : context.l10n.profile_theme_dark);
                    return _statusChip(
                      icon: Icons.palette_outlined,
                      label: context.l10n.settings_chip_theme,
                      value: label,
                      color: Colors.white,
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statusChip({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: 0.2),
            ),
            child: Icon(icon, size: 14, color: color),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  softWrap: true,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.72),
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  value,
                  maxLines: 1,
                  softWrap: true,
                  style: TextStyle(
                    color: color,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────── Building blocks ─────────────────────────

  /// Info banner shown under "Currency & region" for non-India users.
  /// - When global parsing is OFF: explains manual entry is needed for now.
  /// - When global parsing is ON: tips the user to enable transaction alerts
  ///   in their bank app.
  Widget _nonIndiaTipBanner() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF1E2A38) : const Color(0xFFEFF6FF);
    final borderColor = isDark
        ? const Color(0xFF2D4A6B)
        : const Color(0xFFBFDBFE);
    final textColor = isDark
        ? const Color(0xFF93C5FD)
        : const Color(0xFF1D4ED8);

    final String message = _globalParsingEnabled
        ? context.l10n.settings_non_india_tip_active
        : context.l10n.settings_non_india_tip_pending;

    final IconData icon = _globalParsingEnabled
        ? Icons.check_circle_outline_rounded
        : Icons.info_outline_rounded;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: textColor),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: TextStyle(fontSize: 13, color: textColor, height: 1.45),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 4, bottom: 10),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: AppColors.textSecondaryOf(context),
        ),
      ),
    );
  }

  /// Rounded card that holds a vertical stack of rows.
  Widget _card({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardOf(context),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.borderOf(context).withValues(alpha: 0.5),
        ),
        boxShadow: AppColors.cardShadowOf(context),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }

  /// Hairline divider; default inset aligns with row text.
  Widget _divider({double inset = 66}) {
    return Divider(
      height: 1,
      thickness: 0.8,
      indent: inset,
      color: AppColors.borderOf(context).withValues(alpha: 0.5),
    );
  }

  Widget _leadingIcon(IconData icon, Color tint) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: tint.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(11),
      ),
      child: Icon(icon, size: 19, color: tint),
    );
  }

  /// Tappable row. [color] turns the whole row into a "danger"/accent row;
  /// with [tintOnly] only the icon is coloured and the title stays neutral.
  Widget _tile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback? onTap,
    Color? color,
    bool tintOnly = false,
    IconData trailingIcon = Icons.chevron_right_rounded,
  }) {
    final iconTint = color ?? AppColors.primary;
    final titleColor = (color != null && !tintOnly)
        ? color
        : AppColors.textPrimaryOf(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap == null
            ? null
            : () {
                HapticFeedback.selectionClick();
                onTap();
              },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              _leadingIcon(icon, iconTint),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: titleColor,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondaryOf(context),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                trailingIcon,
                size: trailingIcon == Icons.chevron_right_rounded ? 20 : 16,
                color: AppColors.textSecondaryOf(
                  context,
                ).withValues(alpha: 0.55),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSwitchRow({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    bool isLoading = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          _leadingIcon(icon, AppColors.primary),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimaryOf(context),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondaryOf(context),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 54,
            child: Center(
              child: isLoading
                  ? const BuddyLoadingIndicator(size: 20)
                  : Switch.adaptive(
                      value: value,
                      onChanged: (v) {
                        HapticFeedback.lightImpact();
                        onChanged(v);
                      },
                      activeTrackColor: AppColors.primary,
                    ),
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────── Theme selector ─────────────────────────

  Widget _buildThemeSelector(bool isDark) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeService.themeModeNotifier,
      builder: (context, mode, _) {
        final selectedIndex = mode == ThemeMode.system
            ? 0
            : (mode == ThemeMode.light ? 1 : 2);

        return Container(
          height: 46,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF141A22) : const Color(0xFFEFF2F6),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.08)
                  : Colors.black.withValues(alpha: 0.05),
            ),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final tabWidth = constraints.maxWidth / 3;
              return Stack(
                children: [
                  AnimatedPositionedDirectional(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    start: selectedIndex * tabWidth,
                    top: 0,
                    bottom: 0,
                    width: tabWidth,
                    child: Container(
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF243040)
                            : AppColors.cardOf(context),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.12)
                              : Colors.black.withValues(alpha: 0.04),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(
                              alpha: isDark ? 0.35 : 0.06,
                            ),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      _themeTab(
                        title: context.l10n.profile_theme_system,
                        icon: Icons.brightness_auto_rounded,
                        isSelected: selectedIndex == 0,
                        isDark: isDark,
                        onTap: () =>
                            ThemeService.setThemeMode(ThemeMode.system),
                      ),
                      _themeTab(
                        title: context.l10n.profile_theme_light,
                        icon: Icons.light_mode_rounded,
                        isSelected: selectedIndex == 1,
                        isDark: isDark,
                        onTap: () => ThemeService.setThemeMode(ThemeMode.light),
                      ),
                      _themeTab(
                        title: context.l10n.profile_theme_dark,
                        icon: Icons.dark_mode_rounded,
                        isSelected: selectedIndex == 2,
                        isDark: isDark,
                        onTap: () => ThemeService.setThemeMode(ThemeMode.dark),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  Widget _themeTab({
    required String title,
    required IconData icon,
    required bool isSelected,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    final activeColor = AppColors.textPrimaryOf(context);
    final inactiveColor = isDark
        ? Colors.white.withValues(alpha: 0.45)
        : AppColors.textSecondaryOf(context);

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        child: Center(
          child: FittedBox( // fit-ok: bounded layout scale
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 16,
                  color: isSelected ? AppColors.primary : inactiveColor,
                ),
                const SizedBox(width: 6),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected ? activeColor : inactiveColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ───────────────────────── Dialogs ─────────────────────────

/// Shared chrome for every dialog: icon badge, title, body, action row.
class _DialogShell extends StatelessWidget {
  final IconData icon;
  final Color accent;
  final String title;
  final List<Widget> body;
  final Widget actions;

  const _DialogShell({
    required this.icon,
    required this.accent,
    required this.title,
    required this.body,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
        decoration: BoxDecoration(
          color: AppColors.cardOf(context),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: AppColors.borderOf(
              context,
            ).withValues(alpha: isDark ? 0.35 : 0.2),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.5 : 0.15),
              blurRadius: 28,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: isDark ? 0.18 : 0.12),
                shape: BoxShape.circle,
                border: Border.all(
                  color: accent.withValues(alpha: 0.28),
                  width: 1.5,
                ),
              ),
              child: Icon(icon, color: accent, size: 26),
            ),
            const SizedBox(height: 18),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textPrimaryOf(context),
                fontSize: 19,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 10),
            ...body,
            const SizedBox(height: 22),
            actions,
          ],
        ),
      ),
    );
  }
}

class _DialogButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final Color? fill; // null → neutral ghost button

  const _DialogButton({required this.label, required this.onTap, this.fill});

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final enabled = onTap != null;
    final filled = fill != null;
    final bg = filled
        ? (enabled ? fill! : fill!.withValues(alpha: 0.38))
        : (isDark
              ? Colors.white.withValues(alpha: 0.06)
              : AppColors.surfaceOf(context));

    return InkWell(
      onTap: onTap == null
          ? null
          : () {
              HapticFeedback.lightImpact();
              onTap!();
            },
      borderRadius: BorderRadius.circular(14),
      child: Container(
        constraints: const BoxConstraints(minHeight: 46),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 11),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          border: filled
              ? null
              : Border.all(
                  color: AppColors.borderOf(context).withValues(alpha: 0.3),
                ),
          boxShadow: (filled && enabled)
              ? [
                  BoxShadow(
                    color: fill!.withValues(alpha: 0.35),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ]
              : null,
        ),
        child: AdaptiveLabel(
          text: label,
          maxLines: 2,
          style: TextStyle(
            fontSize: 14,
            fontWeight: filled ? FontWeight.w700 : FontWeight.w600,
            color: filled
                ? (enabled
                      ? Colors.white
                      : Colors.white.withValues(alpha: 0.6))
                : AppColors.textPrimaryOf(context),
          ),
        ),
      ),
    );
  }
}

InputDecoration _dialogFieldDecoration(
  BuildContext context, {
  required String hint,
  required Color focusColor,
  double letterSpacing = 0,
  Widget? prefixIcon,
  Widget? suffixIcon,
}) {
  final isDark = AppColors.isDark(context);
  OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: BorderSide(color: c, width: w),
  );
  final base = AppColors.borderOf(context).withValues(alpha: 0.4);

  return InputDecoration(
    hintText: hint,
    hintStyle: TextStyle(
      color: AppColors.textLightOf(context),
      letterSpacing: letterSpacing,
      fontWeight: FontWeight.w600,
    ),
    filled: true,
    fillColor: isDark ? const Color(0xFF141920) : AppColors.surfaceOf(context),
    prefixIcon: prefixIcon,
    suffixIcon: suffixIcon,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    border: border(base),
    enabledBorder: border(base),
    focusedBorder: border(focusColor, 1.8),
  );
}

class _ConfirmDialog extends StatelessWidget {
  final String title;
  final String message;
  final String confirmLabel;
  final bool isDangerous;
  final IconData icon;

  const _ConfirmDialog({
    required this.title,
    required this.message,
    required this.confirmLabel,
    required this.isDangerous,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final accent = isDangerous
        ? _SettingsModalState._danger
        : AppColors.primary;

    return _DialogShell(
      icon: icon,
      accent: accent,
      title: title,
      body: [
        Text(
          message,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.textSecondaryOf(context),
            fontSize: 13.5,
            height: 1.45,
          ),
        ),
      ],
      actions: Row(
        children: [
          Expanded(
            child: _DialogButton(
              label: AppLocalizations.of(context).settings_btn_cancel,
              onTap: () => Navigator.pop(context, false),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _DialogButton(
              label: confirmLabel,
              fill: accent,
              onTap: () => Navigator.pop(context, true),
            ),
          ),
        ],
      ),
    );
  }
}

class _TypeToConfirmDialog extends StatefulWidget {
  const _TypeToConfirmDialog();

  @override
  State<_TypeToConfirmDialog> createState() => _TypeToConfirmDialogState();
}

class _TypeToConfirmDialogState extends State<_TypeToConfirmDialog> {
  final TextEditingController _controller = TextEditingController();
  bool _isValid = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      final valid = _controller.text.trim().toUpperCase() == 'DELETE';
      if (valid != _isValid) setState(() => _isValid = valid);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    const danger = _SettingsModalState._danger;

    return _DialogShell(
      icon: Icons.warning_amber_rounded,
      accent: danger,
      title: l10n.settings_type_delete_title,
      body: [
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: TextStyle(
              color: AppColors.textSecondaryOf(context),
              fontSize: 13.5,
              height: 1.45,
            ),
            children: [
              TextSpan(text: l10n.settings_type_delete_prefix),
              TextSpan(
                text: l10n.settings_type_delete_keyword,
                style: const TextStyle(
                  color: danger,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
              TextSpan(text: l10n.settings_type_delete_suffix),
            ],
          ),
        ),
        const SizedBox(height: 18),
        TextField(
          controller: _controller,
          autofocus: true,
          textAlign: TextAlign.center,
          textCapitalization: TextCapitalization.characters,
          style: TextStyle(
            color: AppColors.textPrimaryOf(context),
            fontSize: 16,
            fontWeight: FontWeight.w800,
            letterSpacing: 3,
          ),
          decoration: _dialogFieldDecoration(
            context,
            hint: l10n.settings_type_delete_hint,
            letterSpacing: 3,
            focusColor: danger,
          ),
        ),
      ],
      actions: Row(
        children: [
          Expanded(
            child: _DialogButton(
              label: l10n.settings_btn_cancel,
              onTap: () => Navigator.pop(context, false),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _DialogButton(
              label: l10n.settings_btn_delete_forever,
              fill: danger,
              onTap: _isValid ? () => Navigator.pop(context, true) : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _PasswordDialog extends StatefulWidget {
  const _PasswordDialog();

  @override
  State<_PasswordDialog> createState() => _PasswordDialogState();
}

class _PasswordDialogState extends State<_PasswordDialog> {
  final TextEditingController _controller = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    const danger = _SettingsModalState._danger;

    return _DialogShell(
      icon: Icons.lock_outline_rounded,
      accent: danger,
      title: l10n.settings_password_dialog_title,
      body: [
        Text(
          l10n.settings_password_dialog_msg,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.textSecondaryOf(context),
            fontSize: 13.5,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 18),
        TextField(
          controller: _controller,
          obscureText: _obscure,
          autofocus: true,
          style: TextStyle(
            color: AppColors.textPrimaryOf(context),
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
          decoration: _dialogFieldDecoration(
            context,
            hint: l10n.settings_password_dialog_hint,
            focusColor: danger,
            prefixIcon: const Icon(Icons.key_rounded, size: 20, color: danger),
            suffixIcon: IconButton(
              icon: Icon(
                _obscure
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                size: 20,
                color: AppColors.textSecondaryOf(context),
              ),
              onPressed: () => setState(() => _obscure = !_obscure),
            ),
          ),
        ),
      ],
      actions: Row(
        children: [
          Expanded(
            child: _DialogButton(
              label: l10n.settings_btn_cancel,
              onTap: () => Navigator.pop(context, null),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _DialogButton(
              label: l10n.settings_btn_confirm,
              fill: danger,
              onTap: () => Navigator.pop(context, _controller.text),
            ),
          ),
        ],
      ),
    );
  }
}
