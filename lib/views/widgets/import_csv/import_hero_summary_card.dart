// lib/views/widgets/import_csv/import_hero_summary_card.dart
import 'package:flutter/material.dart';
import '../../../services/locale_service.dart';
import '../../../utils/app_date_format.dart';
import '../../../utils/colors.dart';
import '../../../utils/format_utils.dart';

/// Emerald gradient hero header matching HomeScreen and StatisticsScreen patterns.
class ImportHeroSummaryCard extends StatelessWidget {
  final String fileName;
  final int transactionsFound;
  final (DateTime, DateTime)? dateRange;
  final double totalIncome;
  final double totalExpense;
  final String? detectedCaption;
  final VoidCallback onBack;
  final VoidCallback? onSaveRejected;
  final VoidCallback? onOpenAdvanced;

  const ImportHeroSummaryCard({
    super.key,
    required this.fileName,
    required this.transactionsFound,
    this.dateRange,
    required this.totalIncome,
    required this.totalExpense,
    this.detectedCaption,
    required this.onBack,
    this.onSaveRejected,
    this.onOpenAdvanced,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isDark = AppColors.isDark(context);
    final topPadding = MediaQuery.paddingOf(context).top;

    final localeTag = Localizations.localeOf(context).toLanguageTag();
    final rangeStr = dateRange == null
        ? null
        : '${AppDateFormat.formatDate(dateRange!.$1, pattern: 'dd MMM yyyy', locale: localeTag)} – ${AppDateFormat.formatDate(dateRange!.$2, pattern: 'dd MMM yyyy', locale: localeTag)}';

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? const [
                      Color(0xFF0F2624),
                      Color(0xFF163E3B),
                      Color(0xFF1E5D57),
                    ]
                  : const [
                      Color(0xFF0F3632),
                      Color(0xFF1E5D57),
                      Color(0xFF2C7A72),
                    ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(32),
              bottomRight: Radius.circular(32),
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF0F3632).withValues(alpha: 0.25),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(20, topPadding + 10, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _HeroCircleButton(
                      icon: Icons.arrow_back_rounded,
                      semanticLabel: l10n.common_cancel,
                      onTap: onBack,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.csv_import_title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            fileName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis, // ellipsis-ok: user data
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.78),
                              fontSize: 12.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (onSaveRejected != null || onOpenAdvanced != null)
                      PopupMenuButton<String>(
                        key: const ValueKey('import_overflow_menu'),
                        icon: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withValues(alpha: 0.14),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.26),
                            ),
                          ),
                          child: const Icon(
                            Icons.more_vert_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                        onSelected: (value) {
                          if (value == 'save_rejected' && onSaveRejected != null) {
                            onSaveRejected!();
                          } else if (value == 'advanced' && onOpenAdvanced != null) {
                            onOpenAdvanced!();
                          }
                        },
                        itemBuilder: (ctx) => [
                          if (onSaveRejected != null)
                            PopupMenuItem<String>(
                              value: 'save_rejected',
                              child: Row(
                                children: [
                                  const Icon(Icons.download_rounded, size: 18),
                                  const SizedBox(width: 10),
                                  Flexible(
                                    child: Text(l10n.csv_import_save_rejected_button),
                                  ),
                                ],
                              ),
                            ),
                          if (onOpenAdvanced != null)
                            PopupMenuItem<String>(
                              value: 'advanced',
                              child: Row(
                                children: [
                                  const Icon(Icons.tune_rounded, size: 18),
                                  const SizedBox(width: 10),
                                  Flexible(
                                    child: Text(l10n.csv_import_overflow_not_right),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        l10n.csv_import_tx_found(transactionsFound),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    if (rangeStr != null)
                      Text(
                        rangeStr,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.85),
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final scale = MediaQuery.textScalerOf(context).scale(1.0);
                    final sideBySide =
                        scale <= 1.25 && constraints.maxWidth >= 280;
                    if (sideBySide) {
                      return Row(
                        children: [
                          Expanded(
                            child: _MoneyStatPill(
                              label: l10n.home_tab_income,
                              amount: totalIncome,
                              accent: const Color(0xFF69F0AE),
                              prefix: '+',
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _MoneyStatPill(
                              label: l10n.home_tab_expense,
                              amount: totalExpense,
                              accent: const Color(0xFFFF8A80),
                              prefix: '-',
                            ),
                          ),
                        ],
                      );
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _MoneyStatPill(
                          label: l10n.home_tab_income,
                          amount: totalIncome,
                          accent: const Color(0xFF69F0AE),
                          prefix: '+',
                        ),
                        const SizedBox(height: 8),
                        _MoneyStatPill(
                          label: l10n.home_tab_expense,
                          amount: totalExpense,
                          accent: const Color(0xFFFF8A80),
                          prefix: '-',
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        if (detectedCaption != null && detectedCaption!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
            child: Text(
              detectedCaption!,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondaryOf(context),
              ),
            ),
          ),
      ],
    );
  }
}

class _HeroCircleButton extends StatelessWidget {
  final IconData icon;
  final String semanticLabel;
  final VoidCallback onTap;

  const _HeroCircleButton({
    required this.icon,
    required this.semanticLabel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: Colors.white.withValues(alpha: 0.14),
        shape: CircleBorder(
          side: BorderSide(color: Colors.white.withValues(alpha: 0.26)),
        ),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: 44,
            height: 44,
            child: Icon(icon, color: Colors.white, size: 22),
          ),
        ),
      ),
    );
  }
}

class _MoneyStatPill extends StatelessWidget {
  final String label;
  final double amount;
  final Color accent;
  final String prefix;

  const _MoneyStatPill({
    required this.label,
    required this.amount,
    required this.accent,
    required this.prefix,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.78),
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 3),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Text(
              '$prefix${FormatUtils.formatCurrency(amount, compact: false)}',
              style: TextStyle(
                color: accent,
                fontSize: 16,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
