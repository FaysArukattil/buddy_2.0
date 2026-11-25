# Buddy Import CSV — UI Design Brief

Generated from direct inspection of `lib/utils/colors.dart`, `lib/utils/app_snackbar.dart`, `home_screen.dart`, `statistics_screen.dart`, `borrow_lend_screen.dart`, `add_transaction_screen.dart`, `transaction_detail_screen.dart`, `setting_modal.dart`, `custom_button_filled.dart`, `custom_button_outlined.dart`, `sliding_segmented_control.dart`, and `buddy_loading_indicator.dart`.

---

## 1. Color & Theme Tokens (`AppColors` & `AppTheme`)

| Token | Light Mode | Dark Mode | Dynamic Helper |
|---|---|---|---|
| **Scaffold Background** | `0xFFE6EBEA` (`AppColors.background`) | `0xFF12161A` (`AppColors.darkBackground`) | `AppColors.backgroundOf(context)` |
| **Card Background** | `0xFFF2F6F5` (`AppColors.cardBackground`) | `0xFF1A2129` (`AppColors.darkCard`) | `AppColors.cardOf(context)` |
| **Inner Surface / Chip** | `0xFFDFE6E5` (`AppColors.surface`) | `0xFF222C36` (`AppColors.darkSurface`) | `AppColors.surfaceOf(context)` |
| **Border / Divider** | `0xFFCCD5D4` (`AppColors.border`) | `0xFF2D3945` (`AppColors.darkBorder`) | `AppColors.borderOf(context)` |
| **Text Primary** | `0xFF1B2625` (`AppColors.textPrimary`) | `0xFFF1F5F9` (`AppColors.darkTextPrimary`) | `AppColors.textPrimaryOf(context)` |
| **Text Secondary** | `0xFF526362` (`AppColors.textSecondary`) | `0xFF94A3B8` (`AppColors.darkTextSecondary`) | `AppColors.textSecondaryOf(context)` |
| **Text Muted / Light** | `0xFF788A88` (`AppColors.textLight`) | `0xFF64748B` (`AppColors.darkTextLight`) | `AppColors.textLightOf(context)` |
| **Brand Accent** | `0xFF69AEA9` (`primary`), `0xFF3F8782` (`secondary`) | same | `AppColors.primaryGradient` |
| **Semantic Status** | Income `0xFF4CAF50`, Expense `0xFFFF5252`, Warning `0xFFFFC107`/`0xFFF59E0B`, Info `0xFF2196F3` | same | `AppColors.income`, `AppColors.expense`, `AppColors.warning` |
| **Hero Header Gradient** | `0xFF0F3632 → 0xFF1E5D57 → 0xFF2C7A72` (vertical) | `0xFF0F2624 → 0xFF163E3B → 0xFF1E5D57` (vertical) | Matches `HomeScreen` & `StatisticsScreen` |

- **Category Colors & Icons:** Always resolved via `AppColors.getCategoryColor(category)`, `AppColors.getCategoryBgColor(category, context)`, and `IconHelper.getIcon(iconCode)`.
- **Font Family Fallback (`AppTheme.fontFamilyFallback`):** `Noto Sans Arabic`, `Noto Sans Devanagari`, `Noto Sans Malayalam` (plus bundled script fonts in tests).

---

## 2. Typography Hierarchy
- **Hero Screen Title:** `26sp`, `FontWeight.w800`, `letterSpacing: -0.6`, white on hero gradient (collapses/scales smoothly down to `22sp` on compact screens).
- **Hero Totals / Numbers:** `20–24sp`, `FontWeight.w800`, `letterSpacing: -0.4`, wrapped in `Directionality(textDirection: TextDirection.ltr)` so signs (`+`/`-`) and symbols (`₹`, `$`, etc.) never mirror in RTL.
- **Section Header Label:** Uppercase / title `12sp`, `FontWeight.w700`, `letterSpacing: 0.6`, `AppColors.textSecondaryOf(context)`.
- **Card / Row Title:** `14.5sp`, `FontWeight.w600–w700`, `letterSpacing: -0.2`, `AppColors.textPrimaryOf(context)`.
- **Supporting Subtitle / Explanation:** `12–13sp`, `FontWeight.w500`, `AppColors.textSecondaryOf(context)`, `height: 1.35–1.4`.
- **Transaction Row Amount:** `15.5sp`, `FontWeight.w800`, `letterSpacing: -0.3`, `AppColors.income` / `AppColors.expense` paired with explicit `+`/`-` and localized type text (`10sp` `w600`). Never rely on color alone.
- **Category Badge Pill:** `10.5sp`, `FontWeight.w700`, horizontal `7dp` / vertical `2dp`, radius `6dp`.

---

