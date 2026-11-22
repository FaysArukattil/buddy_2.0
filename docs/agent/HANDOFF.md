# Buddy — Handoff State

**Last updated:** 2026-11-22T20:25:00+05:30  
**Status:** Phase 2B, Stage B2 (Preview UI) COMPLETE ✅ — Awaiting user review/approval before starting Stage B3 (Commit + Undo)  
**Version:** `17.5.1+24` (branch `feature/l10n-csv-import`; will bump to `17.6.0+25` at Phase 7 end)  
**Git Branch:** `feature/l10n-csv-import` (branched from `main` at commit `f918024`)

---

## ⚠️ CURRENT ACTION REQUIRED

**PHASE 2B - STAGE B2 COMPLETE.** Review Stage B2 summary below and approve to begin Stage B3 (Commit + Undo).

User decisions confirmed:
1. **Money Lover sample file**: User is requesting real export; built header-driven, tolerant detector and labeled fixtures as ASSUMPTIONS. Mapper will be finalized when real export is provided.
2. **Languages**: Confirmed for this release: English (default), Arabic (RTL), Hindi, Malayalam.
3. **Arabic PDF (Phase 5.7)**: Try Option A (pre-shaping) first with real sample test. If shaping fails, fall back to Option B.
4. **Phase 2B stages**:
   - **Stage B1 (DONE)**: Parsing core (pure Dart, NO Firestore, NO UI, 20k row limit, formula guard inversion, Windows-1256 encoding, corrected dedup).
   - **Stage B2 (DONE)**: Preview UI (NO writes, format/delimiter/date/encoding selectors, summary chips, first ~20 rows, errors list, category mapper, duplicates toggle, exact write count, disabled import button).
   - **Stage B3 (NEXT)**: Commit + Undo (writes data in batches ≤ 400 docs, `importBatchId`, SnackBar & Settings undo).

---

## Stage B2 Completion Summary (Preview UI)

### Features Implemented
1. **Settings Entry Point**:
   - Added "Import CSV" tile in Settings → Data (`_tile` with `Icons.file_upload_outlined`).
   - Uses `FilePicker.pickFiles(type: FileType.custom, allowedExtensions: ['csv', 'txt'])`.
   - Reads existing transactions (read-only) for duplicate comparison.
   - Catches `CsvRowLimitExceededException` and shows a localized error SnackBar.
2. **Preview Screen (`ImportCsvScreen`)**:
   - **File Info**: Shows filename and total row count.
   - **Selectors Card**: Real-time dropdown selectors for:
     - Format: Buddy / Money Lover / Generic
     - Encoding: UTF-8 / Windows-1256 (Arabic) / Windows-1252 (Western) / UTF-16
     - Delimiter: Comma (`,`) / Semicolon (`;`) / Tab (`\t`) / Pipe (`|`)
     - Date format: Auto / Day first (`dd/MM/yyyy`) / Month first (`MM/dd/yyyy`)
     - Live recomputation on change without leaving the screen.
   - **Multi-wallet / Multi-currency Warnings**: Displays contextual amber warnings if more than 1 wallet or currency is detected.
   - **Summary Metrics**: 4 count chips showing Ready, Duplicates, Errors, and Transfers skipped.
   - **Duplicates Expandable List**: Lists skipped duplicate transactions with a toggle switch: *"Import duplicates anyway"*. Toggling dynamically updates the ready count and exact write count.
   - **Errors Expandable List**: Lists rows with errors showing raw file row numbers and detailed reasons.
   - **Category Mapping Bottom Sheet**: Lists all distinct source categories from the CSV and allows remapping to any Buddy canonical category (`CategoryMapper.allCanonicalCategories`).
   - **Data Preview Table**: Displays first ~20 rows with status pills (Ready, Duplicate, Error, Transfer), date, time, category, note, and formatted amount.
   - **Bottom CTA**: Displays exact write count: *"Writes to perform: N"* and *"Import N transactions"* button.
   - **Zero Writes Guaranteed**: Import button is disabled if 0 ready transactions, and in Stage B2 triggers a notice SnackBar (*"Import preview mode (Stage B2). No data has been written."*). Back and cancel buttons pop the screen without writing anything.
