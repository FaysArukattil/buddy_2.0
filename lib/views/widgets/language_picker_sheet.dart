// lib/views/widgets/language_picker_sheet.dart
//
// Reusable bottom sheet and list for selecting the application language.
// Displays native name large, English name small, selected check, and is RTL-safe.
import 'package:flutter/material.dart';
import 'package:buddy/l10n/supported_languages.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/utils/colors.dart';

class LanguagePickerSheet extends StatelessWidget {
  final ValueChanged<SupportedLanguage>? onLanguageSelected;

  const LanguagePickerSheet({
    super.key,
    this.onLanguageSelected,
  });

  /// Displays the language picker in a modal bottom sheet.
  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const LanguagePickerSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? const Color(0xFF0E2622) : Colors.white;
    final border = isDark ? const Color(0xFF1C4740) : const Color(0xFFE0E0E0);
    final textPrimary = isDark ? Colors.white : Colors.black87;
    final textSecondary = isDark ? Colors.white60 : Colors.black54;

    return ValueListenableBuilder<Locale>(
      valueListenable: LocaleService.localeNotifier,
      builder: (context, currentLocale, _) {
        return Container(
          decoration: BoxDecoration(
            color: bg,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.1),
                blurRadius: 20,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Drag handle pill
                  Center(
                    child: Container(
                      width: 36,
                      height: 4,
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white24 : Colors.black12,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Header title
                  Text(
                    l10n.lang_picker_title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.lang_picker_subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: textSecondary,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Languages list (only enabled languages are shown)
                  ...enabledLanguages.map((lang) {
                    final isSelected = lang.code == currentLocale.languageCode;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: InkWell(
                        onTap: () async {
                          await LocaleService.setLocale(lang.code);
                          onLanguageSelected?.call(lang);
                          if (context.mounted && Navigator.canPop(context)) {
                            Navigator.of(context).pop();
                          }
                        },
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? (isDark
                                    ? AppColors.primary.withValues(alpha: 0.18)
                                    : AppColors.primary.withValues(alpha: 0.1))
                                : (isDark
                                    ? const Color(0xFF142E2A)
                                    : const Color(0xFFF9F9F9)),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: isSelected ? AppColors.primary : border,
                              width: isSelected ? 1.5 : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              if (lang.flagEmoji != null) ...[
                                Text(
                                  lang.flagEmoji!,
                                  style: const TextStyle(fontSize: 22),
                                ),
                                const SizedBox(width: 14),
                              ],
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      lang.nativeName,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: isSelected
                                            ? (isDark
                                                ? Colors.white
                                                : AppColors.primary)
                                            : textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      lang.englishName,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: textSecondary,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (isSelected)
                                const Icon(
                                  Icons.check_circle_rounded,
                                  color: AppColors.primary,
                                  size: 22,
                                )
                              else
                                Icon(
                                  Icons.radio_button_unchecked_rounded,
                                  color: textSecondary.withValues(alpha: 0.4),
                                  size: 20,
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
