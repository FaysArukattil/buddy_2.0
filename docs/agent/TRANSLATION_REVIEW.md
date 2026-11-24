# Buddy — Translation Review & Localization Quality Document

**Last updated:** 2026-11-23  
**Branch:** `feature/l10n-csv-import`  
**Current Phase:** Phase 4 (Screen-by-Screen ARB Migration)  
**Supported Locales:**
- **English (`en`)**: Default base locale. English literals are 100% identical character-for-character to legacy v17.5.1.
- **Arabic (`ar`)**: Modern Standard Arabic with RTL layout consideration.
- **Hindi (`hi`)**: Natural conversational Hindi financial terminology.
- **Malayalam (`ml`)**: Natural South Indian Malayalam financial terminology.

---

## 1. Localization Philosophy & Golden Rules

1. **Zero English Rewording:**
   Every English string in `lib/l10n/app_en.arb` is copied character-for-character from the original source files. No styling, punctuation, or wording changes.
2. **Canonical Data Independence:**
   Database storage (Firestore, models, SharedPreferences, CSV exports, SMS parsers, analytics) operates strictly on canonical English keys (`'expense'`, `'income'`, `'Food & Dining'`, `'Groceries'`, `'Salary'`, etc.). Localization happens purely at the UI display layer via helpers like `localizedCategoryName()` and `localizedTransactionType()`.
3. **Number & Currency Preservation in Phase 4:**
   All numerical formatting, decimal handling, and currency symbols (`₹`, `$`, `AED`, etc.) remain in standard Latin numerals in Phase 4. Phase 5 handles locale digits and number shaping.
4. **ARB Key Parity:**
   Every key defined in `app_en.arb` must exist with a valid, non-empty translation in `app_ar.arb`, `app_hi.arb`, and `app_ml.arb`, enforced by `test/l10n/arb_key_parity_test.dart`.

---

## 2. Checkpoint Review Status

| Checkpoint | Scope | Screens / Files | Status | Verification |
|---|---|---|---|---|
| **CP1** | Onboarding, Auth, Home, Add Txn | `onboarding_screen.dart`, `login_screen.dart`, `signup_screen.dart`, `auth_shell.dart`, `home_screen.dart`, `add_transaction_screen.dart` | ✅ **DONE & COMMITTED** | 412/412 tests green, 0 analyzer issues |
| **CP2** | Details, Filtered, Statistics | `transaction_detail_screen.dart`, `filtered_transactions_screen.dart`, `statistics_screen.dart` | ✅ **DONE & COMMITTED** | 431/431 tests green, 0 analyzer issues |
| **CP3** | Debt & Borrow/Lend | `borrow_lend_screen.dart` | ✅ **DONE & COMMITTED** | 435/435 tests green, 0 analyzer issues |
| **CP4** | Profile, Settings, Widgets, Services | `profile_screen.dart`, `setting_modal.dart`, `lib/views/widgets/`, `app_snackbar.dart`, `pdf_service.dart`, support | ✅ **DONE & COMMITTED** | 450/450 tests green, 0 analyzer issues |
| **Phase 5** | RTL, Fonts, Digits, PDF | `ThemeData`, `AppDateFormat`, RTL layout audit, `PdfService` (Option B) | ✅ **DONE & COMMITTED** | 592/592 tests green, 39 goldens |
| **Phase 6** | Native Android Text & Widgets | `strings.xml`, `values-ar/strings.xml`, `LocaleHelper.kt`, widgets, notifications | ✅ **DONE & COMMITTED** | 71/71 Kotlin tests, 0 XML strings |
| **Phase 7** | Quality, QA, Release | QA checklist, plural validation, `pubspec.yaml` bump to 17.6.0+25, release notes | ✅ **DONE & COMMITTED** | 596/596 Flutter tests, release prep |

---

## 3. Core Terminology Alignment

