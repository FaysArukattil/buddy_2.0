# Buddy — L10N Audit Report (Phase 0.5)

**Date:** 2026-11-22  
**Branch:** `feature/l10n-csv-import`  
**Baseline:** `flutter analyze` → 0 issues · `flutter test` → 301/301 passed  
**Purpose:** Enumerate every file/location that must change in Phases 4–5 before touching any code.

---

## 1. Files With Hardcoded User-Visible Strings

Counts below are `Text(` widget occurrences (both string literals and string interpolation producing visible text). They are a **lower bound** — `hintText:`, `labelText:`, `SnackBar(`, `AlertDialog`, `tooltip:`, `semanticsLabel:`, and string interpolation inside `Text` are catalogued separately in §3.

| Priority | File | `Text(` count | Notes |
|----------|------|--------------|-------|
| 🔴 1 | `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart` | ~104 | Largest file; split into sections for commits |
| 🔴 2 | `lib/features/onboarding/onboarding_screen.dart` | ~60 | Has language-step insertion (Phase 3); freeze onboarding bugs |
| 🔴 3 | `lib/services/pdf_service.dart` | ~56 | PDF labels; Arabic shaping risk (§7) |
| 🔴 4 | `lib/views/screens/bottomnavbarscreen/statistics_screen.dart` | ~48 | Chart labels; LTR chart risk |
| 🔴 5 | `lib/views/screens/bottomnavbarscreen/profile_screen.dart` | ~43 | |
| 🔴 6 | `lib/views/screens/add_transaction_screen.dart` | ~36 | Input hints, validators |
| 🔴 7 | `lib/views/screens/transaction_detail_screen.dart` | ~32 | |
| 🔴 8 | `lib/views/screens/bottomnavbarscreen/home_screen.dart` | ~28 | |
| 🔴 9 | `lib/views/widgets/setting_modal.dart` | ~23 | Settings rows, section headers |
| 🟡 10 | `lib/views/screens/filtered_transactions_screen.dart` | ~17 | |
| 🟡 11 | `lib/views/widgets/auth_shell.dart` | ~14 | |
| 🟡 12 | `lib/views/screens/onboarding/login_screen.dart` | ~12 | |
| 🟡 13 | `lib/views/screens/onboarding/signup_screen.dart` | ~10 | |
| 🟡 14 | `lib/views/widgets/save_guest_account_modal.dart` | ~10 | |
| 🟡 15 | `lib/views/widgets/currency_picker_sheet.dart` | ~6 | |
| 🟡 16 | `lib/services/support_service.dart` | ~5 | mailto / support text |
| 🟢 17 | `lib/utils/notification_test_helper.dart` | ~3 | Debug-only widget; low priority |
| 🟢 18 | `lib/utils/app_snackbar.dart` | ~2 | SnackBar helper |
| 🟢 19 | `lib/views/widgets/animated_money_text.dart` | ~2 | |
| 🟢 20 | `lib/views/widgets/offline_banner.dart` | ~2 | "You're offline" etc. |
| 🟢 21 | `lib/views/screens/bottomnavbarscreen/bottom_navbar_screen.dart` | ~1 | Nav labels |
| 🟢 22 | `lib/views/screens/onboarding/splashscreen/splash_screen.dart` | ~1 | |
| 🟢 23 | `lib/views/widgets/auth_textfield.dart` | ~1 | |
| 🟢 24 | `lib/services/firestore_service.dart` | ~1 | Error message text |
| 🟢 25 | `lib/services/notification_service.dart` | ~1 | |

