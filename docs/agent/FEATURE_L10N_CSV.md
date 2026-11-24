# ANTIGRAVITY PROMPT — Buddy v17.5.1+24 → v17.6.0
## Feature: Multi-language support (Arabic first, RTL) + CSV Import/Export (Other CSV format compatible)

> Paste everything below into Antigravity. Save a copy as `docs/agent/FEATURE_L10N_CSV.md` as the very first step.

---

## 0. ROLE & GROUND RULES

You are a senior Flutter engineer working on **Buddy**, an automated budget tracker that is **live on the Google Play Store** (package `com.faysarukattil.buddy`, current version `17.5.1+24`). Real users have real data in Firestore. **Nothing may break for existing users.**

Two user requests came in:
1. "Add Arabic language" (an Arabic-speaking user).
2. "Import (and export) CSV from other apps like **Other CSV format**."

Interpretation: full app localization with a language picker (English default, many languages supported, architecture open to adding more) and a safe, previewed CSV import/export.

### Mandatory working rules (these come from `docs/agent/README_FIRST.md` — read it first)
1. Read in order: `docs/agent/README_FIRST.md` → `PROJECT_CONTEXT.md` → `TASKS.md` → `HANDOFF.md` → `DECISIONS.md`.
2. Work on a new git branch: `feature/l10n-csv-import`. **Never commit to `main`.**
3. Before touching any code: run `flutter analyze` and `flutter test` and record the baseline (currently ~283 Dart tests pass, 0 analyzer issues). The baseline must stay green after every task.
4. **After EVERY completed sub-task:** tick it in `docs/agent/TASKS.md` (with the file paths touched), update `docs/agent/HANDOFF.md` (what's done, what's half-done, exact next step, known bugs), log decisions in `DECISIONS.md`, run `flutter analyze` + `flutter test`, then make one small git commit with a clear message.
5. If you are near a context/usage limit: STOP and write a full `HANDOFF.md` first.
6. Do NOT rewrite or refactor working code that is unrelated to this feature. Make the smallest safe change. No drive-by cleanups.
7. **Frozen areas — do not modify logic:** `GlobalBankParser.kt`, `NotificationListener.kt`, `lib/parsing/*`, `global_parsing_service.dart`, SMS/notification parsing rules (`assets/parsing/`). Only user-visible *text strings* in native code may be touched, and only in Phase 6.
8. Existing users must not be forced through onboarding again. Existing users default to **English**, with the same behavior as today.
9. Do not delete or rename any Firestore field, collection, or stored value. Any new Firestore field must be optional with a safe default so old documents keep working.
10. Ask me before adding any dependency not listed in this prompt.

---

## 1. CURRENT STATE OF THE CODEBASE (verified — do not assume otherwise, re-verify with grep)

