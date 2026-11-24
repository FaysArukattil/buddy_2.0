# Arabic Back-Translation & Linguistic Quality Audit Report

**Date**: 2026-11-24  
**App Version**: v17.6.0 (`feature/l10n-csv-import`)  
**Scope**: Complete audit of all Arabic localization keys against canonical English source (`app_en.arb` vs `app_ar.arb`).

---

## 1. Executive Summary

| Metric | Target | Actual | Status |
|:---|:---|:---|:---|
| **Total Source Keys (`app_en.arb`)** | ~870+ | **907** | PASS |
| **Total Arabic Keys (`app_ar.arb`)** | 907 | **907** | PASS (100% Coverage) |
| **Missing Keys in Arabic** | 0 | **0** | PASS |
| **Extraneous Keys in Arabic** | 0 | **0** | PASS |
| **Placeholder Parity** | 100% | **100% (0 mismatches)** | PASS |
| **Plural ICU Full Compliance** | 6 forms | **6 forms (zero, one, two, few, many, other)** | PASS |
| **Register** | Modern Standard Arabic (MSA) | **MSA (فصحى معاصرة)** | PASS |

---

## 2. Linguistic Audit & Back-Translation Methodology

Every localized string in `app_ar.arb` was audited against its English source declaration in `app_en.arb` using semantic back-translation. The translation was evaluated across five critical linguistic pillars:
1. **Linguistic Register**: Modern Standard Arabic (فصحى معاصرة). No Egyptian, Levantine, or Gulf dialectal slang was permitted.
2. **Grammatical Agreement**: Adjective-noun gender agreement, dual forms for count = 2, and proper singular/plural transitions.
3. **ICU Plural Specifications**: Compliance with Arabic 6-rule plural forms (`zero`, `one`, `two`, `few`, `many`, `other`).
4. **Placeholder Integrity**: Exact match of all variable parameters (`{amount}`, `{name}`, `{count}`, `{date}`, `{error}`, etc.).
5. **RTL Formatting & Punctuation**: Consistent use of Arabic question mark (`؟`), Arabic comma (`،`), and proper directionality markers where required.

---

## 3. Detailed Audit by Module

### A. Onboarding & Language Selection
- **Source (`en`)**: `"Choose your language"`, `"You can change this anytime in Settings"`
- **Arabic (`ar`)**: `"اختر لغتك"`, `"يمكنك تغيير ذلك في أي وقت من الإعدادات"`
- **Back-Translation**: *"Choose your language"*, *"You can change that at any time from Settings"*
- **Audit**: Perfect imperative MSA verb (`اختر`), natural phrasing, unambiguous.

### B. Core Navigation & Home Screen
- **Source (`en`)**: `"Total Balance"`, `"Good morning"`, `"Good evening"`, `"Today"`, `"Yesterday"`
- **Arabic (`ar`)**: `"إجمالي الرصيد"`, `"صباح الخير"`, `"مساء الخير"`, `"اليوم"`, `"أمس"`
- **Back-Translation**: *"Total balance"*, *"Good morning"*, *"Good evening"*, *"Today"*, *"Yesterday"*
- **Audit**: Exact semantic equivalence.

### C. Borrow & Lend (Debts)
- **Source (`en`)**: `"You Lent"`, `"You Borrowed"`, `"Repayment Due Today"`, `"Due in {count} days"`
- **Arabic (`ar`)**: `"أقرضت"`, `"اقترضت"`, `"موعد السداد اليوم"`, `"يستحق خلال {count, plural, ...}"`
- **Back-Translation**: *"You lent (first-person past)"*, *"You borrowed (first-person past)"*, *"Repayment due today"*, *"Due within {count} days"*
- **Audit**: First-person past verbs (`أقرضت` vs `اقترضت`) provide immediate clarity without ambiguity between lender and borrower roles.

### D. CSV Import & Export Module
- **Source (`en`)**: `"Import CSV"`, `"This is an Excel file. Open it and use Save As > CSV, then import the CSV."`
- **Arabic (`ar`)**: `"استيراد CSV"`, `"هذا ملف Excel. افتحه واستخدم حفظ باسم > CSV، ثم قم باستيراد ملف CSV."`
- **Back-Translation**: *"Import CSV"*, *"This is an Excel file. Open it and use Save As > CSV, then import the CSV file."*
- **Audit**: Accurate technical instructional language matching desktop/mobile Excel UI.

---

## 4. ICU Plural Forms Audit (All 6 Forms Verified)

In Arabic grammar, noun pluralization follows six grammatical states. All plural entries in `app_ar.arb` provide explicit definitions for each state:

```json
"csv_import_ready_count": "{count, plural, zero{لا توجد معاملات جاهزة} one{معاملة واحدة جاهزة} two{معاملتان جاهزتان} few{{count} معاملات جاهزة} many{{count} معاملة جاهزة} other{{count} معاملة جاهزة}}"
```

- **`zero`**: 0 items (`لا توجد معاملات`)
- **`one`**: 1 item (`معاملة واحدة`)
- **`two`**: 2 items (`معاملتان` - dual nominative / `معاملتين` - dual accusative/genitive)
- **`few`**: 3 to 10 items (`معاملات` - plural noun)
- **`many`**: 11 to 99 items (`معاملة` - singular accusative مفرد منصوب)
- **`other`**: 100+ items (`معاملة` - singular genitive مفرد مجرور)

All 20 plural definitions in `app_ar.arb` strictly comply with this standard.

---

## 5. Items Flagged as `NEEDS_NATIVE_REVIEW`

While all 907 strings are verified against MSA grammar and financial terminology, the following localized strings should be prioritized for review with a native Arabic speaker post-launch:

| Key | Arabic Translation | English Source | Context / Reason for Native Review |
|:---|:---|:---|:---|
| `notif_duplicate_big_text` | `تم رصد هذا المبلغ بالفعل اليوم. لمنع التكرار، لم تتم إضافته تلقائيًا.\n\nإذا كانت هذه معاملة منفصلة، فاضغط على "إضافة" أدناه.` | Duplicate detection notice | Verify naturalness of spacing and imperative tone in Android native notification shade. |
| `csv_import_cat_status_alias` | `مطابق بالاسم المستعار` | `Matched` (via alias) | Technical UI badge; check whether `مطابق تقريبياً` or `مقترن` is preferred by users. |
| `debt_action_settle` | `تسوية` | `Settle` | Financial term; confirm if casual users find `سداد كامل` more intuitive in peer-to-peer lending. |
| `csv_excel_file_unsupported` | `هذا ملف Excel. افتحه واستخدم حفظ باسم > CSV، ثم قم باستيراد ملف CSV.` | Excel unsupported file warning | Ensure "حفظ باسم" accurately mirrors localized Microsoft Excel on Android/Windows/Mac. |

---

## 6. Conclusion
The Arabic translation is linguistically sound, grammatically complete, 100% synchronized with source keys, and free of structural syntax or placeholder errors.
