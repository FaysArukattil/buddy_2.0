# Buddy CSV import: edge-case test pack

Everything in this pack is synthetic (fake data). Use a throwaway account, or undo after each import.

## How to use

1. Copy the files to the phone (for example `adb push buddy_csv_edge_cases/ /sdcard/Download/`).
2. In Buddy: Settings > Data > Import CSV, pick a file, and read the **preview**. Do not tap Import unless the step says so.
3. Compare the preview with the tables below. Note every difference as: file, row id, what you saw, what you expected.

## Legend

- **MUST**: behaviour that was agreed in the import spec or the agent's reports. A mismatch is a bug.
- **OBSERVE**: not specified anywhere. "Expected" is what I would recommend. Note what really happens, then decide whether to change it.
- Every row of file 01 has an id like `[R17]` in its Note, and its amount equals the id (R17 = 17.00). Exceptions: rows that test a missing note use the amount as the id; rows with a broken amount are found through the note.
- "Skipped" means the row is not imported and is not an error (blank line, summary row, repeated header, transfer). It should still be **counted somewhere in the preview** so no line disappears silently.

## File 01: main edge-case file (Buddy format, UTF-8 with BOM, CRLF)

Header: `Date,Time,Type,Category,Amount,Note,Source`. It has 83 numbered rows (R01 to R83). The row R82 appears twice on purpose, and the file also contains a repeated header line, a blank line, a commas-only line and a TOTAL row at the very end, so you will see a few more lines than ids.

