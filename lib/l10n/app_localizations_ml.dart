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
}
