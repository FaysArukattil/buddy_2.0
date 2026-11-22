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

  @override
  String get settings_import_csv => 'CSV आयात करें';

  @override
  String get settings_import_csv_subtitle =>
      'Buddy, Money Lover या सामान्य CSV से आयात करें';

  @override
  String get csv_import_title => 'CSV आयात करें';

  @override
  String get csv_import_empty_file => 'चयनित फ़ाइल खाली है।';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return 'फ़ाइल में $count पंक्तियाँ हैं, जो $max पंक्तियों की सुरक्षित सीमा से अधिक है।';
  }

  @override
  String get csv_import_format => 'प्रारूप';

  @override
  String get csv_import_encoding => 'एन्कोडिंग';

  @override
  String get csv_import_delimiter => 'विभाजक';

  @override
  String get csv_import_date_format => 'तारीख प्रारूप';

  @override
  String get csv_import_format_buddy => 'Buddy';

  @override
  String get csv_import_format_money_lover => 'Money Lover';

  @override
  String get csv_import_format_generic => 'सामान्य';

  @override
  String get csv_import_delimiter_comma => 'अल्पविराम (,)';

  @override
  String get csv_import_delimiter_semicolon => 'अर्धविराम (;)';

  @override
  String get csv_import_delimiter_tab => 'टैब';

  @override
  String get csv_import_delimiter_pipe => 'पाइप (|)';

  @override
  String get csv_import_date_auto => 'स्वतः पहचान';

  @override
  String get csv_import_date_day_first => 'DD/MM/YYYY';

  @override
  String get csv_import_date_month_first => 'MM/DD/YYYY';

  @override
  String get csv_import_encoding_utf8 => 'UTF-8';

  @override
  String get csv_import_encoding_windows1256 => 'Windows-1256 (अरबी)';

  @override
  String get csv_import_encoding_windows1252 => 'Windows-1252 (पश्चिमी)';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count तैयार',
      one: '1 तैयार',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डुप्लिकेट',
      one: '1 डुप्लिकेट',
    );
    return '$_temp0';
  }

  @override
  String csv_import_errors_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count त्रुटियां',
      one: '1 त्रुटि',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ट्रांसफर छोड़े गए',
      one: '1 ट्रांसफर छोड़ा गया',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return 'छोड़े गए डुप्लिकेट ($count)';
  }

  @override
  String get csv_import_duplicates_toggle => 'फिर भी डुप्लिकेट आयात करें';

  @override
  String csv_import_errors_title(int count) {
    return 'त्रुटि वाली पंक्तियां ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return 'पूर्वावलोकन ($total में से पहली $shown पंक्तियां)';
  }

  @override
  String get csv_import_category_mapping_title => 'श्रेणी मिलान';

  @override
  String get csv_import_category_mapping_button => 'श्रेणियां मिलाएं';

  @override
  String get csv_import_category_mapping_subtitle =>
      'स्रोत श्रेणियों को Buddy श्रेणियों से मिलाएं';

  @override
  String csv_import_writes_count(int count) {
    return 'किए जाने वाले राइट्स: $count';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लेन-देन',
      one: '1 लेन-देन',
    );
    return 'आयात करें $_temp0';
  }

  @override
  String get csv_import_preview_mode_notice =>
      'आयात पूर्वावलोकन मोड में है (चरण B2)। कोई डेटा नहीं लिखा गया है।';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return 'इस फ़ाइल में $count वॉलेट/खाते हैं। सभी लेन-देन आपके Buddy खाते में आयात किए जाएंगे।';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return 'इस फ़ाइल में $count मुद्राएं हैं। सभी लेन-देन आपकी वर्तमान मुद्रा में आयात किए जाएंगे।';
  }

  @override
  String csv_import_row_number(int number) {
    return 'पंक्ति $number';
  }

  @override
  String get csv_import_cat_mapping_expense_section => 'व्यय श्रेणियां';

  @override
  String get csv_import_cat_mapping_income_section => 'आय श्रेणियां';

  @override
  String csv_import_cat_create_new(String name) {
    return 'नई श्रेणी \"$name\" बनाएं';
  }

  @override
  String get csv_import_cat_status_exact => 'सटीक';

  @override
  String get csv_import_cat_status_alias => 'मिलान हुआ';

  @override
  String get csv_import_cat_status_unmatched => 'अमेल';
}
