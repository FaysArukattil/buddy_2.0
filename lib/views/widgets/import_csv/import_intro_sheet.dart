// lib/views/widgets/import_csv/import_intro_sheet.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../services/locale_service.dart';
import '../../../utils/colors.dart';
import '../adaptive_label.dart';

/// Clean modal intro sheet shown when opening Import CSV from Settings > Data.
class ImportIntroSheet extends StatelessWidget {
  final VoidCallback onChooseFile;
  final VoidCallback? onDownloadSample;

  const ImportIntroSheet({
    super.key,
    required this.onChooseFile,
    this.onDownloadSample,
  });

  static Future<void> show(
    BuildContext context, {
    required VoidCallback onChooseFile,
    VoidCallback? onDownloadSample,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) => ImportIntroSheet(
        onChooseFile: () {
          Navigator.of(sheetCtx).pop();
          onChooseFile();
        },
        onDownloadSample: onDownloadSample == null
            ? null
            : () {
                Navigator.of(sheetCtx).pop();
                onDownloadSample();
              },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isDark = AppColors.isDark(context);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Container(
      padding: EdgeInsets.fromLTRB(24, 14, 24, 24 + bottomInset),
      decoration: BoxDecoration(
        color: AppColors.cardOf(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: isDark ? Colors.white24 : Colors.black12,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 22),
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.file_upload_outlined,
              size: 30,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.csv_import_intro_title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.4,
              color: AppColors.textPrimaryOf(context),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.csv_import_intro_body,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.5,
              height: 1.45,
              color: AppColors.textSecondaryOf(context),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 54),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.30),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  key: const ValueKey('intro_choose_file_button'),
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    onChooseFile();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: AdaptiveLabel(
                    text: l10n.csv_import_choose_file_btn,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (onDownloadSample != null) ...[
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: TextButton.icon(
                key: const ValueKey('intro_download_sample_button'),
                onPressed: () {
                  HapticFeedback.selectionClick();
                  onDownloadSample!();
                },
                style: TextButton.styleFrom(
                  minimumSize: const Size(48, 48),
                  foregroundColor: AppColors.primary,
                ),
                icon: const Icon(Icons.download_outlined, size: 18),
                label: Text(
                  l10n.csv_import_download_sample_btn,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