3. **ARB String Localization**:
   - All 40+ new user-facing strings added across English, Arabic (with 6 ICU plural forms), Hindi, and Malayalam.
   - Zero hardcoded English strings in `import_csv_screen.dart`.

### Test Results (Stage B2)
- `flutter analyze` → **0 issues found** ✅
- `flutter test` → **358 / 358 tests passed** (301 baseline + 16 locale + 7 export + 29 import core + 5 preview UI tests) ✅
- `./gradlew :app:testDebugUnitTest` → **100% passed** (53/53 unit tests, 318 tasks) ✅

---

## Stage B1 Completion Summary (CSV Import Parsing Core)

### Verified vs Assumption Breakdown
- **VERIFIED:**
  - `csv` and `file_picker` package additions. Android Gradle unit tests pass (53/53 passed, 318 tasks).
  - Buddy export/import round-trip: Exact transaction recovery, Arabic/Unicode text preservation, multiline quoted notes preservation.
  - Formula injection inversion: Leading `'` stripped ONLY when followed by `=`, `+`, `-`, `@`. Ordinary leading apostrophes (`'hello`) preserved intact.
  - Row safety limit: Files with > 20,000 data rows throw `CsvRowLimitExceededException` with typed count.
  - Encoding detection: UTF-8 with BOM, UTF-8 standard, UTF-16 LE/BE, Windows-1256 Arabic candidate detection, and Windows-1252 fallback.
  - Delimiter detection: `,`, `;`, `\t`, `|`.
  - Date parsing: `yyyy-MM-dd`, `dd/MM/yyyy`, `MM/dd/yyyy`, `d MMM yyyy`, ISO-8601, Excel serial integers, full-file ambiguity scanning (day > 12).
  - Amount parsing: Standard (`1234.56`), European (`1.234,56` / `1 234,56`), Arabic-Indic digits (`١٢٣٤٫٥٦`), Arabic comma separators, parentheses negatives `(50.00)`, currency prefixes/suffixes.
  - Corrected Deduplication: Compare imported rows ONLY against existing transactions in Buddy (read-only). Identical rows within the same file are preserved as legitimate transactions. Files with real time match on minute bucket; date-only files match on calendar day (same date + type + category + amount + cleaned note).
  - Note truncation: Long notes clamped at 500 characters.
  - Future dates flagged with warning.
  - Transfers skipped (or flagged) as Buddy has no multi-wallet support. Debt/loan flagged as requiring manual debt recording.
- **ASSUMPTION (Pending Real Export):**
  - Money Lover format column layout (`Note,Type,Category,Amount,Date`) and category names are based on public export schemas.
  - Fixture file `test/csv/fixtures/money_lover_assumption_sample.csv` is explicitly marked `# NOTE: ASSUMPTION`.
  - Finalization of Money Lover mapper is paused pending real user export.

### Files Touched / Created in Stage B1
| File | Action | Description |
|------|--------|-------------|
| `pubspec.yaml` | Modified | Added `file_picker: ^13.4.1` |
| `pubspec.lock` | Modified | Resolved dependencies |
| `lib/services/csv_import/csv_models.dart` | Created | `ImportFormat`, `ImportRow`, `ImportPreviewData`, `CsvRowLimitExceededException` |
| `lib/services/csv_import/csv_reader.dart` | Created | Encoding/delimiter detection, comment stripping, 20k limit guard, async isolate parser |
| `lib/services/csv_import/format_detector.dart` | Created | Format detector (Buddy, Money Lover assumption candidate, Generic) |
| `lib/services/csv_import/date_parser.dart` | Created | Multi-format date parsing and ambiguity scanning |
| `lib/services/csv_import/amount_parser.dart` | Created | Multi-locale amount parser (European, Arabic-Indic, negatives) |
| `lib/services/csv_import/type_resolver.dart` | Created | Type inference (explicit type, category hint, sign fallback) |
| `lib/services/csv_import/category_mapper.dart` | Created | Canonical category mapping and transfer/debt warning detection |
| `lib/services/csv_import/row_mapper.dart` | Created | Row mapper with formula inversion, 500-char note truncation, future date flags |
| `lib/services/csv_import/import_service.dart` | Created | Orchestrator `CsvImportService.processString/processBytes` with dedup against existing transactions |
| `test/csv/fixtures/buddy_export_sample.csv` | Created | Buddy CSV test fixture with Arabic notes and formula injection |
| `test/csv/fixtures/money_lover_assumption_sample.csv` | Created | Money Lover CSV test fixture (marked assumption) |
| `test/csv/fixtures/generic_semicolon_european.csv` | Created | Semicolon-delimited European CSV test fixture |
| `test/csv/csv_import_test.dart` | Created | 25 comprehensive unit tests for parsing core |