| Concept / Field | English (`en`) | Arabic (`ar`) | Hindi (`hi`) | Malayalam (`ml`) |
|---|---|---|---|---|
| **Balance** | Balance | الرصيد | बैलेंस | ബാക്കി തുക |
| **Income** | Income | دخل / الدخل | आय | വരുമാനം |
| **Expense** | Expense | مصروف / المصاريف | व्यय / खर्च | ചെലവ് |
| **New Transaction** | New Transaction | معاملة جديدة | नया लेनदेन | പുതിയ ഇടപാട് |
| **Edit Transaction** | Edit Transaction | تعديل المعاملة | लेनदेन संपादित करें | ഇടപാട് എഡിറ്റ് ചെയ്യുക |
| **Save Expense** | Save Expense | حفظ المصروف | खर्च सहेजें | ചെലവ് സംരക്ഷിക്കുക |
| **Save Income** | Save Income | حفظ الدخل | आय सहेजें | വരുമാനം സംരക്ഷിക്കുക |
| **Category** | Category | الفئة | श्रेणी | വിഭാഗം |
| **Date** | Date | التاريخ | तारीख | തീയതി |
| **Today** | Today | اليوم | आज | ഇന്ന് |
| **Yesterday** | Yesterday | أمس | कल | ഇന്നലെ |
| **Delete** | Delete | حذف | हटाएं | ഇല്ലാതാക്കുക |
| **Cancel** | Cancel | إلغاء | रद्द करें | റദ്ദാക്കുക |
| **Done** | Done | تم | हो गया | ചെയ്തു |
| **Continue** | Continue | متابعة | जारी रखें | തുടരുക |

---

## 4. Default Categories Translation Verification

| Canonical Name (in DB) | English (`en`) | Arabic (`ar`) | Hindi (`hi`) | Malayalam (`ml`) |
|---|---|---|---|---|
| `Food & Dining` | Food & Dining | طعام ومطاعم | भोजन और भोजन | ഭക്ഷണവും ഡൈനിംഗും |
| `Groceries` | Groceries | بقالة | किराना | പലചരക്ക് |
| `Transport` | Transport | نقل ومواصلات | परिवहन | ഗതാഗതം |
| `Fuel` | Fuel | وقود | ईंधन | ഇന്ധനം |
| `Gym & Fitness` | Gym & Fitness | لياقة بدنية | जिम और फिटनेस | ജിമ്മും ഫിറ്റ്നസും |
| `Medical` | Medical | رعاية صحية | चिकित्सा | മെഡിക്കൽ |
| `Education` | Education | تعليم | शिक्षा | വിദ്യാഭ്യാസം |
| `Rent` | Rent | إيجار | किराया | വാടക |
| `Bills & Utilities` | Bills & Utilities | فواتير وخدمات | बिल और उपयोगिताएं | ബില്ലുകളും യൂട്ടിലിറ്റികളും |
| `Recharge` | Recharge | شحن رصيد | रिचार्ज | റീചാർജ്ജ് |
| `Coffee` | Coffee | قهوة | कॉफ़ी | കോഫി |
| `Travel` | Travel | سفر | यात्रा | യാത്ര |
| `Party` | Party | حفلات | पार्टी | പാർട്ടി |
| `Gifts & Charity` | Gifts & Charity | هدايا وتبرعات | उपहार और दान | സമ്മാനങ്ങളും ജീവകാരുണ്യവും |
| `Subscriptions` | Subscriptions | اشتراكات | सदस्यता | സബ്‌സ്‌ക്രിപ്‌ഷനുകൾ |
| `Local Food` | Local Food | مأكولات محلية | स्थानीय भोजन | നാടൻ ഭക്ഷണം |
| `WiFi` | WiFi | واي فاي | वाई-फ़ाई | വൈഫൈ |
| `Lending` | Lending | إقراض | उधार देना | വായ്പ നൽകൽ |
| `Other` | Other | أخرى | अन्य | മറ്റുള്ളവ |
| `Salary` | Salary | راتب | वेतन | ശമ്പളം |
| `Freelance` | Freelance | عمل حر | फ्रीलांस | ഫ്രീലാൻസ് |
| `Business` | Business | أعمال | व्यापार | ബിസിനസ്സ് |
| `Investment` | Investment | استثمار | निवेश | നിക്ഷേപം |
| `Interest` | Interest | فائدة | ब्याज | പലിശ |
| `Refund` | Refund | استرداد | धनवापसी | റീഫണ്ട് |
| `Gift` | Gift | هدية | उपहार | സമ്മാനം |
| `Cashback` | Cashback | استرداد نقدي | कैशबैक | ക്യാഷ്ബാക്ക് |
| `Rental Income` | Rental Income | دخل إيجار | किराए से आय | വാടക വരുമാനം |
| `Borrowing` | Borrowing | اقتراض | उधार लेना | വായ്പ വാങ്ങൽ |
| *Brand Presets* (`Swiggy`, `Uber`, etc.) | *Brand name* | *Brand name* | *Brand name* | *Brand name* |

