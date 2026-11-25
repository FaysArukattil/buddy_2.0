import 'package:flutter/material.dart';
import '../../services/csv_import/commit_models.dart';
import '../../services/csv_import/commit_service.dart';
import '../../services/locale_service.dart';
import '../../services/sync_status_service.dart';
import '../../utils/colors.dart';

/// Subtle pill shown ONLY when local writes have not yet synced to Firestore
/// (`hasPendingWrites == true` or native queue non-empty). Renders zero pixels
/// when synced so baseline screens keep exact pixel layout.
class SyncStatusBanner extends StatelessWidget {
  final EdgeInsetsGeometry padding;

  const SyncStatusBanner({
    super.key,
    this.padding = const EdgeInsets.fromLTRB(16, 10, 16, 0),
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<SyncStatusSnapshot>(
      valueListenable: SyncStatusService.instance.notifier,
      builder: (context, status, _) {
        if (!status.hasPendingWrites) {
          return const SizedBox.shrink();
        }
        final l10n = context.l10n;
        final isDark = AppColors.isDark(context);
        final count = status.totalPendingCount;
        final accent = status.isOffline
            ? (isDark ? const Color(0xFFFBBF24) : const Color(0xFFD97706))
            : AppColors.primary;

        return Semantics(
          liveRegion: true,
          child: Padding(
            padding: padding,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: isDark ? 0.16 : 0.10),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: accent.withValues(alpha: 0.30),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Icon(
                    status.isOffline
                        ? Icons.cloud_off_rounded
                        : Icons.cloud_upload_outlined,
                    size: 16,
                    color: accent,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.sync_pending_count(count),
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Non-blocking recovery card shown when an interrupted CSV import exists on disk.
/// Renders zero pixels when no interrupted import is active.
class InterruptedImportBanner extends StatelessWidget {
  final VoidCallback onContinue;
  final VoidCallback onUndo;
  final VoidCallback onKeep;

  const InterruptedImportBanner({
    super.key,
    required this.onContinue,
    required this.onUndo,
    required this.onKeep,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<PendingImportSnapshot?>(
      valueListenable: CommitService.interruptedImportNotifier,
      builder: (context, snap, _) {
        if (snap == null || snap.rows.isEmpty) {
          return const SizedBox.shrink();
        }
        final l10n = context.l10n;
        final isDark = AppColors.isDark(context);
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.cardOf(context),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.primary.withValues(alpha: 0.35)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.restore_rounded,
                      size: 18,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.import_interrupted_title(
                          snap.savedCount,
                          snap.totalCount,
                        ),
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    FilledButton.tonal(
                      onPressed: onContinue,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        minimumSize: const Size(0, 32),
                      ),
                      child: Text(l10n.import_interrupted_continue),
                    ),
                    OutlinedButton(
                      onPressed: onUndo,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.expense,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        minimumSize: const Size(0, 32),
                      ),
                      child: Text(l10n.import_interrupted_undo),
                    ),
                    TextButton(
                      onPressed: onKeep,
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        minimumSize: const Size(0, 32),
                      ),
                      child: Text(l10n.import_interrupted_keep),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