### Test Results (Stage B1)
- `flutter analyze` → **0 issues found** ✅
- `flutter test` → **349 / 349 tests passed** (301 baseline + 16 locale + 7 export + 25 import tests) ✅
- `./gradlew :app:testDebugUnitTest` → **100% passed** (53/53 unit tests, 318 tasks) ✅

### Features Implemented
1. **Pure `CsvService.buildCsv(List<TransactionModel>)`**:
   - Encodes with UTF-8 BOM (`\uFEFF`) and CRLF (`\r\n`) endings.
   - Canonical columns: `Date,Time,Type,Category,Amount,Note,Source`.
   - Date (`yyyy-MM-dd`), Time (`HH:mm`), canonical English type (`income`/`expense`), canonical category name.
   - Plain decimal amount (always positive, no currency symbols or thousands separators).
   - Formula injection guard (prefixes cells starting with `=`, `+`, `-`, `@` with `'`).
   - `exportToJSON()` preserved 100% untouched.
2. **Settings → Data UI**:
   - Added "Export CSV" tile to Settings under the Data section.
   - Date range selector bottom sheet: "All time", "This month", "Custom date range".
   - Generates CSV, writes to app documents directory, and shares via `share_plus`.
   - Empty state handled gracefully with info message.
   - Success feedback shows exact exported transaction count.
   - All strings added across ARB files (en, ar, hi, ml) with ICU plurals.

### Test Results (Phase 2A)
- `flutter analyze` → **0 issues found** ✅
- `flutter test` → **324 / 324 tests passed** (301 baseline + 16 locale + 7 CSV tests) ✅
- Unit tests cover: BOM, CRLF, standard column values, positive decimal amounts, RFC-4180 quoting, formula injection guard, Arabic/Unicode characters, and source defaults.

---

## Phase 1 Completion Summary

### Version changes (Phase 1)
| Package | Before | After | Reason |
|---------|--------|-------|--------|
| `intl` | `^0.19.0` (resolved: `0.19.x`) | `any` → resolved **`0.20.3`** | `flutter_localizations` on Flutter 3.47.7 requires `intl ^0.20.3` |
| `flutter_localizations` | not present | added (`sdk: flutter`) | Localization infrastructure |

### Breaking change assessment — `intl 0.19 → 0.20.3`
All 47 `DateFormat`/`NumberFormat` usages in the codebase use standard stable APIs (`DateFormat('dd MMM yyyy')`, `NumberFormat.currency(...)`) that are **unchanged** between `intl 0.19` and `0.20.3`. All 317 tests pass confirming zero regressions.

### Files touched in Phase 1
| File | Change |
|------|--------|
| `pubspec.yaml` | Added `flutter_localizations: sdk: flutter`; changed `intl: ^0.19.0` → `intl: any`; added `flutter: generate: true` |
| `l10n.yaml` | Created (`arb-dir: lib/l10n`, `template-arb-file: app_en.arb`, `output-localization-file: app_localizations.dart`, `nullable-getter: false`) |
| `lib/l10n/app_en.arb` | Created (16 keys for common and language picker) |
| `lib/l10n/app_ar.arb` | Created (Arabic translations for initial keys) |
| `lib/l10n/app_hi.arb` | Created (Hindi translations for initial keys) |
| `lib/l10n/app_ml.arb` | Created (Malayalam translations for initial keys) |
| `lib/l10n/supported_languages.dart` | Created registry with 4 languages (en, ar, hi, ml) |
| `lib/services/locale_service.dart` | Created `LocaleService` (`ValueNotifier<Locale>`, SharedPreferences cache, Firestore sync, `context.l10n` extension) |
| `lib/main.dart` | Wired both `MyApp` and `WidgetAddApp` with `locale`, `supportedLocales`, and `localizationsDelegates`; registered `LocaleService.initialize()` in `_initCoreServices()`; non-blocking date formatting pre-warm post-frame |
| `lib/services/app_init_helper.dart` | Added `LocaleService.syncFromFirestore()` after user auth |
| `test/l10n/locale_service_test.dart` | Created 16 unit tests for `supportedLanguages` and `LocaleService` |

