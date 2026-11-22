import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_ml.dart';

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
    Locale('en'),
    Locale('hi'),
    Locale('ml'),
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

  /// Settings tile title to import transactions from CSV.
  ///
  /// In en, this message translates to:
  /// **'Import CSV'**
  String get settings_import_csv;

  /// Settings tile subtitle describing CSV import.
  ///
  /// In en, this message translates to:
  /// **'Import from Buddy, Money Lover, or generic CSV'**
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

  /// Buddy CSV format option.
  ///
  /// In en, this message translates to:
  /// **'Buddy'**
  String get csv_import_format_buddy;

  /// Money Lover CSV format option.
  ///
  /// In en, this message translates to:
  /// **'Money Lover'**
  String get csv_import_format_money_lover;

  /// Generic CSV format option.
  ///
  /// In en, this message translates to:
  /// **'Generic'**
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
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'hi', 'ml'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'ml':
      return AppLocalizationsMl();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
