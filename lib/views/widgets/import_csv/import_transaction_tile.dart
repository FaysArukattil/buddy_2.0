// lib/views/widgets/import_csv/import_transaction_tile.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../services/csv_import/csv_models.dart';
import '../../../services/locale_service.dart';
import '../../../utils/app_date_format.dart';
import '../../../utils/category_l10n.dart';
import '../../../utils/colors.dart';
import '../../../utils/format_utils.dart';

/// Transaction tile matching [HomeScreen._buildTransactionTile] tokens & layout.
class ImportTransactionTile extends StatelessWidget {
  final ImportRow row;
  final String? mappedCategoryOverride;
  final VoidCallback? onTap;
  final Widget? trailingAction;

  const ImportTransactionTile({
    super.key,
    required this.row,
    this.mappedCategoryOverride,
    this.onTap,
    this.trailingAction,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isDark = AppColors.isDark(context);
    final isIncome = row.type == 'income';
    final displayCat = mappedCategoryOverride ?? row.category ?? 'Other';
    final catColor = AppColors.getCategoryColor(displayCat);
    final hasError = !row.isValid && !row.isSkippedByUser;

    final title = (row.note != null && row.note!.trim().isNotEmpty)
        ? row.note!.trim()
        : localizedCategoryName(context, displayCat);

    final statusColor = hasError
        ? AppColors.expense
        : (row.isSkippedByUser || row.isTransfer
            ? AppColors.textSecondaryOf(context)
            : (row.isDuplicate
                ? const Color(0xFFD97706)
                : (row.warnings.isNotEmpty ? const Color(0xFFF59E0B) : null)));

    final statusText = hasError
        ? l10n.csv_import_status_attention_short
        : (row.isSkippedByUser || row.isTransfer
            ? l10n.csv_import_status_skipped
            : (row.isDuplicate ? l10n.csv_import_duplicates_count(1) : null));

    final localeTag = Localizations.localeOf(context).toLanguageTag();
    final dateStr = row.date != null
        ? AppDateFormat.formatDate(
            row.date!,
            pattern: 'dd MMM yyyy',
            locale: localeTag,
          )
        : (row.rawDate?.isNotEmpty == true ? row.rawDate! : '—');
    final timeStr = (row.date != null && row.hasTime)
        ? ' • ${AppDateFormat.formatTime(row.date!, locale: localeTag)}'
        : '';

    final amountStr = row.amount != null
        ? FormatUtils.formatCurrency(row.amount!, compact: false)
        : (row.rawAmount?.isNotEmpty == true ? row.rawAmount! : '—');

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardOf(context),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: hasError
                ? AppColors.expense.withValues(alpha: 0.45)
                : AppColors.borderOf(context).withValues(alpha: 0.5),
            width: hasError ? 1.2 : 1.0,
          ),
          boxShadow: AppColors.cardShadowOf(context),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onTap == null
                      ? null
                      : () {
                          HapticFeedback.selectionClick();
                          onTap!();
                        },
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 68),
                    child: Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: 18.5,
                        end: 14,
                        top: 12,
                        bottom: 12,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: (hasError ? AppColors.expense : catColor)
                                  .withValues(alpha: 0.12),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              hasError
                                  ? Icons.error_outline_rounded
                                  : (row.isTransfer
                                      ? Icons.swap_horiz_rounded
                                      : _categoryIcon(displayCat)),
                              color: hasError ? AppColors.expense : catColor,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  title,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14.5,
                                    color: AppColors.textPrimaryOf(context),
                                    letterSpacing: -0.2,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis, // ellipsis-ok: user data
                                ),
                                const SizedBox(height: 4),
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 4,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 7,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: catColor.withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        localizedCategoryName(context, displayCat),
                                        style: TextStyle(
                                          color: catColor,
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      '$dateStr$timeStr',
                                      style: TextStyle(
                                        color: AppColors.textLightOf(context),
                                        fontSize: 11,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    if (statusText != null && statusColor != null)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: statusColor.withValues(
                                            alpha: isDark ? 0.22 : 0.12,
                                          ),
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: Text(
                                          statusText,
                                          style: TextStyle(
                                            color: statusColor,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                if (row.errors.isNotEmpty) ...[
                                  const SizedBox(height: 4),
                                  Text(
                                    row.errors.first,
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      color: AppColors.expense,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ] else if (row.warnings.isNotEmpty) ...[
                                  const SizedBox(height: 4),
                                  Text(
                                    row.warnings.join(' • '),
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      color: isDark
                                          ? Colors.amber.shade200
                                          : const Color(0xFFB45309),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Directionality(
                                textDirection: TextDirection.ltr,
                                child: Text(
                                  row.amount != null
                                      ? '${isIncome ? '+' : '-'}$amountStr'
                                      : amountStr,
                                  style: TextStyle(
                                    color: row.amount == null
                                        ? AppColors.expense
                                        : (isIncome
                                            ? AppColors.income
                                            : AppColors.expense),
                                    fontWeight: FontWeight.w800,
                                    fontSize: 15.5,
                                    letterSpacing: -0.3,
                                  ),
                                ),
                              ),
                              if (row.type != null) ...[
                                const SizedBox(height: 2),
                                Text(
                                  localizedTransactionType(context, row.type!),
                                  style: TextStyle(
                                    color: isIncome
                                        ? AppColors.income.withValues(alpha: 0.85)
                                        : AppColors.textLightOf(context),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          if (trailingAction != null) ...[
                            const SizedBox(width: 4),
                            trailingAction!,
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              PositionedDirectional(
                start: 0,
                top: 0,
                bottom: 0,
                width: 4.5,
                child: ColoredBox(
                  color: hasError
                      ? AppColors.expense
                      : (row.isSkippedByUser || row.isTransfer
                          ? AppColors.textLightOf(context)
                          : catColor),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _categoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'food':
        return Icons.restaurant_rounded;
      case 'groceries':
        return Icons.shopping_cart_rounded;
      case 'shopping':
        return Icons.shopping_bag_rounded;
      case 'transport':
        return Icons.directions_car_rounded;
      case 'fuel':
        return Icons.local_gas_station_rounded;
      case 'entertainment':
        return Icons.movie_rounded;
      case 'health':
      case 'medicine':
        return Icons.medical_services_rounded;
      case 'education':
        return Icons.school_rounded;
      case 'bills':
      case 'rent':
        return Icons.receipt_long_rounded;
      case 'salary':
      case 'income':
      case 'freelance':
        return Icons.payments_rounded;
      case 'investment':
        return Icons.trending_up_rounded;
      case 'gift':
        return Icons.card_giftcard_rounded;
      case 'travel':
        return Icons.flight_rounded;
      case 'lending':
      case 'borrowing':
        return Icons.handshake_rounded;
      default:
        return Icons.category_rounded;
    }
  }
}