### Test results (Phase 1)
- `flutter analyze` → **0 issues found** ✅
- `flutter test` → **317/317 tests pass** (301 baseline + 16 new locale tests) ✅
- Zero visible change: existing users default to English, app looks and behaves identically.

---

## Phase 0 Completion Summary

### Baseline (commit `f918024` on `main`, now on `feature/l10n-csv-import`)
- `flutter analyze` → **0 issues** ✅
- `flutter test` → **301/301 tests pass** ✅
- `./gradlew :app:testDebugUnitTest` → 53/53 Kotlin unit tests pass ✅
- Version: `17.5.1+24`

### Completed Phase 0 Steps
| Step | Status | Artifact |
|------|--------|----------|
| 0.1 Branch `feature/l10n-csv-import` | ✅ DONE | `git checkout -b feature/l10n-csv-import` |
| 0.2 Save spec as `docs/agent/FEATURE_L10N_CSV.md` | ✅ DONE | `docs/agent/FEATURE_L10N_CSV.md` |
| 0.3 Add all L10N+CSV tasks to TASKS.md | ✅ DONE | `docs/agent/TASKS.md` (new section appended) |
| 0.4 Record baseline in HANDOFF.md | ✅ DONE | This file |
| 0.5 Produce `docs/agent/L10N_AUDIT.md` | ✅ DONE | `docs/agent/L10N_AUDIT.md` |

### Key Audit Findings Summary
- **~520 hardcoded strings** across 25 files; `borrow_lend_screen.dart` (~104) and `onboarding_screen.dart` (~60) are largest
- **~47 DateFormat/NumberFormat calls** to localize (3 in `export_manager.dart` exempt — keep ISO format in CSV)
- **~15 EdgeInsets.only(left/right)** to convert to `EdgeInsetsDirectional`
- **~10 Alignment.centerLeft/Right** to convert to `AlignmentDirectional`
- **0 TextAlign.left/right** or **Positioned(left/right)** issues in production code
- **~22 directional icon** usages need `matchTextDirection`
- **Category names used as keys** in 7 files — all safe (stored English names, must NOT be translated in logic)
- **`exportToCSV()`** exists but has no UI callers, no BOM, no RFC-4180 quoting — Phase 2A rewrites it
- **PDF Arabic shaping** is a potential blocker — requires visual test in Phase 5.7



---

## Task Status

| Task | Status | Commit / Notes |
|------|--------|----------------|
| Step 0 — Handoff system | ✅ DONE | `/docs/agent/` baseline docs |
| Task 1 — Forced/Prompted App Update | ✅ DONE | `cce44af` |
| Task 2 — Country/Currency Selection & Global Symbol | ✅ DONE | `04b9c6d`, `8454a3c` |
| Task 3 — Global Bank SMS Parsing architecture | ✅ DONE | `e1d5131` |
| Task 4 — Firebase Analytics (parser monitoring) | ✅ DONE | `c86ab4f` |
| Task 5 — Release Checklist | ✅ DONE | `26c7ec9` |
| **Audit v17.2.0** — Pre-release audit & bug fixes | ✅ DONE | `7303c1d` |
| **Task 6 Phase 1** — Dynamic currency symbol in native notification text | ✅ DONE | `de884ce` |
| **Task 6 Phase 2** — Deep research & PARSING_RESEARCH.md update | ✅ DONE | Regional formats, confidence table, SG & neo-banks |
| **Task 6 Phase 3** — Architecture & Design | ✅ DONE | Kotlin mirror + zero duplication asset loading |
| **Task 6 Phase 4** — Global native parser implementation | ✅ DONE | `GlobalBankParser.kt`, `GlobalParsingService.dart`, `NotificationListener.kt` |
| **Task 6 Testing & Release** — Parity test vectors, 100% test pass, version bump | ✅ DONE | 151 Dart tests, 45 Kotlin unit tests |
| **Task 7 Parser Enhancement** — Learned patterns from PennyWise & Transaction-SMS-Parser | ✅ DONE | Credit limit masking, anti-noise, clean notes, category expansion, 158 Dart tests, 66/66 non-India Kotlin vectors |
| **Task 8 Country Selection & Universal Fallback** — Onboarding Step 4, 195+ countries dataset, universal fallback parser, existing user prompt | ✅ DONE | Full Google Play Console country compatibility (178/178), accurate flags & symbols |
| **Task 9 Worldwide Simulation & Pattern Hardening** — Full multi-region simulation, PennyWise pattern hardening, 125 vectors | ✅ DONE | 270/270 Dart tests, 100% Kotlin unit tests, zero regressions, all continents covered |
| **Task 10 Indian Parser Optimization & Zero-Battery-Drain Guarantee** — Native-only Kotlin execution (no Dart in background), NFKD Unicode normalization, Credit limit masking, ASBA hold filtering, Mandate reminder filters, SmartEMI promo drop, Hyphenated OTPs, UPI VPA handle cleaning, 133 vectors | ✅ DONE | 278/278 Dart tests, 53/53 Kotlin unit tests, 0 battery impact, full docs in `ZERO_BATTERY_DRAIN_NATIVE_ARCHITECTURE.md` |

