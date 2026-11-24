# New v17.6.0 Feature ARB Keys

This document explicitly lists the **99** new message keys introduced in Buddy v17.6.0 (Phase 1 Infrastructure, Phase 2 CSV Import/Export, and Phase 3 Language Picker).

`tool/verify_english_arb.dart` reads this exact list. Any ARB key NOT present in this file MUST match legacy code on commit `f918024` (`main`) verbatim, preventing any regression or typo from hiding behind a prefix matcher.

---

## 1. Common & Infrastructure Keys (3 keys)
- `common_loading`: "Loading..."
- `common_error`: "Error"
- `common_retry`: "Retry"

---

## 2. Language Picker & Onboarding Step 0 (8 keys)
- `lang_picker_title`: "Select Language"
- `lang_picker_subtitle`: "Choose your preferred language for the app"
- `lang_picker_continue`: "Continue"
- `settings_language`: "Language"
- `settings_language_subtitle`: "Change the app display language"
- `onboarding_step0_headline`: "Choose language"
- `onboarding_step0_body`: "Select your preferred language to get started with Buddy."
- `settings_undo_import_failed`: "Failed to undo import: {error}"

---

## 3. CSV Export Keys (11 keys)
- `settings_export_csv`: "Export CSV"
- `settings_export_csv_subtitle`: "Export transactions to an RFC-4180 CSV file"
- `csv_export_title`: "Export CSV"
- `csv_export_range_all`: "All time"
- `csv_export_range_this_month`: "This month"
- `csv_export_range_custom`: "Custom date range"
- `csv_export_select_range`: "Select date range"
- `csv_export_empty`: "No transactions found to export"
- `csv_export_success`: "{count, plural, =1{Exported 1 transaction} other{Exported {count} transactions}}"
- `csv_export_share_subject`: "Buddy Transactions Export"
- `csv_export_share_text`: "Exported {count} transactions from Buddy"
- `csv_export_err_prefix`: "Export error: {error}"

---

## 4. CSV Import Configuration & Parser Keys (22 keys)
- `settings_import_csv`: "Import CSV"
- `settings_import_csv_subtitle`: "Import transactions from a CSV file"
- `csv_import_title`: "Import Transactions"
- `csv_import_empty_file`: "Selected CSV file is empty"
- `csv_import_row_limit_exceeded`: "File contains {count} rows. Maximum allowed per import is {limit} rows."
- `csv_import_format`: "File format"
- `csv_import_encoding`: "Encoding"
- `csv_import_delimiter`: "Delimiter"
- `csv_import_date_format`: "Date format"
- `csv_import_format_buddy`: "Buddy Backup"
- `csv_import_format_other_csv`: "Other CSV format"
- `csv_import_format_generic`: "Generic CSV"
- `csv_import_delimiter_comma`: "Comma (,)"
- `csv_import_delimiter_semicolon`: "Semicolon (;)"
- `csv_import_delimiter_tab`: "Tab"
- `csv_import_delimiter_pipe`: "Pipe (|)"
- `csv_import_date_auto`: "Auto detect"
- `csv_import_date_day_first`: "DD/MM/YYYY"
- `csv_import_date_month_first`: "MM/DD/YYYY"
- `csv_import_encoding_utf8`: "UTF-8"
- `csv_import_encoding_windows1256`: "Arabic (Windows-1256)"
- `csv_import_encoding_windows1252`: "Western (Windows-1252)"
- `csv_import_encoding_utf16`: "UTF-16"

---

## 5. CSV Preview, Warnings, & Category Mapping Keys (23 keys)
- `csv_import_ready_count`: "{count} ready"
- `csv_import_duplicates_count`: "{count} duplicates"
- `csv_import_errors_count`: "{count} errors"
- `csv_import_transfers_skipped`: "{count} transfers skipped"
- `csv_import_duplicates_title`: "{count} duplicate transactions detected"
- `csv_import_duplicates_toggle`: "Skip duplicate transactions"
- `csv_import_errors_title`: "{count} rows with errors will be skipped"
- `csv_import_preview_header`: "Preview ({showing} of {total} transactions)"
- `csv_import_category_mapping_title`: "Category Mapping"
- `csv_import_category_mapping_button`: "Map Categories"
- `csv_import_category_mapping_subtitle`: "Map categories from your CSV to Buddy categories"
- `csv_import_writes_count`: "{count, plural, =1{1 write} other{{count} writes}}"
- `csv_import_button`: "Import {count} transactions"
- `csv_import_preview_mode_notice`: "Preview mode — no data has been saved yet"
- `csv_import_multi_wallet_warning`: "Multiple wallets detected ({count}). All transactions will be imported into your active wallet."
- `csv_import_multi_currency_warning`: "Multiple currencies detected ({count}). Transactions will be saved with their original amounts."
- `csv_import_row_number`: "Row {number}"
- `csv_import_cat_mapping_expense_section`: "Expense Categories"
- `csv_import_cat_mapping_income_section`: "Income Categories"
- `csv_import_cat_create_new`: "Create new category"
- `csv_import_cat_status_exact`: "Exact"
- `csv_import_cat_status_alias`: "Matched"
- `csv_import_cat_status_unmatched`: "Unmatched"
- `csv_import_no_categories_type`: "No categories found for this type"

---

## 6. CSV Commit, Progress, Cancellation, & Undo Keys (32 keys)
- `settings_undo_import`: "Undo Import"
- `settings_undo_import_subtitle`: "Remove transactions from a recent import"
- `csv_import_progress_title`: "Importing transactions..."
- `csv_import_progress_status`: "{completed} of {total} imported"
- `csv_import_progress_offline`: "Working offline. Changes will sync when connected."
- `csv_import_cancel_button`: "Cancel Import"
- `csv_import_cancel_confirm_title`: "Cancel import?"
- `csv_import_cancel_confirm_message`: "Transactions already saved will remain in your account. You can undo them later from Settings."
- `csv_import_cancel_confirm_yes`: "Yes, cancel"
- `csv_import_cancel_confirm_no`: "Continue importing"
- `csv_import_success_title`: "Import complete"
- `csv_import_success_message`: "Successfully imported {count, plural, =1{1 transaction} other{{count} transactions}}"
- `csv_import_success_offline_message`: "{count, plural, =1{1 transaction saved} other{{count} transactions saved}} locally. Will sync when online."
- `csv_import_cancelled_message`: "Import stopped. {count, plural, =1{1 transaction was} other{{count} transactions were}} saved."
- `csv_import_undo_action`: "Undo"
- `csv_import_undo_title`: "Undo Import"
- `csv_import_undo_confirm_title`: "Undo this import?"
- `csv_import_undo_confirm_message`: "This will delete {count, plural, =1{1 transaction} other{{count} transactions}} added during this import."
- `csv_import_undo_delete_categories`: "Also delete newly created categories"
- `csv_import_undo_success`: "Successfully deleted {count, plural, =1{1 transaction} other{{count} transactions}}"
- `csv_import_undo_already_undone`: "This import was already undone."
- `csv_import_no_batches_to_undo`: "No recent imports to undo."
- `csv_import_select_batch_to_undo`: "Select an import to undo"
- `csv_import_quota_warning`: "Daily write quota is low. Importing may be paused if limit is reached."
- `csv_import_err_prefix`: "Import error: {error}"
- `csv_import_failed_msg`: "Import failed: {message}"
- `csv_import_btn_keep_saved`: "Keep saved"
- `csv_import_btn_undo_now`: "Undo now"
- `csv_import_undo_failed`: "Undo failed: {error}"