- Flutter, Dart `^3.9.2`, Firebase (auth, firestore, remote_config), `shared_preferences`, `fl_chart`, `pdf` + `printing`, `share_plus`, `home_widget`, native Kotlin for notifications/widgets.
- **No localization exists.** No `flutter_localizations`, no `l10n.yaml`, no ARB files, no `localizationsDelegates`/`supportedLocales`. ~520 `Text(` widgets with hardcoded English strings (plus SnackBars, dialogs, hints, validators, tooltips, semantics labels, PDF text, native notification/widget text).
- `pubspec.yaml` has `intl: ^0.19.0`. **Likely conflict:** `flutter_localizations` pins `intl` to a newer version on current Flutter SDKs. Resolve with `flutter pub add flutter_localizations --sdk=flutter` and let the SDK-required `intl` version win; then re-check all ~47 `DateFormat`/`NumberFormat` usages and run the full test suite.
- **Two `MaterialApp`s** in `lib/main.dart`: `MyApp` (main) and `WidgetAddApp` (the pre-warmed Android widget quick-add engine entrypoint `widgetAddMain`). **Both** must receive locale + delegates, and both init paths run `_initCoreServices()`.
- `lib/services/preference_service.dart` is the pattern for a persisted pref: `ValueNotifier` + `SharedPreferences` (instant offline startup) + Firestore sync at `users/{uid}`. **Copy this pattern** for language.
- `lib/services/currency_service.dart` already stores a `localeCode` (e.g. `en_IN`) derived from the user's **country** — this is for *number/currency formatting* and is **independent of UI language**. Keep them separate. Changing UI language must NOT change currency/country.
- `lib/features/onboarding/onboarding_screen.dart` (3224 lines): 4 steps, **Step 0 = country & currency picker** (see `docs/agent/ONBOARDING_COUNTRY_SELECTION_ARCHITECTURE.md` — read it fully; it documents a keyboard-shrink bug caused by `FittedBox`, a keyboard auto-close bug caused by widget index shifting, and a gesture conflict. **Do not reintroduce any of these.**) Test: `test/onboarding_country_flow_test.dart`.
- `lib/views/widgets/setting_modal.dart` (1988 lines) holds Settings incl. "Currency & region" section.
- **Default categories are stored in Firestore by their English display name** (`lib/services/firestore_service.dart` ~line 705: `'Food & Dining'`, `'Groceries'`, `'Swiggy'`, `'Other'`, `'Salary'`, etc.). Statistics, filters, colors (`AppColors.getCategoryColor(name)`), dedup signatures and parsers all key off these English strings. **Stored names must never be translated or rewritten.** Translation happens only at display time.
- `lib/utils/export_manager.dart` has `exportToCSV()` / `exportToJSON()` but **no UI calls them** (verify with grep) — so there is currently no user-facing CSV export either. Existing CSV is lossy: it replaces commas in notes with `;` instead of proper quoting, no BOM, columns `Date,Time,Type,Category,Amount,Note`.
- `lib/models/transaction.dart` → `TransactionModel{id, amount, type('expense'|'income'), date, note, category, icon, autoDetected, notificationSource, notificationHash, createdAt}` with `TransactionModel.deduplicate()` (signature = type+category+amount+cleanNote+minute bucket).
- `FirestoreService` (singleton `FirestoreService.instance`): `addTransaction`, `addAutoDetectedTransaction`, `getAllTransactions`, `getCategories(type)`, `addCategory`, offline persistence enabled.
- PDF export (`lib/services/pdf_service.dart`, 1567 lines) uses bundled Noto Sans fonts from `assets/fonts/`.
- `AndroidManifest.xml` already has `locale|layoutDirection` in `configChanges`. Native strings live in `android/app/src/main/res/values/strings.xml` and in Kotlin files (`BuddyWidgetProvider.kt`, `NotificationActionReciever.kt`, `DuplicateConfirmationActivity.kt`, etc.). Native code reads shared values (like currency symbol) from SharedPreferences.

---

## 2. TARGET BEHAVIOR (acceptance criteria)

### Language
- [ ] New users: a **Language** step appears at the **start** of onboarding (before country). **English is pre-selected by default.** User can pick another language and the onboarding itself switches language live, immediately.
- [ ] Language list is data-driven from one registry file (`lib/l10n/supported_languages.dart`): code, English name, native name (e.g. `العربية`), `isRtl`, flag/emoji optional. Adding a future language = add one `.arb` file + one registry line, nothing else.
- [ ] **Initial shipped languages: English (default), Arabic (RTL), Hindi, Malayalam.** (I will confirm the final list — build the registry so extra languages are trivial.) A language may only appear in the picker if its ARB file is **100% complete** (CI-style test enforces this).
- [ ] Existing users: no onboarding re-run. They stay on English. They can change language any time in **Settings → Language**. Changing language rebuilds the whole app instantly with no restart, and persists across restarts, reinstalls (Firestore sync) and for the widget engine entrypoint.
- [ ] Every user-visible string is translated: all screens, dialogs, SnackBars, validators, empty states, permission explanations, onboarding, settings, PDF reports, share text, in-app notifications, and (Phase 6) native notifications/widgets.
- [ ] Arabic is a true **RTL** experience: layout mirrors correctly, no clipped/overlapping text, no left/right hardcoding.
- [ ] Amounts, dates and numbers display consistently (see §6). No mixed Arabic/Latin digits unless the user chose that.
- [ ] Default/built-in category names show translated; custom user categories show exactly as typed; stored data is unchanged.

