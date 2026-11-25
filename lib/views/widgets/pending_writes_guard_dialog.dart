import 'package:flutter/material.dart';
import '../../services/auth_service.dart';
import '../../services/locale_service.dart';
import '../../services/sync_status_service.dart';
import '../../utils/colors.dart';

/// Awaits pending Firestore writes for up to [flushTimeout] before sign-out or
/// destructive account operations. If writes still remain pending afterwards,
/// shows a localized confirmation dialog offering [Wait] or [Sign out anyway].
/// Returns `true` when safe (or explicitly confirmed by the user).
Future<bool> confirmProceedWithPendingWrites(
  BuildContext context, {
  required AuthService authService,
  bool isDeleteAccount = false,
  Duration flushTimeout = const Duration(seconds: 5),
}) async {
  var pendingCount = authService.pendingWritesCount;
  if (pendingCount <= 0) return true;

  // Attempt brief automatic flush before interrupting the user.
  final flushed = await authService.waitForPendingWrites(timeout: flushTimeout);
  if (flushed) return true;

  pendingCount = SyncStatusService.instance.current.totalPendingCount;
  if (pendingCount <= 0 || !context.mounted) return true;

  for (;;) {
    if (!context.mounted) return false;
    final l10n = context.l10n;
    final isDark = AppColors.isDark(context);
    final countNow = SyncStatusService.instance.current.totalPendingCount;
    if (countNow <= 0) return true;

    final action = await showDialog<String>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF1E2832) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Row(
          children: [
            const Icon(Icons.cloud_off_rounded, color: Colors.amber, size: 22),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                l10n.auth_pending_sync_title,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          l10n.auth_pending_sync_message(countNow),
          style: TextStyle(
            fontSize: 13.5,
            color: isDark ? Colors.white70 : AppColors.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx, 'cancel'),
            child: Text(l10n.common_cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx, 'wait'),
            child: Text(l10n.auth_pending_sync_wait),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogCtx, 'proceed'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              isDeleteAccount
                  ? l10n.auth_pending_sync_delete_anyway
                  : l10n.auth_pending_sync_sign_out_anyway,
            ),
          ),
        ],
      ),
    );

    if (action == 'proceed') return true;
    if (action != 'wait') return false;

    final ok = await authService.waitForPendingWrites(timeout: flushTimeout);
    if (ok || SyncStatusService.instance.current.totalPendingCount <= 0) {
      return true;
    }
  }
}
