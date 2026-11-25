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

Header: `Date,Time,Type,Category,Amount,Note,Source`. It has {{LAST}} numbered rows (R01 to R{{LAST}}). The row R82 appears twice on purpose, and the file also contains a repeated header line, a blank line, a commas-only line and a TOTAL row at the very end, so you will see a few more lines than ids.

{{MAIN_TABLE}}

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