### CSV
- [ ] **Settings → Data → Export CSV** and **Import CSV** (new section, reachable and visible).
- [ ] Export produces a proper RFC-4180 UTF-8 CSV **with BOM** (so Arabic and Excel work), correct quoting of commas/quotes/newlines in notes, ISO dates, and re-importable by Buddy itself (round-trip safe).
- [ ] Import supports: Buddy's own CSV, **Other CSV format CSV**, and a **generic CSV** via a column-mapping screen.
- [ ] Import is **preview-first and safe**: nothing is written until the user confirms. Shows counts (valid / duplicates / errors) and a sample of rows. Duplicates are skipped. Bad rows are listed with reasons, never crash the import.
- [ ] After import: balances, statistics, home widget all refresh. User can **undo the last import**.

---

## 3. PHASED PLAN (follow this order; commit after each task)

### PHASE 0 — Docs & baseline
- 0.1 Create branch `feature/l10n-csv-import`.
- 0.2 Save this prompt as `docs/agent/FEATURE_L10N_CSV.md`.
- 0.3 Add a new section "Feature: L10N + CSV (v17.6.0)" to `TASKS.md` with every task below as `[ ]` checkboxes. Update `HANDOFF.md` and `DECISIONS.md`.
- 0.4 Run `flutter analyze` + `flutter test`; record baseline numbers in `HANDOFF.md`.
- 0.5 Produce an **audit report** `docs/agent/L10N_AUDIT.md` before changing code: list every file with hardcoded user-visible strings (count per file), every `DateFormat`/`NumberFormat` usage, every `left`/`right`/`Alignment.centerLeft`/`EdgeInsets.only(left|right)`/`TextAlign.left|right`/`Positioned(left|right)` usage, every place category names are used as keys, every `Icons.arrow_back/forward`-style directional icon. This audit drives Phases 4–5.

### PHASE 1 — Localization infrastructure (zero visible change)
- 1.1 Add `flutter_localizations` (sdk), resolve the `intl` version conflict, set `flutter: generate: true`.
- 1.2 Create `l10n.yaml` (`arb-dir: lib/l10n`, `template-arb-file: app_en.arb`, `output-localization-file: app_localizations.dart`, `nullable-getter: false`).
- 1.3 Create `lib/l10n/app_en.arb` (template) and `lib/l10n/app_ar.arb` (start with a handful of keys). Create `lib/l10n/supported_languages.dart` registry.
- 1.4 Create `lib/services/locale_service.dart` modeled on `PreferenceService`: `ValueNotifier<Locale> localeNotifier`, `init()` loading from SharedPreferences (default `en`), `setLocale(code)` that notifies instantly → saves locally → syncs to Firestore `users/{uid}.languageCode` (optional field; absent = `en`), and `syncFromFirestore()` run in the background after login. Init it inside `_initCoreServices()` (runs for both entrypoints).
- 1.5 Wire `MaterialApp` in **both** `MyApp` and `WidgetAddApp`: `locale` from the notifier (wrap in `ValueListenableBuilder`), `supportedLocales`, `localizationsDelegates` (`AppLocalizations.delegate`, `GlobalMaterialLocalizations`, `GlobalWidgetsLocalizations`, `GlobalCupertinoLocalizations`). Add a `context.l10n` extension for short access.
- 1.6 Call `initializeDateFormatting()` for supported locales at startup (non-blocking; must not delay first frame — the app has a deliberate instant-launch design in `main()`).
- 1.7 Update existing tests' `MaterialApp`s to include delegates where needed. All baseline tests must pass in English.
- 1.8 Commit. Verify the app looks and behaves **identically** to before.

