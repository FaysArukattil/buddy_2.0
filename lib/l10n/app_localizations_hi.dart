// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => 'सहेजें';

  @override
  String get common_cancel => 'रद्द करें';

  @override
  String get common_delete => 'हटाएं';

  @override
  String get common_edit => 'संपादित करें';

  @override
  String get common_done => 'हो गया';

  @override
  String get common_ok => 'ठीक है';

  @override
  String get common_close => 'बंद करें';

  @override
  String get common_add => 'जोड़ें';

  @override
  String get common_back => 'वापस';

  @override
  String get common_loading => 'लोड हो रहा है…';

  @override
  String get common_error => 'कुछ गलत हो गया। कृपया पुनः प्रयास करें।';

  @override
  String get common_retry => 'पुनः प्रयास करें';

  @override
  String get common_confirm => 'पुष्टि करें';

  @override
  String get lang_picker_title => 'भाषा चुनें';

  @override
  String get lang_picker_subtitle => 'आप इसे कभी भी सेटिंग्स में बदल सकते हैं।';

  @override
  String get lang_picker_continue => 'जारी रखें';

  @override
  String get settings_export_csv => 'CSV निर्यात करें';

  @override
  String get settings_export_csv_subtitle =>
      'लेनदेन को RFC-4180 CSV फ़ाइल में निर्यात करें';

  @override
  String get csv_export_title => 'CSV निर्यात करें';

  @override
  String get csv_export_range_all => 'सभी समय';

  @override
  String get csv_export_range_this_month => 'इस महीने';

  @override
  String get csv_export_range_custom => 'कस्टम दिनांक सीमा';

  @override
  String get csv_export_select_range => 'दिनांक सीमा चुनें';

  @override
  String get csv_export_empty => 'निर्यात के लिए कोई लेनदेन नहीं मिला';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लेनदेन सफलतापूर्वक निर्यात किए गए',
      one: '1 लेनदेन सफलतापूर्वक निर्यात किया गया',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject => 'Buddy लेनदेन निर्यात';

  @override
  String csv_export_share_text(int count) {
    return 'Buddy से $count लेनदेन निर्यात किए गए';
  }
}
