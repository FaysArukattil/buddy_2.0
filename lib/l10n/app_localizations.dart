import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('ml'),
    Locale('mr'),
    Locale('pt'),
    Locale('ru'),
    Locale('ta'),
    Locale('te'),
    Locale('tr'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// Application name — do not translate.
  ///
  /// In en, this message translates to:
  /// **'Buddy'**
  String get appName;

  /// Generic save button label.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get common_save;

  /// Generic cancel button label.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get common_cancel;

  /// Generic delete button label.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get common_delete;

  /// Generic edit button label.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get common_edit;

  /// Generic done/confirm label.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get common_done;

  /// Generic OK button.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get common_ok;

  /// Generic close button.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get common_close;

  /// Generic add button label.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get common_add;

  /// Generic back navigation label.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get common_back;

  /// Generic loading indicator text.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get common_loading;

  /// Generic error fallback message.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get common_error;

  /// Generic retry button.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get common_retry;

  /// Generic confirm button.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get common_confirm;

  /// Title shown on the language picker step/screen.
  ///
  /// In en, this message translates to:
  /// **'Choose language'**
  String get lang_picker_title;

  /// Subtitle below the language picker.
  ///
  /// In en, this message translates to:
  /// **'You can change this anytime in Settings.'**
  String get lang_picker_subtitle;

  /// CTA button on language picker step.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get lang_picker_continue;

  /// Settings tile title for display language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settings_language;

  /// Settings tile subtitle describing display language.
  ///
  /// In en, this message translates to:
  /// **'Select app display language'**
  String get settings_language_subtitle;

  /// Title of settings modal sheet.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings_title;

  /// Subtitle of settings modal sheet header.
  ///
  /// In en, this message translates to:
  /// **'Make Buddy work your way'**
  String get settings_subtitle;

  /// Label for auto-detect status chip in settings header.
  ///
  /// In en, this message translates to:
  /// **'Auto-detect'**
  String get settings_chip_autodetect;

  /// Value for active status chip.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get settings_chip_on;

  /// Value for inactive status chip.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get settings_chip_off;

  /// Label for theme status chip in settings header.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settings_chip_theme;

  /// Settings section header for appearance and themes.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settings_section_appearance;

  /// Settings section header for currency and country.
  ///
  /// In en, this message translates to:
  /// **'Currency & region'**
  String get settings_section_currency_region;

  /// Title for country & currency settings tile.
  ///
  /// In en, this message translates to:
  /// **'Country & currency'**
  String get settings_country_currency_title;

  /// Subtitle for country & currency settings tile.
  ///
  /// In en, this message translates to:
  /// **'{code} · {symbol}  (display only — amounts not converted)'**
  String settings_country_currency_subtitle(String code, String symbol);

  /// Tip banner for non-India users when global parsing is active.
  ///
  /// In en, this message translates to:
  /// **'For automatic tracking, turn on transaction alerts in your bank app. Buddy will detect them automatically.'**
  String get settings_non_india_tip_active;

  /// Tip banner for non-India users when global parsing is pending.
  ///
  /// In en, this message translates to:
  /// **'Automatic detection is rolling out gradually for your country. Add transactions manually for now — it will activate when ready.'**
  String get settings_non_india_tip_pending;

  /// Settings section header for home balance configuration.
  ///
  /// In en, this message translates to:
  /// **'Home balance'**
  String get settings_section_home_balance;

  /// Title for toggle to include debts in home balance.
  ///
  /// In en, this message translates to:
  /// **'Include lending & borrowing'**
  String get settings_home_balance_debts_title;

  /// Subtitle when debts are included in home balance.
  ///
  /// In en, this message translates to:
  /// **'Debts count toward your balance'**
  String get settings_home_balance_debts_sub_on;

  /// Subtitle when debts are tracked separately from home balance.
  ///
  /// In en, this message translates to:
  /// **'Debts are tracked separately'**
  String get settings_home_balance_debts_sub_off;

  /// Settings section header for smart tracking features.
  ///
  /// In en, this message translates to:
  /// **'Smart tracking'**
  String get settings_section_smart_tracking;

  /// Title for smart auto-detection toggle in settings.
  ///
  /// In en, this message translates to:
  /// **'Track bank notifications'**
  String get settings_smart_tracking_title;

  /// Subtitle for smart auto-detection toggle in settings.
  ///
  /// In en, this message translates to:
  /// **'Auto-record incoming transactions'**
  String get settings_smart_tracking_subtitle;

  /// Title for battery optimization setting tile.
  ///
  /// In en, this message translates to:
  /// **'Disable battery optimization'**
  String get settings_battery_optimization_title;

  /// Subtitle for battery optimization setting tile.
  ///
  /// In en, this message translates to:
  /// **'Keeps detection reliable in background'**
  String get settings_battery_optimization_subtitle;

  /// Title for autostart permission setting tile.
  ///
  /// In en, this message translates to:
  /// **'Enable autostart access'**
  String get settings_autostart_title;

  /// Subtitle for autostart permission setting tile.
  ///
  /// In en, this message translates to:
  /// **'Required on Vivo, Xiaomi, Oppo & Samsung'**
  String get settings_autostart_subtitle;

  /// Snackbar message when auto-detection is enabled.
  ///
  /// In en, this message translates to:
  /// **'Auto-detection enabled!'**
  String get settings_snack_auto_detect_enabled;

  /// Snackbar message when auto-detection is disabled.
  ///
  /// In en, this message translates to:
  /// **'Auto-detection disabled'**
  String get settings_snack_auto_detect_disabled;

  /// Snackbar message on error toggling auto-detection.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String settings_snack_error_toggle(String error);

  /// Settings section header for data management.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get settings_section_data;

  /// Settings tile title to clear today's transactions.
  ///
  /// In en, this message translates to:
  /// **'Clear today\'s data'**
  String get settings_clear_today_title;

  /// Settings tile subtitle describing clearing today's transactions.
  ///
  /// In en, this message translates to:
  /// **'Delete records logged today only'**
  String get settings_clear_today_subtitle;

  /// Title of confirmation dialog to clear today's data.
  ///
  /// In en, this message translates to:
  /// **'Clear Today\'s Data?'**
  String get settings_clear_today_dialog_title;

  /// Message of confirmation dialog to clear today's data.
  ///
  /// In en, this message translates to:
  /// **'This will delete all transactions from today. This cannot be undone.'**
  String get settings_clear_today_dialog_msg;

  /// Snackbar message confirming count of today's deleted transactions.
  ///
  /// In en, this message translates to:
  /// **'Deleted {count} transaction(s) from today'**
  String settings_snack_deleted_today(int count);

  /// Settings tile title to clear this month's transactions.
  ///
  /// In en, this message translates to:
  /// **'Clear this month'**
  String get settings_clear_month_title;

  /// Settings tile subtitle describing clearing this month's transactions.
  ///
  /// In en, this message translates to:
  /// **'Delete records logged this month'**
  String get settings_clear_month_subtitle;

  /// Title of confirmation dialog to clear this month's data.
  ///
  /// In en, this message translates to:
  /// **'Clear This Month\'s Data?'**
  String get settings_clear_month_dialog_title;

  /// Message of confirmation dialog to clear this month's data.
  ///
  /// In en, this message translates to:
  /// **'This will delete all transactions from this month. This cannot be undone.'**
  String get settings_clear_month_dialog_msg;

  /// Snackbar message confirming count of this month's deleted transactions.
  ///
  /// In en, this message translates to:
  /// **'Deleted {count} transaction(s) from this month'**
  String settings_snack_deleted_month(int count);

  /// Settings tile title to wipe all data.
  ///
  /// In en, this message translates to:
  /// **'Clear all data'**
  String get settings_clear_all_title;

  /// Settings tile subtitle describing wiping all data.
  ///
  /// In en, this message translates to:
  /// **'Permanently wipe every transaction'**
  String get settings_clear_all_subtitle;

  /// Title of confirmation dialog to clear all transactions.
  ///
  /// In en, this message translates to:
  /// **'Clear All Data?'**
  String get settings_clear_all_dialog_title;

  /// Message of confirmation dialog to clear all transactions.
  ///
  /// In en, this message translates to:
  /// **'This will delete ALL transactions permanently. This cannot be undone.'**
  String get settings_clear_all_dialog_msg;

  /// Snackbar message confirming all user data was cleared.
  ///
  /// In en, this message translates to:
  /// **'All data cleared'**
  String get settings_snack_all_data_cleared;

  /// Snackbar message when CSV undo import fails.
  ///
  /// In en, this message translates to:
  /// **'Undo failed: {error}'**
  String settings_undo_import_failed(String error);

  /// Settings section header for help and support.
  ///
  /// In en, this message translates to:
  /// **'Help & support'**
  String get settings_section_help_support;

  /// Settings tile title to rate app on Google Play.
  ///
  /// In en, this message translates to:
  /// **'Rate on Google Play'**
  String get settings_rate_play_title;

  /// Settings tile subtitle describing rating on Play Store.
  ///
  /// In en, this message translates to:
  /// **'Share a review & rating on Play Store'**
  String get settings_rate_play_subtitle;

  /// Settings tile title to report a bug.
  ///
  /// In en, this message translates to:
  /// **'Report a bug'**
  String get settings_report_bug_title;

  /// Settings tile subtitle describing emailing diagnostics.
  ///
  /// In en, this message translates to:
  /// **'Email diagnostics directly to developer'**
  String get settings_report_bug_subtitle;

  /// Settings tile title to request a feature.
  ///
  /// In en, this message translates to:
  /// **'Request a feature'**
  String get settings_request_feature_title;

  /// Settings tile subtitle describing feature requests.
  ///
  /// In en, this message translates to:
  /// **'Share your ideas to improve Buddy'**
  String get settings_request_feature_subtitle;

  /// Settings tile title to support the developer.
  ///
  /// In en, this message translates to:
  /// **'Buy the developer a chai ☕'**
  String get settings_buy_chai_title;

  /// Settings tile subtitle describing developer support.
  ///
  /// In en, this message translates to:
  /// **'Support Buddy\'s development'**
  String get settings_buy_chai_subtitle;

  /// Settings tile title for privacy policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get settings_privacy_policy_title;

  /// Settings tile subtitle describing privacy policy.
  ///
  /// In en, this message translates to:
  /// **'How Buddy protects your data & notifications'**
  String get settings_privacy_policy_subtitle;

  /// Settings tile title for terms of service.
  ///
  /// In en, this message translates to:
  /// **'Terms of service'**
  String get settings_terms_title;

  /// Settings tile subtitle describing terms of service.
  ///
  /// In en, this message translates to:
  /// **'Application terms and conditions'**
  String get settings_terms_subtitle;

  /// Settings section header for account management.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settings_section_account;

  /// Settings tile title to sign in or save guest account.
  ///
  /// In en, this message translates to:
  /// **'Sign In / Save Account'**
  String get settings_save_account_title;

  /// Settings tile subtitle describing preserving guest data.
  ///
  /// In en, this message translates to:
  /// **'Preserve all your guest data permanently'**
  String get settings_save_account_subtitle;

  /// Settings tile title to sign out.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get settings_sign_out_title;

  /// Settings tile subtitle describing signing out.
  ///
  /// In en, this message translates to:
  /// **'Safely sign out of your account'**
  String get settings_sign_out_subtitle;

  /// Settings tile title to delete account.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get settings_delete_account_title;

  /// Settings tile subtitle describing account deletion.
  ///
  /// In en, this message translates to:
  /// **'Permanently remove account & cloud data'**
  String get settings_delete_account_subtitle;

  /// Progress message while performing an account action.
  ///
  /// In en, this message translates to:
  /// **'Please wait...'**
  String get settings_action_msg_wait;

  /// Secondary progress message while performing an account action.
  ///
  /// In en, this message translates to:
  /// **'Please wait a moment...'**
  String get settings_action_msg_wait_moment;

  /// Title of logout confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Log Out?'**
  String get settings_logout_dialog_title;

  /// Message of logout confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'You will need to sign in again to access your data.'**
  String get settings_logout_dialog_msg;

  /// Confirm button label on logout dialog.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get settings_btn_logout;

  /// Loading message when signing out.
  ///
  /// In en, this message translates to:
  /// **'Logging out...'**
  String get settings_action_msg_logging_out;

  /// Title of delete account confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Delete Account?'**
  String get settings_delete_account_dialog_title;

  /// Message of delete account confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete your account and ALL your data (transactions, categories, debts, settings). This action CANNOT be undone.'**
  String get settings_delete_account_dialog_msg;

  /// Loading message when deleting account.
  ///
  /// In en, this message translates to:
  /// **'Deleting account...'**
  String get settings_action_msg_deleting;

  /// Snackbar message confirming account was deleted.
  ///
  /// In en, this message translates to:
  /// **'Account deleted successfully'**
  String get settings_snack_account_deleted;

  /// Title of re-authentication dialog.
  ///
  /// In en, this message translates to:
  /// **'Verification Required'**
  String get settings_reauth_dialog_title;

  /// Message of re-authentication dialog.
  ///
  /// In en, this message translates to:
  /// **'Google requires identity verification to delete your account. Would you like to verify with Google now?'**
  String get settings_reauth_dialog_msg;

  /// Confirm button label on re-authentication dialog.
  ///
  /// In en, this message translates to:
  /// **'Verify & Delete'**
  String get settings_btn_verify_delete;

  /// Snackbar message when account deletion is cancelled.
  ///
  /// In en, this message translates to:
  /// **'Account deletion cancelled.'**
  String get settings_snack_deletion_cancelled;

  /// Loading message when verifying identity.
  ///
  /// In en, this message translates to:
  /// **'Verifying identity...'**
  String get settings_action_msg_verifying_identity;

  /// Snackbar message when Google verification is cancelled.
  ///
  /// In en, this message translates to:
  /// **'Google verification cancelled. Account was not deleted.'**
  String get settings_snack_google_cancelled;

  /// Loading message when verifying password.
  ///
  /// In en, this message translates to:
  /// **'Verifying password...'**
  String get settings_action_msg_verifying_password;

  /// Snackbar message when incorrect password is entered.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password. Account not deleted.'**
  String get settings_snack_incorrect_password;

  /// Cancel button label on dialogs.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get settings_btn_cancel;

  /// Delete button label on dialogs.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get settings_btn_delete;

  /// Confirm button label on dialogs.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get settings_btn_confirm;

  /// Title of type-to-confirm dialog.
  ///
  /// In en, this message translates to:
  /// **'Final Confirmation'**
  String get settings_type_delete_title;

  /// Prefix text in type-to-confirm dialog.
  ///
  /// In en, this message translates to:
  /// **'Type '**
  String get settings_type_delete_prefix;

  /// Expected canonical token in type-to-confirm dialog.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get settings_type_delete_keyword;

  /// Suffix text in type-to-confirm dialog.
  ///
  /// In en, this message translates to:
  /// **' to permanently remove your account and all data.'**
  String get settings_type_delete_suffix;

  /// Hint text for type-to-confirm input field.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get settings_type_delete_hint;

  /// Action button to permanently delete in type-to-confirm dialog.
  ///
  /// In en, this message translates to:
  /// **'Delete Forever'**
  String get settings_btn_delete_forever;

  /// Title of password re-entry dialog.
  ///
  /// In en, this message translates to:
  /// **'Re-enter Password'**
  String get settings_password_dialog_title;

  /// Message of password re-entry dialog.
  ///
  /// In en, this message translates to:
  /// **'For security, please re-enter your password to confirm account deletion.'**
  String get settings_password_dialog_msg;

  /// Hint text for password field.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get settings_password_dialog_hint;

  /// Footer app version text.
  ///
  /// In en, this message translates to:
  /// **'Buddy {version}'**
  String settings_footer_version(String version);

  /// Footer tagline text.
  ///
  /// In en, this message translates to:
  /// **'Crafted for effortless personal finance'**
  String get settings_footer_tagline;

  /// Settings tile title to export transactions to CSV.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get settings_export_csv;

  /// Settings tile subtitle describing CSV export.
  ///
  /// In en, this message translates to:
  /// **'Export transactions to an RFC-4180 CSV file'**
  String get settings_export_csv_subtitle;

  /// Title of the CSV export date range selector.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get csv_export_title;

  /// Option to export all transactions regardless of date.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get csv_export_range_all;

  /// Option to export transactions from the current calendar month.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get csv_export_range_this_month;

  /// Option to select a custom start and end date for export.
  ///
  /// In en, this message translates to:
  /// **'Custom date range'**
  String get csv_export_range_custom;

  /// Prompt to select a date range.
  ///
  /// In en, this message translates to:
  /// **'Select date range'**
  String get csv_export_select_range;

  /// Message shown when the selected date range has no transactions.
  ///
  /// In en, this message translates to:
  /// **'No transactions found to export'**
  String get csv_export_empty;

  /// Message shown after successfully generating and sharing a CSV file.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Exported 1 transaction} other{Exported {count} transactions}}'**
  String csv_export_success(int count);

  /// Email or share subject line for exported CSV.
  ///
  /// In en, this message translates to:
  /// **'Buddy Transactions Export'**
  String get csv_export_share_subject;

  /// Share body text accompanying the exported CSV file.
  ///
  /// In en, this message translates to:
  /// **'Exported {count} transactions from Buddy'**
  String csv_export_share_text(int count);

  /// Title when CSV is saved to Downloads directory.
  ///
  /// In en, this message translates to:
  /// **'Saved to Downloads'**
  String get csv_export_saved_title;

  /// Message indicating the CSV file name saved to Downloads.
  ///
  /// In en, this message translates to:
  /// **'Saved to Downloads as {fileName}'**
  String csv_export_saved_message(String fileName);

  /// Generic action label to share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get common_share;

  /// Settings tile title to import transactions from CSV.
  ///
  /// In en, this message translates to:
  /// **'Import CSV file'**
  String get settings_import_csv;

  /// Settings tile subtitle describing CSV import.
  ///
  /// In en, this message translates to:
  /// **'Import transactions from a CSV file'**
  String get settings_import_csv_subtitle;

  /// Screen title for CSV import preview.
  ///
  /// In en, this message translates to:
  /// **'Import CSV'**
  String get csv_import_title;

  /// Error message when selected CSV is empty.
  ///
  /// In en, this message translates to:
  /// **'The selected file is empty.'**
  String get csv_import_empty_file;

  /// Error message when user attempts to import an Excel .xlsx/.xls file.
  ///
  /// In en, this message translates to:
  /// **'This is an Excel file. Open it and use Save As > CSV, then import the CSV.'**
  String get csv_excel_file_unsupported;

  /// Error message when file exceeds maximum allowed rows.
  ///
  /// In en, this message translates to:
  /// **'File contains {count} rows, which exceeds the safe limit of {max} rows.'**
  String csv_import_row_limit_exceeded(int count, int max);

  /// Label for CSV format selector.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get csv_import_format;

  /// Label for encoding selector.
  ///
  /// In en, this message translates to:
  /// **'Encoding'**
  String get csv_import_encoding;

  /// Label for delimiter selector.
  ///
  /// In en, this message translates to:
  /// **'Delimiter'**
  String get csv_import_delimiter;

  /// Label for date format selector.
  ///
  /// In en, this message translates to:
  /// **'Date format'**
  String get csv_import_date_format;

  /// Auto-detect CSV format option.
  ///
  /// In en, this message translates to:
  /// **'Auto-detect'**
  String get csv_import_format_autodetect;

  /// Buddy CSV format option.
  ///
  /// In en, this message translates to:
  /// **'Buddy export'**
  String get csv_import_format_buddy;

  /// Other CSV format option.
  ///
  /// In en, this message translates to:
  /// **'Other CSV file'**
  String get csv_import_format_other;

  /// Other CSV format option.
  ///
  /// In en, this message translates to:
  /// **'Other CSV file'**
  String get csv_import_format_generic;

  /// Comma delimiter option.
  ///
  /// In en, this message translates to:
  /// **'Comma (,)'**
  String get csv_import_delimiter_comma;

  /// Semicolon delimiter option.
  ///
  /// In en, this message translates to:
  /// **'Semicolon (;)'**
  String get csv_import_delimiter_semicolon;

  /// Tab delimiter option.
  ///
  /// In en, this message translates to:
  /// **'Tab'**
  String get csv_import_delimiter_tab;

  /// Pipe delimiter option.
  ///
  /// In en, this message translates to:
  /// **'Pipe (|)'**
  String get csv_import_delimiter_pipe;

  /// Auto detect date format option.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get csv_import_date_auto;

  /// Day first date format option.
  ///
  /// In en, this message translates to:
  /// **'DD/MM/YYYY'**
  String get csv_import_date_day_first;

  /// Month first date format option.
  ///
  /// In en, this message translates to:
  /// **'MM/DD/YYYY'**
  String get csv_import_date_month_first;

  /// UTF-8 encoding option.
  ///
  /// In en, this message translates to:
  /// **'UTF-8'**
  String get csv_import_encoding_utf8;

  /// Windows-1256 encoding option.
  ///
  /// In en, this message translates to:
  /// **'Windows-1256 (Arabic)'**
  String get csv_import_encoding_windows1256;

  /// Windows-1252 encoding option.
  ///
  /// In en, this message translates to:
  /// **'Windows-1252 (Western)'**
  String get csv_import_encoding_windows1252;

  /// UTF-16 encoding option.
  ///
  /// In en, this message translates to:
  /// **'UTF-16'**
  String get csv_import_encoding_utf16;

  /// Summary chip for ready transactions.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 ready} other{{count} ready}}'**
  String csv_import_ready_count(int count);

  /// Summary chip for duplicate transactions.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 duplicate} other{{count} duplicates}}'**
  String csv_import_duplicates_count(int count);

  /// Summary chip for error rows.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 error} other{{count} errors}}'**
  String csv_import_errors_count(int count);

  /// Summary chip for skipped transfers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 transfer skipped} other{{count} transfers skipped}}'**
  String csv_import_transfers_skipped(int count);

  /// Title of expandable duplicates list.
  ///
  /// In en, this message translates to:
  /// **'Skipped duplicates ({count})'**
  String csv_import_duplicates_title(int count);

  /// Toggle switch to import duplicates.
  ///
  /// In en, this message translates to:
  /// **'Import duplicates anyway'**
  String get csv_import_duplicates_toggle;

  /// Title of expandable transfers list.
  ///
  /// In en, this message translates to:
  /// **'Skipped transfers ({count})'**
  String csv_import_transfers_title(int count);

  /// Toggle switch to import transfers.
  ///
  /// In en, this message translates to:
  /// **'Import transfers anyway'**
  String get csv_import_transfers_toggle;

  /// Title of expandable errors list.
  ///
  /// In en, this message translates to:
  /// **'Rows with errors ({count})'**
  String csv_import_errors_title(int count);

  /// Header for the rows preview section.
  ///
  /// In en, this message translates to:
  /// **'Preview (First {shown} of {total} rows)'**
  String csv_import_preview_header(int shown, int total);

  /// Title for category mapping screen or sheet.
  ///
  /// In en, this message translates to:
  /// **'Category Mapping'**
  String get csv_import_category_mapping_title;

  /// Button to open category mapping sheet.
  ///
  /// In en, this message translates to:
  /// **'Map Categories'**
  String get csv_import_category_mapping_button;

  /// Subtitle explaining category mapping.
  ///
  /// In en, this message translates to:
  /// **'Map source categories to Buddy categories'**
  String get csv_import_category_mapping_subtitle;

  /// Title for column mapping sheet.
  ///
  /// In en, this message translates to:
  /// **'Column Mapping'**
  String get csv_import_column_mapping_title;

  /// Button to change CSV column assignments.
  ///
  /// In en, this message translates to:
  /// **'Change columns'**
  String get csv_import_change_columns_button;

  /// Date column option.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get csv_import_column_col_date;

  /// Time column option.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get csv_import_column_col_time;

  /// Single signed or unsigned amount column.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get csv_import_column_col_amount;

  /// Separate income amount column.
  ///
  /// In en, this message translates to:
  /// **'Income amount'**
  String get csv_import_column_col_income;

  /// Separate expense amount column.
  ///
  /// In en, this message translates to:
  /// **'Expense amount'**
  String get csv_import_column_col_expense;

  /// Transaction type column.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get csv_import_column_col_type;

  /// Category column.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get csv_import_column_col_category;

  /// Note or description column.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get csv_import_column_col_note;

  /// Wallet or account column (ignored during import).
  ///
  /// In en, this message translates to:
  /// **'Wallet / Account (ignored)'**
  String get csv_import_column_col_wallet;

  /// Currency column (ignored during import).
  ///
  /// In en, this message translates to:
  /// **'Currency (ignored)'**
  String get csv_import_column_col_currency;

  /// Ignore this column.
  ///
  /// In en, this message translates to:
  /// **'Ignore'**
  String get csv_import_column_col_ignore;

  /// Button to apply customized column mapping.
  ///
  /// In en, this message translates to:
  /// **'Apply column mapping'**
  String get csv_import_column_apply;

  /// Error when essential columns are not assigned.
  ///
  /// In en, this message translates to:
  /// **'Please select Date and Amount (or separate Income/Expense) columns'**
  String get csv_import_column_required_error;

  /// Shows exact number of database write operations to be performed.
  ///
  /// In en, this message translates to:
  /// **'Writes to perform: {count}'**
  String csv_import_writes_count(int count);

  /// Primary action button to start import.
  ///
  /// In en, this message translates to:
  /// **'Import {count, plural, =1{1 transaction} other{{count} transactions}}'**
  String csv_import_button(int count);

  /// Snackbar message when tapping import in preview stage.
  ///
  /// In en, this message translates to:
  /// **'Import preview mode (Stage B2). No data has been written.'**
  String get csv_import_preview_mode_notice;

  /// Warning message when CSV has multiple wallets.
  ///
  /// In en, this message translates to:
  /// **'This file contains {count} wallets/accounts. All transactions will be imported into your single Buddy account.'**
  String csv_import_multi_wallet_warning(int count);

  /// Warning message when CSV has multiple currencies.
  ///
  /// In en, this message translates to:
  /// **'This file contains {count} currencies. All transactions will be imported into your current currency.'**
  String csv_import_multi_currency_warning(int count);

  /// Label indicating row index in CSV file.
  ///
  /// In en, this message translates to:
  /// **'Row {number}'**
  String csv_import_row_number(int number);

  /// Header for expense categories in mapping sheet.
  ///
  /// In en, this message translates to:
  /// **'Expense Categories'**
  String get csv_import_cat_mapping_expense_section;

  /// Header for income categories in mapping sheet.
  ///
  /// In en, this message translates to:
  /// **'Income Categories'**
  String get csv_import_cat_mapping_income_section;

  /// Option to create a new category with the source category name.
  ///
  /// In en, this message translates to:
  /// **'Create new \"{name}\"'**
  String csv_import_cat_create_new(String name);

  /// Status badge for exact category match.
  ///
  /// In en, this message translates to:
  /// **'Exact'**
  String get csv_import_cat_status_exact;

  /// Status badge for alias category match.
  ///
  /// In en, this message translates to:
  /// **'Matched'**
  String get csv_import_cat_status_alias;

  /// Status badge for unmatched category.
  ///
  /// In en, this message translates to:
  /// **'Unmatched'**
  String get csv_import_cat_status_unmatched;

  /// Settings tile to undo recent CSV imports.
  ///
  /// In en, this message translates to:
  /// **'Undo Import'**
  String get settings_undo_import;

  /// Subtitle for Undo Import tile.
  ///
  /// In en, this message translates to:
  /// **'Revert recent CSV imports and remove imported transactions'**
  String get settings_undo_import_subtitle;

  /// Title of import progress dialog.
  ///
  /// In en, this message translates to:
  /// **'Importing Transactions'**
  String get csv_import_progress_title;

  /// Progress count description.
  ///
  /// In en, this message translates to:
  /// **'Importing {completed} of {total} transactions...'**
  String csv_import_progress_status(int completed, int total);

  /// Notice when batch writes are queued offline.
  ///
  /// In en, this message translates to:
  /// **'Saved on this device, will sync when online'**
  String get csv_import_progress_offline;

  /// Button to cancel import.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get csv_import_cancel_button;

  /// Title of dialog confirming import cancellation.
  ///
  /// In en, this message translates to:
  /// **'Cancel Import?'**
  String get csv_import_cancel_confirm_title;

  /// Message confirming import cancellation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to stop importing? Any transactions already saved will remain in your account and can be undone.'**
  String get csv_import_cancel_confirm_message;

  /// Confirm button to stop import.
  ///
  /// In en, this message translates to:
  /// **'Cancel Import'**
  String get csv_import_cancel_confirm_yes;

  /// Button to continue importing.
  ///
  /// In en, this message translates to:
  /// **'Continue Importing'**
  String get csv_import_cancel_confirm_no;

  /// Title of successful import dialog or snackbar.
  ///
  /// In en, this message translates to:
  /// **'Import Complete'**
  String get csv_import_success_title;

  /// Success message after import.
  ///
  /// In en, this message translates to:
  /// **'Successfully imported {count, plural, =1{1 transaction} other{{count} transactions}}'**
  String csv_import_success_message(int count);

  /// Success message when offline.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 transaction} other{{count} transactions}} saved locally. Will sync when online.'**
  String csv_import_success_offline_message(int count);

  /// Notice after user cancels import.
  ///
  /// In en, this message translates to:
  /// **'Import cancelled. {count, plural, =1{1 transaction was} other{{count} transactions were}} saved.'**
  String csv_import_cancelled_message(int count);

  /// Action label to undo import.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get csv_import_undo_action;

  /// Title of undo dialog.
  ///
  /// In en, this message translates to:
  /// **'Undo Import'**
  String get csv_import_undo_title;

  /// Title of undo confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Delete Imported Transactions?'**
  String get csv_import_undo_confirm_title;

  /// Confirmation message when deleting imported batch.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {count} transactions imported on {date}? Any edits made to them will also be permanently deleted.'**
  String csv_import_undo_confirm_message(int count, String date);

  /// Checkbox to remove categories created during import.
  ///
  /// In en, this message translates to:
  /// **'Also delete unused categories created during this import ({count})'**
  String csv_import_undo_delete_categories(int count);

  /// Message after successfully undoing import.
  ///
  /// In en, this message translates to:
  /// **'Successfully deleted {count, plural, =1{1 imported transaction} other{{count} imported transactions}}'**
  String csv_import_undo_success(int count);

  /// Notice when trying to undo an already deleted batch.
  ///
  /// In en, this message translates to:
  /// **'This import batch has already been undone'**
  String get csv_import_undo_already_undone;

  /// Message when recent batches list is empty.
  ///
  /// In en, this message translates to:
  /// **'No recent imports available to undo'**
  String get csv_import_no_batches_to_undo;

  /// Title of recent import batches picker sheet.
  ///
  /// In en, this message translates to:
  /// **'Select an Import to Undo'**
  String get csv_import_select_batch_to_undo;

  /// Notice regarding Firebase quota usage.
  ///
  /// In en, this message translates to:
  /// **'Large imports may consume significant daily Firebase quota'**
  String get csv_import_quota_warning;

  /// Skip button label.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get common_skip;

  /// Continue button label.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get common_continue;

  /// Relative time: now.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get common_now;

  /// Relative time: just now.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get common_just_now;

  /// Dismissive action: Not now.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get common_not_now;

  /// Question asking if user already has an account.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?  '**
  String get auth_already_have_account;

  /// Sign in action button or link.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get auth_sign_in;

  /// Headline on onboarding language step.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get onboarding_step0_headline;

  /// Body description on onboarding language step.
  ///
  /// In en, this message translates to:
  /// **'You can change this anytime in Settings.'**
  String get onboarding_step0_body;

  /// Headline on onboarding country selection step.
  ///
  /// In en, this message translates to:
  /// **'Where are you based?\nChoose your currency.'**
  String get onboarding_step1_headline;

  /// Body description on onboarding country step.
  ///
  /// In en, this message translates to:
  /// **'Auto-tracking and money symbols will be tuned specifically for your country.'**
  String get onboarding_step1_body;

  /// Headline on onboarding autolog step.
  ///
  /// In en, this message translates to:
  /// **'Your spending\nlogs itself.'**
  String get onboarding_step2_headline;

  /// Body description on onboarding autolog step.
  ///
  /// In en, this message translates to:
  /// **'Pay with any bank or wallet as usual. Buddy spots the payment alert and logs it for you.'**
  String get onboarding_step2_body;

  /// Headline on onboarding privacy step.
  ///
  /// In en, this message translates to:
  /// **'We never read\nyour OTPs.'**
  String get onboarding_step3_headline;

  /// Body description on onboarding privacy step.
  ///
  /// In en, this message translates to:
  /// **'Alerts are filtered on your phone. Bank OTPs and personal chats are ignored.'**
  String get onboarding_step3_body;

  /// Headline on onboarding final pro features step.
  ///
  /// In en, this message translates to:
  /// **'Every pro tool.\n{symbol}0 forever.'**
  String onboarding_step4_headline(String symbol);

  /// Body description on onboarding final pro features step.
  ///
  /// In en, this message translates to:
  /// **'Heatmaps, category insights and friend-debt tracking are unlocked from day one.'**
  String get onboarding_step4_body;

  /// CTA button on final onboarding step.
  ///
  /// In en, this message translates to:
  /// **'Start tracking free'**
  String get onboarding_step4_cta;

  /// Trust footer text in onboarding.
  ///
  /// In en, this message translates to:
  /// **'Free forever. No ads. Private by design.'**
  String get onboarding_footer_free_forever;

  /// Title on notification permission primer modal.
  ///
  /// In en, this message translates to:
  /// **'Allow notification access'**
  String get onboarding_permission_title;

  /// Body description explaining why notification access is needed.
  ///
  /// In en, this message translates to:
  /// **'Buddy reads bank and UPI payment alerts on your phone to log expenses for you. OTPs and personal chats are ignored, and you can turn it off anytime in Settings.'**
  String get onboarding_permission_body;

  /// Action button on permission primer modal.
  ///
  /// In en, this message translates to:
  /// **'Allow & continue'**
  String get onboarding_permission_allow;

  /// Header tag on autolog simulation alert card.
  ///
  /// In en, this message translates to:
  /// **'Bank alert'**
  String get onboarding_stage_bank_alert;

  /// Sample transaction description in autolog illustration.
  ///
  /// In en, this message translates to:
  /// **'Paid {amount} to {merchant} via {channel}'**
  String onboarding_sample_paid(String amount, String merchant, String channel);

  /// Status badge when transaction is autologged.
  ///
  /// In en, this message translates to:
  /// **'Categorized and logged'**
  String get onboarding_categorized_and_logged;

  /// Status badge while autolog engine reads alert.
  ///
  /// In en, this message translates to:
  /// **'Reading the alert…'**
  String get onboarding_reading_alert;

  /// Title in privacy shield illustration.
  ///
  /// In en, this message translates to:
  /// **'On-device filter active'**
  String get onboarding_filter_active_title;

  /// Subtitle in privacy shield illustration.
  ///
  /// In en, this message translates to:
  /// **'Only payment alerts are used. Nothing else.'**
  String get onboarding_filter_active_subtitle;

  /// Sample OTP alert title in privacy filter simulation.
  ///
  /// In en, this message translates to:
  /// **'Your login OTP is 482910'**
  String get onboarding_sample_otp_title;

  /// Sample OTP subtitle in privacy filter simulation.
  ///
  /// In en, this message translates to:
  /// **'OTP and password SMS'**
  String get onboarding_sample_otp_sub;

  /// Badge indicating an alert was ignored for privacy.
  ///
  /// In en, this message translates to:
  /// **'IGNORED'**
  String get onboarding_badge_ignored;

  /// Sample personal chat alert title.
  ///
  /// In en, this message translates to:
  /// **'Hey, are we meeting for lunch?'**
  String get onboarding_sample_chat_title;

  /// Sample personal chat alert subtitle.
  ///
  /// In en, this message translates to:
  /// **'Personal chat'**
  String get onboarding_sample_chat_sub;

  /// Sample bank alert subtitle.
  ///
  /// In en, this message translates to:
  /// **'Verified bank transaction alert'**
  String get onboarding_sample_bank_sub;

  /// Badge indicating an alert was parsed and logged.
  ///
  /// In en, this message translates to:
  /// **'LOGGED'**
  String get onboarding_badge_logged;

  /// Heatmaps tab title in pro hub.
  ///
  /// In en, this message translates to:
  /// **'Heatmaps'**
  String get onboarding_tab_heatmaps;

  /// Borrow & Lend tab title in pro hub.
  ///
  /// In en, this message translates to:
  /// **'Borrow & Lend'**
  String get onboarding_tab_borrow_lend;

  /// Categories tab title in pro hub.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get onboarding_tab_categories;

  /// Heatmap card title with month placeholder.
  ///
  /// In en, this message translates to:
  /// **'{month} spend heatmap'**
  String onboarding_heatmap_title(String month);

  /// Daily average label in heatmap preview.
  ///
  /// In en, this message translates to:
  /// **'Daily avg'**
  String get onboarding_heatmap_daily_avg;

  /// Peak spending date label in heatmap preview.
  ///
  /// In en, this message translates to:
  /// **'Peak ({monthShort} 5)'**
  String onboarding_heatmap_peak(String monthShort);

  /// Title in debt card preview.
  ///
  /// In en, this message translates to:
  /// **'Borrow & Lend Tracker'**
  String get onboarding_debt_tracker_title;

  /// Subtitle on sample debt tile.
  ///
  /// In en, this message translates to:
  /// **'Lent • Dinner bill split'**
  String get onboarding_sample_debt_sub;

  /// Due date badge on sample debt tile.
  ///
  /// In en, this message translates to:
  /// **'Due in 3 days'**
  String get onboarding_sample_debt_due;

  /// 1-tap settle button label on sample debt tile.
  ///
  /// In en, this message translates to:
  /// **'1-Tap Settle'**
  String get onboarding_sample_debt_settle;

  /// Title in category preview card.
  ///
  /// In en, this message translates to:
  /// **'Top Spending Categories'**
  String get onboarding_top_categories_title;

  /// Total amount in categories preview.
  ///
  /// In en, this message translates to:
  /// **'{symbol}{amount} total'**
  String onboarding_categories_total(String symbol, String amount);

  /// Category percentage and transaction count summary.
  ///
  /// In en, this message translates to:
  /// **'{pct}% of total • {count} transactions'**
  String onboarding_category_pct_summary(int pct, int count);

  /// Free zero pill badge in onboarding.
  ///
  /// In en, this message translates to:
  /// **'{symbol}0 / forever'**
  String onboarding_zero_forever(String symbol);

  /// Zero pill value proposition header.
  ///
  /// In en, this message translates to:
  /// **'No subscriptions. No ads.'**
  String get onboarding_no_subscriptions;

  /// Zero pill value proposition subtext.
  ///
  /// In en, this message translates to:
  /// **'Every pro feature unlocked from day one.'**
  String get onboarding_pro_unlocked;

  /// Headline in country selection screen.
  ///
  /// In en, this message translates to:
  /// **'Where are you based?\nChoose your currency.'**
  String get onboarding_country_title;

  /// Search bar hint in country selection.
  ///
  /// In en, this message translates to:
  /// **'Search 195+ countries or currencies...'**
  String get onboarding_country_search_hint;

  /// Empty state headline when country search yields no results.
  ///
  /// In en, this message translates to:
  /// **'No matching country found'**
  String get onboarding_country_no_match;

  /// Empty state subtitle when country search yields no results.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Other\" in chips above or check spelling'**
  String get onboarding_country_no_match_hint;

  /// Bottom privacy trust badge on country selection screen.
  ///
  /// In en, this message translates to:
  /// **'100% Private • No Bank Login • {symbol}0 Forever'**
  String onboarding_country_private_badge(String symbol);

  /// National pride title for India.
  ///
  /// In en, this message translates to:
  /// **'Proudly Tuned for India 🇮🇳'**
  String get onboarding_pride_title_in;

  /// National pride title for UAE.
  ///
  /// In en, this message translates to:
  /// **'Optimized for UAE 🇦🇪'**
  String get onboarding_pride_title_ae;

  /// National pride title for US.
  ///
  /// In en, this message translates to:
  /// **'Built for United States 🇺🇸'**
  String get onboarding_pride_title_us;

  /// National pride title for UK.
  ///
  /// In en, this message translates to:
  /// **'Tuned for United Kingdom 🇬🇧'**
  String get onboarding_pride_title_gb;

  /// National pride title for Saudi Arabia.
  ///
  /// In en, this message translates to:
  /// **'Proudly Made for Saudi Arabia 🇸🇦'**
  String get onboarding_pride_title_sa;

  /// National pride title for Canada.
  ///
  /// In en, this message translates to:
  /// **'Tuned for Canada 🇨🇦'**
  String get onboarding_pride_title_ca;

  /// National pride title for Australia.
  ///
  /// In en, this message translates to:
  /// **'Optimized for Australia 🇦🇺'**
  String get onboarding_pride_title_au;

  /// National pride title for Singapore.
  ///
  /// In en, this message translates to:
  /// **'Tuned for Singapore 🇸🇬'**
  String get onboarding_pride_title_sg;

  /// National pride title for Pakistan.
  ///
  /// In en, this message translates to:
  /// **'Tuned for Pakistan 🇵🇰'**
  String get onboarding_pride_title_pk;

  /// National pride title for Bangladesh.
  ///
  /// In en, this message translates to:
  /// **'Tuned for Bangladesh 🇧🇩'**
  String get onboarding_pride_title_bd;

  /// National pride title for Nigeria.
  ///
  /// In en, this message translates to:
  /// **'Tuned for Nigeria 🇳🇬'**
  String get onboarding_pride_title_ng;

  /// National pride title for Kenya.
  ///
  /// In en, this message translates to:
  /// **'Tuned for Kenya 🇰🇪'**
  String get onboarding_pride_title_ke;

  /// National pride title for Germany.
  ///
  /// In en, this message translates to:
  /// **'Optimized for Germany 🇩🇪'**
  String get onboarding_pride_title_de;

  /// National pride title for France.
  ///
  /// In en, this message translates to:
  /// **'Optimized for France 🇫🇷'**
  String get onboarding_pride_title_fr;

  /// National pride title for Japan.
  ///
  /// In en, this message translates to:
  /// **'Tuned for Japan 🇯🇵'**
  String get onboarding_pride_title_jp;

  /// National pride title for Brazil.
  ///
  /// In en, this message translates to:
  /// **'Tuned for Brazil 🇧🇷'**
  String get onboarding_pride_title_br;

  /// Generic fallback national pride title.
  ///
  /// In en, this message translates to:
  /// **'Tuned for {name} {flag}'**
  String onboarding_pride_title_generic(String name, String flag);

  /// National pride subtitle for India.
  ///
  /// In en, this message translates to:
  /// **'Auto-detects UPI & 40+ Indian banks in ₹ (INR)'**
  String get onboarding_pride_sub_in;

  /// National pride subtitle for UAE.
  ///
  /// In en, this message translates to:
  /// **'Auto-detects ENBD, ADCB, FAB & cards in AED'**
  String get onboarding_pride_sub_ae;

  /// National pride subtitle for US.
  ///
  /// In en, this message translates to:
  /// **'Auto-detects Chase, BoA, Amex & Apple Pay in \$'**
  String get onboarding_pride_sub_us;

  /// National pride subtitle for UK.
  ///
  /// In en, this message translates to:
  /// **'Auto-detects Monzo, Barclays, Revolut & cards in £'**
  String get onboarding_pride_sub_gb;

  /// National pride subtitle for Saudi Arabia.
  ///
  /// In en, this message translates to:
  /// **'Auto-detects Al Rajhi, SNB, Riyad & mada in SAR'**
  String get onboarding_pride_sub_sa;

  /// National pride subtitle for Canada.
  ///
  /// In en, this message translates to:
  /// **'Auto-detects RBC, TD, Scotiabank & Interac in CA\$'**
  String get onboarding_pride_sub_ca;

  /// National pride subtitle for Australia.
  ///
  /// In en, this message translates to:
  /// **'Auto-detects CommBank, ANZ, NAB & cards in A\$'**
  String get onboarding_pride_sub_au;

  /// National pride subtitle for Singapore.
  ///
  /// In en, this message translates to:
  /// **'Auto-detects DBS, OCBC, UOB & PayNow in S\$'**
  String get onboarding_pride_sub_sg;

  /// National pride subtitle for Pakistan.
  ///
  /// In en, this message translates to:
  /// **'Auto-detects HBL, Meezan, Raast & JazzCash in Rs'**
  String get onboarding_pride_sub_pk;

  /// National pride subtitle for Bangladesh.
  ///
  /// In en, this message translates to:
  /// **'Auto-detects bKash, Nagad & local banks in ৳'**
  String get onboarding_pride_sub_bd;

  /// National pride subtitle for Nigeria.
  ///
  /// In en, this message translates to:
  /// **'Auto-detects GTBank, Access, Zenith & transfers in ₦'**
  String get onboarding_pride_sub_ng;

  /// National pride subtitle for Kenya.
  ///
  /// In en, this message translates to:
  /// **'Auto-detects M-PESA & Kenyan bank alerts in KSh'**
  String get onboarding_pride_sub_ke;

  /// Generic fallback national pride subtitle.
  ///
  /// In en, this message translates to:
  /// **'100% on-device private tracking in {symbol} ({code})'**
  String onboarding_pride_sub_generic(String symbol, String code);

  /// Category: Food & Dining
  ///
  /// In en, this message translates to:
  /// **'Food & Dining'**
  String get category_food_and_dining;

  /// Category: Groceries
  ///
  /// In en, this message translates to:
  /// **'Groceries'**
  String get category_groceries;

  /// Category: Transport
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get category_transport;

  /// Category: Fuel
  ///
  /// In en, this message translates to:
  /// **'Fuel'**
  String get category_fuel;

  /// Category: Gym & Fitness
  ///
  /// In en, this message translates to:
  /// **'Gym & Fitness'**
  String get category_gym_and_fitness;

  /// Category: Medical
  ///
  /// In en, this message translates to:
  /// **'Medical'**
  String get category_medical;

  /// Category: Education
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get category_education;

  /// Category: Rent
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get category_rent;

  /// Category: Bills & Utilities
  ///
  /// In en, this message translates to:
  /// **'Bills & Utilities'**
  String get category_bills_and_utilities;

  /// Category: Recharge
  ///
  /// In en, this message translates to:
  /// **'Recharge'**
  String get category_recharge;

  /// Category: Coffee
  ///
  /// In en, this message translates to:
  /// **'Coffee'**
  String get category_coffee;

  /// Category: Travel
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get category_travel;

  /// Category: Party
  ///
  /// In en, this message translates to:
  /// **'Party'**
  String get category_party;

  /// Category: Gifts & Charity
  ///
  /// In en, this message translates to:
  /// **'Gifts & Charity'**
  String get category_gifts_and_charity;

  /// Category: Subscriptions
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get category_subscriptions;

  /// Category: Local Food
  ///
  /// In en, this message translates to:
  /// **'Local Food'**
  String get category_local_food;

  /// Category: WiFi
  ///
  /// In en, this message translates to:
  /// **'WiFi'**
  String get category_wifi;

  /// Category: Lending
  ///
  /// In en, this message translates to:
  /// **'Lending'**
  String get category_lending;

  /// Category: Salary
  ///
  /// In en, this message translates to:
  /// **'Salary'**
  String get category_salary;

  /// Category: Freelance
  ///
  /// In en, this message translates to:
  /// **'Freelance'**
  String get category_freelance;

  /// Category: Business
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get category_business;

  /// Category: Investment
  ///
  /// In en, this message translates to:
  /// **'Investment'**
  String get category_investment;

  /// Category: Interest
  ///
  /// In en, this message translates to:
  /// **'Interest'**
  String get category_interest;

  /// Category: Refund
  ///
  /// In en, this message translates to:
  /// **'Refund'**
  String get category_refund;

  /// Category: Gift
  ///
  /// In en, this message translates to:
  /// **'Gift'**
  String get category_gift;

  /// Category: Cashback
  ///
  /// In en, this message translates to:
  /// **'Cashback'**
  String get category_cashback;

  /// Category: Rental Income
  ///
  /// In en, this message translates to:
  /// **'Rental Income'**
  String get category_rental_income;

  /// Category: Borrowing
  ///
  /// In en, this message translates to:
  /// **'Borrowing'**
  String get category_borrowing;

  /// Category: Other
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get category_other;

  /// Transaction type: Income
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get type_income;

  /// Transaction type: Expense
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get type_expense;

  /// Semantics indicator for current onboarding step.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String onboarding_step_indicator(int current, int total);

  /// Sign In button label in auth screens.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get auth_sign_in_button;

  /// Create Account button label in auth screens.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get auth_create_account;

  /// Error banner when internet connection is missing during auth.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Please check your network.'**
  String get auth_no_internet;

  /// Success banner upon email/password login.
  ///
  /// In en, this message translates to:
  /// **'Logged in successfully!'**
  String get auth_login_success;

  /// Success banner upon Google sign in.
  ///
  /// In en, this message translates to:
  /// **'Signed in with Google successfully!'**
  String get auth_google_success;

  /// Warning banner when Google sign in is cancelled by user.
  ///
  /// In en, this message translates to:
  /// **'Sign-in cancelled'**
  String get auth_sign_in_cancelled;

  /// Success banner when entering guest mode.
  ///
  /// In en, this message translates to:
  /// **'Continuing as guest'**
  String get auth_guest_success;

  /// Warning banner when user clicks forgot password without email entered.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address in the box above first'**
  String get auth_enter_email_first;

  /// Success banner after sending password reset link.
  ///
  /// In en, this message translates to:
  /// **'Password reset link sent! Check your inbox.'**
  String get auth_password_reset_sent;

  /// Headline on login screen.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get auth_welcome_back;

  /// Subtitle below login headline.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your Buddy account'**
  String get auth_sign_in_subtitle;

  /// Uppercase label for email address field.
  ///
  /// In en, this message translates to:
  /// **'EMAIL ADDRESS'**
  String get auth_label_email_address;

  /// Hint text for email field.
  ///
  /// In en, this message translates to:
  /// **'Enter your email '**
  String get auth_hint_email;

  /// Validation error when email field is empty.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get auth_error_enter_email;

  /// Validation error when email does not contain @.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get auth_error_valid_email;

  /// Uppercase label for password field.
  ///
  /// In en, this message translates to:
  /// **'PASSWORD'**
  String get auth_label_password;

  /// Hint text for password field on login screen.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get auth_hint_password;

  /// Validation error when password field is empty on login.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get auth_error_enter_password;

  /// Validation error when password length is under 6 characters.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get auth_error_password_min_length;

  /// Button to trigger password reset flow.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get auth_forgot_password;

  /// Button loading label while signing in.
  ///
  /// In en, this message translates to:
  /// **'Signing in...'**
  String get auth_signing_in;

  /// Section divider between direct login and third-party options.
  ///
  /// In en, this message translates to:
  /// **'OR CONTINUE WITH'**
  String get auth_or_continue_with;

  /// Google authentication option button.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get auth_google;

  /// Guest login button label.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get auth_guest;

  /// Prompt asking user if they need to register.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get auth_dont_have_account;

  /// Success banner when account registration completes.
  ///
  /// In en, this message translates to:
  /// **'Account created successfully!'**
  String get auth_signup_success;

  /// Subtitle on account registration screen.
  ///
  /// In en, this message translates to:
  /// **'Start tracking your money effortlessly'**
  String get auth_signup_subtitle;

  /// Uppercase label for full name field.
  ///
  /// In en, this message translates to:
  /// **'FULL NAME'**
  String get auth_label_full_name;

  /// Hint text for full name field.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get auth_hint_full_name;

  /// Validation error when full name field is empty.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get auth_error_enter_name;

  /// Validation error when name length is under 2 characters.
  ///
  /// In en, this message translates to:
  /// **'Name must be at least 2 characters'**
  String get auth_error_name_min_length;

  /// Hint placeholder example for email on signup.
  ///
  /// In en, this message translates to:
  /// **'name@example.com'**
  String get auth_hint_email_example;

  /// Hint text for password on signup screen.
  ///
  /// In en, this message translates to:
  /// **'At least 6 characters'**
  String get auth_hint_password_min;

  /// Validation error when password is empty on signup.
  ///
  /// In en, this message translates to:
  /// **'Please enter a password'**
  String get auth_error_enter_password_signup;

  /// Uppercase label for confirm password field.
  ///
  /// In en, this message translates to:
  /// **'CONFIRM PASSWORD'**
  String get auth_label_confirm_password;

  /// Hint text for confirm password field.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your password'**
  String get auth_hint_confirm_password;

  /// Validation error when confirm password field is empty.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get auth_error_confirm_password;

  /// Validation error when confirm password does not match password.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get auth_error_passwords_do_not_match;

  /// Loading button label while creating account.
  ///
  /// In en, this message translates to:
  /// **'Creating Account...'**
  String get auth_creating_account;

  /// Uppercase OR divider.
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get common_or;

  /// Google registration button label.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get auth_continue_with_google;

  /// Prompt on signup asking user if they already have an account.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get auth_already_have_account_prompt;

  /// Button to explore the app as a guest without signing in.
  ///
  /// In en, this message translates to:
  /// **'Explore as Guest without signing in'**
  String get auth_explore_as_guest;

  /// Password strength meter label: weak.
  ///
  /// In en, this message translates to:
  /// **'Weak (use 8+ chars & numbers)'**
  String get auth_password_weak;

  /// Password strength meter label: good.
  ///
  /// In en, this message translates to:
  /// **'Good password'**
  String get auth_password_good;

  /// Password strength meter label: strong.
  ///
  /// In en, this message translates to:
  /// **'Strong password'**
  String get auth_password_strong;

  /// Password strength meter label: minimum characters.
  ///
  /// In en, this message translates to:
  /// **'Minimum 6 characters'**
  String get auth_password_min_chars;

  /// Security and encryption trust badge header.
  ///
  /// In en, this message translates to:
  /// **'256-bit AES encryption  •  Offline-first  •  Private'**
  String get auth_trust_encryption;

  /// Security trust badge description.
  ///
  /// In en, this message translates to:
  /// **'Your financial data never leaves your device without consent.'**
  String get auth_trust_consent;

  /// Relative date label: Today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get date_today;

  /// Relative date label: Yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get date_yesterday;

  /// Morning greeting on home screen.
  ///
  /// In en, this message translates to:
  /// **'Good morning,'**
  String get home_greeting_morning;

  /// Afternoon greeting on home screen.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon,'**
  String get home_greeting_afternoon;

  /// Evening greeting on home screen.
  ///
  /// In en, this message translates to:
  /// **'Good evening,'**
  String get home_greeting_evening;

  /// Hero label for net balance on home screen.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get home_balance_label;

  /// Hero label for monthly income on home screen.
  ///
  /// In en, this message translates to:
  /// **'Monthly Income'**
  String get home_monthly_income_label;

  /// Hero label for monthly expenses on home screen.
  ///
  /// In en, this message translates to:
  /// **'Monthly Expenses'**
  String get home_monthly_expenses_label;

  /// Segmented tab title for Balance on home screen.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get home_tab_balance;

  /// Segmented tab title for Income on home screen.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get home_tab_income;

  /// Segmented tab title for Expense on home screen.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get home_tab_expense;

  /// Trend capsule subtitle when balance is non-negative.
  ///
  /// In en, this message translates to:
  /// **'Net Available'**
  String get home_badge_net_available;

  /// Trend capsule subtitle when balance is negative.
  ///
  /// In en, this message translates to:
  /// **'Deficit this month'**
  String get home_badge_deficit;

  /// Trend capsule subtitle for income tab.
  ///
  /// In en, this message translates to:
  /// **'Total Received this month'**
  String get home_badge_received;

  /// Trend capsule subtitle for expense tab.
  ///
  /// In en, this message translates to:
  /// **'Total Spent this month'**
  String get home_badge_spent;

  /// Small badge showing debts excluded from home balance calculation.
  ///
  /// In en, this message translates to:
  /// **'Debts Excluded'**
  String get home_badge_debts_excluded;

  /// Header title above income transactions on home screen.
  ///
  /// In en, this message translates to:
  /// **'Recent Income'**
  String get home_header_recent_income;

  /// Header title above expense transactions on home screen.
  ///
  /// In en, this message translates to:
  /// **'Recent Expenses'**
  String get home_header_recent_expenses;

  /// Header title above all transactions on home screen.
  ///
  /// In en, this message translates to:
  /// **'Recent Transactions'**
  String get home_header_recent_transactions;

  /// Button label to open transaction history from home screen.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get home_header_history;

  /// Empty state title when no income transactions exist.
  ///
  /// In en, this message translates to:
  /// **'No income transactions'**
  String get home_empty_income_title;

  /// Empty state title when no expense transactions exist.
  ///
  /// In en, this message translates to:
  /// **'No expense transactions'**
  String get home_empty_expenses_title;

  /// Empty state title when no transactions exist.
  ///
  /// In en, this message translates to:
  /// **'No transactions yet'**
  String get home_empty_transactions_title;

  /// Empty state subtitle prompting to add an income transaction.
  ///
  /// In en, this message translates to:
  /// **'Tap to add an income transaction'**
  String get home_empty_income_sub;

  /// Empty state subtitle prompting to add an expense transaction.
  ///
  /// In en, this message translates to:
  /// **'Tap to add an expense transaction'**
  String get home_empty_expenses_sub;

  /// Empty state subtitle prompting to add first transaction.
  ///
  /// In en, this message translates to:
  /// **'Tap to add your first transaction'**
  String get home_empty_transactions_sub;

  /// Button to view all income in History screen.
  ///
  /// In en, this message translates to:
  /// **'View all income in History'**
  String get home_cta_view_all_income;

  /// Button to view all expenses in History screen.
  ///
  /// In en, this message translates to:
  /// **'View all expenses in History'**
  String get home_cta_view_all_expenses;

  /// Button to view all transactions in History screen.
  ///
  /// In en, this message translates to:
  /// **'View all transactions in History'**
  String get home_cta_view_all_transactions;

  /// Snackbar message confirming auto-tracking has been activated.
  ///
  /// In en, this message translates to:
  /// **'Auto-tracking is active! Bank & UPI SMS will log automatically.'**
  String get home_prompt_active_snackbar;

  /// Title of the auto-tracking permission prompt sheet.
  ///
  /// In en, this message translates to:
  /// **'Turn On Auto-Tracking?'**
  String get home_prompt_title;

  /// Description explaining auto-tracking functionality.
  ///
  /// In en, this message translates to:
  /// **'Buddy can automatically track your expenses by securely reading bank & UPI notifications so you never have to log them manually.'**
  String get home_prompt_desc;

  /// Feature 1 title in auto-tracking prompt.
  ///
  /// In en, this message translates to:
  /// **'Instant & Hands-Free'**
  String get home_prompt_f1_title;

  /// Feature 1 description in auto-tracking prompt.
  ///
  /// In en, this message translates to:
  /// **'Auto-logs expenses from GPay, PhonePe, Paytm & SMS'**
  String get home_prompt_f1_desc;

  /// Feature 2 title in auto-tracking prompt.
  ///
  /// In en, this message translates to:
  /// **'100% Private & On-Device'**
  String get home_prompt_f2_title;

  /// Feature 2 description in auto-tracking prompt.
  ///
  /// In en, this message translates to:
  /// **'Notifications are read locally. No SMS data ever leaves your device'**
  String get home_prompt_f2_desc;

  /// Feature 3 title in auto-tracking prompt.
  ///
  /// In en, this message translates to:
  /// **'Full Control Anytime'**
  String get home_prompt_f3_title;

  /// Feature 3 description in auto-tracking prompt.
  ///
  /// In en, this message translates to:
  /// **'Pause or turn it off whenever you want in Settings'**
  String get home_prompt_f3_desc;

  /// Snackbar directing user to enable notification access for Buddy.
  ///
  /// In en, this message translates to:
  /// **'Enable \"Buddy\" in Notification Access settings to start auto-tracking!'**
  String get home_prompt_enable_snackbar;

  /// Primary action button to turn on auto-tracking.
  ///
  /// In en, this message translates to:
  /// **'Turn On Auto-Tracking'**
  String get home_prompt_btn_turn_on;

  /// Secondary action button to dismiss auto-tracking prompt.
  ///
  /// In en, this message translates to:
  /// **'Maybe Later'**
  String get home_prompt_btn_maybe_later;

  /// Title when editing a transaction.
  ///
  /// In en, this message translates to:
  /// **'Edit Transaction'**
  String get txn_edit_title;

  /// Title when creating a new transaction.
  ///
  /// In en, this message translates to:
  /// **'New Transaction'**
  String get txn_new_title;

  /// Subtitle on add transaction header for expense.
  ///
  /// In en, this message translates to:
  /// **'Record an expense you made'**
  String get txn_record_expense_subtitle;

  /// Subtitle on add transaction header for income.
  ///
  /// In en, this message translates to:
  /// **'Record income you received'**
  String get txn_record_income_subtitle;

  /// Label and badge for amount field.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get txn_amount_label;

  /// Section label for Category selector.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get txn_category_label;

  /// Section label for optional note field.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get txn_note_optional_label;

  /// Section label for date selector.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get txn_date_label;

  /// Hint text for transaction note input.
  ///
  /// In en, this message translates to:
  /// **'e.g., Lunch with friends, Groceries...'**
  String get txn_note_hint;

  /// Button to view all categories with total count.
  ///
  /// In en, this message translates to:
  /// **'View All ({count})'**
  String txn_view_all_categories(int count);

  /// Chip to open all categories with total count.
  ///
  /// In en, this message translates to:
  /// **'More ({count})'**
  String txn_more_count(int count);

  /// Badge showing category is currently selected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get txn_category_selected;

  /// Chip title to browse additional categories.
  ///
  /// In en, this message translates to:
  /// **'More Categories'**
  String get txn_more_categories;

  /// Subtitle showing number of additional category options.
  ///
  /// In en, this message translates to:
  /// **'+{count} more options'**
  String txn_more_options_count(int count);

  /// Subtitle when remaining count is 0.
  ///
  /// In en, this message translates to:
  /// **'View all category options'**
  String get txn_view_all_category_options;

  /// Title in all categories sheet for expense.
  ///
  /// In en, this message translates to:
  /// **'Expense Categories'**
  String get txn_expense_categories_title;

  /// Title in all categories sheet for income.
  ///
  /// In en, this message translates to:
  /// **'Income Categories'**
  String get txn_income_categories_title;

  /// Subtitle showing available category count in sheet.
  ///
  /// In en, this message translates to:
  /// **'{count} categories available'**
  String txn_categories_available(int count);

  /// Placeholder for category search input.
  ///
  /// In en, this message translates to:
  /// **'Search categories...'**
  String get txn_search_categories_hint;

  /// Empty state when category search yields no results.
  ///
  /// In en, this message translates to:
  /// **'No categories found'**
  String get txn_no_categories_found;

  /// Title of delete category confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Delete Category?'**
  String get txn_delete_category_title;

  /// Message in delete category confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\"?\n\nExisting transactions with this category will remain intact, but this category will be removed from your list.'**
  String txn_delete_category_confirm(String name);

  /// Snackbar confirming category deletion.
  ///
  /// In en, this message translates to:
  /// **'Category \"{name}\" deleted'**
  String txn_category_deleted(String name);

  /// Snackbar error message when category deletion fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete category: {error}'**
  String txn_delete_category_error(String error);

  /// Button label to update existing expense transaction.
  ///
  /// In en, this message translates to:
  /// **'Update Expense'**
  String get txn_update_expense;

  /// Button label to update existing income transaction.
  ///
  /// In en, this message translates to:
  /// **'Update Income'**
  String get txn_update_income;

  /// Button label to save new expense transaction.
  ///
  /// In en, this message translates to:
  /// **'Save Expense'**
  String get txn_save_expense;

  /// Button label to save new income transaction.
  ///
  /// In en, this message translates to:
  /// **'Save Income'**
  String get txn_save_income;

  /// Validation error when amount field is empty.
  ///
  /// In en, this message translates to:
  /// **'Please enter an amount'**
  String get txn_error_enter_amount;

  /// Validation error when amount is invalid or zero.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount'**
  String get txn_error_valid_amount;

  /// Validation error when no category is selected.
  ///
  /// In en, this message translates to:
  /// **'Please select a category'**
  String get txn_error_select_category;

  /// Success banner when transaction is updated online.
  ///
  /// In en, this message translates to:
  /// **'Transaction updated!'**
  String get txn_updated_online;

  /// Success banner when transaction is updated while offline.
  ///
  /// In en, this message translates to:
  /// **'Transaction updated locally! (Will sync when online)'**
  String get txn_updated_offline;

  /// Success banner when transaction is saved online.
  ///
  /// In en, this message translates to:
  /// **'Transaction saved!'**
  String get txn_saved_online;

  /// Success banner when transaction is saved while offline.
  ///
  /// In en, this message translates to:
  /// **'Transaction saved locally! (Will sync when online)'**
  String get txn_saved_offline;

  /// Error banner when transaction save fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to save. Please try again.'**
  String get txn_save_failed;

  /// Title of create category modal.
  ///
  /// In en, this message translates to:
  /// **'Create Category'**
  String get cat_create_title;

  /// Subtitle in create category modal for expense.
  ///
  /// In en, this message translates to:
  /// **'Add a custom expense category'**
  String get cat_add_custom_expense;

  /// Subtitle in create category modal for income.
  ///
  /// In en, this message translates to:
  /// **'Add a custom income category'**
  String get cat_add_custom_income;

  /// Default preview placeholder for category name.
  ///
  /// In en, this message translates to:
  /// **'Category Preview'**
  String get cat_preview_default;

  /// Subtitle on live preview card for expense category.
  ///
  /// In en, this message translates to:
  /// **'Expense • Custom Category'**
  String get cat_expense_custom_subtitle;

  /// Subtitle on live preview card for income category.
  ///
  /// In en, this message translates to:
  /// **'Income • Custom Category'**
  String get cat_income_custom_subtitle;

  /// Badge text on category live preview card.
  ///
  /// In en, this message translates to:
  /// **'PREVIEW'**
  String get cat_preview_badge;

  /// Label for category name textfield.
  ///
  /// In en, this message translates to:
  /// **'Category Name'**
  String get cat_name_label;

  /// Hint text for category name input.
  ///
  /// In en, this message translates to:
  /// **'e.g., Starbucks, Books, Gym'**
  String get cat_name_hint;

  /// Section label for category color palette.
  ///
  /// In en, this message translates to:
  /// **'Category Color'**
  String get cat_color_label;

  /// Section label for category icon picker.
  ///
  /// In en, this message translates to:
  /// **'Choose Icon'**
  String get cat_choose_icon_label;

  /// Button to save newly created category.
  ///
  /// In en, this message translates to:
  /// **'Save Category'**
  String get cat_save_button;

  /// Snackbar message confirming new category addition.
  ///
  /// In en, this message translates to:
  /// **'Category \"{name}\" added'**
  String cat_added_success(String name);

  /// AppBar title on TransactionDetailScreen.
  ///
  /// In en, this message translates to:
  /// **'Transaction Details'**
  String get detail_appbar_title;

  /// AppBar subtitle for income transaction in details screen.
  ///
  /// In en, this message translates to:
  /// **'Income • Recorded in Buddy'**
  String get detail_subtitle_income;

  /// AppBar subtitle for expense transaction in details screen.
  ///
  /// In en, this message translates to:
  /// **'Expense • Recorded in Buddy'**
  String get detail_subtitle_expense;

  /// Badge indicating transaction was auto-detected.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get detail_badge_auto;

  /// Header above amount for income in details screen.
  ///
  /// In en, this message translates to:
  /// **'Total Income Received'**
  String get detail_total_income_received;

  /// Header above amount for expense in details screen.
  ///
  /// In en, this message translates to:
  /// **'Total Amount Spent'**
  String get detail_total_amount_spent;

  /// Status pill label in transaction details.
  ///
  /// In en, this message translates to:
  /// **'Recorded in Buddy'**
  String get detail_recorded_in_buddy;

  /// Meta grid label for time in details screen.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get detail_meta_time_label;

  /// Meta grid subvalue for time in details screen.
  ///
  /// In en, this message translates to:
  /// **'Logged at'**
  String get detail_meta_time_subvalue;

  /// Meta grid subvalue for category in details screen.
  ///
  /// In en, this message translates to:
  /// **'Classification'**
  String get detail_meta_category_subvalue;

  /// Meta grid label for transaction ID.
  ///
  /// In en, this message translates to:
  /// **'Transaction ID'**
  String get detail_meta_id_label;

  /// Meta grid subvalue for transaction ID.
  ///
  /// In en, this message translates to:
  /// **'System Reference'**
  String get detail_meta_id_subvalue;

  /// Header for entry source section in details screen.
  ///
  /// In en, this message translates to:
  /// **'ENTRY SOURCE'**
  String get detail_entry_source_header;

  /// Name for manually created transaction source.
  ///
  /// In en, this message translates to:
  /// **'Manual Entry'**
  String get detail_source_manual_name;

  /// Subtitle for manually created transaction source.
  ///
  /// In en, this message translates to:
  /// **'Created manually in Buddy'**
  String get detail_source_manual_sub;

  /// Badge for manually created transaction source.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get detail_source_manual_badge;

  /// Name for bank SMS source.
  ///
  /// In en, this message translates to:
  /// **'Bank SMS'**
  String get detail_source_bank_sms;

  /// Subtitle for smart auto detection source.
  ///
  /// In en, this message translates to:
  /// **'Smart Auto-Detection'**
  String get detail_source_smart_auto;

  /// Subtitle for auto-detected payment source.
  ///
  /// In en, this message translates to:
  /// **'Auto-detected payment'**
  String get detail_source_auto_payment;

  /// Subtitle for auto-detected bank alert source.
  ///
  /// In en, this message translates to:
  /// **'Auto-detected bank alert'**
  String get detail_source_auto_bank_alert;

  /// Subtitle for smart SMS detection source.
  ///
  /// In en, this message translates to:
  /// **'Smart SMS Detection'**
  String get detail_source_smart_sms;

  /// Subtitle for SMS detected transaction.
  ///
  /// In en, this message translates to:
  /// **'Auto-detected via SMS'**
  String get detail_source_auto_sms;

  /// Generic auto-detected subtitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-detected'**
  String get detail_source_auto_generic;

  /// Subtitle for app package detected transaction.
  ///
  /// In en, this message translates to:
  /// **'Auto-detected application'**
  String get detail_source_auto_app;

  /// Subtitle for card detected transaction.
  ///
  /// In en, this message translates to:
  /// **'Auto-detected card/payment'**
  String get detail_source_auto_card;

  /// Header for notes and remarks section in details screen.
  ///
  /// In en, this message translates to:
  /// **'NOTES & REMARKS'**
  String get detail_notes_and_remarks;

  /// Bottom button in details screen to open receipt.
  ///
  /// In en, this message translates to:
  /// **'Open Receipt'**
  String get detail_open_receipt;

  /// Title of receipt and export bottom sheet.
  ///
  /// In en, this message translates to:
  /// **'Receipt & Export'**
  String get detail_sheet_title;

  /// Subtitle of receipt and export bottom sheet.
  ///
  /// In en, this message translates to:
  /// **'Digital PDF Statement ready'**
  String get detail_sheet_subtitle;

  /// Action tile title to open receipt document.
  ///
  /// In en, this message translates to:
  /// **'Open Document'**
  String get detail_action_open_title;

  /// Action tile subtitle to open receipt document.
  ///
  /// In en, this message translates to:
  /// **'View high-resolution receipt on your device'**
  String get detail_action_open_sub;

  /// Action tile title to share PDF receipt.
  ///
  /// In en, this message translates to:
  /// **'Share PDF Receipt'**
  String get detail_action_share_title;

  /// Action tile subtitle to share PDF receipt.
  ///
  /// In en, this message translates to:
  /// **'Send via WhatsApp, Mail, Telegram, or AirDrop'**
  String get detail_action_share_sub;

  /// Action tile title to print receipt.
  ///
  /// In en, this message translates to:
  /// **'Print Receipt'**
  String get detail_action_print_title;

  /// Action tile subtitle to print receipt.
  ///
  /// In en, this message translates to:
  /// **'Send to connected wireless printer'**
  String get detail_action_print_sub;

  /// Title of delete transaction confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Delete transaction?'**
  String get detail_delete_title;

  /// Content of delete transaction confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this transaction? This action cannot be undone.'**
  String get detail_delete_confirm;

  /// Snackbar error message when generating PDF fails.
  ///
  /// In en, this message translates to:
  /// **'Error generating PDF: {error}'**
  String detail_pdf_error(String error);

  /// App bar title on filtered transactions screen when showing all.
  ///
  /// In en, this message translates to:
  /// **'All Transactions'**
  String get filtered_title_all;

  /// App bar title on filtered transactions screen when showing income.
  ///
  /// In en, this message translates to:
  /// **'Income Transactions'**
  String get filtered_title_income;

  /// App bar title on filtered transactions screen when showing expense.
  ///
  /// In en, this message translates to:
  /// **'Expense Transactions'**
  String get filtered_title_expense;

  /// Toggle pill label for today view on filtered transactions screen.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get filtered_toggle_today;

  /// Toggle pill label for this month view on filtered transactions screen.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get filtered_toggle_this_month;

  /// Summary card label for total on filtered transactions screen.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get filtered_total_label;

  /// Empty state title when there are no transactions of any type.
  ///
  /// In en, this message translates to:
  /// **'No transactions'**
  String get filtered_empty_all;

  /// Empty state title when there are no income transactions.
  ///
  /// In en, this message translates to:
  /// **'No income transactions'**
  String get filtered_empty_income;

  /// Empty state title when there are no expense transactions.
  ///
  /// In en, this message translates to:
  /// **'No expense transactions'**
  String get filtered_empty_expense;

  /// Empty state subtitle showing the target date or month.
  ///
  /// In en, this message translates to:
  /// **'for {date}'**
  String filtered_empty_for_date(String date);

  /// App bar title on statistics screen.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get stats_appbar_title;

  /// Snackbar info when exporting PDF with no transactions.
  ///
  /// In en, this message translates to:
  /// **'No transactions found for this period'**
  String get stats_pdf_no_txns;

  /// Daily PDF report title.
  ///
  /// In en, this message translates to:
  /// **'Daily Report'**
  String get stats_report_daily;

  /// Weekly PDF report title.
  ///
  /// In en, this message translates to:
  /// **'Weekly Report'**
  String get stats_report_weekly;

  /// Monthly PDF report title.
  ///
  /// In en, this message translates to:
  /// **'Monthly Report'**
  String get stats_report_monthly;

  /// Yearly PDF report title.
  ///
  /// In en, this message translates to:
  /// **'Yearly Report'**
  String get stats_report_yearly;

  /// Title of sheet when PDF report is ready.
  ///
  /// In en, this message translates to:
  /// **'Report ready'**
  String get stats_report_ready;

  /// Option to open PDF report.
  ///
  /// In en, this message translates to:
  /// **'Open PDF'**
  String get stats_pdf_open;

  /// Option to share PDF report.
  ///
  /// In en, this message translates to:
  /// **'Share PDF'**
  String get stats_pdf_share;

  /// Option to print PDF report.
  ///
  /// In en, this message translates to:
  /// **'Print PDF'**
  String get stats_pdf_print;

  /// Picker sheet title to select day.
  ///
  /// In en, this message translates to:
  /// **'Select day'**
  String get stats_picker_select_day;

  /// Picker sheet title to select week.
  ///
  /// In en, this message translates to:
  /// **'Select week'**
  String get stats_picker_select_week;

  /// Picker sheet title to select month.
  ///
  /// In en, this message translates to:
  /// **'Select month'**
  String get stats_picker_select_month;

  /// Picker sheet title to select year.
  ///
  /// In en, this message translates to:
  /// **'Select year'**
  String get stats_picker_select_year;

  /// Tag badge for current week in picker.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get stats_this_week;

  /// Tag badge for last week in picker.
  ///
  /// In en, this message translates to:
  /// **'Last week'**
  String get stats_last_week;

  /// Period tab label for day.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get stats_period_day;

  /// Period tab label for week.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get stats_period_week;

  /// Period tab label for month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get stats_period_month;

  /// Period tab label for year.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get stats_period_year;

  /// Visual mode selector tab label for chart.
  ///
  /// In en, this message translates to:
  /// **'Chart'**
  String get stats_mode_chart;

  /// Visual mode selector tab label for calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get stats_mode_calendar;

  /// Center donut label when showing expense.
  ///
  /// In en, this message translates to:
  /// **'Total spent'**
  String get stats_total_spent;

  /// Center donut label when showing income.
  ///
  /// In en, this message translates to:
  /// **'Total earned'**
  String get stats_total_earned;

  /// Center donut subvalue showing percentage of total.
  ///
  /// In en, this message translates to:
  /// **'{pct}% of total'**
  String stats_pct_of_total(String pct);

  /// Count of categories.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 category} other{{count} categories}}'**
  String stats_category_count(num count);

  /// Comparison period name: yesterday.
  ///
  /// In en, this message translates to:
  /// **'yesterday'**
  String get stats_compare_yesterday;

  /// Comparison period name: last week.
  ///
  /// In en, this message translates to:
  /// **'last week'**
  String get stats_compare_last_week;

  /// Comparison period name: last month.
  ///
  /// In en, this message translates to:
  /// **'last month'**
  String get stats_compare_last_month;

  /// Comparison period name: last year.
  ///
  /// In en, this message translates to:
  /// **'last year'**
  String get stats_compare_last_year;

  /// Reset slice filter pill with category name.
  ///
  /// In en, this message translates to:
  /// **'Reset: {name}'**
  String stats_reset_filter(String name);

  /// Comparison badge text.
  ///
  /// In en, this message translates to:
  /// **'{pct}% vs {period}'**
  String stats_vs_comparison(String pct, String period);

  /// Donut hint to tap slice.
  ///
  /// In en, this message translates to:
  /// **'Tap a slice to filter'**
  String get stats_tap_slice_to_filter;

  /// Empty timeline message for today in hero calendar.
  ///
  /// In en, this message translates to:
  /// **'No transactions recorded for today'**
  String get stats_no_txns_today;

  /// Empty state subtitle in hero header.
  ///
  /// In en, this message translates to:
  /// **'Nothing recorded for {range}'**
  String stats_nothing_recorded(String range);

  /// Header title of category breakdown section.
  ///
  /// In en, this message translates to:
  /// **'Category Breakdown'**
  String get stats_category_breakdown;

  /// Reset button in category breakdown header.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get stats_reset;

  /// Label when there is no peak activity.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get stats_peak_none;

  /// Average per transaction label on day tab.
  ///
  /// In en, this message translates to:
  /// **'Avg / Txn'**
  String get stats_avg_txn;

  /// Average subtitle on day tab.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 txn today} other{{count} txns today}}'**
  String stats_avg_sub_day(num count);

  /// Monthly average label on year tab.
  ///
  /// In en, this message translates to:
  /// **'Monthly Avg'**
  String get stats_avg_monthly;

  /// Active months subtitle on year tab.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 active mo} other{{count} active mos}}'**
  String stats_avg_sub_year(num count);

  /// Daily average label on week/month tab.
  ///
  /// In en, this message translates to:
  /// **'Daily Avg'**
  String get stats_avg_daily;

  /// Active days subtitle on week/month tab.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 active day} other{{count} active days}}'**
  String stats_avg_sub_month(num count);

  /// Peak spend tile title for expenses.
  ///
  /// In en, this message translates to:
  /// **'Peak Spend'**
  String get stats_peak_spend;

  /// Peak income tile title for income.
  ///
  /// In en, this message translates to:
  /// **'Peak Income'**
  String get stats_peak_income;

  /// Peak tile subtitle when peak exists.
  ///
  /// In en, this message translates to:
  /// **'Peak · {label}'**
  String stats_peak_label(String label);

  /// Peak tile subtitle when no activity.
  ///
  /// In en, this message translates to:
  /// **'No activity'**
  String get stats_no_activity;

  /// Transaction count subtitle in category ledger and sheet.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 transaction} other{{count} transactions}}'**
  String stats_txn_count(num count);

  /// Empty state title when there are no expenses in period.
  ///
  /// In en, this message translates to:
  /// **'No expenses here'**
  String get stats_empty_title_expense;

  /// Empty state title when there is no income in period.
  ///
  /// In en, this message translates to:
  /// **'No income here'**
  String get stats_empty_title_income;

  /// Empty state subtitle in bottom section.
  ///
  /// In en, this message translates to:
  /// **'Use the arrows above to look at another period.'**
  String get stats_empty_sub;

  /// Empty state inside transactions sheet.
  ///
  /// In en, this message translates to:
  /// **'No transactions found.'**
  String get stats_no_txns_found;

  /// Snackbar message when separate debt mode is turned on.
  ///
  /// In en, this message translates to:
  /// **'Separate Mode ON: Dues won\'t affect your main wallet balance'**
  String get debt_snack_separate_on;

  /// Snackbar message when combined debt mode is turned on.
  ///
  /// In en, this message translates to:
  /// **'Combined Mode: Dues are added to your main wallet balance'**
  String get debt_snack_separate_off;

  /// Title of the Borrow & Lend screen.
  ///
  /// In en, this message translates to:
  /// **'Borrow & Lend'**
  String get debt_title;

  /// Subtitle of the Borrow & Lend screen.
  ///
  /// In en, this message translates to:
  /// **'Track friend dues, debts & repayments'**
  String get debt_subtitle;

  /// Label for the separate dues toggle switch in header.
  ///
  /// In en, this message translates to:
  /// **'Separate'**
  String get debt_separate_toggle;

  /// Hero label for net balance.
  ///
  /// In en, this message translates to:
  /// **'Net Balance'**
  String get debt_hero_net_balance;

  /// Hero label for lent amount.
  ///
  /// In en, this message translates to:
  /// **'To Receive (Lent)'**
  String get debt_hero_to_receive_lent;

  /// Hero label for borrowed amount.
  ///
  /// In en, this message translates to:
  /// **'To Pay (Borrowed)'**
  String get debt_hero_to_pay_borrowed;

  /// Hero trend badge when net balance is zero.
  ///
  /// In en, this message translates to:
  /// **'All Settled'**
  String get debt_hero_all_settled;

  /// Hero trend badge when user is owed net.
  ///
  /// In en, this message translates to:
  /// **'You are owed net'**
  String get debt_hero_you_are_owed_net;

  /// Hero trend badge when user owes net.
  ///
  /// In en, this message translates to:
  /// **'You owe net'**
  String get debt_hero_you_owe_net;

  /// Hero trend badge when no dues pending.
  ///
  /// In en, this message translates to:
  /// **'No Pending Dues'**
  String get debt_hero_no_pending_dues;

  /// Hero badge for count of pending lent debts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Pending to Receive} other{{count} Pending to Receive}}'**
  String debt_hero_pending_to_receive(num count);

  /// Hero badge for count of pending borrowed debts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Pending to Pay} other{{count} Pending to Pay}}'**
  String debt_hero_pending_to_pay(num count);

  /// Tab label for lent dues to receive.
  ///
  /// In en, this message translates to:
  /// **'To Receive'**
  String get debt_tab_to_receive;

  /// Tab label for borrowed dues to pay.
  ///
  /// In en, this message translates to:
  /// **'To Pay'**
  String get debt_tab_to_pay;

  /// Title of the separate vs combined dues info sheet.
  ///
  /// In en, this message translates to:
  /// **'Keep Dues Separate?'**
  String get debt_sync_dialog_title;

  /// Subtitle of the separate vs combined dues info sheet.
  ///
  /// In en, this message translates to:
  /// **'Choose if personal borrow & lend money changes your main wallet balance.'**
  String get debt_sync_dialog_subtitle;

  /// Title of switch inside sync dialog.
  ///
  /// In en, this message translates to:
  /// **'Keep Separate'**
  String get debt_sync_keep_separate;

  /// Description when separate mode is on.
  ///
  /// In en, this message translates to:
  /// **'ON: Dues stay only in this tab'**
  String get debt_sync_on_desc;

  /// Description when separate mode is off.
  ///
  /// In en, this message translates to:
  /// **'OFF (Default): Dues are combined with your wallet balance'**
  String get debt_sync_off_desc;

  /// Bullet 1 title in info dialog.
  ///
  /// In en, this message translates to:
  /// **'When OFF (Default — Combined)'**
  String get debt_sync_bullet1_title;

  /// Bullet 1 description in info dialog.
  ///
  /// In en, this message translates to:
  /// **'Money friends owe you is added to your total balance. Money you owe others is taken out. Both reflect in Home and Statistics.'**
  String get debt_sync_bullet1_desc;

  /// Bullet 2 title in info dialog.
  ///
  /// In en, this message translates to:
  /// **'When ON (Separate)'**
  String get debt_sync_bullet2_title;

  /// Bullet 2 description in info dialog.
  ///
  /// In en, this message translates to:
  /// **'Borrow & Lend stays only in this tab. Your main wallet balance and statistics will ignore your friend dues completely.'**
  String get debt_sync_bullet2_desc;

  /// Bullet 3 title in info dialog.
  ///
  /// In en, this message translates to:
  /// **'Saved to Your Account'**
  String get debt_sync_bullet3_title;

  /// Bullet 3 description in info dialog.
  ///
  /// In en, this message translates to:
  /// **'Your choice is automatically remembered across app restarts and re-installs.'**
  String get debt_sync_bullet3_desc;

  /// Dismiss button for info dialog.
  ///
  /// In en, this message translates to:
  /// **'Got It'**
  String get debt_sync_got_it;

  /// Status slider tab for all debts.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get debt_status_all;

  /// Status slider tab for pending debts.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get debt_status_pending;

  /// Status slider tab for settled debts.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get debt_status_settled;

  /// Debt status pill when paid on time with date.
  ///
  /// In en, this message translates to:
  /// **'Paid on time ({date})'**
  String debt_status_paid_on_time_with_date(String date);

  /// Debt status pill when paid on time without date.
  ///
  /// In en, this message translates to:
  /// **'Paid on time'**
  String get debt_status_paid_on_time;

  /// Debt status pill when paid late with date.
  ///
  /// In en, this message translates to:
  /// **'Paid {days}d late ({date})'**
  String debt_status_paid_late_with_date(num days, String date);

  /// Debt status pill when paid late without date.
  ///
  /// In en, this message translates to:
  /// **'Paid {days}d late'**
  String debt_status_paid_late(num days);

  /// Debt status pill settled with date.
  ///
  /// In en, this message translates to:
  /// **'Settled on {date}'**
  String debt_status_settled_on_date(String date);

  /// Debt status pill settled alone.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get debt_status_settled_alone;

  /// Debt status pill for due today.
  ///
  /// In en, this message translates to:
  /// **'Due Today!'**
  String get debt_status_due_today;

  /// Debt status pill for overdue days.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Overdue by 1 day} other{Overdue by {count} days}}'**
  String debt_status_overdue_days(num count);

  /// Debt status pill due tomorrow.
  ///
  /// In en, this message translates to:
  /// **'Due tomorrow'**
  String get debt_status_due_tomorrow;

  /// Debt status pill due in days.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Due in 1 day} other{Due in {count} days}}'**
  String debt_status_due_in_days(num count);

  /// Fallback name when person name is empty for lent debt.
  ///
  /// In en, this message translates to:
  /// **'Friend (Lent)'**
  String get debt_fallback_friend_lent;

  /// Fallback name when person name is empty for borrowed debt.
  ///
  /// In en, this message translates to:
  /// **'Friend (Borrowed)'**
  String get debt_fallback_friend_borrowed;

  /// Given on date subtitle for lent debt.
  ///
  /// In en, this message translates to:
  /// **'Given on {date}'**
  String debt_given_on_date(String date);

  /// Taken on date subtitle for borrowed debt.
  ///
  /// In en, this message translates to:
  /// **'Taken on {date}'**
  String debt_taken_on_date(String date);

  /// Repayment progress section title.
  ///
  /// In en, this message translates to:
  /// **'Repayment Progress'**
  String get debt_repayment_progress;

  /// Repayment progress detail text.
  ///
  /// In en, this message translates to:
  /// **'{percent}% • Paid {paid} of {total}'**
  String debt_repayment_progress_desc(num percent, String paid, String total);

  /// Repay date chip label.
  ///
  /// In en, this message translates to:
  /// **'Repay: {date}'**
  String debt_repay_date(String date);

  /// Action button to remind friend on WhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Remind'**
  String get debt_action_remind;

  /// Action button to settle lent debt.
  ///
  /// In en, this message translates to:
  /// **'Settle'**
  String get debt_action_settle;

  /// Action button to repay borrowed debt.
  ///
  /// In en, this message translates to:
  /// **'Repay'**
  String get debt_action_repay;

  /// Action button to reopen settled debt.
  ///
  /// In en, this message translates to:
  /// **'Reopen'**
  String get debt_action_reopen;

  /// Empty state title when filter returns 0 records.
  ///
  /// In en, this message translates to:
  /// **'No matching records'**
  String get debt_empty_filtered_title;

  /// Empty state title when there are no records.
  ///
  /// In en, this message translates to:
  /// **'No borrow or lend records yet'**
  String get debt_empty_title;

  /// Empty state subtitle when filter returns 0 records.
  ///
  /// In en, this message translates to:
  /// **'Try selecting a different filter above'**
  String get debt_empty_filtered_subtitle;

  /// Empty state subtitle when there are no records.
  ///
  /// In en, this message translates to:
  /// **'Lend money to friends or track what you owe.\nAutomatic expense & income tracking built-in!'**
  String get debt_empty_subtitle;

  /// Button to clear filters and show all records.
  ///
  /// In en, this message translates to:
  /// **'Show All Records'**
  String get debt_empty_show_all;

  /// Button to add the first debt record.
  ///
  /// In en, this message translates to:
  /// **'Add First Record'**
  String get debt_empty_add_first;

  /// Lent type option.
  ///
  /// In en, this message translates to:
  /// **'Lent'**
  String get debt_tab_lent;

  /// Borrowed type option.
  ///
  /// In en, this message translates to:
  /// **'Borrowed'**
  String get debt_tab_borrowed;

  /// Title of add/edit debt sheet when editing.
  ///
  /// In en, this message translates to:
  /// **'Edit Due Record'**
  String get debt_sheet_edit_title;

  /// Title of add/edit debt sheet when creating new lent record.
  ///
  /// In en, this message translates to:
  /// **'New Lent Record'**
  String get debt_sheet_new_lent_title;

  /// Title of add/edit debt sheet when creating new borrow record.
  ///
  /// In en, this message translates to:
  /// **'New Borrow Record'**
  String get debt_sheet_new_borrow_title;

  /// Subtitle of add/edit debt sheet for lent record.
  ///
  /// In en, this message translates to:
  /// **'Record money you gave to collect later'**
  String get debt_sheet_lent_sub;

  /// Subtitle of add/edit debt sheet for borrow record.
  ///
  /// In en, this message translates to:
  /// **'Record money you borrowed to repay later'**
  String get debt_sheet_borrow_sub;

  /// Title of contact picker modal sheet.
  ///
  /// In en, this message translates to:
  /// **'Select Past Contact'**
  String get debt_contact_select_title;

  /// Hint text in contact picker search field.
  ///
  /// In en, this message translates to:
  /// **'Search contact name...'**
  String get debt_contact_search_hint;

  /// Empty state in contact picker when no contacts match.
  ///
  /// In en, this message translates to:
  /// **'No contacts found'**
  String get debt_contact_empty;

  /// Count of due records for contact.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 due record} other{{count} due records}}'**
  String debt_contact_record_count(int count);

  /// Repayment date title in date picker and timeline card.
  ///
  /// In en, this message translates to:
  /// **'Repayment Date'**
  String get debt_date_repayment;

  /// Lent date title in date picker and timeline card.
  ///
  /// In en, this message translates to:
  /// **'Lent Date'**
  String get debt_date_lent;

  /// Borrowed date title in date picker and timeline card.
  ///
  /// In en, this message translates to:
  /// **'Borrowed Date'**
  String get debt_date_borrowed;

  /// Snackbar error when entered amount is invalid or <= 0.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount'**
  String get debt_error_enter_valid_amount;

  /// Snackbar error when contact name is empty.
  ///
  /// In en, this message translates to:
  /// **'Please enter contact name'**
  String get debt_error_enter_contact;

  /// Snackbar when debt record is updated while offline.
  ///
  /// In en, this message translates to:
  /// **'Record updated locally! (Will sync when online)'**
  String get debt_snack_updated_offline;

  /// Snackbar when debt record is saved while offline.
  ///
  /// In en, this message translates to:
  /// **'Record saved locally! (Will sync when online)'**
  String get debt_snack_saved_offline;

  /// Snackbar when debt record is updated.
  ///
  /// In en, this message translates to:
  /// **'Record updated!'**
  String get debt_snack_updated;

  /// Snackbar when lent debt record is saved.
  ///
  /// In en, this message translates to:
  /// **'Lent record saved!'**
  String get debt_snack_lent_saved;

  /// Snackbar when borrow debt record is saved.
  ///
  /// In en, this message translates to:
  /// **'Borrow record saved!'**
  String get debt_snack_borrow_saved;

  /// Snackbar when saving debt record fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to save: {error}'**
  String debt_snack_save_failed(String error);

  /// Validation error when amount field is empty.
  ///
  /// In en, this message translates to:
  /// **'Enter amount'**
  String get debt_error_enter_amount;

  /// Validation error when amount field is not a number.
  ///
  /// In en, this message translates to:
  /// **'Enter valid number'**
  String get debt_error_enter_valid_number;

  /// Label for amount input field.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get debt_amount_label;

  /// Hint in contact name input field for lent record.
  ///
  /// In en, this message translates to:
  /// **'Friend or Contact name'**
  String get debt_contact_hint_lent;

  /// Hint in contact name input field for borrow record.
  ///
  /// In en, this message translates to:
  /// **'Lender or Contact name'**
  String get debt_contact_hint_borrow;

  /// Validation error when contact name field is empty.
  ///
  /// In en, this message translates to:
  /// **'Contact name is required'**
  String get debt_error_contact_required;

  /// Label for recent contacts chips.
  ///
  /// In en, this message translates to:
  /// **'Recent:'**
  String get debt_contact_recent_label;

  /// Label for suggested contacts chips.
  ///
  /// In en, this message translates to:
  /// **'Suggestions:'**
  String get debt_contact_suggestions_label;

  /// Button to open contact modal showing additional contact count.
  ///
  /// In en, this message translates to:
  /// **'+{count} more'**
  String debt_contact_more_count(int count);

  /// Title of repayment timeline card.
  ///
  /// In en, this message translates to:
  /// **'Repayment Timeline'**
  String get debt_timeline_title;

  /// Timeline card overdue badge.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get debt_timeline_overdue;

  /// Timeline card badge showing days remaining until due date.
  ///
  /// In en, this message translates to:
  /// **'{days}d remaining'**
  String debt_timeline_days_remaining(int days);

  /// Timeline card subtitle showing days remaining until due date.
  ///
  /// In en, this message translates to:
  /// **'In {days} days'**
  String debt_timeline_in_days(int days);

  /// Quick due date button for +3 days.
  ///
  /// In en, this message translates to:
  /// **'+3 Days'**
  String get debt_quick_3_days;

  /// Quick due date button for +1 week.
  ///
  /// In en, this message translates to:
  /// **'+1 Week'**
  String get debt_quick_1_week;

  /// Quick due date button for +2 weeks.
  ///
  /// In en, this message translates to:
  /// **'+2 Weeks'**
  String get debt_quick_2_weeks;

  /// Quick due date button for +1 month.
  ///
  /// In en, this message translates to:
  /// **'+1 Month'**
  String get debt_quick_1_month;

  /// Urgency option: flexible.
  ///
  /// In en, this message translates to:
  /// **'Flexible'**
  String get debt_urgency_flexible;

  /// Urgency option: normal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get debt_urgency_normal;

  /// Urgency option: strict.
  ///
  /// In en, this message translates to:
  /// **'Strict'**
  String get debt_urgency_strict;

  /// Hint text for optional note input.
  ///
  /// In en, this message translates to:
  /// **'Note or reason (optional)'**
  String get debt_note_hint;

  /// Label for remind on repayment day switch.
  ///
  /// In en, this message translates to:
  /// **'Remind on repayment day'**
  String get debt_remind_switch_label;

  /// Save button text when editing record.
  ///
  /// In en, this message translates to:
  /// **'Update Record'**
  String get debt_btn_update;

  /// Save button text when saving new lent record.
  ///
  /// In en, this message translates to:
  /// **'Save Lent Record'**
  String get debt_btn_save_lent;

  /// Save button text when saving new borrow record.
  ///
  /// In en, this message translates to:
  /// **'Save Borrow Record'**
  String get debt_btn_save_borrow;

  /// Email/Share subject for repayment reminder.
  ///
  /// In en, this message translates to:
  /// **'Friendly Repayment Reminder ({amount})'**
  String debt_reminder_subject(String amount);

  /// WhatsApp/Share message template for friendly repayment reminder.
  ///
  /// In en, this message translates to:
  /// **'Hi {name},\n\nHope you are doing well! Just a friendly reminder regarding the {amount} borrowed on {date}.\nAs discussed, the expected repayment date was {dueDate}.\n\nPlease let me know once convenient to transfer. Thank you!'**
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  );

  /// Snackbar error when sharing reminder fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to open share: {error}'**
  String debt_snack_share_failed(String error);

  /// Title of settlement sheet for lent debt.
  ///
  /// In en, this message translates to:
  /// **'Settle Lent Amount'**
  String get debt_settle_title_lent;

  /// Title of settlement sheet for borrowed debt.
  ///
  /// In en, this message translates to:
  /// **'Record Repayment'**
  String get debt_settle_title_borrow;

  /// Subtitle of settlement sheet with person name and remaining balance.
  ///
  /// In en, this message translates to:
  /// **'{name} • Remaining: {remaining}'**
  String debt_settle_sub(String name, String remaining);

  /// Amount input prompt for settling lent debt.
  ///
  /// In en, this message translates to:
  /// **'How much did they pay back?'**
  String get debt_settle_prompt_lent;

  /// Amount input prompt for repaying borrowed debt.
  ///
  /// In en, this message translates to:
  /// **'How much are you repaying?'**
  String get debt_settle_prompt_borrow;

  /// Quick chip to settle full amount.
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get debt_settle_full_chip;

  /// Hint text for optional settlement note.
  ///
  /// In en, this message translates to:
  /// **'Note (optional, e.g. GPay, Cash, Part 1)'**
  String get debt_settle_note_hint;

  /// Summary label for amount currently being settled.
  ///
  /// In en, this message translates to:
  /// **'Settling'**
  String get debt_settle_label_settling;

  /// Summary label when full amount is settled.
  ///
  /// In en, this message translates to:
  /// **'✅ Fully Settled'**
  String get debt_settle_label_fully_settled;

  /// Summary label for remaining amount after partial settlement.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get debt_settle_label_remaining;

  /// Summary value when debt is fully settled.
  ///
  /// In en, this message translates to:
  /// **'Done!'**
  String get debt_settle_value_done;

  /// Checkbox option to create income transaction on settlement.
  ///
  /// In en, this message translates to:
  /// **'Record as Income in your tracker'**
  String get debt_settle_record_as_income;

  /// Checkbox option to create expense transaction on repayment.
  ///
  /// In en, this message translates to:
  /// **'Record as Expense in your tracker'**
  String get debt_settle_record_as_expense;

  /// Snackbar message when debt is fully settled.
  ///
  /// In en, this message translates to:
  /// **'Fully settled!'**
  String get debt_snack_fully_settled;

  /// Snackbar message when partial payment is recorded.
  ///
  /// In en, this message translates to:
  /// **'Partial payment of {amount} recorded.'**
  String debt_snack_partial_payment(String amount);

  /// Button label to confirm full settlement for lent debt.
  ///
  /// In en, this message translates to:
  /// **'Confirm Full Settlement'**
  String get debt_btn_confirm_full_settlement;

  /// Button label to confirm full repayment for borrowed debt.
  ///
  /// In en, this message translates to:
  /// **'Confirm Full Repayment'**
  String get debt_btn_confirm_full_repayment;

  /// Button label to record partial settlement for lent debt.
  ///
  /// In en, this message translates to:
  /// **'Record Partial Settlement'**
  String get debt_btn_record_partial_settlement;

  /// Button label to record partial repayment for borrowed debt.
  ///
  /// In en, this message translates to:
  /// **'Record Partial Repayment'**
  String get debt_btn_record_partial_repayment;

  /// Snackbar message when a settled debt is reopened.
  ///
  /// In en, this message translates to:
  /// **'Record reopened as pending'**
  String get debt_snack_reopened;

  /// Title of debt detail modal sheet.
  ///
  /// In en, this message translates to:
  /// **'Due Record Details'**
  String get debt_detail_title;

  /// Subtitle of debt detail modal for lent debt.
  ///
  /// In en, this message translates to:
  /// **'{name} • Money Lent'**
  String debt_detail_sub_lent(String name);

  /// Subtitle of debt detail modal for borrowed debt.
  ///
  /// In en, this message translates to:
  /// **'{name} • Money Borrowed'**
  String debt_detail_sub_borrowed(String name);

  /// Direction badge text for lent debt in detail modal.
  ///
  /// In en, this message translates to:
  /// **'You Lent (To Receive)'**
  String get debt_detail_direction_lent;

  /// Direction badge text for borrowed debt in detail modal.
  ///
  /// In en, this message translates to:
  /// **'You Borrowed (To Pay)'**
  String get debt_detail_direction_borrowed;

  /// Amount block label when debt is fully repaid.
  ///
  /// In en, this message translates to:
  /// **'Fully Settled'**
  String get debt_detail_amount_fully_settled;

  /// Amount block label when debt has partial payments.
  ///
  /// In en, this message translates to:
  /// **'Remaining Balance'**
  String get debt_detail_amount_remaining;

  /// Amount block label for unpaid lent debt.
  ///
  /// In en, this message translates to:
  /// **'Amount to Receive'**
  String get debt_detail_amount_to_receive;

  /// Amount block label for unpaid borrowed debt.
  ///
  /// In en, this message translates to:
  /// **'Amount to Repay'**
  String get debt_detail_amount_to_repay;

  /// Original amount subtitle next to remaining amount.
  ///
  /// In en, this message translates to:
  /// **'of {amount}'**
  String debt_detail_of_original(String amount);

  /// Paid progress label above progress bar.
  ///
  /// In en, this message translates to:
  /// **'Paid: {amount} ({percent}%)'**
  String debt_detail_paid_progress(String amount, int percent);

  /// Progress label when 100% repaid.
  ///
  /// In en, this message translates to:
  /// **'100% Repaid'**
  String get debt_detail_100_repaid;

  /// Remaining progress label above progress bar.
  ///
  /// In en, this message translates to:
  /// **'Left: {amount}'**
  String debt_detail_left_amount(String amount);

  /// Metadata label for date the debt was initiated.
  ///
  /// In en, this message translates to:
  /// **'Date Initiated'**
  String get debt_detail_meta_initiated;

  /// Metadata subvalue when debt was repaid on date.
  ///
  /// In en, this message translates to:
  /// **'Repaid {date}'**
  String debt_detail_repaid_on(String date);

  /// Metadata subvalue when debt was settled.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get debt_detail_settled;

  /// Metadata subvalue when debt is due today.
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get debt_detail_due_today;

  /// Metadata subvalue when debt is overdue.
  ///
  /// In en, this message translates to:
  /// **'{days}d overdue'**
  String debt_detail_days_overdue(num days);

  /// Metadata subvalue when debt is due in days.
  ///
  /// In en, this message translates to:
  /// **'In {days} days'**
  String debt_detail_in_days(num days);

  /// Notice that push notification reminder is scheduled.
  ///
  /// In en, this message translates to:
  /// **'Due date push notification reminder is active'**
  String get debt_detail_notif_active;

  /// Label for note section in detail modal.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get debt_detail_note_label;

  /// Section header for settlement history with count.
  ///
  /// In en, this message translates to:
  /// **'Settlement History ({count})'**
  String debt_detail_history_title(int count);

  /// Total settled amount badge.
  ///
  /// In en, this message translates to:
  /// **'Total: +{amount}'**
  String debt_detail_history_total(String amount);

  /// Display label for canonical Full settlement history note.
  ///
  /// In en, this message translates to:
  /// **'Full settlement'**
  String get debt_settlement_note_full;

  /// Display label for canonical Partial payment history note.
  ///
  /// In en, this message translates to:
  /// **'Partial payment'**
  String get debt_settlement_note_partial;

  /// Detail modal action button for lent debt.
  ///
  /// In en, this message translates to:
  /// **'Record Settlement'**
  String get debt_btn_record_settlement;

  /// Detail modal action button for borrowed debt.
  ///
  /// In en, this message translates to:
  /// **'Record Repayment'**
  String get debt_btn_record_repayment;

  /// Button to trigger WhatsApp reminder for lent debt.
  ///
  /// In en, this message translates to:
  /// **'Send WhatsApp Reminder'**
  String get debt_btn_send_whatsapp;

  /// Button to reopen settled debt as pending.
  ///
  /// In en, this message translates to:
  /// **'Reopen as Pending Due'**
  String get debt_btn_reopen;

  /// Caps status badge for debt due today.
  ///
  /// In en, this message translates to:
  /// **'Due Today'**
  String get debt_status_due_today_caps;

  /// Status badge for overdue days.
  ///
  /// In en, this message translates to:
  /// **'Overdue by {days} days'**
  String debt_status_overdue_days_abs(num days);

  /// Status badge for pending debt with days.
  ///
  /// In en, this message translates to:
  /// **'Pending • Due in {days} days'**
  String debt_status_pending_due_in(num days);

  /// Title of delete confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Delete Record?'**
  String get debt_delete_dialog_title;

  /// Body message of delete confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this debt record for {name} ({amount})?'**
  String debt_delete_dialog_message(String name, String amount);

  /// Checkbox to delete linked transaction.
  ///
  /// In en, this message translates to:
  /// **'Also delete associated Expense/Income transaction'**
  String get debt_delete_linked_txn;

  /// Snackbar message when debt is deleted.
  ///
  /// In en, this message translates to:
  /// **'Record deleted'**
  String get debt_snack_deleted;

  /// Pill text when network connection is offline.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline • Working locally'**
  String get offline_banner_offline;

  /// Pill text when network connection returns online.
  ///
  /// In en, this message translates to:
  /// **'Back online • Syncing changes'**
  String get offline_banner_online;

  /// Button to test network connectivity.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get offline_banner_check;

  /// Header title of currency picker sheet for existing users.
  ///
  /// In en, this message translates to:
  /// **'Select Your Country & Currency'**
  String get currency_picker_title_existing;

  /// Header title of currency picker sheet.
  ///
  /// In en, this message translates to:
  /// **'Country & Currency'**
  String get currency_picker_title_normal;

  /// Note banner in currency picker sheet for existing users.
  ///
  /// In en, this message translates to:
  /// **'Buddy now supports all 195+ countries! Please select your country so money logos and auto-tracking match your local currency. Existing transaction amounts remain unchanged.'**
  String get currency_picker_note_existing;

  /// Note banner in currency picker sheet.
  ///
  /// In en, this message translates to:
  /// **'Changing currency only updates the display symbol and auto-tracking rules. Your existing transaction amounts are not converted.'**
  String get currency_picker_note_normal;

  /// Hint text for country or currency search field.
  ///
  /// In en, this message translates to:
  /// **'Search country or currency...'**
  String get currency_picker_search_hint;

  /// Disabled button text when no country is selected.
  ///
  /// In en, this message translates to:
  /// **'Select a country'**
  String get currency_picker_select_country;

  /// Save button label with flag and currency code.
  ///
  /// In en, this message translates to:
  /// **'Save — {flag} {code}'**
  String currency_picker_save(String flag, String code);

  /// Success snackbar when guest account is saved with Google.
  ///
  /// In en, this message translates to:
  /// **'Account saved with Google! Data preserved.'**
  String get guest_modal_saved_google;

  /// Success snackbar when guest data is merged.
  ///
  /// In en, this message translates to:
  /// **'Merged successfully! All guest data saved.'**
  String get guest_modal_merged_success;

  /// Success snackbar when account is linked with Google.
  ///
  /// In en, this message translates to:
  /// **'Account linked with Google! Data preserved.'**
  String get guest_modal_linked_google;

  /// Success snackbar when guest data is added to existing account.
  ///
  /// In en, this message translates to:
  /// **'Merged successfully! Guest data added to account.'**
  String get guest_modal_merged_guest_added;

  /// Success snackbar when account is created with email/password.
  ///
  /// In en, this message translates to:
  /// **'Account created! All your data is saved.'**
  String get guest_modal_created_success;

  /// Success snackbar when signed in and guest transactions merged.
  ///
  /// In en, this message translates to:
  /// **'Signed in! Guest transactions merged into account.'**
  String get guest_modal_signed_in_merged;

  /// Title of merge confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Existing Account Found'**
  String get guest_modal_existing_title;

  /// Message of merge confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'An account with {email} already exists. Would you like to merge all your guest transactions into this account?'**
  String guest_modal_existing_msg(String email);

  /// Button to merge guest data into existing account.
  ///
  /// In en, this message translates to:
  /// **'Merge Data'**
  String get guest_modal_btn_merge;

  /// Title of account already exists dialog.
  ///
  /// In en, this message translates to:
  /// **'Account Already Exists'**
  String get guest_modal_account_exists_title;

  /// Message of account already exists dialog.
  ///
  /// In en, this message translates to:
  /// **'An account for {email} is already registered. Would you like to switch to Sign In and merge your guest data?'**
  String guest_modal_account_exists_msg(String email);

  /// Button to switch to sign in and merge.
  ///
  /// In en, this message translates to:
  /// **'Sign In & Merge'**
  String get guest_modal_btn_signin_merge;

  /// Header title in save account mode.
  ///
  /// In en, this message translates to:
  /// **'Save Your Account'**
  String get guest_modal_header_save;

  /// Header subtitle in save account mode.
  ///
  /// In en, this message translates to:
  /// **'Preserve all your transactions permanently'**
  String get guest_modal_sub_preserve;

  /// Header subtitle in sign in & merge mode.
  ///
  /// In en, this message translates to:
  /// **'Merge your guest data into existing account'**
  String get guest_modal_sub_merge;

  /// Button label to save with Google.
  ///
  /// In en, this message translates to:
  /// **'Save with Google'**
  String get guest_modal_google_save;

  /// Button label to sign in & merge with Google.
  ///
  /// In en, this message translates to:
  /// **'Sign In & Merge with Google'**
  String get guest_modal_google_signin;

  /// Divider text in save account mode.
  ///
  /// In en, this message translates to:
  /// **'or save with email'**
  String get guest_modal_divider_save;

  /// Divider text in sign in mode.
  ///
  /// In en, this message translates to:
  /// **'or sign in with email'**
  String get guest_modal_divider_signin;

  /// Primary button in save account mode.
  ///
  /// In en, this message translates to:
  /// **'Save Account'**
  String get guest_modal_btn_save_account;

  /// Primary button in sign in & merge mode.
  ///
  /// In en, this message translates to:
  /// **'Sign In & Merge Data'**
  String get guest_modal_btn_signin_merge_data;

  /// Loading button label in save account mode.
  ///
  /// In en, this message translates to:
  /// **'Saving account...'**
  String get guest_modal_loading_saving;

  /// Loading button label in merge mode.
  ///
  /// In en, this message translates to:
  /// **'Merging data...'**
  String get guest_modal_loading_merging;

  /// Password field hint when creating an account.
  ///
  /// In en, this message translates to:
  /// **'Create a password (min 6 characters)'**
  String get guest_modal_hint_password_create;

  /// Password field hint when signing in.
  ///
  /// In en, this message translates to:
  /// **'Enter your account password'**
  String get guest_modal_hint_password_enter;

  /// Default loading message in profile screen.
  ///
  /// In en, this message translates to:
  /// **'Please wait...'**
  String get profile_action_loading;

  /// Secondary loading message in profile screen.
  ///
  /// In en, this message translates to:
  /// **'Please wait a moment...'**
  String get profile_action_loading_moment;

  /// Fallback text for recent member since.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get profile_member_recent;

  /// Appearance section header in profile.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get profile_section_appearance;

  /// Help and support section header in profile.
  ///
  /// In en, this message translates to:
  /// **'Help & support'**
  String get profile_section_help;

  /// Tile title to rate on Play Store.
  ///
  /// In en, this message translates to:
  /// **'Rate us on Play Store'**
  String get profile_rate_playstore;

  /// Tile subtitle to rate on Play Store.
  ///
  /// In en, this message translates to:
  /// **'If you love Buddy, please leave a review'**
  String get profile_rate_playstore_sub;

  /// Tile title to report a bug.
  ///
  /// In en, this message translates to:
  /// **'Report a bug'**
  String get profile_report_bug;

  /// Tile title to request a feature.
  ///
  /// In en, this message translates to:
  /// **'Request a feature'**
  String get profile_request_feature;

  /// Tile title to donate chai.
  ///
  /// In en, this message translates to:
  /// **'Buy me a chai'**
  String get profile_buy_chai;

  /// Tile title for privacy policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get profile_privacy_policy;

  /// Tile title for terms of service.
  ///
  /// In en, this message translates to:
  /// **'Terms of service'**
  String get profile_terms;

  /// Account section header in profile.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get profile_section_account;

  /// Tile title to save guest account.
  ///
  /// In en, this message translates to:
  /// **'Sign In / Save Account'**
  String get profile_signin_save;

  /// Tile subtitle to save guest account.
  ///
  /// In en, this message translates to:
  /// **'Keep all your guest data permanently'**
  String get profile_signin_save_sub;

  /// Tile title to log out.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get profile_logout;

  /// Tile title to delete account.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get profile_delete_account;

  /// Tile subtitle to delete account.
  ///
  /// In en, this message translates to:
  /// **'Permanently removes your data'**
  String get profile_delete_account_sub;

  /// Guest banner card title.
  ///
  /// In en, this message translates to:
  /// **'Save Your Guest Data'**
  String get profile_guest_banner_title;

  /// Guest banner card subtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in or create an account to sync permanently.'**
  String get profile_guest_banner_sub;

  /// Fallback name for guest user.
  ///
  /// In en, this message translates to:
  /// **'Guest User'**
  String get profile_guest_user;

  /// Prompt when user has no name set.
  ///
  /// In en, this message translates to:
  /// **'Add your name'**
  String get profile_add_name;

  /// Guest sign in badge.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get profile_guest_signin_badge;

  /// Prompt to tap and save transactions.
  ///
  /// In en, this message translates to:
  /// **'Tap to sign in & save your transactions'**
  String get profile_guest_tap_save;

  /// Member since date chip.
  ///
  /// In en, this message translates to:
  /// **'Member since {date}'**
  String profile_member_since(String date);

  /// Monthly balance label.
  ///
  /// In en, this message translates to:
  /// **'Balance this month'**
  String get profile_balance_this_month;

  /// Income chip label.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get profile_income_chip;

  /// Expenses chip label.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get profile_expenses_chip;

  /// Top category stat label.
  ///
  /// In en, this message translates to:
  /// **'Top category'**
  String get profile_stat_top_category;

  /// Saved net balance stat label.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get profile_stat_saved;

  /// Transactions count stat label.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get profile_stat_transactions;

  /// System theme tab label.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get profile_theme_system;

  /// Light theme tab label.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get profile_theme_light;

  /// Dark theme tab label.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get profile_theme_dark;

  /// Snackbar message when name is updated.
  ///
  /// In en, this message translates to:
  /// **'Name updated'**
  String get profile_name_updated;

  /// Title of edit name dialog.
  ///
  /// In en, this message translates to:
  /// **'Edit Name'**
  String get profile_edit_name_title;

  /// Subtitle of edit name dialog.
  ///
  /// In en, this message translates to:
  /// **'Enter the name you would like to display on your profile and reports.'**
  String get profile_edit_name_sub;

  /// Hint of edit name field.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get profile_edit_name_hint;

  /// Cancel button in profile dialogs.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get profile_btn_cancel;

  /// Save button in profile dialogs.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get profile_btn_save;

  /// Title of guest logout warning dialog.
  ///
  /// In en, this message translates to:
  /// **'Log out as guest?'**
  String get profile_logout_guest_title;

  /// Message of guest logout warning dialog.
  ///
  /// In en, this message translates to:
  /// **'All your transactions, categories, and debts will be permanently deleted.\n\nSave your account first to keep all your data safe!'**
  String get profile_logout_guest_msg;

  /// Button to log out and delete guest data.
  ///
  /// In en, this message translates to:
  /// **'Log out & delete'**
  String get profile_logout_guest_btn_delete;

  /// Button to save account first before logout.
  ///
  /// In en, this message translates to:
  /// **'Save Account First'**
  String get profile_logout_guest_btn_save;

  /// Title of logout confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get profile_logout_title;

  /// Message of logout confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'You will need to sign in again to access your data.'**
  String get profile_logout_msg;

  /// Progress message while clearing guest data.
  ///
  /// In en, this message translates to:
  /// **'Clearing guest data...'**
  String get profile_action_clearing_guest;

  /// Progress message while logging out.
  ///
  /// In en, this message translates to:
  /// **'Logging out...'**
  String get profile_action_logging_out;

  /// Title of delete account confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Delete account?'**
  String get profile_delete_title;

  /// Message of delete account confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your account and all your data. This cannot be undone.'**
  String get profile_delete_msg;

  /// Button to confirm deletion.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get profile_delete_btn_confirm;

  /// Warning that action cannot be undone.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get profile_delete_cannot_undo;

  /// Progress message while deleting account.
  ///
  /// In en, this message translates to:
  /// **'Deleting account...'**
  String get profile_action_deleting_account;

  /// Message when account is deleted successfully.
  ///
  /// In en, this message translates to:
  /// **'Account deleted successfully'**
  String get profile_delete_success;

  /// Title of verification required dialog.
  ///
  /// In en, this message translates to:
  /// **'Verification Required'**
  String get profile_verify_title;

  /// Message of verification required dialog.
  ///
  /// In en, this message translates to:
  /// **'Google requires identity verification to delete your account. Would you like to verify with Google now?'**
  String get profile_verify_msg;

  /// Button to verify and delete.
  ///
  /// In en, this message translates to:
  /// **'Verify & Delete'**
  String get profile_verify_btn_confirm;

  /// Message when verification is cancelled.
  ///
  /// In en, this message translates to:
  /// **'Account deletion cancelled.'**
  String get profile_verify_cancelled;

  /// Progress message while verifying Google identity.
  ///
  /// In en, this message translates to:
  /// **'Verifying identity...'**
  String get profile_action_verifying_google;

  /// Message when Google verification is cancelled.
  ///
  /// In en, this message translates to:
  /// **'Google verification cancelled. Account was not deleted.'**
  String get profile_verify_google_cancelled;

  /// Progress message while verifying password.
  ///
  /// In en, this message translates to:
  /// **'Verifying password...'**
  String get profile_action_verifying_pwd;

  /// Message when password verification fails.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password. Account not deleted.'**
  String get profile_verify_pwd_incorrect;

  /// Title of final delete confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Final Confirmation'**
  String get profile_final_confirm_title;

  /// Prefix text for type to confirm.
  ///
  /// In en, this message translates to:
  /// **'Please type '**
  String get profile_final_confirm_prefix;

  /// Keyword to type to confirm deletion.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get profile_final_confirm_keyword;

  /// Suffix text for type to confirm.
  ///
  /// In en, this message translates to:
  /// **' below to permanently erase your account and all data.'**
  String get profile_final_confirm_suffix;

  /// Button to execute final account deletion.
  ///
  /// In en, this message translates to:
  /// **'Delete Everything'**
  String get profile_final_confirm_btn;

  /// Title of password confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get profile_pwd_confirm_title;

  /// Message of password confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Please enter your account password to authorize permanent deletion.'**
  String get profile_pwd_confirm_msg;

  /// Hint for password input.
  ///
  /// In en, this message translates to:
  /// **'Your password'**
  String get profile_pwd_confirm_hint;

  /// Button to confirm deletion with password.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get profile_pwd_confirm_btn;

  /// Error snackbar format in profile.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String profile_snack_error(String error);

  /// Error message when Play Store cannot be opened.
  ///
  /// In en, this message translates to:
  /// **'Could not open Google Play Store'**
  String get feedback_err_play_store;

  /// Info message when developer email is copied.
  ///
  /// In en, this message translates to:
  /// **'No mail app found. Dev email ({email}) copied to clipboard!'**
  String feedback_info_email_copied(String email);

  /// Snackbar when support link is copied.
  ///
  /// In en, this message translates to:
  /// **'Support link copied to clipboard: {url}'**
  String support_snack_copied(String url);

  /// Title of monthly support prompt.
  ///
  /// In en, this message translates to:
  /// **'Enjoying Buddy? ☕'**
  String get support_prompt_title;

  /// Message of monthly support prompt.
  ///
  /// In en, this message translates to:
  /// **'You\'ve been tracking your expenses with Buddy for over a month! 💛\n\nBuddy is completely free and ad-free. If it has made your financial life easier, consider buying the developer a chai to help keep the app growing!'**
  String get support_prompt_msg;

  /// Primary button on monthly support prompt.
  ///
  /// In en, this message translates to:
  /// **'Buy Me a Chai ☕'**
  String get support_prompt_btn_chai;

  /// Secondary button on monthly support prompt.
  ///
  /// In en, this message translates to:
  /// **'Rate App / Send Feedback'**
  String get support_prompt_btn_rate;

  /// Dismiss button on monthly support prompt.
  ///
  /// In en, this message translates to:
  /// **'Maybe later'**
  String get support_prompt_btn_later;

  /// Error message when legal URL cannot be opened.
  ///
  /// In en, this message translates to:
  /// **'Could not open {label}'**
  String legal_err_cannot_open(String label);

  /// Error message when launching legal URL fails with exception.
  ///
  /// In en, this message translates to:
  /// **'Error opening {label}: {error}'**
  String legal_err_opening(String label, String error);

  /// Bottom navigation label for Home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get nav_home;

  /// Bottom navigation label for Statistics.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get nav_stats;

  /// Bottom navigation label for Debts.
  ///
  /// In en, this message translates to:
  /// **'Debts'**
  String get nav_debts;

  /// Bottom navigation label for Profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get nav_profile;

  /// Error snackbar when CSV import encounters an error.
  ///
  /// In en, this message translates to:
  /// **'Import error: {error}'**
  String csv_import_err_prefix(String error);

  /// Header in import failure dialog.
  ///
  /// In en, this message translates to:
  /// **'Import failed: {message}'**
  String csv_import_failed_msg(String message);

  /// Button to keep saved rows in partial import failure.
  ///
  /// In en, this message translates to:
  /// **'Keep saved'**
  String get csv_import_btn_keep_saved;

  /// Button to undo saved rows in partial import failure.
  ///
  /// In en, this message translates to:
  /// **'Undo now'**
  String get csv_import_btn_undo_now;

  /// Error snackbar when CSV batch undo fails.
  ///
  /// In en, this message translates to:
  /// **'Undo failed: {error}'**
  String csv_import_undo_failed(String error);

  /// Placeholder when no categories exist for current type.
  ///
  /// In en, this message translates to:
  /// **'No categories found for this type'**
  String get csv_import_no_categories_type;

  /// Snackbar action label to enable auto-detection.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get settings_btn_enable;

  /// Action button to add duplicate transaction from notification.
  ///
  /// In en, this message translates to:
  /// **'✅ Yes, Add'**
  String get notif_action_yes;

  /// Action button to ignore duplicate transaction from notification.
  ///
  /// In en, this message translates to:
  /// **'❌ No, Ignore'**
  String get notif_action_no;

  /// Big text description in duplicate confirmation notification.
  ///
  /// In en, this message translates to:
  /// **'Found {count} similar transaction(s) in last 24 hours.\n\nTap \"Yes\" to add this transaction or \"No\" to ignore it.'**
  String notif_duplicate_big_text(int count);

  /// Big text title in duplicate confirmation notification.
  ///
  /// In en, this message translates to:
  /// **'⚠️ Possible Duplicate'**
  String get notif_duplicate_big_title;

  /// Big text summary in duplicate confirmation notification.
  ///
  /// In en, this message translates to:
  /// **'{type}: {amount}'**
  String notif_duplicate_summary(String type, String amount);

  /// Title of duplicate confirmation notification.
  ///
  /// In en, this message translates to:
  /// **'⚠️ Duplicate Transaction?'**
  String get notif_duplicate_title;

  /// Body of duplicate confirmation notification.
  ///
  /// In en, this message translates to:
  /// **'{typeIcon} {amount} ({category}) - Found {count} similar'**
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  );

  /// Big text description when transaction is added.
  ///
  /// In en, this message translates to:
  /// **'Your transaction has been automatically added to your expense tracker.'**
  String get notif_added_big_text;

  /// Title when transaction is added via notification.
  ///
  /// In en, this message translates to:
  /// **'✅ Transaction Added'**
  String get notif_added_title;

  /// Summary text when transaction is added.
  ///
  /// In en, this message translates to:
  /// **'{type}: {amount}'**
  String notif_added_summary(String type, String amount);

  /// Body text when transaction is added.
  ///
  /// In en, this message translates to:
  /// **'{typeIcon} {amount} - {category}'**
  String notif_added_body(String typeIcon, String amount, String category);

  /// Advance reminder title for lending.
  ///
  /// In en, this message translates to:
  /// **'📅 Upcoming: {person} owes {amount}'**
  String notif_debt_advance_title_lend(String person, String amount);

  /// Advance reminder title for borrowing.
  ///
  /// In en, this message translates to:
  /// **'📅 Upcoming: You owe {amount} to {person}'**
  String notif_debt_advance_title_borrow(String person, String amount);

  /// Advance reminder body for lending.
  ///
  /// In en, this message translates to:
  /// **'{person} is scheduled to repay {amount} in 2 days. You may want to send a reminder!'**
  String notif_debt_advance_body_lend(String person, String amount);

  /// Advance reminder body for borrowing.
  ///
  /// In en, this message translates to:
  /// **'Your repayment of {amount} to {person} is due in 2 days. Plan ahead!'**
  String notif_debt_advance_body_borrow(String person, String amount);

  /// Summary text for advance repayment reminder.
  ///
  /// In en, this message translates to:
  /// **'Due in 2 days'**
  String get notif_debt_advance_summary;

  /// Due date reminder title for lending.
  ///
  /// In en, this message translates to:
  /// **'💰 Repayment Due Today: {person}'**
  String notif_debt_due_title_lend(String person);

  /// Due date reminder title for borrowing.
  ///
  /// In en, this message translates to:
  /// **'🔔 Repayment Due Today: {person}'**
  String notif_debt_due_title_borrow(String person);

  /// Due date reminder body for lending.
  ///
  /// In en, this message translates to:
  /// **'{person} is scheduled to repay {amount} today. Tap to check details!'**
  String notif_debt_due_body_lend(String person, String amount);

  /// Due date reminder body for borrowing.
  ///
  /// In en, this message translates to:
  /// **'Today is your scheduled date to repay {amount} to {person}.'**
  String notif_debt_due_body_borrow(String person, String amount);

  /// Summary text for lending due date.
  ///
  /// In en, this message translates to:
  /// **'Borrower Repayment Due'**
  String get notif_debt_due_summary_lend;

  /// Summary text for borrowing due date.
  ///
  /// In en, this message translates to:
  /// **'Lender Repayment Due'**
  String get notif_debt_due_summary_borrow;

  /// Snackbar error message when CSV export fails.
  ///
  /// In en, this message translates to:
  /// **'Export error: {error}'**
  String csv_export_err_prefix(String error);

  /// Snackbar instructing user to enable notification access for Buddy.
  ///
  /// In en, this message translates to:
  /// **'Enable \"Buddy\" in notification access settings, then come back'**
  String get settings_snack_enable_buddy;

  /// Header badge on single transaction income receipt PDF.
  ///
  /// In en, this message translates to:
  /// **'INCOME RECEIPT'**
  String get pdf_receipt_income;

  /// Header badge on single transaction expense receipt PDF.
  ///
  /// In en, this message translates to:
  /// **'EXPENSE RECEIPT'**
  String get pdf_receipt_expense;

  /// Receipt number header on PDF.
  ///
  /// In en, this message translates to:
  /// **'RECEIPT #{shortId}'**
  String pdf_receipt_number(String shortId);

  /// Hero card subtitle for total income on receipt PDF.
  ///
  /// In en, this message translates to:
  /// **'TOTAL INCOME RECEIVED'**
  String get pdf_receipt_total_income;

  /// Hero card subtitle for total expense on receipt PDF.
  ///
  /// In en, this message translates to:
  /// **'TOTAL AMOUNT PAID'**
  String get pdf_receipt_total_expense;

  /// Verification pill on receipt PDF.
  ///
  /// In en, this message translates to:
  /// **'[OK] Verified & Recorded in Buddy'**
  String get pdf_receipt_verified;

  /// Section header for transaction details on receipt PDF.
  ///
  /// In en, this message translates to:
  /// **'TRANSACTION SPECIFICATIONS'**
  String get pdf_receipt_specs;

  /// Category column label on PDF reports and receipts.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get pdf_col_category;

  /// Transaction type row label on receipt PDF.
  ///
  /// In en, this message translates to:
  /// **'Transaction Type'**
  String get pdf_col_type;

  /// Date logged row label on receipt PDF.
  ///
  /// In en, this message translates to:
  /// **'Date Logged'**
  String get pdf_col_date;

  /// Time logged row label on receipt PDF.
  ///
  /// In en, this message translates to:
  /// **'Time Logged'**
  String get pdf_col_time;

  /// Entry method row label on receipt PDF.
  ///
  /// In en, this message translates to:
  /// **'Entry Method'**
  String get pdf_col_entry_method;

  /// Internal reference row label on receipt PDF.
  ///
  /// In en, this message translates to:
  /// **'Internal Reference'**
  String get pdf_col_reference;

  /// Notes card header on receipt PDF.
  ///
  /// In en, this message translates to:
  /// **'NOTES & REMARKS'**
  String get pdf_notes_remarks;

  /// KPI summary card title for total income on statement PDF.
  ///
  /// In en, this message translates to:
  /// **'TOTAL INCOME'**
  String get pdf_kpi_total_income;

  /// KPI summary card title for total expense on statement PDF.
  ///
  /// In en, this message translates to:
  /// **'TOTAL EXPENSE'**
  String get pdf_kpi_total_expense;

  /// KPI summary card title for net balance on statement PDF.
  ///
  /// In en, this message translates to:
  /// **'NET BALANCE'**
  String get pdf_kpi_net_balance;

  /// KPI summary card title for savings rate on statement PDF.
  ///
  /// In en, this message translates to:
  /// **'SAVINGS RATE'**
  String get pdf_kpi_savings_rate;

  /// Header for itemized transactions table on statement PDF.
  ///
  /// In en, this message translates to:
  /// **'ITEMIZED TRANSACTIONS LOG ({count})'**
  String pdf_itemized_log(int count);

  /// Footer pagination on multi-page statement PDF.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {total}'**
  String pdf_footer_page(int page, int total);

  /// Disclaimer footer note in the language picker.
  ///
  /// In en, this message translates to:
  /// **'Some translations are machine-assisted.'**
  String get lang_picker_footer_note;

  /// Short variant or UI label for nav_home_short
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get nav_home_short;

  /// Short variant or UI label for nav_stats_short
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get nav_stats_short;

  /// Short variant or UI label for nav_debts_short
  ///
  /// In en, this message translates to:
  /// **'Debts'**
  String get nav_debts_short;

  /// Short variant or UI label for nav_profile_short
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get nav_profile_short;

  /// Short variant or UI label for home_tab_balance_short
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get home_tab_balance_short;

  /// Short variant or UI label for home_tab_income_short
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get home_tab_income_short;

  /// Short variant or UI label for home_tab_expense_short
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get home_tab_expense_short;

  /// Short variant or UI label for type_income_short
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get type_income_short;

  /// Short variant or UI label for type_expense_short
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get type_expense_short;

  /// Short variant or UI label for debt_tab_to_receive_short
  ///
  /// In en, this message translates to:
  /// **'To Receive'**
  String get debt_tab_to_receive_short;

  /// Short variant or UI label for debt_tab_to_pay_short
  ///
  /// In en, this message translates to:
  /// **'To Pay'**
  String get debt_tab_to_pay_short;

  /// Short variant or UI label for debt_tab_lent_short
  ///
  /// In en, this message translates to:
  /// **'Lent'**
  String get debt_tab_lent_short;

  /// Short variant or UI label for debt_tab_borrowed_short
  ///
  /// In en, this message translates to:
  /// **'Borrowed'**
  String get debt_tab_borrowed_short;

  /// Short variant or UI label for debt_status_all_short
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get debt_status_all_short;

  /// Short variant or UI label for debt_status_pending_short
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get debt_status_pending_short;

  /// Short variant or UI label for debt_status_settled_short
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get debt_status_settled_short;

  /// Short variant or UI label for debt_urgency_flexible_short
  ///
  /// In en, this message translates to:
  /// **'Flexible'**
  String get debt_urgency_flexible_short;

  /// Short variant or UI label for debt_urgency_normal_short
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get debt_urgency_normal_short;

  /// Short variant or UI label for debt_urgency_strict_short
  ///
  /// In en, this message translates to:
  /// **'Strict'**
  String get debt_urgency_strict_short;

  /// Short variant or UI label for common_save_short
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get common_save_short;

  /// Short variant or UI label for common_cancel_short
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get common_cancel_short;

  /// Short variant or UI label for common_done_short
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get common_done_short;

  /// Short variant or UI label for txn_save_expense_short
  ///
  /// In en, this message translates to:
  /// **'Save Expense'**
  String get txn_save_expense_short;

  /// Short variant or UI label for txn_save_income_short
  ///
  /// In en, this message translates to:
  /// **'Save Income'**
  String get txn_save_income_short;

  /// Short variant or UI label for cat_save_button_short
  ///
  /// In en, this message translates to:
  /// **'Save Category'**
  String get cat_save_button_short;

  /// Short variant or UI label for debt_btn_save_lent_short
  ///
  /// In en, this message translates to:
  /// **'Save Lent Record'**
  String get debt_btn_save_lent_short;

  /// Short variant or UI label for debt_btn_save_borrow_short
  ///
  /// In en, this message translates to:
  /// **'Save Borrow Record'**
  String get debt_btn_save_borrow_short;

  /// Short variant or UI label for debt_btn_record_settlement_short
  ///
  /// In en, this message translates to:
  /// **'Record Settlement'**
  String get debt_btn_record_settlement_short;

  /// Short variant or UI label for guest_modal_google_save_short
  ///
  /// In en, this message translates to:
  /// **'Save with Google'**
  String get guest_modal_google_save_short;

  /// Short variant or UI label for guest_modal_btn_save_account_short
  ///
  /// In en, this message translates to:
  /// **'Save Account'**
  String get guest_modal_btn_save_account_short;

  /// Short variant or UI label for filtered_toggle_today_short
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get filtered_toggle_today_short;

  /// Short variant or UI label for filtered_toggle_this_month_short
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get filtered_toggle_this_month_short;

  /// Reconciliation summary line showing total rows read partitioned into ready, duplicates, errors, and skipped.
  ///
  /// In en, this message translates to:
  /// **'{total} rows read: {ready} ready, {duplicates} duplicates, {errors} errors, {skipped} skipped'**
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  );

  /// Hint indicating the reconciliation line can be tapped to inspect skipped rows.
  ///
  /// In en, this message translates to:
  /// **'Tap to view skipped rows and reasons'**
  String get csv_import_reconciliation_tap_hint;

  /// Title of modal sheet listing rows skipped during CSV import preview.
  ///
  /// In en, this message translates to:
  /// **'Skipped Rows ({count})'**
  String csv_import_skipped_sheet_title(int count);

  /// Reason label for a skipped blank line or commas-only row.
  ///
  /// In en, this message translates to:
  /// **'Blank or empty row'**
  String get csv_import_skipped_blank;

  /// Reason label for a skipped total or closing balance summary row.
  ///
  /// In en, this message translates to:
  /// **'Summary or total row'**
  String get csv_import_skipped_summary;

  /// Reason label for a skipped repeated header row in the middle of a CSV.
  ///
  /// In en, this message translates to:
  /// **'Repeated header row'**
  String get csv_import_skipped_header;

  /// Reason label for a skipped statement title or preamble line above the table header.
  ///
  /// In en, this message translates to:
  /// **'Statement header line'**
  String get csv_import_skipped_preamble;

  /// Reason label for a skipped transfer transaction.
  ///
  /// In en, this message translates to:
  /// **'Transfer (excluded by default)'**
  String get csv_import_skipped_transfer;

  /// Notice showing how many rows had empty categories defaulted to Other.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row had no category and will import as Other} other{{count} rows had no category and will import as Other}}'**
  String csv_import_other_default_notice(int count);

  /// Button to export rejected/error rows as a CSV file with reasons.
  ///
  /// In en, this message translates to:
  /// **'Save rejected rows'**
  String get csv_import_save_rejected_button;

  /// Short variant for Save rejected rows button.
  ///
  /// In en, this message translates to:
  /// **'Save rejected'**
  String get csv_import_save_rejected_button_short;

  /// Confirmation message after saving rejected rows CSV to Downloads.
  ///
  /// In en, this message translates to:
  /// **'Saved {count} rejected rows to Downloads as {fileName}'**
  String csv_import_rejected_saved_message(int count, String fileName);

  /// Bulk action button to assign unknown-type rows as expenses.
  ///
  /// In en, this message translates to:
  /// **'Treat these {count} rows as expense'**
  String csv_import_treat_as_expense(int count);

  /// Short variant for bulk treat as expense button.
  ///
  /// In en, this message translates to:
  /// **'Treat {count} as expense'**
  String csv_import_treat_as_expense_short(int count);

  /// Bulk action button to assign unknown-type rows as income.
  ///
  /// In en, this message translates to:
  /// **'Treat these {count} rows as income'**
  String csv_import_treat_as_income(int count);

  /// Short variant for bulk treat as income button.
  ///
  /// In en, this message translates to:
  /// **'Treat {count} as income'**
  String csv_import_treat_as_income_short(int count);

  /// Message when a CSV file has headers or blank lines but zero transaction rows.
  ///
  /// In en, this message translates to:
  /// **'No transactions found in this file.'**
  String get csv_import_no_transactions_found;

  /// Warning banner shown when an unclosed quote likely swallowed subsequent CSV rows.
  ///
  /// In en, this message translates to:
  /// **'Possible unclosed quote detected. Check the errors list before importing.'**
  String get csv_import_unclosed_quote_banner;

  /// Title of CSV import intro sheet
  ///
  /// In en, this message translates to:
  /// **'Import transactions'**
  String get csv_import_intro_title;

  /// Plain-language explanation on CSV import intro sheet
  ///
  /// In en, this message translates to:
  /// **'Works with any bank or app CSV file, or a Buddy export. For Excel files, use Save As > CSV first.'**
  String get csv_import_intro_body;

  /// Primary CTA to pick a CSV file
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get csv_import_choose_file_btn;

  /// Action to download a Buddy CSV template
  ///
  /// In en, this message translates to:
  /// **'Download sample file'**
  String get csv_import_download_sample_btn;

  /// Confirmation when sample CSV template is saved
  ///
  /// In en, this message translates to:
  /// **'Saved sample file as {fileName}'**
  String csv_import_sample_saved(String fileName);

  /// Loading label while parsing CSV off the UI thread
  ///
  /// In en, this message translates to:
  /// **'Reading your file…'**
  String get csv_import_reading_file;

  /// Hero count of transactions found
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 transaction found} other{{count} transactions found}}'**
  String csv_import_tx_found(int count);

  /// Status card title for ready transactions
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get csv_import_status_ready;

  /// Status card title for rows needing user attention
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get csv_import_status_attention;

  /// Short variant for Needs attention
  ///
  /// In en, this message translates to:
  /// **'Attention'**
  String get csv_import_status_attention_short;

  /// Status card title for skipped rows
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get csv_import_status_skipped;

  /// Plain caption under hero card summarizing detected format
  ///
  /// In en, this message translates to:
  /// **'Detected: {delimiter}, {dateStyle}'**
  String csv_import_detected_caption(String delimiter, String dateStyle);

  /// Plain word for comma delimiter
  ///
  /// In en, this message translates to:
  /// **'Comma-separated'**
  String get csv_import_delimiter_word_comma;

  /// Plain word for semicolon delimiter
  ///
  /// In en, this message translates to:
  /// **'Semicolon-separated'**
  String get csv_import_delimiter_word_semicolon;

  /// Plain word for tab delimiter
  ///
  /// In en, this message translates to:
  /// **'Tab-separated'**
  String get csv_import_delimiter_word_tab;

  /// Plain word for pipe delimiter
  ///
  /// In en, this message translates to:
  /// **'Pipe-separated'**
  String get csv_import_delimiter_word_pipe;

  /// Plain description for day-first date convention
  ///
  /// In en, this message translates to:
  /// **'day/month/year'**
  String get csv_import_date_word_dmy;

  /// Plain description for month-first date convention
  ///
  /// In en, this message translates to:
  /// **'month/day/year'**
  String get csv_import_date_word_mdy;

  /// Plain-language inline question for ambiguous dates
  ///
  /// In en, this message translates to:
  /// **'{sample} reads as {currentDate}. Switch to {alternateDate}?'**
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  );

  /// Action button to switch date/encoding interpretation
  ///
  /// In en, this message translates to:
  /// **'Switch'**
  String get csv_import_switch_btn;

  /// Action button to dismiss inline date question
  ///
  /// In en, this message translates to:
  /// **'Keep as is'**
  String get csv_import_keep_btn;

  /// Inline prompt when encoding detection ties
  ///
  /// In en, this message translates to:
  /// **'Some text styles tied. Choose the option that reads cleanly:'**
  String get csv_import_encoding_tie_question;

  /// Heading for friendly LOW-confidence column matching view
  ///
  /// In en, this message translates to:
  /// **'Match your columns'**
  String get csv_import_match_title;

  /// Subtitle on Match your columns screen
  ///
  /// In en, this message translates to:
  /// **'Tell Buddy what each column in your file contains.'**
  String get csv_import_match_subtitle;

  /// Primary CTA after matching columns
  ///
  /// In en, this message translates to:
  /// **'Continue to summary'**
  String get csv_import_match_continue;

  /// Preview sample values under column name
  ///
  /// In en, this message translates to:
  /// **'Samples: {examples}'**
  String csv_import_sample_values_label(String examples);

  /// Plain option label for column role
  ///
  /// In en, this message translates to:
  /// **'This is the {role}'**
  String csv_import_match_this_is(String role);

  /// Section title above first 5 preview tiles
  ///
  /// In en, this message translates to:
  /// **'Transactions preview'**
  String get csv_import_preview_top_title;

  /// Button to open full virtualized transaction list
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get csv_import_see_all;

  /// Filter chip for all rows in See All screen
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get csv_import_filter_all;

  /// Helper reason shown when Import button is disabled
  ///
  /// In en, this message translates to:
  /// **'No ready transactions to import'**
  String get csv_import_zero_disabled_reason;

  /// Summary inside Categories card
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{All categories matched} =1{1 new category will be created} other{{count} new categories will be created}}'**
  String csv_import_new_categories_summary(int count);

  /// 1-tap action to assign all unmatched categories to Other
  ///
  /// In en, this message translates to:
  /// **'Put all unmatched in Other'**
  String get csv_import_put_all_other;

  /// Short label for Put all unmatched in Other
  ///
  /// In en, this message translates to:
  /// **'All to Other'**
  String get csv_import_put_all_other_short;

  /// Quiet card header for duplicate rows
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 already in Buddy (skipped)} other{{count} already in Buddy (skipped)}}'**
  String csv_import_duplicates_quiet_title(int count);

  /// Primary button on Import complete screen
  ///
  /// In en, this message translates to:
  /// **'View transactions'**
  String get csv_import_view_transactions;

  /// Overflow menu option to open Advanced options
  ///
  /// In en, this message translates to:
  /// **'Not reading it right?'**
  String get csv_import_overflow_not_right;

  /// Title of Advanced sheet for manual overrides
  ///
  /// In en, this message translates to:
  /// **'Advanced options'**
  String get csv_import_advanced_title;

  /// Top-level 1-tap safe fix button
  ///
  /// In en, this message translates to:
  /// **'Fix everything I can'**
  String get csv_import_fix_everything;

  /// Short variant of Fix everything I can
  ///
  /// In en, this message translates to:
  /// **'Fix all'**
  String get csv_import_fix_everything_short;

  /// Snackbar message after applying fixes
  ///
  /// In en, this message translates to:
  /// **'{fixed, plural, =1{Fixed 1 issue} other{Fixed {fixed} issues}}'**
  String csv_import_fix_applied_summary(int fixed);

  /// Group title for unknown type rows
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row has an unknown type} other{{count} rows have unknown type}}'**
  String csv_import_issue_unknown_type_title(int count);

  /// Plain explanation for unknown type issue group
  ///
  /// In en, this message translates to:
  /// **'Choose whether these rows are expenses, income, or skipped.'**
  String get csv_import_issue_unknown_type_desc;

  /// Group title for negative income rows
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 income row has a negative amount} other{{count} income rows have negative amounts}}'**
  String csv_import_issue_neg_income_title(int count);

  /// Explanation for negative income group
  ///
  /// In en, this message translates to:
  /// **'Negative income is usually an expense or refund charge.'**
  String get csv_import_issue_neg_income_desc;

  /// Group title for invalid/missing date rows
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row has a missing or invalid date} other{{count} rows have missing or invalid dates}}'**
  String csv_import_issue_bad_date_title(int count);

  /// Explanation for invalid/missing date group
  ///
  /// In en, this message translates to:
  /// **'Pick a date for all, copy the previous valid row\'s date, or skip these.'**
  String get csv_import_issue_bad_date_desc;

  /// Group title for invalid/missing/zero amount rows
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row has a missing or zero amount} other{{count} rows have missing, invalid, or zero amounts}}'**
  String csv_import_issue_bad_amount_title(int count);

  /// Explanation for invalid amount group
  ///
  /// In en, this message translates to:
  /// **'No safe guess for amounts. Tap a row to edit or skip these.'**
  String get csv_import_issue_bad_amount_desc;

  /// Group title for rows with extra columns
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row has extra columns} other{{count} rows have extra columns}}'**
  String csv_import_issue_extra_cols_title(int count);

  /// Explanation for extra columns group
  ///
  /// In en, this message translates to:
  /// **'Extra columns usually come from unquoted commas inside notes.'**
  String get csv_import_issue_extra_cols_desc;

  /// Group title for unclosed quote errors
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row has an unclosed quote} other{{count} rows have unclosed quotes}}'**
  String csv_import_issue_unclosed_quote_title(int count);

  /// Explanation for unclosed quote group
  ///
  /// In en, this message translates to:
  /// **'An unclosed quote can swallow multiple lines into a single row.'**
  String get csv_import_issue_unclosed_quote_desc;

  /// 1-tap action button Expense
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get csv_import_action_expense;

  /// 1-tap action button Income
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get csv_import_action_income;

  /// 1-tap action button Skip these
  ///
  /// In en, this message translates to:
  /// **'Skip these'**
  String get csv_import_action_skip_these;

  /// 1-tap action button Treat as expense
  ///
  /// In en, this message translates to:
  /// **'Treat as expense'**
  String get csv_import_action_treat_expense;

  /// 1-tap action to pick one date
  ///
  /// In en, this message translates to:
  /// **'Use a date I pick for all'**
  String get csv_import_action_pick_date;

  /// 1-tap action to copy previous valid row date
  ///
  /// In en, this message translates to:
  /// **'Use the previous valid row\'s date'**
  String get csv_import_action_prev_date;

  /// 1-tap action to merge extra column text into note
  ///
  /// In en, this message translates to:
  /// **'Merge the extra text into the note'**
  String get csv_import_action_merge_note;

  /// 1-tap action to skip unclosed quote row
  ///
  /// In en, this message translates to:
  /// **'Skip the damaged part'**
  String get csv_import_action_skip_damaged;

  /// Action to abort import and fix CSV
  ///
  /// In en, this message translates to:
  /// **'Cancel and fix the file'**
  String get csv_import_action_cancel_file;

  /// Action to leave transfer rows skipped
  ///
  /// In en, this message translates to:
  /// **'Keep skipped'**
  String get csv_import_action_keep_skipped;

  /// Action to import transfers as expense
  ///
  /// In en, this message translates to:
  /// **'Import as expense'**
  String get csv_import_action_as_expense;

  /// Action to import transfers as income
  ///
  /// In en, this message translates to:
  /// **'Import as income'**
  String get csv_import_action_as_income;

  /// Expandable info badge for non-blocking warnings
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 small adjustment} other{{count} small adjustments}}'**
  String csv_import_small_adjustments_title(int count);

  /// Informational label for ignored blank/summary/header lines
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 non-transaction line ignored} other{{count} non-transaction lines ignored}}'**
  String csv_import_structural_ignored_title(int count);

  /// Header of per-row Edit sheet
  ///
  /// In en, this message translates to:
  /// **'Edit row'**
  String get csv_import_edit_row_title;

  /// Save CTA on per-row Edit sheet
  ///
  /// In en, this message translates to:
  /// **'Save and include'**
  String get csv_import_edit_save_include;

  /// Validation message on Edit row amount field
  ///
  /// In en, this message translates to:
  /// **'Enter an amount greater than 0'**
  String get csv_import_edit_amount_error;

  /// Subtle caption letting users know rows can be edited
  ///
  /// In en, this message translates to:
  /// **'Tap any row to edit'**
  String get csv_import_sample_rows_hint;

  /// Dynamic subtitle showing most recent import batch on Undo last import row
  ///
  /// In en, this message translates to:
  /// **'Last import: {count, plural, =1{1 transaction} other{{count} transactions}} on {date}'**
  String settings_undo_import_last_batch(int count, String date);

  /// Subtle indicator label showing number of local changes waiting to sync to cloud
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 change waiting to sync} other{{count} changes waiting to sync}}'**
  String sync_pending_count(int count);

  /// Compact label showing number of local changes waiting to sync
  ///
  /// In en, this message translates to:
  /// **'{count} syncing'**
  String sync_pending_count_short(int count);

  /// Dialog title warning user about unsynced local writes before sign-out
  ///
  /// In en, this message translates to:
  /// **'Unsynced changes'**
  String get auth_pending_sync_title;

  /// Dialog body warning user about pending writes before signing out or switching account
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 change has not synced yet. Signing out may lose it.} other{{count} changes have not synced yet. Signing out may lose them.}}'**
  String auth_pending_sync_message(int count);

  /// Button label to wait for pending writes to finish syncing before sign-out
  ///
  /// In en, this message translates to:
  /// **'Wait'**
  String get auth_pending_sync_wait;

  /// Destructive button label to proceed with sign-out even while writes remain unsynced
  ///
  /// In en, this message translates to:
  /// **'Sign out anyway'**
  String get auth_pending_sync_sign_out_anyway;

  /// Button label to continue deleting account despite pending local writes
  ///
  /// In en, this message translates to:
  /// **'Continue anyway'**
  String get auth_pending_sync_delete_anyway;

  /// Compact hint shown when an unsaved form draft is restored on screen open
  ///
  /// In en, this message translates to:
  /// **'Draft restored'**
  String get draft_restored_hint;

  /// Action label to discard a restored form draft
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get draft_discard_btn;

  /// Recovery banner title when a prior CSV import stopped mid-way
  ///
  /// In en, this message translates to:
  /// **'An import was interrupted: {saved} of {total} saved'**
  String import_interrupted_title(int saved, int total);

  /// Action button to resume an interrupted CSV import
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get import_interrupted_continue;

  /// Action button to remove transactions already saved by an interrupted CSV import
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get import_interrupted_undo;

  /// Action button to accept the partial transactions saved before interruption
  ///
  /// In en, this message translates to:
  /// **'Keep what is saved'**
  String get import_interrupted_keep;

  /// Message shown when Remote Config disables CSV import
  ///
  /// In en, this message translates to:
  /// **'CSV import is temporarily unavailable. Please try again later.'**
  String get import_limit_disabled_msg;

  /// Message shown when user attempts an import before cooldown expires
  ///
  /// In en, this message translates to:
  /// **'Please wait {seconds}s before starting another import.'**
  String import_limit_cooldown_msg(int seconds);

  /// Prompt shown when daily CSV import quota is exhausted
  ///
  /// In en, this message translates to:
  /// **'Today\'s import limit ({used}/{limit} rows) has been reached. Save these rows as a pending import for tomorrow?'**
  String import_limit_daily_exhausted_msg(int used, int limit);

  /// Dialog title when an import exceeds remaining daily or per-import row cap
  ///
  /// In en, this message translates to:
  /// **'Split large import'**
  String get import_limit_over_cap_title;

  /// Prompt explaining split option for an over-cap CSV import
  ///
  /// In en, this message translates to:
  /// **'Only {allowed} of {total} rows can be imported right now ({used}/{dailyCap} used today). Import {allowed} now and save {remaining} as pending?'**
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  );

  /// Button to import allowed chunk of rows now and save remainder as pending
  ///
  /// In en, this message translates to:
  /// **'Import {count} now'**
  String import_limit_import_part_btn(int count);

  /// Button to store rows locally as a pending import without committing yet
  ///
  /// In en, this message translates to:
  /// **'Save pending ({count})'**
  String import_limit_save_pending_btn(int count);

  /// Subtle status pill showing remaining daily CSV import row budget
  ///
  /// In en, this message translates to:
  /// **'Today\'s import allowance: {remaining} of {limit} left'**
  String import_limit_budget_banner(int remaining, int limit);

  /// Settings Data tile title when a deferred pending CSV import exists on disk
  ///
  /// In en, this message translates to:
  /// **'Pending CSV import ({count})'**
  String settings_pending_import_title(int count);

  /// Settings Data tile subtitle for pending CSV import
  ///
  /// In en, this message translates to:
  /// **'Tap to resume or discard remaining rows'**
  String get settings_pending_import_subtitle;

  /// Button to resume a saved pending CSV import from Settings
  ///
  /// In en, this message translates to:
  /// **'Resume import'**
  String get settings_pending_import_resume;

  /// Button to delete a saved pending CSV import from Settings
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get settings_pending_import_discard;

  /// Message shown when user taps CSV/PDF export again within the cooldown window
  ///
  /// In en, this message translates to:
  /// **'Please wait {seconds}s before exporting again.'**
  String settings_export_cooldown_msg(int seconds);

  /// Status message when batch undo only succeeded partway
  ///
  /// In en, this message translates to:
  /// **'Removed {deleted} items ({remaining} could not be deleted — tap Undo again to retry).'**
  String csv_import_undo_partial(int deleted, int remaining);

  /// Error message shown when Firestore RESOURCE_EXHAUSTED stops a batch import partway
  ///
  /// In en, this message translates to:
  /// **'Cloud write limit reached. {saved} saved; remaining rows stay saved locally so nothing is lost.'**
  String import_quota_paused_msg(int saved);

  /// Progress message when loading older transactions outside the recent window
  ///
  /// In en, this message translates to:
  /// **'Loading older transactions...'**
  String get windowed_loading_older_transactions;

  /// Error text when loading older transactions outside the recent window fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load older transactions.'**
  String get windowed_load_older_error;

  /// Retry button label after an error loading older transactions
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get windowed_retry_btn;

  /// Button label to fetch older transactions beyond the recent window
  ///
  /// In en, this message translates to:
  /// **'Search older transactions'**
  String get windowed_search_older_btn;

  /// Helper description above the button to search/load older transactions
  ///
  /// In en, this message translates to:
  /// **'Load transactions from before your recent window.'**
  String get windowed_search_older_desc;

  /// Confirmation dialog title before fetching full history for CSV export
  ///
  /// In en, this message translates to:
  /// **'Export complete history?'**
  String get windowed_full_export_warn_title;

  /// Confirmation dialog explanation before fetching older pages for full CSV export
  ///
  /// In en, this message translates to:
  /// **'Older transactions outside your recent window will be loaded once and cached on this device.'**
  String get windowed_full_export_warn_body;

  /// Confirm button label in the full history CSV export warning dialog
  ///
  /// In en, this message translates to:
  /// **'Export all'**
  String get windowed_full_export_confirm_btn;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'ml',
    'mr',
    'pt',
    'ru',
    'ta',
    'te',
    'tr',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'ml':
      return AppLocalizationsMl();
    case 'mr':
      return AppLocalizationsMr();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
