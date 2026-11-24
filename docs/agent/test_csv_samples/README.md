# Synthetic CSV Test Fixtures & Samples

This directory contains 10 standardized synthetic CSV test files used to verify the Buddy CSV import engine against diverse global banking exports.

| File | Format Description | Delimiter | Encoding | Key Verification Target |
|:---|:---|:---|:---|:---|
| `format_1_buddy_standard.csv` | Buddy Standard Schema | Comma (`,`) | UTF-8 | Baseline Buddy export parsing |
| `format_2_signed_amount_ddmmyyyy.csv` | Signed Amount with DD/MM/YYYY | Comma (`,`) | UTF-8 | Sign-based type inference (neg = expense) |
| `format_3_separate_income_expense.csv` | Separate Income & Expense columns | Comma (`,`) | UTF-8 | Two-column amount & type resolution |
| `format_4_debit_credit_type_words.csv` | Debit / Credit flow keywords | Comma (`,`) | UTF-8 | Keyword classification |
| `format_5_arabic_windows1256.csv` | Arabic headers & notes | Comma (`,`) | Windows-1256 | Legacy Windows codepage auto-detection |
| `format_6_arabic_utf8_bom.csv` | Arabic headers & notes with UTF-8 BOM | Comma (`,`) | UTF-8 BOM | Byte order mark stripping & Arabic resolution |
| `format_7_semicolon_comma_decimals.csv` | European semicolon & comma decimal | Semicolon (`;`) | UTF-8 | European decimal & separator handling |
| `format_8_preamble_and_totals.csv` | Preamble metadata + trailing total | Comma (`,`) | UTF-8 | Preamble skipping (first 10 rows) & total row filtering |
| `format_9_headerless.csv` | No headers (raw transaction data) | Comma (`,`) | UTF-8 | Cell-type heuristic column inference |
| `format_10_sample_excel.xlsx` | Excel binary workbook (`.xlsx`) | Binary ZIP | Binary | Clean user-facing rejection (`CsvExcelFileException`) |

## Generator Script
To regenerate these sample files, run:
```bash
dart run tool/generate_sample_csvs.dart
```