---

## 5. Parity & Hardcoded String Detection Verification

- **ARB Key Parity:** Maintained by `test/l10n/arb_key_parity_test.dart`.
- **Hardcoded String Detector:** Maintained by `test/l10n/hardcoded_string_detector_test.dart` with explicit allowlist for pending screens in CP2–CP4.

---

## 6. Non-English CSV Import Aliases (For Native Review)

The following multilingual synonyms are mapped in `CategoryMapper` (`lib/services/csv_import/category_mapper.dart`) to assist users importing CSV data from non-English apps and banking exports. All aliases strictly map to real canonical defaults on `main`, respecting transaction type (`expense` vs `income`).

### Arabic (`ar`) Aliases
| Arabic Term | Mapped Canonical Target | Type | Meaning / Context |
|---|---|---|---|
| `طعام` | `Food & Dining` | Expense | Food / Dining |
| `مطعم` | `Food & Dining` | Expense | Restaurant |
| `بقالة` | `Groceries` | Expense | Grocery store |
| `مواصلات` | `Transport` | Expense | Public transportation / Transit |
| `وقود` | `Fuel` | Expense | Fuel / Petrol |
| `فاتورة` | `Bills & Utilities` | Expense | Bill / Invoice |
| `كهرباء` | `Bills & Utilities` | Expense | Electricity |
| `إيجار` | `Rent` | Expense | Rent |
| `صحة` | `Medical` | Expense | Health |
| `علاج` | `Medical` | Expense | Medical treatment |
| `رياضة` | `Gym & Fitness` | Expense | Sports / Fitness |
| `سفر` | `Travel` | Expense | Travel |
| `تعليم` | `Education` | Expense | Education |
| `راتب` | `Salary` | Income | Salary |
| `سلفة` | `Borrowing` | Income | Advance / Loan received |
| `قرض` | `Borrowing` | Income | Loan received |
| `تحويل` | `Transfer` | Special | Internal transfer (skipped from expense/income) |

### Hindi (`hi`) Aliases
| Hindi Term | Mapped Canonical Target | Type | Meaning / Context |
|---|---|---|---|
| `भोजन` | `Food & Dining` | Expense | Food / Dining |
| `किराना` | `Groceries` | Expense | Groceries / Kirana store |
| `परिवहन` | `Transport` | Expense | Transport / Commute |
| `बिल` | `Bills & Utilities` | Expense | Utility Bill |
| `किराया` | `Rent` | Expense | Rent |
| `दवा` | `Medical` | Expense | Medicine / Pharmacy |
| `यात्रा` | `Travel` | Expense | Travel / Trip |
| `शिक्षा` | `Education` | Expense | Education / Tuition |
| `वेतन` | `Salary` | Income | Salary / Wages |
| `अंतरण` | `Transfer` | Special | Internal transfer (skipped from expense/income) |

### Malayalam (`ml`) Aliases
| Malayalam Term | Mapped Canonical Target | Type | Meaning / Context |
|---|---|---|---|
| `ഭക്ഷണം` | `Food & Dining` | Expense | Food / Dining |
| `പലചരക്ക്` | `Groceries` | Expense | Groceries / Provisions |
| `യാത്ര` | `Transport` | Expense | Travel / Commute |
| `വാടക` | `Rent` | Expense | Rent |
| `ചികിത്സ` | `Medical` | Expense | Medical treatment |
| `ശമ്പളം` | `Salary` | Income | Salary / Wages |