| Row | Group | What the row tests | Expected result | Level |
|---|---|---|---|---|
| R01 | A baseline | valid expense, every field filled | READY. expense, Food & Dining (exact match), amount n.00 | MUST |
| R02 | A baseline | valid income, Salary | READY. income, Salary | MUST |
| R03 | A baseline | Time column empty | READY. date kept; time falls back to a default (see notes) | MUST |
| R04 | A baseline | Type in capitals, category lower case with spaces | READY. expense, Groceries (case and spaces ignored) | MUST |
| R05 | A baseline | Type with spaces, category lower case | READY. income, Salary | MUST |
| R06 | A baseline | Type word 'debit' | READY. expense | OBSERVE |
| R07 | A baseline | Type word 'CR' | READY. income | OBSERVE |
| R08 | G type | Type empty, category Salary | READY. income inferred from the category | OBSERVE |
| R09 | G type | Type empty, unknown category, positive amount | ERROR (type unknown) or a clear 'choose type' prompt. Must not silently guess | OBSERVE |
| R10 | G type | Type empty, negative amount | READY. expense inferred from the minus sign, stored positive | OBSERVE |
| R11 | G type | Type word 'refund' (unknown) | ERROR (type unknown) | OBSERVE |
| R12 | G type | Type word 'transfer' | SKIPPED as transfer, or ERROR. Must not become an expense | OBSERVE |
| R13 | B category | Category empty (expense) | READY. falls back to Other, with a visible notice | OBSERVE |
| R14 | B category | Note empty, amount only identifies the row | READY. note stays empty | MUST |
| R15 | B category | Category AND note empty | READY. Other, empty note | OBSERVE |
| R16 | B category | New custom category 'Gadgets' | READY. 'Gadgets' created automatically (Buddy-format file) | MUST |
| R17 | B category | INCOME row with expense-only category 'Rent' | Never attached to the EXPENSE category 'Rent'. Either new income category 'Rent' or goes to the mapping sheet | MUST |
| R18 | B category | EXPENSE row with income-only category 'Salary' | Never attached to the INCOME category 'Salary'. Same rule | MUST |
| R19 | B category | Alias category 'Restaurant' | READY. maps to Food & Dining (alias) or becomes a new category | OBSERVE |
| R20 | B category | Emoji category | READY. custom category with the emoji kept, no crash | MUST |
| R21 | B category | 120-character category name | No crash. Recommended: shortened (about 40 chars) with a warning | OBSERVE |
| R22 | B category | Category containing comma and quotes | READY. category exactly: Gifts, "Special" | MUST |
| R23 | B category | Category 'Transfer' | SKIPPED as transfer, listed in the transfers list, counted | MUST |
| R24 | B category | Category 'Self transfer' | SKIPPED as transfer | MUST |
| R25 | B category | Category 'ATM withdrawal' | READY. a normal expense (not a transfer) | MUST |
| R26 | B category | Arabic category 'طعام' | READY. maps to Food & Dining (alias) or becomes a new category | OBSERVE |
| R27 | B category | Category 'Other' exactly | READY. Other | MUST |
| R28 | C date | Date as dd/MM/yyyy in an ISO file | Mixed formats in one file. Ideal: READY 2026-11-22 | OBSERVE |
| R29 | C date | Date with the time inside the date cell | READY. 2026-11-20 14:30 | OBSERVE |
| R30 | C date | ISO-8601 with T | READY. 2026-11-19 08:05 | MUST |
| R31 | C date | Impossible date 2026-13-45 | ERROR (invalid date) | MUST |
| R32 | C date | Impossible day 2026-02-31 | ERROR (invalid date) | MUST |
| R33 | C date | Date cell empty | ERROR (date missing) | MUST |
| R34 | C date | Date is the word 'yesterday' | ERROR (invalid date) | MUST |
| R35 | C date | Future date 2027-03-15 | READY with a 'future date' warning | MUST |
| R36 | C date | Very old date 1990-01-01 | READY (or a warning). Must not crash | OBSERVE |
| R37 | C date | Two-digit year 22/11/26 | Ideal: READY 2026-11-22. Acceptable: clear error | OBSERVE |
| R38 | C date | Excel serial number 45992 | Ideal: READY 2025-12-01. Acceptable: clear error | OBSERVE |
| R39 | C date | Date with spaces around it | READY. trimmed | MUST |
| R40 | C date | Date written '18 Nov 2026' | READY. 2026-11-18 | MUST |
| R41 | C date | Date in Arabic-Indic digits | READY. 2026-11-17 | MUST |
| R42 | C date | Valid date, impossible time 25:99 | Ideal: READY with a warning, time falls back. Acceptable: clear error | OBSERVE |
| R43 | C date | Time written 9:5 | Ideal: READY 09:05 | OBSERVE |
| R44 | C date | Time written 3:45 PM | Ideal: READY 15:45 | OBSERVE |
| R45 | C date | Time written 15.45 | Ideal: READY 15:45 | OBSERVE |
| R46 | D amount | Thousands with dot decimal: 1,234.56 | READY. amount 1234.56 | MUST |
| R47 | D amount | European style: 1.234,56 | READY. amount 1234.56 (last separator is the decimal) | MUST |
| R48 | D amount | Rupee sign ₹ | READY. amount n | MUST |
| R49 | D amount | 'Rs. n' prefix | READY. amount n | OBSERVE |
| R50 | D amount | Parentheses negative, Type expense | READY. expense, amount n (sign dropped) | OBSERVE |
| R51 | D amount | Minus sign with Type expense | READY. expense, amount n (maybe a warning) | OBSERVE |
| R52 | D amount | Minus sign with Type income | Ideal: ERROR or warning (negative income conflicts). Not silently positive | OBSERVE |
| R53 | D amount | Plus sign | READY. amount n | MUST |
| R54 | D amount | Arabic-Indic digits and ٫ decimal | READY. amount n.50 | MUST |
| R55 | D amount | Invisible RTL mark before the number | READY. amount n (mark ignored) | OBSERVE |
| R56 | D amount | Space as thousands separator, comma decimal | READY. amount 1234.50 | OBSERVE |
| R57 | D amount | Two decimal points 12.5.3 | ERROR (invalid amount) | MUST |
| R58 | D amount | Scientific notation 1e3 | Ideal: ERROR (usually a spreadsheet artifact) | OBSERVE |
| R59 | D amount | Amount cell empty | ERROR (amount missing) | MUST |
| R60 | D amount | Amount is text 'abc' | ERROR (invalid amount) | MUST |
| R61 | D amount | Amount 0 | Ideal: skipped or ERROR (zero amount) | OBSERVE |
| R62 | D amount | Amount 0.00 | Ideal: skipped or ERROR (zero amount) | OBSERVE |
| R63 | D amount | Absurdly large amount 99999999999 | Ideal: ERROR or warning (amount too large) | OBSERVE |
| R64 | D amount | Three decimals 100.999 | Ideal: stored with 2 decimals (101.00) | OBSERVE |
| R65 | D amount | Trailing comma, quoted '5,' | Ideal: 5.00 or a clear error | OBSERVE |
| R66 | D amount | Amount 'NaN' | ERROR (invalid amount) | MUST |
| R67 | D amount | Amount 'Infinity' | ERROR (invalid amount) | MUST |
| R68 | E note | Multi-line note inside quotes | READY. one transaction, not several. Newline kept or turned into a space | MUST |
| R69 | E note | Note longer than 500 characters | READY. note cut to 500 characters, with a warning | MUST |
| R70 | E note | Note from Buddy's own formula guard | READY. note becomes =SUM(A1:A2) (apostrophe removed) | MUST |
| R71 | E note | Note starting with an ordinary apostrophe | READY. note stays 'tis the season (apostrophe kept) | MUST |
| R72 | E note | Note =1+1 without an apostrophe | READY. note stays =1+1 | OBSERVE |
| R73 | E note | Arabic, Malayalam and emoji in the note | READY. all text intact | MUST |
| R74 | E note | Note mentions IMPS transfer, category Rent | READY. a normal expense (transfers are detected from the category only) | MUST |
| R75 | E note | Note made only of spaces | READY. note empty after trimming | OBSERVE |
| R76 | E note | Note that looks like HTML | READY. shown as plain text, nothing executes | MUST |
| R77 | F structure | Row with only 5 cells (no note, no source) | READY (lenient) or a clear 'too few columns' error | OBSERVE |
| R78 | F structure | Row with extra cells (unquoted comma in the note) | Ideal: warning 'too many columns'. Must not silently lose text | OBSERVE |
| R79 | F structure | Completely blank line follows | Skipped silently (not an error, not counted as a transaction) | MUST |
| R80 | F structure | Line made only of commas follows | Skipped as blank | OBSERVE |
| R81 | F structure | Header row repeated in the middle (merged exports) | Ideal: the repeated header is skipped with a note | OBSERVE |
| R82 | F structure | First of two identical rows | READY. identical rows inside one file are NOT duplicates of each other | MUST |
| R82 again | F structure | Second of two identical rows (exact copy of the previous row) | READY. both rows import (identical rows inside one file are not duplicates of each other) | MUST |
| R83 | F structure | Row with a different note but same date, amount and category | READY. not a duplicate (the note differs) | MUST |
| last line | F structure | TOTAL summary row at the very end | SKIPPED as a summary row, never imported | MUST |