---

## Test Verification Summary

- `flutter analyze` → **No issues found!** ✅ (0 errors, 0 warnings, 0 lints)
- `flutter test` → **278/278 tests pass!** ✅ (All 133 global & Indian vectors, 178 Play Console countries, note cleaning, edge cases)
- `./gradlew :app:testDebugUnitTest` → **100% tests pass!** ✅ (53 unit tests, 320 tasks executed)
  - `BankSmsParserTest` (India regression guard with 25 Indian vectors & edge cases) — 100% passed
  - `CurrencySymbolHelperTest` (SharedPrefs currency symbol resolution) — 100% passed
  - `GlobalBankParserTest` — **100% passed** across all non-India vectors with `OTHER` fallback
- Zero-Battery-Drain Architecture Document → `/docs/agent/ZERO_BATTERY_DRAIN_NATIVE_ARCHITECTURE.md` ✅
- Comprehensive Simulation Report → `/docs/agent/COMPREHENSIVE_GLOBAL_PARSING_REPORT.md` ✅
- `pubspec.yaml` version → `17.3.0+20` ✅

---

## Architectural Implementation Details (Task 6)

### 1. Hard Rules Followed Strictly
- **India path is 100% frozen**: `NotificationListener.kt` India amount regexes and parsing (L214–293, L840–1035) were untouched. The India path runs FIRST, always.
- **Controlled Global Branch**: Only entered if:
  1. India `parseTransaction()` returns null
  2. Saved `countryCode` != `"IN"` (users with no saved country default to `"IN"` and never reach global branch)
  3. Remote Config flag `enable_global_native_parsing` is `true` in SharedPreferences
  4. User's `countryCode` is present in `global_parsing_countries` (or allowlist is empty/wildcard)
- **Zero Duplicate Rules**: Kotlin `GlobalBankParser` reads directly from the bundled asset `flutter_assets/assets/parsing/bank_rules.json` in the APK.
- **Pipeline Reuse**: Everything after parsing (`saveTransaction`, deduplication, category detection, notifications, home widget updates, Firebase Analytics) uses the exact same production pipeline as India.
- **On-Device Only**: No notification content, SMS text, account numbers, or personal data are ever transmitted or logged.

### 2. Files Added & Modified in Task 6
- `android/app/src/main/kotlin/com/faysarukattil/buddy/GlobalBankParser.kt` (NEW):
  - `GlobalBankParser`: Native Kotlin mirror of `GenericParser.dart` supporting European (`1.234,56`), Indonesian/Latin dot-thousands, zero-decimal (`JPY`, `IDR`), standard (`1,234.56`), and 3-decimal currencies (`KWD`, `BHD`).
  - `GlobalParserRegistry`: Thread-safe registry that loads `bank_rules.json` from assets, evaluates Remote Config flags from SharedPreferences, and parses notifications.