### PHASE 2 — CSV export + import (ship value to the requesting user early)
All strings in this phase go into ARB files from the start (English + Arabic + others), never hardcoded.

**2A. Export (fix + surface)**
- 2A.1 Rewrite `ExportManager.exportToCSV()` as a pure, testable function `CsvService.buildCsv(List<TransactionModel>)`:
  - UTF-8 **with BOM**, `\r\n` line endings, proper RFC-4180 quoting (use the `csv` package — approved dependency).
  - Columns: `Date,Time,Type,Category,Amount,Note,Source` where `Date=yyyy-MM-dd`, `Time=HH:mm`, `Type=income|expense` (always English canonical, never translated), `Category` = stored canonical name (never translated), `Amount` = plain decimal with `.` and no thousands separators, no currency symbol, always positive.
  - Optional second export style **"Other CSV format compatible"** (ask me for a real sample file first; see §4).
  - Guard against CSV/formula injection: prefix cells in text columns starting with `=`, `+`, `-`, `@` with `'`.
- 2A.2 Keep the existing `exportToJSON` untouched.
- 2A.3 Add UI in Settings → **Data**: "Export CSV" (+ date-range option: all time / this month / custom). Use `share_plus` as today. Show a SnackBar with count. Handle empty state gracefully (no throw to user).

**2B. Import**
- 2B.1 Add dependencies: `csv`, `file_picker` (ask before adding anything else). Confirm they work with the pinned `dependency_overrides` (`path_provider_android`, `image`) and don't break the Android build.
- 2B.2 Create `lib/services/csv_import/`:
  - `csv_reader.dart` — read bytes → detect encoding (UTF-8 w/ or w/o BOM, UTF-16 LE/BE BOM, fallback Windows-1252) → detect delimiter (`,` `;` `\t`) → parse with `csv`. Run the heavy parse/validate in an isolate (`compute`) so a 10k+ row file never freezes the UI.
  - `format_detector.dart` — inspects the header row (case-insensitive, trims, ignores BOM) and returns `ImportFormat.buddy | Other CSV | generic` with confidence.
  - `row_mapper.dart` — maps raw rows → `ImportRow{date, amount, type, category, note, errors[]}`.
  - `date_parser.dart` — handles `yyyy-MM-dd`, `dd/MM/yyyy`, `MM/dd/yyyy`, `dd-MM-yyyy`, `d MMM yyyy`, ISO-8601 with time, Excel serial dates. **Ambiguous `dd/MM` vs `MM/dd`**: scan the whole file; if any day>12 is found, that resolves it; otherwise ask the user to choose in the preview screen. Never silently guess.
  - `amount_parser.dart` — handles `1,234.56`, `1.234,56`, `1 234,56`, currency symbols, parentheses negatives `(50.00)`, leading/trailing minus, Arabic-Indic digits `٠١٢٣٤٥٦٧٨٩` and Arabic decimal separators (`٫` `٬`).
  - `type_resolver.dart` — decide income vs expense by priority: explicit Type/Income-Expense column → category type from the source app's category (Other CSV format categories carry type) → sign of amount (negative = expense) → ask user (mapping screen). Amount stored in Buddy is always positive.
  - `category_mapper.dart` — map source category → Buddy category: exact (case-insensitive, trimmed) match against existing categories of the same type → fuzzy/alias match (e.g. `Food & Beverage`→`Food & Dining`, `Transportation`→`Transport`, `Bills & Utilities`) → else user decides in the **category mapping screen** (map to existing / create new custom category with a default icon / put into `Other`). Remember choices within the session.
  - `import_service.dart` — orchestrates: parse → validate → dedupe → preview model → commit.