### What to do with file 01

1. Open the preview. Check the chips (Ready, Duplicates, Errors, Transfers) against the table. Open the errors list: every ERROR row above should be there with a readable reason and the row position.
2. Import it. Check the new transactions in Home. Confirm: `Gadgets` and the emoji category were created, income rows never landed in an expense category and the other way round, the long note was cut, the future-dated row shows, nothing from the `Source` column is shown anywhere.
3. Import the same file again. Every row that was imported the first time must now show as a duplicate; errors stay errors.
4. Undo the import (it must ask first). Everything from the batch disappears; the category clean-up question appears for the categories this import created.
5. Export CSV and open it in a spreadsheet: notes with commas, quotes and newlines must survive, and the formula-guard apostrophe appears only on notes that start with = + - or @.

## Files 02 to 14: file-level cases

| File | What it tests | Expected |
|---|---|---|
| 02_generic_statement_preamble_balance_wallets.csv | Title lines above the header, a blank line, a Balance column, two wallets and two currencies, `dd/MM/yyyy` dates (some ambiguous like 03/11), parentheses and $ amounts, a blank-ish row, Total and Closing Balance rows | **MUST**: preamble skipped, header found; Balance column never used as the amount; Total, Closing Balance and the empty row skipped, not imported. 8 transactions: negative = expense, positive = income. Dates resolved as day-first (days 13, 15, 18 and 20 can only be day-first, which settles 03/11, 04/11, 05/11 and 12/11). A banner warns about 3 wallets and 2 currencies. **OBSERVE**: `-$ 30` and `(75.00)` parse correctly |
| 03_separate_income_expense_columns.csv | Separate Income and Expense columns plus Balance | **MUST**: Balance ignored. Row 1 income 3000, row 2 expense 1200. **OBSERVE** (recommended): both columns filled (row 3) = ERROR (ambiguous); both empty (row 4) = ERROR; expense `-30` = expense 30; income 0 with expense 15 = expense 15; `abc` in Income (row 7) = ERROR; Cashback 5 = income |
| 04a_arabic_headers_digits_utf8_bom.csv | Arabic headers, Arabic type words (دخل / مصروف), Arabic-Indic digits in dates, times and amounts, `٬` and `٫` separators, an invisible RTL mark, Arabic categories, one unknown Arabic category | **MUST**: columns detected from the Arabic headers, digits converted, amounts 45.50, 3000.00, 120, 800, 35. **OBSERVE**: `2026/11/08` (slashes, year first) parses; categories طعام, راتب, وقود, إيجار map to Food & Dining, Salary, Fuel, Rent, the unknown one is offered as a new category |
| 04b_arabic_windows1256.csv | Arabic text saved in Windows-1256 (typical Excel export) | **MUST**: the encoding is detected or can be switched in the preview selector; Arabic text reads correctly (no question marks or gibberish) once the right encoding is chosen |
| 04c_arabic_utf16le_bom.csv | Same content as UTF-16 LE with BOM | **MUST**: detected and read correctly |
| 05_semicolon_decimal_comma.csv | `;` delimiter, `1.234,56` and `3,80` amounts, `dd.MM.yyyy` dates | **MUST**: delimiter detected; amounts 1234.56, 3.80, 2500.00, 45.50. **OBSERVE**: `dd.MM.yyyy` recognised |
| 06_unknown_headers_german.csv | Headers the importer does not know (Datum, Beschreibung, Betrag, Kategorie) | **MUST**: nothing imported blindly. Either the columns are guessed from the data and shown, or the Change columns sheet opens. The user can always assign columns and import |
| 07_no_header_row.csv | No header row at all | **MUST**: the column mapping sheet is offered; no row is lost as a "header" |
| 08_balance_column_only.csv | Only Date, Description and Balance | **MUST**: 0 rows imported automatically; the mapping sheet opens; Balance is never chosen as the amount without the user's explicit choice |
| 09a_empty_file.csv | 0 bytes | **MUST**: a clear "file is empty" message, no crash |
| 09b_header_only.csv | Header and no rows | **MUST**: a clear "no transactions found" message, no crash |
| 10_fake_excel.xlsx | A zip container named .xlsx | **MUST**: "This is an Excel file. Open it and use Save As > CSV" message, nothing parsed |
| 11_over_limit_2001_rows.csv | 2,001 rows | **MUST**: refused with the 2,000-row limit message, nothing written, Import disabled |
| 12_tab_delimited.csv | Tab-delimited | **MUST**: delimiter detected, 2 rows read |
| 13_unclosed_quote.csv | A quote that is never closed on row 1 | **OBSERVE** (the dangerous one): a naive parser swallows the whole rest of the file into ONE huge note and imports a single 10.00 transaction, silently losing 3 rows. **Ideal**: the importer notices (a cell that is huge and contains line breaks and date-like text) and shows a clear error such as "possible unclosed quote near row 1". It must not silently import one transaction |
| 14_stray_quotes.csv | A stray `"` inside unquoted text (`5" pipe`), a quoted word inside text, a properly escaped quote | **OBSERVE**: all 3 rows read with their amounts 11, 12, 13 and the note text intact (or a clear warning) |

## How to judge "perfect"

1. **No silent loss.** Rows read = Ready + Duplicates + Errors + Skipped (blank, summary, repeated header, transfers). The preview should be able to show where every line went.
2. **No silent guess.** Anything ambiguous (type, date format, amount, columns) is shown to the user or becomes a clear error. It is never turned into a plausible wrong value.
3. **Every error has a reason in plain words and a row position.**
4. **The user's data is never changed on the way in**, except documented cleanups (trim, the 500-character limit, the formula-guard apostrophe).
5. **Undo removes exactly the batch and asks first.**