- `android/app/src/main/kotlin/com/faysarukattil/buddy/NotificationListener.kt`:
  - `getCurrencySymbol()` helper: Reads `currency_symbol` from SharedPrefs (`{packageName}_HomeWidgetPlugin`), with fallback `"₹"`.
  - Replaced hardcoded `"₹"` in duplicate confirmation and transaction added notifications.
  - Step 7 parsing branch: Calls `GlobalParserRegistry.instance.parseForCountry()` if eligible.
  - Extended package matching in `isFromFinancialApp()` for global banking & wallet packages.
- `lib/services/global_parsing_service.dart` (NEW):
  - Fetches Remote Config flags (`enable_global_native_parsing`, `global_parsing_countries`, `global_parsing_rules_json`).
  - Persists flags to SharedPreferences for native Android access while the Flutter app is closed.
  - Reloads `ParserRegistry` in Dart when custom rules JSON is provided.
- `lib/services/app_init_helper.dart`:
  - Initializes `GlobalParsingService.initialize()` alongside `ParserRegistry`.
- `lib/views/widgets/setting_modal.dart`:
  - Changed permission row title from `'Track bank SMS'` to `'Track bank notifications'`.
  - Added non-India informational tip banner under Currency & Region section.
- `lib/parsing/generic_parser.dart`:
  - Added `_universalIgnore` matching `GlobalBankParser.kt` (failed, declined, unsuccessful, cancelled, rejected, otp, etc.).
- `assets/parsing/bank_rules.json`:
  - Bumped to version 2; added Singapore (SG); updated GB, NG, DE, BR packages and keywords.
- `test/parsing/bank_sms_test_vectors.json`:
  - 76+ test vectors for both Dart and Kotlin unit tests.
- `android/app/build.gradle.kts`:
  - Added explicit Firebase Analytics version (`22.5.0`) and unit test dependencies (`junit:4.13.2`, `org.json:20180813`).

### 3. Implementation Details (Task 8 — Play Console & Onboarding Integration)
- **195+ Countries Dataset (`lib/data/countries_data.dart`)**: Every single sovereign nation in Google Play Console is supported, with correct flags, standard currency symbols (fixed Pakistan `₨`, Sri Lanka `Rs.`, Nepal `Rs.`, UAE `AED`, Saudi `SAR`, Qatar `QAR`, Kuwait `KWD`, Oman `OMR`, Bahrain `BHD`, Egypt `E£`, etc.), and search capabilities.
- **Onboarding Step 4**: Completely removed the modal bottom sheet popup on completion. Made country selection an integrated, high-converting stage on the onboarding hero, featuring:
  - Live interactive sample transaction tile displaying the user's chosen currency and flag
  - Popular quick-select chips (`🇮🇳 India`, `🇦🇪 UAE`, `🇺🇸 USA`, `🇬🇧 UK`, `🇸🇦 Saudi`, `🇨🇦 Canada`, `🇦🇺 Australia`, `🌐 Other`)
  - Embedded instant country search bar and scrollable list
  - "Start tracking free" CTA advances directly through the permission primer into Auth
- **Existing User Welcome Sheet (`home_screen.dart`)**: When existing users launch the app, if `!CurrencyService.hasExplicitlySelectedCountry`, shows a welcome sheet allowing them to pick their country and currency. Historical transaction amounts are 100% preserved.
- **Universal Multi-Currency Fallback (`assets/parsing/bank_rules.json`, `GlobalBankParser.kt`, `parser_registry.dart`)**: Added `"country": "OTHER"` rule. If a user is from any country without specific bank rules or receives international transaction SMS, the universal parser handles amount extraction and debit/credit detection. **No country needs to be removed from Google Play Console!**

---

## What the Next Human/Agent Needs to Do

### 1. Build and Release (Google Play)
```bash
flutter build appbundle --release
```
- Upload the signed AAB (version `17.3.0+20`) to the Play Console (Internal Testing track first).
- Verify on real devices.
- Roll out to Production starting with a **10% staged rollout**.

### 2. Remote Config Deployment (Post-Release)
- App bundle is shipped with `enable_global_native_parsing: false` by default.
- Once the release is approved on Google Play and monitored, enable Remote Config gradually:
  ```json
  enable_global_native_parsing: true
  global_parsing_countries: "AE,SA"
  ```
- Monitor Firebase Analytics `parse_success`, `parse_ignored`, `parse_failed` filtered by `country_code` and `parser_used`.
- Expand country allowlist incrementally (`NG,KE,GB,US,SG,BR`).