- 2B.3 **Duplicate detection:** reuse the signature logic from `TransactionModel.deduplicate` (type + category + amount.toStringAsFixed(2) + cleanNote + minute bucket); compare against (a) rows already in the file and (b) existing Firestore transactions (`getAllTransactions`). Imported rows that match are marked `duplicate` and skipped by default (user can toggle "import duplicates anyway").
- 2B.4 **Preview screen** (`lib/views/screens/import_csv_screen.dart`): detected format (changeable), delimiter, date format (changeable), summary chips (`N ready · N duplicates · N errors`), first ~20 rows preview, expandable list of error rows with reason, category mapping entry point, and one clear **Import N transactions** button. Back/cancel writes nothing.
- 2B.5 **Commit step:** write via Firestore `WriteBatch` in chunks of **≤ 400** docs (limit is 500). Show a progress indicator with percentage and allow cancel between chunks. Must work with offline persistence (don't await server acks forever; use the same approach the existing service uses). Imported docs: `autoDetected: false`, `notificationSource: 'csv_import'` (or a new optional `importBatchId` — see 2B.6), `date` from the file, `createdAt` = now, icon from the matched category.
- 2B.6 **Undo last import:** add optional field `importBatchId` (String, nullable) to `TransactionModel` (update `toFirestore/fromFirestore/toMap/fromMap/copyWith`; old docs without it must keep loading). Keep the last batch id in SharedPreferences; after import show a SnackBar/button "Undo" and a Settings entry "Undo last import" that deletes exactly those docs. Also never let an import touch `deleteAllTransactions`.
- 2B.7 After commit: refresh whatever the app uses to reload transactions (follow how `transaction_sync_helper.dart`/`AppInitHelper.onTransactionsSynced` refresh) and **update the home-screen widget** through `widget_service.dart`. Imports must **not** trigger notification/SMS parsing or analytics for parsed transactions.
- 2B.8 Edge cases to handle explicitly (each needs a test): empty file; header only; BOM; quoted fields containing commas/quotes/newlines; Arabic text in notes/categories; `;`-delimited European files; mixed date formats; zero or negative or non-numeric amounts; future dates (allow but flag); huge notes (truncate to a sane max, e.g. 500 chars); 20k rows; file with multiple wallets/currencies (Buddy has a single wallet and one currency — ignore the wallet/currency column but **warn once** in the preview: "This file contains N wallets / currencies; all will be imported into your single Buddy account in <currency>"); transfers between wallets (skip them by default and show how many were skipped, since importing them as income+expense would distort balances); rows that are debts/loans (import as normal income/expense in the closest category, e.g. `Lending`/`Borrowing`, and do not create `Debt` records).
- 2B.9 Tests (in `test/csv/`): unit tests for every parser above, a round-trip test (export → import → identical transactions), and fixture files for Buddy, Other CSV format (see §4) and generic CSVs, including a fixture with Arabic content.
- 2B.10 Commit after each sub-task.

### PHASE 3 — Language picker (onboarding + settings)
- 3.1 Create a reusable `LanguagePickerSheet` / list widget (searchable only if >8 languages; shows native name large + English name small; selected check; RTL-safe).
- 3.2 **Onboarding:** insert a new **Step 0 — Language** *before* the existing country step. English pre-selected. Selecting a language calls `LocaleService.setLocale()` and the screen re-renders immediately in that language. Update `_pageCount`/step meta/page indicators/semantics ("Step X of Y") and `_steps`. **Respect every fix documented in `ONBOARDING_COUNTRY_SELECTION_ARCHITECTURE.md`**: no `FittedBox` around interactive content, no conditional widgets that shift child indices above a `TextField`, no focus listeners calling `setState`, don't re-enable horizontal drag on interactive steps. Update `test/onboarding_country_flow_test.dart` for the new step order and add a language-step test.
- 3.3 **Existing users:** never show the language step. Gate with a persisted flag like the country-prompt gate (see how existing-user country prompt was done in Task 8) — absent flag + existing account = treat as already onboarded in English.
- 3.4 **Settings → Language** row in `setting_modal.dart` (next to "Currency & region"), showing the current language's native name; opens the picker; change applies instantly app-wide.
- 3.5 Persist + sync as designed in 1.4. Verify: change language → kill app → reopen → language kept; reinstall + login → language restored from Firestore; widget quick-add engine uses the saved language.
- 3.6 Commit.

### PHASE 4 — Migrate every screen to ARB strings (one screen per commit)
Process, per file, in this order of priority: onboarding → login/signup/auth_shell → home → add_transaction → transaction_detail → filtered_transactions → statistics → borrow_lend (5.7k lines — split into several commits by section) → profile → setting_modal → all widgets in `lib/views/widgets/` → snackbars (`app_snackbar.dart`) → `notification_service.dart`/`notification_helper.dart` (Dart-side text) → `pdf_service.dart` → `support_service.dart`/`feedback_service.dart` user-facing text.

Rules for extraction:
- Key naming: `screen_element_purpose` (e.g. `home_balanceCard_title`, `common_save`, `common_cancel`). Shared words go under `common_*`. Every key gets an `@key` description.
- **No string concatenation** to build sentences. Use ICU placeholders (`{amount}`, `{name}`) and ICU **plurals/select** (`{count, plural, =0{No transactions} one{1 transaction} other{{count} transactions}}`). Arabic needs the full plural set (zero/one/two/few/many/other) — write them properly.
- Don't translate: app name "Buddy", brand/merchant names (Swiggy, Zomato, Netflix…), currency codes, technical IDs, Firestore keys, analytics event names, log messages (`debugPrint`).
- Keep `.toUpperCase()`/`.toLowerCase()` out of translated strings (breaks Turkish/Arabic rules) — use proper casing in the ARB value instead.
- Dates/currency are never embedded in ARB text as pre-formatted strings; pass them as placeholders formatted by `intl` per §6.
- **Category display:** create `lib/utils/category_l10n.dart` with `String localizedCategoryName(BuildContext, String storedName)` mapping each default canonical English name → ARB key; **unknown/custom names return unchanged**. Use it **only in display widgets**. Never in logic, filters, stats keys, colors lookup, dedup, CSV, Firestore writes, or parsers.
- Same for transaction type labels (`income`/`expense` stored; labels translated at display).
- After each file: grep that file for remaining string literals inside `Text(`, `SnackBar(`, `hintText`, `labelText`, `title:`, `tooltip`, `semanticsLabel`, `AlertDialog` and confirm zero user-visible hardcoded English remains.
- Add `tool/find_hardcoded_strings.dart` (or a test) that fails if a new `Text('...')` literal with letters is added outside an allowlist. Wire it into `flutter test`.

### PHASE 5 — RTL, fonts, numbers/dates, PDF
- 5.1 **Fonts:** bundle **Noto Sans Arabic** (and Devanagari for Hindi, Malayalam for ML — the app already bundles Noto Sans for ₹/currency glyphs) in `assets/fonts/` and register in `pubspec.yaml`; set `fontFamilyFallback` in `ThemeData`/`TextTheme` so Arabic/Hindi/Malayalam never render as tofu boxes. Check licenses (OFL is fine) and note in DECISIONS.md. Mind APK size — subset or use only needed weights.
- 5.2 **Directionality audit** using the Phase 0 audit list: replace `EdgeInsets.only(left/right)` → `EdgeInsetsDirectional.only(start/end)`, `Alignment.centerLeft/Right` → `AlignmentDirectional.centerStart/End`, `TextAlign.left/right` → `start/end`, `Positioned(left/right)` → `PositionedDirectional`, `BorderRadius.only(topLeft…)` → `BorderRadiusDirectional`. Mirror directional icons (back/forward/chevrons) via `matchTextDirection` or `Directionality` checks; don't mirror brand/logo/clock/media icons.
- 5.3 **Amounts stay LTR** inside RTL text: wrap monetary values and phone-like/ID-like text in `Directionality(textDirection: TextDirection.ltr)` or use Unicode isolates so `-₹1,200.00` doesn't flip. Check currency-symbol placement per locale and `AnimatedMoneyText`.
- 5.4 **Charts (`fl_chart`) in RTL:** verify axis labels, tooltips and legends in `statistics_screen.dart` and the home screen. If mirroring breaks them, force chart widgets LTR while keeping labels translated.
- 5.5 **Digits policy:** default to **Western (Latin) digits 0-9 in every language** (including Arabic) for amounts and dates to avoid confusion and keep CSV/number logic consistent. Implement this explicitly (e.g. `NumberFormat` with `en`-style digits / use the `-u-nu-latn` locale extension or pass explicit patterns) because `intl` formats with locale `ar` produce Arabic-Indic digits by default. Add an optional Settings toggle "Use Arabic-Indic digits" **only if** it can be done cleanly; otherwise skip and note in DECISIONS.md.
- 5.6 **Dates:** all `DateFormat` calls must use the active UI locale (month/day names translated) but with Latin digits per 5.5. Week start day: keep current behavior; don't change week logic per locale.
- 5.7 **PDF (`pdf_service.dart`):** load the correct font per language, set `pw.TextDirection.rtl` for RTL languages, mirror table column order where appropriate, and **test that Arabic text is actually shaped/joined correctly** in the generated PDF. If the `pdf` package cannot shape Arabic correctly in this setup, STOP and tell me — do not ship broken Arabic in PDFs; the fallback is to render Arabic report text via a different approach or keep reports' labels in English with a clear note, decided with me.
- 5.8 Text overflow: Arabic/Hindi/Malayalam strings are often longer or taller. Check every button/chip/tab/app bar/bottom nav/dialog action at small widths (320dp) and at large font scale (1.3×); use `Flexible/Expanded`, `maxLines + ellipsis` only where acceptable, never clip critical text.
- 5.9 Commit per sub-task.

### PHASE 6 — Native (Android) text only
- 6.1 Native notification/widget strings that are user-visible (`NotificationActionReciever.kt`, `DuplicateConfirmationActivity.kt`, `BuddyWidgetProvider.kt`, `BuddyStatsWidgetProvider.kt`, `BuddyQuickAddWidgetProvider.kt`, `strings.xml`, widget layouts): move to `res/values/strings.xml` and add `values-ar`, `values-hi`, `values-ml` translations. Native code can't see Flutter's locale, so have Dart write `languageCode` to the same SharedPreferences store native already reads (like the currency symbol) and resolve strings with a `Context` configured for that locale (`createConfigurationContext`) — never rely on device locale alone.
- 6.2 Widgets must refresh when language changes (call the existing widget update path).
- 6.3 Do NOT touch parser logic. Run the Kotlin unit tests (`./gradlew :app:testDebugUnitTest`) — all 53 must still pass.
- 6.4 Commit.

### PHASE 7 — Translations quality, QA, release
- 7.1 Translation files: write natural, idiomatic translations (not literal word-for-word). Arabic: Modern Standard Arabic, finance-appropriate terminology (e.g. income = الدخل, expense = المصروفات, balance = الرصيد, category = الفئة, transaction = معاملة), correct plurals. Mark any string you are unsure about with `@key.description` containing `NEEDS_NATIVE_REVIEW`, and generate `docs/agent/TRANSLATION_REVIEW.md` listing those keys in a table (key | English | translation) so I can send it to a native speaker (the Arabic-speaking requester) for review.
- 7.2 Add tests:
  - every ARB file has **exactly the same keys** as `app_en.arb` and the same placeholders;
  - no empty values;
  - plural forms valid for each locale;
  - `LocaleService` persistence + Firestore-sync behavior (mock);
  - widget tests that pump key screens under `ar` (RTL) and `hi`/`ml` without overflow exceptions;
  - category localization returns input unchanged for custom categories;
  - CSV tests from Phase 2.
- 7.3 Manual QA checklist in `docs/agent/L10N_CSV_QA.md` (I will run it on a real device): fresh install → onboarding in Arabic → add/edit/delete transaction → stats → filters → borrow/lend → settings → PDF export → CSV export → CSV import (Buddy, Other CSV format, generic, with duplicates and errors) → undo import → switch languages back and forth → kill/reopen → widget → notification text → offline mode → existing user upgrade path (install 17.5.1 build, add data, upgrade to this build, verify nothing changed, language = English, no onboarding).
- 7.4 Update `RELEASE_CHECKLIST.md`, `PRIVACY_POLICY.md` only if needed (CSV import reads files the user picks locally; nothing leaves the device except Firestore writes already used). Bump `pubspec.yaml` to **`17.6.0+25`** as the very last commit. Update the Play Store "What's new" draft in HANDOFF.md.
- 7.5 Final: `flutter analyze` (0 issues), `flutter test` (all green), `flutter build apk --release` succeeds, Kotlin tests pass, APK size delta reported.

---

## 4. Other CSV FORMAT — DO NOT GUESS

I have **not** verified the exact column layout of a Other CSV format export, and it varies by app version/language/export type. Do this:
1. Build the detector/mapper to be **header-driven and tolerant** (case-insensitive aliases such as `Date|Transaction Date`, `Category|Category Name`, `Amount|Amount (…)`, `Note|Notes|Description|Memo`, `Wallet|Account`, `Currency`, `Type|Income/Expense`, `Time`), not position-driven.
2. Put realistic sample fixtures under `test/csv/fixtures/` and **tell me clearly** that these fixtures are assumptions, and ask me to provide a **real exported file** from the user (I will request one from them). Once I give it, add it as a fixture (strip personal data) and adjust the mapper.
3. Other CSV format's Arabic-language exports may contain Arabic category names — the category mapper must handle them (unknown → mapping screen, never crash).

---

## 5. ARCHITECTURE & CODE QUALITY REQUIREMENTS
- Keep new code in new files; keep edits to existing giant files (`borrow_lend_screen.dart`, `statistics_screen.dart`, `home_screen.dart`, `setting_modal.dart`, `onboarding_screen.dart`) surgical.
- Business logic (CSV parsing, mapping, dedupe, locale handling) lives in `lib/services/**` as pure Dart classes with unit tests; UI only calls them.
- No new global mutable state beyond `LocaleService.localeNotifier` (same pattern as `PreferenceService`/`CurrencyService`).
- Null-safe, no `!` on data from files, every parser returns typed errors instead of throwing.
- No blocking work on the first frame; keep the instant-launch behavior in `main()`.
- Follow existing lints (`analysis_options.yaml`); zero analyzer issues.
- Never log full user data (notes, amounts) to analytics or `debugPrint` in release paths.

---

## 6. WHAT "DONE" MEANS — HARD STOP CONDITIONS
Do not mark the feature complete unless **all** are true:
1. Every Phase 0–7 task is ticked in `TASKS.md` with files listed; `HANDOFF.md` is current.
2. `flutter analyze` → 0 issues; `flutter test` → all pass (baseline + new); Kotlin tests pass; release APK builds.
3. Existing-user upgrade path verified: no forced onboarding, English by default, all old data renders identically, category colors/icons/stats unchanged.
4. Switching to Arabic leaves **no visible English** on any screen I list in `L10N_CSV_QA.md` (apart from brand names), and no layout overflow or mirrored-wrong UI.
5. CSV round-trip passes; importing the Other CSV format fixture produces correct income/expense totals; duplicates are skipped; undo works.
6. If at any point something would require changing frozen parser code, changing stored Firestore data, or removing existing behavior — **stop and ask me**.

## 7. FIRST ACTIONS (start now)
1. Read the agent docs (§0.1) and this prompt.
2. Create the branch, save this prompt as `docs/agent/FEATURE_L10N_CSV.md`, add the tasks to `TASKS.md`.
3. Run baseline `flutter analyze` + `flutter test`.
4. Produce `docs/agent/L10N_AUDIT.md` (Phase 0.5) and show me a short summary **before** starting Phase 1.
