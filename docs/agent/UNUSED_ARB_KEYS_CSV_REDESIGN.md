# Unused Legacy CSV ARB Keys (Preserved, Not Deleted)

Following the l10n rule (never delete ARB keys during a feature redesign so existing translations/branches are never broken), the keys below are currently unreferenced by `lib/` after the CSV Import Redesign.

Total unreferenced CSV/import keys: **35**

| Key | English Value |
|:---|:---|
| `csv_export_success` | `{count, plural, =1{Exported 1 transaction} other{Exported {count} transactions}}` |
| `csv_excel_file_unsupported` | `This is an Excel file. Open it and use Save As > CSV, then import the CSV.` |
| `csv_import_format_other` | `Other CSV file` |
| `csv_import_ready_count` | `{count, plural, =1{1 ready} other{{count} ready}}` |
| `csv_import_errors_count` | `{count, plural, =1{1 error} other{{count} errors}}` |
| `csv_import_transfers_skipped` | `{count, plural, =1{1 transfer skipped} other{{count} transfers skipped}}` |
| `csv_import_duplicates_title` | `Skipped duplicates ({count})` |
| `csv_import_duplicates_toggle` | `Import duplicates anyway` |
| `csv_import_transfers_toggle` | `Import transfers anyway` |
| `csv_import_errors_title` | `Rows with errors ({count})` |
| `csv_import_preview_header` | `Preview (First {shown} of {total} rows)` |
| `csv_import_category_mapping_button` | `Map Categories` |
| `csv_import_change_columns_button` | `Change columns` |
| `csv_import_writes_count` | `Writes to perform: {count}` |
| `csv_import_preview_mode_notice` | `Import preview mode (Stage B2). No data has been written.` |
| `csv_import_multi_wallet_warning` | `This file contains {count} wallets/accounts. All transactions will be imported into your single Buddy account.` |
| `csv_import_multi_currency_warning` | `This file contains {count} currencies. All transactions will be imported into your current currency.` |
| `csv_import_cat_create_new` | `Create new "{name}"` |
| `csv_import_cancel_confirm_title` | `Cancel Import?` |
| `csv_import_cancel_confirm_message` | `Are you sure you want to stop importing? Any transactions already saved will remain in your account and can be undone.` |
| `csv_import_cancel_confirm_yes` | `Cancel Import` |
| `csv_import_cancel_confirm_no` | `Continue Importing` |
| `csv_import_undo_title` | `Undo Import` |
| `csv_import_quota_warning` | `Large imports may consume significant daily Firebase quota` |
| `csv_import_reconciliation_summary` | `{total} rows read: {ready} ready, {duplicates} duplicates, {errors} errors, {skipped} skipped` |
| `csv_import_reconciliation_tap_hint` | `Tap to view skipped rows and reasons` |
| `csv_import_skipped_sheet_title` | `Skipped Rows ({count})` |
| `csv_import_skipped_transfer` | `Transfer (excluded by default)` |
| `csv_import_other_default_notice` | `{count, plural, =1{1 row had no category and will import as Other} other{{count} rows had no category and will import as Other}}` |
| `csv_import_save_rejected_button_short` | `Save rejected` |
| `csv_import_treat_as_expense` | `Treat these {count} rows as expense` |
| `csv_import_treat_as_expense_short` | `Treat {count} as expense` |
| `csv_import_treat_as_income` | `Treat these {count} rows as income` |
| `csv_import_treat_as_income_short` | `Treat {count} as income` |
| `csv_import_unclosed_quote_banner` | `Possible unclosed quote detected. Check the errors list before importing.` |
