// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => 'சேமி';

  @override
  String get common_cancel => 'ரத்து';

  @override
  String get common_delete => 'நீக்கு';

  @override
  String get common_edit => 'திருத்து';

  @override
  String get common_done => 'முடிந்தது';

  @override
  String get common_ok => 'சரி';

  @override
  String get common_close => 'மூடு';

  @override
  String get common_add => 'சேர்';

  @override
  String get common_back => 'பின்செல்';

  @override
  String get common_loading => 'ஏற்றுகிறது…';

  @override
  String get common_error => 'ஏதோ தவறு நடந்துவிட்டது. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get common_retry => 'மீண்டும் முயற்சி செய்';

  @override
  String get common_confirm => 'உறுதிப்படுத்து';

  @override
  String get lang_picker_title => 'மொழியைத் தேர்ந்தெடுக்கவும்';

  @override
  String get lang_picker_subtitle =>
      'இதை நீங்கள் எப்போது வேண்டுமானாலும் அமைப்புகளில் மாற்றிக்கொள்ளலாம்.';

  @override
  String get lang_picker_continue => 'தொடரவும்';

  @override
  String get settings_language => 'மொழி';

  @override
  String get settings_language_subtitle =>
      'பயன்பாட்டின் காட்சி மொழியைத் தேர்ந்தெடுக்கவும்';

  @override
  String get settings_title => 'அமைப்புகள்';

  @override
  String get settings_subtitle => 'Buddy-ஐ உங்கள் விருப்பத்திற்கேற்ப மாற்றவும்';

  @override
  String get settings_chip_autodetect => 'தானாகக் கண்டறிதல்';

  @override
  String get settings_chip_on => 'இயக்கத்தில்';

  @override
  String get settings_chip_off => 'முடக்கத்தில்';

  @override
  String get settings_chip_theme => 'தீம்';

  @override
  String get settings_section_appearance => 'தோற்றம்';

  @override
  String get settings_section_currency_region => 'நாணயம் & பகுதி';

  @override
  String get settings_country_currency_title => 'நாடு & நாணயம்';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol  (காட்சிக்கு மட்டும் — தொகைகள் மாற்றப்படாது)';
  }

  @override
  String get settings_non_india_tip_active =>
      'தானியங்கி கண்காணிப்புக்கு, உங்கள் வங்கி பயன்பாட்டில் பரிவர்த்தனை விழிப்பூட்டல்களை இயக்கவும். Buddy அவற்றை தானாகக் கண்டறியும்.';

  @override
  String get settings_non_india_tip_pending =>
      'உங்கள் நாட்டிற்கு தானியங்கி கண்டறிதல் படிப்படியாக வெளியிடப்படுகிறது. தற்போதைக்கு பரிவர்த்தனைகளை கைமுறையாகச் சேர்க்கவும் — தயாரானதும் தானாகச் செயல்படும்.';

  @override
  String get settings_section_home_balance => 'முகப்பு இருப்பு';

  @override
  String get settings_home_balance_debts_title =>
      'கொடுத்தல் & வாங்குதல் கடன்களைச் சேர்க்கவும்';

  @override
  String get settings_home_balance_debts_sub_on =>
      'கடன்கள் உங்கள் இருப்பில் கணக்கிடப்படும்';

  @override
  String get settings_home_balance_debts_sub_off =>
      'கடன்கள் தனியாகக் கண்காணிக்கப்படும்';

  @override
  String get settings_section_smart_tracking => 'ஸ்மார்ட் கண்காணிப்பு';

  @override
  String get settings_smart_tracking_title =>
      'வங்கி அறிவிப்புகளைக் கண்காணிக்கவும்';

  @override
  String get settings_smart_tracking_subtitle =>
      'வரவு செலவு பரிவர்த்தனைகளைத் தானாகப் பதிவுசெய்க';

  @override
  String get settings_battery_optimization_title =>
      'பேட்டரி ஆப்டிமைசேஷனை முடக்கவும்';

  @override
  String get settings_battery_optimization_subtitle =>
      'பின்னணியில் நம்பகமான கண்டறிதலைத் தக்கவைக்கிறது';

  @override
  String get settings_autostart_title => 'ஆட்டோஸ்டார்ட் அனுமதியை இயக்கவும்';

  @override
  String get settings_autostart_subtitle =>
      'Vivo, Xiaomi, Oppo & Samsung சாதனங்களுக்குத் தேவை';

  @override
  String get settings_snack_auto_detect_enabled =>
      'தானியங்கி கண்டறிதல் இயக்கப்பட்டது!';

  @override
  String get settings_snack_auto_detect_disabled =>
      'தானியங்கி கண்டறிதல் முடக்கப்பட்டது';

  @override
  String settings_snack_error_toggle(String error) {
    return 'பிழை: $error';
  }

  @override
  String get settings_section_data => 'தரவு';

  @override
  String get settings_clear_today_title => 'இன்றைய தரவை அழிக்கவும்';

  @override
  String get settings_clear_today_subtitle =>
      'இன்று பதிவுசெய்த பதிவுகளை மட்டும் நீக்கவும்';

  @override
  String get settings_clear_today_dialog_title => 'இன்றைய தரவை அழிக்கவா?';

  @override
  String get settings_clear_today_dialog_msg =>
      'இது இன்றைய அனைத்து பரிவர்த்தனைகளையும் நீக்கும். இதை மீட்டமைக்க முடியாது.';

  @override
  String settings_snack_deleted_today(int count) {
    return 'இன்றைய தரவிலிருந்து $count பரிவர்த்தனை(கள்) நீக்கப்பட்டன';
  }

  @override
  String get settings_clear_month_title => 'இந்த மாத தரவை அழிக்கவும்';

  @override
  String get settings_clear_month_subtitle =>
      'இந்த மாதத்தில் பதிவுசெய்த பதிவுகளை நீக்கவும்';

  @override
  String get settings_clear_month_dialog_title => 'இந்த மாதத் தரவை அழிக்கவா?';

  @override
  String get settings_clear_month_dialog_msg =>
      'இது இந்த மாதத்தின் அனைத்து பரிவர்த்தனைகளையும் நீக்கும். இதை மீட்டமைக்க முடியாது.';

  @override
  String settings_snack_deleted_month(int count) {
    return 'இந்த மாதத்திலிருந்து $count பரிவர்த்தனை(கள்) நீக்கப்பட்டன';
  }

  @override
  String get settings_clear_all_title => 'எல்லா தரவையும் அழிக்கவும்';

  @override
  String get settings_clear_all_subtitle =>
      'அனைத்து பரிவர்த்தனைகளையும் நிரந்தரமாக அழிக்கவும்';

  @override
  String get settings_clear_all_dialog_title => 'எல்லா தரவையும் அழிக்கவா?';

  @override
  String get settings_clear_all_dialog_msg =>
      'இது அனைத்து பரிவர்த்தனைகளையும் நிரந்தரமாக நீக்கும். இதை மீட்டமைக்க முடியாது.';

  @override
  String get settings_snack_all_data_cleared => 'எல்லா தரவும் அழிக்கப்பட்டது';

  @override
  String settings_undo_import_failed(String error) {
    return 'செயல்தவிர்ப்பு தோல்வியடைந்தது: $error';
  }

  @override
  String get settings_section_help_support => 'உதவி & ஆதரவு';

  @override
  String get settings_rate_play_title => 'Google Play-இல் மதிப்பிடவும்';

  @override
  String get settings_rate_play_subtitle =>
      'Play Store-இல் உங்கள் மதிப்பாய்வையும் மதிப்பீட்டையும் பகிரவும்';

  @override
  String get settings_report_bug_title => 'பிழையைப் புகாரளிக்கவும்';

  @override
  String get settings_report_bug_subtitle =>
      'கண்டறியப்பட்ட பிழைகளை நேரடியாக டெவலப்பருக்கு மின்னஞ்சல் செய்யவும்';

  @override
  String get settings_request_feature_title => 'புதிய வசதியைக் கோரவும்';

  @override
  String get settings_request_feature_subtitle =>
      'Buddy-ஐ மேம்படுத்த உங்கள் யோசனைகளைப் பகிரவும்';

  @override
  String get settings_buy_chai_title =>
      'டெவலப்பருக்கு ஒரு டீ வாங்கித் தரவும் ☕';

  @override
  String get settings_buy_chai_subtitle =>
      'Buddy-யின் வளர்ச்சிக்கு ஆதரவளிக்கவும்';

  @override
  String get settings_privacy_policy_title => 'தனியுரிமைக் கொள்கை';

  @override
  String get settings_privacy_policy_subtitle =>
      'உங்கள் தரவையும் அறிவிப்புகளையும் Buddy எவ்வாறு பாதுகாக்கிறது';

  @override
  String get settings_terms_title => 'பயன்பாட்டு விதிமுறைகள்';

  @override
  String get settings_terms_subtitle =>
      'பயன்பாட்டின் விதிமுறைகள் மற்றும் நிபந்தனைகள்';

  @override
  String get settings_section_account => 'கணக்கு';

  @override
  String get settings_save_account_title => 'உள்நுழைக / கணக்கைச் சேமிக்கவும்';

  @override
  String get settings_save_account_subtitle =>
      'உங்கள் விருந்தினர் தரவை நிரந்தரமாகப் பாதுகாக்கவும்';

  @override
  String get settings_sign_out_title => 'வெளியேறுக';

  @override
  String get settings_sign_out_subtitle =>
      'உங்கள் கணக்கிலிருந்து பாதுகாப்பாக வெளியேறவும்';

  @override
  String get settings_delete_account_title => 'கணக்கை நீக்கவும்';

  @override
  String get settings_delete_account_subtitle =>
      'கணக்கு மற்றும் கிளவுட் தரவை நிரந்தரமாக நீக்கவும்';

  @override
  String get settings_action_msg_wait => 'தயவுசெய்து காத்திருக்கவும்...';

  @override
  String get settings_action_msg_wait_moment =>
      'சிறிது நேரம் காத்திருக்கவும்...';

  @override
  String get settings_logout_dialog_title => 'வெளியேறவா?';

  @override
  String get settings_logout_dialog_msg =>
      'உங்கள் தரவை அணுக நீங்கள் மீண்டும் உள்நுழைய வேண்டும்.';

  @override
  String get settings_btn_logout => 'வெளியேறு';

  @override
  String get settings_action_msg_logging_out => 'வெளியேறுகிறது...';

  @override
  String get settings_delete_account_dialog_title => 'கணக்கை நீக்கவா?';

  @override
  String get settings_delete_account_dialog_msg =>
      'இது உங்கள் கணக்கையும் அனைத்து தரவையும் (பரிவர்த்தனைகள், வகைகள், கடன்கள், அமைப்புகள்) நிரந்தரமாக நீக்கும். இந்தச் செயலை மீட்டமைக்க முடியாது.';

  @override
  String get settings_action_msg_deleting => 'கணக்கு நீக்கப்படுகிறது...';

  @override
  String get settings_snack_account_deleted =>
      'கணக்கு வெற்றிகரமாக நீக்கப்பட்டது';

  @override
  String get settings_reauth_dialog_title => 'சரிபார்ப்பு தேவை';

  @override
  String get settings_reauth_dialog_msg =>
      'உங்கள் கணக்கை நீக்க Google அடையாளச் சரிபார்ப்பைக் கோருகிறது. இப்போது Google மூலம் சரிபார்க்க விரும்புகிறீர்களா?';

  @override
  String get settings_btn_verify_delete => 'சரிபார்த்து நீக்கு';

  @override
  String get settings_snack_deletion_cancelled =>
      'கணக்கு நீக்கம் ரத்து செய்யப்பட்டது.';

  @override
  String get settings_action_msg_verifying_identity =>
      'அடையாளம் சரிபார்க்கப்படுகிறது...';

  @override
  String get settings_snack_google_cancelled =>
      'Google சரிபார்ப்பு ரத்து செய்யப்பட்டது. கணக்கு நீக்கப்படவில்லை.';

  @override
  String get settings_action_msg_verifying_password =>
      'கடவுச்சொல் சரிபார்க்கப்படுகிறது...';

  @override
  String get settings_snack_incorrect_password =>
      'தவறான கடவுச்சொல். கணக்கு நீக்கப்படவில்லை.';

  @override
  String get settings_btn_cancel => 'ரத்து';

  @override
  String get settings_btn_delete => 'நீக்கு';

  @override
  String get settings_btn_confirm => 'உறுதிப்படுத்து';

  @override
  String get settings_type_delete_title => 'இறுதி உறுதிப்படுத்தல்';

  @override
  String get settings_type_delete_prefix =>
      'உங்கள் கணக்கையும் அனைத்து தரவையும் நிரந்தரமாக நீக்க ';

  @override
  String get settings_type_delete_keyword => 'DELETE';

  @override
  String get settings_type_delete_suffix => ' எனத் தட்டச்சு செய்யவும்.';

  @override
  String get settings_type_delete_hint => 'DELETE';

  @override
  String get settings_btn_delete_forever => 'நிரந்தரமாக நீக்கு';

  @override
  String get settings_password_dialog_title =>
      'கடவுச்சொல்லை மீண்டும் உள்ளிடவும்';

  @override
  String get settings_password_dialog_msg =>
      'பாதுகாப்பிற்காக, கணக்கு நீக்கத்தை உறுதிப்படுத்த உங்கள் கடவுச்சொல்லை மீண்டும் உள்ளிடவும்.';

  @override
  String get settings_password_dialog_hint => 'கடவுச்சொல்';

  @override
  String settings_footer_version(String version) {
    return 'Buddy $version';
  }

  @override
  String get settings_footer_tagline =>
      'எளிமையான தனிப்பட்ட நிதி நிர்வாகத்திற்காக உருவாக்கப்பட்டது';

  @override
  String get settings_export_csv => 'CSV ஏற்றுமதி';

  @override
  String get settings_export_csv_subtitle =>
      'பரிவர்த்தனைகளை RFC-4180 CSV கோப்பாக ஏற்றுமதி செய்யவும்';

  @override
  String get csv_export_title => 'CSV ஏற்றுமதி';

  @override
  String get csv_export_range_all => 'எல்லாக் காலமும்';

  @override
  String get csv_export_range_this_month => 'இந்த மாதம்';

  @override
  String get csv_export_range_custom => 'தனிப்பயன் தேதி வரம்பு';

  @override
  String get csv_export_select_range => 'தேதி வரம்பைத் தேர்ந்தெடுக்கவும்';

  @override
  String get csv_export_empty =>
      'ஏற்றுமதி செய்ய எந்த பரிவர்த்தனையும் கிடைக்கவில்லை';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பரிவர்த்தனைகள் வெற்றிகரமாக ஏற்றுமதி செய்யப்பட்டன',
      one: '1 பரிவர்த்தனை வெற்றிகரமாக ஏற்றுமதி செய்யப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject => 'Buddy பரிவர்த்தனைகள் ஏற்றுமதி';

  @override
  String csv_export_share_text(int count) {
    return 'Buddy-யிலிருந்து $count பரிவர்த்தனைகள் ஏற்றுமதி செய்யப்பட்டன';
  }

  @override
  String get csv_export_saved_title => 'Downloads-இல் சேமிக்கப்பட்டது';

  @override
  String csv_export_saved_message(String fileName) {
    return 'Downloads-இல் $fileName ஆக சேமிக்கப்பட்டது';
  }

  @override
  String get common_share => 'பகிர்';

  @override
  String get settings_import_csv => 'CSV கோப்பை இறக்குமதி செய்';

  @override
  String get settings_import_csv_subtitle =>
      'CSV கோப்பிலிருந்து பரிவர்த்தனைகளை இறக்குமதி செய்யவும்';

  @override
  String get csv_import_title => 'CSV இறக்குமதி';

  @override
  String get csv_import_empty_file =>
      'தேர்ந்தெடுக்கப்பட்ட கோப்பு காலியாக உள்ளது.';

  @override
  String get csv_excel_file_unsupported =>
      'இது Excel கோப்பு. இதைத் திறந்து Save As > CSV எனச் சேமித்து, பின் அந்த CSV கோப்பை இறக்குமதி செய்யவும்.';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return 'கோப்பில் $count வரிசைகள் உள்ளன, இது பாதுகாப்பான வரம்பான $max வரிசைகளை விட அதிகம்.';
  }

  @override
  String get csv_import_format => 'வடிவம்';

  @override
  String get csv_import_encoding => 'என்கோடிங்';

  @override
  String get csv_import_delimiter => 'பிரிப்பான்';

  @override
  String get csv_import_date_format => 'தேதி வடிவம்';

  @override
  String get csv_import_format_autodetect => 'தானாகக் கண்டறிதல்';

  @override
  String get csv_import_format_buddy => 'Buddy ஏற்றுமதி';

  @override
  String get csv_import_format_other => 'மற்றொரு CSV கோப்பு';

  @override
  String get csv_import_format_generic => 'மற்றொரு CSV கோப்பு';

  @override
  String get csv_import_delimiter_comma => 'காற்புள்ளி (,)';

  @override
  String get csv_import_delimiter_semicolon => 'அரைகாற்புள்ளி (;)';

  @override
  String get csv_import_delimiter_tab => 'தாவல் (Tab)';

  @override
  String get csv_import_delimiter_pipe => 'செங்குத்துக்கோடு (|)';

  @override
  String get csv_import_date_auto => 'தானியங்கி';

  @override
  String get csv_import_date_day_first => 'DD/MM/YYYY';

  @override
  String get csv_import_date_month_first => 'MM/DD/YYYY';

  @override
  String get csv_import_encoding_utf8 => 'UTF-8';

  @override
  String get csv_import_encoding_windows1256 => 'Windows-1256 (அரபு)';

  @override
  String get csv_import_encoding_windows1252 => 'Windows-1252 (மேற்கத்திய)';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count தயார்',
      one: '1 தயார்',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நகல்கள்',
      one: '1 நகல்',
    );
    return '$_temp0';
  }

  @override
  String csv_import_errors_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பிழைகள்',
      one: '1 பிழை',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பரிமாற்றங்கள் தவிர்க்கப்பட்டன',
      one: '1 பரிமாற்றம் தவிர்க்கப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return 'தவிர்க்கப்பட்ட நகல்கள் ($count)';
  }

  @override
  String get csv_import_duplicates_toggle =>
      'இருப்பினும் நகல்களை இறக்குமதி செய்';

  @override
  String csv_import_transfers_title(int count) {
    return 'தவிர்க்கப்பட்ட பரிமாற்றங்கள் ($count)';
  }

  @override
  String get csv_import_transfers_toggle =>
      'இருப்பினும் பரிமாற்றங்களை இறக்குமதி செய்';

  @override
  String csv_import_errors_title(int count) {
    return 'பிழைகள் உள்ள வரிசைகள் ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return 'முன்னோட்டம் (மொத்த $total வரிசைகளில் முதல் $shown)';
  }

  @override
  String get csv_import_category_mapping_title => 'வகை பொருத்துதல்';

  @override
  String get csv_import_category_mapping_button => 'வகைகளைப் பொருத்து';

  @override
  String get csv_import_category_mapping_subtitle =>
      'கோப்பின் வகைகளை Buddy வகைகளுடன் இணைக்கவும்';

  @override
  String get csv_import_column_mapping_title => 'நெடுவரிசை பொருத்துதல்';

  @override
  String get csv_import_change_columns_button => 'நெடுவரிசைகளை மாற்று';

  @override
  String get csv_import_column_col_date => 'தேதி';

  @override
  String get csv_import_column_col_time => 'நேரம்';

  @override
  String get csv_import_column_col_amount => 'தொகை';

  @override
  String get csv_import_column_col_income => 'வருமானத் தொகை';

  @override
  String get csv_import_column_col_expense => 'செலவுத் தொகை';

  @override
  String get csv_import_column_col_type => 'வகை';

  @override
  String get csv_import_column_col_category => 'வகை';

  @override
  String get csv_import_column_col_note => 'குறிப்பு';

  @override
  String get csv_import_column_col_wallet =>
      'வாலட் / கணக்கு (புறக்கணிக்கப்பட்டது)';

  @override
  String get csv_import_column_col_currency => 'நாணயம் (புறக்கணிக்கப்பட்டது)';

  @override
  String get csv_import_column_col_ignore => 'புறக்கணி';

  @override
  String get csv_import_column_apply => 'நெடுவரிசைப் பொருத்தத்தைப் பயன்படுத்து';

  @override
  String get csv_import_column_required_error =>
      'தேதி மற்றும் தொகை (அல்லது தனி வருமானம்/செலவு) நெடுவரிசைகளைத் தேர்ந்தெடுக்கவும்';

  @override
  String csv_import_writes_count(int count) {
    return 'செய்ய வேண்டிய பதிவுகள்: $count';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பரிவர்த்தனைகளை இறக்குமதி செய்',
      one: '1 பரிவர்த்தனையை இறக்குமதி செய்',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_preview_mode_notice =>
      'இறக்குமதி முன்னோட்டப் பயன்முறை (நிலை B2). எந்தத் தரவும் எழுதப்படவில்லை.';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return 'இந்தக் கோப்பில் $count வாலட்கள்/கணக்குகள் உள்ளன. அனைத்துப் பரிவர்த்தனைகளும் உங்கள் ஒரே Buddy கணக்கில் இறக்குமதி செய்யப்படும்.';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return 'இந்தக் கோப்பில் $count நாணயங்கள் உள்ளன. அனைத்துப் பரிவர்த்தனைகளும் உங்கள் தற்போதைய நாணயத்தில் இறக்குமதி செய்யப்படும்.';
  }

  @override
  String csv_import_row_number(int number) {
    return 'வரிசை $number';
  }

  @override
  String get csv_import_cat_mapping_expense_section => 'செலவு வகைகள்';

  @override
  String get csv_import_cat_mapping_income_section => 'வருமான வகைகள்';

  @override
  String csv_import_cat_create_new(String name) {
    return 'புதிய \"$name\" வகையை உருவாக்கு';
  }

  @override
  String get csv_import_cat_status_exact => 'துல்லியமானது';

  @override
  String get csv_import_cat_status_alias => 'பொருந்தியது';

  @override
  String get csv_import_cat_status_unmatched => 'பொருந்தவில்லை';

  @override
  String get settings_undo_import => 'இறக்குமதியைச் செயல்தவிர்';

  @override
  String get settings_undo_import_subtitle =>
      'சமீபத்திய CSV இறக்குமதிகளை மீட்டமைத்து, இறக்குமதி செய்த பரிவர்த்தனைகளை நீக்கவும்';

  @override
  String get csv_import_progress_title =>
      'பரிவர்த்தனைகள் இறக்குமதி செய்யப்படுகின்றன';

  @override
  String csv_import_progress_status(int completed, int total) {
    return '$total பரிவர்த்தனைகளில் $completed இறக்குமதி செய்யப்படுகின்றன...';
  }

  @override
  String get csv_import_progress_offline =>
      'இந்தச் சாதனத்தில் சேமிக்கப்பட்டது, ஆன்லைனில் வந்ததும் ஒத்திசைக்கப்படும்';

  @override
  String get csv_import_cancel_button => 'ரத்து';

  @override
  String get csv_import_cancel_confirm_title => 'இறக்குமதியை ரத்துசெய்யவா?';

  @override
  String get csv_import_cancel_confirm_message =>
      'இறக்குமதியை நிறுத்த விரும்புகிறீர்களா? ஏற்கனவே சேமிக்கப்பட்ட எந்தப் பரிவர்த்தனைகளும் உங்கள் கணக்கில் இருக்கும், அவற்றை செயல்தவிர்க்கலாம்.';

  @override
  String get csv_import_cancel_confirm_yes => 'இறக்குமதியை ரத்துசெய்';

  @override
  String get csv_import_cancel_confirm_no => 'இறக்குமதியைத் தொடர்';

  @override
  String get csv_import_success_title => 'இறக்குமதி முடிந்தது';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பரிவர்த்தனைகள்',
      one: '1 பரிவர்த்தனை',
    );
    return '$_temp0 வெற்றிகரமாக இறக்குமதி செய்யப்பட்டன';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பரிவர்த்தனைகள்',
      one: '1 பரிவர்த்தனை',
    );
    return '$_temp0 உள் சேமிப்பில் சேமிக்கப்பட்டது. ஆன்லைனில் வரும்போது ஒத்திசைக்கப்படும்.';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'இறக்குமதி ரத்து செய்யப்பட்டது. $count பரிவர்த்தனைகள் சேமிக்கப்பட்டன.',
      one: 'இறக்குமதி ரத்து செய்யப்பட்டது. 1 பரிவர்த்தனை சேமிக்கப்பட்டது.',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_undo_action => 'செயல்தவிர்';

  @override
  String get csv_import_undo_title => 'இறக்குமதியைச் செயல்தவிர்';

  @override
  String get csv_import_undo_confirm_title =>
      'இறக்குமதி செய்த பரிவர்த்தனைகளை நீக்கவா?';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return '$date அன்று இறக்குமதி செய்த $count பரிவர்த்தனைகளை நீக்க விரும்புகிறீர்களா? அவற்றில் செய்யப்பட்ட மாற்றங்களும் நிரந்தரமாக நீக்கப்படும்.';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return 'இந்த இறக்குமதியின் போது உருவாக்கப்பட்ட பயன்படுத்தப்படாத வகைகளையும் நீக்கவும் ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பரிவர்த்தனைகள்',
      one: '1 பரிவர்த்தனை',
    );
    return 'இறக்குமதி செய்யப்பட்ட $_temp0 வெற்றிகரமாக நீக்கப்பட்டன';
  }

  @override
  String get csv_import_undo_already_undone =>
      'இந்த இறக்குமதித் தொகுதி ஏற்கனவே செயல்தவிர்க்கப்பட்டுவிட்டது';

  @override
  String get csv_import_no_batches_to_undo =>
      'செயல்தவிர்க்க சமீபத்திய இறக்குமதிகள் எதுவும் இல்லை';

  @override
  String get csv_import_select_batch_to_undo =>
      'செயல்தவிர்க்க வேண்டிய இறக்குமதியைத் தேர்ந்தெடுக்கவும்';

  @override
  String get csv_import_quota_warning =>
      'பெரிய அளவிலான இறக்குமதிகள் கணிசமான தினசரி Firebase ஒதுக்கீட்டைப் பயன்படுத்தக்கூடும்';

  @override
  String get common_skip => 'தவிர்';

  @override
  String get common_continue => 'தொடரவும்';

  @override
  String get common_now => 'இப்போது';

  @override
  String get common_just_now => 'சற்று முன்';

  @override
  String get common_not_now => 'இப்போது வேண்டாம்';

  @override
  String get auth_already_have_account => 'ஏற்கனவே கணக்கு உள்ளதா? ';

  @override
  String get auth_sign_in => 'உள்நுழைக';

  @override
  String get onboarding_step0_headline => 'உங்கள் மொழியைத் தேர்ந்தெடுக்கவும்';

  @override
  String get onboarding_step0_body =>
      'இதை நீங்கள் எப்போது வேண்டுமானாலும் அமைப்புகளில் மாற்றிக்கொள்ளலாம்.';

  @override
  String get onboarding_step1_headline =>
      'நீங்கள் எங்கு வசிக்கிறீர்கள்?\nஉங்கள் நாணயத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get onboarding_step1_body =>
      'தானியங்கி கண்காணிப்பு மற்றும் பணக் குறியீடுகள் உங்கள் நாட்டிற்கு ஏற்றவாறு பிரத்யேகமாக அமைக்கப்படும்.';

  @override
  String get onboarding_step2_headline => 'உங்கள் செலவுகள்\nதானாகவே பதிவாகும்.';

  @override
  String get onboarding_step2_body =>
      'வழக்கம்போல் எந்த வங்கி அல்லது வாலட் மூலமும் பணம் செலுத்துங்கள். Buddy கட்டண அறிவிப்பைக் கண்டறிந்து உங்களுக்காகப் பதிவுசெய்கிறது.';

  @override
  String get onboarding_step3_headline =>
      'உங்கள் OTP-களை நாங்கள்\nஒருபோதும் படிப்பதில்லை.';

  @override
  String get onboarding_step3_body =>
      'அறிவிப்புகள் உங்கள் தொலைபேசியிலேயே வடிகட்டப்படுகின்றன. வங்கி OTP-களும் தனிப்பட்ட உரையாடல்களும் முற்றிலும் புறக்கணிக்கப்படுகின்றன.';

  @override
  String onboarding_step4_headline(String symbol) {
    return 'அனைத்து பிரீமியம் வசதிகளும்.\nஎன்றென்றும் ${symbol}0 மட்டுமே.';
  }

  @override
  String get onboarding_step4_body =>
      'ஹீட்மேப்கள், வகை பகுப்பாய்வுகள் மற்றும் நண்பர்கள் கடன் கண்காணிப்பு ஆகியவை முதல் நாளிலிருந்தே திறக்கப்பட்டுள்ளன.';

  @override
  String get onboarding_step4_cta => 'இலவசமாகக் கண்காணிக்கத் தொடங்குங்கள்';

  @override
  String get onboarding_footer_free_forever =>
      'என்றென்றும் இலவசம். விளம்பரங்கள் இல்லை. இயல்பாகவே முழுத் தனியுரிமை.';

  @override
  String get onboarding_permission_title => 'அறிவிப்பு அணுகலை அனுமதிக்கவும்';

  @override
  String get onboarding_permission_body =>
      'செலவுகளை உங்களுக்காகப் பதிவுசெய்ய, உங்கள் தொலைபேசியில் உள்ள வங்கி மற்றும் UPI கட்டண அறிவிப்புகளை Buddy படிக்கிறது. OTP-களும் தனிப்பட்ட உரையாடல்களும் புறக்கணிக்கப்படுகின்றன, இதை நீங்கள் எப்போது வேண்டுமானாலும் அமைப்புகளில் முடக்கலாம்.';

  @override
  String get onboarding_permission_allow => 'அனுமதித்துத் தொடரவும்';

  @override
  String get onboarding_stage_bank_alert => 'வங்கி அறிவிப்பு';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return '$channel வழியாக $merchant-க்கு $amount செலுத்தப்பட்டது';
  }

  @override
  String get onboarding_categorized_and_logged =>
      'வகைப்படுத்தப்பட்டு பதிவுசெய்யப்பட்டது';

  @override
  String get onboarding_reading_alert => 'அறிவிப்பைப் படிக்கிறது…';

  @override
  String get onboarding_filter_active_title =>
      'சாதனத்திற்குள்ளேயே வடிகட்டுதல் இயக்கத்தில் உள்ளது';

  @override
  String get onboarding_filter_active_subtitle =>
      'கட்டண அறிவிப்புகள் மட்டுமே பயன்படுத்தப்படுகின்றன. வேறு எதுவும் இல்லை.';

  @override
  String get onboarding_sample_otp_title => 'உங்கள் உள்நுழைவு OTP எண் 482910';

  @override
  String get onboarding_sample_otp_sub => 'OTP மற்றும் கடவுச்சொல் SMS';

  @override
  String get onboarding_badge_ignored => 'புறக்கணிக்கப்பட்டது';

  @override
  String get onboarding_sample_chat_title =>
      'வணக்கம், நாம் மதிய உணவிற்குச் சந்திக்கலாமா?';

  @override
  String get onboarding_sample_chat_sub => 'தனிப்பட்ட உரையாடல்';

  @override
  String get onboarding_sample_bank_sub =>
      'சரிபார்க்கப்பட்ட வங்கி பரிவர்த்தனை அறிவிப்பு';

  @override
  String get onboarding_badge_logged => 'பதிவுசெய்யப்பட்டது';

  @override
  String get onboarding_tab_heatmaps => 'ஹீட்மேப்கள்';

  @override
  String get onboarding_tab_borrow_lend => 'கடன் கொடுத்தல் & வாங்குதல்';

  @override
  String get onboarding_tab_categories => 'வகைகள்';

  @override
  String onboarding_heatmap_title(String month) {
    return '$month செலவு ஹீட்மேப்';
  }

  @override
  String get onboarding_heatmap_daily_avg => 'தினசரி சராசரி';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return 'உச்சம் ($monthShort 5)';
  }

  @override
  String get onboarding_debt_tracker_title =>
      'கடன் கொடுத்தல் & வாங்குதல் டிராக்கர்';

  @override
  String get onboarding_sample_debt_sub =>
      'கொடுத்த கடன் • இரவு உணவு பில் பகிர்வு';

  @override
  String get onboarding_sample_debt_due => '3 நாட்களில் செலுத்த வேண்டும்';

  @override
  String get onboarding_sample_debt_settle => '1-தட்டலில் தீர்க்கவும்';

  @override
  String get onboarding_top_categories_title => 'அதிக செலவு செய்த வகைகள்';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return 'மொத்தம் $symbol$amount';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return 'மொத்தத்தில் $pct% • $count பரிவர்த்தனைகள்';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return '${symbol}0 / என்றென்றும்';
  }

  @override
  String get onboarding_no_subscriptions =>
      'சந்தாக்கள் இல்லை. விளம்பரங்கள் இல்லை.';

  @override
  String get onboarding_pro_unlocked =>
      'முதல் நாளிலிருந்தே அனைத்து பிரீமியம் வசதிகளும் திறக்கப்பட்டுள்ளன.';

  @override
  String get onboarding_country_title =>
      'நீங்கள் எங்கு வசிக்கிறீர்கள்?\nஉங்கள் நாணயத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get onboarding_country_search_hint =>
      '195+ நாடுகள் அல்லது நாணயங்களைத் தேடுங்கள்...';

  @override
  String get onboarding_country_no_match =>
      'பொருந்தும் நாடு எதுவும் கிடைக்கவில்லை';

  @override
  String get onboarding_country_no_match_hint =>
      'மேலே உள்ளவற்றில் \"மற்றவை\" என்பதைத் தட்டவும் அல்லது எழுத்துப் பிழையைச் சரிபார்க்கவும்';

  @override
  String onboarding_country_private_badge(String symbol) {
    return '100% தனியுரிமை • வங்கி உள்நுழைவு தேவையில்லை • என்றென்றும் ${symbol}0';
  }

  @override
  String get onboarding_pride_title_in =>
      'பெருமையுடன் இந்தியாவிற்காக உருவாக்கப்பட்டது 🇮🇳';

  @override
  String get onboarding_pride_title_ae => 'யுஏஇ-க்காக உகந்ததாக்கப்பட்டது 🇦🇪';

  @override
  String get onboarding_pride_title_us =>
      'அமெரிக்காவிற்காக உருவாக்கப்பட்டது 🇺🇸';

  @override
  String get onboarding_pride_title_gb =>
      'யுனைடெட் கிங்டமிற்காக உருவாக்கப்பட்டது 🇬🇧';

  @override
  String get onboarding_pride_title_sa =>
      'பெருமையுடன் சவுதி அரேபியாவிற்காக உருவாக்கப்பட்டது 🇸🇦';

  @override
  String get onboarding_pride_title_ca => 'கனடாவிற்காக உருவாக்கப்பட்டது 🇨🇦';

  @override
  String get onboarding_pride_title_au =>
      'ஆஸ்திரேலியாவிற்காக உகந்ததாக்கப்பட்டது 🇦🇺';

  @override
  String get onboarding_pride_title_sg =>
      'சிங்கப்பூருக்காக உருவாக்கப்பட்டது 🇸🇬';

  @override
  String get onboarding_pride_title_pk =>
      'பாகிஸ்தானுக்காக உருவாக்கப்பட்டது 🇵🇰';

  @override
  String get onboarding_pride_title_bd =>
      'வங்காளதேசத்திற்காக உருவாக்கப்பட்டது 🇧🇩';

  @override
  String get onboarding_pride_title_ng =>
      'நைஜீரியாவிற்காக உருவாக்கப்பட்டது 🇳🇬';

  @override
  String get onboarding_pride_title_ke => 'கென்யாவிற்காக உருவாக்கப்பட்டது 🇰🇪';

  @override
  String get onboarding_pride_title_de =>
      'ஜெர்மனிக்காக உகந்ததாக்கப்பட்டது 🇩🇪';

  @override
  String get onboarding_pride_title_fr =>
      'பிரான்ஸிற்காக உகந்ததாக்கப்பட்டது 🇫🇷';

  @override
  String get onboarding_pride_title_jp => 'ஜப்பானுக்காக உருவாக்கப்பட்டது 🇯🇵';

  @override
  String get onboarding_pride_title_br => 'பிரேசிலுக்காக உருவாக்கப்பட்டது 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return '$name $flag-க்காக உருவாக்கப்பட்டது';
  }

  @override
  String get onboarding_pride_sub_in =>
      'UPI மற்றும் 40+ இந்திய வங்கிகளை ₹ (INR) மதிப்பில் தானாகக் கண்டறியும்';

  @override
  String get onboarding_pride_sub_ae =>
      'ENBD, ADCB, FAB & கார்டுகளை AED மதிப்பில் தானாகக் கண்டறியும்';

  @override
  String get onboarding_pride_sub_us =>
      'Chase, BoA, Amex & Apple Pay-ஐ \$ மதிப்பில் தானாகக் கண்டறியும்';

  @override
  String get onboarding_pride_sub_gb =>
      'Monzo, Barclays, Revolut & கார்டுகளை £ மதிப்பில் தானாகக் கண்டறியும்';

  @override
  String get onboarding_pride_sub_sa =>
      'Al Rajhi, SNB, Riyad & mada-வை SAR மதிப்பில் தானாகக் கண்டறியும்';

  @override
  String get onboarding_pride_sub_ca =>
      'RBC, TD, Scotiabank & Interac-ஐ CA\$ மதிப்பில் தானாகக் கண்டறியும்';

  @override
  String get onboarding_pride_sub_au =>
      'CommBank, ANZ, NAB & கார்டுகளை A\$ மதிப்பில் தானாகக் கண்டறியும்';

  @override
  String get onboarding_pride_sub_sg =>
      'DBS, OCBC, UOB & PayNow-வை S\$ மதிப்பில் தானாகக் கண்டறியும்';

  @override
  String get onboarding_pride_sub_pk =>
      'HBL, Meezan, Raast & JazzCash-ஐ Rs மதிப்பில் தானாகக் கண்டறியும்';

  @override
  String get onboarding_pride_sub_bd =>
      'bKash, Nagad & உள்ளூர் வங்கிகளை ৳ மதிப்பில் தானாகக் கண்டறியும்';

  @override
  String get onboarding_pride_sub_ng =>
      'GTBank, Access, Zenith & பரிமாற்றங்களை ₦ மதிப்பில் தானாகக் கண்டறியும்';

  @override
  String get onboarding_pride_sub_ke =>
      'M-PESA & கென்ய வங்கி விழிப்பூட்டல்களை KSh மதிப்பில் தானாகக் கண்டறியும்';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return '$symbol ($code) மதிப்பில் சாதனத்திற்குள்ளேயே 100% பாதுகாப்பான தனியுரிமைக் கண்காணிப்பு';
  }

  @override
  String get category_food_and_dining => 'உணவு & உணவகம்';

  @override
  String get category_groceries => 'மளிகைப் பொருட்கள்';

  @override
  String get category_transport => 'போக்குவரத்து';

  @override
  String get category_fuel => 'எரிபொருள்';

  @override
  String get category_gym_and_fitness => 'ஜிம் & உடற்பயிற்சி';

  @override
  String get category_medical => 'மருத்துவம்';

  @override
  String get category_education => 'கல்வி';

  @override
  String get category_rent => 'வாடகை';

  @override
  String get category_bills_and_utilities => 'பில்கள் & பயன்பாடுகள்';

  @override
  String get category_recharge => 'ரீசார்ஜ்';

  @override
  String get category_coffee => 'காபி';

  @override
  String get category_travel => 'பயணம்';

  @override
  String get category_party => 'பார்ட்டி';

  @override
  String get category_gifts_and_charity => 'பரிசுகள் & தொண்டு';

  @override
  String get category_subscriptions => 'சந்தாக்கள்';

  @override
  String get category_local_food => 'உள்ளூர் உணவு';

  @override
  String get category_wifi => 'WiFi';

  @override
  String get category_lending => 'கடன் கொடுத்தல்';

  @override
  String get category_salary => 'சம்பளம்';

  @override
  String get category_freelance => 'ஃப்ரீலான்ஸ்';

  @override
  String get category_business => 'தொழில்';

  @override
  String get category_investment => 'முதலீடு';

  @override
  String get category_interest => 'வட்டி';

  @override
  String get category_refund => 'ரீஃபண்ட்';

  @override
  String get category_gift => 'பரிசு';

  @override
  String get category_cashback => 'கேஷ்பேக்';

  @override
  String get category_rental_income => 'வாடகை வருமானம்';

  @override
  String get category_borrowing => 'கடன் வாங்குதல்';

  @override
  String get category_other => 'மற்றவை';

  @override
  String get type_income => 'வருமானம்';

  @override
  String get type_expense => 'செலவு';

  @override
  String onboarding_step_indicator(int current, int total) {
    return 'படி $current / $total';
  }

  @override
  String get auth_sign_in_button => 'உள்நுழைக';

  @override
  String get auth_create_account => 'கணக்கை உருவாக்கு';

  @override
  String get auth_no_internet =>
      'இணைய இணைப்பு இல்லை. உங்கள் நெட்வொர்க்கைச் சரிபார்க்கவும்.';

  @override
  String get auth_login_success => 'வெற்றிகரமாக உள்நுழைந்துவிட்டீர்கள்!';

  @override
  String get auth_google_success =>
      'Google மூலம் வெற்றிகரமாக உள்நுழைந்துவிட்டீர்கள்!';

  @override
  String get auth_sign_in_cancelled => 'உள்நுழைவு ரத்து செய்யப்பட்டது';

  @override
  String get auth_guest_success => 'விருந்தினராகத் தொடர்கிறது';

  @override
  String get auth_enter_email_first =>
      'முதலில் மேலே உள்ள பெட்டியில் உங்கள் மின்னஞ்சல் முகவரியை உள்ளிடவும்';

  @override
  String get auth_password_reset_sent =>
      'கடவுச்சொல் மீட்டமைப்பு இணைப்பு அனுப்பப்பட்டது! உங்கள் மின்னஞ்சலைச் சரிபார்க்கவும்.';

  @override
  String get auth_welcome_back => 'மீண்டும் வருக';

  @override
  String get auth_sign_in_subtitle => 'உங்கள் Buddy கணக்கில் உள்நுழையவும்';

  @override
  String get auth_label_email_address => 'மின்னஞ்சல் முகவரி';

  @override
  String get auth_hint_email => 'உங்கள் மின்னஞ்சலை உள்ளிடவும்';

  @override
  String get auth_error_enter_email => 'உங்கள் மின்னஞ்சலை உள்ளிடவும்';

  @override
  String get auth_error_valid_email => 'சரியான மின்னஞ்சல் முகவரியை உள்ளிடவும்';

  @override
  String get auth_label_password => 'கடவுச்சொல்';

  @override
  String get auth_hint_password => 'உங்கள் கடவுச்சொல்லை உள்ளிடவும்';

  @override
  String get auth_error_enter_password => 'உங்கள் கடவுச்சொல்லை உள்ளிடவும்';

  @override
  String get auth_error_password_min_length =>
      'கடவுச்சொல் குறைந்தது 6 எழுத்துகள் இருக்க வேண்டும்';

  @override
  String get auth_forgot_password => 'கடவுச்சொல்லை மறந்துவிட்டீர்களா?';

  @override
  String get auth_signing_in => 'உள்நுழைகிறது...';

  @override
  String get auth_or_continue_with => 'அல்லது இவற்றுடன் தொடரவும்';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => 'விருந்தினர்';

  @override
  String get auth_dont_have_account => 'கணக்கு இல்லையா? ';

  @override
  String get auth_signup_success => 'கணக்கு வெற்றிகரமாக உருவாக்கப்பட்டது!';

  @override
  String get auth_signup_subtitle =>
      'உங்கள் பணத்தை எளிதாகக் கண்காணிக்கத் தொடங்குங்கள்';

  @override
  String get auth_label_full_name => 'முழுப் பெயர்';

  @override
  String get auth_hint_full_name => 'உங்கள் முழுப் பெயரை உள்ளிடவும்';

  @override
  String get auth_error_enter_name => 'உங்கள் பெயரை உள்ளிடவும்';

  @override
  String get auth_error_name_min_length =>
      'பெயர் குறைந்தது 2 எழுத்துகள் இருக்க வேண்டும்';

  @override
  String get auth_hint_email_example => 'name@example.com';

  @override
  String get auth_hint_password_min => 'குறைந்தது 6 எழுத்துகள்';

  @override
  String get auth_error_enter_password_signup =>
      'தயவுசெய்து கடவுச்சொல்லை உள்ளிடவும்';

  @override
  String get auth_label_confirm_password => 'கடவுச்சொல்லை உறுதிப்படுத்தவும்';

  @override
  String get auth_hint_confirm_password =>
      'உங்கள் கடவுச்சொல்லை மீண்டும் உள்ளிடவும்';

  @override
  String get auth_error_confirm_password =>
      'தயவுசெய்து உங்கள் கடவுச்சொல்லை உறுதிப்படுத்தவும்';

  @override
  String get auth_error_passwords_do_not_match => 'கடவுச்சொற்கள் பொருந்தவில்லை';

  @override
  String get auth_creating_account => 'கணக்கு உருவாக்கப்படுகிறது...';

  @override
  String get common_or => 'அல்லது';

  @override
  String get auth_continue_with_google => 'Google மூலம் தொடரவும்';

  @override
  String get auth_already_have_account_prompt => 'ஏற்கனவே கணக்கு உள்ளதா? ';

  @override
  String get auth_explore_as_guest => 'உள்நுழையாமல் விருந்தினராகப் பார்க்கவும்';

  @override
  String get auth_password_weak =>
      'பலவீனமானது (8+ எழுத்துகள் & எண்களைப் பயன்படுத்தவும்)';

  @override
  String get auth_password_good => 'நல்ல கடவுச்சொல்';

  @override
  String get auth_password_strong => 'வலுவான கடவுச்சொல்';

  @override
  String get auth_password_min_chars => 'குறைந்தது 6 எழுத்துகள்';

  @override
  String get auth_trust_encryption =>
      '256-பிட் AES குறியாக்கம் • ஆஃப்லைன் முன்னுரிமை • தனியுரிமை';

  @override
  String get auth_trust_consent =>
      'உங்கள் நிதித் தரவு உங்கள் அனுமதியின்றி சாதனத்தை விட்டு வெளியேறாது.';

  @override
  String get date_today => 'இன்று';

  @override
  String get date_yesterday => 'நேற்று';

  @override
  String get home_greeting_morning => 'காலை வணக்கம்,';

  @override
  String get home_greeting_afternoon => 'மதிய வணக்கம்,';

  @override
  String get home_greeting_evening => 'மாலை வணக்கம்,';

  @override
  String get home_balance_label => 'இருப்பு';

  @override
  String get home_monthly_income_label => 'மாதாந்திர வருமானம்';

  @override
  String get home_monthly_expenses_label => 'மாதாந்திர செலவுகள்';

  @override
  String get home_tab_balance => 'இருப்பு';

  @override
  String get home_tab_income => 'வருமானம்';

  @override
  String get home_tab_expense => 'செலவு';

  @override
  String get home_badge_net_available => 'நிகரக் கையிருப்பு';

  @override
  String get home_badge_deficit => 'இந்த மாதப் பற்றாக்குறை';

  @override
  String get home_badge_received => 'இந்த மாதம் பெறப்பட்டவை';

  @override
  String get home_badge_spent => 'இந்த மாதம் செலவழித்தவை';

  @override
  String get home_badge_debts_excluded => 'கடன்கள் சேர்க்கப்படவில்லை';

  @override
  String get home_header_recent_income => 'சமீபத்திய வருமானம்';

  @override
  String get home_header_recent_expenses => 'சமீபத்திய செலவுகள்';

  @override
  String get home_header_recent_transactions => 'சமீபத்திய பரிவர்த்தனைகள்';

  @override
  String get home_header_history => 'வரலாறு';

  @override
  String get home_empty_income_title => 'வருமானப் பரிவர்த்தனைகள் இல்லை';

  @override
  String get home_empty_expenses_title => 'செலவுப் பரிவர்த்தனைகள் இல்லை';

  @override
  String get home_empty_transactions_title =>
      'இன்னும் பரிவர்த்தனைகள் எதுவும் இல்லை';

  @override
  String get home_empty_income_sub =>
      'வருமானப் பரிவர்த்தனையைச் சேர்க்க தட்டவும்';

  @override
  String get home_empty_expenses_sub =>
      'செலவுப் பரிவர்த்தனையைச் சேர்க்க தட்டவும்';

  @override
  String get home_empty_transactions_sub =>
      'உங்கள் முதல் பரிவர்த்தனையைச் சேர்க்க தட்டவும்';

  @override
  String get home_cta_view_all_income =>
      'வரலாற்றில் அனைத்து வருமானத்தையும் காண்க';

  @override
  String get home_cta_view_all_expenses =>
      'வரலாற்றில் அனைத்து செலவுகளையும் காண்க';

  @override
  String get home_cta_view_all_transactions =>
      'வரலாற்றில் அனைத்து பரிவர்த்தனைகளையும் காண்க';

  @override
  String get home_prompt_active_snackbar =>
      'தானியங்கி கண்காணிப்பு இயக்கத்தில் உள்ளது! வங்கி & UPI SMS தானாகப் பதிவாகும்.';

  @override
  String get home_prompt_title => 'தானியங்கி கண்காணிப்பை இயக்கவா?';

  @override
  String get home_prompt_desc =>
      'வங்கி மற்றும் UPI அறிவிப்புகளைப் பாதுகாப்பாகப் படிப்பதன் மூலம் Buddy உங்கள் செலவுகளைத் தானாகக் கண்காணிக்கும், எனவே நீங்கள் அவற்றை கைமுறையாகப் பதிவு செய்ய வேண்டியதில்லை.';

  @override
  String get home_prompt_f1_title => 'உடனடி மற்றும் சிரமமற்றது';

  @override
  String get home_prompt_f1_desc =>
      'GPay, PhonePe, Paytm மற்றும் SMS ஆகியவற்றிலிருந்து செலவுகளைத் தானாகப் பதிவுசெய்கிறது';

  @override
  String get home_prompt_f2_title =>
      '100% தனியுரிமை மற்றும் சாதனத்திற்குள்ளேயே';

  @override
  String get home_prompt_f2_desc =>
      'அறிவிப்புகள் உள்ளூரிலேயே படிக்கப்படுகின்றன. எந்த SMS தரவும் உங்கள் சாதனத்தை விட்டு வெளியேறாது';

  @override
  String get home_prompt_f3_title => 'எப்போது வேண்டுமானாலும் முழு கட்டுப்பாடு';

  @override
  String get home_prompt_f3_desc =>
      'அமைப்புகளில் எப்போது வேண்டுமானாலும் இடைநிறுத்தலாம் அல்லது முடக்கலாம்';

  @override
  String get home_prompt_enable_snackbar =>
      'தானியங்கி கண்காணிப்பைத் தொடங்க அறிவிப்பு அணுகல் அமைப்புகளில் \"Buddy\"-ஐ இயக்கவும்!';

  @override
  String get home_prompt_btn_turn_on => 'தானியங்கி கண்காணிப்பை இயக்கு';

  @override
  String get home_prompt_btn_maybe_later => 'பிறகு செய்யலாம்';

  @override
  String get txn_edit_title => 'பரிவர்த்தனையைத் திருத்து';

  @override
  String get txn_new_title => 'புதிய பரிவர்த்தனை';

  @override
  String get txn_record_expense_subtitle =>
      'நீங்கள் செய்த செலவைப் பதிவுசெய்யவும்';

  @override
  String get txn_record_income_subtitle =>
      'நீங்கள் பெற்ற வருமானத்தைப் பதிவுசெய்யவும்';

  @override
  String get txn_amount_label => 'தொகை';

  @override
  String get txn_category_label => 'வகை';

  @override
  String get txn_note_optional_label => 'குறிப்பு (விருப்பத்தேர்வு)';

  @override
  String get txn_date_label => 'தேதி';

  @override
  String get txn_note_hint =>
      'எ.கா., நண்பர்களுடன் மதிய உணவு, மளிகைப் பொருட்கள்...';

  @override
  String txn_view_all_categories(int count) {
    return 'அனைத்தையும் காண்க ($count)';
  }

  @override
  String txn_more_count(int count) {
    return 'மேலும் ($count)';
  }

  @override
  String get txn_category_selected => 'தேர்ந்தெடுக்கப்பட்டது';

  @override
  String get txn_more_categories => 'கூடுதல் வகைகள்';

  @override
  String txn_more_options_count(int count) {
    return '+$count கூடுதல் தேர்வுகள்';
  }

  @override
  String get txn_view_all_category_options => 'அனைத்து வகை தேர்வுகளையும் காண்க';

  @override
  String get txn_expense_categories_title => 'செலவு வகைகள்';

  @override
  String get txn_income_categories_title => 'வருமான வகைகள்';

  @override
  String txn_categories_available(int count) {
    return '$count வகைகள் உள்ளன';
  }

  @override
  String get txn_search_categories_hint => 'வகைகளைத் தேடுங்கள்...';

  @override
  String get txn_no_categories_found => 'வகைகள் எதுவும் கிடைக்கவில்லை';

  @override
  String get txn_delete_category_title => 'வகையை நீக்கவா?';

  @override
  String txn_delete_category_confirm(String name) {
    return '\"$name\" வகையை நிச்சயமாக நீக்க விரும்புகிறீர்களா?\n\nஇந்த வகையைக் கொண்ட தற்போதைய பரிவர்த்தனைகள் அப்படியே இருக்கும், ஆனால் இந்த வகை உங்கள் பட்டியலிலிருந்து நீக்கப்படும்.';
  }

  @override
  String txn_category_deleted(String name) {
    return '\"$name\" வகை நீக்கப்பட்டது';
  }

  @override
  String txn_delete_category_error(String error) {
    return 'வகையை நீக்குவதில் தோல்வி: $error';
  }

  @override
  String get txn_update_expense => 'செலவைப் புதுப்பி';

  @override
  String get txn_update_income => 'வருமானத்தைப் புதுப்பி';

  @override
  String get txn_save_expense => 'செலவைச் சேமி';

  @override
  String get txn_save_income => 'வருமானத்தைச் சேமி';

  @override
  String get txn_error_enter_amount => 'தயவுசெய்து ஒரு தொகையை உள்ளிடவும்';

  @override
  String get txn_error_valid_amount => 'தயவுசெய்து சரியான தொகையை உள்ளிடவும்';

  @override
  String get txn_error_select_category =>
      'தயவுசெய்து ஒரு வகையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get txn_updated_online => 'பரிவர்த்தனை புதுப்பிக்கப்பட்டது!';

  @override
  String get txn_updated_offline =>
      'பரிவர்த்தனை சாதனத்தில் புதுப்பிக்கப்பட்டது! (ஆன்லைனில் வரும்போது ஒத்திசைக்கப்படும்)';

  @override
  String get txn_saved_online => 'பரிவர்த்தனை சேமிக்கப்பட்டது!';

  @override
  String get txn_saved_offline =>
      'பரிவர்த்தனை சாதனத்தில் சேமிக்கப்பட்டது! (ஆன்லைனில் வரும்போது ஒத்திசைக்கப்படும்)';

  @override
  String get txn_save_failed => 'சேமிப்பதில் தோல்வி. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get cat_create_title => 'வகையை உருவாக்கு';

  @override
  String get cat_add_custom_expense => 'தனிப்பயன் செலவு வகையைச் சேர்க்கவும்';

  @override
  String get cat_add_custom_income => 'தனிப்பயன் வருமான வகையைச் சேர்க்கவும்';

  @override
  String get cat_preview_default => 'வகை முன்னோட்டம்';

  @override
  String get cat_expense_custom_subtitle => 'செலவு • தனிப்பயன் வகை';

  @override
  String get cat_income_custom_subtitle => 'வருமானம் • தனிப்பயன் வகை';

  @override
  String get cat_preview_badge => 'முன்னோட்டம்';

  @override
  String get cat_name_label => 'வகையின் பெயர்';

  @override
  String get cat_name_hint => 'எ.கா., ஸ்டார்பக்ஸ், புத்தகங்கள், ஜிம்';

  @override
  String get cat_color_label => 'வகையின் வண்ணம்';

  @override
  String get cat_choose_icon_label => 'ஐகானைத் தேர்ந்தெடுக்கவும்';

  @override
  String get cat_save_button => 'வகையைச் சேமி';

  @override
  String cat_added_success(String name) {
    return '\"$name\" வகை சேர்க்கப்பட்டது';
  }

  @override
  String get detail_appbar_title => 'பரிவர்த்தனை விவரங்கள்';

  @override
  String get detail_subtitle_income =>
      'வருமானம் • Buddy-இல் பதிவுசெய்யப்பட்டது';

  @override
  String get detail_subtitle_expense => 'செலவு • Buddy-இல் பதிவுசெய்யப்பட்டது';

  @override
  String get detail_badge_auto => 'தானியங்கி';

  @override
  String get detail_total_income_received => 'பெறப்பட்ட மொத்த வருமானம்';

  @override
  String get detail_total_amount_spent => 'செலவழித்த மொத்த தொகை';

  @override
  String get detail_recorded_in_buddy => 'Buddy-இல் பதிவுசெய்யப்பட்டது';

  @override
  String get detail_meta_time_label => 'நேரம்';

  @override
  String get detail_meta_time_subvalue => 'பதிவு செய்யப்பட்ட நேரம்';

  @override
  String get detail_meta_category_subvalue => 'வகைப்பாடு';

  @override
  String get detail_meta_id_label => 'பரிவர்த்தனை ஐடி';

  @override
  String get detail_meta_id_subvalue => 'சிஸ்டம் குறிப்பு';

  @override
  String get detail_entry_source_header => 'பதிவு மூலம்';

  @override
  String get detail_source_manual_name => 'கைமுறைப் பதிவு';

  @override
  String get detail_source_manual_sub => 'Buddy-இல் கைமுறையாக உருவாக்கப்பட்டது';

  @override
  String get detail_source_manual_badge => 'கைமுறை';

  @override
  String get detail_source_bank_sms => 'வங்கி SMS';

  @override
  String get detail_source_smart_auto => 'ஸ்மார்ட் தானியங்கி கண்டறிதல்';

  @override
  String get detail_source_auto_payment => 'தானாகக் கண்டறியப்பட்ட கட்டணம்';

  @override
  String get detail_source_auto_bank_alert =>
      'தானாகக் கண்டறியப்பட்ட வங்கி அறிவிப்பு';

  @override
  String get detail_source_smart_sms => 'ஸ்மார்ட் SMS கண்டறிதல்';

  @override
  String get detail_source_auto_sms => 'SMS மூலம் தானாகக் கண்டறியப்பட்டது';

  @override
  String get detail_source_auto_generic => 'தானாகக் கண்டறியப்பட்டது';

  @override
  String get detail_source_auto_app => 'தானாகக் கண்டறியப்பட்ட பயன்பாடு';

  @override
  String get detail_source_auto_card => 'தானாகக் கண்டறியப்பட்ட கார்டு/கட்டணம்';

  @override
  String get detail_notes_and_remarks => 'குறிப்புகள் & விளக்கங்கள்';

  @override
  String get detail_open_receipt => 'ரசீதைத் திற';

  @override
  String get detail_sheet_title => 'ரசீது & ஏற்றுமதி';

  @override
  String get detail_sheet_subtitle => 'டிஜிட்டல் PDF அறிக்கை தயார்';

  @override
  String get detail_action_open_title => 'ஆவணத்தைத் திற';

  @override
  String get detail_action_open_sub =>
      'உங்கள் சாதனத்தில் தெளிவான ரசீதைக் காண்க';

  @override
  String get detail_action_share_title => 'PDF ரசீதைப் பகிர்';

  @override
  String get detail_action_share_sub =>
      'WhatsApp, Mail, Telegram அல்லது AirDrop மூலம் அனுப்புக';

  @override
  String get detail_action_print_title => 'ரசீதை அச்சிடுக';

  @override
  String get detail_action_print_sub =>
      'இணைக்கப்பட்ட வயர்லெஸ் பிரிண்டருக்கு அனுப்புக';

  @override
  String get detail_delete_title => 'பரிவர்த்தனையை நீக்கவா?';

  @override
  String get detail_delete_confirm =>
      'இந்தப் பரிவர்த்தனையை நிச்சயமாக நீக்க விரும்புகிறீர்களா? இந்தச் செயலை மீட்டமைக்க முடியாது.';

  @override
  String detail_pdf_error(String error) {
    return 'PDF உருவாக்குவதில் பிழை: $error';
  }

  @override
  String get filtered_title_all => 'அனைத்துப் பரிவர்த்தனைகளும்';

  @override
  String get filtered_title_income => 'வருமானப் பரிவர்த்தனைகள்';

  @override
  String get filtered_title_expense => 'செலவுப் பரிவர்த்தனைகள்';

  @override
  String get filtered_toggle_today => 'இன்று';

  @override
  String get filtered_toggle_this_month => 'இந்த மாதம்';

  @override
  String get filtered_total_label => 'மொத்தம்';

  @override
  String get filtered_empty_all => 'பரிவர்த்தனைகள் இல்லை';

  @override
  String get filtered_empty_income => 'வருமானப் பரிவர்த்தனைகள் இல்லை';

  @override
  String get filtered_empty_expense => 'செலவுப் பரிவர்த்தனைகள் இல்லை';

  @override
  String filtered_empty_for_date(String date) {
    return '$date தேதியில்';
  }

  @override
  String get stats_appbar_title => 'புள்ளிவிவரங்கள்';

  @override
  String get stats_pdf_no_txns =>
      'இந்தக் காலக்கட்டத்திற்கு எந்தப் பரிவர்த்தனையும் கிடைக்கவில்லை';

  @override
  String get stats_report_daily => 'தினசரி அறிக்கை';

  @override
  String get stats_report_weekly => 'வாராந்திர அறிக்கை';

  @override
  String get stats_report_monthly => 'மாதாந்திர அறிக்கை';

  @override
  String get stats_report_yearly => 'வருடாந்திர அறிக்கை';

  @override
  String get stats_report_ready => 'அறிக்கை தயார்';

  @override
  String get stats_pdf_open => 'PDF-ஐத் திற';

  @override
  String get stats_pdf_share => 'PDF-ஐப் பகிர்';

  @override
  String get stats_pdf_print => 'PDF-ஐ அச்சிடு';

  @override
  String get stats_picker_select_day => 'நாளைத் தேர்ந்தெடுக்கவும்';

  @override
  String get stats_picker_select_week => 'வாரத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get stats_picker_select_month => 'மாதத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get stats_picker_select_year => 'ஆண்டைத் தேர்ந்தெடுக்கவும்';

  @override
  String get stats_this_week => 'இந்த வாரம்';

  @override
  String get stats_last_week => 'கடந்த வாரம்';

  @override
  String get stats_period_day => 'நாள்';

  @override
  String get stats_period_week => 'வாரம்';

  @override
  String get stats_period_month => 'மாதம்';

  @override
  String get stats_period_year => 'ஆண்டு';

  @override
  String get stats_mode_chart => 'விளக்கப்படம்';

  @override
  String get stats_mode_calendar => 'நாட்காட்டி';

  @override
  String get stats_total_spent => 'செலவழித்த மொத்தம்';

  @override
  String get stats_total_earned => 'ஈட்டிய மொத்தம்';

  @override
  String stats_pct_of_total(String pct) {
    return 'மொத்தத்தில் $pct%';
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
      other: '$countString வகைகள்',
      one: '1 வகை',
    );
    return '$_temp0';
  }

  @override
  String get stats_compare_yesterday => 'நேற்றுடன்';

  @override
  String get stats_compare_last_week => 'கடந்த வாரத்துடன்';

  @override
  String get stats_compare_last_month => 'கடந்த மாதத்துடன்';

  @override
  String get stats_compare_last_year => 'கடந்த ஆண்டுடன்';

  @override
  String stats_reset_filter(String name) {
    return 'மீட்டமை: $name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '$pct% vs $period';
  }

  @override
  String get stats_tap_slice_to_filter => 'வடிகட்ட ஒரு பகுதியைத் தட்டவும்';

  @override
  String get stats_no_txns_today =>
      'இன்று எந்த பரிவர்த்தனையும் பதிவு செய்யப்படவில்லை';

  @override
  String stats_nothing_recorded(String range) {
    return '$range-க்கு எதுவும் பதிவு செய்யப்படவில்லை';
  }

  @override
  String get stats_category_breakdown => 'வகை வாரியான விவரங்கள்';

  @override
  String get stats_reset => 'மீட்டமை';

  @override
  String get stats_peak_none => 'எதுவுமில்லை';

  @override
  String get stats_avg_txn => 'சராசரி / பரிவர்த்தனை';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'இன்று $countString பரிவர்த்தனைகள்',
      one: 'இன்று 1 பரிவர்த்தனை',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => 'மாதாந்திர சராசரி';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString செயலில் உள்ள மாதங்கள்',
      one: '1 செயலில் உள்ள மாதம்',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => 'தினசரி சராசரி';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString செயலில் உள்ள நாட்கள்',
      one: '1 செயலில் உள்ள நாள்',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => 'அதிகபட்ச செலவு';

  @override
  String get stats_peak_income => 'அதிகபட்ச வருமானம்';

  @override
  String stats_peak_label(String label) {
    return 'உச்சம் · $label';
  }

  @override
  String get stats_no_activity => 'எந்தச் செயல்பாடும் இல்லை';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString பரிவர்த்தனைகள்',
      one: '1 பரிவர்த்தனை',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => 'இங்கு செலவுகள் எதுவும் இல்லை';

  @override
  String get stats_empty_title_income => 'இங்கு வருமானம் எதுவும் இல்லை';

  @override
  String get stats_empty_sub =>
      'மற்றொரு காலக்கட்டத்தைப் பார்க்க மேலே உள்ள அம்புக்குறிகளைப் பயன்படுத்தவும்.';

  @override
  String get stats_no_txns_found => 'பரிவர்த்தனைகள் எதுவும் கிடைக்கவில்லை.';

  @override
  String get debt_snack_separate_on =>
      'தனி முறை இயக்கத்தில் உள்ளது: நிலுவைகள் உங்கள் முக்கிய வாலட் இருப்பைப் பாதிக்காது';

  @override
  String get debt_snack_separate_off =>
      'இணைந்த முறை: நிலுவைகள் உங்கள் முக்கிய வாலட் இருப்பில் சேர்க்கப்படும்';

  @override
  String get debt_title => 'கடன் கொடுத்தல் & வாங்குதல்';

  @override
  String get debt_subtitle =>
      'நண்பர்களின் நிலுவைகள், கடன்கள் & திருப்பிச் செலுத்துதல்களைக் கண்காணிக்கவும்';

  @override
  String get debt_separate_toggle => 'தனித்தனியாக';

  @override
  String get debt_hero_net_balance => 'நிகர இருப்பு';

  @override
  String get debt_hero_to_receive_lent => 'பெற வேண்டியவை (கொடுத்த கடன்)';

  @override
  String get debt_hero_to_pay_borrowed => 'செலுத்த வேண்டியவை (வாங்கிய கடன்)';

  @override
  String get debt_hero_all_settled => 'அனைத்தும் தீர்க்கப்பட்டன';

  @override
  String get debt_hero_you_are_owed_net => 'உங்களுக்கு வர வேண்டிய நிகரத் தொகை';

  @override
  String get debt_hero_you_owe_net => 'நீங்கள் செலுத்த வேண்டிய நிகரத் தொகை';

  @override
  String get debt_hero_no_pending_dues => 'நிலுவைத் தொகைகள் எதுவும் இல்லை';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'பெற வேண்டியவை $countString',
      one: 'பெற வேண்டியவை 1',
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
      other: 'செலுத்த வேண்டியவை $countString',
      one: 'செலுத்த வேண்டியவை 1',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => 'பெற வேண்டியவை';

  @override
  String get debt_tab_to_pay => 'செலுத்த வேண்டியவை';

  @override
  String get debt_sync_dialog_title => 'நிலுவைகளைத் தனியாக வைத்திருக்கவா?';

  @override
  String get debt_sync_dialog_subtitle =>
      'தனிப்பட்ட கடன் கொடுத்தல் & வாங்குதல் உங்கள் முக்கிய வாலட் இருப்பை மாற்ற வேண்டுமா என்பதைத் தேர்வுசெய்யவும்.';

  @override
  String get debt_sync_keep_separate => 'தனியாக வை';

  @override
  String get debt_sync_on_desc =>
      'ஆன்: நிலுவைகள் இந்த தாவலில் மட்டுமே இருக்கும்';

  @override
  String get debt_sync_off_desc =>
      'ஆஃப் (இயல்புநிலை): நிலுவைகள் உங்கள் வாலட் இருப்புடன் இணைக்கப்படும்';

  @override
  String get debt_sync_bullet1_title =>
      'ஆஃப் செய்யும்போது (இயல்புநிலை — இணைந்தது)';

  @override
  String get debt_sync_bullet1_desc =>
      'நண்பர்கள் உங்களுக்குத் தர வேண்டிய பணம் உங்கள் மொத்த இருப்பில் சேர்க்கப்படும். நீங்கள் மற்றவர்களுக்குத் தர வேண்டிய பணம் கழிக்கப்படும். இரண்டும் முகப்பு மற்றும் புள்ளிவிவரங்களில் பிரதிபலிக்கும்.';

  @override
  String get debt_sync_bullet2_title => 'ஆன் செய்யும்போது (தனியாக)';

  @override
  String get debt_sync_bullet2_desc =>
      'கடன் கொடுத்தல் & வாங்குதல் இந்த தாவலில் மட்டுமே இருக்கும். உங்கள் பிரதான வாலட் இருப்பும் புள்ளிவிவரங்களும் நண்பர்களின் நிலுவைகளை முற்றிலும் புறக்கணிக்கும்.';

  @override
  String get debt_sync_bullet3_title => 'உங்கள் கணக்கில் சேமிக்கப்பட்டது';

  @override
  String get debt_sync_bullet3_desc =>
      'பயன்பாட்டை மறுதொடக்கம் செய்தாலும் அல்லது மீண்டும் நிறுவினாலும் உங்கள் தேர்வு தானாக நினைவில் வைக்கப்படும்.';

  @override
  String get debt_sync_got_it => 'புரிந்தது';

  @override
  String get debt_status_all => 'அனைத்தும்';

  @override
  String get debt_status_pending => 'நிலுவையில்';

  @override
  String get debt_status_settled => 'தீர்க்கப்பட்டது';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return 'சரியான நேரத்தில் செலுத்தப்பட்டது ($date)';
  }

  @override
  String get debt_status_paid_on_time => 'சரியான நேரத்தில் செலுத்தப்பட்டது';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return '$days நாட்கள் தாமதமாகச் செலுத்தப்பட்டது ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return '$days நாட்கள் தாமதமாகச் செலுத்தப்பட்டது';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return '$date அன்று தீர்க்கப்பட்டது';
  }

  @override
  String get debt_status_settled_alone => 'தீர்க்கப்பட்டது';

  @override
  String get debt_status_due_today => 'இன்றே செலுத்த வேண்டும்!';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நாட்கள் தாமதமானவை',
      one: '1 நாள் தாமதமானது',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => 'நாளை செலுத்த வேண்டும்';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நாட்களில் செலுத்த வேண்டும்',
      one: '1 நாளில் செலுத்த வேண்டும்',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => 'நண்பர் (கொடுத்தது)';

  @override
  String get debt_fallback_friend_borrowed => 'நண்பர் (வாங்கியது)';

  @override
  String debt_given_on_date(String date) {
    return '$date அன்று கொடுக்கப்பட்டது';
  }

  @override
  String debt_taken_on_date(String date) {
    return '$date அன்று வாங்கப்பட்டது';
  }

  @override
  String get debt_repayment_progress => 'திருப்பிச் செலுத்தும் நிலை';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '$percent% • $total தொகையில் $paid செலுத்தப்பட்டது';
  }

  @override
  String debt_repay_date(String date) {
    return 'செலுத்த வேண்டிய நாள்: $date';
  }

  @override
  String get debt_action_remind => 'நினைவூட்டு';

  @override
  String get debt_action_settle => 'தீர்க்கவும்';

  @override
  String get debt_action_repay => 'திருப்பிச் செலுத்து';

  @override
  String get debt_action_reopen => 'மீண்டும் திற';

  @override
  String get debt_empty_filtered_title => 'பொருந்தும் பதிவுகள் எதுவும் இல்லை';

  @override
  String get debt_empty_title =>
      'இன்னும் கடன் கொடுத்தல் அல்லது வாங்குதல் பதிவுகள் இல்லை';

  @override
  String get debt_empty_filtered_subtitle =>
      'மேலே உள்ள வேறு வடிகட்டியைத் தேர்ந்தெடுக்கவும்';

  @override
  String get debt_empty_subtitle =>
      'நண்பர்களுக்குக் கடன் கொடுங்கள் அல்லது நீங்கள் திருப்பிச் செலுத்த வேண்டியதைக் கண்காணியுங்கள்.\nதானியங்கி செலவு & வருமான கண்காணிப்பு வசதியுடன்!';

  @override
  String get debt_empty_show_all => 'அனைத்துப் பதிவுகளையும் காட்டு';

  @override
  String get debt_empty_add_first => 'முதல் பதிவைச் சேர்க்கவும்';

  @override
  String get debt_tab_lent => 'கொடுத்த கடன்';

  @override
  String get debt_tab_borrowed => 'வாங்கிய கடன்';

  @override
  String get debt_sheet_edit_title => 'நிலுவைப் பதிவைத் திருத்து';

  @override
  String get debt_sheet_new_lent_title => 'புதிய கொடுத்த கடன் பதிவு';

  @override
  String get debt_sheet_new_borrow_title => 'புதிய வாங்கிய கடன் பதிவு';

  @override
  String get debt_sheet_lent_sub =>
      'பின்னர் திரும்பப் பெறுவதற்காக நீங்கள் கொடுத்த பணத்தைப் பதிவுசெய்யவும்';

  @override
  String get debt_sheet_borrow_sub =>
      'பின்னர் திருப்பிச் செலுத்துவதற்காக நீங்கள் வாங்கிய பணத்தைப் பதிவுசெய்யவும்';

  @override
  String get debt_contact_select_title => 'முந்தைய தொடர்பைத் தேர்ந்தெடுக்கவும்';

  @override
  String get debt_contact_search_hint => 'தொடர்பு பெயரைத் தேடுங்கள்...';

  @override
  String get debt_contact_empty => 'தொடர்புகள் எதுவும் கிடைக்கவில்லை';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நிலுவைப் பதிவுகள்',
      one: '1 நிலுவைப் பதிவு',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => 'திருப்பிச் செலுத்தும் தேதி';

  @override
  String get debt_date_lent => 'கொடுத்த தேதி';

  @override
  String get debt_date_borrowed => 'வாங்கிய தேதி';

  @override
  String get debt_error_enter_valid_amount =>
      'தயவுசெய்து சரியான தொகையை உள்ளிடவும்';

  @override
  String get debt_error_enter_contact => 'தயவுசெய்து தொடர்பு பெயரை உள்ளிடவும்';

  @override
  String get debt_snack_updated_offline =>
      'பதிவு சாதனத்தில் புதுப்பிக்கப்பட்டது! (ஆன்லைனில் வரும்போது ஒத்திசைக்கப்படும்)';

  @override
  String get debt_snack_saved_offline =>
      'பதிவு சாதனத்தில் சேமிக்கப்பட்டது! (ஆன்லைனில் வரும்போது ஒத்திசைக்கப்படும்)';

  @override
  String get debt_snack_updated => 'பதிவு புதுப்பிக்கப்பட்டது!';

  @override
  String get debt_snack_lent_saved => 'கொடுத்த கடன் பதிவு சேமிக்கப்பட்டது!';

  @override
  String get debt_snack_borrow_saved => 'வாங்கிய கடன் பதிவு சேமிக்கப்பட்டது!';

  @override
  String debt_snack_save_failed(String error) {
    return 'சேமிப்பதில் தோல்வி: $error';
  }

  @override
  String get debt_error_enter_amount => 'தொகையை உள்ளிடவும்';

  @override
  String get debt_error_enter_valid_number => 'சரியான எண்ணை உள்ளிடவும்';

  @override
  String get debt_amount_label => 'தொகை';

  @override
  String get debt_contact_hint_lent => 'நண்பர் அல்லது தொடர்பு பெயர்';

  @override
  String get debt_contact_hint_borrow => 'கடன் கொடுத்தவர் அல்லது தொடர்பு பெயர்';

  @override
  String get debt_error_contact_required => 'தொடர்பு பெயர் அவசியம்';

  @override
  String get debt_contact_recent_label => 'சமீபத்தியவை:';

  @override
  String get debt_contact_suggestions_label => 'பரிந்துரைகள்:';

  @override
  String debt_contact_more_count(int count) {
    return '+$count மேலும்';
  }

  @override
  String get debt_timeline_title => 'திருப்பிச் செலுத்தும் காலவரிசை';

  @override
  String get debt_timeline_overdue => 'தாமதமானது';

  @override
  String debt_timeline_days_remaining(int days) {
    return '$days நாட்கள் மீதமுள்ளன';
  }

  @override
  String debt_timeline_in_days(int days) {
    return '$days நாட்களில்';
  }

  @override
  String get debt_quick_3_days => '+3 நாட்கள்';

  @override
  String get debt_quick_1_week => '+1 வாரம்';

  @override
  String get debt_quick_2_weeks => '+2 வாரங்கள்';

  @override
  String get debt_quick_1_month => '+1 மாதம்';

  @override
  String get debt_urgency_flexible => 'நெகிழ்வானது';

  @override
  String get debt_urgency_normal => 'சாதாரணமானது';

  @override
  String get debt_urgency_strict => 'கண்டிப்பானது';

  @override
  String get debt_note_hint => 'குறிப்பு அல்லது காரணம் (விருப்பத்தேர்வு)';

  @override
  String get debt_remind_switch_label =>
      'திருப்பிச் செலுத்தும் நாளில் நினைவூட்டு';

  @override
  String get debt_btn_update => 'பதிவைப் புதுப்பி';

  @override
  String get debt_btn_save_lent => 'கொடுத்த கடன் பதிவைச் சேமி';

  @override
  String get debt_btn_save_borrow => 'வாங்கிய கடன் பதிவைச் சேமி';

  @override
  String debt_reminder_subject(String amount) {
    return 'கனிவான கடன் நினைவூட்டல் ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return 'வணக்கம் $name,\n\nநலமாக இருக்கிறீர்களா! $date அன்று வாங்கிய $amount தொகை குறித்த ஒரு கனிவான நினைவூட்டல் இது.\nபேசியபடி, திருப்பிச் செலுத்துவதற்கான எதிர்பார்க்கப்பட்ட தேதி $dueDate ஆகும்.\n\nபணம் அனுப்பும்போது எனக்குத் தெரியப்படுத்தவும். நன்றி!';
  }

  @override
  String debt_snack_share_failed(String error) {
    return 'பகிர்வதைத் திறப்பதில் தோல்வி: $error';
  }

  @override
  String get debt_settle_title_lent => 'கொடுத்த தொகையைத் தீர்க்கவும்';

  @override
  String get debt_settle_title_borrow => 'திருப்பிச் செலுத்தியதைப் பதிவுசெய்க';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • மீதி: $remaining';
  }

  @override
  String get debt_settle_prompt_lent =>
      'அவர்கள் எவ்வளவு திருப்பித் தந்தார்கள்?';

  @override
  String get debt_settle_prompt_borrow =>
      'நீங்கள் எவ்வளவு திருப்பிச் செலுத்துகிறீர்கள்?';

  @override
  String get debt_settle_full_chip => 'முழுவதும்';

  @override
  String get debt_settle_note_hint =>
      'குறிப்பு (விருப்பத்தேர்வு, எ.கா. GPay, ரொக்கம், பகுதி 1)';

  @override
  String get debt_settle_label_settling => 'தீர்க்கப்படுகிறது';

  @override
  String get debt_settle_label_fully_settled => '✅ முழுமையாகத் தீர்க்கப்பட்டது';

  @override
  String get debt_settle_label_remaining => 'மீதி';

  @override
  String get debt_settle_value_done => 'முடிந்தது!';

  @override
  String get debt_settle_record_as_income =>
      'உங்கள் டிராக்கரில் வருமானமாகப் பதிவுசெய்க';

  @override
  String get debt_settle_record_as_expense =>
      'உங்கள் டிராக்கரில் செலவாகப் பதிவுசெய்க';

  @override
  String get debt_snack_fully_settled => 'முழுமையாகத் தீர்க்கப்பட்டது!';

  @override
  String debt_snack_partial_payment(String amount) {
    return '$amount பகுதித் தொகை பதிவு செய்யப்பட்டது.';
  }

  @override
  String get debt_btn_confirm_full_settlement => 'முழுத் தீர்வை உறுதிப்படுத்து';

  @override
  String get debt_btn_confirm_full_repayment =>
      'முழுத் திருப்பிச் செலுத்தலை உறுதிப்படுத்து';

  @override
  String get debt_btn_record_partial_settlement =>
      'பகுதித் தீர்வைப் பதிவுசெய்க';

  @override
  String get debt_btn_record_partial_repayment =>
      'பகுதித் திருப்பிச் செலுத்தலைப் பதிவுசெய்க';

  @override
  String get debt_snack_reopened =>
      'பதிவு மீண்டும் நிலுவையில் உள்ளதாக மாற்றப்பட்டது';

  @override
  String get debt_detail_title => 'நிலுவைப் பதிவு விவரங்கள்';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • கொடுத்த பணம்';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • வாங்கிய பணம்';
  }

  @override
  String get debt_detail_direction_lent => 'நீங்கள் கொடுத்தது (பெற வேண்டியது)';

  @override
  String get debt_detail_direction_borrowed =>
      'நீங்கள் வாங்கியது (செலுத்த வேண்டியது)';

  @override
  String get debt_detail_amount_fully_settled => 'முழுமையாகத் தீர்க்கப்பட்டது';

  @override
  String get debt_detail_amount_remaining => 'மீதமுள்ள இருப்பு';

  @override
  String get debt_detail_amount_to_receive => 'பெற வேண்டிய தொகை';

  @override
  String get debt_detail_amount_to_repay => 'திருப்பிச் செலுத்த வேண்டிய தொகை';

  @override
  String debt_detail_of_original(String amount) {
    return '$amount தொகையில்';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return 'செலுத்தப்பட்டது: $amount ($percent%)';
  }

  @override
  String get debt_detail_100_repaid => '100% திருப்பிச் செலுத்தப்பட்டது';

  @override
  String debt_detail_left_amount(String amount) {
    return 'மீதி: $amount';
  }

  @override
  String get debt_detail_meta_initiated => 'தொடங்கப்பட்ட தேதி';

  @override
  String debt_detail_repaid_on(String date) {
    return 'செலுத்தப்பட்ட தேதி: $date';
  }

  @override
  String get debt_detail_settled => 'தீர்க்கப்பட்டது';

  @override
  String get debt_detail_due_today => 'இன்றே செலுத்த வேண்டும்';

  @override
  String debt_detail_days_overdue(num days) {
    return '$days நாட்கள் தாமதமானது';
  }

  @override
  String debt_detail_in_days(num days) {
    return '$days நாட்களில்';
  }

  @override
  String get debt_detail_notif_active =>
      'கடைசித் தேதி புஷ் அறிவிப்பு நினைவூட்டல் இயக்கத்தில் உள்ளது';

  @override
  String get debt_detail_note_label => 'குறிப்பு';

  @override
  String debt_detail_history_title(int count) {
    return 'தீர்வு வரலாறு ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return 'மொத்தம்: +$amount';
  }

  @override
  String get debt_settlement_note_full => 'முழுத் தீர்வு';

  @override
  String get debt_settlement_note_partial => 'பகுதிப் பணம் செலுத்துதல்';

  @override
  String get debt_btn_record_settlement => 'தீர்வைப் பதிவுசெய்க';

  @override
  String get debt_btn_record_repayment => 'திருப்பிச் செலுத்தியதைப் பதிவுசெய்க';

  @override
  String get debt_btn_send_whatsapp => 'WhatsApp நினைவூட்டல் அனுப்புக';

  @override
  String get debt_btn_reopen => 'நிலுவைத் தொகையாக மீண்டும் திற';

  @override
  String get debt_status_due_today_caps => 'இன்றே செலுத்த வேண்டும்';

  @override
  String debt_status_overdue_days_abs(num days) {
    return '$days நாட்கள் தாமதமானது';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return 'நிலுவையில் • $days நாட்களில் செலுத்த வேண்டும்';
  }

  @override
  String get debt_delete_dialog_title => 'பதிவை நீக்கவா?';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return '$name-க்கான இந்த கடன் பதிவை ($amount) நிச்சயமாக நீக்க விரும்புகிறீர்களா?';
  }

  @override
  String get debt_delete_linked_txn =>
      'தொடர்புடைய செலவு/வருமானப் பரிவர்த்தனையையும் நீக்கவும்';

  @override
  String get debt_snack_deleted => 'பதிவு நீக்கப்பட்டது';

  @override
  String get offline_banner_offline =>
      'நீங்கள் ஆஃப்லைனில் உள்ளீர்கள் • உள்ளூரிலேயே செயல்படுகிறது';

  @override
  String get offline_banner_online =>
      'மீண்டும் ஆன்லைனில் வந்துவிட்டீர்கள் • மாற்றங்கள் ஒத்திசைக்கப்படுகின்றன';

  @override
  String get offline_banner_check => 'சரிபார்க்கவும்';

  @override
  String get currency_picker_title_existing =>
      'உங்கள் நாடு & நாணயத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get currency_picker_title_normal => 'நாடு & நாணயம்';

  @override
  String get currency_picker_note_existing =>
      'Buddy இப்போது 195+ நாடுகளையும் ஆதரிக்கிறது! பணக் குறியீடுகளும் தானியங்கி கண்காணிப்பும் உங்கள் உள்ளூர் நாணயத்துடன் பொருந்த உங்கள் நாட்டைத் தேர்ந்தெடுக்கவும். ஏற்கனவே உள்ள பரிவர்த்தனைத் தொகைகள் மாறாது.';

  @override
  String get currency_picker_note_normal =>
      'நாணயத்தை மாற்றுவது காட்சி குறியீட்டையும் தானியங்கி கண்காணிப்பு விதிகளையும் மட்டுமே புதுப்பிக்கும். உங்கள் தற்போதைய பரிவர்த்தனைத் தொகைகள் மாற்றப்படாது.';

  @override
  String get currency_picker_search_hint =>
      'நாடு அல்லது நாணயத்தைத் தேடுங்கள்...';

  @override
  String get currency_picker_select_country => 'ஒரு நாட்டைத் தேர்ந்தெடுக்கவும்';

  @override
  String currency_picker_save(String flag, String code) {
    return 'சேமி — $flag $code';
  }

  @override
  String get guest_modal_saved_google =>
      'Google மூலம் கணக்கு சேமிக்கப்பட்டது! தரவு பாதுகாக்கப்பட்டது.';

  @override
  String get guest_modal_merged_success =>
      'வெற்றிகரமாக இணைக்கப்பட்டது! அனைத்து விருந்தினர் தரவும் சேமிக்கப்பட்டது.';

  @override
  String get guest_modal_linked_google =>
      'Google-உடன் கணக்கு இணைக்கப்பட்டது! தரவு பாதுகாக்கப்பட்டது.';

  @override
  String get guest_modal_merged_guest_added =>
      'வெற்றிகரமாக இணைக்கப்பட்டது! கணக்கில் விருந்தினர் தரவு சேர்க்கப்பட்டது.';

  @override
  String get guest_modal_created_success =>
      'கணக்கு உருவாக்கப்பட்டது! உங்கள் எல்லா தரவும் சேமிக்கப்பட்டது.';

  @override
  String get guest_modal_signed_in_merged =>
      'உள்நுழைந்துவிட்டீர்கள்! விருந்தினர் பரிவர்த்தனைகள் கணக்கில் இணைக்கப்பட்டன.';

  @override
  String get guest_modal_existing_title =>
      'ஏற்கனவே உள்ள கணக்கு கண்டறியப்பட்டது';

  @override
  String guest_modal_existing_msg(String email) {
    return '$email முகவரியுடன் ஏற்கனவே ஒரு கணக்கு உள்ளது. உங்கள் விருந்தினர் பரிவர்த்தனைகள் அனைத்தையும் இந்தக் கணக்கில் இணைக்க விரும்புகிறீர்களா?';
  }

  @override
  String get guest_modal_btn_merge => 'தரவை இணை';

  @override
  String get guest_modal_account_exists_title => 'கணக்கு ஏற்கனவே உள்ளது';

  @override
  String guest_modal_account_exists_msg(String email) {
    return '$email முகவரிக்கு ஏற்கனவே கணக்கு பதிவு செய்யப்பட்டுள்ளது. உள்நுழைவுக்கு மாறி விருந்தினர் தரவை இணைக்க விரும்புகிறீர்களா?';
  }

  @override
  String get guest_modal_btn_signin_merge => 'உள்நுழைந்து இணை';

  @override
  String get guest_modal_header_save => 'உங்கள் கணக்கைச் சேமிக்கவும்';

  @override
  String get guest_modal_sub_preserve =>
      'உங்கள் அனைத்து பரிவர்த்தனைகளையும் நிரந்தரமாகப் பாதுகாக்கவும்';

  @override
  String get guest_modal_sub_merge =>
      'உங்கள் விருந்தினர் தரவை ஏற்கனவே உள்ள கணக்கில் இணைக்கவும்';

  @override
  String get guest_modal_google_save => 'Google மூலம் சேமிக்கவும்';

  @override
  String get guest_modal_google_signin => 'Google மூலம் உள்நுழைந்து இணைக்கவும்';

  @override
  String get guest_modal_divider_save => 'அல்லது மின்னஞ்சல் மூலம் சேமிக்கவும்';

  @override
  String get guest_modal_divider_signin =>
      'அல்லது மின்னஞ்சல் மூலம் உள்நுழையவும்';

  @override
  String get guest_modal_btn_save_account => 'கணக்கைச் சேமி';

  @override
  String get guest_modal_btn_signin_merge_data => 'உள்நுழைந்து தரவை இணை';

  @override
  String get guest_modal_loading_saving => 'கணக்கு சேமிக்கப்படுகிறது...';

  @override
  String get guest_modal_loading_merging => 'தரவு இணைக்கப்படுகிறது...';

  @override
  String get guest_modal_hint_password_create =>
      'கடவுச்சொல்லை உருவாக்கவும் (குறைந்தது 6 எழுத்துகள்)';

  @override
  String get guest_modal_hint_password_enter =>
      'உங்கள் கணக்கின் கடவுச்சொல்லை உள்ளிடவும்';

  @override
  String get profile_action_loading => 'தயவுசெய்து காத்திருக்கவும்...';

  @override
  String get profile_action_loading_moment => 'சிறிது நேரம் காத்திருக்கவும்...';

  @override
  String get profile_member_recent => 'சமீபத்தியவை';

  @override
  String get profile_section_appearance => 'தோற்றம்';

  @override
  String get profile_section_help => 'உதவி & ஆதரவு';

  @override
  String get profile_rate_playstore => 'Play Store-இல் எங்களை மதிப்பிடவும்';

  @override
  String get profile_rate_playstore_sub =>
      'Buddy உங்களுக்குப் பிடித்திருந்தால், ஒரு மதிப்பாய்வை வழங்கவும்';

  @override
  String get profile_report_bug => 'பிழையைப் புகாரளிக்கவும்';

  @override
  String get profile_request_feature => 'புதிய வசதியைக் கோரவும்';

  @override
  String get profile_buy_chai => 'எனக்கு ஒரு டீ வாங்கித் தரவும்';

  @override
  String get profile_privacy_policy => 'தனியுரிமைக் கொள்கை';

  @override
  String get profile_terms => 'பயன்பாட்டு விதிமுறைகள்';

  @override
  String get profile_section_account => 'கணக்கு';

  @override
  String get profile_signin_save => 'உள்நுழைக / கணக்கைச் சேமிக்கவும்';

  @override
  String get profile_signin_save_sub =>
      'உங்கள் விருந்தினர் தரவை நிரந்தரமாக வைத்திருக்கவும்';

  @override
  String get profile_logout => 'வெளியேறுக';

  @override
  String get profile_delete_account => 'கணக்கை நீக்கவும்';

  @override
  String get profile_delete_account_sub => 'உங்கள் தரவை நிரந்தரமாக நீக்குகிறது';

  @override
  String get profile_guest_banner_title =>
      'உங்கள் விருந்தினர் தரவைச் சேமிக்கவும்';

  @override
  String get profile_guest_banner_sub =>
      'நிரந்தரமாக ஒத்திசைக்க உள்நுழையவும் அல்லது கணக்கை உருவாக்கவும்.';

  @override
  String get profile_guest_user => 'விருந்தினர் பயனர்';

  @override
  String get profile_add_name => 'உங்கள் பெயரைச் சேர்க்கவும்';

  @override
  String get profile_guest_signin_badge => 'உள்நுழைக';

  @override
  String get profile_guest_tap_save =>
      'உள்நுழைந்து பரிவர்த்தனைகளைச் சேமிக்க தட்டவும்';

  @override
  String profile_member_since(String date) {
    return '$date முதல் உறுப்பினர்';
  }

  @override
  String get profile_balance_this_month => 'இந்த மாத இருப்பு';

  @override
  String get profile_income_chip => 'வருமானம்';

  @override
  String get profile_expenses_chip => 'செலவுகள்';

  @override
  String get profile_stat_top_category => 'முதன்மை வகை';

  @override
  String get profile_stat_saved => 'சேமிக்கப்பட்டது';

  @override
  String get profile_stat_transactions => 'பரிவர்த்தனைகள்';

  @override
  String get profile_theme_system => 'கணினி முறை';

  @override
  String get profile_theme_light => 'வெளிச்சம்';

  @override
  String get profile_theme_dark => 'இருள்';

  @override
  String get profile_name_updated => 'பெயர் புதுப்பிக்கப்பட்டது';

  @override
  String get profile_edit_name_title => 'பெயரைத் திருத்து';

  @override
  String get profile_edit_name_sub =>
      'உங்கள் சுயவிவரம் மற்றும் அறிக்கைகளில் காட்டப்பட வேண்டிய பெயரை உள்ளிடவும்.';

  @override
  String get profile_edit_name_hint => 'உங்கள் பெயர்';

  @override
  String get profile_btn_cancel => 'ரத்து';

  @override
  String get profile_btn_save => 'சேமி';

  @override
  String get profile_logout_guest_title => 'விருந்தினராக வெளியேறவா?';

  @override
  String get profile_logout_guest_msg =>
      'உங்கள் அனைத்து பரிவர்த்தனைகளும், வகைகளும், கடன்களும் நிரந்தரமாக நீக்கப்படும்.\n\nஉங்கள் எல்லா தரவையும் பாதுகாப்பாக வைத்திருக்க முதலில் உங்கள் கணக்கைச் சேமிக்கவும்!';

  @override
  String get profile_logout_guest_btn_delete => 'வெளியேறி நீக்கு';

  @override
  String get profile_logout_guest_btn_save => 'முதலில் கணக்கைச் சேமி';

  @override
  String get profile_logout_title => 'வெளியேறவா?';

  @override
  String get profile_logout_msg =>
      'உங்கள் தரவை அணுக நீங்கள் மீண்டும் உள்நுழைய வேண்டும்.';

  @override
  String get profile_action_clearing_guest =>
      'விருந்தினர் தரவு அழிக்கப்படுகிறது...';

  @override
  String get profile_action_logging_out => 'வெளியேறுகிறது...';

  @override
  String get profile_delete_title => 'கணக்கை நீக்கவா?';

  @override
  String get profile_delete_msg =>
      'இது உங்கள் கணக்கையும் அனைத்து தரவையும் நிரந்தரமாக நீக்கும். இதை மீட்டமைக்க முடியாது.';

  @override
  String get profile_delete_btn_confirm => 'நீக்கு';

  @override
  String get profile_delete_cannot_undo => 'இந்தச் செயலை மீட்டமைக்க முடியாது.';

  @override
  String get profile_action_deleting_account => 'கணக்கு நீக்கப்படுகிறது...';

  @override
  String get profile_delete_success => 'கணக்கு வெற்றிகரமாக நீக்கப்பட்டது';

  @override
  String get profile_verify_title => 'சரிபார்ப்பு தேவை';

  @override
  String get profile_verify_msg =>
      'உங்கள் கணக்கை நீக்க Google அடையாளச் சரிபார்ப்பைக் கோருகிறது. இப்போது Google மூலம் சரிபார்க்க விரும்புகிறீர்களா?';

  @override
  String get profile_verify_btn_confirm => 'சரிபார்த்து நீக்கு';

  @override
  String get profile_verify_cancelled => 'கணக்கு நீக்கம் ரத்து செய்யப்பட்டது.';

  @override
  String get profile_action_verifying_google =>
      'அடையாளம் சரிபார்க்கப்படுகிறது...';

  @override
  String get profile_verify_google_cancelled =>
      'Google சரிபார்ப்பு ரத்து செய்யப்பட்டது. கணக்கு நீக்கப்படவில்லை.';

  @override
  String get profile_action_verifying_pwd =>
      'கடவுச்சொல் சரிபார்க்கப்படுகிறது...';

  @override
  String get profile_verify_pwd_incorrect =>
      'தவறான கடவுச்சொல். கணக்கு நீக்கப்படவில்லை.';

  @override
  String get profile_final_confirm_title => 'இறுதி உறுதிப்படுத்தல்';

  @override
  String get profile_final_confirm_prefix =>
      'உங்கள் கணக்கையும் அனைத்து தரவையும் நிரந்தரமாக அழிக்க கீழே ';

  @override
  String get profile_final_confirm_keyword => 'DELETE';

  @override
  String get profile_final_confirm_suffix => ' எனத் தட்டச்சு செய்யவும்.';

  @override
  String get profile_final_confirm_btn => 'அனைத்தையும் நீக்கு';

  @override
  String get profile_pwd_confirm_title => 'கடவுச்சொல்லை உறுதிப்படுத்து';

  @override
  String get profile_pwd_confirm_msg =>
      'நிரந்தர நீக்கத்தை அங்கீகரிக்க உங்கள் கணக்கின் கடவுச்சொல்லை உள்ளிடவும்.';

  @override
  String get profile_pwd_confirm_hint => 'உங்கள் கடவுச்சொல்';

  @override
  String get profile_pwd_confirm_btn => 'கணக்கை நீக்கு';

  @override
  String profile_snack_error(String error) {
    return 'பிழை: $error';
  }

  @override
  String get feedback_err_play_store =>
      'Google Play Store-ஐத் திறக்க முடியவில்லை';

  @override
  String feedback_info_email_copied(String email) {
    return 'மின்னஞ்சல் பயன்பாடு எதுவும் கிடைக்கவில்லை. டெவலப்பர் மின்னஞ்சல் ($email) கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது!';
  }

  @override
  String support_snack_copied(String url) {
    return 'ஆதரவு இணைப்பு கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது: $url';
  }

  @override
  String get support_prompt_title => 'Buddy பயன்பாடு பிடித்திருக்கிறதா? ☕';

  @override
  String get support_prompt_msg =>
      'நீங்கள் Buddy மூலம் உங்கள் செலவுகளைக் கண்காணிக்கத் தொடங்கி ஒரு மாதத்திற்கும் மேலாகிவிட்டது! 💛\n\nBuddy முற்றிலும் இலவசமானது மற்றும் விளம்பரங்கள் அற்றது. இது உங்கள் நிதி வாழ்க்கையை எளிதாக்கியிருந்தால், பயன்பாட்டின் வளர்ச்சிக்கு உதவ டெவலப்பருக்கு ஒரு டீ வாங்கித் தருவதைக் கருத்தில் கொள்ளுங்கள்!';

  @override
  String get support_prompt_btn_chai => 'எனக்கு ஒரு டீ வாங்கித் தரவும் ☕';

  @override
  String get support_prompt_btn_rate => 'செயலியை மதிப்பிடு / கருத்து அனுப்பு';

  @override
  String get support_prompt_btn_later => 'பிறகு செய்யலாம்';

  @override
  String legal_err_cannot_open(String label) {
    return '$label-ஐத் திறக்க முடியவில்லை';
  }

  @override
  String legal_err_opening(String label, String error) {
    return '$label-ஐத் திறப்பதில் பிழை: $error';
  }

  @override
  String get nav_home => 'முகப்பு';

  @override
  String get nav_stats => 'புள்ளிவிவரங்கள்';

  @override
  String get nav_debts => 'கடன்கள்';

  @override
  String get nav_profile => 'சுயவிவரம்';

  @override
  String csv_import_err_prefix(String error) {
    return 'இறக்குமதி பிழை: $error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return 'இறக்குமதி தோல்வியடைந்தது: $message';
  }

  @override
  String get csv_import_btn_keep_saved => 'சேமித்ததை வைத்திரு';

  @override
  String get csv_import_btn_undo_now => 'இப்போதே செயல்தவிர்';

  @override
  String csv_import_undo_failed(String error) {
    return 'செயல்தவிர்ப்பு தோல்வியடைந்தது: $error';
  }

  @override
  String get csv_import_no_categories_type =>
      'இந்த வகைக்கு எந்தப் பிரிவுகளும் கிடைக்கவில்லை';

  @override
  String get settings_btn_enable => 'இயக்கு';

  @override
  String get notif_action_yes => '✅ ஆம், சேர்';

  @override
  String get notif_action_no => '❌ இல்லை, புறக்கணி';

  @override
  String notif_duplicate_big_text(int count) {
    return 'கடந்த 24 மணிநேரத்தில் $count ஒத்த பரிவர்த்தனை(கள்) கண்டறியப்பட்டன.\n\nஇந்தப் பரிவர்த்தனையைச் சேர்க்க \"ஆம்\" அல்லது புறக்கணிக்க \"இல்லை\" என்பதைத் தட்டவும்.';
  }

  @override
  String get notif_duplicate_big_title => '⚠️ சாத்தியமான நகல்';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ நகல் பரிவர்த்தனையா?';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) - ஒத்த $count பரிவர்த்தனைகள் கண்டறியப்பட்டன';
  }

  @override
  String get notif_added_big_text =>
      'உங்கள் பரிவர்த்தனை உங்கள் செலவு கண்காணிப்பில் தானாகச் சேர்க்கப்பட்டது.';

  @override
  String get notif_added_title => '✅ பரிவர்த்தனை சேர்க்கப்பட்டது';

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
    return '📅 வரவிருப்பது: $person $amount தர வேண்டும்';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 வரவிருப்பது: நீங்கள் $person-க்கு $amount செலுத்த வேண்டும்';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return '$person 2 நாட்களில் $amount தொகையைத் திருப்பிச் செலுத்துவார் எனத் திட்டமிடப்பட்டுள்ளது. நீங்கள் நினைவூட்டல் அனுப்ப விரும்பலாம்!';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return '$person-க்கு நீங்கள் திருப்பிச் செலுத்த வேண்டிய $amount தொகை இன்னும் 2 நாட்களில் செலுத்தப்பட வேண்டும். முன்கூட்டியே திட்டமிடுங்கள்!';
  }

  @override
  String get notif_debt_advance_summary => '2 நாட்களில் செலுத்த வேண்டும்';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 இன்று திருப்பிச் செலுத்த வேண்டிய நாள்: $person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 இன்று திருப்பிச் செலுத்த வேண்டிய நாள்: $person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return '$person இன்று $amount தொகையைத் திருப்பிச் செலுத்துவார் எனத் திட்டமிடப்பட்டுள்ளது. விவரங்களைச் சரிபார்க்க தட்டவும்!';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return '$person-க்கு $amount தொகையைத் திருப்பிச் செலுத்த வேண்டிய நாள் இன்று.';
  }

  @override
  String get notif_debt_due_summary_lend =>
      'கடன் வாங்கியவர் செலுத்த வேண்டிய நாள்';

  @override
  String get notif_debt_due_summary_borrow =>
      'கடன் கொடுத்தவருக்கு செலுத்த வேண்டிய நாள்';

  @override
  String csv_export_err_prefix(String error) {
    return 'ஏற்றுமதி பிழை: $error';
  }

  @override
  String get settings_snack_enable_buddy =>
      'அறிவிப்பு அணுகல் அமைப்புகளில் \"Buddy\"-ஐ இயக்கிவிட்டு, மீண்டும் வரவும்';

  @override
  String get pdf_receipt_income => 'வருமான ரசீது';

  @override
  String get pdf_receipt_expense => 'செலவு ரசீது';

  @override
  String pdf_receipt_number(String shortId) {
    return 'ரசீது #$shortId';
  }

  @override
  String get pdf_receipt_total_income => 'பெறப்பட்ட மொத்த வருமானம்';

  @override
  String get pdf_receipt_total_expense => 'செலுத்தப்பட்ட மொத்த தொகை';

  @override
  String get pdf_receipt_verified =>
      '[சரி] Buddy-இல் சரிபார்க்கப்பட்டு பதிவுசெய்யப்பட்டது';

  @override
  String get pdf_receipt_specs => 'பரிவர்த்தனை விவரக்குறிப்புகள்';

  @override
  String get pdf_col_category => 'வகை';

  @override
  String get pdf_col_type => 'பரிவர்த்தனை வகை';

  @override
  String get pdf_col_date => 'பதிவு செய்த தேதி';

  @override
  String get pdf_col_time => 'பதிவு செய்த நேரம்';

  @override
  String get pdf_col_entry_method => 'பதிவு முறை';

  @override
  String get pdf_col_reference => 'உள் குறிப்பு எண்';

  @override
  String get pdf_notes_remarks => 'குறிப்புகள் & விளக்கங்கள்';

  @override
  String get pdf_kpi_total_income => 'மொத்த வருமானம்';

  @override
  String get pdf_kpi_total_expense => 'மொத்த செலவு';

  @override
  String get pdf_kpi_net_balance => 'நிகர இருப்பு';

  @override
  String get pdf_kpi_savings_rate => 'சேமிப்பு விகிதம்';

  @override
  String pdf_itemized_log(int count) {
    return 'பரிவர்த்தனைகளின் விரிவான பதிவு ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return 'பக்கம் $page / $total';
  }

  @override
  String get lang_picker_footer_note =>
      'சில மொழிபெயர்ப்புகள் இயந்திர உதவியுடன் செய்யப்பட்டுள்ளன.';

  @override
  String get nav_home_short => 'முகப்பு';

  @override
  String get nav_stats_short => 'புள்ளிவிவரங்கள்';

  @override
  String get nav_debts_short => 'கடன்கள்';

  @override
  String get nav_profile_short => 'சுயவிவரம்';

  @override
  String get home_tab_balance_short => 'இருப்பு';

  @override
  String get home_tab_income_short => 'வருமானம்';

  @override
  String get home_tab_expense_short => 'செலவு';

  @override
  String get type_income_short => 'வருமானம்';

  @override
  String get type_expense_short => 'செலவு';

  @override
  String get debt_tab_to_receive_short => 'பெற வேண்டியவை';

  @override
  String get debt_tab_to_pay_short => 'செலுத்த வேண்டியவை';

  @override
  String get debt_tab_lent_short => 'கொடுத்த கடன்';

  @override
  String get debt_tab_borrowed_short => 'வாங்கிய கடன்';

  @override
  String get debt_status_all_short => 'அனைத்தும்';

  @override
  String get debt_status_pending_short => 'நிலுவையில்';

  @override
  String get debt_status_settled_short => 'தீர்க்கப்பட்டது';

  @override
  String get debt_urgency_flexible_short => 'நெகிழ்வானது';

  @override
  String get debt_urgency_normal_short => 'சாதாரணமானது';

  @override
  String get debt_urgency_strict_short => 'கண்டிப்பானது';

  @override
  String get common_save_short => 'சேமி';

  @override
  String get common_cancel_short => 'ரத்து';

  @override
  String get common_done_short => 'முடிந்தது';

  @override
  String get txn_save_expense_short => 'செலவைச் சேமி';

  @override
  String get txn_save_income_short => 'வருமானத்தைச் சேமி';

  @override
  String get cat_save_button_short => 'வகையைச் சேமி';

  @override
  String get debt_btn_save_lent_short => 'கொடுத்த கடன் பதிவைச் சேமி';

  @override
  String get debt_btn_save_borrow_short => 'வாங்கிய கடன் பதிவைச் சேமி';

  @override
  String get debt_btn_record_settlement_short => 'தீர்வைப் பதிவுசெய்க';

  @override
  String get guest_modal_google_save_short => 'Google மூலம் சேமிக்கவும்';

  @override
  String get guest_modal_btn_save_account_short => 'கணக்கைச் சேமி';

  @override
  String get filtered_toggle_today_short => 'இன்று';

  @override
  String get filtered_toggle_this_month_short => 'இந்த மாதம்';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return '$total வரிசைகள் படிக்கப்பட்டன: $ready தயார், $duplicates நகல்கள், $errors பிழைகள், $skipped தவிர்க்கப்பட்டன';
  }

  @override
  String get csv_import_reconciliation_tap_hint =>
      'தவிர்க்கப்பட்ட வரிசைகள் மற்றும் காரணங்களைக் காண தட்டவும்';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return 'தவிர்க்கப்பட்ட வரிசைகள் ($count)';
  }

  @override
  String get csv_import_skipped_blank => 'காலியான வரிசை';

  @override
  String get csv_import_skipped_summary => 'சுருக்கம் அல்லது மொத்த வரிசை';

  @override
  String get csv_import_skipped_header => 'மீண்டும் வந்த தலைப்பு வரிசை';

  @override
  String get csv_import_skipped_preamble => 'அறிக்கை தலைப்பு வரி';

  @override
  String get csv_import_skipped_transfer =>
      'பரிமாற்றம் (இயல்பாக விலக்கப்பட்டது)';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வரிசைகளுக்கு வகை இல்லை, Other என இறக்குமதி செய்யப்படும்',
      one: '1 வரிசைக்கு வகை இல்லை, Other என இறக்குமதி செய்யப்படும்',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button =>
      'நிராகரிக்கப்பட்ட வரிசைகளைச் சேமி';

  @override
  String get csv_import_save_rejected_button_short => 'நிராகரித்தவை சேமி';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return '$count நிராகரிக்கப்பட்ட வரிசைகள் Downloads-ல் $fileName ஆகச் சேமிக்கப்பட்டன';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return 'இந்த $count வரிசைகளைச் செலவாகக் கருதுக';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return '$count செலவாக';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return 'இந்த $count வரிசைகளை வருமானமாகக் கருதுக';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return '$count வருமானமாக';
  }

  @override
  String get csv_import_no_transactions_found =>
      'இந்தக் கோப்பில் பரிவர்த்தனைகள் எதுவும் இல்லை.';

  @override
  String get csv_import_unclosed_quote_banner =>
      'மூடப்படாத மேற்கோள் கண்டறியப்பட்டது. இறக்குமதி செய்வதற்கு முன் பிழைப் பட்டியலைச் சரிபார்க்கவும்.';

  @override
  String get csv_import_intro_title => 'பரிவர்த்தனைகளை இறக்குமதி செய்';

  @override
  String get csv_import_intro_body =>
      'வங்கி/ஆப் CSV அல்லது Buddy ஏற்றுமதி கோப்புகளுடன் வேலை செய்யும். Excel கோப்புகளுக்கு முதலில் Save As > CSV செய்யவும்.';

  @override
  String get csv_import_choose_file_btn => 'கோப்பைத் தேர்ந்தெடு';

  @override
  String get csv_import_download_sample_btn => 'மாதிரி கோப்பைப் பதிவிறக்கு';

  @override
  String csv_import_sample_saved(String fileName) {
    return 'மாதிரி கோப்பு $fileName என சேமிக்கப்பட்டது';
  }

  @override
  String get csv_import_reading_file => 'கோப்பைப் படிக்கிறது…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பரிவர்த்தனைகள் கண்டறியப்பட்டன',
      one: '1 பரிவர்த்தனை கண்டறியப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => 'தயார்';

  @override
  String get csv_import_status_attention => 'கவனம் தேவை';

  @override
  String get csv_import_status_attention_short => 'கவனம்';

  @override
  String get csv_import_status_skipped => 'தவிர்க்கப்பட்டது';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return 'கண்டறியப்பட்டது: $delimiter, $dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => 'காற்புள்ளி பிரிப்பு';

  @override
  String get csv_import_delimiter_word_semicolon => 'அரைப்புள்ளி பிரிப்பு';

  @override
  String get csv_import_delimiter_word_tab => 'தாவல் பிரிப்பு';

  @override
  String get csv_import_delimiter_word_pipe => 'பைப் பிரிப்பு';

  @override
  String get csv_import_date_word_dmy => 'நாள்/மாதம்/ஆண்டு';

  @override
  String get csv_import_date_word_mdy => 'மாதம்/நாள்/ஆண்டு';

  @override
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  ) {
    return '$sample என்பது $currentDate என படிக்கப்படுகிறது. $alternateDate ஆக மாற்றவா?';
  }

  @override
  String get csv_import_switch_btn => 'மாற்று';

  @override
  String get csv_import_keep_btn => 'அப்படியே வை';

  @override
  String get csv_import_encoding_tie_question =>
      'சரியான எழுத்து வடிவத்தைத் தேர்ந்தெடுக்கவும்:';

  @override
  String get csv_import_match_title => 'நெடுவரிசைகளைப் பொருத்து';

  @override
  String get csv_import_match_subtitle =>
      'உங்கள் கோப்பில் உள்ள ஒவ்வொரு நெடுவரிசையும் என்னவென்று கூறவும்.';

  @override
  String get csv_import_match_continue => 'சுருக்கத்திற்குத் தொடரவும்';

  @override
  String csv_import_sample_values_label(String examples) {
    return 'மாதிரிகள்: $examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return 'இது $role';
  }

  @override
  String get csv_import_preview_top_title => 'பரிவர்த்தனை முன்னோட்டம்';

  @override
  String get csv_import_see_all => 'அனைத்தையும் பார்';

  @override
  String get csv_import_filter_all => 'அனைத்தும்';

  @override
  String get csv_import_zero_disabled_reason =>
      'இறக்குமதி செய்யத் தயாரான பரிவர்த்தனைகள் இல்லை';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count புதிய வகைகள் உருவாக்கப்படும்',
      one: '1 புதிய வகை உருவாக்கப்படும்',
      zero: 'அனைத்து வகைகளும் பொருந்தின',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other =>
      'பொருந்தாத அனைத்தையும் \'Other\'-ல் வை';

  @override
  String get csv_import_put_all_other_short => 'அனைத்தும் Other';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஏற்கனவே Buddy-ல் உள்ளன (தவிர்க்கப்பட்டன)',
      one: '1 ஏற்கனவே Buddy-ல் உள்ளது (தவிர்க்கப்பட்டது)',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => 'பரிவர்த்தனைகளைப் பார்';

  @override
  String get csv_import_overflow_not_right => 'சரியாகப் படிக்கவில்லையா?';

  @override
  String get csv_import_advanced_title => 'மேம்பட்ட விருப்பங்கள்';

  @override
  String get csv_import_fix_everything => 'முடிந்த அனைத்தையும் சரிசெய்';

  @override
  String get csv_import_fix_everything_short => 'அனைத்தும் சரிசெய்';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: '$fixed சிக்கல்கள் சரிசெய்யப்பட்டன',
      one: '1 சிக்கல் சரிசெய்யப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வரிசைகளின் வகை தெரியவில்லை',
      one: '1 வரிசையின் வகை தெரியவில்லை',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc =>
      'இவை செலவா, வருமானமா அல்லது தவிர்க்க வேண்டுமா எனத் தேர்ந்தெடுக்கவும்.';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வருமான வரிசைகளில் எதிர்மறைத் தொகை',
      one: '1 வருமான வரிசையில் எதிர்மறைத் தொகை',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc =>
      'எதிர்மறை வருமானம் பொதுவாக செலவாகும்.';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வரிசைகளில் தேதி தவறு',
      one: '1 வரிசையில் தேதி தவறு',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc =>
      'ஒரு தேதியைத் தேர்ந்தெடுக்கவும், முந்தைய சரியான தேதியைப் பயன்படுத்தவும் அல்லது தவிர்க்கவும்.';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வரிசைகளில் தொகை தவறு அல்லது 0',
      one: '1 வரிசையில் தொகை தவறு அல்லது 0',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc =>
      'தொகையை ஊகிக்க முடியாது. திருத்த தட்டவும் அல்லது தவிர்க்கவும்.';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வரிசைகளில் கூடுதல் நெடுவரிசைகள்',
      one: '1 வரிசையில் கூடுதல் நெடுவரிசைகள்',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc =>
      'குறிப்புகளில் உள்ள காற்புள்ளிகளால் கூடுதல் நெடுவரிசைகள் வரலாம்.';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வரிசைகளில் மூடப்படாத மேற்கோள்கள்',
      one: '1 வரிசையில் மூடப்படாத மேற்கோள்',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc =>
      'மூடப்படாத மேற்கோள் பல வரிகளை ஒன்றாக விழுங்கக்கூடும்.';

  @override
  String get csv_import_action_expense => 'செலவு';

  @override
  String get csv_import_action_income => 'வருமானம்';

  @override
  String get csv_import_action_skip_these => 'இவற்றைத் தவிர்க்கவும்';

  @override
  String get csv_import_action_treat_expense => 'செலவாகக் கருதுக';

  @override
  String get csv_import_action_pick_date => 'அனைத்திற்கும் தேதி தேர்ந்தெடு';

  @override
  String get csv_import_action_prev_date =>
      'முந்தைய சரியான தேதியைப் பயன்படுத்து';

  @override
  String get csv_import_action_merge_note => 'கூடுதல் உரையை குறிப்பில் சேர்';

  @override
  String get csv_import_action_skip_damaged =>
      'சேதமடைந்த பகுதியைத் தவிர்க்கவும்';

  @override
  String get csv_import_action_cancel_file => 'ரத்து செய்து கோப்பைச் சரிசெய்';

  @override
  String get csv_import_action_keep_skipped => 'தவிர்க்கப்பட்டதாக வை';

  @override
  String get csv_import_action_as_expense => 'செலவாக இறக்குமதி செய்';

  @override
  String get csv_import_action_as_income => 'வருமானமாக இறக்குமதி செய்';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count சிறிய மாற்றங்கள்',
      one: '1 சிறிய மாற்றம்',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பரிவர்த்தனையல்லாத வரிகள் தவிர்க்கப்பட்டன',
      one: '1 பரிவர்த்தனையல்லாத வரி தவிர்க்கப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => 'வரியைத் திருத்து';

  @override
  String get csv_import_edit_save_include => 'சேமித்து சேர்க்கவும்';

  @override
  String get csv_import_edit_amount_error => '0-க்கு மேல் தொகை உள்ளிடவும்';

  @override
  String get csv_import_sample_rows_hint => 'திருத்த எந்த வரியையும் தட்டவும்';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'கடைசி இறக்குமதி: $count பரிவர்த்தனைகள் ($date)',
      one: 'கடைசி இறக்குமதி: 1 பரிவர்த்தனை ($date)',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count மாற்றங்கள் ஒத்திசைக்க காத்திருக்கின்றன',
      one: '1 மாற்றம் ஒத்திசைக்க காத்திருக்கிறது',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count ஒத்திசைவு';
  }

  @override
  String get auth_pending_sync_title => 'ஒத்திசைக்கப்படாத மாற்றங்கள்';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count மாற்றங்கள் இன்னும் ஒத்திசைக்கப்படவில்லை. வெளியேறினால் அவை இழக்கப்படலாம்.',
      one:
          '1 மாற்றம் இன்னும் ஒத்திசைக்கப்படவில்லை. வெளியேறினால் அது இழக்கப்படலாம்.',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => 'காத்திரு';

  @override
  String get auth_pending_sync_sign_out_anyway => 'இருந்தாலும் வெளியேறு';

  @override
  String get auth_pending_sync_delete_anyway => 'இருந்தாலும் தொடரு';

  @override
  String get draft_restored_hint => 'வரைவு மீட்கப்பட்டது';

  @override
  String get draft_discard_btn => 'நீக்கு';

  @override
  String import_interrupted_title(int saved, int total) {
    return 'இறக்குமதி தடைபட்டது: $total-இல் $saved சேமிக்கப்பட்டது';
  }

  @override
  String get import_interrupted_continue => 'தொடரவும்';

  @override
  String get import_interrupted_undo => 'செயல்தவிர்';

  @override
  String get import_interrupted_keep => 'சேமித்ததை வைத்திரு';

  @override
  String get import_limit_disabled_msg =>
      'CSV இறக்குமதி தற்காலிகமாக முடக்கப்பட்டுள்ளது. பிறகு மீண்டும் முயற்சிக்கவும்.';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return 'மற்றொரு இறக்குமதியைத் தொடங்கும் முன் $seconds வினாடிகள் காத்திருக்கவும்.';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return 'இன்றைய இறக்குமதி வரம்பு ($used/$limit வரிசைகள்) முடிந்தது. நாளைக்காக நிலுவையில் சேமிக்கவா?';
  }

  @override
  String get import_limit_over_cap_title => 'பெரிய இறக்குமதியைப் பிரி';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return 'இப்போது $total-இல் $allowed வரிசைகளை மட்டுமே இறக்குமதி செய்ய முடியும் (இன்று $used/$dailyCap). $allowed இப்போது இறக்குமதி செய்து மீதி $remaining-ஐ நிலுவையில் வைக்கவா?';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return 'இப்போது $count இறக்குமதி செய்';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return 'நிலுவையில் சேமி ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return 'இன்றைய வரம்பு: $limit-இல் $remaining மீதி';
  }

  @override
  String settings_pending_import_title(int count) {
    return 'நிலுவையிலுள்ள CSV இறக்குமதி ($count)';
  }

  @override
  String get settings_pending_import_subtitle =>
      'மீதமுள்ள வரிசைகளைத் தொடர அல்லது நீக்க தட்டவும்';

  @override
  String get settings_pending_import_resume => 'இறக்குமதியைத் தொடரு';

  @override
  String get settings_pending_import_discard => 'நீக்கு';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return 'மீண்டும் ஏற்றுமதி செய்யும் முன் $seconds வினாடிகள் காத்திருக்கவும்.';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return '$deleted உருப்படிகள் நீக்கப்பட்டன ($remaining நீக்க முடியவில்லை — மீண்டும் முயற்சிக்க செயல்தவிர் என்பதைத் தட்டவும்).';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return 'கிளவுட் எழுதும் வரம்பு முடிந்தது. $saved சேமிக்கப்பட்டது; மீதமுள்ள வரிசைகள் உள்ளூரில் பாதுகாப்பாக உள்ளன.';
  }

  @override
  String get windowed_loading_older_transactions =>
      'பழைய பரிவர்த்தனைகள் ஏற்றப்படுகின்றன...';

  @override
  String get windowed_load_older_error =>
      'பழைய பரிவர்த்தனைகளை ஏற்ற முடியவில்லை.';

  @override
  String get windowed_retry_btn => 'மீண்டும் முயற்சி';

  @override
  String get windowed_search_older_btn => 'பழைய பரிவர்த்தனைகளைத் தேடு';

  @override
  String get windowed_search_older_desc =>
      'சமீபத்திய காலத்திற்கு முந்தைய பரிவர்த்தனைகளை ஏற்றவும்.';

  @override
  String get windowed_full_export_warn_title =>
      'முழு வரலாற்றையும் ஏற்றுமதி செய்யவா?';

  @override
  String get windowed_full_export_warn_body =>
      'சமீபத்திய காலத்திற்கு வெளியே உள்ள பழைய பரிவர்த்தனைகள் ஒருமுறை ஏற்றப்பட்டு இந்தச் சாதனத்தில் சேமிக்கப்படும்.';

  @override
  String get windowed_full_export_confirm_btn => 'அனைத்தையும் ஏற்றுமதி செய்';
}