**Total estimated strings to migrate: ~500–520** (matches spec's ~520 count)

---

## 2. Files With `hintText` / `labelText` / `tooltip` / `semanticsLabel` Hardcoded Strings

| File | Count | Types |
|------|-------|-------|
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart` | ~9 | hintText, labelText, tooltip |
| `lib/views/screens/add_transaction_screen.dart` | ~4 | hintText, labelText |
| `lib/utils/app_snackbar.dart` | ~4 | SnackBar content |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart` | ~3 | tooltip |
| `lib/features/onboarding/onboarding_screen.dart` | ~2 | hintText |
| `lib/views/widgets/setting_modal.dart` | ~1 | tooltip |
| `lib/views/widgets/currency_picker_sheet.dart` | ~1 | hintText |
| `lib/views/widgets/auth_textfield.dart` | ~1 | hintText |
| `lib/views/widgets/auth_shell.dart` | ~1 | labelText |
| `lib/views/screens/transaction_detail_screen.dart` | ~1 | tooltip |
| `lib/views/screens/onboarding/signup_screen.dart` | ~1 | hintText |
| `lib/views/screens/onboarding/login_screen.dart` | ~1 | hintText |
| `lib/views/screens/filtered_transactions_screen.dart` | ~1 | SnackBar |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart` | ~1 | tooltip |

---

## 3. `DateFormat` / `NumberFormat` Usages (47 total)

All 50 occurrences are in 8 files. In Phase 5 these must pass the active UI locale (but with Latin digits per §5.5).

| File | Occurrences | Formats Used |
|------|-------------|--------------|
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart` | ~20 | `dd MMM`, `dd MMM yyyy`, `dd MMMM yyyy`, `EEEE` |
| `lib/services/pdf_service.dart` | ~10 | `dd MMM yyyy`, `MMMM yyyy`, `dd/MM/yyyy` |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart` | ~8 | `MMM`, `MMMM yyyy`, `dd MMM` |
| `lib/views/screens/transaction_detail_screen.dart` | ~4 | `dd MMM yyyy`, `HH:mm` |
| `lib/services/currency_service.dart` | ~3 | `NumberFormat` for currency display |
| `lib/services/widget_service.dart` | ~2 | `NumberFormat` |
| `lib/services/debt_service.dart` | ~2 | `DateFormat` for debt notification text |
| `lib/utils/export_manager.dart` | ~3 | `yyyy-MM-dd`, `HH:mm`, `yyyyMMdd_HHmmss` (intentionally locale-agnostic — keep as-is in CSV output) |

> [!NOTE] `export_manager.dart` DateFormat calls are intentionally locale-agnostic (ISO format in CSV). Do NOT localize them. All others must use the active locale in Phase 5.

---

## 4. Directional Hardcoding (RTL Risk — Phase 5.2)

### 4a. `EdgeInsets.only(left:/right:)` → must become `EdgeInsetsDirectional.only(start:/end:)`

| File | Count |
|------|-------|
| `lib/services/pdf_service.dart` | 5 |
| `lib/views/widgets/auth_shell.dart` | 2 |
| `lib/views/screens/bottomnavbarscreen/bottom_navbar_screen.dart` | 2 |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart` | 2 |
| `lib/views/widgets/setting_modal.dart` | 1 |
| `lib/views/screens/onboarding/signup_screen.dart` | 1 |
| `lib/views/screens/onboarding/login_screen.dart` | 1 |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart` | 1 |

**Total: ~15 occurrences**

### 4b. `Alignment.centerLeft` / `Alignment.centerRight` → `AlignmentDirectional.centerStart/End`

| File | Count |
|------|-------|
| `lib/views/screens/onboarding/login_screen.dart` | 3 |
| `lib/views/screens/onboarding/signup_screen.dart` | 2 |
| `lib/features/onboarding/onboarding_screen.dart` | 2 |
| `lib/views/widgets/animated_money_text.dart` | 1 |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart` | 1 |
| `lib/views/screens/bottomnavbarscreen/bottom_navbar_screen.dart` | 1 |

**Total: ~10 occurrences**

### 4c. `TextAlign.left` / `TextAlign.right` → `TextAlign.start/end`

**None found** in production code (0 occurrences — existing code uses `TextAlign.center` or no explicit alignment).

### 4d. `Positioned(left:/right:)` → `PositionedDirectional`

**None found** in production code (0 occurrences).

---

## 5. Directional Icons (Phase 5.2)

Icons that need `matchTextDirection: true` or logic check in RTL:

| File | Icon | Count | Action |
|------|------|-------|--------|
| `lib/views/widgets/setting_modal.dart` | `Icons.arrow_back`, `Icons.navigate_next` | 3 | Add `matchTextDirection` |
| `lib/views/screens/filtered_transactions_screen.dart` | `Icons.chevron_left/right`, `Icons.navigate_next` | 3 | Add `matchTextDirection` |
| `lib/features/onboarding/onboarding_screen.dart` | `Icons.arrow_back`, `Icons.navigate_next` | 3 | Add `matchTextDirection` |
| `lib/views/widgets/auth_shell.dart` | `Icons.arrow_back` | 2 | Add `matchTextDirection` |
| `lib/views/screens/transaction_detail_screen.dart` | `Icons.chevron_left`, `Icons.chevron_right` | 2 | Add `matchTextDirection` |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart` | `Icons.chevron_left`, `Icons.chevron_right` | 2 | Add `matchTextDirection` |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart` | `Icons.navigate_next` | 2 | Add `matchTextDirection` |
| `lib/views/screens/add_transaction_screen.dart` | `Icons.navigate_next` | 2 | Add `matchTextDirection` |
| `lib/views/screens/onboarding/signup_screen.dart` | `Icons.navigate_next` | 1 | Add `matchTextDirection` |
| `lib/views/screens/onboarding/login_screen.dart` | `Icons.navigate_next` | 1 | Add `matchTextDirection` |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart` | `Icons.navigate_next` | 1 | Add `matchTextDirection` |

**Total: ~22 directional icon usages**

> [!NOTE] Do NOT mirror: `Icons.check`, `Icons.close`, `Icons.add`, `Icons.delete`, `Icons.edit`, `Icons.visibility`, clock icons, media icons, logo icons — these are universally understood and must NOT flip.

---

## 6. Strings Used as Logic (NEVER Translate)

These string literals are used in business logic, data models, database storage, routing, and preferences. They must **NEVER** be translated, modified, or replaced with localized strings. Any localization must occur strictly at the UI display layer using helper functions (such as `localizedCategoryName` and `localizedTransactionType`).

### 6a. Canonical Category Names (Storage & Database Keys)
Canonical English category names stored in Firestore, models, CSV, and color registries:
- **Default Expense:** `'Food & Dining'`, `'Groceries'`, `'Transport'`, `'Fuel'`, `'Gym & Fitness'`, `'Medical'`, `'Education'`, `'Rent'`, `'Bills & Utilities'`, `'Recharge'`, `'Coffee'`, `'Travel'`, `'Party'`, `'Gifts & Charity'`, `'Subscriptions'`, `'Local Food'`, `'WiFi'`, `'Lending'`, `'Other'`, plus brand presets (`'Swiggy'`, `'Zomato'`, `'Zepto'`, `'Instamart'`, `'Amazon'`, `'Flipkart'`, `'Myntra'`, `'Uber'`, `'Ola'`, `'Rapido'`, `'Netflix'`, `'YouTube'`, `'Spotify'`, `'Hotstar'`, `'Jio Internet'`).
- **Default Income:** `'Salary'`, `'Freelance'`, `'Business'`, `'Investment'`, `'Interest'`, `'Refund'`, `'Gift'`, `'Cashback'`, `'Rental Income'`, `'Borrowing'`, `'Other'`.
- **Category Aliases:** `'Grocery'` maps to `'Groceries'`.
- **Display Layer Rule:** `localizedCategoryName(context, storedName)` maps known defaults to localized labels for display ONLY. Custom categories and brands fall through to `storedName` unmodified.

### 6b. Transaction Types & Debt Types
- `'expense'` and `'income'`: Stored in `TransactionModel.type` and Firestore. Display uses `localizedTransactionType(context, type)`.
- `'lend'` and `'borrow'`: Stored in `DebtModel.type` and Firestore (`type: 'lend'`, `type: 'borrow'`). Code checks `type.toLowerCase() == 'lend'`. Display uses localized strings.
- `'low'`, `'medium'`, `'high'`: Stored in `DebtModel.urgency` and Firestore. Code checks `urgency.toLowerCase() == 'high'` (Strict), `'low'` (Lenient). Display uses localized strings.
- `'isRepaid'`: Stored in `DebtModel.isRepaid` (boolean). Code checks `isRepaid == true` for settled debts.
- `personName` and `note`: Free-form user inputs in debts. Stored verbatim, never translated.
- `'debts'`: Firestore subcollection name under `/users/{uid}/debts`.
- Debt field keys: `'type'`, `'personName'`, `'amount'`, `'originalAmount'`, `'date'`, `'dueDate'`, `'isRepaid'`, `'repaidDate'`, `'note'`, `'transactionId'`, `'repaymentTransactionId'`, `'remindOnDueDate'`, `'notificationId'`, `'createdAt'`, `'settlements'`, `'urgency'`.
- Settlement keys: `'amount'`, `'date'`, `'note'`.
- Filter states in `BorrowLendScreenState`: `_typeFilter` integer values (`0` = All, `1` = Lent, `2` = Borrowed); `_statusFilter` integer values (`0` = All, `1` = Pending, `2` = Settled).
- SharedPreferences debt preference: `'include_debts_in_home'`.

### 6c. Chart & Statistics Aggregation Keys
- Map keys in statistics screen (`byCategory`, `dailyTotals`, `monthlyTotals`, `dayOfWeekTotals`) must use canonical dates (`DateTime`), numbers, or canonical English category names (`'Food & Dining'`, `'Other'`).
- Chart axis and tooltip builders must format strings for display from canonical keys, never aggregate by translated strings.

### 6d. Filter Keys & Screen Route Arguments
- `seeAllType`: `'Income'`, `'Expense'`, `'All'` passed to `FilteredTransactionsScreen`. Filter state matches against canonical stored values.
- Search query in filtered transactions must match against stored category name and note text.

### 6e. SharedPreferences Keys
- `'has_seen_onboarding'`, `'is_logged_in'`, `'userId'`, `'name'`, `'email'`, `'country_code'`, `'currency_code'`, `'currency_symbol'`, `'has_explicitly_selected_country'`, `'selected_locale'`, `'has_explicitly_selected_language'`, `'active_import_batches'`, `'include_debts_in_balance'`, `'home_balance_view_mode'`, `'auto_detect_transactions'`, `'prompted_country_selection_popup'`, `'prompted_auto_tracking_popup'`.

### 6f. Firestore Collections & Field Names
- Collections: `'users'`, `'transactions'`, `'categories'`, `'debts'`.
- Fields: `'amount'`, `'type'`, `'category'`, `'date'`, `'note'`, `'icon'`, `'createdAt'`, `'updatedAt'`, `'importBatchId'`, `'isDefault'`, `'order'`.

### 6g. SMS & Bank Parser Keywords
- `BankSmsParser`, `GlobalBankParser`, `generic_parser.dart` regex tokens, debit/credit markers, and ignored patterns.

### 6h. Reminder & Scheduled Notification Text (OS AlarmManager & 3rd-Party Messaging)
- **OS Scheduled Notification Alarms (`lib/services/notification_helper.dart`):** Static reminder notification titles and bodies passed to `_notifications.zonedSchedule` (`advanceTitle`: `'Repayment Reminder'`, `advanceBody`: `'$personName owes you $formattedAmount'`, `dueDayTitle`: `'Due Today!'`, `dueDayBody`: `'$personName is scheduled to repay $formattedAmount today'`). These are registered with Android `AlarmManager` at debt creation time and survive app death. They are not updated dynamically on locale change unless rescheduled.
- **WhatsApp External Share Text (`debt_reminder_subject` & `debt_reminder_msg`):** Composed for outbound sharing to external contacts via WhatsApp/SMS (`SharePlus.share`). Currently formatted in the user's active UI locale, but external recipients may read a different language (tracked as an open product decision).

| File | Canonical Logic Strings | Purpose |
|------|-------------------------|---------|
| `lib/features/onboarding/onboarding_screen.dart` | `'Food & Dining'`, `'Groceries'` | Demo card color + preview tiles |
| `lib/models/transaction.dart` | `'Other'`, `'expense'`, `'income'` | Model defaults & type safety |
| `lib/parsing/generic_parser.dart` | `'Transport'`, `'Other'`, `'Salary'` | Parser output — stored names |
| `lib/services/firestore_service.dart` | Default category seeding, collections | Stored names |
| `lib/services/debt_service.dart` | `'Lending'`, `'Borrowing'`, `'Full settlement'`, `'Partial payment'` | Stored debt & linked transaction notes |
| `lib/services/notification_helper.dart` | Repayment reminder static alarm text | Android OS AlarmManager scheduled alarms |
| `lib/views/screens/filtered_transactions_screen.dart` | `'Other'`, `'All'`, `'Income'`, `'Expense'` | Filter state & category matching |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart` | `'Other'`, category map keys | Aggregation keys |
| `lib/views/screens/bottomnavbarscreen/home_screen.dart` | `DateTime(year, month, day)` | Date grouping map keys |
| `lib/services/widget_service.dart` | Canonical category & amounts | Native widget payload |

---

## 7. Category Color Lookup (`AppColors.getCategoryColor`)

| File | Count | Risk |
|------|-------|------|
| `lib/utils/colors.dart` (definition) | — | The switch is on stored English names — must stay |
| `lib/features/onboarding/onboarding_screen.dart` | 2 | Passes stored names — ✅ safe |
| `lib/views/screens/filtered_transactions_screen.dart` | 1 | Passes stored names from Firestore — ✅ safe |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart` | 2 | Passes stored names from Firestore — ✅ safe |

> [!IMPORTANT] `AppColors.getCategoryColor(name)` must always receive the **stored canonical English name**, never a translated label. Verify no caller passes a translated string after Phase 4.

---

## 8. PDF Arabic Shaping Risk Assessment

**File:** `lib/services/pdf_service.dart` (~1567 lines)

The app uses the `pdf` Dart package. Arabic text requires **right-to-left shaping** and **ligature joining** (e.g., ب + ا → با). The `pdf` package (v3.x) supports RTL via `pw.TextDirection.rtl` but **does not perform Arabic shaping by itself** — the font must contain OpenType GSUB/GPOS ligature tables and the renderer must apply them.

**Risk:** Noto Sans Arabic (the planned font) does contain these tables. However, the `pdf` package's text rendering engine may not invoke them, producing unjoined Arabic letters (each letter isolated).

**Required Test:** Generate a PDF with Arabic text and inspect visually for joining. If letters are unjoined:
- **Option A:** Use `arabic_diacritic` or `flutter_arabic_support` for pre-shaping text before passing to `pdf` — ask the user before adding any dependency.
- **Option B:** Keep PDF report labels in English but translate all data/amounts and add an Arabic header note.

> [!CAUTION] Do NOT ship Arabic PDF without visual verification. Stop and ask if shaping fails.

---

## 9. Native (Kotlin/Android) User-Visible Strings (Phase 6)

| File | Strings | Phase |
|------|---------|-------|
| `android/app/src/main/res/values/strings.xml` | App name, widget labels, notification channels | 6.1 |
| `android/app/src/main/kotlin/.../NotificationActionReciever.kt` | Action button text ("Add", "Skip") | 6.1 |
| `android/app/src/main/kotlin/.../DuplicateConfirmationActivity.kt` | Dialog text, button labels | 6.1 |
| `android/app/src/main/kotlin/.../BuddyWidgetProvider.kt` | Widget amount/balance labels | 6.1–6.2 |
| `android/app/src/main/kotlin/.../BuddyStatsWidgetProvider.kt` | Stats widget labels | 6.1 |
| `android/app/src/main/kotlin/.../BuddyQuickAddWidgetProvider.kt` | Quick-add widget labels | 6.1 |
| Widget XML layouts | Placeholder text | 6.1 |

**Strategy:** Dart writes `languageCode` to SharedPreferences (same store native reads). Native resolves strings via `Context.createConfigurationContext(config)` for the saved language code, pulling from `res/values-ar/`, `res/values-hi/`, `res/values-ml/`.

> [!WARNING] Do NOT modify `NotificationListener.kt` parsing logic. Only user-visible string resources may be changed.

---

## 10. `export_manager.dart` — Current State & Gaps

**Current:** `exportToCSV()` exists but:
- No BOM
- Commas in notes replaced with `;` (not RFC-4180 quoted)
- No `Source` column
- No date-range option
- Not callable from UI (confirmed: no callers in `setting_modal.dart`, `profile_screen.dart`, or `home_screen.dart`)
- `exportToJSON()` is feature-complete, keep untouched

**Phase 2A** will rewrite `exportToCSV()` as a pure `CsvService.buildCsv()` function with proper RFC-4180 quoting and BOM.

---

## 11. Summary Statistics

| Category | Count |
|----------|-------|
| Files with hardcoded visible strings | **25** |
| Estimated total string literals to migrate | **~520** |
| `DateFormat`/`NumberFormat` calls to localize | **~47** (3 in export_manager exempt) |
| `EdgeInsets.only(left/right)` to fix | **~15** |
| `Alignment.centerLeft/Right` to fix | **~10** |
| `TextAlign.left/right` to fix | **0** |
| `Positioned(left/right)` to fix | **0** |
| Directional icons to mirror | **~22** |
| Category names used as keys (safe, no change) | **~12 usages across 7 files** |
| Native Kotlin/XML string files | **6 files** |
| PDF Arabic shaping — requires test before ship | **⚠️ BLOCKER if fails** |

---

## 12. Recommended Phase 4 Commit Order

Per spec §Phase 4 priority order:

1. `onboarding_screen.dart` (after Phase 3 language-step insertion)
2. `login_screen.dart` + `signup_screen.dart` + `auth_shell.dart`
3. `home_screen.dart`
4. `add_transaction_screen.dart`
5. `transaction_detail_screen.dart`
6. `filtered_transactions_screen.dart`
7. `statistics_screen.dart`
8. `borrow_lend_screen.dart` (split into 3–4 commits by section)
9. `profile_screen.dart`
10. `setting_modal.dart`
11. All `lib/views/widgets/` files
12. `app_snackbar.dart`
13. `notification_service.dart` / `notification_helper.dart`
14. `pdf_service.dart`
15. `support_service.dart` / `feedback_service.dart`

---

*Generated by agent audit. All counts are from `grep` on the live codebase at commit `f918024` (branch `feature/l10n-csv-import`).*
