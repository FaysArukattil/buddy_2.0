// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => 'സേവ് ചെയ്യുക';

  @override
  String get common_cancel => 'റദ്ദാക്കുക';

  @override
  String get common_delete => 'ഇല്ലാതാക്കുക';

  @override
  String get common_edit => 'എഡിറ്റ് ചെയ്യുക';

  @override
  String get common_done => 'പൂർത്തിയായി';

  @override
  String get common_ok => 'ശരി';

  @override
  String get common_close => 'അടയ്ക്കുക';

  @override
  String get common_add => 'ചേർക്കുക';

  @override
  String get common_back => 'തിരിക';

  @override
  String get common_loading => 'ലോഡ് ആകുന്നു…';

  @override
  String get common_error =>
      'എന്തോ കുഴപ്പം സംഭവിച്ചു. ദയവായി വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get common_retry => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get common_confirm => 'സ്ഥിരീകരിക്കുക';

  @override
  String get lang_picker_title => 'ഭാഷ തിരഞ്ഞെടുക്കുക';

  @override
  String get lang_picker_subtitle =>
      'നിങ്ങൾക്ക് ഇത് ഏത് സമയത്തും ക്രമീകരണങ്ങളിൽ മാറ്റാം.';

  @override
  String get lang_picker_continue => 'തുടരുക';

  @override
  String get settings_export_csv => 'CSV എക്സ്പോർട്ട് ചെയ്യുക';

  @override
  String get settings_export_csv_subtitle =>
      'ഇടപാടുകൾ ഒരു RFC-4180 CSV ഫയലിലേക്ക് എക്സ്പോർട്ട് ചെയ്യുക';

  @override
  String get csv_export_title => 'CSV എക്സ്പോർട്ട്';

  @override
  String get csv_export_range_all => 'എല്ലാ സമയവും';

  @override
  String get csv_export_range_this_month => 'ഈ മാസം';

  @override
  String get csv_export_range_custom => 'പ്രത്യേക തീയതി പരിധി';

  @override
  String get csv_export_select_range => 'തീയതി പരിധി തിരഞ്ഞെടുക്കുക';

  @override
  String get csv_export_empty => 'എക്സ്പോർട്ട് ചെയ്യാൻ ഇടപാടുകളൊന്നുമില്ല';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഇടപാടുകൾ വിജയകരമായി എക്സ്പോർട്ട് ചെയ്തു',
      one: '1 ഇടപാട് വിജയകരമായി എക്സ്പോർട്ട് ചെയ്തു',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject => 'Buddy ഇടപാടുകളുടെ എക്സ്പോർട്ട്';

  @override
  String csv_export_share_text(int count) {
    return 'Buddy-യിൽ നിന്ന് $count ഇടപാടുകൾ എക്സ്പോർട്ട് ചെയ്തു';
  }

  @override
  String get settings_import_csv => 'CSV ഇമ്പോർട്ട് ചെയ്യുക';

  @override
  String get settings_import_csv_subtitle =>
      'Buddy, Money Lover അല്ലെങ്കിൽ സാധാരണ CSV-യിൽ നിന്ന് ഇമ്പോർട്ട് ചെയ്യുക';

  @override
  String get csv_import_title => 'CSV ഇമ്പോർട്ട് ചെയ്യുക';

  @override
  String get csv_import_empty_file => 'തിരഞ്ഞെടുത്ത ഫയൽ ശൂന്യമാണ്.';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return 'ഫയലിൽ $count വരികൾ അടങ്ങിയിരിക്കുന്നു, ഇത് സുരക്ഷിത പരിധിയായ $max വരികൾ കവിയുന്നു.';
  }

  @override
  String get csv_import_format => 'ഫോർമാറ്റ്';

  @override
  String get csv_import_encoding => 'എൻകോഡിംഗ്';

  @override
  String get csv_import_delimiter => 'ഡിലിമിറ്റർ';

  @override
  String get csv_import_date_format => 'തീയതി ഫോർമാറ്റ്';

  @override
  String get csv_import_format_buddy => 'Buddy';

  @override
  String get csv_import_format_money_lover => 'Money Lover';

  @override
  String get csv_import_format_generic => 'ജനറിക്';

  @override
  String get csv_import_delimiter_comma => 'കോമ (,)';

  @override
  String get csv_import_delimiter_semicolon => 'സെമികോളൻ (;)';

  @override
  String get csv_import_delimiter_tab => 'ടാബ്';

  @override
  String get csv_import_delimiter_pipe => 'പൈപ്പ് (|)';

  @override
  String get csv_import_date_auto => 'ഓട്ടോ';

  @override
  String get csv_import_date_day_first => 'DD/MM/YYYY';

  @override
  String get csv_import_date_month_first => 'MM/DD/YYYY';

  @override
  String get csv_import_encoding_utf8 => 'UTF-8';

  @override
  String get csv_import_encoding_windows1256 => 'Windows-1256 (അറബിക്)';

  @override
  String get csv_import_encoding_windows1252 => 'Windows-1252 (വെസ്റ്റേൺ)';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count തയ്യാറാണ്',
      one: '1 തയ്യാറാണ്',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഡ്യൂപ്ലിക്കേറ്റുകൾ',
      one: '1 ഡ്യൂപ്ലിക്കേറ്റ്',
    );
    return '$_temp0';
  }

  @override
  String csv_import_errors_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പിശകുകൾ',
      one: '1 പിശക്',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ട്രാൻസ്ഫറുകൾ ഒഴിവാക്കി',
      one: '1 ട്രാൻസ്ഫർ ഒഴിവാക്കി',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return 'ഒഴിവാക്കിയ ഡ്യൂപ്ലിക്കേറ്റുകൾ ($count)';
  }

  @override
  String get csv_import_duplicates_toggle =>
      'ഡ്യൂപ്ലിക്കേറ്റുകൾ എന്തായാലും ഇമ്പോർട്ട് ചെയ്യുക';

  @override
  String csv_import_errors_title(int count) {
    return 'പിശകുകളുള്ള വരികൾ ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return 'പ്രിവ്യൂ ($total-ൽ ആദ്യ $shown വരികൾ)';
  }

  @override
  String get csv_import_category_mapping_title => 'കാറ്റഗറി മാപ്പിംഗ്';

  @override
  String get csv_import_category_mapping_button => 'കാറ്റഗറികൾ മാപ്പ് ചെയ്യുക';

  @override
  String get csv_import_category_mapping_subtitle =>
      'ഫയലിലെ കാറ്റഗറികൾ Buddy കാറ്റഗറികളുമായി ബന്ധിപ്പിക്കുക';

  @override
  String csv_import_writes_count(int count) {
    return 'ചെയ്യേണ്ട റൈറ്റുകൾ: $count';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഇടപാടുകൾ ഇമ്പോർട്ട് ചെയ്യുക',
      one: '1 ഇടപാട് ഇമ്പോർട്ട് ചെയ്യുക',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_preview_mode_notice =>
      'ഇമ്പോർട്ട് പ്രിവ്യൂ മോഡിലാണ് (സ്റ്റേജ് B2). ഡാറ്റയൊന്നും സേവ് ചെയ്തിട്ടില്ല.';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return 'ഈ ഫയലിൽ $count വാലറ്റുകൾ/അക്കൗണ്ടുകൾ അടങ്ങിയിരിക്കുന്നു. എല്ലാ ഇടപാടുകളും നിങ്ങളുടെ Buddy അക്കൗണ്ടിലേക്ക് ഇമ്പോർട്ട് ചെയ്യപ്പെടും.';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return 'ഈ ഫയലിൽ $count കറൻസികൾ ഉണ്ട്. എല്ലാ ഇടപാടുകളും നിങ്ങളുടെ നിലവിലെ കറൻസിയിൽ ഇമ്പോർട്ട് ചെയ്യപ്പെടും.';
  }

  @override
  String csv_import_row_number(int number) {
    return 'വരി $number';
  }

  @override
  String get csv_import_cat_mapping_expense_section => 'ചെലവ് കാറ്റഗറികൾ';

  @override
  String get csv_import_cat_mapping_income_section => 'വരുമാന കാറ്റഗറികൾ';

  @override
  String csv_import_cat_create_new(String name) {
    return '\"$name\" എന്ന പുതിയ കാറ്റഗറി ഉണ്ടാക്കുക';
  }

  @override
  String get csv_import_cat_status_exact => 'കൃത്യം';

  @override
  String get csv_import_cat_status_alias => 'മാച്ച് ചെയ്തു';

  @override
  String get csv_import_cat_status_unmatched => 'മാച്ച് ചെയ്തിട്ടില്ല';
}
