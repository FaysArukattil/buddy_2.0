// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => 'Save';

  @override
  String get common_cancel => 'Cancel';

  @override
  String get common_delete => 'Delete';

  @override
  String get common_edit => 'Edit';

  @override
  String get common_done => 'Done';

  @override
  String get common_ok => 'OK';

  @override
  String get common_close => 'Close';

  @override
  String get common_add => 'Add';

  @override
  String get common_back => 'Back';

  @override
  String get common_loading => 'Loading…';

  @override
  String get common_error => 'Something went wrong. Please try again.';

  @override
  String get common_retry => 'Retry';

  @override
  String get common_confirm => 'Confirm';

  @override
  String get lang_picker_title => 'Choose language';

  @override
  String get lang_picker_subtitle => 'You can change this anytime in Settings.';

  @override
  String get lang_picker_continue => 'Continue';

  @override
  String get settings_language => 'Language';

  @override
  String get settings_language_subtitle => 'Select app display language';

  @override
  String get settings_export_csv => 'Export CSV';

  @override
  String get settings_export_csv_subtitle =>
      'Export transactions to an RFC-4180 CSV file';

  @override
  String get csv_export_title => 'Export CSV';

  @override
  String get csv_export_range_all => 'All time';

  @override
  String get csv_export_range_this_month => 'This month';

  @override
  String get csv_export_range_custom => 'Custom date range';

  @override
  String get csv_export_select_range => 'Select date range';

  @override
  String get csv_export_empty => 'No transactions found to export';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Exported $count transactions',
      one: 'Exported 1 transaction',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject => 'Buddy Transactions Export';

  @override
  String csv_export_share_text(int count) {
    return 'Exported $count transactions from Buddy';
  }

  @override
  String get settings_import_csv => 'Import CSV';

  @override
  String get settings_import_csv_subtitle =>
      'Import from Buddy, Money Lover, or generic CSV';

  @override
  String get csv_import_title => 'Import CSV';

  @override
  String get csv_import_empty_file => 'The selected file is empty.';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return 'File contains $count rows, which exceeds the safe limit of $max rows.';
  }

  @override
  String get csv_import_format => 'Format';

  @override
  String get csv_import_encoding => 'Encoding';

  @override
  String get csv_import_delimiter => 'Delimiter';

  @override
  String get csv_import_date_format => 'Date format';

  @override
  String get csv_import_format_buddy => 'Buddy';

  @override
  String get csv_import_format_money_lover => 'Money Lover';

  @override
  String get csv_import_format_generic => 'Generic';

  @override
  String get csv_import_delimiter_comma => 'Comma (,)';

  @override
  String get csv_import_delimiter_semicolon => 'Semicolon (;)';

  @override
  String get csv_import_delimiter_tab => 'Tab';

  @override
  String get csv_import_delimiter_pipe => 'Pipe (|)';

  @override
  String get csv_import_date_auto => 'Auto';

  @override
  String get csv_import_date_day_first => 'DD/MM/YYYY';

  @override
  String get csv_import_date_month_first => 'MM/DD/YYYY';

  @override
  String get csv_import_encoding_utf8 => 'UTF-8';

  @override
  String get csv_import_encoding_windows1256 => 'Windows-1256 (Arabic)';

  @override
  String get csv_import_encoding_windows1252 => 'Windows-1252 (Western)';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ready',
      one: '1 ready',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count duplicates',
      one: '1 duplicate',
    );
    return '$_temp0';
  }

  @override
  String csv_import_errors_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count errors',
      one: '1 error',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transfers skipped',
      one: '1 transfer skipped',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return 'Skipped duplicates ($count)';
  }

  @override
  String get csv_import_duplicates_toggle => 'Import duplicates anyway';

  @override
  String csv_import_errors_title(int count) {
    return 'Rows with errors ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return 'Preview (First $shown of $total rows)';
  }

  @override
  String get csv_import_category_mapping_title => 'Category Mapping';

  @override
  String get csv_import_category_mapping_button => 'Map Categories';

  @override
  String get csv_import_category_mapping_subtitle =>
      'Map source categories to Buddy categories';

  @override
  String csv_import_writes_count(int count) {
    return 'Writes to perform: $count';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
    );
    return 'Import $_temp0';
  }

  @override
  String get csv_import_preview_mode_notice =>
      'Import preview mode (Stage B2). No data has been written.';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return 'This file contains $count wallets/accounts. All transactions will be imported into your single Buddy account.';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return 'This file contains $count currencies. All transactions will be imported into your current currency.';
  }

  @override
  String csv_import_row_number(int number) {
    return 'Row $number';
  }

  @override
  String get csv_import_cat_mapping_expense_section => 'Expense Categories';

  @override
  String get csv_import_cat_mapping_income_section => 'Income Categories';

  @override
  String csv_import_cat_create_new(String name) {
    return 'Create new \"$name\"';
  }

  @override
  String get csv_import_cat_status_exact => 'Exact';

  @override
  String get csv_import_cat_status_alias => 'Matched';

  @override
  String get csv_import_cat_status_unmatched => 'Unmatched';

  @override
  String get settings_undo_import => 'Undo Import';

  @override
  String get settings_undo_import_subtitle =>
      'Revert recent CSV imports and remove imported transactions';

  @override
  String get csv_import_progress_title => 'Importing Transactions';

  @override
  String csv_import_progress_status(int completed, int total) {
    return 'Importing $completed of $total transactions...';
  }

  @override
  String get csv_import_progress_offline =>
      'Saved on this device, will sync when online';

  @override
  String get csv_import_cancel_button => 'Cancel';

  @override
  String get csv_import_cancel_confirm_title => 'Cancel Import?';

  @override
  String get csv_import_cancel_confirm_message =>
      'Are you sure you want to stop importing? Any transactions already saved will remain in your account and can be undone.';

  @override
  String get csv_import_cancel_confirm_yes => 'Cancel Import';

  @override
  String get csv_import_cancel_confirm_no => 'Continue Importing';

  @override
  String get csv_import_success_title => 'Import Complete';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
    );
    return 'Successfully imported $_temp0';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
    );
    return '$_temp0 saved locally. Will sync when online.';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions were',
      one: '1 transaction was',
    );
    return 'Import cancelled. $_temp0 saved.';
  }

  @override
  String get csv_import_undo_action => 'Undo';

  @override
  String get csv_import_undo_title => 'Undo Import';

  @override
  String get csv_import_undo_confirm_title => 'Delete Imported Transactions?';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return 'Are you sure you want to delete $count transactions imported on $date? Any edits made to them will also be permanently deleted.';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return 'Also delete unused categories created during this import ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count imported transactions',
      one: '1 imported transaction',
    );
    return 'Successfully deleted $_temp0';
  }

  @override
  String get csv_import_undo_already_undone =>
      'This import batch has already been undone';

  @override
  String get csv_import_no_batches_to_undo =>
      'No recent imports available to undo';

  @override
  String get csv_import_select_batch_to_undo => 'Select an Import to Undo';

  @override
  String get csv_import_quota_warning =>
      'Large imports may consume significant daily Firebase quota';
}
