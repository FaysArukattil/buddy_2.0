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
}
