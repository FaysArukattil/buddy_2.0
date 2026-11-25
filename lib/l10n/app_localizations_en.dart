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
  String get settings_title => 'Settings';

  @override
  String get settings_subtitle => 'Make Buddy work your way';

  @override
  String get settings_chip_autodetect => 'Auto-detect';

  @override
  String get settings_chip_on => 'On';

  @override
  String get settings_chip_off => 'Off';

  @override
  String get settings_chip_theme => 'Theme';

  @override
  String get settings_section_appearance => 'Appearance';

  @override
  String get settings_section_currency_region => 'Currency & region';

  @override
  String get settings_country_currency_title => 'Country & currency';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol  (display only — amounts not converted)';
  }

  @override
  String get settings_non_india_tip_active =>
      'For automatic tracking, turn on transaction alerts in your bank app. Buddy will detect them automatically.';

  @override
  String get settings_non_india_tip_pending =>
      'Automatic detection is rolling out gradually for your country. Add transactions manually for now — it will activate when ready.';

  @override
  String get settings_section_home_balance => 'Home balance';

  @override
  String get settings_home_balance_debts_title => 'Include lending & borrowing';

  @override
  String get settings_home_balance_debts_sub_on =>
      'Debts count toward your balance';

  @override
  String get settings_home_balance_debts_sub_off =>
      'Debts are tracked separately';

  @override
  String get settings_section_smart_tracking => 'Smart tracking';

  @override
  String get settings_smart_tracking_title => 'Track bank notifications';

  @override
  String get settings_smart_tracking_subtitle =>
      'Auto-record incoming transactions';

  @override
  String get settings_battery_optimization_title =>
      'Disable battery optimization';

  @override
  String get settings_battery_optimization_subtitle =>
      'Keeps detection reliable in background';

  @override
  String get settings_autostart_title => 'Enable autostart access';

  @override
  String get settings_autostart_subtitle =>
      'Required on Vivo, Xiaomi, Oppo & Samsung';

  @override
  String get settings_snack_auto_detect_enabled => 'Auto-detection enabled!';

  @override
  String get settings_snack_auto_detect_disabled => 'Auto-detection disabled';

  @override
  String settings_snack_error_toggle(String error) {
    return 'Error: $error';
  }

  @override
  String get settings_section_data => 'Data';

  @override
  String get settings_clear_today_title => 'Clear today\'s data';

  @override
  String get settings_clear_today_subtitle =>
      'Delete records logged today only';

  @override
  String get settings_clear_today_dialog_title => 'Clear Today\'s Data?';

  @override
  String get settings_clear_today_dialog_msg =>
      'This will delete all transactions from today. This cannot be undone.';

  @override
  String settings_snack_deleted_today(int count) {
    return 'Deleted $count transaction(s) from today';
  }

  @override
  String get settings_clear_month_title => 'Clear this month';

  @override
  String get settings_clear_month_subtitle =>
      'Delete records logged this month';

  @override
  String get settings_clear_month_dialog_title => 'Clear This Month\'s Data?';

  @override
  String get settings_clear_month_dialog_msg =>
      'This will delete all transactions from this month. This cannot be undone.';

  @override
  String settings_snack_deleted_month(int count) {
    return 'Deleted $count transaction(s) from this month';
  }

  @override
  String get settings_clear_all_title => 'Clear all data';

  @override
  String get settings_clear_all_subtitle =>
      'Permanently wipe every transaction';

  @override
  String get settings_clear_all_dialog_title => 'Clear All Data?';

  @override
  String get settings_clear_all_dialog_msg =>
      'This will delete ALL transactions permanently. This cannot be undone.';

  @override
  String get settings_snack_all_data_cleared => 'All data cleared';

  @override
  String settings_undo_import_failed(String error) {
    return 'Undo failed: $error';
  }

  @override
  String get settings_section_help_support => 'Help & support';

  @override
  String get settings_rate_play_title => 'Rate on Google Play';

  @override
  String get settings_rate_play_subtitle =>
      'Share a review & rating on Play Store';

  @override
  String get settings_report_bug_title => 'Report a bug';

  @override
  String get settings_report_bug_subtitle =>
      'Email diagnostics directly to developer';

  @override
  String get settings_request_feature_title => 'Request a feature';

  @override
  String get settings_request_feature_subtitle =>
      'Share your ideas to improve Buddy';

  @override
  String get settings_buy_chai_title => 'Buy the developer a chai ☕';

  @override
  String get settings_buy_chai_subtitle => 'Support Buddy\'s development';

  @override
  String get settings_privacy_policy_title => 'Privacy policy';

  @override
  String get settings_privacy_policy_subtitle =>
      'How Buddy protects your data & notifications';

  @override
  String get settings_terms_title => 'Terms of service';

  @override
  String get settings_terms_subtitle => 'Application terms and conditions';

  @override
  String get settings_section_account => 'Account';

  @override
  String get settings_save_account_title => 'Sign In / Save Account';

  @override
  String get settings_save_account_subtitle =>
      'Preserve all your guest data permanently';

  @override
  String get settings_sign_out_title => 'Sign out';

  @override
  String get settings_sign_out_subtitle => 'Safely sign out of your account';

  @override
  String get settings_delete_account_title => 'Delete account';

  @override
  String get settings_delete_account_subtitle =>
      'Permanently remove account & cloud data';

  @override
  String get settings_action_msg_wait => 'Please wait...';

  @override
  String get settings_action_msg_wait_moment => 'Please wait a moment...';

  @override
  String get settings_logout_dialog_title => 'Log Out?';

  @override
  String get settings_logout_dialog_msg =>
      'You will need to sign in again to access your data.';

  @override
  String get settings_btn_logout => 'Log Out';

  @override
  String get settings_action_msg_logging_out => 'Logging out...';

  @override
  String get settings_delete_account_dialog_title => 'Delete Account?';

  @override
  String get settings_delete_account_dialog_msg =>
      'This will permanently delete your account and ALL your data (transactions, categories, debts, settings). This action CANNOT be undone.';

  @override
  String get settings_action_msg_deleting => 'Deleting account...';

  @override
  String get settings_snack_account_deleted => 'Account deleted successfully';

  @override
  String get settings_reauth_dialog_title => 'Verification Required';

  @override
  String get settings_reauth_dialog_msg =>
      'Google requires identity verification to delete your account. Would you like to verify with Google now?';

  @override
  String get settings_btn_verify_delete => 'Verify & Delete';

  @override
  String get settings_snack_deletion_cancelled => 'Account deletion cancelled.';

  @override
  String get settings_action_msg_verifying_identity => 'Verifying identity...';

  @override
  String get settings_snack_google_cancelled =>
      'Google verification cancelled. Account was not deleted.';

  @override
  String get settings_action_msg_verifying_password => 'Verifying password...';

  @override
  String get settings_snack_incorrect_password =>
      'Incorrect password. Account not deleted.';

  @override
  String get settings_btn_cancel => 'Cancel';

  @override
  String get settings_btn_delete => 'Delete';

  @override
  String get settings_btn_confirm => 'Confirm';

  @override
  String get settings_type_delete_title => 'Final Confirmation';

  @override
  String get settings_type_delete_prefix => 'Type ';

  @override
  String get settings_type_delete_keyword => 'DELETE';

  @override
  String get settings_type_delete_suffix =>
      ' to permanently remove your account and all data.';

  @override
  String get settings_type_delete_hint => 'DELETE';

  @override
  String get settings_btn_delete_forever => 'Delete Forever';

  @override
  String get settings_password_dialog_title => 'Re-enter Password';

  @override
  String get settings_password_dialog_msg =>
      'For security, please re-enter your password to confirm account deletion.';

  @override
  String get settings_password_dialog_hint => 'Password';

  @override
  String settings_footer_version(String version) {
    return 'Buddy $version';
  }

  @override
  String get settings_footer_tagline =>
      'Crafted for effortless personal finance';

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
  String get csv_export_saved_title => 'Saved to Downloads';

  @override
  String csv_export_saved_message(String fileName) {
    return 'Saved to Downloads as $fileName';
  }

  @override
  String get common_share => 'Share';

  @override
  String get settings_import_csv => 'Import CSV file';

  @override
  String get settings_import_csv_subtitle =>
      'Import transactions from a CSV file';

  @override
  String get csv_import_title => 'Import CSV';

  @override
  String get csv_import_empty_file => 'The selected file is empty.';

  @override
  String get csv_excel_file_unsupported =>
      'This is an Excel file. Open it and use Save As > CSV, then import the CSV.';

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
  String get csv_import_format_autodetect => 'Auto-detect';

  @override
  String get csv_import_format_buddy => 'Buddy export';

  @override
  String get csv_import_format_other => 'Other CSV file';

  @override
  String get csv_import_format_generic => 'Other CSV file';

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
  String csv_import_transfers_title(int count) {
    return 'Skipped transfers ($count)';
  }

  @override
  String get csv_import_transfers_toggle => 'Import transfers anyway';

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
  String get csv_import_column_mapping_title => 'Column Mapping';

  @override
  String get csv_import_change_columns_button => 'Change columns';

  @override
  String get csv_import_column_col_date => 'Date';

  @override
  String get csv_import_column_col_time => 'Time';

  @override
  String get csv_import_column_col_amount => 'Amount';

  @override
  String get csv_import_column_col_income => 'Income amount';

  @override
  String get csv_import_column_col_expense => 'Expense amount';

  @override
  String get csv_import_column_col_type => 'Type';

  @override
  String get csv_import_column_col_category => 'Category';

  @override
  String get csv_import_column_col_note => 'Note';

  @override
  String get csv_import_column_col_wallet => 'Wallet / Account (ignored)';

  @override
  String get csv_import_column_col_currency => 'Currency (ignored)';

  @override
  String get csv_import_column_col_ignore => 'Ignore';

  @override
  String get csv_import_column_apply => 'Apply column mapping';

  @override
  String get csv_import_column_required_error =>
      'Please select Date and Amount (or separate Income/Expense) columns';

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

  @override
  String get common_skip => 'Skip';

  @override
  String get common_continue => 'Continue';

  @override
  String get common_now => 'now';

  @override
  String get common_just_now => 'Just now';

  @override
  String get common_not_now => 'Not now';

  @override
  String get auth_already_have_account => 'Already have an account?  ';

  @override
  String get auth_sign_in => 'Sign in';

  @override
  String get onboarding_step0_headline => 'Choose your language';

  @override
  String get onboarding_step0_body =>
      'You can change this anytime in Settings.';

  @override
  String get onboarding_step1_headline =>
      'Where are you based?\nChoose your currency.';

  @override
  String get onboarding_step1_body =>
      'Auto-tracking and money symbols will be tuned specifically for your country.';

  @override
  String get onboarding_step2_headline => 'Your spending\nlogs itself.';

  @override
  String get onboarding_step2_body =>
      'Pay with any bank or wallet as usual. Buddy spots the payment alert and logs it for you.';

  @override
  String get onboarding_step3_headline => 'We never read\nyour OTPs.';

  @override
  String get onboarding_step3_body =>
      'Alerts are filtered on your phone. Bank OTPs and personal chats are ignored.';

  @override
  String onboarding_step4_headline(String symbol) {
    return 'Every pro tool.\n${symbol}0 forever.';
  }

  @override
  String get onboarding_step4_body =>
      'Heatmaps, category insights and friend-debt tracking are unlocked from day one.';

  @override
  String get onboarding_step4_cta => 'Start tracking free';

  @override
  String get onboarding_footer_free_forever =>
      'Free forever. No ads. Private by design.';

  @override
  String get onboarding_permission_title => 'Allow notification access';

  @override
  String get onboarding_permission_body =>
      'Buddy reads bank and UPI payment alerts on your phone to log expenses for you. OTPs and personal chats are ignored, and you can turn it off anytime in Settings.';

  @override
  String get onboarding_permission_allow => 'Allow & continue';

  @override
  String get onboarding_stage_bank_alert => 'Bank alert';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return 'Paid $amount to $merchant via $channel';
  }

  @override
  String get onboarding_categorized_and_logged => 'Categorized and logged';

  @override
  String get onboarding_reading_alert => 'Reading the alert…';

  @override
  String get onboarding_filter_active_title => 'On-device filter active';

  @override
  String get onboarding_filter_active_subtitle =>
      'Only payment alerts are used. Nothing else.';

  @override
  String get onboarding_sample_otp_title => 'Your login OTP is 482910';

  @override
  String get onboarding_sample_otp_sub => 'OTP and password SMS';

  @override
  String get onboarding_badge_ignored => 'IGNORED';

  @override
  String get onboarding_sample_chat_title => 'Hey, are we meeting for lunch?';

  @override
  String get onboarding_sample_chat_sub => 'Personal chat';

  @override
  String get onboarding_sample_bank_sub => 'Verified bank transaction alert';

  @override
  String get onboarding_badge_logged => 'LOGGED';

  @override
  String get onboarding_tab_heatmaps => 'Heatmaps';

  @override
  String get onboarding_tab_borrow_lend => 'Borrow & Lend';

  @override
  String get onboarding_tab_categories => 'Categories';

  @override
  String onboarding_heatmap_title(String month) {
    return '$month spend heatmap';
  }

  @override
  String get onboarding_heatmap_daily_avg => 'Daily avg';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return 'Peak ($monthShort 5)';
  }

  @override
  String get onboarding_debt_tracker_title => 'Borrow & Lend Tracker';

  @override
  String get onboarding_sample_debt_sub => 'Lent • Dinner bill split';

  @override
  String get onboarding_sample_debt_due => 'Due in 3 days';

  @override
  String get onboarding_sample_debt_settle => '1-Tap Settle';

  @override
  String get onboarding_top_categories_title => 'Top Spending Categories';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return '$symbol$amount total';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return '$pct% of total • $count transactions';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return '${symbol}0 / forever';
  }

  @override
  String get onboarding_no_subscriptions => 'No subscriptions. No ads.';

  @override
  String get onboarding_pro_unlocked =>
      'Every pro feature unlocked from day one.';

  @override
  String get onboarding_country_title =>
      'Where are you based?\nChoose your currency.';

  @override
  String get onboarding_country_search_hint =>
      'Search 195+ countries or currencies...';

  @override
  String get onboarding_country_no_match => 'No matching country found';

  @override
  String get onboarding_country_no_match_hint =>
      'Tap \"Other\" in chips above or check spelling';

  @override
  String onboarding_country_private_badge(String symbol) {
    return '100% Private • No Bank Login • ${symbol}0 Forever';
  }

  @override
  String get onboarding_pride_title_in => 'Proudly Tuned for India 🇮🇳';

  @override
  String get onboarding_pride_title_ae => 'Optimized for UAE 🇦🇪';

  @override
  String get onboarding_pride_title_us => 'Built for United States 🇺🇸';

  @override
  String get onboarding_pride_title_gb => 'Tuned for United Kingdom 🇬🇧';

  @override
  String get onboarding_pride_title_sa => 'Proudly Made for Saudi Arabia 🇸🇦';

  @override
  String get onboarding_pride_title_ca => 'Tuned for Canada 🇨🇦';

  @override
  String get onboarding_pride_title_au => 'Optimized for Australia 🇦🇺';

  @override
  String get onboarding_pride_title_sg => 'Tuned for Singapore 🇸🇬';

  @override
  String get onboarding_pride_title_pk => 'Tuned for Pakistan 🇵🇰';

  @override
  String get onboarding_pride_title_bd => 'Tuned for Bangladesh 🇧🇩';

  @override
  String get onboarding_pride_title_ng => 'Tuned for Nigeria 🇳🇬';

  @override
  String get onboarding_pride_title_ke => 'Tuned for Kenya 🇰🇪';

  @override
  String get onboarding_pride_title_de => 'Optimized for Germany 🇩🇪';

  @override
  String get onboarding_pride_title_fr => 'Optimized for France 🇫🇷';

  @override
  String get onboarding_pride_title_jp => 'Tuned for Japan 🇯🇵';

  @override
  String get onboarding_pride_title_br => 'Tuned for Brazil 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return 'Tuned for $name $flag';
  }

  @override
  String get onboarding_pride_sub_in =>
      'Auto-detects UPI & 40+ Indian banks in ₹ (INR)';

  @override
  String get onboarding_pride_sub_ae =>
      'Auto-detects ENBD, ADCB, FAB & cards in AED';

  @override
  String get onboarding_pride_sub_us =>
      'Auto-detects Chase, BoA, Amex & Apple Pay in \$';

  @override
  String get onboarding_pride_sub_gb =>
      'Auto-detects Monzo, Barclays, Revolut & cards in £';

  @override
  String get onboarding_pride_sub_sa =>
      'Auto-detects Al Rajhi, SNB, Riyad & mada in SAR';

  @override
  String get onboarding_pride_sub_ca =>
      'Auto-detects RBC, TD, Scotiabank & Interac in CA\$';

  @override
  String get onboarding_pride_sub_au =>
      'Auto-detects CommBank, ANZ, NAB & cards in A\$';

  @override
  String get onboarding_pride_sub_sg =>
      'Auto-detects DBS, OCBC, UOB & PayNow in S\$';

  @override
  String get onboarding_pride_sub_pk =>
      'Auto-detects HBL, Meezan, Raast & JazzCash in Rs';

  @override
  String get onboarding_pride_sub_bd =>
      'Auto-detects bKash, Nagad & local banks in ৳';

  @override
  String get onboarding_pride_sub_ng =>
      'Auto-detects GTBank, Access, Zenith & transfers in ₦';

  @override
  String get onboarding_pride_sub_ke =>
      'Auto-detects M-PESA & Kenyan bank alerts in KSh';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return '100% on-device private tracking in $symbol ($code)';
  }

  @override
  String get category_food_and_dining => 'Food & Dining';

  @override
  String get category_groceries => 'Groceries';

  @override
  String get category_transport => 'Transport';

  @override
  String get category_fuel => 'Fuel';

  @override
  String get category_gym_and_fitness => 'Gym & Fitness';

  @override
  String get category_medical => 'Medical';

  @override
  String get category_education => 'Education';

  @override
  String get category_rent => 'Rent';

  @override
  String get category_bills_and_utilities => 'Bills & Utilities';

  @override
  String get category_recharge => 'Recharge';

  @override
  String get category_coffee => 'Coffee';

  @override
  String get category_travel => 'Travel';

  @override
  String get category_party => 'Party';

  @override
  String get category_gifts_and_charity => 'Gifts & Charity';

  @override
  String get category_subscriptions => 'Subscriptions';

  @override
  String get category_local_food => 'Local Food';

  @override
  String get category_wifi => 'WiFi';

  @override
  String get category_lending => 'Lending';

  @override
  String get category_salary => 'Salary';

  @override
  String get category_freelance => 'Freelance';

  @override
  String get category_business => 'Business';

  @override
  String get category_investment => 'Investment';

  @override
  String get category_interest => 'Interest';

  @override
  String get category_refund => 'Refund';

  @override
  String get category_gift => 'Gift';

  @override
  String get category_cashback => 'Cashback';

  @override
  String get category_rental_income => 'Rental Income';

  @override
  String get category_borrowing => 'Borrowing';

  @override
  String get category_other => 'Other';

  @override
  String get type_income => 'Income';

  @override
  String get type_expense => 'Expense';

  @override
  String onboarding_step_indicator(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get auth_sign_in_button => 'Sign In';

  @override
  String get auth_create_account => 'Create Account';

  @override
  String get auth_no_internet =>
      'No internet connection. Please check your network.';

  @override
  String get auth_login_success => 'Logged in successfully!';

  @override
  String get auth_google_success => 'Signed in with Google successfully!';

  @override
  String get auth_sign_in_cancelled => 'Sign-in cancelled';

  @override
  String get auth_guest_success => 'Continuing as guest';

  @override
  String get auth_enter_email_first =>
      'Enter your email address in the box above first';

  @override
  String get auth_password_reset_sent =>
      'Password reset link sent! Check your inbox.';

  @override
  String get auth_welcome_back => 'Welcome back';

  @override
  String get auth_sign_in_subtitle => 'Sign in to your Buddy account';

  @override
  String get auth_label_email_address => 'EMAIL ADDRESS';

  @override
  String get auth_hint_email => 'Enter your email ';

  @override
  String get auth_error_enter_email => 'Please enter your email';

  @override
  String get auth_error_valid_email => 'Enter a valid email address';

  @override
  String get auth_label_password => 'PASSWORD';

  @override
  String get auth_hint_password => 'Enter your password';

  @override
  String get auth_error_enter_password => 'Please enter your password';

  @override
  String get auth_error_password_min_length =>
      'Password must be at least 6 characters';

  @override
  String get auth_forgot_password => 'Forgot Password?';

  @override
  String get auth_signing_in => 'Signing in...';

  @override
  String get auth_or_continue_with => 'OR CONTINUE WITH';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => 'Guest';

  @override
  String get auth_dont_have_account => 'Don\'t have an account? ';

  @override
  String get auth_signup_success => 'Account created successfully!';

  @override
  String get auth_signup_subtitle => 'Start tracking your money effortlessly';

  @override
  String get auth_label_full_name => 'FULL NAME';

  @override
  String get auth_hint_full_name => 'Enter your full name';

  @override
  String get auth_error_enter_name => 'Please enter your name';

  @override
  String get auth_error_name_min_length => 'Name must be at least 2 characters';

  @override
  String get auth_hint_email_example => 'name@example.com';

  @override
  String get auth_hint_password_min => 'At least 6 characters';

  @override
  String get auth_error_enter_password_signup => 'Please enter a password';

  @override
  String get auth_label_confirm_password => 'CONFIRM PASSWORD';

  @override
  String get auth_hint_confirm_password => 'Re-enter your password';

  @override
  String get auth_error_confirm_password => 'Please confirm your password';

  @override
  String get auth_error_passwords_do_not_match => 'Passwords do not match';

  @override
  String get auth_creating_account => 'Creating Account...';

  @override
  String get common_or => 'OR';

  @override
  String get auth_continue_with_google => 'Continue with Google';

  @override
  String get auth_already_have_account_prompt => 'Already have an account? ';

  @override
  String get auth_explore_as_guest => 'Explore as Guest without signing in';

  @override
  String get auth_password_weak => 'Weak (use 8+ chars & numbers)';

  @override
  String get auth_password_good => 'Good password';

  @override
  String get auth_password_strong => 'Strong password';

  @override
  String get auth_password_min_chars => 'Minimum 6 characters';

  @override
  String get auth_trust_encryption =>
      '256-bit AES encryption  •  Offline-first  •  Private';

  @override
  String get auth_trust_consent =>
      'Your financial data never leaves your device without consent.';

  @override
  String get date_today => 'Today';

  @override
  String get date_yesterday => 'Yesterday';

  @override
  String get home_greeting_morning => 'Good morning,';

  @override
  String get home_greeting_afternoon => 'Good afternoon,';

  @override
  String get home_greeting_evening => 'Good evening,';

  @override
  String get home_balance_label => 'Balance';

  @override
  String get home_monthly_income_label => 'Monthly Income';

  @override
  String get home_monthly_expenses_label => 'Monthly Expenses';

  @override
  String get home_tab_balance => 'Balance';

  @override
  String get home_tab_income => 'Income';

  @override
  String get home_tab_expense => 'Expense';

  @override
  String get home_badge_net_available => 'Net Available';

  @override
  String get home_badge_deficit => 'Deficit this month';

  @override
  String get home_badge_received => 'Total Received this month';

  @override
  String get home_badge_spent => 'Total Spent this month';

  @override
  String get home_badge_debts_excluded => 'Debts Excluded';

  @override
  String get home_header_recent_income => 'Recent Income';

  @override
  String get home_header_recent_expenses => 'Recent Expenses';

  @override
  String get home_header_recent_transactions => 'Recent Transactions';

  @override
  String get home_header_history => 'History';

  @override
  String get home_empty_income_title => 'No income transactions';

  @override
  String get home_empty_expenses_title => 'No expense transactions';

  @override
  String get home_empty_transactions_title => 'No transactions yet';

  @override
  String get home_empty_income_sub => 'Tap to add an income transaction';

  @override
  String get home_empty_expenses_sub => 'Tap to add an expense transaction';

  @override
  String get home_empty_transactions_sub => 'Tap to add your first transaction';

  @override
  String get home_cta_view_all_income => 'View all income in History';

  @override
  String get home_cta_view_all_expenses => 'View all expenses in History';

  @override
  String get home_cta_view_all_transactions =>
      'View all transactions in History';

  @override
  String get home_prompt_active_snackbar =>
      'Auto-tracking is active! Bank & UPI SMS will log automatically.';

  @override
  String get home_prompt_title => 'Turn On Auto-Tracking?';

  @override
  String get home_prompt_desc =>
      'Buddy can automatically track your expenses by securely reading bank & UPI notifications so you never have to log them manually.';

  @override
  String get home_prompt_f1_title => 'Instant & Hands-Free';

  @override
  String get home_prompt_f1_desc =>
      'Auto-logs expenses from GPay, PhonePe, Paytm & SMS';

  @override
  String get home_prompt_f2_title => '100% Private & On-Device';

  @override
  String get home_prompt_f2_desc =>
      'Notifications are read locally. No SMS data ever leaves your device';

  @override
  String get home_prompt_f3_title => 'Full Control Anytime';

  @override
  String get home_prompt_f3_desc =>
      'Pause or turn it off whenever you want in Settings';

  @override
  String get home_prompt_enable_snackbar =>
      'Enable \"Buddy\" in Notification Access settings to start auto-tracking!';

  @override
  String get home_prompt_btn_turn_on => 'Turn On Auto-Tracking';

  @override
  String get home_prompt_btn_maybe_later => 'Maybe Later';

  @override
  String get txn_edit_title => 'Edit Transaction';

  @override
  String get txn_new_title => 'New Transaction';

  @override
  String get txn_record_expense_subtitle => 'Record an expense you made';

  @override
  String get txn_record_income_subtitle => 'Record income you received';

  @override
  String get txn_amount_label => 'Amount';

  @override
  String get txn_category_label => 'Category';

  @override
  String get txn_note_optional_label => 'Note (optional)';

  @override
  String get txn_date_label => 'Date';

  @override
  String get txn_note_hint => 'e.g., Lunch with friends, Groceries...';

  @override
  String txn_view_all_categories(int count) {
    return 'View All ($count)';
  }

  @override
  String txn_more_count(int count) {
    return 'More ($count)';
  }

  @override
  String get txn_category_selected => 'Selected';

  @override
  String get txn_more_categories => 'More Categories';

  @override
  String txn_more_options_count(int count) {
    return '+$count more options';
  }

  @override
  String get txn_view_all_category_options => 'View all category options';

  @override
  String get txn_expense_categories_title => 'Expense Categories';

  @override
  String get txn_income_categories_title => 'Income Categories';

  @override
  String txn_categories_available(int count) {
    return '$count categories available';
  }

  @override
  String get txn_search_categories_hint => 'Search categories...';

  @override
  String get txn_no_categories_found => 'No categories found';

  @override
  String get txn_delete_category_title => 'Delete Category?';

  @override
  String txn_delete_category_confirm(String name) {
    return 'Are you sure you want to delete \"$name\"?\n\nExisting transactions with this category will remain intact, but this category will be removed from your list.';
  }

  @override
  String txn_category_deleted(String name) {
    return 'Category \"$name\" deleted';
  }

  @override
  String txn_delete_category_error(String error) {
    return 'Failed to delete category: $error';
  }

  @override
  String get txn_update_expense => 'Update Expense';

  @override
  String get txn_update_income => 'Update Income';

  @override
  String get txn_save_expense => 'Save Expense';

  @override
  String get txn_save_income => 'Save Income';

  @override
  String get txn_error_enter_amount => 'Please enter an amount';

  @override
  String get txn_error_valid_amount => 'Please enter a valid amount';

  @override
  String get txn_error_select_category => 'Please select a category';

  @override
  String get txn_updated_online => 'Transaction updated!';

  @override
  String get txn_updated_offline =>
      'Transaction updated locally! (Will sync when online)';

  @override
  String get txn_saved_online => 'Transaction saved!';

  @override
  String get txn_saved_offline =>
      'Transaction saved locally! (Will sync when online)';

  @override
  String get txn_save_failed => 'Failed to save. Please try again.';

  @override
  String get cat_create_title => 'Create Category';

  @override
  String get cat_add_custom_expense => 'Add a custom expense category';

  @override
  String get cat_add_custom_income => 'Add a custom income category';

  @override
  String get cat_preview_default => 'Category Preview';

  @override
  String get cat_expense_custom_subtitle => 'Expense • Custom Category';

  @override
  String get cat_income_custom_subtitle => 'Income • Custom Category';

  @override
  String get cat_preview_badge => 'PREVIEW';

  @override
  String get cat_name_label => 'Category Name';

  @override
  String get cat_name_hint => 'e.g., Starbucks, Books, Gym';

  @override
  String get cat_color_label => 'Category Color';

  @override
  String get cat_choose_icon_label => 'Choose Icon';

  @override
  String get cat_save_button => 'Save Category';

  @override
  String cat_added_success(String name) {
    return 'Category \"$name\" added';
  }

  @override
  String get detail_appbar_title => 'Transaction Details';

  @override
  String get detail_subtitle_income => 'Income • Recorded in Buddy';

  @override
  String get detail_subtitle_expense => 'Expense • Recorded in Buddy';

  @override
  String get detail_badge_auto => 'Auto';

  @override
  String get detail_total_income_received => 'Total Income Received';

  @override
  String get detail_total_amount_spent => 'Total Amount Spent';

  @override
  String get detail_recorded_in_buddy => 'Recorded in Buddy';

  @override
  String get detail_meta_time_label => 'Time';

  @override
  String get detail_meta_time_subvalue => 'Logged at';

  @override
  String get detail_meta_category_subvalue => 'Classification';

  @override
  String get detail_meta_id_label => 'Transaction ID';

  @override
  String get detail_meta_id_subvalue => 'System Reference';

  @override
  String get detail_entry_source_header => 'ENTRY SOURCE';

  @override
  String get detail_source_manual_name => 'Manual Entry';

  @override
  String get detail_source_manual_sub => 'Created manually in Buddy';

  @override
  String get detail_source_manual_badge => 'Manual';

  @override
  String get detail_source_bank_sms => 'Bank SMS';

  @override
  String get detail_source_smart_auto => 'Smart Auto-Detection';

  @override
  String get detail_source_auto_payment => 'Auto-detected payment';

  @override
  String get detail_source_auto_bank_alert => 'Auto-detected bank alert';

  @override
  String get detail_source_smart_sms => 'Smart SMS Detection';

  @override
  String get detail_source_auto_sms => 'Auto-detected via SMS';

  @override
  String get detail_source_auto_generic => 'Auto-detected';

  @override
  String get detail_source_auto_app => 'Auto-detected application';

  @override
  String get detail_source_auto_card => 'Auto-detected card/payment';

  @override
  String get detail_notes_and_remarks => 'NOTES & REMARKS';

  @override
  String get detail_open_receipt => 'Open Receipt';

  @override
  String get detail_sheet_title => 'Receipt & Export';

  @override
  String get detail_sheet_subtitle => 'Digital PDF Statement ready';

  @override
  String get detail_action_open_title => 'Open Document';

  @override
  String get detail_action_open_sub =>
      'View high-resolution receipt on your device';

  @override
  String get detail_action_share_title => 'Share PDF Receipt';

  @override
  String get detail_action_share_sub =>
      'Send via WhatsApp, Mail, Telegram, or AirDrop';

  @override
  String get detail_action_print_title => 'Print Receipt';

  @override
  String get detail_action_print_sub => 'Send to connected wireless printer';

  @override
  String get detail_delete_title => 'Delete transaction?';

  @override
  String get detail_delete_confirm =>
      'Are you sure you want to delete this transaction? This action cannot be undone.';

  @override
  String detail_pdf_error(String error) {
    return 'Error generating PDF: $error';
  }

  @override
  String get filtered_title_all => 'All Transactions';

  @override
  String get filtered_title_income => 'Income Transactions';

  @override
  String get filtered_title_expense => 'Expense Transactions';

  @override
  String get filtered_toggle_today => 'Today';

  @override
  String get filtered_toggle_this_month => 'This Month';

  @override
  String get filtered_total_label => 'Total';

  @override
  String get filtered_empty_all => 'No transactions';

  @override
  String get filtered_empty_income => 'No income transactions';

  @override
  String get filtered_empty_expense => 'No expense transactions';

  @override
  String filtered_empty_for_date(String date) {
    return 'for $date';
  }

  @override
  String get stats_appbar_title => 'Statistics';

  @override
  String get stats_pdf_no_txns => 'No transactions found for this period';

  @override
  String get stats_report_daily => 'Daily Report';

  @override
  String get stats_report_weekly => 'Weekly Report';

  @override
  String get stats_report_monthly => 'Monthly Report';

  @override
  String get stats_report_yearly => 'Yearly Report';

  @override
  String get stats_report_ready => 'Report ready';

  @override
  String get stats_pdf_open => 'Open PDF';

  @override
  String get stats_pdf_share => 'Share PDF';

  @override
  String get stats_pdf_print => 'Print PDF';

  @override
  String get stats_picker_select_day => 'Select day';

  @override
  String get stats_picker_select_week => 'Select week';

  @override
  String get stats_picker_select_month => 'Select month';

  @override
  String get stats_picker_select_year => 'Select year';

  @override
  String get stats_this_week => 'This week';

  @override
  String get stats_last_week => 'Last week';

  @override
  String get stats_period_day => 'Day';

  @override
  String get stats_period_week => 'Week';

  @override
  String get stats_period_month => 'Month';

  @override
  String get stats_period_year => 'Year';

  @override
  String get stats_mode_chart => 'Chart';

  @override
  String get stats_mode_calendar => 'Calendar';

  @override
  String get stats_total_spent => 'Total spent';

  @override
  String get stats_total_earned => 'Total earned';

  @override
  String stats_pct_of_total(String pct) {
    return '$pct% of total';
  }

  @override
  String stats_category_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString categories',
      one: '1 category',
    );
    return '$_temp0';
  }

  @override
  String get stats_compare_yesterday => 'yesterday';

  @override
  String get stats_compare_last_week => 'last week';

  @override
  String get stats_compare_last_month => 'last month';

  @override
  String get stats_compare_last_year => 'last year';

  @override
  String stats_reset_filter(String name) {
    return 'Reset: $name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '$pct% vs $period';
  }

  @override
  String get stats_tap_slice_to_filter => 'Tap a slice to filter';

  @override
  String get stats_no_txns_today => 'No transactions recorded for today';

  @override
  String stats_nothing_recorded(String range) {
    return 'Nothing recorded for $range';
  }

  @override
  String get stats_category_breakdown => 'Category Breakdown';

  @override
  String get stats_reset => 'Reset';

  @override
  String get stats_peak_none => 'None';

  @override
  String get stats_avg_txn => 'Avg / Txn';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString txns today',
      one: '1 txn today',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => 'Monthly Avg';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString active mos',
      one: '1 active mo',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => 'Daily Avg';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString active days',
      one: '1 active day',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => 'Peak Spend';

  @override
  String get stats_peak_income => 'Peak Income';

  @override
  String stats_peak_label(String label) {
    return 'Peak · $label';
  }

  @override
  String get stats_no_activity => 'No activity';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString transactions',
      one: '1 transaction',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => 'No expenses here';

  @override
  String get stats_empty_title_income => 'No income here';

  @override
  String get stats_empty_sub =>
      'Use the arrows above to look at another period.';

  @override
  String get stats_no_txns_found => 'No transactions found.';

  @override
  String get debt_snack_separate_on =>
      'Separate Mode ON: Dues won\'t affect your main wallet balance';

  @override
  String get debt_snack_separate_off =>
      'Combined Mode: Dues are added to your main wallet balance';

  @override
  String get debt_title => 'Borrow & Lend';

  @override
  String get debt_subtitle => 'Track friend dues, debts & repayments';

  @override
  String get debt_separate_toggle => 'Separate';

  @override
  String get debt_hero_net_balance => 'Net Balance';

  @override
  String get debt_hero_to_receive_lent => 'To Receive (Lent)';

  @override
  String get debt_hero_to_pay_borrowed => 'To Pay (Borrowed)';

  @override
  String get debt_hero_all_settled => 'All Settled';

  @override
  String get debt_hero_you_are_owed_net => 'You are owed net';

  @override
  String get debt_hero_you_owe_net => 'You owe net';

  @override
  String get debt_hero_no_pending_dues => 'No Pending Dues';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Pending to Receive',
      one: '1 Pending to Receive',
    );
    return '$_temp0';
  }

  @override
  String debt_hero_pending_to_pay(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Pending to Pay',
      one: '1 Pending to Pay',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => 'To Receive';

  @override
  String get debt_tab_to_pay => 'To Pay';

  @override
  String get debt_sync_dialog_title => 'Keep Dues Separate?';

  @override
  String get debt_sync_dialog_subtitle =>
      'Choose if personal borrow & lend money changes your main wallet balance.';

  @override
  String get debt_sync_keep_separate => 'Keep Separate';

  @override
  String get debt_sync_on_desc => 'ON: Dues stay only in this tab';

  @override
  String get debt_sync_off_desc =>
      'OFF (Default): Dues are combined with your wallet balance';

  @override
  String get debt_sync_bullet1_title => 'When OFF (Default — Combined)';

  @override
  String get debt_sync_bullet1_desc =>
      'Money friends owe you is added to your total balance. Money you owe others is taken out. Both reflect in Home and Statistics.';

  @override
  String get debt_sync_bullet2_title => 'When ON (Separate)';

  @override
  String get debt_sync_bullet2_desc =>
      'Borrow & Lend stays only in this tab. Your main wallet balance and statistics will ignore your friend dues completely.';

  @override
  String get debt_sync_bullet3_title => 'Saved to Your Account';

  @override
  String get debt_sync_bullet3_desc =>
      'Your choice is automatically remembered across app restarts and re-installs.';

  @override
  String get debt_sync_got_it => 'Got It';

  @override
  String get debt_status_all => 'All';

  @override
  String get debt_status_pending => 'Pending';

  @override
  String get debt_status_settled => 'Settled';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return 'Paid on time ($date)';
  }

  @override
  String get debt_status_paid_on_time => 'Paid on time';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return 'Paid ${days}d late ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return 'Paid ${days}d late';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return 'Settled on $date';
  }

  @override
  String get debt_status_settled_alone => 'Settled';

  @override
  String get debt_status_due_today => 'Due Today!';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Overdue by $count days',
      one: 'Overdue by 1 day',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => 'Due tomorrow';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Due in $count days',
      one: 'Due in 1 day',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => 'Friend (Lent)';

  @override
  String get debt_fallback_friend_borrowed => 'Friend (Borrowed)';

  @override
  String debt_given_on_date(String date) {
    return 'Given on $date';
  }

  @override
  String debt_taken_on_date(String date) {
    return 'Taken on $date';
  }

  @override
  String get debt_repayment_progress => 'Repayment Progress';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '$percent% • Paid $paid of $total';
  }

  @override
  String debt_repay_date(String date) {
    return 'Repay: $date';
  }

  @override
  String get debt_action_remind => 'Remind';

  @override
  String get debt_action_settle => 'Settle';

  @override
  String get debt_action_repay => 'Repay';

  @override
  String get debt_action_reopen => 'Reopen';

  @override
  String get debt_empty_filtered_title => 'No matching records';

  @override
  String get debt_empty_title => 'No borrow or lend records yet';

  @override
  String get debt_empty_filtered_subtitle =>
      'Try selecting a different filter above';

  @override
  String get debt_empty_subtitle =>
      'Lend money to friends or track what you owe.\nAutomatic expense & income tracking built-in!';

  @override
  String get debt_empty_show_all => 'Show All Records';

  @override
  String get debt_empty_add_first => 'Add First Record';

  @override
  String get debt_tab_lent => 'Lent';

  @override
  String get debt_tab_borrowed => 'Borrowed';

  @override
  String get debt_sheet_edit_title => 'Edit Due Record';

  @override
  String get debt_sheet_new_lent_title => 'New Lent Record';

  @override
  String get debt_sheet_new_borrow_title => 'New Borrow Record';

  @override
  String get debt_sheet_lent_sub => 'Record money you gave to collect later';

  @override
  String get debt_sheet_borrow_sub =>
      'Record money you borrowed to repay later';

  @override
  String get debt_contact_select_title => 'Select Past Contact';

  @override
  String get debt_contact_search_hint => 'Search contact name...';

  @override
  String get debt_contact_empty => 'No contacts found';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count due records',
      one: '1 due record',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => 'Repayment Date';

  @override
  String get debt_date_lent => 'Lent Date';

  @override
  String get debt_date_borrowed => 'Borrowed Date';

  @override
  String get debt_error_enter_valid_amount => 'Please enter a valid amount';

  @override
  String get debt_error_enter_contact => 'Please enter contact name';

  @override
  String get debt_snack_updated_offline =>
      'Record updated locally! (Will sync when online)';

  @override
  String get debt_snack_saved_offline =>
      'Record saved locally! (Will sync when online)';

  @override
  String get debt_snack_updated => 'Record updated!';

  @override
  String get debt_snack_lent_saved => 'Lent record saved!';

  @override
  String get debt_snack_borrow_saved => 'Borrow record saved!';

  @override
  String debt_snack_save_failed(String error) {
    return 'Failed to save: $error';
  }

  @override
  String get debt_error_enter_amount => 'Enter amount';

  @override
  String get debt_error_enter_valid_number => 'Enter valid number';

  @override
  String get debt_amount_label => 'Amount';

  @override
  String get debt_contact_hint_lent => 'Friend or Contact name';

  @override
  String get debt_contact_hint_borrow => 'Lender or Contact name';

  @override
  String get debt_error_contact_required => 'Contact name is required';

  @override
  String get debt_contact_recent_label => 'Recent:';

  @override
  String get debt_contact_suggestions_label => 'Suggestions:';

  @override
  String debt_contact_more_count(int count) {
    return '+$count more';
  }

  @override
  String get debt_timeline_title => 'Repayment Timeline';

  @override
  String get debt_timeline_overdue => 'Overdue';

  @override
  String debt_timeline_days_remaining(int days) {
    return '${days}d remaining';
  }

  @override
  String debt_timeline_in_days(int days) {
    return 'In $days days';
  }

  @override
  String get debt_quick_3_days => '+3 Days';

  @override
  String get debt_quick_1_week => '+1 Week';

  @override
  String get debt_quick_2_weeks => '+2 Weeks';

  @override
  String get debt_quick_1_month => '+1 Month';

  @override
  String get debt_urgency_flexible => 'Flexible';

  @override
  String get debt_urgency_normal => 'Normal';

  @override
  String get debt_urgency_strict => 'Strict';

  @override
  String get debt_note_hint => 'Note or reason (optional)';

  @override
  String get debt_remind_switch_label => 'Remind on repayment day';

  @override
  String get debt_btn_update => 'Update Record';

  @override
  String get debt_btn_save_lent => 'Save Lent Record';

  @override
  String get debt_btn_save_borrow => 'Save Borrow Record';

  @override
  String debt_reminder_subject(String amount) {
    return 'Friendly Repayment Reminder ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return 'Hi $name,\n\nHope you are doing well! Just a friendly reminder regarding the $amount borrowed on $date.\nAs discussed, the expected repayment date was $dueDate.\n\nPlease let me know once convenient to transfer. Thank you!';
  }

  @override
  String debt_snack_share_failed(String error) {
    return 'Failed to open share: $error';
  }

  @override
  String get debt_settle_title_lent => 'Settle Lent Amount';

  @override
  String get debt_settle_title_borrow => 'Record Repayment';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • Remaining: $remaining';
  }

  @override
  String get debt_settle_prompt_lent => 'How much did they pay back?';

  @override
  String get debt_settle_prompt_borrow => 'How much are you repaying?';

  @override
  String get debt_settle_full_chip => 'Full';

  @override
  String get debt_settle_note_hint =>
      'Note (optional, e.g. GPay, Cash, Part 1)';

  @override
  String get debt_settle_label_settling => 'Settling';

  @override
  String get debt_settle_label_fully_settled => '✅ Fully Settled';

  @override
  String get debt_settle_label_remaining => 'Remaining';

  @override
  String get debt_settle_value_done => 'Done!';

  @override
  String get debt_settle_record_as_income => 'Record as Income in your tracker';

  @override
  String get debt_settle_record_as_expense =>
      'Record as Expense in your tracker';

  @override
  String get debt_snack_fully_settled => 'Fully settled!';

  @override
  String debt_snack_partial_payment(String amount) {
    return 'Partial payment of $amount recorded.';
  }

  @override
  String get debt_btn_confirm_full_settlement => 'Confirm Full Settlement';

  @override
  String get debt_btn_confirm_full_repayment => 'Confirm Full Repayment';

  @override
  String get debt_btn_record_partial_settlement => 'Record Partial Settlement';

  @override
  String get debt_btn_record_partial_repayment => 'Record Partial Repayment';

  @override
  String get debt_snack_reopened => 'Record reopened as pending';

  @override
  String get debt_detail_title => 'Due Record Details';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • Money Lent';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • Money Borrowed';
  }

  @override
  String get debt_detail_direction_lent => 'You Lent (To Receive)';

  @override
  String get debt_detail_direction_borrowed => 'You Borrowed (To Pay)';

  @override
  String get debt_detail_amount_fully_settled => 'Fully Settled';

  @override
  String get debt_detail_amount_remaining => 'Remaining Balance';

  @override
  String get debt_detail_amount_to_receive => 'Amount to Receive';

  @override
  String get debt_detail_amount_to_repay => 'Amount to Repay';

  @override
  String debt_detail_of_original(String amount) {
    return 'of $amount';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return 'Paid: $amount ($percent%)';
  }

  @override
  String get debt_detail_100_repaid => '100% Repaid';

  @override
  String debt_detail_left_amount(String amount) {
    return 'Left: $amount';
  }

  @override
  String get debt_detail_meta_initiated => 'Date Initiated';

  @override
  String debt_detail_repaid_on(String date) {
    return 'Repaid $date';
  }

  @override
  String get debt_detail_settled => 'Settled';

  @override
  String get debt_detail_due_today => 'Due today';

  @override
  String debt_detail_days_overdue(num days) {
    return '${days}d overdue';
  }

  @override
  String debt_detail_in_days(num days) {
    return 'In $days days';
  }

  @override
  String get debt_detail_notif_active =>
      'Due date push notification reminder is active';

  @override
  String get debt_detail_note_label => 'Note';

  @override
  String debt_detail_history_title(int count) {
    return 'Settlement History ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return 'Total: +$amount';
  }

  @override
  String get debt_settlement_note_full => 'Full settlement';

  @override
  String get debt_settlement_note_partial => 'Partial payment';

  @override
  String get debt_btn_record_settlement => 'Record Settlement';

  @override
  String get debt_btn_record_repayment => 'Record Repayment';

  @override
  String get debt_btn_send_whatsapp => 'Send WhatsApp Reminder';

  @override
  String get debt_btn_reopen => 'Reopen as Pending Due';

  @override
  String get debt_status_due_today_caps => 'Due Today';

  @override
  String debt_status_overdue_days_abs(num days) {
    return 'Overdue by $days days';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return 'Pending • Due in $days days';
  }

  @override
  String get debt_delete_dialog_title => 'Delete Record?';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return 'Are you sure you want to delete this debt record for $name ($amount)?';
  }

  @override
  String get debt_delete_linked_txn =>
      'Also delete associated Expense/Income transaction';

  @override
  String get debt_snack_deleted => 'Record deleted';

  @override
  String get offline_banner_offline => 'You\'re offline • Working locally';

  @override
  String get offline_banner_online => 'Back online • Syncing changes';

  @override
  String get offline_banner_check => 'Check';

  @override
  String get currency_picker_title_existing => 'Select Your Country & Currency';

  @override
  String get currency_picker_title_normal => 'Country & Currency';

  @override
  String get currency_picker_note_existing =>
      'Buddy now supports all 195+ countries! Please select your country so money logos and auto-tracking match your local currency. Existing transaction amounts remain unchanged.';

  @override
  String get currency_picker_note_normal =>
      'Changing currency only updates the display symbol and auto-tracking rules. Your existing transaction amounts are not converted.';

  @override
  String get currency_picker_search_hint => 'Search country or currency...';

  @override
  String get currency_picker_select_country => 'Select a country';

  @override
  String currency_picker_save(String flag, String code) {
    return 'Save — $flag $code';
  }

  @override
  String get guest_modal_saved_google =>
      'Account saved with Google! Data preserved.';

  @override
  String get guest_modal_merged_success =>
      'Merged successfully! All guest data saved.';

  @override
  String get guest_modal_linked_google =>
      'Account linked with Google! Data preserved.';

  @override
  String get guest_modal_merged_guest_added =>
      'Merged successfully! Guest data added to account.';

  @override
  String get guest_modal_created_success =>
      'Account created! All your data is saved.';

  @override
  String get guest_modal_signed_in_merged =>
      'Signed in! Guest transactions merged into account.';

  @override
  String get guest_modal_existing_title => 'Existing Account Found';

  @override
  String guest_modal_existing_msg(String email) {
    return 'An account with $email already exists. Would you like to merge all your guest transactions into this account?';
  }

  @override
  String get guest_modal_btn_merge => 'Merge Data';

  @override
  String get guest_modal_account_exists_title => 'Account Already Exists';

  @override
  String guest_modal_account_exists_msg(String email) {
    return 'An account for $email is already registered. Would you like to switch to Sign In and merge your guest data?';
  }

  @override
  String get guest_modal_btn_signin_merge => 'Sign In & Merge';

  @override
  String get guest_modal_header_save => 'Save Your Account';

  @override
  String get guest_modal_sub_preserve =>
      'Preserve all your transactions permanently';

  @override
  String get guest_modal_sub_merge =>
      'Merge your guest data into existing account';

  @override
  String get guest_modal_google_save => 'Save with Google';

  @override
  String get guest_modal_google_signin => 'Sign In & Merge with Google';

  @override
  String get guest_modal_divider_save => 'or save with email';

  @override
  String get guest_modal_divider_signin => 'or sign in with email';

  @override
  String get guest_modal_btn_save_account => 'Save Account';

  @override
  String get guest_modal_btn_signin_merge_data => 'Sign In & Merge Data';

  @override
  String get guest_modal_loading_saving => 'Saving account...';

  @override
  String get guest_modal_loading_merging => 'Merging data...';

  @override
  String get guest_modal_hint_password_create =>
      'Create a password (min 6 characters)';

  @override
  String get guest_modal_hint_password_enter => 'Enter your account password';

  @override
  String get profile_action_loading => 'Please wait...';

  @override
  String get profile_action_loading_moment => 'Please wait a moment...';

  @override
  String get profile_member_recent => 'Recent';

  @override
  String get profile_section_appearance => 'Appearance';

  @override
  String get profile_section_help => 'Help & support';

  @override
  String get profile_rate_playstore => 'Rate us on Play Store';

  @override
  String get profile_rate_playstore_sub =>
      'If you love Buddy, please leave a review';

  @override
  String get profile_report_bug => 'Report a bug';

  @override
  String get profile_request_feature => 'Request a feature';

  @override
  String get profile_buy_chai => 'Buy me a chai';

  @override
  String get profile_privacy_policy => 'Privacy policy';

  @override
  String get profile_terms => 'Terms of service';

  @override
  String get profile_section_account => 'Account';

  @override
  String get profile_signin_save => 'Sign In / Save Account';

  @override
  String get profile_signin_save_sub => 'Keep all your guest data permanently';

  @override
  String get profile_logout => 'Log out';

  @override
  String get profile_delete_account => 'Delete account';

  @override
  String get profile_delete_account_sub => 'Permanently removes your data';

  @override
  String get profile_guest_banner_title => 'Save Your Guest Data';

  @override
  String get profile_guest_banner_sub =>
      'Sign in or create an account to sync permanently.';

  @override
  String get profile_guest_user => 'Guest User';

  @override
  String get profile_add_name => 'Add your name';

  @override
  String get profile_guest_signin_badge => 'Sign In';

  @override
  String get profile_guest_tap_save =>
      'Tap to sign in & save your transactions';

  @override
  String profile_member_since(String date) {
    return 'Member since $date';
  }

  @override
  String get profile_balance_this_month => 'Balance this month';

  @override
  String get profile_income_chip => 'Income';

  @override
  String get profile_expenses_chip => 'Expenses';

  @override
  String get profile_stat_top_category => 'Top category';

  @override
  String get profile_stat_saved => 'Saved';

  @override
  String get profile_stat_transactions => 'Transactions';

  @override
  String get profile_theme_system => 'System';

  @override
  String get profile_theme_light => 'Light';

  @override
  String get profile_theme_dark => 'Dark';

  @override
  String get profile_name_updated => 'Name updated';

  @override
  String get profile_edit_name_title => 'Edit Name';

  @override
  String get profile_edit_name_sub =>
      'Enter the name you would like to display on your profile and reports.';

  @override
  String get profile_edit_name_hint => 'Your name';

  @override
  String get profile_btn_cancel => 'Cancel';

  @override
  String get profile_btn_save => 'Save';

  @override
  String get profile_logout_guest_title => 'Log out as guest?';

  @override
  String get profile_logout_guest_msg =>
      'All your transactions, categories, and debts will be permanently deleted.\n\nSave your account first to keep all your data safe!';

  @override
  String get profile_logout_guest_btn_delete => 'Log out & delete';

  @override
  String get profile_logout_guest_btn_save => 'Save Account First';

  @override
  String get profile_logout_title => 'Log out?';

  @override
  String get profile_logout_msg =>
      'You will need to sign in again to access your data.';

  @override
  String get profile_action_clearing_guest => 'Clearing guest data...';

  @override
  String get profile_action_logging_out => 'Logging out...';

  @override
  String get profile_delete_title => 'Delete account?';

  @override
  String get profile_delete_msg =>
      'This permanently deletes your account and all your data. This cannot be undone.';

  @override
  String get profile_delete_btn_confirm => 'Delete';

  @override
  String get profile_delete_cannot_undo => 'This action cannot be undone.';

  @override
  String get profile_action_deleting_account => 'Deleting account...';

  @override
  String get profile_delete_success => 'Account deleted successfully';

  @override
  String get profile_verify_title => 'Verification Required';

  @override
  String get profile_verify_msg =>
      'Google requires identity verification to delete your account. Would you like to verify with Google now?';

  @override
  String get profile_verify_btn_confirm => 'Verify & Delete';

  @override
  String get profile_verify_cancelled => 'Account deletion cancelled.';

  @override
  String get profile_action_verifying_google => 'Verifying identity...';

  @override
  String get profile_verify_google_cancelled =>
      'Google verification cancelled. Account was not deleted.';

  @override
  String get profile_action_verifying_pwd => 'Verifying password...';

  @override
  String get profile_verify_pwd_incorrect =>
      'Incorrect password. Account not deleted.';

  @override
  String get profile_final_confirm_title => 'Final Confirmation';

  @override
  String get profile_final_confirm_prefix => 'Please type ';

  @override
  String get profile_final_confirm_keyword => 'DELETE';

  @override
  String get profile_final_confirm_suffix =>
      ' below to permanently erase your account and all data.';

  @override
  String get profile_final_confirm_btn => 'Delete Everything';

  @override
  String get profile_pwd_confirm_title => 'Confirm Password';

  @override
  String get profile_pwd_confirm_msg =>
      'Please enter your account password to authorize permanent deletion.';

  @override
  String get profile_pwd_confirm_hint => 'Your password';

  @override
  String get profile_pwd_confirm_btn => 'Delete Account';

  @override
  String profile_snack_error(String error) {
    return 'Error: $error';
  }

  @override
  String get feedback_err_play_store => 'Could not open Google Play Store';

  @override
  String feedback_info_email_copied(String email) {
    return 'No mail app found. Dev email ($email) copied to clipboard!';
  }

  @override
  String support_snack_copied(String url) {
    return 'Support link copied to clipboard: $url';
  }

  @override
  String get support_prompt_title => 'Enjoying Buddy? ☕';

  @override
  String get support_prompt_msg =>
      'You\'ve been tracking your expenses with Buddy for over a month! 💛\n\nBuddy is completely free and ad-free. If it has made your financial life easier, consider buying the developer a chai to help keep the app growing!';

  @override
  String get support_prompt_btn_chai => 'Buy Me a Chai ☕';

  @override
  String get support_prompt_btn_rate => 'Rate App / Send Feedback';

  @override
  String get support_prompt_btn_later => 'Maybe later';

  @override
  String legal_err_cannot_open(String label) {
    return 'Could not open $label';
  }

  @override
  String legal_err_opening(String label, String error) {
    return 'Error opening $label: $error';
  }

  @override
  String get nav_home => 'Home';

  @override
  String get nav_stats => 'Stats';

  @override
  String get nav_debts => 'Debts';

  @override
  String get nav_profile => 'Profile';

  @override
  String csv_import_err_prefix(String error) {
    return 'Import error: $error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return 'Import failed: $message';
  }

  @override
  String get csv_import_btn_keep_saved => 'Keep saved';

  @override
  String get csv_import_btn_undo_now => 'Undo now';

  @override
  String csv_import_undo_failed(String error) {
    return 'Undo failed: $error';
  }

  @override
  String get csv_import_no_categories_type =>
      'No categories found for this type';

  @override
  String get settings_btn_enable => 'Enable';

  @override
  String get notif_action_yes => '✅ Yes, Add';

  @override
  String get notif_action_no => '❌ No, Ignore';

  @override
  String notif_duplicate_big_text(int count) {
    return 'Found $count similar transaction(s) in last 24 hours.\n\nTap \"Yes\" to add this transaction or \"No\" to ignore it.';
  }

  @override
  String get notif_duplicate_big_title => '⚠️ Possible Duplicate';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ Duplicate Transaction?';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) - Found $count similar';
  }

  @override
  String get notif_added_big_text =>
      'Your transaction has been automatically added to your expense tracker.';

  @override
  String get notif_added_title => '✅ Transaction Added';

  @override
  String notif_added_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String notif_added_body(String typeIcon, String amount, String category) {
    return '$typeIcon $amount - $category';
  }

  @override
  String notif_debt_advance_title_lend(String person, String amount) {
    return '📅 Upcoming: $person owes $amount';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 Upcoming: You owe $amount to $person';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return '$person is scheduled to repay $amount in 2 days. You may want to send a reminder!';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return 'Your repayment of $amount to $person is due in 2 days. Plan ahead!';
  }

  @override
  String get notif_debt_advance_summary => 'Due in 2 days';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 Repayment Due Today: $person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 Repayment Due Today: $person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return '$person is scheduled to repay $amount today. Tap to check details!';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return 'Today is your scheduled date to repay $amount to $person.';
  }

  @override
  String get notif_debt_due_summary_lend => 'Borrower Repayment Due';

  @override
  String get notif_debt_due_summary_borrow => 'Lender Repayment Due';

  @override
  String csv_export_err_prefix(String error) {
    return 'Export error: $error';
  }

  @override
  String get settings_snack_enable_buddy =>
      'Enable \"Buddy\" in notification access settings, then come back';

  @override
  String get pdf_receipt_income => 'INCOME RECEIPT';

  @override
  String get pdf_receipt_expense => 'EXPENSE RECEIPT';

  @override
  String pdf_receipt_number(String shortId) {
    return 'RECEIPT #$shortId';
  }

  @override
  String get pdf_receipt_total_income => 'TOTAL INCOME RECEIVED';

  @override
  String get pdf_receipt_total_expense => 'TOTAL AMOUNT PAID';

  @override
  String get pdf_receipt_verified => '[OK] Verified & Recorded in Buddy';

  @override
  String get pdf_receipt_specs => 'TRANSACTION SPECIFICATIONS';

  @override
  String get pdf_col_category => 'Category';

  @override
  String get pdf_col_type => 'Transaction Type';

  @override
  String get pdf_col_date => 'Date Logged';

  @override
  String get pdf_col_time => 'Time Logged';

  @override
  String get pdf_col_entry_method => 'Entry Method';

  @override
  String get pdf_col_reference => 'Internal Reference';

  @override
  String get pdf_notes_remarks => 'NOTES & REMARKS';

  @override
  String get pdf_kpi_total_income => 'TOTAL INCOME';

  @override
  String get pdf_kpi_total_expense => 'TOTAL EXPENSE';

  @override
  String get pdf_kpi_net_balance => 'NET BALANCE';

  @override
  String get pdf_kpi_savings_rate => 'SAVINGS RATE';

  @override
  String pdf_itemized_log(int count) {
    return 'ITEMIZED TRANSACTIONS LOG ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return 'Page $page of $total';
  }

  @override
  String get lang_picker_footer_note =>
      'Some translations are machine-assisted.';

  @override
  String get nav_home_short => 'Home';

  @override
  String get nav_stats_short => 'Stats';

  @override
  String get nav_debts_short => 'Debts';

  @override
  String get nav_profile_short => 'Profile';

  @override
  String get home_tab_balance_short => 'Balance';

  @override
  String get home_tab_income_short => 'Income';

  @override
  String get home_tab_expense_short => 'Expense';

  @override
  String get type_income_short => 'Income';

  @override
  String get type_expense_short => 'Expense';

  @override
  String get debt_tab_to_receive_short => 'To Receive';

  @override
  String get debt_tab_to_pay_short => 'To Pay';

  @override
  String get debt_tab_lent_short => 'Lent';

  @override
  String get debt_tab_borrowed_short => 'Borrowed';

  @override
  String get debt_status_all_short => 'All';

  @override
  String get debt_status_pending_short => 'Pending';

  @override
  String get debt_status_settled_short => 'Settled';

  @override
  String get debt_urgency_flexible_short => 'Flexible';

  @override
  String get debt_urgency_normal_short => 'Normal';

  @override
  String get debt_urgency_strict_short => 'Strict';

  @override
  String get common_save_short => 'Save';

  @override
  String get common_cancel_short => 'Cancel';

  @override
  String get common_done_short => 'Done';

  @override
  String get txn_save_expense_short => 'Save Expense';

  @override
  String get txn_save_income_short => 'Save Income';

  @override
  String get cat_save_button_short => 'Save Category';

  @override
  String get debt_btn_save_lent_short => 'Save Lent Record';

  @override
  String get debt_btn_save_borrow_short => 'Save Borrow Record';

  @override
  String get debt_btn_record_settlement_short => 'Record Settlement';

  @override
  String get guest_modal_google_save_short => 'Save with Google';

  @override
  String get guest_modal_btn_save_account_short => 'Save Account';

  @override
  String get filtered_toggle_today_short => 'Today';

  @override
  String get filtered_toggle_this_month_short => 'This Month';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return '$total rows read: $ready ready, $duplicates duplicates, $errors errors, $skipped skipped';
  }

  @override
  String get csv_import_reconciliation_tap_hint =>
      'Tap to view skipped rows and reasons';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return 'Skipped Rows ($count)';
  }

  @override
  String get csv_import_skipped_blank => 'Blank or empty row';

  @override
  String get csv_import_skipped_summary => 'Summary or total row';

  @override
  String get csv_import_skipped_header => 'Repeated header row';

  @override
  String get csv_import_skipped_preamble => 'Statement header line';

  @override
  String get csv_import_skipped_transfer => 'Transfer (excluded by default)';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rows had no category and will import as Other',
      one: '1 row had no category and will import as Other',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button => 'Save rejected rows';

  @override
  String get csv_import_save_rejected_button_short => 'Save rejected';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return 'Saved $count rejected rows to Downloads as $fileName';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return 'Treat these $count rows as expense';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return 'Treat $count as expense';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return 'Treat these $count rows as income';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return 'Treat $count as income';
  }

  @override
  String get csv_import_no_transactions_found =>
      'No transactions found in this file.';

  @override
  String get csv_import_unclosed_quote_banner =>
      'Possible unclosed quote detected. Check the errors list before importing.';

  @override
  String get csv_import_intro_title => 'Import transactions';

  @override
  String get csv_import_intro_body =>
      'Works with any bank or app CSV file, or a Buddy export. For Excel files, use Save As > CSV first.';

  @override
  String get csv_import_choose_file_btn => 'Choose file';

  @override
  String get csv_import_download_sample_btn => 'Download sample file';

  @override
  String csv_import_sample_saved(String fileName) {
    return 'Saved sample file as $fileName';
  }

  @override
  String get csv_import_reading_file => 'Reading your file…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions found',
      one: '1 transaction found',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => 'Ready';

  @override
  String get csv_import_status_attention => 'Needs attention';

  @override
  String get csv_import_status_attention_short => 'Attention';

  @override
  String get csv_import_status_skipped => 'Skipped';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return 'Detected: $delimiter, $dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => 'Comma-separated';

  @override
  String get csv_import_delimiter_word_semicolon => 'Semicolon-separated';

  @override
  String get csv_import_delimiter_word_tab => 'Tab-separated';

  @override
  String get csv_import_delimiter_word_pipe => 'Pipe-separated';

  @override
  String get csv_import_date_word_dmy => 'day/month/year';

  @override
  String get csv_import_date_word_mdy => 'month/day/year';

  @override
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  ) {
    return '$sample reads as $currentDate. Switch to $alternateDate?';
  }

  @override
  String get csv_import_switch_btn => 'Switch';

  @override
  String get csv_import_keep_btn => 'Keep as is';

  @override
  String get csv_import_encoding_tie_question =>
      'Some text styles tied. Choose the option that reads cleanly:';

  @override
  String get csv_import_match_title => 'Match your columns';

  @override
  String get csv_import_match_subtitle =>
      'Tell Buddy what each column in your file contains.';

  @override
  String get csv_import_match_continue => 'Continue to summary';

  @override
  String csv_import_sample_values_label(String examples) {
    return 'Samples: $examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return 'This is the $role';
  }

  @override
  String get csv_import_preview_top_title => 'Transactions preview';

  @override
  String get csv_import_see_all => 'See all';

  @override
  String get csv_import_filter_all => 'All';

  @override
  String get csv_import_zero_disabled_reason =>
      'No ready transactions to import';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new categories will be created',
      one: '1 new category will be created',
      zero: 'All categories matched',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other => 'Put all unmatched in Other';

  @override
  String get csv_import_put_all_other_short => 'All to Other';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count already in Buddy (skipped)',
      one: '1 already in Buddy (skipped)',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => 'View transactions';

  @override
  String get csv_import_overflow_not_right => 'Not reading it right?';

  @override
  String get csv_import_advanced_title => 'Advanced options';

  @override
  String get csv_import_fix_everything => 'Fix everything I can';

  @override
  String get csv_import_fix_everything_short => 'Fix all';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: 'Fixed $fixed issues',
      one: 'Fixed 1 issue',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rows have unknown type',
      one: '1 row has an unknown type',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc =>
      'Choose whether these rows are expenses, income, or skipped.';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count income rows have negative amounts',
      one: '1 income row has a negative amount',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc =>
      'Negative income is usually an expense or refund charge.';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rows have missing or invalid dates',
      one: '1 row has a missing or invalid date',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc =>
      'Pick a date for all, copy the previous valid row\'s date, or skip these.';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rows have missing, invalid, or zero amounts',
      one: '1 row has a missing or zero amount',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc =>
      'No safe guess for amounts. Tap a row to edit or skip these.';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rows have extra columns',
      one: '1 row has extra columns',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc =>
      'Extra columns usually come from unquoted commas inside notes.';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rows have unclosed quotes',
      one: '1 row has an unclosed quote',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc =>
      'An unclosed quote can swallow multiple lines into a single row.';

  @override
  String get csv_import_action_expense => 'Expense';

  @override
  String get csv_import_action_income => 'Income';

  @override
  String get csv_import_action_skip_these => 'Skip these';

  @override
  String get csv_import_action_treat_expense => 'Treat as expense';

  @override
  String get csv_import_action_pick_date => 'Use a date I pick for all';

  @override
  String get csv_import_action_prev_date =>
      'Use the previous valid row\'s date';

  @override
  String get csv_import_action_merge_note =>
      'Merge the extra text into the note';

  @override
  String get csv_import_action_skip_damaged => 'Skip the damaged part';

  @override
  String get csv_import_action_cancel_file => 'Cancel and fix the file';

  @override
  String get csv_import_action_keep_skipped => 'Keep skipped';

  @override
  String get csv_import_action_as_expense => 'Import as expense';

  @override
  String get csv_import_action_as_income => 'Import as income';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count small adjustments',
      one: '1 small adjustment',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count non-transaction lines ignored',
      one: '1 non-transaction line ignored',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => 'Edit row';

  @override
  String get csv_import_edit_save_include => 'Save and include';

  @override
  String get csv_import_edit_amount_error => 'Enter an amount greater than 0';

  @override
  String get csv_import_sample_rows_hint => 'Tap any row to edit';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
    );
    return 'Last import: $_temp0 on $date';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes waiting to sync',
      one: '1 change waiting to sync',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count syncing';
  }

  @override
  String get auth_pending_sync_title => 'Unsynced changes';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes have not synced yet. Signing out may lose them.',
      one: '1 change has not synced yet. Signing out may lose it.',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => 'Wait';

  @override
  String get auth_pending_sync_sign_out_anyway => 'Sign out anyway';

  @override
  String get auth_pending_sync_delete_anyway => 'Continue anyway';

  @override
  String get draft_restored_hint => 'Draft restored';

  @override
  String get draft_discard_btn => 'Discard';

  @override
  String import_interrupted_title(int saved, int total) {
    return 'An import was interrupted: $saved of $total saved';
  }

  @override
  String get import_interrupted_continue => 'Continue';

  @override
  String get import_interrupted_undo => 'Undo';

  @override
  String get import_interrupted_keep => 'Keep what is saved';

  @override
  String get import_limit_disabled_msg =>
      'CSV import is temporarily unavailable. Please try again later.';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return 'Please wait ${seconds}s before starting another import.';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return 'Today\'s import limit ($used/$limit rows) has been reached. Save these rows as a pending import for tomorrow?';
  }

  @override
  String get import_limit_over_cap_title => 'Split large import';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return 'Only $allowed of $total rows can be imported right now ($used/$dailyCap used today). Import $allowed now and save $remaining as pending?';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return 'Import $count now';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return 'Save pending ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return 'Today\'s import allowance: $remaining of $limit left';
  }

  @override
  String settings_pending_import_title(int count) {
    return 'Pending CSV import ($count)';
  }

  @override
  String get settings_pending_import_subtitle =>
      'Tap to resume or discard remaining rows';

  @override
  String get settings_pending_import_resume => 'Resume import';

  @override
  String get settings_pending_import_discard => 'Discard';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return 'Please wait ${seconds}s before exporting again.';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return 'Removed $deleted items ($remaining could not be deleted — tap Undo again to retry).';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return 'Cloud write limit reached. $saved saved; remaining rows stay saved locally so nothing is lost.';
  }

  @override
  String get windowed_loading_older_transactions =>
      'Loading older transactions...';

  @override
  String get windowed_load_older_error => 'Couldn\'t load older transactions.';

  @override
  String get windowed_retry_btn => 'Retry';

  @override
  String get windowed_search_older_btn => 'Search older transactions';

  @override
  String get windowed_search_older_desc =>
      'Load transactions from before your recent window.';

  @override
  String get windowed_full_export_warn_title => 'Export complete history?';

  @override
  String get windowed_full_export_warn_body =>
      'Older transactions outside your recent window will be loaded once and cached on this device.';

  @override
  String get windowed_full_export_confirm_btn => 'Export all';
}
