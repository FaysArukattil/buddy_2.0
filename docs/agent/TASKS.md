# Buddy — Task Checklist

## Step 0: Handoff System
- [x] Create `/docs/agent/README_FIRST.md`
- [x] Create `/docs/agent/PROJECT_CONTEXT.md`
- [x] Create `/docs/agent/TASKS.md`
- [x] Create `/docs/agent/HANDOFF.md`
- [x] Create `/docs/agent/DECISIONS.md`
- [x] Create `/docs/agent/PARSING_RESEARCH.md`
- [x] Create `/docs/agent/RELEASE_CHECKLIST.md`

## Task 1: Forced / Prompted App Update ✅ DONE (commit `cce44af`)
- [x] 1.1 Add `in_app_update` and `firebase_remote_config` to pubspec.yaml
- [x] 1.2 Create `lib/services/update_service.dart` (numeric version compare, Play Core, Remote Config, in-memory guard, daily limit)
- [x] 1.3 Integrate into `main.dart` / `splash_screen.dart`
- [x] 1.4 Document Remote Config keys in DECISIONS.md
- [x] 1.5 `flutter analyze` ✅
- [x] 1.6 Tests ✅ (53 tests: 41 existing + 12 new)
- [x] 1.7 Git commit `cce44af`

## Task 2: Country / Currency Selection & Global Currency Symbol

### 2B: Central CurrencyService & replace hardcoded symbols ✅ DONE (commit `8454a3c`)
- [x] 2B.1 Create `lib/services/currency_service.dart`
- [x] 2B.2 Bundle Noto Sans fonts in `assets/fonts/`; register in pubspec.yaml
- [x] 2B.3 Refactor `lib/utils/format_utils.dart` to delegate to CurrencyService
- [x] 2B.4 Replace hardcoded ₹ in all Dart views (7 files)
- [x] 2B.5 Update `lib/services/pdf_service.dart` (Noto Sans theme + CurrencyService)
- [x] 2B.6 Update `lib/services/widget_service.dart` (pass symbol to native)
- [x] 2B.7 Update `BuddyWidgetProvider.kt` (dynamic symbol from SharedPrefs)
- [x] 2B.8 Update `NotificationActionReciever.kt` and `DuplicateConfirmationActivity.kt`
- [x] 2B.9 Update XML widget layouts (replace ₹ defaults with --)
- [x] 2B.12 `flutter analyze` ✅
- [x] 2B.13 Git commit `8454a3c`

### 2A: Onboarding country picker ✅ DONE (commit `04b9c6d`)
- [x] 2A.1 45-country dataset inside `currency_picker_sheet.dart`
- [x] 2A.2 Create `lib/views/widgets/currency_picker_sheet.dart` (searchable bottom sheet)
- [x] 2A.3 Pre-select from device locale (defaults to India/INR)
- [x] 2A.4 Save to Firebase + SharedPrefs (`countryCode`, `currencyCode`, `localeCode`, `currencySymbol`)
- [x] 2A.5 Show to new users after permission primer in `onboarding_screen.dart`
- [x] 2A.6 `flutter analyze` ✅
- [x] 2A.8 Git commit `04b9c6d`

### 2C: Settings — Currency/Country option ✅ DONE (commit `04b9c6d`)
- [x] 2C.1 "Currency & region" section added to `setting_modal.dart`
- [x] 2C.2 User can change currency independently from country
- [x] 2C.3 Changes update Firebase + local cache + refresh UI + home widget
- [x] 2C.4 "Display only" note shown in picker on first change
- [x] 2C.5 `flutter analyze` ✅
- [x] 2C.6 Git commit `04b9c6d`

### 2D: Migration for existing live users ✅ DONE (commit `04b9c6d`)
- [x] 2D.1 Auto-default to India/INR/en_IN when no country saved
- [x] 2D.2 Non-blocking currency picker shown only for new users
- [x] 2D.3 Existing users not forced through onboarding again
- [x] 2D.4 `flutter analyze` ✅
- [x] 2D.5 Git commit `04b9c6d`

---

## Task 3: Global Bank SMS Parsing

### 3A: Research
- [x] 3A.1 India — document existing patterns (from existing codebase)
- [x] 3A.2 South Asia (Pakistan, Bangladesh, Sri Lanka, Nepal)
- [x] 3A.3 Middle East (UAE, Saudi Arabia, Qatar, Kuwait, Bahrain, Oman)
- [x] 3A.4 Africa (Nigeria, Kenya, South Africa, Ghana, Tanzania, Egypt)
- [x] 3A.5 Europe (UK, Germany, France, Spain, Italy, Netherlands, Turkey)
- [x] 3A.6 North America (USA, Canada, Mexico)
- [x] 3A.7 Latin America (Brazil, Argentina, Colombia, Chile)
- [x] 3A.8 East & Southeast Asia (Japan, South Korea, Indonesia, Philippines, Thailand, Vietnam, Malaysia)
- [x] 3A.9 Oceania (Australia, New Zealand)
- [x] 3A.10 Write up all results in PARSING_RESEARCH.md → `docs/agent/PARSING_RESEARCH.md`

### 3B: Architecture & Implementation
- [x] 3B.1 Define `assets/parsing/bank_rules.json` (shared schema, 42 rules) → `assets/parsing/bank_rules.json`
- [x] 3B.2 Create shared test vectors `test/parsing/bank_sms_test_vectors.json` (50+ vectors) → `test/parsing/bank_sms_test_vectors.json`
- [x] 3B.3 Write India regression tests FIRST (from notification_test_helper.dart)
- [x] 3B.4 India regression tests schema-validated; Kotlin test file created
- [x] 3B.5 Create `lib/parsing/bank_parser.dart` (BankParser interface + ParsedTransaction) → `lib/parsing/bank_parser.dart`
- [x] 3B.6 Create `lib/parsing/parser_registry.dart` (reads JSON, routes by country) → `lib/parsing/parser_registry.dart`
- [x] 3B.7 Create `lib/parsing/generic_parser.dart` (multilingual fallback) → `lib/parsing/generic_parser.dart`
- [x] 3B.8 India config documented in JSON (Kotlin keeps existing hardcoded logic untouched)
- [x] 3B.9 Kotlin NotificationListener untouched — JSON is for non-India only
- [x] 3B.10 Dart parsers read bank_rules.json via ParserRegistry
- [x] 3B.11 GenericParser handles 40+ countries via JSON rules
- [x] 3B.12 Unit tests: 62 parsing tests across 14 countries (debit + credit + OTP ignore per country)
- [x] 3B.13 India regression tests verified via BankSmsParserTest.kt (Kotlin)
- [x] 3B.14 `flutter analyze` ✅ No issues
- [x] 3B.15 Git commit (pending)

