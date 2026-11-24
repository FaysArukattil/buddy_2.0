# Arabic Financial Glossary & Localization Standards

This document establishes the canonical terminology and grammatical rules for Modern Standard Arabic (MSA - الفصحى المعاصرة) in the Buddy finance application.

---

## 1. Core Financial Terms & Concepts

| English Term | Canonical Arabic (MSA) | Context / Usage | Rejected Alternatives & Notes |
|:---|:---|:---|:---|
| **Income** | دخل | Primary transaction type, top navigation & statistics | Avoid 'إيراد' for general personal income; 'إيراد' is reserved for business revenue. |
| **Expense** | مصروف (Plural: مصروفات) | Primary transaction type, summaries, and spending tiles | 'نفقات' is formal/corporate; 'مصاريف' is colloquial. |
| **Balance** | الرصيد | Total net funds, monthly remaining balance | Never use 'الميزان'. |
| **Budget** | الميزانية | Financial limits, spending caps | Standard across MSA. |
| **Debt** | دين (Plural: ديون) | Borrowing and lending module | Standard. |
| **Borrow (You borrowed)** | استدانة / اقترضت (أنت مدين) | Debts owed by the user to others | Do not confuse with 'إقراض'. 'اقترضت' indicates first-person past action. |
| **Lend (You lent)** | إقراض / أقرضت (أنت دائن) | Debts owed by others to the user | 'أقرضت' indicates first-person lending action. |
| **Lender** | دائن | The person who lent money | Canonical legal/accounting term. |
| **Borrower** | مدين | The person who received borrowed money | Canonical legal/accounting term. |
| **Repayment / Repay** | سداد / تسديد | Paying back a debt | Preferred over 'دفع' for debt obligations. |
| **Settlement / Settle** | تسوية | Marking a debt fully or partially resolved | Standard financial accounting term. |
| **Due Date** | تاريخ الاستحقاق | Milestone deadline for debt repayment | Avoid 'تاريخ النهاية' or 'موعد الدفع'. |
| **Overdue** | متأخر / فات موعد الاستحقاق | Debts past their due date | 'متأخر' for concise badges; 'فات موعد الاستحقاق' for descriptions. |
| **Transaction** | معاملة (Plural: معاملات) | Individual income or expense record | 'عملية' is acceptable in notifications, but 'معاملة' is standard. |
| **Category** | فئة (Plural: فئات) | Transaction classification | Standard. 'تصنيف' is reserved for generic sorting/classification. |
| **Note / Description** | ملاحظة (Plural: ملاحظات) / الوصف | User memos or transaction descriptions | 'ملاحظة' for short memo; 'الوصف' for bank narration. |
| **Transfer** | تحويل (Plural: تحويلات) | Moving money between accounts/wallets | Excluded from spending calculations. |
| **Wallet / Account** | محفظة / حساب | Payment source or bank account | In Buddy, all external accounts map to user's single balance. |
| **Currency** | عملة | Monetary denomination | Standard. |
| **Duplicate** | مكرر | Transactions detected more than once | Standard. |
| **Import** | استيراد | Bringing external transactions from CSV | Standard technical term. |
| **Export** | تصدير | Generating CSV reports | Standard technical term. |
| **Undo** | تراجع | Rolling back an import batch | Standard UI verb. |

---

## 2. Arabic Grammatical & Linguistic Standards

### A. Register (Modern Standard Arabic)
- All translations must be written in **Modern Standard Arabic (فصحى معاصرة)**.
- Avoid dialectal slang (Egyptian, Levantine, Gulf or Maghrebi colloquials such as 'مصاريف', 'فلوس', 'قرش', 'شيك').

### B. Dual and Plural Agreement
Arabic has a 6-form plural rule (`zero`, `one`, `two`, `few`, `many`, `other`):
- **Zero (0)**: لا توجد معاملات / صفر معاملة
- **One (1)**: معاملة واحدة (not '1 معاملة')
- **Two (2)**: معاملتان / معاملتين (Dual form with proper case)
- **Few (3-10)**: 3-10 معاملات (Plural form)
- **Many (11-99)**: 11-99 معاملة (Singular accusative: مفرد منصوب)
- **Other (100+)**: 100 معاملة (Singular genitive: مفرد مجرور)

All plural keys in `lib/l10n/app_ar.arb` adhere to ICU syntax with all six categories defined.

### C. Gender Neutrality & Verb Forms
- System prompts, buttons, and titles use standard masculine/neutral imperative forms (e.g., 'إضافة', 'تأكيد', 'إلغاء', 'استيراد').
- Avoid assuming personal pronouns unless addressed directly to the user ('أنت مدين', 'أقرضت').

### D. Punctuation & Formatting in RTL
- Arabic commas (`،`) and question marks (`؟`) are used in Arabic text instead of ASCII `,` and `?`.
- Quotation marks use Arabic quotes (`«...»`) or neutral standard double quotes (`"..."`).
- Numbers in RTL context: Buddy preserves Latin digits (`0-9`) consistently across the UI to match financial ledger standards, while supporting input parsing for Arabic-Indic (`٠-٩`) and Persian (`۰-۹`) numerals.