## 3. Radii, Shadows & Spacing
- **Hero Header Bottom Corners:** `BorderRadius.only(bottomLeft: 32, bottomRight: 32)` with hero shadow `Color(0xFF0F3632).withValues(alpha: 0.28)`, blur `24`, offset `(0, 8)`.
- **Modal / Bottom Sheets:** `BorderRadius.vertical(top: Radius.circular(24–28))`, drag handle `40×4` pill (`Colors.black12` light / `Colors.white24` dark), background `AppColors.cardOf(context)` or `AppColors.backgroundOf(context)` for grouped sheet bodies (like `SettingsModal`).
- **Standard Cards & Transaction Tiles:** `BorderRadius.circular(16)`, `border: 1.0dp AppColors.borderOf(context).withValues(alpha: 0.5)`, `boxShadow: AppColors.cardShadowOf(context)`.
- **Icon Badges (Tile / Action / Header):**
  - Hero AppBar circular buttons: `44×44` circle, `Colors.white.withValues(alpha: 0.14)`, border `white @ 0.28`, blur `8`.
  - Card / Settings leading icon: `38×38` rounded square `BorderRadius.circular(11)`, `tint.withValues(alpha: 0.12)`.
  - Transaction list avatar: `44×44` circle, `catColor.withValues(alpha: 0.12)`.
- **Primary Buttons (`CustomButtonFilled`) & Outlined Buttons (`CustomButtonOutlined`):** Minimum height `48–56dp`, radius `16dp` (`CustomButtonFilled`) / `12–16dp` (secondary actions), gradient `AppColors.primaryGradient`.
- **Spacing Rhythm:** `20dp` outer horizontal margin on screen sections, `16dp` inside cards, `10dp` vertical gap between list tiles, `16–24dp` between section blocks.

---

## 4. Core Component Patterns to Reuse Directly

1. **`AdaptiveLabel` (`lib/views/widgets/adaptive_label.dart`)** — mandatory on all tight fixed/half-width buttons, segmented labels, pills, and action chips (`floor = max(11sp, 0.8 * designSize)`, zero ellipsis for l10n strings).
2. **`SlidingSegmentedControl` (`lib/views/widgets/sliding_segmented_control.dart`)** — direction-aware capsule switcher used for Expense/Income toggles (`EditRowSheet`), filter tabs (`All / Ready / Attention / Duplicates / Skipped` or segmented views), and type switches (`BorrowLendScreen` pattern).
3. **`CustomButtonFilled` & `CustomButtonOutlined` (`lib/views/widgets/`)** — primary `"Import N transactions"`, `"Choose file"`, `"Fix everything I can"`, and secondary actions (`"View transactions"`, `"Undo"`), adapted with `ConstrainedBox(minHeight: 52)` + `AdaptiveLabel` where localization strings can wrap at `2.0x` scale.
4. **`BuddyLoadingIndicator` (`lib/views/widgets/buddy_loading_indicator.dart`)** — coin Lottie animation during background isolate CSV parsing (`size: 64`) and importing progress.
5. **`AppSnackbar` (`lib/utils/app_snackbar.dart`)** — floating capsule snackbar with `Undo` action after 1-tap fixes, info/warning/error feedback, and built-in haptics.
6. **Transaction Row Design (`HomeScreen._buildTransactionTile` pattern)** — rounded `16dp` card with `PositionedDirectional(start: 0, width: 4.5)` category color bar, `44dp` category icon circle, localized category chip (`localizedCategoryName`), formatted date/time (`AppDateFormat`), LTR amount with sign + localized type text, and directional tap feedback. Extracted cleanly into a reusable widget (`ImportTransactionTile`) so the Home look is preserved without modifying `HomeScreen` pixels (`0.0%` golden diff).
7. **Settings Group Card (`SettingsModal._card` + `_tile` + `_leadingIcon`)** — grouped white/dark card container (`16dp` radius) with `38×38` tinted icon tiles, title (`14.5sp w600`), subtitle (`12sp`), and `chevron_right_rounded` trailing icon in Settings > Data (`Export CSV`, `Import CSV file`, `Undo last import`).
8. **Empty & Reading States (`BorrowLendScreen._buildEmptyState` & `SettingsModal` loading overlay)** — `48dp+` soft tinted circular icon badge (`AppColors.primary @ 0.10`), clear bold title, friendly 1–2 line subtitle, and primary action button; Reading state shows `BuddyLoadingIndicator`, status title, and `"Cancel"` button.
9. **Interactive Bottom Sheets & Confirm Dialogs (`SaveGuestAccountModal`, `SettingsModal._ConfirmDialog`)** — scrollable sheets with `viewInsets.bottom` keyboard awareness, rounded `24–28dp` top corners, `18dp` rounded dialogs for cancel-mid-import and undo confirmations.

---

## 5. Animation Durations, Haptics & Accessibility
- **Animations:** `220–240ms` with `Curves.easeOutCubic` for sliding indicators, card expansions, and state transitions (`AnimatedSwitcher` / `AnimatedSize`).
- **Haptics:** `HapticFeedback.selectionClick()` on tile/filter taps; `HapticFeedback.lightImpact()` on 1-tap fixes, toggles, and sheet opens; `HapticFeedback.mediumImpact()` on Import completion / Undo confirmation (`AppSnackbar` handles snackbar haptics).
- **Accessibility & Dark Mode:** Minimum `48dp` interactive tap targets, explicit `Semantics` labels for summary status cards and row edit triggers, color always paired with icon + text label (`Ready`, `Needs attention`, `Skipped`, `+Income`, `-Expense`), full `AppColors.*Of(context)` dark-mode contrast.