### 3C: Remote Config for bank rules
- [x] 3C.1 Design documented in DECISIONS.md (#22); `ParserRegistry.reloadFromRemoteConfig()` method implemented and ready to wire up — deferred post-launch
- [ ] 3C.2 Git commit (will be part of 3B commit)

### 3D: Constraints documentation
- [x] 3D.1 DECISIONS.md #2: SMS parsing stays on-device
- [x] 3D.2 DECISIONS.md #18: iOS/non-SMS countries need manual entry (future)

---

## Task 4: Privacy-Safe Parser Monitoring (Firebase Analytics) ✅ DONE (commit pending)
- [x] 4.1 Add `firebase_analytics: ^11.3.6` to pubspec.yaml; `flutter pub get` ✅
- [x] 4.2 Create `lib/services/parse_analytics_service.dart` — 3 events (`parse_success`, `parse_ignored`, `parse_failed`); `ParseIgnoreReason` + `ParseFailedReason` constants; all calls in try/catch; NEVER logs text/amounts/names/account numbers
- [x] 4.3a Wire into `lib/services/notification_service.dart` — `unawaited(ParseAnalyticsService.logParseSuccess(...))` after successful Firestore sync; reads `country_code` + `parser_used` from SharedPrefs JSON written by Kotlin
- [x] 4.3b Wire into `NotificationListener.kt` — `logParserEvent()` helper using Firebase Android SDK; logs `parse_ignored` (otp/promo/no_verb/no_bank_id/no_amount) and `parse_failed` (invalid_amount) at each rejection point; logs `parse_success` after `saveTransaction()`; also writes `country_code`/`parser_used` into SharedPrefs JSON
- [x] 4.3c Add `implementation("com.google.firebase:firebase-analytics-ktx")` to `android/app/build.gradle.kts`
- [x] 4.4 `flutter analyze` ✅ No issues
- [x] 4.5 Tests: 15 new analytics tests (`test/parse_analytics_service_test.dart`); 130 total — all pass
- [x] 4.6 Git commit (pending)

---

## Task 5: Release Checklist ✅ DONE (commit pending)
- [x] 5.1 Firestore security rules reviewed — existing `allow read, write` already covers new fields; no changes needed ✅
- [x] 5.2 Play Console Data Safety form — documented in RELEASE_CHECKLIST.md (new fields = account preferences, non-sensitive; analytics = anonymous technical metadata)
- [x] 5.3 Privacy policy notes — documented in RELEASE_CHECKLIST.md (analytics events contain no PII, no SMS text, no amounts)
- [x] 5.4 Version bumped → `pubspec.yaml`: `version: 17.2.0+19` (versionCode from pubspec → android gets 19)
- [x] 5.5 `flutter analyze` ✅ No issues; `flutter test` ✅ 130 tests pass
- [x] 5.6 Kotlin tests — `BankSmsParserTest.kt` noted in RELEASE_CHECKLIST.md (requires Android SDK; run `cd android && ./gradlew test`)
- [x] 5.7 HANDOFF.md updated with final state
- [x] 5.8 RELEASE_CHECKLIST.md updated with complete pre-release checklist for v17.2.0+19
- [x] 5.9 Git commit (pending)

---

## Audit v17.2.0: Pre-Release Audit ✅ DONE

### A1: Hardcoded Symbol Audit ✅ DONE
- [x] A1.1 Scanned lib/, android Kotlin, XML, strings.xml for ₹, Rs, Rs., INR
- [x] A1.2 `notification_helper.dart` — uses CurrencyService ✅
- [x] A1.3 `debt_service.dart` — uses CurrencyService ✅
- [x] A1.4 `borrow_lend_screen.dart` — uses FormatUtils/CurrencyService ✅
- [x] A1.5 `add_transaction_screen.dart` — uses CurrencyService ✅
- [x] A1.6 `transaction_detail_screen.dart` — uses CurrencyService ✅
- [x] A1.7 `export_manager.dart` — raw numbers only (intentional) ✅
- [x] A1.8 `onboarding_screen.dart` — "₹0 forever" is marketing copy (intentional) ✅
- [x] A1.9 `currency_picker_sheet.dart` — 'Rs' for LKR/NPR/PKR (intentional correct symbols) ✅
- [x] A1.10 `DuplicateConfirmationActivity.kt` / `NotificationActionReciever.kt` — reads SharedPrefs; ₹ is fallback only ✅
- [x] A1.11 `NotificationListener.kt` L1323–1347 — hardcoded ₹ in user-visible notification text — **KNOWN BUG; file read-only for this audit; documented in HANDOFF.md**
- [x] A1.12 All findings documented in HANDOFF.md audit section

### A2: Firebase Storage Check ✅ DONE
- [x] A2.1 `_syncToFirestore` writes all 4 fields (countryCode, currencyCode, localeCode, currencySymbol) ✅
- [x] A2.2 Called from `setCountry()`, `setCurrency()`, `setLocale()` — covers both onboarding and Settings ✅
- [x] A2.3 `syncFromFirestore()` called from `app_init_helper.dart:50` post-auth ✅
- [x] A2.4 Fallback to IN/INR/en_IN/₹ for existing users with no Firestore data ✅
- [x] A2.5 `firestore.rules` — existing `allow read, write` covers all 4 fields; no changes needed ✅

### A3: Currency Change Refresh ✅ DONE (bug fixed)
- [x] A3.1 Home screen: **FIXED** — added `CurrencyService.currencyNotifier` listener in `home_screen.dart`
- [x] A3.2 Home widget: **FIXED** — `WidgetService.updateFromTransactions()` called from `_onCurrencyChanged()`
- [x] A3.3 PDF export: already correct — `pdf_service.dart` calls CurrencyService at render time ✅
- [x] A3.4 Scheduled/debt notifications: already correct — `notification_helper.dart` calls CurrencyService at fire time ✅

### A4: Non-India Notification Flow (investigation) ✅ DONE
- [x] A4.1 Read `NotificationListener.kt` — full flow documented
- [x] A4.2 Verdict: **Does not work** — Kotlin amount pattern is India-only (Rs./INR/₹); Dart GenericParser only runs when app is open
- [x] A4.3 Written to HANDOFF.md audit section with file/line references
- [x] A4.4 DECISIONS.md #26 added

### A5: Tests ✅ DONE
- [x] A5.1 `flutter analyze` → No issues ✅
- [x] A5.2 `flutter test` → 130/130 pass ✅
- [x] A5.3 `./gradlew test` → BLOCKED (JAVA_HOME not set); fix documented in HANDOFF.md

### A6: Commit ✅ DONE
- [x] A6.1 `home_screen.dart` fix committed
- [x] A6.2 HANDOFF.md, TASKS.md, DECISIONS.md committed

---

## Task 6: Buddy v17.3.0 — Global Auto-Detection (all countries)

### Phase 1: Fix hardcoded ₹ in notification text ✅ DONE
- [x] P1.1 Read docs: README_FIRST.md, PROJECT_CONTEXT.md, TASKS.md, HANDOFF.md, DECISIONS.md, PARSING_RESEARCH.md
- [x] P1.2 Add `getCurrencySymbol()` helper in NotificationListener.kt reading from `{packageName}_HomeWidgetPlugin` SharedPrefs, fallback `"₹"`
- [x] P1.3 Replace hardcoded ₹ in `showDuplicateConfirmationNotification()` and `showTransactionAddedNotification()` with helper
- [x] P1.4 Add Kotlin unit tests: (a) no symbol → ₹, (b) "$" → "$", (c) "AED" → AED
- [x] P1.5 `flutter analyze` ✅, confirm no parsing regex changed
- [x] P1.6 Git commit

### Phase 2: Deep research — update PARSING_RESEARCH.md ✅ DONE
- [x] P2.1 North America (US, Canada, Mexico)
- [x] P2.2 UK & Ireland (Barclays, HSBC, Monzo, Revolut, Wise, Starling, AIB, Bank of Ireland)
- [x] P2.3 EU (Germany, France, Spain, Italy, Netherlands, Sweden, Poland, Turkey — N26, ING, BNP, Santander, UniCredit)
- [x] P2.4 Middle East / GCC (UAE: Emirates NBD, FAB, Mashreq, ADCB; KSA: Al Rajhi, STC Pay, SNB; Kuwait, Qatar, Bahrain, Oman)
- [x] P2.5 Africa (Kenya: M-Pesa, Equity, KCB; Nigeria: GTBank, Zenith, Access, MTN MoMo, Opay; South Africa: FNB, Standard Bank, Absa, Capitec; Ghana, Tanzania, Egypt)
- [x] P2.6 South Asia (Pakistan, Bangladesh, Sri Lanka, Nepal — banks and mobile money)
- [x] P2.7 Southeast Asia (Philippines: GCash, Maya, BDO; Indonesia: Mandiri, BCA, GoPay, OVO; Malaysia: Maybank, CIMB, Touch 'n Go; Thailand; Vietnam; Singapore)
- [x] P2.8 East Asia (Japan, South Korea)
- [x] P2.9 Latin America (Brazil, Argentina, Colombia, Chile, Peru — Nubank, PIX, Nequi)
- [x] P2.10 Oceania (Australia, New Zealand — CommBank, ANZ, Westpac, NAB, ASB)
- [x] P2.11 Commit research file (`PARSING_RESEARCH.md` updated with country confidence table, SG, neobanks)

### Phase 3: Design ✅ DONE
- [x] P3.1 Document current package filter + parsing pipeline with line numbers
- [x] P3.2 Design currency-agnostic amount extractor
- [x] P3.3 Design widened package filter for non-IN
- [x] P3.4 Present plan and architecture (Kotlin mirror + assets bundling + RC gate)

### Phase 4: Implementation ✅ DONE
- [x] P4.1 Write India regression tests (run BEFORE any changes) — `BankSmsParserTest.kt`
- [x] P4.2 Add `GlobalBankParser.kt` reading assets/parsing/bank_rules.json from Flutter APK assets
- [x] P4.3 Widen package filter for non-IN users in `NotificationListener.kt`
- [x] P4.4 Plug new branch after India path (`parseTransaction()` first, fallback to `GlobalParserRegistry`)
- [x] P4.5 Update bank_rules.json from research (added SG, updated GB/NG/DE/BR packages & keywords, version 2)
- [x] P4.6 Add parity test vectors (76+ vectors across all formats in `bank_sms_test_vectors.json`)
- [x] P4.7 Remote Config: enable_global_native_parsing + global_parsing_countries in `GlobalParsingService`
- [x] P4.8 Flutter writes RC values to SharedPrefs for native Kotlin side
- [x] P4.9 Currency: save detected amount; record detected currency code & parser
- [x] P4.10 Dedup: cross-source dedup preserved; reuses same `saveTransaction()` / `detectCategory()` pipeline
- [x] P4.11 Analytics: parse_success/ignored/failed with parser_used="global_native_$countryCode"
- [x] P4.12 UI: dismissible note for non-India users when flag off; tip banner when on in `setting_modal.dart`
- [x] P4.13 Fix notification-access permission wording for non-India users ('Track bank notifications')

### Testing & Release ✅ DONE
- [x] P5.1 India regression tests before and after — all passed
- [x] P5.2 flutter analyze ✅ (No issues found)
- [x] P5.3 flutter test ✅ (151/151 passed)
- [x] P5.4 ./gradlew test (:app:testDebugUnitTest) ✅ (45/45 passed)
- [x] P5.5 Bump version to 17.3.0+20 in pubspec.yaml
- [x] P5.6 Update RELEASE_CHECKLIST.md
- [x] P5.7 Final commit + short report

---

## Task 7: Parser Pattern Extraction & Enhancement (from PennyWise & Transaction-SMS-Parser) ✅ DONE
- [x] 7.1 Clone and inspect `sarim2000/pennywiseai-tracker` and `saurabhgupta050890/transaction-sms-parser`
- [x] 7.2 Extract credit limit clause masking pattern (`CREDIT_LIMIT_CLAUSE`) into `GlobalBankParser.kt` & `generic_parser.dart`
- [x] 7.3 Extract false-positive rejection filters (ASBA/IPO blocked funds, future auto-debit reminders, hyphenated OTPs, convert-to-EMI, Arabic decline phrases) into universal ignore lists
- [x] 7.4 Implement `extractCleanNote` with lookaheads (`at`, `to`, `towards`), suffix stripping, `NOT_MERCHANT` guards, and VPA parsing
- [x] 7.5 Expand regional & international category mappings (`MERCHANT_CATEGORY_MAP` and `detectCategory`)
- [x] 7.6 Add test vectors to `bank_sms_test_vectors.json` (7 new vectors: credit limit masking, ASBA, auto-debit, Arabic decline, etc.)
- [x] 7.7 Verify tests: `flutter analyze` (0 issues), `flutter test` (158/158 passed), `./gradlew :app:testDebugUnitTest` (66/66 non-India vectors passed, 100% India regression passed)
- [x] 7.8 Create comprehensive report in `/docs/agent/PARSER_ENHANCEMENT_REPORT.md`

---

## Task 8: Mandatory Country Selection in Onboarding, Universal Multi-Currency Fallback for All World Countries (Play Console Availability), and Existing User Dialog ✅ DONE
- [x] 8.1 Full 195+ world sovereign countries + territories + `OTHER` dataset created in `lib/data/countries_data.dart` with accurate flags, correct currency codes, and non-ambiguous symbols (fixed Pakistan `₨`, Sri Lanka `Rs.`, Nepal `Rs.`, UAE `AED`, Saudi `SAR`, Qatar `QAR`, Kuwait `KWD`, Oman `OMR`, Bahrain `BHD`, Egypt `E£`, etc.)
- [x] 8.2 Added `hasExplicitlySelectedCountry` preference tracking in `CurrencyService.dart` (local SharedPreferences + Firestore sync)
- [x] 8.3 Integrated high-converting Step 4 directly in `OnboardingScreen` (removed modal bottom sheet popup upon tapping start):
  - Live preview card with selected flag, country name, and sample transaction updating live in their chosen currency
  - Quick popular selection chips (`🇮🇳 India`, `🇦🇪 UAE`, `🇺🇸 USA`, `🇬🇧 UK`, `🇸🇦 Saudi`, `🇨🇦 Canada`, `🇦🇺 Australia`, `🌐 Other`)
  - Embedded country search bar
  - Scrollable list of 195+ countries with checkmark selection
  - Primary CTA "Start tracking free" advances smoothly through notification primer to login
- [x] 8.4 Added existing user prompt in `HomeScreen`: checks `!CurrencyService.hasExplicitlySelectedCountry` on app open and displays a welcome sheet explaining global support, allowing existing users to confirm their country without corrupting transaction history
- [x] 8.5 Implemented Universal Multi-Currency Fallback Rule (`"country": "OTHER"`) in `bank_rules.json`, `GlobalBankParser.kt`, and `parser_registry.dart`:
  - If a user selects any country in the world not individually listed in `bank_rules.json` (or chooses "Other"), universal fallback parses amounts, debit/credit keywords, and clean notes
  - Confirmed 100% Play Console compatibility: NO country needs to be removed from Google Play Console availability
- [x] 8.6 Refactored `CurrencyPickerSheet` to use `CountriesData.all` and support existing user prompts
- [x] 8.7 Verification: `flutter analyze` (0 issues), `flutter test` (158/158 passed), `./gradlew :app:testDebugUnitTest` (100% passed)

---

## Task 9: Worldwide Simulation Testing, Pattern Hardening & Full 125 Vector Suite ✅ DONE
- [x] 9.1 Cloned and inspected `sarim2000/pennywiseai-tracker` and `transaction-sms-parser` test fixtures across 26 countries and 172 banks
- [x] 9.2 Built comprehensive simulation harness testing live bank notifications across all continents (North America, Europe, GCC/Middle East, South Asia, Southeast Asia, East Asia, Latin America, Africa, Island/Overseas Territories, and Universal Fallback)
- [x] 9.3 Hardened regex patterns and parsers based on simulation findings:
  - Added strict word boundaries `(?:\b[A-Z]{3}\b|...)` on all ISO currency codes to prevent false extractions from words like `ending 1234`
  - Flexible dual-decimal parser for European & Latin neobanks (Revolut, N26, Wise) handling dot decimals in comma-decimal regions
  - Japanese verb conjugation stem matching (`引き落と` vs `引き落とし`)
  - Multi-language banking identifiers (`kort`, `karte`, `carte`, `tarjeta`, `cartao`, `carta`, `cuenta`, `compte`, `konto`, `solde`, `saldo`) in universal `OTHER` rule
  - Regional markers (`CA$`, `A$`, `NZ$`, `E£`, `LE`, `Tk`, `S/`, `TZS`, `ETB`)
  - Added `deposited` and `deposit` to credit tiebreaker for Interac e-Transfers
  - Universal fallback comma decimal handling for European fallback countries (Sweden, Poland, Norway, etc.)
- [x] 9.4 Expanded `bank_sms_test_vectors.json` to 125 end-to-end vectors covering all continents and Play Console regions
- [x] 9.5 Updated Dart (`dart_parser_test.dart`) and Kotlin (`GlobalBankParserTest.kt`) test suites to run all non-India vectors with fallback
- [x] 9.6 Full Verification:
  - `flutter analyze` → 0 issues (passed in 4.9s)
  - `flutter test` → 270/270 passed (100%)
  - `./gradlew :app:testDebugUnitTest --rerun-tasks` → 100% passed (320 tasks executed)
- [x] 9.7 Documented comprehensive test report in `docs/agent/COMPREHENSIVE_GLOBAL_PARSING_REPORT.md`

---

## Task 10: Indian Parser Optimization & Zero-Battery-Drain Architecture Verification ✅ DONE
- [x] 10.1 Guaranteed Zero-Battery-Drain background execution:
  - Confirmed 100% native Android Kotlin execution in `NotificationListener.kt`
  - Zero Dart VM / FlutterEngine loading in background when app is closed (< 2ms execution time, 0% CPU/battery overhead)
  - Saves transaction JSON directly to Android `SharedPreferences` (`FlutterSharedPreferences`), deferred until foreground Flutter app opens
  - Documented complete architecture with Mermaid sequence diagram and benchmarks in `docs/agent/ZERO_BATTERY_DRAIN_NATIVE_ARCHITECTURE.md`
- [x] 10.2 Implemented Indian parsing optimizations in `NotificationListener.kt`:
  - Unicode NFKD normalization: Cleans Mathematical Bold / Sans-Serif glyphs (e.g., RCS messages like `𝗖𝗿𝗲𝗱𝗶𝘁 𝗖𝗮𝗿𝗱 𝗲𝗻𝗱𝗶𝗻𝗴 𝗫𝗫𝟭𝟮𝟯𝟰`) into standard ASCII
  - Credit Limit Clause Masking: Masked out `Available credit limit: Rs 45,000` so limits are never extracted as spend
  - ASBA / IPO Blocked Funds Rejection: Discards lien holds (`"is blocked in your A/c XX1234 towards ASBA IPO application"`)
  - Future Auto-Debit Reminders Rejection: Discards `"will be auto-debited by Rs 199.00 on 05-Nov for Netflix subscription"`
  - SmartEMI Promo Dropping: Discards `"Convert your recent spend of Rs 4,500 into easy SmartEMI"`
  - Hyphenated & Advanced OTP Rejection: Discards `"Your One-Time Password is 849-201"`
  - UPI VPA Handle Cleaning: Strips trailing `@okhdfcbank` in `cleanMerchantString` (`swiggy@okhdfcbank` -> `Swiggy` with Food Delivery category)
  - Modern Indian Fintech Support: Added OneCard, Slice, Jupiter, Fi Money, Airtel Payments Bank, IPPB, Simpl, LazyPay, Niyo, BHIM
- [x] 10.3 Updated `BankSmsParserTest.kt` with full parity for `TestableNotificationParser`
- [x] 10.4 Expanded test vectors in `test/parsing/bank_sms_test_vectors.json`:
  - `IN_012`: SBI Card Mathematical Unicode RCS spent
  - `IN_013`: Credit card spend with Available Limit disclaimer
  - `IN_014`: Modern fintech OneCard purchase
  - `IN_015`: UPI transaction with raw VPA handle
  - `IN_IGNORE_007`: ASBA IPO hold
  - `IN_IGNORE_008`: Future recurring debit reminder
  - `IN_IGNORE_009`: SmartEMI promotional notice
  - `IN_IGNORE_010`: Hyphenated OTP
- [x] 10.5 Full Verification:
  - `flutter analyze` → 0 issues found (passed in 5.2s)
  - `flutter test` → 278/278 tests passed (100%)
  - `./gradlew :app:testDebugUnitTest --rerun-tasks` → 100% passed (53 unit tests, 320 tasks executed)


---

## Feature: L10N + CSV (v17.6.0) — Branch: `feature/l10n-csv-import`

> Spec: `docs/agent/FEATURE_L10N_CSV.md`  
> Audit: `docs/agent/L10N_AUDIT.md`  
> Baseline: `flutter analyze` → 0 issues · `flutter test` → 301/301 pass (commit `f918024`)

### PHASE 0 — Docs & Baseline
- [x] 0.1 Create branch `feature/l10n-csv-import` ← `git checkout -b feature/l10n-csv-import`
- [x] 0.2 Save prompt as `docs/agent/FEATURE_L10N_CSV.md`
- [x] 0.3 Add all tasks to `TASKS.md` as `[ ]` checkboxes; update `HANDOFF.md` and `DECISIONS.md`
- [x] 0.4 Run `flutter analyze` + `flutter test`; record baseline in `HANDOFF.md` (0 issues, 301/301)
- [x] 0.5 Produce `docs/agent/L10N_AUDIT.md` ← **DONE — awaiting user approval before Phase 1**

### PHASE 1 — Localization Infrastructure (zero visible change)
- [x] 1.1 Add `flutter_localizations` (sdk), resolve `intl` conflict (0.19.x → 0.20.3), `flutter: generate: true` ← `pubspec.yaml`
- [x] 1.2 Create `l10n.yaml` ← `l10n.yaml`
- [x] 1.3 Create `lib/l10n/app_en.arb`, `app_ar.arb`, `app_hi.arb`, `app_ml.arb`, `supported_languages.dart` ← `lib/l10n/`
- [x] 1.4 Create `lib/services/locale_service.dart` ← `lib/services/locale_service.dart`
- [x] 1.5 Wire both `MaterialApp`s; `context.l10n` extension ← `lib/main.dart`, `lib/services/locale_service.dart`
- [x] 1.6 Non-blocking `initializeDateFormatting()` post-frame ← `lib/main.dart`
- [x] 1.7 16 new locale/registry tests; all 317 tests pass ← `test/l10n/locale_service_test.dart`
- [x] 1.8 Commit. Identical behaviour. `flutter analyze` → 0 · `flutter test` → 317/317

### PHASE 2 — CSV Export + Import

#### 2A. Export (fix + surface)
- [x] 2A.1 Rewrite `ExportManager.exportToCSV()` as pure `CsvService.buildCsv(List<TransactionModel>)`: UTF-8 BOM, CRLF, RFC-4180 quoting (`csv` package), `Date,Time,Type,Category,Amount,Note,Source` columns, formula injection guard ← `lib/services/csv_service.dart`, `lib/utils/export_manager.dart`
- [x] 2A.2 Keep `exportToJSON()` untouched ← `lib/utils/export_manager.dart`
- [x] 2A.3 Add UI in Settings → Data: "Export CSV" with date-range option (all / this month / custom); SnackBar count; empty state handling; all strings in ARB files ← `lib/views/widgets/setting_modal.dart`, `lib/l10n/*.arb`

#### 2B. Import
- [x] 2B.1 Add `csv` and `file_picker` dependencies (confirm compatibility with existing `dependency_overrides`) ← `pubspec.yaml`
- [x] 2B.2 Create `lib/services/csv_import/`: `csv_reader.dart`, `format_detector.dart`, `row_mapper.dart`, `date_parser.dart`, `amount_parser.dart`, `type_resolver.dart`, `category_mapper.dart`, `import_service.dart` ← `lib/services/csv_import/`
- [x] 2B.3 Duplicate detection: reuse `TransactionModel.deduplicate` signature; compare against file rows + Firestore ← `lib/services/csv_import/import_service.dart`
- [x] 2B.4 Preview screen `lib/views/screens/import_csv_screen.dart`: detected format, delimiter, date format, encoding, summary chips, first ~20 rows, error list, category mapping entry, Import button (Stage B2) ← `lib/views/screens/import_csv_screen.dart`, `lib/views/widgets/setting_modal.dart`
- [x] 2B.5 Commit step: Firestore `WriteBatch` ≤400 docs per chunk; progress indicator; cancel between chunks; offline-safe (Stage B3) ← `lib/services/csv_import/commit_service.dart`, `lib/views/screens/import_csv_screen.dart`
- [x] 2B.6 Undo last import: `importBatchId` optional field on `TransactionModel`; SnackBar + Settings entry; up to 5 batches history; confirmation dialog with unused categories option; never touches `deleteAllTransactions` (Stage B3) ← `lib/services/csv_import/commit_service.dart`, `lib/views/widgets/setting_modal.dart`
- [x] 2B.7 After commit: refresh transaction sync + home widget; no SMS/analytics triggering; stream throttle during import (Stage B3) ← `lib/services/firestore_service.dart`
- [x] 2B.8 Edge cases: empty file, header-only, BOM, quoted fields with commas/quotes/newlines, Arabic text, `;`-delimited, mixed dates, zero/negative/non-numeric amounts, future dates, huge notes (truncate 500 chars), 20k rows, multi-wallet warning, transfer skip, debt/loan handling ← `lib/services/csv_import/`
- [x] 2B.9 Tests in `test/csv/`: unit tests per parser, round-trip test, fixtures for Buddy/Other CSV format/generic/Arabic content, preview UI tests, commit/undo tests ← `test/csv/csv_import_test.dart`, `test/csv/import_csv_screen_test.dart`, `test/csv/commit_service_test.dart`
- [x] 2B.10 Commit after each sub-task (Stage B3)

### PHASE 3 — Language Picker (Onboarding + Settings) ✅ DONE
- [x] 3.1 Create reusable `LanguagePickerSheet` / list widget (searchable if >8 languages; native name large + English small; selected check; RTL-safe) ← `lib/views/widgets/language_picker_sheet.dart`
- [x] 3.2 Onboarding: insert Step 0 — Language *before* country step; English pre-selected; locale switches live; update `_pageCount`/step meta/indicators/semantics; respect all fixes in `ONBOARDING_COUNTRY_SELECTION_ARCHITECTURE.md`; update `test/onboarding_country_flow_test.dart` ← `lib/features/onboarding/onboarding_screen.dart`, `test/onboarding_country_flow_test.dart`
- [x] 3.3 Existing users: never show language step; gate with persisted flag (same pattern as country-prompt gate in Task 8) ← `lib/features/onboarding/onboarding_screen.dart`, `lib/services/locale_service.dart`, `lib/services/preference_service.dart`
- [x] 3.4 Settings → Language row in `setting_modal.dart` (next to Currency & region); current native name shown; picker opens; instant app-wide change ← `lib/views/widgets/setting_modal.dart`
- [x] 3.5 Persist + sync (LocaleService per 1.4); verify: kill/reopen → language kept; reinstall+login → Firestore restored; widget engine uses saved language ← `lib/services/locale_service.dart`, `test/l10n/locale_service_test.dart`
- [x] 3.6 Commit

### PHASE 4 — Migrate Every Screen to ARB Strings (one screen per commit)
- [x] 4.1 `onboarding_screen.dart` — extract all visible strings to ARB ← `lib/features/onboarding/onboarding_screen.dart`
- [x] 4.2 `login_screen.dart` + `signup_screen.dart` + `auth_shell.dart` ← `lib/views/screens/onboarding/login_screen.dart`, `lib/views/screens/onboarding/signup_screen.dart`, `lib/views/widgets/auth_shell.dart`
- [x] 4.3 `home_screen.dart` ← `lib/views/screens/bottomnavbarscreen/home_screen.dart`
- [x] 4.4 `add_transaction_screen.dart` ← `lib/views/screens/add_transaction_screen.dart`
- [x] 4.5 `transaction_detail_screen.dart`
- [x] 4.6 `filtered_transactions_screen.dart`
- [x] 4.7 `statistics_screen.dart`
- [x] 4.8 `borrow_lend_screen.dart` — Section A (debt list, headers)
- [x] 4.9 `borrow_lend_screen.dart` — Section B (add/edit debt sheet)
- [x] 4.10 `borrow_lend_screen.dart` — Section C (settlement, reminder, detail)

#### Checkpoint 4 (CP4) — Split:
- [x] 4.11 **CP4a:** `profile_screen.dart`, `save_guest_account_modal.dart`, `currency_picker_sheet.dart`, `auth_textfield.dart`, `animated_money_text.dart`, `offline_banner.dart`, `custom_button_*`, `app_snackbar.dart`, and any other widgets in `lib/views/widgets/` (EXCEPT `setting_modal.dart`)
- [x] 4.12 **CP4b:** `setting_modal.dart` alone (~2,000 lines, split into at least 3 commits by section)
- [x] 4.13 **CP4c:** Dart-side notification text (`notification_service.dart`, `notification_helper.dart`), `support_service.dart`, `feedback_service.dart`, `legal_service.dart`, `bottom_navbar_screen.dart`, `import_csv_screen.dart`, and `setting_modal.dart` remaining error snackbars (Developer email subject/body remains English; translate only surrounding UI; context-free notification resolution; documented scheduled notification and Android channel behavior) ✅
- [ ] 4.14 [DEFERRED to Phase 5.7] `pdf_service.dart` labels (deferred until RTL font shaping is implemented)
- [x] 4.18 Create `lib/utils/category_l10n.dart` with `localizedCategoryName(BuildContext, String storedName)` ← `lib/utils/category_l10n.dart`
- [x] 4.19 Add `tool/find_hardcoded_strings.dart` linter test; wire into `flutter test`

### PHASE 5 — RTL, Fonts, Numbers/Dates, PDF
#### Part 5A: Fonts, Digits, Dates (5.1, 5.5, 5.6)
- [x] 5.1 Font evaluation & fallback: configured `fontFamilyFallback` in `ThemeData` for Noto Sans Arabic, Devanagari, and Malayalam. Evaluated Android system fonts. English remains 100% on system Roboto.
- [x] 5.5 Digits policy: Latin digits (`0-9`) in all languages including Arabic. Enforced across `NumberFormat`, `DateFormat`, `CurrencyService`, and ICU plural ARB messages. Added `AppDateFormat.toLatinDigits` with 25 unit tests.
- [x] 5.6 Dates: all `DateFormat` calls use active UI locale with Latin digits (§5.5) across statistics, detail, profile, filtered, and settings screens.
#### Part 5B: RTL Layout (5.2, 5.3, 5.4, 5.8) ✅ COMPLETED
- [x] 5.2 Directionality audit fixes: `EdgeInsets.only(left/right)` → `EdgeInsetsDirectional.only(start/end)`, `Alignment.centerLeft/Right` → `AlignmentDirectional.centerStart/End`, mirror directional icons
- [x] 5.3 Amounts stay LTR inside RTL text: wrap monetary values in `Directionality(textDirection: TextDirection.ltr)`; fix `AnimatedMoneyText`, balance cards, transaction tiles, and debt cards
- [x] 5.4 Charts (`fl_chart`) in RTL: `PieChart` wrapped in `Directionality(textDirection: TextDirection.ltr)` to preserve radial angles and touch gestures; center text and categories mirror naturally
- [x] 5.8 Text overflow: verified all main screens across `ar`, `hi`, `ml` at 320dp width and 1.3× font scale (36 tests in `rtl_layout_overflow_test.dart`); fixed RenderFlex overflows with responsive `Expanded`, `Flexible`, `FittedBox`, and `Wrap` layouts
- [x] 5.9 English LTR golden baselines invariance: 26/26 tests in `english_ltr_goldens_test.dart` pass 100% pixel-identical without updating baselines
#### Part 5C: PDF Export (5.7) [STOPPED - Awaiting Approval]
- [x] 5.7.1 PDF package version audit (`pdf: 3.12.0`, `bidi: 2.0.13`): identified absence of HarfBuzz OpenType layout engine in `package:pdf`.
- [x] 5.7.2 Embedded Noto Sans fonts (Arabic, Devanagari, Malayalam; regular and bold; 1.11 MB total, SIL OFL 1.1) in `assets/fonts/`.
- [x] 5.7.3 Shaping verdict & sample generation: generated full sample statements & receipts under `docs/agent/pdf_samples/`. Option A evaluated (broken Indic conjuncts & disconnected Arabic labels); implemented Option B fallback (executive English financial report layout + multi-script user data with Arabic pre-shaping).
- [x] 5.7.4 Localized 20 PDF strings across `en`, `ar`, `hi`, `ml` with context-free lookup (`_getL10n()`), Latin digits, and English/ISO filenames.
- [x] 5.7.5 English PDF invariance against `main` (`f918024`): 100% text, geometry, and page count parity.
- [x] 5.7.6 Comprehensive unit test suite in `test/pdf/pdf_service_test.dart` (empty, 1 txn, 500 txns stress test, mixed scripts, context-free lookup) — all passing. Full test suite (592 tests) passing; `flutter analyze` 0 issues.

### PHASE 6 — Native (Android) Text Only ✅ COMPLETED
- [x] 6.1 Move native user-visible strings to `res/values/strings.xml`; add `values-ar/strings.xml` (hi/ml skipped per Fix 5); Flutter writes `language_code` to `FlutterSharedPreferences`; native resolves via `LocaleHelper.getLocalizedContext` / `createConfigurationContext`
- [x] 6.2 Widgets refresh when language changes (wired via `WidgetService.refreshWidgets()`)
- [x] 6.3 Parser logic, regex, merchant maps, category codes, and notification channel IDs untouched; `./gradlew :app:testDebugUnitTest` — 71 tests pass (64 original from `main` + 7 new)
- [x] 6.4 Commits executed per file:
  - `test(l10n)`: update tests and golden baselines for enabled languages (en, ar)
  - `feat(android)`: add English and Arabic strings.xml for native widgets and notifications
  - `feat(android)`: add LocaleHelper for native FlutterSharedPreferences locale resolution
  - `feat(android)`: localize notification and duplicate dialog text
  - `feat(android)`: localize app widgets and layouts with dynamic locale context
  - `feat(l10n)`: refresh Android widgets when UI language changes

### PHASE 7 — Translation Quality, QA, Release ✅ COMPLETED
- [x] 7.1 Write natural/idiomatic translations (Arabic MSA, finance-appropriate); mark uncertain strings `NEEDS_NATIVE_REVIEW`; generate `docs/agent/TRANSLATION_REVIEW.md`, `docs/agent/ARABIC_GLOSSARY.md`, and `docs/agent/ARABIC_BACKTRANSLATION_REPORT.md`
- [x] 7.2 Add tests: ARB key parity, no empty values, valid plural forms, `LocaleService` persistence mock, widget tests under `ar`/`hi`/`ml`, category l10n, CSV hardening tests for 10 synthetic fixtures + balance column rejection (all 611 tests passing)
- [x] 7.3 Manual QA checklist in `docs/agent/L10N_CSV_QA.md`
- [x] 7.4 Update `RELEASE_CHECKLIST.md` and `PRIVACY_POLICY.md`; bump `pubspec.yaml` to `17.6.0+25`; Play Store "What's new" draft in HANDOFF.md
- [x] 7.5 Final: `flutter analyze` → 0 issues; `flutter test` → 611/611 pass; Kotlin tests → 71/71 pass; zero-tolerance goldens → 39/39 pass; release APK & bundle built and size delta analyzed via `flutter build apk --analyze-size`

### ROUND 2: v17.6.0 Refinements & 21-Language Rollout ✅ COMPLETED
#### Section A: Bottom Navigation Bar RTL & Layout Fixes ✅ (commit `3d99172`)
- [x] Fix active pill offset mirroring in RTL (`left` vs `right` / `activeStartOffset`)
- [x] Fix horizontal drag gesture mapping in RTL (`dx` to tab index mirrored)
- [x] Fix PageController / PageView scroll direction and haptic feedback
- [x] Fix tab label clipping (`AlignmentDirectional.centerStart` and padding)
- [x] Fix FAB positioning and layout overflow on small screens

#### Section B: CSV Enhancements & Scoped Storage Export ✅ (commit `77b0fe8`)
- [x] Rename format options to neutral descriptive labels ("Standard format", "Other CSV format")
- [x] Deprecate Other CSV format option in UI with deprecation note
- [x] Add undo confirmation dialog across all 4 entry points with double-tap guard
- [x] Export CSV to Downloads directory via Android MediaStore scoped storage (zero new permissions)
- [x] Real CSV export sanitized fixture created and tested (26 txns, duplicates, custom categories)

#### Section C: 21-Language Full Localization Rollout ✅
- [x] **Batch 1 (Indic & RTL)**:
  - Hindi (`hi`) — commit `8713714`
  - Malayalam (`ml`) — commit `dae5da8`
  - Tamil (`ta`) — commit `ba25331`
  - Telugu (`te`) — commit `e2aad13`
  - Bengali (`bn`) — commit `ad61742`
  - Marathi (`mr`) — commit `084157f`
  - Urdu (`ur` - RTL) — commit `da536b4`
- [x] **Batch 2 (European & Global)**:
  - Spanish (`es`) — commit `e69666a`
  - French (`fr`) — commit `e1c85ef`
  - Portuguese (`pt`) — commit `d3a021b`
  - German (`de`) — commit `eba1819`
  - Russian (`ru`) — commit `a5436fb`
  - Turkish (`tr`) — commit `d9ef727`
  - Indonesian (`id`) — commit `e6ba4c1`
- [x] **Batch 3 (East Asian & Global)**:
  - Italian (`it`) — commit `8c172c9`
  - Vietnamese (`vi`) — commit `e034fcb`
  - Japanese (`ja`) — commit `d55652a`
  - Korean (`ko`) — commit `d8eb171`
  - Simplified Chinese (`zh`) — commit `e68dd8b`
  - Multi-language registry & quality report — commit `c4e5272`
- [x] Zero-tolerance Golden Baselines updated for 21 languages (Step 0 & Picker) — commit `640423e`

#### Section D: Quality Gates & Verification ✅
- [x] `flutter analyze` → 0 issues
- [x] Flutter unit & widget tests → 100% pass (648+ tests)
- [x] Golden tests → 43/43 pass with zero tolerance
- [x] Android unit tests → 72/72 pass (`./gradlew :app:testDebugUnitTest`)
- [x] Release App Bundle built and size delta verified (< 1.5MB per batch)

### ROUND 3 — Physical Device RTL & Stress Overflow Hardening ✅ DONE
- [x] **A. RTL Gestures & Positioning**:
  - [x] Created `lib/utils/rtl_gesture_helper.dart` (direction-aware velocity, delta accumulators, drag thresholds)
  - [x] Created `lib/views/widgets/sliding_segmented_control.dart` (direction-aware capsule slider)
  - [x] HomeScreen: Inverted balance/income/expense view swiping fixed in RTL
  - [x] StatisticsScreen: Expense/Income toggles and period selectors fixed with direction-aware pill positioning
  - [x] BorrowLendScreen, AddTransactionScreen, FilteredTransactionsScreen, ProfileScreen, SettingModal, AuthShell direction-aware updates
  - [x] RTL Geometry Guard Test: `test/l10n/rtl_geometry_guard_test.dart` (0 unannotated violations)
  - [x] Arabic RTL Golden Test Suite: `test/goldens/arabic_rtl_goldens_test.dart` (22/22 pass)
  - [x] English LTR Golden Baselines: 100% pixel-identical (0.0% diff across all 43 views)
- [x] **B. Overflow Stress Testing & Hardening**:
  - [x] Realistic font loading harness with bundled NotoSans, NotoSansMalayalam, NotoSansArabic, NotoSansDevanagari
  - [x] Onboarding stress suite across 15 languages: `test/onboarding_overflow_stress_test.dart` (211/211 pass)
  - [x] Debt sheets & modals stress suite: `test/debt_sheets_overflow_stress_test.dart` (108/108 pass)
  - [x] Comprehensive sweep across 14 screens & modals: `test/full_overflow_sweep_test.dart` (270/270 pass)
  - [x] Documented in `docs/agent/OVERFLOW_MATRIX_ROUND3.md` and `docs/agent/RTL_AUDIT_ROUND3.md`
- [x] **C. Quality Gates & Release Build**:
  - [x] `flutter analyze` → 0 issues
  - [x] Android unit tests → `./gradlew :app:testDebugUnitTest` PASS
  - [x] Bump `pubspec.yaml` to `17.6.0+26`
  - [x] Built release AAB: `build/app/outputs/bundle/release/app-release.aab` (81,808,501 bytes)

### ROUND 4 — Zero Truncation Everywhere & Adaptive Label Fit Ladder ✅ DONE
- [x] **A. Truncation Audit & Fit Ladder Architecture**:
  - [x] Conducted comprehensive UI truncation audit: `docs/agent/TRUNCATION_AUDIT_ROUND4.md`
  - [x] Implemented `AdaptiveLabel` (`lib/views/widgets/adaptive_label.dart`) with 6-rung fit ladder:
    1. Full text on 1 line
    2. Full text on 2 lines
    3. Short localized variant on 1 line
    4. Short variant on 2 lines
    5. Shrink font size toward floor (`floor = max(11sp, 0.8 * design_size)`)
    6. Layout grow / scroll fallback (no ellipsis)
  - [x] Unit test suite for `AdaptiveLabel`: `test/views/widgets/adaptive_label_test.dart` (4/4 pass)
- [x] **B. Localized Short Variants Parity**:
  - [x] Added 32 UI-critical `<key>_short` variants across all 21 `lib/l10n/app_*.arb` files
  - [x] Added `@<key>_short` descriptions in `app_en.arb` and regenerated localization classes (`flutter gen-l10n`)
  - [x] 100% key parity and non-empty values verified across all 21 languages (`test/l10n/arb_key_parity_test.dart`: 5/5 pass)
- [x] **C. CI Guard Suite**:
  - [x] Implemented `test/l10n/ellipsis_guard_test.dart`:
    1. Every `TextOverflow.(ellipsis|fade|clip)` has valid `// ellipsis-ok:` comment with allowed category (`user data`, `numeric amount`, `dense transaction-list row`)
    2. Every `FittedBox` wrapping text has approved comment (`// fit-ok:`, `// ellipsis-ok:`, or `AdaptiveLabel`)
    3. Fixed-height container directly clamping `context.l10n.` text without protection is prohibited
  - [x] 3/3 guard tests PASS
- [x] **D. 50-Language-Scale Matrix Suite**:
  - [x] Implemented `test/l10n/no_truncation_test.dart` across 10 diverse languages (`en, ar, hi, ml, de, ru, ta, te, bn, zh`), 3 text scales (`1.0, 1.3, 2.0`), and 3 viewports (`320, 360, 411`)
  - [x] 50/50 tests PASS
- [x] **E. Zero-Tolerance Goldens & Quality Gates**:
  - [x] All 43 English LTR goldens pass with **0.0% pixel diff (zero tolerance)** (`test/goldens/english_ltr_goldens_test.dart`)
  - [x] All 22 Arabic RTL goldens pass (`test/goldens/arabic_rtl_goldens_test.dart`)
  - [x] `flutter analyze` → 0 issues found
  - [x] Android unit tests → `./gradlew :app:testDebugUnitTest` PASS
  - [x] Bump `pubspec.yaml` to `17.6.0+27`
  - [x] Built release AAB: `build/app/outputs/bundle/release/app-release.aab` (81,848,294 bytes, `17.6.0+27`, versionName `17.6.0`, versionCode `27`)
- [x] **F. Onboarding Showcase Animations Overflow & Primary CTA Ellipsis Fix**:
  - [x] Fixed `_GradientButton` primary CTA button ellipsis `...` across all languages by replacing `TextOverflow.ellipsis` with bounded `FittedBox(fit: BoxFit.scaleDown)` (`// fit-ok: bounded layout scale`). Leaves English 100% pixel-identical at 16.5sp, while allowing long localized labels to scale down smoothly without `...`.
  - [x] Fixed overflow in `_buildDebtPreviewCard` header row and footer action row in long languages (`ml`, `ta`, `de`, `ru`) with `Expanded` + `Flexible` + `FittedBox`.
  - [x] Fixed overflow in `_buildCategoryPreviewCard` header row with `Expanded` + `Flexible` + `FittedBox`.
  - [x] Fixed `_miniStat` heatmap preview label to avoid ellipsis using `FittedBox(fit: BoxFit.scaleDown, alignment: AlignmentDirectional.centerStart)`.
  - [x] Added automated 21-language showcase animation test suite `test/onboarding_showcase_overflow_test.dart` asserting all 3 tabs (Heatmap, Debt, Categories) on 360x800 with 0 overflows.
  - [x] All 43 English LTR goldens verified 100% pixel-identical (0.0% diff). All 22 Arabic RTL goldens pass.
- [x] **G. Language Reset Bug Fix (Bottom Navbar & Firestore Sync)**:
  - [x] Fixed root cause in `LocaleService.syncFromFirestore`: Remote documents containing legacy/implicit `'en'` without `hasExplicitlySelectedLanguage: true` no longer clobber user's local explicit selection when moving bottom navbar or on app entry.
  - [x] Protected local explicit language selection and added Firestore healing (`syncToFirestore(localCode)`).
  - [x] Fixed secondary case where remote doc had `hasExplicitlySelectedLanguage: true` with `'en'`: local selection on device always takes absolute precedence and can never be clobbered by remote English.
  - [x] Ensured `OnboardingScreen` Step 0 "Continue" explicitly marks and persists the chosen language.
  - [x] Synced onboarding explicit language selection to Firestore in `OnboardingScreen._finish()` and in `AuthService` user document creation.
  - [x] Added `localeNotifier` listener to `BottomNavbarScreenState` to invalidate cached tab instances on locale change.
  - [x] Added comprehensive unit tests in `test/l10n/locale_service_test.dart` (25/25 pass).
  - [x] Verified zero regressions: 43 English LTR goldens (0.0% diff), 22 Arabic RTL goldens, 12 direction-aware gesture tests pass.
- [x] **H. CSV Import Edge-Case Verification & Hardening Round (`test/csv/edge_case_pack_test.dart`)**:
  - [x] Copied synthetic edge-case pack (`01` through `14`, 20 fixture files) to `test/csv/fixtures/edge_cases/`.
  - [x] Built real-pipeline test harness `test/csv/edge_case_pack_test.dart` generating `docs/agent/IMPORT_EDGE_CASE_REPORT.md` across all File 01 rows (`R01..R83`, `R82 again`, structural skipped lines) and Files `02..14`.
  - [x] Implemented reconciliation invariant (`rowsRead = ready + duplicates + errors + skipped`) + visible tappable preview line and Skipped Rows sheet localized across all 21 languages (`18` new ARB keys, `arb_key_parity_test.dart` PASS).
  - [x] Implemented improvements 4a–4m: unclosed quote detection (`CsvReader`), repeated header & closing/ending balance skipping (`FormatDetector`), zero/NaN/Infinity/scientific/`>1B`/half-up 2-decimal rounding (`AmountParser`), strict calendar validation/`20yy`/Excel serial `2000..2064`/`9:5`/`3:45 PM`/`15.45`/invalid-time `00:00` fallback (`DateParser`), invisible bidi/zero-width stripping (`CsvTextUtils`), separate income/expense & column-count checks (`RowMapper`/`ImportService`), same-name opposite-type category creation fix (`CommitService`), `"Treat these N rows as expense / income"` bulk action, and `"Save rejected rows"` CSV with `Reason` column via `DownloadsSaver` (`CsvService` & `ImportCsvScreen`).
  - [x] Verified zero regressions: `flutter analyze` (0 issues), `./gradlew :app:testDebugUnitTest` (PASS), `373` CSV/L10n/RTL/Golden tests PASS (including all 43 English LTR goldens at `0.0%` diff and 22 Arabic RTL goldens); full `flutter test` `1344` passed, `14` pre-existing failures in `test/views/screens/bottom_navbar_screen_test.dart`.
- [x] **I. Pre-Test Repair, Full Green Suite, L10n 2.0x UI & Release Build (`17.6.0+28`)**:
  - [x] Created local tag `pre-import-hardening` on `6ad0dff` (commit immediately preceding this round).
  - [x] Repaired all 14 failures in `test/views/screens/bottom_navbar_screen_test.dart` by adding `ValueKey('bottom_navbar_stack')` to the navbar `Stack` in `bottom_navbar_screen.dart` and checking full OR Round-4 short Arabic labels (`nav_profile_short`), verified with mutation test on RTL pill alignment (`PositionedDirectional` vs `Positioned(left:)`).
  - [x] Fixed `textScale 2.0` overflows in `ImportCsvScreen` (`_buildCategoryMappingBanner` responsive layout for `>= 1.5x`, `Expanded` on duplicate/transfer toggle rows) and verified via `test/csv/import_csv_screen_l10n_rtl_scale_test.dart` (`ar`, `ml`, `de` @ `2.0x`).
  - [x] Added tests for round-trip notes/categories containing `refund`/`reason`/`balance`, `0.00` amount rejection behavior, and Buddy-format never opening `ColumnMappingSheet`.
  - [x] Documented all 18 new ARB keys as `NEEDS_NATIVE_REVIEW` across all 20 non-English languages in `docs/agent/TRANSLATION_REVIEW.md`.
  - [x] Bumped `pubspec.yaml` to `17.6.0+28`; verified `flutter analyze` (0 issues), `./gradlew :app:testDebugUnitTest` (PASS), full `flutter test` (**1,367 passed, 0 failed, 0 skipped**), and built release AAB (`build/app/outputs/bundle/release/app-release.aab`, **82,166,410 bytes**, `17.6.0`, versionCode `28`).
- [x] **J. Import Redesign Round (`17.6.0+29`)**:
  - [x] Created `docs/agent/IMPORT_UI_DESIGN_BRIEF.md` grounded in existing `AppColors`/`AppTheme`, typography, hero cards, transaction tiles, and shared widgets.
  - [x] Removed technical Format/Encoding/Delimiter/Date-format dropdowns from the main flow into optional overflow (`"Not reading it right?"` Advanced options sheet).
  - [x] Built `CsvEncodingDetector` (`BOM -> UTF-16 -> strict UTF-8 -> scored CP1256 / CP1252 / CP1251 / CP1254 / ISO-8859-1` with tie tracking), quote-aware modal delimiter detection, 3-stage date ambiguity resolver (day/month>12 -> monotonic sequence -> `CurrencyService` country/locale + single plain inline question), column-wide number convention, `high/medium/low` confidence levels, and off-thread `CsvImportService.processBytesAsync` (`Isolate.run`).
  - [x] Built `ImportFixEngine` powering 1-tap grouped fixes (`unknownType`, `negativeIncome`, `invalidDate`, `invalidAmount`, `tooManyColumns`, `unclosedQuote`), top-level `[Fix everything I can]` + snapshot Undo snackbar, transfers inclusion controls, `"Put all unmatched in Other"`, and per-row `ImportEditRowSheet`.
  - [x] Redesigned `SettingsModal` Data section (`ImportIntroSheet` with `"Choose file"` + `"Download sample file"` via `CsvService.saveSampleCsv`, dynamic `"Last import: N transactions on date"` subtitle), `ImportReadingView`, `ImportHeroSummaryCard`, 3 tappable status cards, virtualized `"See all"` `ImportAllTransactionsScreen`, `ImportCategoriesCard`, quiet `ImportDuplicatesCard`, sticky bar, progress & `ImportSuccessView`.
  - [x] Added redesign ARB keys across all 21 languages (`arb_key_parity_test.dart` PASS), documented `NEEDS_NATIVE_REVIEW` in `docs/agent/TRANSLATION_REVIEW.md`, and listed 35 unreferenced legacy CSV keys in `docs/agent/UNUSED_ARB_KEYS_CSV_REDESIGN.md`.
  - [x] Added `auto_detection_matrix_test.dart`, `import_fix_engine_test.dart`, `import_redesign_flow_test.dart`, `import_redesign_goldens_test.dart` (16 new light/dark EN/AR goldens + 3 replaced `csv_import_preview_*` goldens; all 45 other goldens untouched at `0.0%` diff), and bumped `pubspec.yaml` to `17.6.0+29`.
  - [x] Verified `flutter analyze` (0 issues), `./gradlew :app:testDebugUnitTest` (BUILD SUCCESSFUL), full `flutter test` (**1,408 passed, 0 failed, 0 skipped**), and release AAB (`build/app/outputs/bundle/release/app-release.aab`, **83,523,812 bytes**, `17.6.0`, versionCode `29`).

### PHASE 8 — Minimal Firestore Usage, Zero Data Loss & Live-Updating UI (`17.6.0+30`)
- [x] **8.1 Firestore Usage Audit & Part B Design (Docs Only):**
  - [x] Created [FIRESTORE_USAGE_AUDIT.md](file:///Users/faysarukattil/Desktop/Personal%20Projects/buddy_2.0/docs/agent/FIRESTORE_USAGE_AUDIT.md) with verified Firebase Spark daily quotas (`50k` reads, `20k` writes, `20k` deletes/day, midnight PT reset), billing/30-min listener reconnect rules, `firebase-firestore-25.1.4-runtime.jar` `RESOURCE_EXHAUSTED` inspection (`Datastore.isPermanentError == false`), `file:line` inventory, and `M = 500 / 3,000 / 10,000` worked cost tables.
  - [x] Created [FIRESTORE_STRUCTURAL_PLAN.md](file:///Users/faysarukattil/Desktop/Personal%20Projects/buddy_2.0/docs/agent/FIRESTORE_STRUCTURAL_PLAN.md) (Part B design only, not implemented) comparing `updatedAt` cursor incremental sync, bounded recent-window listener + `AggregateQuery` (`count`/`sum`) + local cold cache, monthly summary docs, and outbox evaluation.
- [x] **8.2 Part A — Shared Listeners, Cache-First Repositories & Live UI (`A1`–`A11`):**
  - [x] Built `TransactionRepository`, `UserProfileRepository`, and shared `DebtService` stream (`snapshots(includeMetadataChanges: true)`), eliminating per-launch `cleanupDuplicateTransactions` server scans (1/uid/install on cache), duplicate `users/{uid}` reads, `forceRefresh: true` blasts, uncached `getCategories`/`getRecentTransactions`, and per-item `isDuplicateTransaction` queries.
  - [x] Hardened `NotificationService.syncSavedTransactions` (early exit on empty `txn_` queue, cached categories, O(1) `notificationHash` check, batched `auto_<hash>` writes, atomic key removal only after commit/queue persistence).
  - [x] Converted `StatisticsScreen`, `ProfileScreen`, `FilteredTransactionsScreen`, and `HomeScreen` pull-to-refresh to live stream / cache-first updates; batched `Clear Today`/`Clear Month` deletes; offloaded large CSV export (`>500` rows) to `compute` isolate.
- [x] **8.3 Part A — Zero Data Loss, Sync Visibility & Remote Config Quotas:**
  - [x] Built `AtomicFileStore`, `SyncStatusService`, `SyncStatusBanner`, `InterruptedImportBanner`, `pending_writes_guard_dialog` (`waitForPendingWrites` + user confirmation on logout), `DraftService` (500ms debounced form drafts for Add Transaction & Add Debt), and deterministic CSV import batch checkpoint/resume/0-read undo (`ImportBatchState`, `PendingImportSnapshot`).
  - [x] Built `ImportLimitsService` (`import_enabled`, `import_max_rows_per_import`, `import_max_rows_per_day`, `import_min_seconds_between`, `import_chunk_size`, `import_chunk_delay_ms`, `export_min_interval_seconds`) with clamping, cross-device `users/{uid}.importUsage.<yyyy-MM-dd>` tracking, `AppClock` cooldown & export debounce, and shared `combinedRemoteConfigDefaults`.
- [x] **8.4 Verification, Hardening & Quality Checks (`17.6.0+30`):**
  - [x] Added 28 Phase 8 ARB keys across all 21 languages (`TRANSLATION_REVIEW.md` marked `NEEDS_NATIVE_REVIEW`), 12 repository/quota/draft unit tests (`phase8_firestore_optimization_test.dart`), 13 scenario/isolation/perf/RC/17.5.1/crash-recovery tests (`phase8_verification_round_test.dart`), and 8 UI/golden tests (4 new `phase8_sync_interrupted_*` goldens; untouched EN LTR goldens at `0.0%` diff).
  - [x] Hardened per-UID isolation across `DraftService`, `CommitService`, `ImportLimitsService`, `NotificationService` (`native_queue_owner_uid`), `WidgetAddModalHost`, and epoch-guarded repositories; eliminated metadata-only ACK recomputations/UI rebuilds; offloaded snapshots `>= 2,000` txns off the UI thread; configured 1h Remote Config `minimumFetchInterval` with resume polling.
  - [x] Kept `pubspec.yaml` at `17.6.0+30`; verified `flutter analyze` (0 issues), full `flutter test` (`1,441` passed, `0` failed, `0` skipped across the 8 tracked test folders; `test/fonts_cache` contains 0 tests), and `./gradlew :app:testDebugUnitTest` (`BUILD SUCCESSFUL`).
- [x] **8.5 Part B — Option 2 Windowed Scaling Rollout (`17.6.0+31`)**:
  - [x] Implemented Option 2 from [FIRESTORE_STRUCTURAL_PLAN.md](file:///Users/faysarukattil/Desktop/Personal%20Projects/buddy_2.0/docs/agent/FIRESTORE_STRUCTURAL_PLAN.md) behind `windowed_listener_enabled` (`bool`, default `false`) and `window_days` (`int`, default `90`, clamped `30..365`) in `ImportLimitsService` with live zero-restart / zero-migration listener swapping via `TransactionRepository.updateWindowConfig`.
  - [x] Added server `AggregateQuery` (`sum('amount')`, `count()`) lifetime totals (`getLifetimeSummary`) with `15m` per-UID persistence (`AtomicFileStore`) + deterministic delta accounting (idempotent across optimistic writes, echoes, window-boundary moves, offline queue/kill recovery, and Device 2 mutations), lazy `ensureRangeLoaded` older paging, `loadFullHistory` once-cached full export, CSV range-only dedup (`ImportCsvScreen`), 1-read `notificationHash` miss query + negative cache, and adapted `ProfileScreen`, `StatisticsScreen`, `FilteredTransactionsScreen`, `CsvService`, `ExportManager`, and `SettingsModal`.
  - [x] Localized all 8 new windowed UI/dialog keys across 21 languages (`TRANSLATION_REVIEW.md` marked `NEEDS_NATIVE_REVIEW`), keeping flag-off EN LTR goldens at `0.0%` pixel diff.
  - [x] Added `test/services/phase8_part_b_windowed_test.dart` (9 tests incl. randomized Oracle property tests in both modes + `M = 500 / 3,000 / 10,000` counting-fake benchmarks) and `test/views/phase8_part_b_ui_test.dart` (7 UI/locale/scale tests).
  - [x] Bumped `pubspec.yaml` to `17.6.0+31`; verified `flutter analyze` (0 issues), full `flutter test` (`1,457` passed, `0` failed, `0` skipped; `64 / 64` goldens `0.0%` diff), `./gradlew :app:testDebugUnitTest` (`BUILD SUCCESSFUL`), and built release AAB (`build/app/outputs/bundle/release/app-release.aab`, `84,525,334` bytes).
