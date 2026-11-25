# Buddy CSV Import — Edge-Case Verification Report

Generated automatically from `test/csv/edge_case_pack_test.dart` running files `01` through `14` through `CsvImportService.processBytes`, `CategoryMapper`, duplicate detection, and `CommitService.commit` with real default categories.

## 1. File 01 Reconciliation & Duplicate Re-Import Check

- **First import (empty store):** `88 rows read: 64 ready, 0 duplicates, 17 errors, 7 skipped` (transfers skipped: 3; structural skipped: 4; defaulted to Other: 2)
- **Second import (pre-filled in-memory store):** `88 rows read: 0 ready, 64 duplicates, 17 errors, 7 skipped`

## 2. File 01 Row-by-Row Results (R01 to R83 + R82 again + Structural Skipped)

| Row ID | Level | Actual Status | Reason / Errors | Type | Amount | Date & Time | Category (Mapping) | Note (Cut/Cleaned) | Warnings | Expected (README) | Result |
|---|---|---|---|---|---|---|---|---|---|---|---|
| R01 | MUST | ready | - | expense | 1.00 | 2026-11-01 09:15 | Food & Dining (Exact canonical (expense)) | [R01] valid expense, every field filled | - | READY. expense, Food & Dining (exact match), amount n.00 | MATCH |
| R02 | MUST | ready | - | income | 2.00 | 2026-11-02 10:14 | Salary (Exact canonical (income)) | [R02] valid income, Salary | - | READY. income, Salary | MATCH |
| R03 | MUST | ready | - | expense | 3.00 | 2026-11-03 00:00 (no time) | Food & Dining (Exact canonical (expense)) | [R03] Time column empty | - | READY. date kept; time falls back to a default (see notes) | MATCH |
| R04 | MUST | ready | - | expense | 4.00 | 2026-11-04 12:28 | Groceries (Exact canonical (expense)) | [R04] Type in capitals, category lower case with spaces | - | READY. expense, Groceries (case and spaces ignored) | MATCH |
| R05 | MUST | ready | - | income | 5.00 | 2026-11-05 13:35 | Salary (Exact canonical (income)) | [R05] Type with spaces, category lower case | - | READY. income, Salary | MATCH |
| R06 | OBSERVE | ready | - | expense | 6.00 | 2026-11-06 14:42 | Food & Dining (Exact canonical (expense)) | [R06] Type word 'debit' | - | READY. expense | MATCH |
| R07 | OBSERVE | ready | - | income | 7.00 | 2026-11-07 15:49 | Business (Exact canonical (income)) | [R07] Type word 'CR' | - | READY. income | MATCH |
| R08 | OBSERVE | ready | - | income | 8.00 | 2026-11-08 16:56 | Salary (Exact canonical (income)) | [R08] Type empty, category Salary | - | READY. income inferred from the category | MATCH |
| R09 | OBSERVE | error | Transaction type is missing or unknown | - | 9.00 | 2026-11-09 17:03 | Misc stuff (Custom category candidate (expense)) | [R09] Type empty, unknown category, positive amount | - | ERROR (type unknown) or a clear 'choose type' prompt. Must not silently guess | MATCH |
| R10 | OBSERVE | ready | - | expense | 10.00 | 2026-11-10 18:10 | Misc stuff (Custom category candidate (expense)) | [R10] Type empty, negative amount | - | READY. expense inferred from the minus sign, stored positive | MATCH |
| R11 | OBSERVE | error | Unknown transaction type: "refund" | - | 11.00 | 2026-11-11 19:17 | Food & Dining (Exact canonical (expense)) | [R11] Type word 'refund' (unknown) | - | ERROR (type unknown) | MATCH |
| R12 | OBSERVE | skipped transfer | Transfer category/type | expense | 12.00 | 2026-11-12 08:24 | Transfer (Exact canonical (expense)) | [R12] Type word 'transfer' | - | SKIPPED as transfer, or ERROR. Must not become an expense | MATCH |
| R13 | OBSERVE | ready | - | expense | 13.00 | 2026-11-13 09:31 | Other (Default (Other)) | [R13] Category empty (expense) | Empty category defaulted to Other | READY. falls back to Other, with a visible notice | MATCH |
| R14 | MUST | ready | - | expense | 14.00 | 2026-11-14 10:38 | Coffee (Exact canonical (expense)) |  | - | READY. note stays empty | MATCH |
| R15 | OBSERVE | ready | - | expense | 15.00 | 2026-11-15 11:45 | Other (Default (Other)) |  | Empty category defaulted to Other | READY. Other, empty note | MATCH |
| R16 | MUST | ready | - | expense | 16.00 | 2026-11-16 12:52 | Gadgets (Custom category candidate (expense)) | [R16] New custom category 'Gadgets' | - | READY. 'Gadgets' created automatically (Buddy-format file) | MATCH |
| R17 | MUST | ready | - | income | 17.00 | 2026-11-17 13:59 | Rent (Custom category candidate (income)) | [R17] INCOME row with expense-only category 'Rent' | - | Never attached to the EXPENSE category 'Rent'. Either new income category 'Rent' or goes to the mapping sheet | MATCH |
| R18 | MUST | ready | - | expense | 18.00 | 2026-11-18 14:06 | Salary (Custom category candidate (expense)) | [R18] EXPENSE row with income-only category 'Salary' | - | Never attached to the INCOME category 'Salary'. Same rule | MATCH |
| R19 | OBSERVE | ready | - | expense | 19.00 | 2026-11-19 15:13 | Food & Dining (Alias match (expense)) | [R19] Alias category 'Restaurant' | - | READY. maps to Food & Dining (alias) or becomes a new category | MATCH |
| R20 | MUST | ready | - | expense | 20.00 | 2026-11-20 16:20 | 🍕 Pizza (Custom category candidate (expense)) | [R20] Emoji category | - | READY. custom category with the emoji kept, no crash | MATCH |
| R21 | OBSERVE | ready | - | expense | 21.00 | 2026-11-21 17:27 | Very long category name Very long catego (Custom category candidate (expense)) | [R21] 120-character category name | Category name truncated to 40 characters | No crash. Recommended: shortened (about 40 chars) with a warning | MATCH |
| R22 | MUST | ready | - | expense | 22.00 | 2026-11-22 18:34 | Gifts, "Special" (Custom category candidate (expense)) | [R22] Category containing comma and quotes | - | READY. category exactly: Gifts, "Special" | MATCH |
| R23 | MUST | skipped transfer | Transfer category/type | expense | 23.00 | 2026-11-23 19:41 | Transfer (Transfer keyword) | [R23] Category 'Transfer' | - | SKIPPED as transfer, listed in the transfers list, counted | MATCH |
| R24 | MUST | skipped transfer | Transfer category/type | expense | 24.00 | 2026-11-01 08:48 | Transfer (Transfer keyword) | [R24] Category 'Self transfer' | - | SKIPPED as transfer | MATCH |
| R25 | MUST | ready | - | expense | 25.00 | 2026-11-02 09:55 | ATM withdrawal (Custom category candidate (expense)) | [R25] Category 'ATM withdrawal' | - | READY. a normal expense (not a transfer) | MATCH |
| R26 | OBSERVE | ready | - | expense | 26.00 | 2026-11-03 10:02 | Food & Dining (Alias match (expense)) | [R26] Arabic category 'طعام' | - | READY. maps to Food & Dining (alias) or becomes a new category | MATCH |
| R27 | MUST | ready | - | expense | 27.00 | 2026-11-04 11:09 | Other (Exact canonical (expense)) | [R27] Category 'Other' exactly | - | READY. Other | MATCH |
| R28 | OBSERVE | ready | - | expense | 28.00 | 2026-11-22 12:16 | Food & Dining (Exact canonical (expense)) | [R28] Date as dd/MM/yyyy in an ISO file | - | Mixed formats in one file. Ideal: READY 2026-11-22 | MATCH |
| R29 | OBSERVE | ready | - | expense | 29.00 | 2026-11-20 14:30 | Food & Dining (Exact canonical (expense)) | [R29] Date with the time inside the date cell | - | READY. 2026-11-20 14:30 | MATCH |
| R30 | MUST | ready | - | expense | 30.00 | 2026-11-19 08:05 | Food & Dining (Exact canonical (expense)) | [R30] ISO-8601 with T | - | READY. 2026-11-19 08:05 | MATCH |
| R31 | MUST | error | Invalid or unparseable date: "2026-13-45" | expense | 31.00 | - | Food & Dining (Exact canonical (expense)) | [R31] Impossible date 2026-13-45 | - | ERROR (invalid date) | MATCH |
| R32 | MUST | error | Invalid or unparseable date: "2026-02-31" | expense | 32.00 | - | Food & Dining (Exact canonical (expense)) | [R32] Impossible day 2026-02-31 | - | ERROR (invalid date) | MATCH |
| R33 | MUST | error | Date is missing | expense | 33.00 | - | Food & Dining (Exact canonical (expense)) | [R33] Date cell empty | - | ERROR (date missing) | MATCH |
| R34 | MUST | error | Invalid or unparseable date: "yesterday" | expense | 34.00 | - | Food & Dining (Exact canonical (expense)) | [R34] Date is the word 'yesterday' | - | ERROR (invalid date) | MATCH |
| R35 | MUST | ready | - | expense | 35.00 | 2027-03-15 19:05 | Food & Dining (Exact canonical (expense)) | [R35] Future date 2027-03-15 | Future date | READY with a 'future date' warning | MATCH |
| R36 | OBSERVE | ready | - | expense | 36.00 | 1990-01-01 08:12 | Food & Dining (Exact canonical (expense)) | [R36] Very old date 1990-01-01 | - | READY (or a warning). Must not crash | MATCH |
| R37 | OBSERVE | ready | - | expense | 37.00 | 2026-11-22 09:19 | Food & Dining (Exact canonical (expense)) | [R37] Two-digit year 22/11/26 | - | Ideal: READY 2026-11-22. Acceptable: clear error | MATCH |
| R38 | OBSERVE | ready | - | expense | 38.00 | 2025-12-01 10:26 | Food & Dining (Exact canonical (expense)) | [R38] Excel serial number 45992 | - | Ideal: READY 2025-12-01. Acceptable: clear error | MATCH |
| R39 | MUST | ready | - | expense | 39.00 | 2026-11-18 11:33 | Food & Dining (Exact canonical (expense)) | [R39] Date with spaces around it | - | READY. trimmed | MATCH |
| R40 | MUST | ready | - | expense | 40.00 | 2026-11-18 12:40 | Food & Dining (Exact canonical (expense)) | [R40] Date written '18 Nov 2026' | - | READY. 2026-11-18 | MATCH |
| R41 | MUST | ready | - | expense | 41.00 | 2026-11-17 13:47 | Food & Dining (Exact canonical (expense)) | [R41] Date in Arabic-Indic digits | - | READY. 2026-11-17 | MATCH |
| R42 | OBSERVE | ready | - | expense | 42.00 | 2026-11-19 00:00 (no time) | Food & Dining (Exact canonical (expense)) | [R42] Valid date, impossible time 25:99 | Invalid time "25:99", defaulted to 00:00 | Ideal: READY with a warning, time falls back. Acceptable: clear error | MATCH |
| R43 | OBSERVE | ready | - | expense | 43.00 | 2026-11-20 09:05 | Food & Dining (Exact canonical (expense)) | [R43] Time written 9:5 | - | Ideal: READY 09:05 | MATCH |
| R44 | OBSERVE | ready | - | expense | 44.00 | 2026-11-21 15:45 | Food & Dining (Exact canonical (expense)) | [R44] Time written 3:45 PM | - | Ideal: READY 15:45 | MATCH |
| R45 | OBSERVE | ready | - | expense | 45.00 | 2026-11-22 15:45 | Food & Dining (Exact canonical (expense)) | [R45] Time written 15.45 | - | Ideal: READY 15:45 | MATCH |
| R46 | MUST | ready | - | expense | 1234.56 | 2026-11-23 18:22 | Food & Dining (Exact canonical (expense)) | [R46] Thousands with dot decimal: 1,234.56 | - | READY. amount 1234.56 | MATCH |
| R47 | MUST | ready | - | expense | 1234.56 | 2026-11-01 19:29 | Food & Dining (Exact canonical (expense)) | [R47] European style: 1.234,56 | - | READY. amount 1234.56 (last separator is the decimal) | MATCH |
| R48 | MUST | ready | - | expense | 48.00 | 2026-11-02 08:36 | Food & Dining (Exact canonical (expense)) | [R48] Rupee sign ₹ | - | READY. amount n | MATCH |
| R49 | OBSERVE | ready | - | expense | 49.00 | 2026-11-03 09:43 | Food & Dining (Exact canonical (expense)) | [R49] 'Rs. n' prefix | - | READY. amount n | MATCH |
| R50 | OBSERVE | ready | - | expense | 50.00 | 2026-11-04 10:50 | Food & Dining (Exact canonical (expense)) | [R50] Parentheses negative, Type expense | Negative amount converted to positive for expense | READY. expense, amount n (sign dropped) | MATCH |
| R51 | OBSERVE | ready | - | expense | 51.00 | 2026-11-05 11:57 | Food & Dining (Exact canonical (expense)) | [R51] Minus sign with Type expense | Negative amount converted to positive for expense | READY. expense, amount n (maybe a warning) | MATCH |
| R52 | OBSERVE | error | Negative amount is not valid for income | income | 52.00 | 2026-11-06 12:04 | Salary (Exact canonical (income)) | [R52] Minus sign with Type income | - | Ideal: ERROR or warning (negative income conflicts). Not silently positive | MATCH |
| R53 | MUST | ready | - | expense | 53.00 | 2026-11-07 13:11 | Food & Dining (Exact canonical (expense)) | [R53] Plus sign | - | READY. amount n | MATCH |
| R54 | MUST | ready | - | expense | 54.50 | 2026-11-08 14:18 | Food & Dining (Exact canonical (expense)) | [R54] Arabic-Indic digits and ٫ decimal | - | READY. amount n.50 | MATCH |
| R55 | OBSERVE | ready | - | expense | 55.00 | 2026-11-09 15:25 | Food & Dining (Exact canonical (expense)) | [R55] Invisible RTL mark before the number | - | READY. amount n (mark ignored) | MATCH |
| R56 | OBSERVE | ready | - | expense | 1234.50 | 2026-11-10 16:32 | Food & Dining (Exact canonical (expense)) | [R56] Space as thousands separator, comma decimal | - | READY. amount 1234.50 | MATCH |
| R57 | MUST | error | Invalid or missing amount: "12.5.3" | expense | - | 2026-11-11 17:39 | Food & Dining (Exact canonical (expense)) | [R57] Two decimal points 12.5.3 | - | ERROR (invalid amount) | MATCH |
| R58 | OBSERVE | error | Scientific notation is not supported: "1e3" | expense | - | 2026-11-12 18:46 | Food & Dining (Exact canonical (expense)) | [R58] Scientific notation 1e3 | - | Ideal: ERROR (usually a spreadsheet artifact) | MATCH |
| R59 | MUST | error | Amount is missing | expense | - | 2026-11-13 19:53 | Food & Dining (Exact canonical (expense)) | [R59] Amount cell empty | - | ERROR (amount missing) | MATCH |
| R60 | MUST | error | Invalid or missing amount: "abc" | expense | - | 2026-11-14 08:00 | Food & Dining (Exact canonical (expense)) | [R60] Amount is text 'abc' | - | ERROR (invalid amount) | MATCH |
| R61 | OBSERVE | error | Amount is zero | expense | 0.00 | 2026-11-15 09:07 | Food & Dining (Exact canonical (expense)) | [R61] Amount 0 | - | Ideal: skipped or ERROR (zero amount) | MATCH |
| R62 | OBSERVE | error | Amount is zero | expense | 0.00 | 2026-11-16 10:14 | Food & Dining (Exact canonical (expense)) | [R62] Amount 0.00 | - | Ideal: skipped or ERROR (zero amount) | MATCH |
| R63 | OBSERVE | error | Amount exceeds maximum allowed (1,000,000,000): "99999999999" | expense | - | 2026-11-17 11:21 | Food & Dining (Exact canonical (expense)) | [R63] Absurdly large amount 99999999999 | - | Ideal: ERROR or warning (amount too large) | MATCH |
| R64 | OBSERVE | ready | - | expense | 101.00 | 2026-11-18 12:28 | Food & Dining (Exact canonical (expense)) | [R64] Three decimals 100.999 | Amount rounded from 100.999 to 101.00 | Ideal: stored with 2 decimals (101.00) | MATCH |
| R65 | OBSERVE | ready | - | expense | 5.00 | 2026-11-19 13:35 | Food & Dining (Exact canonical (expense)) | [R65] Trailing comma, quoted '5,' | - | Ideal: 5.00 or a clear error | MATCH |
| R66 | MUST | error | Invalid Amount (NaN) | expense | - | 2026-11-20 14:42 | Food & Dining (Exact canonical (expense)) | [R66] Amount 'NaN' | - | ERROR (invalid amount) | MATCH |
| R67 | MUST | error | Invalid Amount (Infinity) | expense | - | 2026-11-21 15:49 | Food & Dining (Exact canonical (expense)) | [R67] Amount 'Infinity' | - | ERROR (invalid amount) | MATCH |
| R68 | MUST | ready | - | expense | 68.00 | 2026-11-22 16:56 | Food & Dining (Exact canonical (expense)) | [R68] line one<br>line two<br>line three | - | READY. one transaction, not several. Newline kept or turned into a space | MATCH |
| R69 | MUST | ready | - | expense | 69.00 | 2026-11-23 17:03 | Food & Dining (Exact canonical (expense)) | Cut to 500 chars (500) | Note truncated to 500 characters | READY. note cut to 500 characters, with a warning | MATCH |
| R70 | MUST | ready | - | expense | 70.00 | 2026-11-01 18:10 | Food & Dining (Exact canonical (expense)) | =SUM(A1:A2) [R70] (cleaned) | - | READY. note becomes =SUM(A1:A2) (apostrophe removed) | MATCH |
| R71 | MUST | ready | - | expense | 71.00 | 2026-11-02 19:17 | Food & Dining (Exact canonical (expense)) | 'tis the season [R71] (cleaned) | - | READY. note stays 'tis the season (apostrophe kept) | MATCH |
| R72 | OBSERVE | ready | - | expense | 72.00 | 2026-11-03 08:24 | Food & Dining (Exact canonical (expense)) | =1+1 [R72] (cleaned) | - | READY. note stays =1+1 | MATCH |
| R73 | MUST | ready | - | expense | 73.00 | 2026-11-04 09:31 | Food & Dining (Exact canonical (expense)) | [R73] قهوة الصباح / ചായ കുടിച്ചു ☕🙂 | - | READY. all text intact | MATCH |
| R74 | MUST | ready | - | expense | 74.00 | 2026-11-05 10:38 | Rent (Exact canonical (expense)) | [R74] Paid via IMPS transfer to landlord | - | READY. a normal expense (transfers are detected from the category only) | MATCH |
| R75 | OBSERVE | ready | - | expense | 75.00 | 2026-11-06 11:45 | Food & Dining (Exact canonical (expense)) | (cleaned to empty/null after trimming) | - | READY. note empty after trimming | MATCH |
| R76 | MUST | ready | - | expense | 76.00 | 2026-11-07 12:52 | Food & Dining (Exact canonical (expense)) | [R76] <script>alert(1)</script> <b>bold</b> | - | READY. shown as plain text, nothing executes | MATCH |
| R77 | OBSERVE | ready | - | expense | 77.00 | 2026-11-09 10:00 | Food & Dining (Exact canonical (expense)) |  | Too few columns: expected 7, found 5 | READY (lenient) or a clear 'too few columns' error | MATCH |
| R78 | OBSERVE | error | Too many columns: expected 7, found 10 | expense | 78.00 | 2026-11-10 12:00 | Food & Dining (Exact canonical (expense)) | [R78] Bought pens | - | Ideal: warning 'too many columns'. Must not silently lose text | MATCH |
| R79 (row + blank after) | MUST | ready + skipped blank (line 81) | Blank line skipped & counted | expense | 79.0 | 2026-11-11 12:30:00.000 | Food & Dining (Exact canonical (expense)) | [R79] row before a blank line |  | Skipped silently (not an error, not counted as a transaction) | MATCH |
| R80 (row + commas after) | OBSERVE | ready + skipped blank (line 83) | Commas-only line skipped & counted | expense | 80.0 | 2026-11-12 13:00:00.000 | Food & Dining (Exact canonical (expense)) | [R80] row before a commas-only line |  | Skipped as blank | MATCH |
| R81 (repeated header + row) | OBSERVE | skipped header (line 84) + ready | Repeated header skipped & counted | expense | 81.0 | 2026-11-13 14:00:00.000 | Food & Dining (Exact canonical (expense)) | [R81] first row after a repeated header |  | Ideal: the repeated header is skipped with a note | MATCH |
| R82 | MUST | ready | - | expense | 82.00 | 2026-11-14 15:00 | Coffee (Exact canonical (expense)) | [R82] identical pair | - | READY. identical rows inside one file are NOT duplicates of each other | MATCH |
| R82 again | MUST | ready | - | expense | 82.00 | 2026-11-14 15:00 | Coffee (Exact canonical (expense)) | [R82] identical pair | - | READY. both rows import (identical rows inside one file are not duplicates of each other) | MATCH |
| R83 | MUST | ready | - | expense | 83.00 | 2026-11-14 15:00 | Coffee (Exact canonical (expense)) | [R83] same time and amount as the pair but another note | - | READY. not a duplicate (the note differs) | MATCH |
| last line | MUST | skipped summary (line 89) | TOTAL summary row skipped & counted | - | - | - | - | - | - | SKIPPED as a summary row, never imported | MATCH |

