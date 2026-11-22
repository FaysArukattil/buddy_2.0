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