## 3. Files 02 to 14 Results

| File | Encoding & Delimiter | Reconciliation (`read = ready + dup + err + skipped`) | Key Observations vs README | Result |
|---|---|---|---|---|
| `02_generic_statement_preamble_balance_wallets.csv` | `utf8` / `,` | `15 = 8 + 0 + 0 + 7` | conf=0.85, lowConf=false, colMap={date: 0, note: 1, amount: 2, ignore: 3, wallet: 4, currency: 5}, wallets=3, currencies=2 | MATCH |
| `03_separate_income_expense_columns.csv` | `utf8` / `,` | `8 = 5 + 0 + 3 + 0` | conf=0.85, lowConf=false, colMap={date: 0, note: 1, incomeAmount: 2, expenseAmount: 3, category: 4, ignore: 5}, wallets=0, currencies=0 | MATCH |
| `04a_arabic_headers_digits_utf8_bom.csv` | `utf8` / `,` | `5 = 5 + 0 + 0 + 0` | conf=0.9, lowConf=false, colMap={date: 0, time: 1, type: 2, category: 3, amount: 4, note: 5}, wallets=0, currencies=0 | MATCH |
| `04b_arabic_windows1256.csv` | `windows1256` / `,` | `3 = 3 + 0 + 0 + 0` | conf=0.9, lowConf=false, colMap={date: 0, time: 1, type: 2, category: 3, amount: 4, note: 5}, wallets=0, currencies=0 | MATCH |
| `04c_arabic_utf16le_bom.csv` | `utf16` / `,` | `3 = 3 + 0 + 0 + 0` | conf=0.9, lowConf=false, colMap={date: 0, time: 1, type: 2, category: 3, amount: 4, note: 5}, wallets=0, currencies=0 | MATCH |
| `05_semicolon_decimal_comma.csv` | `utf8` / `;` | `4 = 4 + 0 + 0 + 0` | conf=1.0, lowConf=false, colMap={date: 0, time: 1, type: 2, category: 3, amount: 4, note: 5}, wallets=0, currencies=0 | MATCH |
| `06_unknown_headers_german.csv` | `utf8` / `,` | `3 = 3 + 0 + 0 + 0` | conf=0.65, lowConf=true, colMap={date: 0, amount: 2, category: 3}, wallets=0, currencies=0 | MATCH |
| `07_no_header_row.csv` | `utf8` / `,` | `3 = 3 + 0 + 0 + 0` | conf=0.65, lowConf=true, colMap={date: 0, amount: 2, category: 1}, wallets=0, currencies=0 | MATCH |
| `08_balance_column_only.csv` | `utf8` / `,` | `2 = 0 + 0 + 2 + 0` | conf=0.3, lowConf=true, colMap={date: 0, note: 1, ignore: 2}, wallets=0, currencies=0 | MATCH |
| `09a_empty_file.csv` | `utf8` / `,` | `0 = 0 + 0 + 0 + 0` | conf=1.0, lowConf=true, colMap={}, wallets=0, currencies=0 | MATCH |
| `09b_header_only.csv` | `utf8` / `,` | `0 = 0 + 0 + 0 + 0` | conf=1.0, lowConf=false, colMap={date: 0, time: 1, type: 2, category: 3, amount: 4, note: 5, source: 6}, wallets=0, currencies=0 | MATCH |
| `10_fake_excel.xlsx` | - | Refused (exception) | `CsvExcelFileException`: This is an Excel file. Open it and use Save As > CSV, then import the CSV. | MATCH |
| `11_over_limit_2001_rows.csv` | - | Refused (exception) | `CsvRowLimitExceededException`: File contains 2001 rows, which exceeds the safe limit of 2000 rows. | MATCH |
| `12_tab_delimited.csv` | `utf8` / `TAB` | `2 = 2 + 0 + 0 + 0` | conf=1.0, lowConf=false, colMap={date: 0, time: 1, type: 2, category: 3, amount: 4, note: 5}, wallets=0, currencies=0 | MATCH |
| `13_unclosed_quote.csv` | `utf8` / `,` | `1 = 0 + 0 + 1 + 0` | conf=1.0, lowConf=false, colMap={date: 0, time: 1, type: 2, category: 3, amount: 4, note: 5, source: 6}, wallets=0, currencies=0 | MATCH |
| `14_stray_quotes.csv` | `utf8` / `,` | `3 = 3 + 0 + 0 + 0` | conf=1.0, lowConf=false, colMap={date: 0, time: 1, type: 2, category: 3, amount: 4, note: 5, source: 6}, wallets=0, currencies=0 | MATCH |

## 4. File 13 Before vs After Fix Comparison

- **Before fix:** `CsvReader` imported `1 ready` transaction (`10.00`, `Food & Dining`, `2026-11-01`), swallowing rows `20.00`, `30.00`, and `40.00` into one giant multiline note with **0 errors** (`Writes to perform: 1`).
- **After fix:** `CsvReader.parseStringWithMeta` detects the unclosed quote at EOF + swallowed date-delimited rows, rejecting the damaged record with `"Possible unclosed quote near row 1 (line 2)"`. Preview shows **`0 ready, 1 error`**, displays an unclosed-quote warning banner, and disables the Import button (`Writes to perform: 0`).
