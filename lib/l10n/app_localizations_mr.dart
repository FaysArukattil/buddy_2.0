// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => 'सेव्ह करा';

  @override
  String get common_cancel => 'रद्द करा';

  @override
  String get common_delete => 'हटवा';

  @override
  String get common_edit => 'संपादित करा';

  @override
  String get common_done => 'झाले';

  @override
  String get common_ok => 'ठीक आहे';

  @override
  String get common_close => 'बंद करा';

  @override
  String get common_add => 'जोडा';

  @override
  String get common_back => 'मागे';

  @override
  String get common_loading => 'लोड होत आहे…';

  @override
  String get common_error => 'काहीतरी चूक झाली. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get common_retry => 'पुन्हा प्रयत्न करा';

  @override
  String get common_confirm => 'पुष्टी करा';

  @override
  String get lang_picker_title => 'भाषा निवडा';

  @override
  String get lang_picker_subtitle => 'तुम्ही हे सेटिंग्जमध्ये कधीही बदलू शकता.';

  @override
  String get lang_picker_continue => 'पुढे चालू ठेवा';

  @override
  String get settings_language => 'भाषा';

  @override
  String get settings_language_subtitle => 'अ‍ॅपची भाषा निवडा';

  @override
  String get settings_title => 'सेटिंग्ज';

  @override
  String get settings_subtitle => 'Buddy तुमच्या पद्धतीने वापरा';

  @override
  String get settings_chip_autodetect => 'ऑटो-डिटेक्ट';

  @override
  String get settings_chip_on => 'चालू';

  @override
  String get settings_chip_off => 'बंद';

  @override
  String get settings_chip_theme => 'थीम';

  @override
  String get settings_section_appearance => 'दिसणे';

  @override
  String get settings_section_currency_region => 'चलन आणि प्रदेश';

  @override
  String get settings_country_currency_title => 'देश आणि चलन';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol  (केवळ प्रदर्शनासाठी — रकमा रूपांतरित केल्या जात नाहीत)';
  }

  @override
  String get settings_non_india_tip_active =>
      'स्वयंचलित ट्रॅकिंगसाठी, तुमच्या बँक अ‍ॅपमध्ये व्यवहार सूचना चालू करा. Buddy त्यांना आपोआप ओळखेल.';

  @override
  String get settings_non_india_tip_pending =>
      'तुमच्या देशासाठी स्वयंचलित ओळख हळूहळू सुरू केली जात आहे. सध्या व्यवहार मॅन्युअली जोडा — तयार झाल्यावर ते सक्रिय होईल.';

  @override
  String get settings_section_home_balance => 'होम शिल्लक';

  @override
  String get settings_home_balance_debts_title =>
      'उसने देणे आणि कर्ज समाविष्ट करा';

  @override
  String get settings_home_balance_debts_sub_on =>
      'कर्ज तुमच्या शिलकीत मोजले जाते';

  @override
  String get settings_home_balance_debts_sub_off =>
      'कर्ज स्वतंत्रपणे ट्रॅक केले जाते';

  @override
  String get settings_section_smart_tracking => 'स्मार्ट ट्रॅकिंग';

  @override
  String get settings_smart_tracking_title => 'बँक सूचना ट्रॅक करा';

  @override
  String get settings_smart_tracking_subtitle => 'येणारे व्यवहार आपोआप नोंदवा';

  @override
  String get settings_battery_optimization_title =>
      'बॅटरी ऑप्टिमायझेशन बंद करा';

  @override
  String get settings_battery_optimization_subtitle =>
      'बॅकग्राउंडमध्ये ओळख विश्वसनीय ठेवते';

  @override
  String get settings_autostart_title => 'ऑटोस्टार्ट अ‍ॅक्सेस सक्षम करा';

  @override
  String get settings_autostart_subtitle =>
      'Vivo, Xiaomi, Oppo आणि Samsung वर आवश्यक आहे';

  @override
  String get settings_snack_auto_detect_enabled => 'ऑटो-डिटेक्शन सक्षम केले!';

  @override
  String get settings_snack_auto_detect_disabled => 'ऑटो-डिटेक्शन अक्षम केले';

  @override
  String settings_snack_error_toggle(String error) {
    return 'त्रुटी: $error';
  }

  @override
  String get settings_section_data => 'डेटा';

  @override
  String get settings_clear_today_title => 'आजचा डेटा साफ करा';

  @override
  String get settings_clear_today_subtitle => 'फक्त आज नोंदवलेले व्यवहार हटवा';

  @override
  String get settings_clear_today_dialog_title => 'आजचा डेटा साफ करायचा?';

  @override
  String get settings_clear_today_dialog_msg =>
      'यामुळे आजचे सर्व व्यवहार हटवले जातील. हे पूर्ववत करता येणार नाही.';

  @override
  String settings_snack_deleted_today(int count) {
    return 'आजचे $count व्यवहार हटवले';
  }

  @override
  String get settings_clear_month_title => 'या महिन्याचा डेटा साफ करा';

  @override
  String get settings_clear_month_subtitle =>
      'या महिन्यात नोंदवलेले व्यवहार हटवा';

  @override
  String get settings_clear_month_dialog_title =>
      'या महिन्याचा डेटा साफ करायचा?';

  @override
  String get settings_clear_month_dialog_msg =>
      'यामुळे या महिन्यातील सर्व व्यवहार हटवले जातील. हे पूर्ववत करता येणार नाही.';

  @override
  String settings_snack_deleted_month(int count) {
    return 'या महिन्यातील $count व्यवहार हटवले';
  }

  @override
  String get settings_clear_all_title => 'सर्व डेटा साफ करा';

  @override
  String get settings_clear_all_subtitle =>
      'प्रत्येक व्यवहार कायमचा मिटवून टाका';

  @override
  String get settings_clear_all_dialog_title => 'सर्व डेटा साफ करायचा?';

  @override
  String get settings_clear_all_dialog_msg =>
      'यामुळे सर्व व्यवहार कायमचे हटवले जातील. हे पूर्ववत करता येणार नाही.';

  @override
  String get settings_snack_all_data_cleared => 'सर्व डेटा साफ केला';

  @override
  String settings_undo_import_failed(String error) {
    return 'पूर्ववत करणे अयशस्वी: $error';
  }

  @override
  String get settings_section_help_support => 'मदत आणि सपोर्ट';

  @override
  String get settings_rate_play_title => 'Google Play वर रेटिंग द्या';

  @override
  String get settings_rate_play_subtitle =>
      'Play Store वर पुनरावलोकन आणि रेटिंग शेअर करा';

  @override
  String get settings_report_bug_title => 'बगची तक्रार करा';

  @override
  String get settings_report_bug_subtitle =>
      'समस्येचे तपशील थेट डेव्हलपरला ईमेल करा';

  @override
  String get settings_request_feature_title => 'नवीन वैशिष्ट्याची विनंती करा';

  @override
  String get settings_request_feature_subtitle =>
      'Buddy अधिक चांगले करण्यासाठी तुमच्या कल्पना शेअर करा';

  @override
  String get settings_buy_chai_title => 'डेव्हलपरसाठी चहा खरेदी करा ☕';

  @override
  String get settings_buy_chai_subtitle => 'Buddy च्या विकासास पाठिंबा द्या';

  @override
  String get settings_privacy_policy_title => 'गोपनीयता धोरण';

  @override
  String get settings_privacy_policy_subtitle =>
      'Buddy तुमचा डेटा आणि सूचना कशा सुरक्षित ठेवते';

  @override
  String get settings_terms_title => 'सेवा अटी';

  @override
  String get settings_terms_subtitle => 'अ‍ॅप्लिकेशनचे नियम व अटी';

  @override
  String get settings_section_account => 'खाते';

  @override
  String get settings_save_account_title => 'साइन इन करा / खाते सेव्ह करा';

  @override
  String get settings_save_account_subtitle =>
      'तुमचा सर्व अतिथी डेटा कायमस्वरूपी सुरक्षित ठेवा';

  @override
  String get settings_sign_out_title => 'साइन आउट करा';

  @override
  String get settings_sign_out_subtitle =>
      'तुमच्या खात्यातून सुरक्षितपणे साइन आउट करा';

  @override
  String get settings_delete_account_title => 'खाते हटवा';

  @override
  String get settings_delete_account_subtitle =>
      'खाते आणि क्लाउड डेटा कायमचा काढून टाका';

  @override
  String get settings_action_msg_wait => 'कृपया प्रतीक्षा करा...';

  @override
  String get settings_action_msg_wait_moment => 'कृपया थोडा वेळ थांबा...';

  @override
  String get settings_logout_dialog_title => 'लॉग आउट करायचे?';

  @override
  String get settings_logout_dialog_msg =>
      'तुमचा डेटा पाहण्यासाठी तुम्हाला पुन्हा साइन इन करावे लागेल.';

  @override
  String get settings_btn_logout => 'लॉग आउट करा';

  @override
  String get settings_action_msg_logging_out => 'लॉग आउट होत आहे...';

  @override
  String get settings_delete_account_dialog_title => 'खाते हटवायचे?';

  @override
  String get settings_delete_account_dialog_msg =>
      'यामुळे तुमचे खाते आणि तुमचा सर्व डेटा (व्यवहार, वर्गवाऱ्या, कर्जे, सेटिंग्ज) कायमचा हटवला जाईल. ही क्रिया पूर्ववत करता येणार नाही.';

  @override
  String get settings_action_msg_deleting => 'खाते हटवले जात आहे...';

  @override
  String get settings_snack_account_deleted => 'खाते यशस्वीरीत्या हटवले';

  @override
  String get settings_reauth_dialog_title => 'पडताळणी आवश्यक';

  @override
  String get settings_reauth_dialog_msg =>
      'तुमचे खाते हटवण्यासाठी Google ला ओळख पडताळणीची आवश्यकता आहे. तुम्ही आता Google सह पडताळणी करू इच्छिता का?';

  @override
  String get settings_btn_verify_delete => 'पडताळणी करा आणि हटवा';

  @override
  String get settings_snack_deletion_cancelled => 'खाते हटवणे रद्द केले.';

  @override
  String get settings_action_msg_verifying_identity => 'ओळख पडताळली जात आहे...';

  @override
  String get settings_snack_google_cancelled =>
      'Google पडताळणी रद्द केली. खाते हटवले गेले नाही.';

  @override
  String get settings_action_msg_verifying_password =>
      'पासवर्ड पडताळला जात आहे...';

  @override
  String get settings_snack_incorrect_password =>
      'चुकीचा पासवर्ड. खाते हटवले गेले नाही.';

  @override
  String get settings_btn_cancel => 'रद्द करा';

  @override
  String get settings_btn_delete => 'हटवा';

  @override
  String get settings_btn_confirm => 'पुष्टी करा';

  @override
  String get settings_type_delete_title => 'अंतिम पुष्टीकरण';

  @override
  String get settings_type_delete_prefix => 'टाइप करा ';

  @override
  String get settings_type_delete_keyword => 'DELETE';

  @override
  String get settings_type_delete_suffix =>
      ' तुमचे खाते आणि सर्व डेटा कायमचा काढून टाकण्यासाठी.';

  @override
  String get settings_type_delete_hint => 'DELETE';

  @override
  String get settings_btn_delete_forever => 'कायमचे हटवा';

  @override
  String get settings_password_dialog_title => 'पासवर्ड पुन्हा प्रविष्ट करा';

  @override
  String get settings_password_dialog_msg =>
      'सुरक्षेसाठी, खाते हटवण्याची पुष्टी करण्यासाठी कृपया तुमचा पासवर्ड पुन्हा प्रविष्ट करा.';

  @override
  String get settings_password_dialog_hint => 'पासवर्ड';

  @override
  String settings_footer_version(String version) {
    return 'Buddy $version';
  }

  @override
  String get settings_footer_tagline => 'सुलभ वैयक्तिक वित्तासाठी निर्मित';

  @override
  String get settings_export_csv => 'CSV निर्यात करा';

  @override
  String get settings_export_csv_subtitle =>
      'व्यवहार RFC-4180 CSV फाईलमध्ये निर्यात करा';

  @override
  String get csv_export_title => 'CSV निर्यात करा';

  @override
  String get csv_export_range_all => 'सर्व वेळ';

  @override
  String get csv_export_range_this_month => 'या महिन्यात';

  @override
  String get csv_export_range_custom => 'कस्टम तारीख श्रेणी';

  @override
  String get csv_export_select_range => 'तारीख श्रेणी निवडा';

  @override
  String get csv_export_empty =>
      'निर्यात करण्यासाठी कोणतेही व्यवहार आढळले नाहीत';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count व्यवहार यशस्वीरीत्या निर्यात केले',
      one: '1 व्यवहार यशस्वीरीत्या निर्यात केला',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject => 'Buddy व्यवहार निर्यात';

  @override
  String csv_export_share_text(int count) {
    return 'Buddy मधून $count व्यवहार निर्यात केले';
  }

  @override
  String get csv_export_saved_title => 'डाउनलोड्समध्ये सेव्ह केले';

  @override
  String csv_export_saved_message(String fileName) {
    return 'डाउनलोड्समध्ये $fileName म्हणून सेव्ह केले';
  }

  @override
  String get common_share => 'शेअर करा';

  @override
  String get settings_import_csv => 'CSV फाईल आयात करा';

  @override
  String get settings_import_csv_subtitle => 'CSV फाईलमधून व्यवहार आयात करा';

  @override
  String get csv_import_title => 'CSV आयात करा';

  @override
  String get csv_import_empty_file => 'निवडलेली फाईल रिकामी आहे.';

  @override
  String get csv_excel_file_unsupported =>
      'ही एक Excel फाईल आहे. ती उघडा आणि Save As > CSV वापरा, नंतर CSV आयात करा.';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return 'फाईलमध्ये $count ओळी आहेत, ज्या $max ओळींच्या सुरक्षित मर्यादेपेक्षा जास्त आहेत.';
  }

  @override
  String get csv_import_format => 'स्वरूप';

  @override
  String get csv_import_encoding => 'एन्कोडिंग';

  @override
  String get csv_import_delimiter => 'विभाजक';

  @override
  String get csv_import_date_format => 'तारीख स्वरूप';

  @override
  String get csv_import_format_autodetect => 'ऑटो-डिटेक्ट';

  @override
  String get csv_import_format_buddy => 'Buddy निर्यात';

  @override
  String get csv_import_format_other => 'इतर CSV फाईल';

  @override
  String get csv_import_format_generic => 'इतर CSV फाईल';

  @override
  String get csv_import_delimiter_comma => 'स्वल्पविराम (,)';

  @override
  String get csv_import_delimiter_semicolon => 'अर्धविराम (;)';

  @override
  String get csv_import_delimiter_tab => 'टॅब';

  @override
  String get csv_import_delimiter_pipe => 'पाईप (|)';

  @override
  String get csv_import_date_auto => 'स्वयंचलित';

  @override
  String get csv_import_date_day_first => 'DD/MM/YYYY';

  @override
  String get csv_import_date_month_first => 'MM/DD/YYYY';

  @override
  String get csv_import_encoding_utf8 => 'UTF-8';

  @override
  String get csv_import_encoding_windows1256 => 'Windows-1256 (अरबी)';

  @override
  String get csv_import_encoding_windows1252 => 'Windows-1252 (पाश्चात्य)';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count तयार',
      one: '1 तयार',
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
      other: '$count त्रुटी',
      one: '1 त्रुटी',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ट्रान्सफर वगळले',
      one: '1 ट्रान्सफर वगळले',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return 'वगळलेले डुप्लिकेट्स ($count)';
  }

  @override
  String get csv_import_duplicates_toggle => 'तरीही डुप्लिकेट्स आयात करा';

  @override
  String csv_import_transfers_title(int count) {
    return 'वगळलेले ट्रान्सफर्स ($count)';
  }

  @override
  String get csv_import_transfers_toggle => 'तरीही ट्रान्सफर्स आयात करा';

  @override
  String csv_import_errors_title(int count) {
    return 'त्रुटी असलेल्या ओळी ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return 'पूर्वावलोकन ($total पैकी पहिल्या $shown ओळी)';
  }

  @override
  String get csv_import_category_mapping_title => 'वर्गवारी मॅपिंग';

  @override
  String get csv_import_category_mapping_button => 'वर्गवाऱ्या मॅप करा';

  @override
  String get csv_import_category_mapping_subtitle =>
      'स्रोत वर्गवाऱ्या Buddy वर्गवाऱ्यांशी मॅप करा';

  @override
  String get csv_import_column_mapping_title => 'स्तंभ मॅपिंग';

  @override
  String get csv_import_change_columns_button => 'स्तंभ बदला';

  @override
  String get csv_import_column_col_date => 'तारीख';

  @override
  String get csv_import_column_col_time => 'वेळ';

  @override
  String get csv_import_column_col_amount => 'रक्कम';

  @override
  String get csv_import_column_col_income => 'उत्पन्न रक्कम';

  @override
  String get csv_import_column_col_expense => 'खर्च रक्कम';

  @override
  String get csv_import_column_col_type => 'प्रकार';

  @override
  String get csv_import_column_col_category => 'वर्गवारी';

  @override
  String get csv_import_column_col_note => 'नोंद';

  @override
  String get csv_import_column_col_wallet => 'वॉलेट / खाते (दुर्लक्षित)';

  @override
  String get csv_import_column_col_currency => 'चलन (दुर्लक्षित)';

  @override
  String get csv_import_column_col_ignore => 'दुर्लक्ष करा';

  @override
  String get csv_import_column_apply => 'स्तंभ मॅपिंग लागू करा';

  @override
  String get csv_import_column_required_error =>
      'कृपया तारीख आणि रक्कम (किंवा स्वतंत्र उत्पन्न/खर्च) स्तंभ निवडा';

  @override
  String csv_import_writes_count(int count) {
    return 'केल्या जाणाऱ्या नोंदी: $count';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count व्यवहार',
      one: '1 व्यवहार',
    );
    return 'आयात करा $_temp0';
  }

  @override
  String get csv_import_preview_mode_notice =>
      'आयात पूर्वावलोकन मोड (टप्पा B2). कोणताही डेटा लिहिला गेलेला नाही.';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return 'या फाईलमध्ये $count पाकिटे/खाती आहेत. सर्व व्यवहार तुमच्या एकाच Buddy खात्यामध्ये आयात केले जातील.';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return 'या फाईलमध्ये $count चलने आहेत. सर्व व्यवहार तुमच्या सध्याच्या चलनात आयात केले जातील.';
  }

  @override
  String csv_import_row_number(int number) {
    return 'ओळ $number';
  }

  @override
  String get csv_import_cat_mapping_expense_section => 'खर्च वर्गवाऱ्या';

  @override
  String get csv_import_cat_mapping_income_section => 'उत्पन्न वर्गवाऱ्या';

  @override
  String csv_import_cat_create_new(String name) {
    return 'नवीन \"$name\" तयार करा';
  }

  @override
  String get csv_import_cat_status_exact => 'तंतोतंत';

  @override
  String get csv_import_cat_status_alias => 'जुळले';

  @override
  String get csv_import_cat_status_unmatched => 'न जुळलेले';

  @override
  String get settings_undo_import => 'आयात पूर्ववत करा';

  @override
  String get settings_undo_import_subtitle =>
      'अलीकडील CSV आयात मागे घ्या आणि आयात केलेले व्यवहार काढून टाका';

  @override
  String get csv_import_progress_title => 'व्यवहार आयात करत आहे';

  @override
  String csv_import_progress_status(int completed, int total) {
    return '$total पैकी $completed व्यवहार आयात करत आहे...';
  }

  @override
  String get csv_import_progress_offline =>
      'या डिव्हाइसवर सेव्ह केले, ऑनलाइन आल्यावर सिंक होईल';

  @override
  String get csv_import_cancel_button => 'रद्द करा';

  @override
  String get csv_import_cancel_confirm_title => 'आयात रद्द करायची?';

  @override
  String get csv_import_cancel_confirm_message =>
      'तुम्हाला खात्री आहे की तुम्ही आयात थांबवू इच्छिता? आधीच सेव्ह केलेले कोणतेही व्यवहार तुमच्या खात्यात राहतील आणि ते पूर्ववत केले जाऊ शकतात.';

  @override
  String get csv_import_cancel_confirm_yes => 'आयात रद्द करा';

  @override
  String get csv_import_cancel_confirm_no => 'आयात सुरू ठेवा';

  @override
  String get csv_import_success_title => 'आयात पूर्ण झाली';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count व्यवहार यशस्वीरीत्या आयात केले',
      one: '1 व्यवहार यशस्वीरीत्या आयात केला',
    );
    return '$_temp0';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count व्यवहार',
      one: '1 व्यवहार',
    );
    return '$_temp0 स्थानिकरीत्या सेव्ह केले. ऑनलाइन आल्यावर सिंक होतील.';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आयात रद्द केली. $count व्यवहार सेव्ह केले.',
      one: 'आयात रद्द केली. 1 व्यवहार सेव्ह केला.',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_undo_action => 'पूर्ववत करा';

  @override
  String get csv_import_undo_title => 'आयात पूर्ववत करा';

  @override
  String get csv_import_undo_confirm_title => 'आयात केलेले व्यवहार हटवायचे?';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return 'तुम्हाला खात्री आहे की तुम्ही $date रोजी आयात केलेले $count व्यवहार हटवू इच्छिता? त्यामध्ये केलेले कोणतेही बदल कायमचे हटवले जातील.';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return 'या आयातीदरम्यान तयार केलेल्या न वापरलेल्या वर्गवाऱ्या देखील हटवा ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आयात केलेले व्यवहार यशस्वीरीत्या हटवले',
      one: '1 आयात केलेला व्यवहार यशस्वीरीत्या हटवला',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_undo_already_undone =>
      'हा आयात बॅच आधीच पूर्ववत केला गेला आहे';

  @override
  String get csv_import_no_batches_to_undo =>
      'पूर्ववत करण्यासाठी कोणतीही अलीकडील आयात उपलब्ध नाही';

  @override
  String get csv_import_select_batch_to_undo => 'पूर्ववत करण्यासाठी आयात निवडा';

  @override
  String get csv_import_quota_warning =>
      'मोठ्या आयातीमुळे दररोजचा Firebase कोटा मोठ्या प्रमाणात वापरला जाऊ शकतो';

  @override
  String get common_skip => 'वगळा';

  @override
  String get common_continue => 'पुढे चालू ठेवा';

  @override
  String get common_now => 'आता';

  @override
  String get common_just_now => 'आत्ताच';

  @override
  String get common_not_now => 'आता नको';

  @override
  String get auth_already_have_account => 'आधीच खाते आहे?  ';

  @override
  String get auth_sign_in => 'साइन इन करा';

  @override
  String get onboarding_step0_headline => 'तुमची भाषा निवडा';

  @override
  String get onboarding_step0_body =>
      'तुम्ही हे सेटिंग्जमध्ये कधीही बदलू शकता.';

  @override
  String get onboarding_step1_headline =>
      'तुम्ही कुठे राहता?\nतुमचे चलन निवडा.';

  @override
  String get onboarding_step1_body =>
      'ऑटो-ट्रॅकिंग आणि चलनाचे चिन्ह तुमच्या देशानुसार विशेषतः समायोजित केले जातील.';

  @override
  String get onboarding_step2_headline => 'तुमचा खर्च\nआपोआप नोंदवला जातो.';

  @override
  String get onboarding_step2_body =>
      'नेहमीप्रमाणे कोणत्याही बँकेने किंवा वॉलेटने पैसे द्या. Buddy पेमेंट सूचना ओळखते आणि तुमच्यासाठी ती नोंदवते.';

  @override
  String get onboarding_step3_headline => 'आम्ही तुमचे OTP\nकधीही वाचत नाही.';

  @override
  String get onboarding_step3_body =>
      'सूचना तुमच्या फोनवरच फिल्टर केल्या जातात. बँक OTP आणि वैयक्तिक चॅट्सकडे दुर्लक्ष केले जाते.';

  @override
  String onboarding_step4_headline(String symbol) {
    return 'प्रत्येक प्रो टूल.\nकायमचे ${symbol}0.';
  }

  @override
  String get onboarding_step4_body =>
      'हीटमॅप्स, वर्गवारी अंतर्दृष्टी आणि मित्रांची उधारी ट्रॅकिंग पहिल्या दिवसापासून उपलब्ध आहेत.';

  @override
  String get onboarding_step4_cta => 'मोफत ट्रॅकिंग सुरू करा';

  @override
  String get onboarding_footer_free_forever =>
      'कायम मोफत. जाहिराती नाहीत. पूर्णपणे खाजगी.';

  @override
  String get onboarding_permission_title => 'सूचना अ‍ॅक्सेसची अनुमती द्या';

  @override
  String get onboarding_permission_body =>
      'तुमचा खर्च नोंदवण्यासाठी Buddy तुमच्या फोनवरील बँक आणि UPI पेमेंट सूचना वाचते. OTP आणि वैयक्तिक चॅट्सकडे दुर्लक्ष केले जाते, आणि तुम्ही हे सेटिंग्जमध्ये कधीही बंद करू शकता.';

  @override
  String get onboarding_permission_allow => 'अनुमती द्या आणि पुढे जा';

  @override
  String get onboarding_stage_bank_alert => 'बँक सूचना';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return '$channel द्वारे $merchant ला $amount दिले';
  }

  @override
  String get onboarding_categorized_and_logged => 'वर्गीकृत आणि नोंदवले';

  @override
  String get onboarding_reading_alert => 'सूचना वाचत आहे…';

  @override
  String get onboarding_filter_active_title => 'ऑन-डिव्हाइस फिल्टर सक्रिय';

  @override
  String get onboarding_filter_active_subtitle =>
      'फक्त पेमेंट सूचना वापरल्या जातात. इतर काहीही नाही.';

  @override
  String get onboarding_sample_otp_title => 'तुमचा लॉगिन OTP 482910 आहे';

  @override
  String get onboarding_sample_otp_sub => 'OTP आणि पासवर्ड SMS';

  @override
  String get onboarding_badge_ignored => 'दुर्लक्षित';

  @override
  String get onboarding_sample_chat_title =>
      'अरे, आपण दुपारच्या जेवणासाठी भेटत आहोत का?';

  @override
  String get onboarding_sample_chat_sub => 'वैयक्तिक चॅट';

  @override
  String get onboarding_sample_bank_sub => 'पडताळलेली बँक व्यवहार सूचना';

  @override
  String get onboarding_badge_logged => 'नोंदवले';

  @override
  String get onboarding_tab_heatmaps => 'हीटमॅप्स';

  @override
  String get onboarding_tab_borrow_lend => 'उधार आणि कर्ज';

  @override
  String get onboarding_tab_categories => 'वर्गवाऱ्या';

  @override
  String onboarding_heatmap_title(String month) {
    return '$month खर्च हीटमॅप';
  }

  @override
  String get onboarding_heatmap_daily_avg => 'दैनिक सरासरी';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return 'कमाल ($monthShort 5)';
  }

  @override
  String get onboarding_debt_tracker_title => 'उधार आणि कर्ज ट्रॅकर';

  @override
  String get onboarding_sample_debt_sub => 'दिले • डिनर बिल वाटून घेतले';

  @override
  String get onboarding_sample_debt_due => '3 दिवसांत देय';

  @override
  String get onboarding_sample_debt_settle => '1-टॅप सेटल';

  @override
  String get onboarding_top_categories_title => 'शीर्ष खर्च वर्गवाऱ्या';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return 'एकूण $symbol$amount';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return 'एकूण रकमेच्या $pct% • $count व्यवहार';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return 'कायमचे ${symbol}0';
  }

  @override
  String get onboarding_no_subscriptions =>
      'सबस्क्रिप्शन नाही. जाहिराती नाहीत.';

  @override
  String get onboarding_pro_unlocked =>
      'प्रत्येक प्रो वैशिष्ट्य पहिल्या दिवसापासून अनलॉक.';

  @override
  String get onboarding_country_title => 'तुम्ही कुठे राहता?\nतुमचे चलन निवडा.';

  @override
  String get onboarding_country_search_hint => '195+ देश किंवा चलने शोधा...';

  @override
  String get onboarding_country_no_match => 'कोणताही जुळणारा देश आढळला नाही';

  @override
  String get onboarding_country_no_match_hint =>
      'वरील चिप्समध्ये \"इतर\" वर टॅप करा किंवा शब्दलेखन तपासा';

  @override
  String onboarding_country_private_badge(String symbol) {
    return '100% खाजगी • बँक लॉगिन नाही • कायमचे ${symbol}0';
  }

  @override
  String get onboarding_pride_title_in => 'अभिमानाने भारतासाठी सज्ज 🇮🇳';

  @override
  String get onboarding_pride_title_ae => 'UAE साठी अनुकूलित 🇦🇪';

  @override
  String get onboarding_pride_title_us => 'युनायटेड स्टेट्ससाठी निर्मित 🇺🇸';

  @override
  String get onboarding_pride_title_gb => 'युनायटेड किंगडमसाठी सज्ज 🇬🇧';

  @override
  String get onboarding_pride_title_sa =>
      'अभिमानाने सौदी अरेबियासाठी सज्ज 🇸🇦';

  @override
  String get onboarding_pride_title_ca => 'कॅनडासाठी सज्ज 🇨🇦';

  @override
  String get onboarding_pride_title_au => 'ऑस्ट्रेलियासाठी अनुकूलित 🇦🇺';

  @override
  String get onboarding_pride_title_sg => 'सिंगापूरसाठी सज्ज 🇸🇬';

  @override
  String get onboarding_pride_title_pk => 'पाकिस्तानसाठी सज्ज 🇵🇰';

  @override
  String get onboarding_pride_title_bd => 'बांगलादेशसाठी सज्ज 🇧🇩';

  @override
  String get onboarding_pride_title_ng => 'नायजेरियासाठी सज्ज 🇳🇬';

  @override
  String get onboarding_pride_title_ke => 'केनियासाठी सज्ज 🇰🇪';

  @override
  String get onboarding_pride_title_de => 'जर्मनीसाठी अनुकूलित 🇩🇪';

  @override
  String get onboarding_pride_title_fr => 'फ्रान्ससाठी अनुकूलित 🇫🇷';

  @override
  String get onboarding_pride_title_jp => 'जपानसाठी सज्ज 🇯🇵';

  @override
  String get onboarding_pride_title_br => 'ब्राझीलसाठी सज्ज 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return '$name $flag साठी सज्ज';
  }

  @override
  String get onboarding_pride_sub_in =>
      '₹ (INR) मध्ये UPI आणि 40+ भारतीय बँकांची स्वयंचलित ओळख';

  @override
  String get onboarding_pride_sub_ae =>
      'AED मध्ये ENBD, ADCB, FAB आणि कार्ड्सची स्वयंचलित ओळख';

  @override
  String get onboarding_pride_sub_us =>
      '\$ मध्ये Chase, BoA, Amex आणि Apple Pay ची स्वयंचलित ओळख';

  @override
  String get onboarding_pride_sub_gb =>
      '£ मध्ये Monzo, Barclays, Revolut आणि कार्ड्सची स्वयंचलित ओळख';

  @override
  String get onboarding_pride_sub_sa =>
      'SAR मध्ये Al Rajhi, SNB, Riyad आणि mada ची स्वयंचलित ओळख';

  @override
  String get onboarding_pride_sub_ca =>
      'CA\$ मध्ये RBC, TD, Scotiabank आणि Interac ची स्वयंचलित ओळख';

  @override
  String get onboarding_pride_sub_au =>
      'A\$ मध्ये CommBank, ANZ, NAB आणि कार्ड्सची स्वयंचलित ओळख';

  @override
  String get onboarding_pride_sub_sg =>
      'S\$ मध्ये DBS, OCBC, UOB आणि PayNow ची स्वयंचलित ओळख';

  @override
  String get onboarding_pride_sub_pk =>
      'Rs मध्ये HBL, Meezan, Raast आणि JazzCash ची स्वयंचलित ओळख';

  @override
  String get onboarding_pride_sub_bd =>
      '৳ मध्ये bKash, Nagad आणि स्थानिक बँकांची स्वयंचलित ओळख';

  @override
  String get onboarding_pride_sub_ng =>
      '₦ मध्ये GTBank, Access, Zenith आणि ट्रान्सफर्सची स्वयंचलित ओळख';

  @override
  String get onboarding_pride_sub_ke =>
      'KSh मध्ये M-PESA आणि केनियन बँक सूचनांची स्वयंचलित ओळख';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return '$symbol ($code) मध्ये 100% ऑन-डिव्हाइस खाजगी ट्रॅकिंग';
  }

  @override
  String get category_food_and_dining => 'अन्न आणि जेवण';

  @override
  String get category_groceries => 'किराणा माल';

  @override
  String get category_transport => 'वाहतूक';

  @override
  String get category_fuel => 'इंधन';

  @override
  String get category_gym_and_fitness => 'जिम आणि फिटनेस';

  @override
  String get category_medical => 'वैद्यकीय';

  @override
  String get category_education => 'शिक्षण';

  @override
  String get category_rent => 'घरभाडे';

  @override
  String get category_bills_and_utilities => 'बिले आणि उपयुक्तता';

  @override
  String get category_recharge => 'रिचार्ज';

  @override
  String get category_coffee => 'कॉफी';

  @override
  String get category_travel => 'प्रवास';

  @override
  String get category_party => 'पार्टी';

  @override
  String get category_gifts_and_charity => 'भेटवस्तू आणि दान';

  @override
  String get category_subscriptions => 'सबस्क्रिप्शन';

  @override
  String get category_local_food => 'स्थानिक खाद्यपदार्थ';

  @override
  String get category_wifi => 'वाय-फाय';

  @override
  String get category_lending => 'उसने देणे';

  @override
  String get category_salary => 'पगार';

  @override
  String get category_freelance => 'फ्रीलान्स';

  @override
  String get category_business => 'व्यवसाय';

  @override
  String get category_investment => 'गुंतवणूक';

  @override
  String get category_interest => 'व्याज';

  @override
  String get category_refund => 'परतावा';

  @override
  String get category_gift => 'भेट';

  @override
  String get category_cashback => 'कॅशबॅक';

  @override
  String get category_rental_income => 'भाडे उत्पन्न';

  @override
  String get category_borrowing => 'उसने घेणे';

  @override
  String get category_other => 'इतर';

  @override
  String get type_income => 'उत्पन्न';

  @override
  String get type_expense => 'खर्च';

  @override
  String onboarding_step_indicator(int current, int total) {
    return '$total पैकी पायरी $current';
  }

  @override
  String get auth_sign_in_button => 'साइन इन करा';

  @override
  String get auth_create_account => 'खाते तयार करा';

  @override
  String get auth_no_internet =>
      'इंटरनेट कनेक्शन नाही. कृपया तुमचे नेटवर्क तपासा.';

  @override
  String get auth_login_success => 'यशस्वीरीत्या लॉग इन केले!';

  @override
  String get auth_google_success => 'Google सह यशस्वीरीत्या साइन इन केले!';

  @override
  String get auth_sign_in_cancelled => 'साइन-इन रद्द केले';

  @override
  String get auth_guest_success => 'अतिथी म्हणून पुढे चालू ठेवत आहे';

  @override
  String get auth_enter_email_first =>
      'प्रथम वरील बॉक्समध्ये तुमचा ईमेल प्रविष्ट करा';

  @override
  String get auth_password_reset_sent =>
      'पासवर्ड रीसेट लिंक पाठवली! तुमचा इनबॉक्स तपासा.';

  @override
  String get auth_welcome_back => 'पुन्हा स्वागत आहे';

  @override
  String get auth_sign_in_subtitle => 'तुमच्या Buddy खात्यामध्ये साइन इन करा';

  @override
  String get auth_label_email_address => 'ईमेल पत्ता';

  @override
  String get auth_hint_email => 'तुमचा ईमेल प्रविष्ट करा ';

  @override
  String get auth_error_enter_email => 'कृपया तुमचा ईमेल प्रविष्ट करा';

  @override
  String get auth_error_valid_email => 'वैध ईमेल पत्ता प्रविष्ट करा';

  @override
  String get auth_label_password => 'पासवर्ड';

  @override
  String get auth_hint_password => 'तुमचा पासवर्ड प्रविष्ट करा';

  @override
  String get auth_error_enter_password => 'कृपया तुमचा पासवर्ड प्रविष्ट करा';

  @override
  String get auth_error_password_min_length =>
      'पासवर्ड किमान 6 अक्षरांचा असावा';

  @override
  String get auth_forgot_password => 'पासवर्ड विसरलात?';

  @override
  String get auth_signing_in => 'साइन इन होत आहे...';

  @override
  String get auth_or_continue_with => 'किंवा यासह पुढे जा';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => 'अतिथी';

  @override
  String get auth_dont_have_account => 'खाते नाही? ';

  @override
  String get auth_signup_success => 'खाते यशस्वीरीत्या तयार केले!';

  @override
  String get auth_signup_subtitle =>
      'तुमचे पैसे सहजपणे ट्रॅक करण्यास सुरुवात करा';

  @override
  String get auth_label_full_name => 'पूर्ण नाव';

  @override
  String get auth_hint_full_name => 'तुमचे पूर्ण नाव प्रविष्ट करा';

  @override
  String get auth_error_enter_name => 'कृपया तुमचे नाव प्रविष्ट करा';

  @override
  String get auth_error_name_min_length => 'नाव किमान 2 अक्षरांचे असावे';

  @override
  String get auth_hint_email_example => 'name@example.com';

  @override
  String get auth_hint_password_min => 'किमान 6 अक्षरे';

  @override
  String get auth_error_enter_password_signup =>
      'कृपया एक पासवर्ड प्रविष्ट करा';

  @override
  String get auth_label_confirm_password => 'पासवर्डची पुष्टी करा';

  @override
  String get auth_hint_confirm_password => 'तुमचा पासवर्ड पुन्हा प्रविष्ट करा';

  @override
  String get auth_error_confirm_password =>
      'कृपया तुमच्या पासवर्डची पुष्टी करा';

  @override
  String get auth_error_passwords_do_not_match => 'पासवर्ड जुळत नाहीत';

  @override
  String get auth_creating_account => 'खाते तयार होत आहे...';

  @override
  String get common_or => 'किंवा';

  @override
  String get auth_continue_with_google => 'Google सह पुढे जा';

  @override
  String get auth_already_have_account_prompt => 'आधीच खाते आहे? ';

  @override
  String get auth_explore_as_guest => 'साइन इन न करता अतिथी म्हणून वापरून पहा';

  @override
  String get auth_password_weak => 'कमकुवत (8+ अक्षरे आणि अंक वापरा)';

  @override
  String get auth_password_good => 'चांगला पासवर्ड';

  @override
  String get auth_password_strong => 'मजबूत पासवर्ड';

  @override
  String get auth_password_min_chars => 'किमान 6 अक्षरे';

  @override
  String get auth_trust_encryption =>
      '256-बिट AES एन्क्रिप्शन  •  ऑफलाइन-फर्स्ट  •  खाजगी';

  @override
  String get auth_trust_consent =>
      'तुमचा आर्थिक डेटा तुमच्या संमतीशिवाय कधीही तुमचे डिव्हाइस सोडत नाही.';

  @override
  String get date_today => 'आज';

  @override
  String get date_yesterday => 'काल';

  @override
  String get home_greeting_morning => 'शुभ प्रभात,';

  @override
  String get home_greeting_afternoon => 'शुभ दुपार,';

  @override
  String get home_greeting_evening => 'शुभ संध्याकाळ,';

  @override
  String get home_balance_label => 'शिल्लक';

  @override
  String get home_monthly_income_label => 'मासिक उत्पन्न';

  @override
  String get home_monthly_expenses_label => 'मासिक खर्च';

  @override
  String get home_tab_balance => 'शिल्लक';

  @override
  String get home_tab_income => 'उत्पन्न';

  @override
  String get home_tab_expense => 'खर्च';

  @override
  String get home_badge_net_available => 'निव्वळ उपलब्ध';

  @override
  String get home_badge_deficit => 'या महिन्यात तूट';

  @override
  String get home_badge_received => 'या महिन्यात एकूण प्राप्त';

  @override
  String get home_badge_spent => 'या महिन्यात एकूण खर्च';

  @override
  String get home_badge_debts_excluded => 'कर्ज वगळले';

  @override
  String get home_header_recent_income => 'अलीकडील उत्पन्न';

  @override
  String get home_header_recent_expenses => 'अलीकडील खर्च';

  @override
  String get home_header_recent_transactions => 'अलीकडील व्यवहार';

  @override
  String get home_header_history => 'इतिहास';

  @override
  String get home_empty_income_title => 'कोणतेही उत्पन्न व्यवहार नाहीत';

  @override
  String get home_empty_expenses_title => 'कोणतेही खर्च व्यवहार नाहीत';

  @override
  String get home_empty_transactions_title => 'अजून कोणतेही व्यवहार नाहीत';

  @override
  String get home_empty_income_sub => 'उत्पन्न व्यवहार जोडण्यासाठी टॅप करा';

  @override
  String get home_empty_expenses_sub => 'खर्च व्यवहार जोडण्यासाठी टॅप करा';

  @override
  String get home_empty_transactions_sub =>
      'तुमचा पहिला व्यवहार जोडण्यासाठी टॅप करा';

  @override
  String get home_cta_view_all_income => 'इतिहासामध्ये सर्व उत्पन्न पहा';

  @override
  String get home_cta_view_all_expenses => 'इतिहासामध्ये सर्व खर्च पहा';

  @override
  String get home_cta_view_all_transactions => 'इतिहासामध्ये सर्व व्यवहार पहा';

  @override
  String get home_prompt_active_snackbar =>
      'ऑटो-ट्रॅकिंग सक्रिय आहे! बँक आणि UPI SMS आपोआप नोंदवले जातील.';

  @override
  String get home_prompt_title => 'ऑटो-ट्रॅकिंग चालू करायचे?';

  @override
  String get home_prompt_desc =>
      'Buddy बँक आणि UPI सूचना सुरक्षितपणे वाचून तुमचे खर्च आपोआप ट्रॅक करू शकते, जेणेकरून तुम्हाला ते मॅन्युअली नोंदवावे लागणार नाहीत.';

  @override
  String get home_prompt_f1_title => 'झटपट आणि त्रासमुक्त';

  @override
  String get home_prompt_f1_desc =>
      'GPay, PhonePe, Paytm आणि SMS वरून खर्च आपोआप नोंदवते';

  @override
  String get home_prompt_f2_title => '100% खाजगी आणि डिव्हाइसवर';

  @override
  String get home_prompt_f2_desc =>
      'सूचना स्थानिक पातळीवर वाचल्या जातात. कोणताही SMS डेटा कधीही तुमचे डिव्हाइस सोडत नाही';

  @override
  String get home_prompt_f3_title => 'कधीही पूर्ण नियंत्रण';

  @override
  String get home_prompt_f3_desc =>
      'तुम्हाला हवे तेव्हा सेटिंग्जमध्ये थांबवा किंवा बंद करा';

  @override
  String get home_prompt_enable_snackbar =>
      'ऑटो-ट्रॅकिंग सुरू करण्यासाठी सूचना अ‍ॅक्सेस सेटिंग्जमध्ये \"Buddy\" सक्षम करा!';

  @override
  String get home_prompt_btn_turn_on => 'ऑटो-ट्रॅकिंग चालू करा';

  @override
  String get home_prompt_btn_maybe_later => 'कदाचित नंतर';

  @override
  String get txn_edit_title => 'व्यवहार संपादित करा';

  @override
  String get txn_new_title => 'नवीन व्यवहार';

  @override
  String get txn_record_expense_subtitle => 'तुम्ही केलेला खर्च नोंदवा';

  @override
  String get txn_record_income_subtitle => 'तुम्हाला मिळालेले उत्पन्न नोंदवा';

  @override
  String get txn_amount_label => 'रक्कम';

  @override
  String get txn_category_label => 'वर्गवारी';

  @override
  String get txn_note_optional_label => 'नोंद (पर्यायी)';

  @override
  String get txn_date_label => 'तारीख';

  @override
  String get txn_note_hint => 'उदा., मित्रांसोबत जेवण, किराणा माल...';

  @override
  String txn_view_all_categories(int count) {
    return 'सर्व पहा ($count)';
  }

  @override
  String txn_more_count(int count) {
    return 'अधिक ($count)';
  }

  @override
  String get txn_category_selected => 'निवडलेले';

  @override
  String get txn_more_categories => 'अधिक वर्गवाऱ्या';

  @override
  String txn_more_options_count(int count) {
    return '+$count अधिक पर्याय';
  }

  @override
  String get txn_view_all_category_options => 'सर्व वर्गवारी पर्याय पहा';

  @override
  String get txn_expense_categories_title => 'खर्च वर्गवाऱ्या';

  @override
  String get txn_income_categories_title => 'उत्पन्न वर्गवाऱ्या';

  @override
  String txn_categories_available(int count) {
    return '$count वर्गवाऱ्या उपलब्ध';
  }

  @override
  String get txn_search_categories_hint => 'वर्गवाऱ्या शोधा...';

  @override
  String get txn_no_categories_found => 'कोणतीही वर्गवारी आढळली नाही';

  @override
  String get txn_delete_category_title => 'वर्गवारी हटवायची?';

  @override
  String txn_delete_category_confirm(String name) {
    return 'तुम्हाला खात्री आहे की तुम्ही \"$name\" हटवू इच्छिता?\n\nया वर्गवारीतील विद्यमान व्यवहार कायम राहतील, परंतु ही वर्गवारी तुमच्या सूचीमधून काढून टाकली जाईल.';
  }

  @override
  String txn_category_deleted(String name) {
    return 'वर्गवारी \"$name\" हटवली';
  }

  @override
  String txn_delete_category_error(String error) {
    return 'वर्गवारी हटवण्यात अयशस्वी: $error';
  }

  @override
  String get txn_update_expense => 'खर्च अपडेट करा';

  @override
  String get txn_update_income => 'उत्पन्न अपडेट करा';

  @override
  String get txn_save_expense => 'खर्च सेव्ह करा';

  @override
  String get txn_save_income => 'उत्पन्न सेव्ह करा';

  @override
  String get txn_error_enter_amount => 'कृपया रक्कम प्रविष्ट करा';

  @override
  String get txn_error_valid_amount => 'कृपया वैध रक्कम प्रविष्ट करा';

  @override
  String get txn_error_select_category => 'कृपया वर्गवारी निवडा';

  @override
  String get txn_updated_online => 'व्यवहार अपडेट केला!';

  @override
  String get txn_updated_offline =>
      'व्यवहार स्थानिक पातळीवर अपडेट केला! (ऑनलाइन आल्यावर सिंक होईल)';

  @override
  String get txn_saved_online => 'व्यवहार सेव्ह केला!';

  @override
  String get txn_saved_offline =>
      'व्यवहार स्थानिक पातळीवर सेव्ह केला! (ऑनलाइन आल्यावर सिंक होईल)';

  @override
  String get txn_save_failed =>
      'सेव्ह करण्यात अयशस्वी. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get cat_create_title => 'वर्गवारी तयार करा';

  @override
  String get cat_add_custom_expense => 'कस्टम खर्च वर्गवारी जोडा';

  @override
  String get cat_add_custom_income => 'कस्टम उत्पन्न वर्गवारी जोडा';

  @override
  String get cat_preview_default => 'वर्गवारी पूर्वावलोकन';

  @override
  String get cat_expense_custom_subtitle => 'खर्च • कस्टम वर्गवारी';

  @override
  String get cat_income_custom_subtitle => 'उत्पन्न • कस्टम वर्गवारी';

  @override
  String get cat_preview_badge => 'पूर्वावलोकन';

  @override
  String get cat_name_label => 'वर्गवारीचे नाव';

  @override
  String get cat_name_hint => 'उदा., स्टारबक्स, पुस्तके, जिम';

  @override
  String get cat_color_label => 'वर्गवारीचा रंग';

  @override
  String get cat_choose_icon_label => 'चिन्ह निवडा';

  @override
  String get cat_save_button => 'वर्गवारी सेव्ह करा';

  @override
  String cat_added_success(String name) {
    return 'वर्गवारी \"$name\" जोडली';
  }

  @override
  String get detail_appbar_title => 'व्यवहार तपशील';

  @override
  String get detail_subtitle_income => 'उत्पन्न • Buddy मध्ये नोंदवले';

  @override
  String get detail_subtitle_expense => 'खर्च • Buddy मध्ये नोंदवले';

  @override
  String get detail_badge_auto => 'ऑटो';

  @override
  String get detail_total_income_received => 'प्राप्त एकूण उत्पन्न';

  @override
  String get detail_total_amount_spent => 'खर्च केलेली एकूण रक्कम';

  @override
  String get detail_recorded_in_buddy => 'Buddy मध्ये नोंदवले';

  @override
  String get detail_meta_time_label => 'वेळ';

  @override
  String get detail_meta_time_subvalue => 'नोंदवलेली वेळ';

  @override
  String get detail_meta_category_subvalue => 'वर्गीकरण';

  @override
  String get detail_meta_id_label => 'व्यवहार आयडी';

  @override
  String get detail_meta_id_subvalue => 'सिस्टम संदर्भ';

  @override
  String get detail_entry_source_header => 'नोंद स्रोत';

  @override
  String get detail_source_manual_name => 'मॅन्युअल नोंद';

  @override
  String get detail_source_manual_sub => 'Buddy मध्ये मॅन्युअली तयार केले';

  @override
  String get detail_source_manual_badge => 'मॅन्युअल';

  @override
  String get detail_source_bank_sms => 'बँक SMS';

  @override
  String get detail_source_smart_auto => 'स्मार्ट ऑटो-डिटेक्शन';

  @override
  String get detail_source_auto_payment => 'आपोआप ओळखलेले पेमेंट';

  @override
  String get detail_source_auto_bank_alert => 'आपोआप ओळखलेली बँक सूचना';

  @override
  String get detail_source_smart_sms => 'स्मार्ट SMS ओळख';

  @override
  String get detail_source_auto_sms => 'SMS द्वारे आपोआप ओळखलेले';

  @override
  String get detail_source_auto_generic => 'आपोआप ओळखलेले';

  @override
  String get detail_source_auto_app => 'आपोआप ओळखलेले अ‍ॅप';

  @override
  String get detail_source_auto_card => 'आपोआप ओळखलेले कार्ड/पेमेंट';

  @override
  String get detail_notes_and_remarks => 'नोंदी आणि टिप्पण्या';

  @override
  String get detail_open_receipt => 'पावती उघडा';

  @override
  String get detail_sheet_title => 'पावती आणि निर्यात';

  @override
  String get detail_sheet_subtitle => 'डिजिटल PDF स्टेटमेंट तयार आहे';

  @override
  String get detail_action_open_title => 'दस्तऐवज उघडा';

  @override
  String get detail_action_open_sub =>
      'तुमच्या डिव्हाइसवर उच्च दर्जाची पावती पहा';

  @override
  String get detail_action_share_title => 'PDF पावती शेअर करा';

  @override
  String get detail_action_share_sub =>
      'WhatsApp, मेल, टेलिग्राम किंवा AirDrop द्वारे पाठवा';

  @override
  String get detail_action_print_title => 'पावती प्रिंट करा';

  @override
  String get detail_action_print_sub =>
      'कनेक्ट केलेल्या वायरलेस प्रिंटरवर पाठवा';

  @override
  String get detail_delete_title => 'व्यवहार हटवायचा?';

  @override
  String get detail_delete_confirm =>
      'तुम्हाला खात्री आहे की तुम्ही हा व्यवहार हटवू इच्छिता? ही क्रिया पूर्ववत करता येणार नाही.';

  @override
  String detail_pdf_error(String error) {
    return 'PDF तयार करण्यात त्रुटी: $error';
  }

  @override
  String get filtered_title_all => 'सर्व व्यवहार';

  @override
  String get filtered_title_income => 'उत्पन्न व्यवहार';

  @override
  String get filtered_title_expense => 'खर्च व्यवहार';

  @override
  String get filtered_toggle_today => 'आज';

  @override
  String get filtered_toggle_this_month => 'या महिन्यात';

  @override
  String get filtered_total_label => 'एकूण';

  @override
  String get filtered_empty_all => 'कोणतेही व्यवहार नाहीत';

  @override
  String get filtered_empty_income => 'कोणतेही उत्पन्न व्यवहार नाहीत';

  @override
  String get filtered_empty_expense => 'कोणतेही खर्च व्यवहार नाहीत';

  @override
  String filtered_empty_for_date(String date) {
    return '$date साठी';
  }

  @override
  String get stats_appbar_title => 'आकडेवारी';

  @override
  String get stats_pdf_no_txns => 'या कालावधीसाठी कोणतेही व्यवहार आढळले नाहीत';

  @override
  String get stats_report_daily => 'दैनिक अहवाल';

  @override
  String get stats_report_weekly => 'साप्ताहिक अहवाल';

  @override
  String get stats_report_monthly => 'मासिक अहवाल';

  @override
  String get stats_report_yearly => 'वार्षिक अहवाल';

  @override
  String get stats_report_ready => 'अहवाल तयार आहे';

  @override
  String get stats_pdf_open => 'PDF उघडा';

  @override
  String get stats_pdf_share => 'PDF शेअर करा';

  @override
  String get stats_pdf_print => 'PDF प्रिंट करा';

  @override
  String get stats_picker_select_day => 'दिवस निवडा';

  @override
  String get stats_picker_select_week => 'आठवडा निवडा';

  @override
  String get stats_picker_select_month => 'महिना निवडा';

  @override
  String get stats_picker_select_year => 'वर्ष निवडा';

  @override
  String get stats_this_week => 'या आठवड्यात';

  @override
  String get stats_last_week => 'गेल्या आठवड्यात';

  @override
  String get stats_period_day => 'दिवस';

  @override
  String get stats_period_week => 'आठवडा';

  @override
  String get stats_period_month => 'महिना';

  @override
  String get stats_period_year => 'वर्ष';

  @override
  String get stats_mode_chart => 'चार्ट';

  @override
  String get stats_mode_calendar => 'कॅलेंडर';

  @override
  String get stats_total_spent => 'एकूण खर्च';

  @override
  String get stats_total_earned => 'एकूण कमाई';

  @override
  String stats_pct_of_total(String pct) {
    return 'एकूण रकमेच्या $pct%';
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
      other: '$countString वर्गवाऱ्या',
      one: '1 वर्गवारी',
    );
    return '$_temp0';
  }

  @override
  String get stats_compare_yesterday => 'काल';

  @override
  String get stats_compare_last_week => 'गेल्या आठवड्यात';

  @override
  String get stats_compare_last_month => 'गेल्या महिन्यात';

  @override
  String get stats_compare_last_year => 'गेल्या वर्षी';

  @override
  String stats_reset_filter(String name) {
    return 'रीसेट: $name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '$period च्या तुलनेत $pct%';
  }

  @override
  String get stats_tap_slice_to_filter => 'फिल्टर करण्यासाठी भागावर टॅप करा';

  @override
  String get stats_no_txns_today => 'आजसाठी कोणतेही व्यवहार नोंदवले नाहीत';

  @override
  String stats_nothing_recorded(String range) {
    return '$range साठी काहीही नोंदवले नाही';
  }

  @override
  String get stats_category_breakdown => 'वर्गवारी तपशील';

  @override
  String get stats_reset => 'रीसेट करा';

  @override
  String get stats_peak_none => 'काहीही नाही';

  @override
  String get stats_avg_txn => 'सरासरी / व्यवहार';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आज $countString व्यवहार',
      one: 'आज 1 व्यवहार',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => 'मासिक सरासरी';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString सक्रिय महिने',
      one: '1 सक्रिय महिना',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => 'दैनिक सरासरी';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString सक्रिय दिवस',
      one: '1 सक्रिय दिवस',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => 'कमाल खर्च';

  @override
  String get stats_peak_income => 'कमाल उत्पन्न';

  @override
  String stats_peak_label(String label) {
    return 'कमाल · $label';
  }

  @override
  String get stats_no_activity => 'कोणतीही हालचाल नाही';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString व्यवहार',
      one: '1 व्यवहार',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => 'येथे कोणताही खर्च नाही';

  @override
  String get stats_empty_title_income => 'येथे कोणतेही उत्पन्न नाही';

  @override
  String get stats_empty_sub =>
      'दुसरा कालावधी पाहण्यासाठी वरील बाणांचा वापर करा.';

  @override
  String get stats_no_txns_found => 'कोणतेही व्यवहार आढळले नाहीत.';

  @override
  String get debt_snack_separate_on =>
      'स्वतंत्र मोड चालू: थकबाकी तुमच्या मुख्य वॉलेट शिलकीवर परिणाम करणार नाही';

  @override
  String get debt_snack_separate_off =>
      'एकत्रित मोड: थकबाकी तुमच्या मुख्य वॉलेट शिलकीमध्ये जोडली जाते';

  @override
  String get debt_title => 'उधार आणि कर्ज';

  @override
  String get debt_subtitle => 'मित्रांची थकबाकी, कर्जे आणि परतफेड ट्रॅक करा';

  @override
  String get debt_separate_toggle => 'स्वतंत्र';

  @override
  String get debt_hero_net_balance => 'निव्वळ शिल्लक';

  @override
  String get debt_hero_to_receive_lent => 'मिळणे बाकी (उसने दिले)';

  @override
  String get debt_hero_to_pay_borrowed => 'देणे बाकी (उसने घेतले)';

  @override
  String get debt_hero_all_settled => 'सर्व चुकता झाले';

  @override
  String get debt_hero_you_are_owed_net => 'तुम्हाला एकूण येणे आहे';

  @override
  String get debt_hero_you_owe_net => 'तुम्हाला एकूण देणे आहे';

  @override
  String get debt_hero_no_pending_dues => 'कोणतीही प्रलंबित थकबाकी नाही';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString येणे बाकी',
      one: '1 येणे बाकी',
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
      other: '$countString देणे बाकी',
      one: '1 देणे बाकी',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => 'येणे बाकी';

  @override
  String get debt_tab_to_pay => 'देणे बाकी';

  @override
  String get debt_sync_dialog_title => 'थकबाकी स्वतंत्र ठेवायची?';

  @override
  String get debt_sync_dialog_subtitle =>
      'वैयक्तिक उसने देणे व घेणे यांमुळे तुमच्या मुख्य वॉलेटची शिल्लक बदलायची की नाही ते निवडा.';

  @override
  String get debt_sync_keep_separate => 'स्वतंत्र ठेवा';

  @override
  String get debt_sync_on_desc => 'चालू: थकबाकी फक्त याच टॅबमध्ये राहील';

  @override
  String get debt_sync_off_desc =>
      'बंद (डीफॉल्ट): थकबाकी तुमच्या वॉलेट शिलकीत जोडली जाईल';

  @override
  String get debt_sync_bullet1_title => 'जेव्हा बंद असेल (डीफॉल्ट — एकत्रित)';

  @override
  String get debt_sync_bullet1_desc =>
      'मित्रांकडून येणारे पैसे तुमच्या एकूण शिलकीत जोडले जातात. इतरांना देणे असलेले पैसे वजा केले जातात. दोन्ही होम आणि आकडेवारीमध्ये दिसतात.';

  @override
  String get debt_sync_bullet2_title => 'जेव्हा चालू असेल (स्वतंत्र)';

  @override
  String get debt_sync_bullet2_desc =>
      'उधार आणि कर्ज फक्त याच टॅबमध्ये राहते. तुमची मुख्य वॉलेट शिल्लक आणि आकडेवारी मित्रांच्या थकबाकीकडे पूर्णपणे दुर्लक्ष करेल.';

  @override
  String get debt_sync_bullet3_title => 'तुमच्या खात्यात सुरक्षित';

  @override
  String get debt_sync_bullet3_desc =>
      'अ‍ॅप रीस्टार्ट किंवा पुन्हा इन्स्टॉल केल्यावरही तुमची निवड आपोआप लक्षात ठेवली जाते.';

  @override
  String get debt_sync_got_it => 'समजले';

  @override
  String get debt_status_all => 'सर्व';

  @override
  String get debt_status_pending => 'प्रलंबित';

  @override
  String get debt_status_settled => 'चुकता';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return 'वेळेवर भरले ($date)';
  }

  @override
  String get debt_status_paid_on_time => 'वेळेवर भरले';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return '$days दिवस उशिरा भरले ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return '$days दिवस उशिरा भरले';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return '$date रोजी चुकता केले';
  }

  @override
  String get debt_status_settled_alone => 'चुकता';

  @override
  String get debt_status_due_today => 'आज देय आहे!';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिवस थकीत',
      one: '1 दिवस थकीत',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => 'उद्या देय आहे';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिवसांत देय',
      one: '1 दिवसात देय',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => 'मित्र (उसने दिले)';

  @override
  String get debt_fallback_friend_borrowed => 'मित्र (उसने घेतले)';

  @override
  String debt_given_on_date(String date) {
    return '$date रोजी दिले';
  }

  @override
  String debt_taken_on_date(String date) {
    return '$date रोजी घेतले';
  }

  @override
  String get debt_repayment_progress => 'परतफेड प्रगती';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '$percent% • $total पैकी $paid भरले';
  }

  @override
  String debt_repay_date(String date) {
    return 'परतफेड: $date';
  }

  @override
  String get debt_action_remind => 'आठवण करा';

  @override
  String get debt_action_settle => 'चुकता करा';

  @override
  String get debt_action_repay => 'परतफेड करा';

  @override
  String get debt_action_reopen => 'पुन्हा उघडा';

  @override
  String get debt_empty_filtered_title => 'कोणतेही जुळणारे रेकॉर्ड नाहीत';

  @override
  String get debt_empty_title => 'अद्याप कोणतेही उसने किंवा कर्ज रेकॉर्ड नाहीत';

  @override
  String get debt_empty_filtered_subtitle => 'वरील वेगळा फिल्टर निवडून पहा';

  @override
  String get debt_empty_subtitle =>
      'मित्रांना पैसे उसने द्या किंवा तुमच्यावरील देणी ट्रॅक करा.\nस्वयंचलित खर्च आणि उत्पन्न ट्रॅकिंग आधीपासून उपलब्ध!';

  @override
  String get debt_empty_show_all => 'सर्व रेकॉर्ड दाखवा';

  @override
  String get debt_empty_add_first => 'पहिले रेकॉर्ड जोडा';

  @override
  String get debt_tab_lent => 'उसने दिले';

  @override
  String get debt_tab_borrowed => 'उसने घेतले';

  @override
  String get debt_sheet_edit_title => 'थकबाकी नोंद संपादित करा';

  @override
  String get debt_sheet_new_lent_title => 'नवीन उसने दिले नोंद';

  @override
  String get debt_sheet_new_borrow_title => 'नवीन उसने घेतले नोंद';

  @override
  String get debt_sheet_lent_sub => 'नंतर परत घेण्यासाठी दिलेले पैसे नोंदवा';

  @override
  String get debt_sheet_borrow_sub =>
      'नंतर परतफेड करण्यासाठी उसने घेतलेले पैसे नोंदवा';

  @override
  String get debt_contact_select_title => 'मागील संपर्क निवडा';

  @override
  String get debt_contact_search_hint => 'संपर्काचे नाव शोधा...';

  @override
  String get debt_contact_empty => 'कोणताही संपर्क आढळला नाही';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बाकी नोंदी',
      one: '1 बाकी नोंद',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => 'परतफेड तारीख';

  @override
  String get debt_date_lent => 'उसने दिल्याची तारीख';

  @override
  String get debt_date_borrowed => 'उसने घेतल्याची तारीख';

  @override
  String get debt_error_enter_valid_amount => 'कृपया वैध रक्कम प्रविष्ट करा';

  @override
  String get debt_error_enter_contact => 'कृपया संपर्काचे नाव प्रविष्ट करा';

  @override
  String get debt_snack_updated_offline =>
      'नोंद स्थानिक पातळीवर अपडेट केली! (ऑनलाइन आल्यावर सिंक होईल)';

  @override
  String get debt_snack_saved_offline =>
      'नोंद स्थानिक पातळीवर सेव्ह केली! (ऑनलाइन आल्यावर सिंक होईल)';

  @override
  String get debt_snack_updated => 'नोंद अपडेट केली!';

  @override
  String get debt_snack_lent_saved => 'उसने दिले नोंद सेव्ह केली!';

  @override
  String get debt_snack_borrow_saved => 'उसने घेतले नोंद सेव्ह केली!';

  @override
  String debt_snack_save_failed(String error) {
    return 'सेव्ह करण्यात अयशस्वी: $error';
  }

  @override
  String get debt_error_enter_amount => 'रक्कम प्रविष्ट करा';

  @override
  String get debt_error_enter_valid_number => 'वैध क्रमांक प्रविष्ट करा';

  @override
  String get debt_amount_label => 'रक्कम';

  @override
  String get debt_contact_hint_lent => 'मित्र किंवा संपर्काचे नाव';

  @override
  String get debt_contact_hint_borrow => 'कर्जदाता किंवा संपर्काचे नाव';

  @override
  String get debt_error_contact_required => 'संपर्काचे नाव आवश्यक आहे';

  @override
  String get debt_contact_recent_label => 'अलीकडील:';

  @override
  String get debt_contact_suggestions_label => 'सुझाव:';

  @override
  String debt_contact_more_count(int count) {
    return '+$count अधिक';
  }

  @override
  String get debt_timeline_title => 'परतफेड टाइमलाइन';

  @override
  String get debt_timeline_overdue => 'थकीत';

  @override
  String debt_timeline_days_remaining(int days) {
    return '$days दिवस शिल्लक';
  }

  @override
  String debt_timeline_in_days(int days) {
    return '$days दिवसांत';
  }

  @override
  String get debt_quick_3_days => '+3 दिवस';

  @override
  String get debt_quick_1_week => '+1 आठवडा';

  @override
  String get debt_quick_2_weeks => '+2 आठवडे';

  @override
  String get debt_quick_1_month => '+1 महिना';

  @override
  String get debt_urgency_flexible => 'लवचिक';

  @override
  String get debt_urgency_normal => 'सामान्य';

  @override
  String get debt_urgency_strict => 'कडक';

  @override
  String get debt_note_hint => 'नोंद किंवा कारण (पर्यायी)';

  @override
  String get debt_remind_switch_label => 'परतफेडीच्या दिवशी आठवण करा';

  @override
  String get debt_btn_update => 'नोंद अपडेट करा';

  @override
  String get debt_btn_save_lent => 'उसने दिले नोंद सेव्ह करा';

  @override
  String get debt_btn_save_borrow => 'उसने घेतले नोंद सेव्ह करा';

  @override
  String debt_reminder_subject(String amount) {
    return 'परतफेडीची मैत्रीपूर्ण आठवण ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return 'नमस्ते $name,\n\nआशा आहे आपण मजेत असाल! $date रोजी घेतलेल्या $amount च्या परतफेडीबाबत ही एक मैत्रीपूर्ण आठवण.\nआपल्या चर्चेनुसार, अपेक्षित परतफेड तारीख $dueDate होती.\n\nकृपया आपल्या सोयीनुसार ट्रान्सफर करा. धन्यवाद!';
  }

  @override
  String debt_snack_share_failed(String error) {
    return 'शेअर उघडण्यात अयशस्वी: $error';
  }

  @override
  String get debt_settle_title_lent => 'उसने दिलेली रक्कम चुकता करा';

  @override
  String get debt_settle_title_borrow => 'परतफेड नोंदवा';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • शिल्लक: $remaining';
  }

  @override
  String get debt_settle_prompt_lent => 'त्यांनी किती परत केले?';

  @override
  String get debt_settle_prompt_borrow => 'तुम्ही किती परत करत आहात?';

  @override
  String get debt_settle_full_chip => 'पूर्ण';

  @override
  String get debt_settle_note_hint => 'नोंद (पर्यायी, उदा. GPay, रोख, भाग 1)';

  @override
  String get debt_settle_label_settling => 'चुकता करत आहे';

  @override
  String get debt_settle_label_fully_settled => '✅ पूर्णपणे चुकता';

  @override
  String get debt_settle_label_remaining => 'शिल्लक';

  @override
  String get debt_settle_value_done => 'झाले!';

  @override
  String get debt_settle_record_as_income =>
      'तुमच्या ट्रॅकरमध्ये उत्पन्न म्हणून नोंदवा';

  @override
  String get debt_settle_record_as_expense =>
      'तुमच्या ट्रॅकरमध्ये खर्च म्हणून नोंदवा';

  @override
  String get debt_snack_fully_settled => 'पूर्णपणे चुकता झाले!';

  @override
  String debt_snack_partial_payment(String amount) {
    return '$amount चे अंशतः पेमेंट नोंदवले.';
  }

  @override
  String get debt_btn_confirm_full_settlement => 'पूर्ण निपटारा पुष्टी करा';

  @override
  String get debt_btn_confirm_full_repayment => 'पूर्ण परतफेड पुष्टी करा';

  @override
  String get debt_btn_record_partial_settlement => 'अंशतः निपटारा नोंदवा';

  @override
  String get debt_btn_record_partial_repayment => 'अंशतः परतफेड नोंदवा';

  @override
  String get debt_snack_reopened => 'नोंद प्रलंबित म्हणून पुन्हा उघडली';

  @override
  String get debt_detail_title => 'थकबाकी नोंद तपशील';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • उसने दिलेले पैसे';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • उसने घेतलेले पैसे';
  }

  @override
  String get debt_detail_direction_lent => 'तुम्ही उसने दिले (येणे बाकी)';

  @override
  String get debt_detail_direction_borrowed => 'तुम्ही उसने घेतले (देणे बाकी)';

  @override
  String get debt_detail_amount_fully_settled => 'पूर्णपणे चुकता';

  @override
  String get debt_detail_amount_remaining => 'शिल्लक रक्कम';

  @override
  String get debt_detail_amount_to_receive => 'येणे असलेली रक्कम';

  @override
  String get debt_detail_amount_to_repay => 'देणे असलेली रक्कम';

  @override
  String debt_detail_of_original(String amount) {
    return '$amount पैकी';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return 'भरले: $amount ($percent%)';
  }

  @override
  String get debt_detail_100_repaid => '100% परतफेड झाली';

  @override
  String debt_detail_left_amount(String amount) {
    return 'बाकी: $amount';
  }

  @override
  String get debt_detail_meta_initiated => 'सुरुवात तारीख';

  @override
  String debt_detail_repaid_on(String date) {
    return '$date रोजी परतफेड केली';
  }

  @override
  String get debt_detail_settled => 'चुकता';

  @override
  String get debt_detail_due_today => 'आज देय आहे';

  @override
  String debt_detail_days_overdue(num days) {
    return '$days दिवस थकीत';
  }

  @override
  String debt_detail_in_days(num days) {
    return '$days दिवसांत';
  }

  @override
  String get debt_detail_notif_active =>
      'देय तारखेची पुश सूचना आठवण सक्रिय आहे';

  @override
  String get debt_detail_note_label => 'नोंद';

  @override
  String debt_detail_history_title(int count) {
    return 'निपटारा इतिहास ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return 'एकूण: +$amount';
  }

  @override
  String get debt_settlement_note_full => 'पूर्ण निपटारा';

  @override
  String get debt_settlement_note_partial => 'अंशतः पेमेंट';

  @override
  String get debt_btn_record_settlement => 'निपटारा नोंदवा';

  @override
  String get debt_btn_record_repayment => 'परतफेड नोंदवा';

  @override
  String get debt_btn_send_whatsapp => 'WhatsApp आठवण पाठवा';

  @override
  String get debt_btn_reopen => 'प्रलंबित थकबाकी म्हणून पुन्हा उघडा';

  @override
  String get debt_status_due_today_caps => 'आज देय आहे';

  @override
  String debt_status_overdue_days_abs(num days) {
    return '$days दिवसांपासून थकीत';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return 'प्रलंबित • $days दिवसांत देय';
  }

  @override
  String get debt_delete_dialog_title => 'नोंद हटवायची?';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return 'तुम्हाला खात्री आहे की तुम्ही $name ($amount) साठी ही थकबाकी नोंद हटवू इच्छिता?';
  }

  @override
  String get debt_delete_linked_txn =>
      'संबंधित खर्च/उत्पन्न व्यवहार देखील हटवा';

  @override
  String get debt_snack_deleted => 'नोंद हटवली';

  @override
  String get offline_banner_offline =>
      'तुम्ही ऑफलाइन आहात • स्थानिक पातळीवर काम करत आहात';

  @override
  String get offline_banner_online => 'पुन्हा ऑनलाइन • बदल सिंक करत आहे';

  @override
  String get offline_banner_check => 'तपासा';

  @override
  String get currency_picker_title_existing => 'तुमचा देश आणि चलन निवडा';

  @override
  String get currency_picker_title_normal => 'देश आणि चलन';

  @override
  String get currency_picker_note_existing =>
      'Buddy आता 195+ देशांना सपोर्ट करते! कृपया तुमचा देश निवडा जेणेकरून चलनाचे चिन्ह आणि ऑटो-ट्रॅकिंग तुमच्या स्थानिक चलनाशी जुळतील. विद्यमान व्यवहारांची रक्कम बदलणार नाही.';

  @override
  String get currency_picker_note_normal =>
      'चलन बदलल्याने केवळ दिसणारे चिन्ह आणि ऑटो-ट्रॅकिंग नियम अपडेट होतात. तुमच्या विद्यमान व्यवहारांच्या रकमा रूपांतरित केल्या जात नाहीत.';

  @override
  String get currency_picker_search_hint => 'देश किंवा चलन शोधा...';

  @override
  String get currency_picker_select_country => 'देश निवडा';

  @override
  String currency_picker_save(String flag, String code) {
    return 'सेव्ह करा — $flag $code';
  }

  @override
  String get guest_modal_saved_google =>
      'Google सह खाते सेव्ह केले! डेटा सुरक्षित आहे.';

  @override
  String get guest_modal_merged_success =>
      'यशस्वीरीत्या विलीन केले! सर्व अतिथी डेटा सेव्ह केला.';

  @override
  String get guest_modal_linked_google =>
      'Google सह खाते जोडले! डेटा सुरक्षित आहे.';

  @override
  String get guest_modal_merged_guest_added =>
      'यशस्वीरीत्या विलीन केले! खात्यात अतिथी डेटा जोडला.';

  @override
  String get guest_modal_created_success =>
      'खाते तयार केले! तुमचा सर्व डेटा सेव्ह केला आहे.';

  @override
  String get guest_modal_signed_in_merged =>
      'साइन इन केले! अतिथी व्यवहार खात्यात विलीन झाले.';

  @override
  String get guest_modal_existing_title => 'विद्यमान खाते आढळले';

  @override
  String guest_modal_existing_msg(String email) {
    return '$email असलेले खाते आधीच अस्तित्वात आहे. तुम्ही तुमचे सर्व अतिथी व्यवहार या खात्यामध्ये विलीन करू इच्छिता का?';
  }

  @override
  String get guest_modal_btn_merge => 'डेटा विलीन करा';

  @override
  String get guest_modal_account_exists_title => 'खाते आधीच अस्तित्वात आहे';

  @override
  String guest_modal_account_exists_msg(String email) {
    return '$email साठी खाते आधीच नोंदणीकृत आहे. तुम्ही साइन इन वर जाऊन तुमचा अतिथी डेटा विलीन करू इच्छिता का?';
  }

  @override
  String get guest_modal_btn_signin_merge => 'साइन इन करा आणि विलीन करा';

  @override
  String get guest_modal_header_save => 'तुमचे खाते सेव्ह करा';

  @override
  String get guest_modal_sub_preserve =>
      'तुमचे सर्व व्यवहार कायमचे सुरक्षित ठेवा';

  @override
  String get guest_modal_sub_merge =>
      'तुमचा अतिथी डेटा विद्यमान खात्यामध्ये विलीन करा';

  @override
  String get guest_modal_google_save => 'Google सह सेव्ह करा';

  @override
  String get guest_modal_google_signin => 'Google सह साइन इन करा आणि विलीन करा';

  @override
  String get guest_modal_divider_save => 'किंवा ईमेलने सेव्ह करा';

  @override
  String get guest_modal_divider_signin => 'किंवा ईमेलने साइन इन करा';

  @override
  String get guest_modal_btn_save_account => 'खाते सेव्ह करा';

  @override
  String get guest_modal_btn_signin_merge_data =>
      'साइन इन करा आणि डेटा विलीन करा';

  @override
  String get guest_modal_loading_saving => 'खाते सेव्ह होत आहे...';

  @override
  String get guest_modal_loading_merging => 'डेटा विलीन होत आहे...';

  @override
  String get guest_modal_hint_password_create =>
      'पासवर्ड तयार करा (किमान 6 अक्षरे)';

  @override
  String get guest_modal_hint_password_enter =>
      'तुमच्या खात्याचा पासवर्ड प्रविष्ट करा';

  @override
  String get profile_action_loading => 'कृपया प्रतीक्षा करा...';

  @override
  String get profile_action_loading_moment => 'कृपया थोडा वेळ थांबा...';

  @override
  String get profile_member_recent => 'अलीकडील';

  @override
  String get profile_section_appearance => 'दिसणे';

  @override
  String get profile_section_help => 'मदत आणि सपोर्ट';

  @override
  String get profile_rate_playstore => 'Play Store वर आम्हाला रेटिंग द्या';

  @override
  String get profile_rate_playstore_sub =>
      'तुम्हाला Buddy आवडत असल्यास, कृपया पुनरावलोकन लिहा';

  @override
  String get profile_report_bug => 'बगची तक्रार करा';

  @override
  String get profile_request_feature => 'नवीन वैशिष्ट्याची विनंती करा';

  @override
  String get profile_buy_chai => 'मला चहा खरेदी करा';

  @override
  String get profile_privacy_policy => 'गोपनीयता धोरण';

  @override
  String get profile_terms => 'सेवा अटी';

  @override
  String get profile_section_account => 'खाते';

  @override
  String get profile_signin_save => 'साइन इन करा / खाते सेव्ह करा';

  @override
  String get profile_signin_save_sub =>
      'तुमचा सर्व अतिथी डेटा कायमस्वरूपी ठेवा';

  @override
  String get profile_logout => 'लॉग आउट करा';

  @override
  String get profile_delete_account => 'खाते हटवा';

  @override
  String get profile_delete_account_sub => 'तुमचा डेटा कायमचा काढून टाकते';

  @override
  String get profile_guest_banner_title => 'तुमचा अतिथी डेटा सेव्ह करा';

  @override
  String get profile_guest_banner_sub =>
      'कायमस्वरूपी सिंक करण्यासाठी साइन इन करा किंवा खाते तयार करा.';

  @override
  String get profile_guest_user => 'अतिथी वापरकर्ता';

  @override
  String get profile_add_name => 'तुमचे नाव जोडा';

  @override
  String get profile_guest_signin_badge => 'साइन इन करा';

  @override
  String get profile_guest_tap_save =>
      'साइन इन करण्यासाठी आणि तुमचे व्यवहार सेव्ह करण्यासाठी टॅप करा';

  @override
  String profile_member_since(String date) {
    return '$date पासून सदस्य';
  }

  @override
  String get profile_balance_this_month => 'या महिन्यातील शिल्लक';

  @override
  String get profile_income_chip => 'उत्पन्न';

  @override
  String get profile_expenses_chip => 'खर्च';

  @override
  String get profile_stat_top_category => 'शीर्ष वर्गवारी';

  @override
  String get profile_stat_saved => 'बचत';

  @override
  String get profile_stat_transactions => 'व्यवहार';

  @override
  String get profile_theme_system => 'सिस्टम';

  @override
  String get profile_theme_light => 'लाइट';

  @override
  String get profile_theme_dark => 'डार्क';

  @override
  String get profile_name_updated => 'नाव अपडेट केले';

  @override
  String get profile_edit_name_title => 'नाव संपादित करा';

  @override
  String get profile_edit_name_sub =>
      'तुमच्या प्रोफाईल आणि अहवालांवर दाखवायचे असलेले नाव प्रविष्ट करा.';

  @override
  String get profile_edit_name_hint => 'तुमचे नाव';

  @override
  String get profile_btn_cancel => 'रद्द करा';

  @override
  String get profile_btn_save => 'सेव्ह करा';

  @override
  String get profile_logout_guest_title => 'अतिथी म्हणून लॉग आउट करायचे?';

  @override
  String get profile_logout_guest_msg =>
      'तुमचे सर्व व्यवहार, वर्गवाऱ्या आणि कर्जे कायमची हटवली जातील.\n\nतुमचा सर्व डेटा सुरक्षित ठेवण्यासाठी आधी तुमचे खाते सेव्ह करा!';

  @override
  String get profile_logout_guest_btn_delete => 'लॉग आउट करा आणि हटवा';

  @override
  String get profile_logout_guest_btn_save => 'आधी खाते सेव्ह करा';

  @override
  String get profile_logout_title => 'लॉग आउट करायचे?';

  @override
  String get profile_logout_msg =>
      'तुमचा डेटा पाहण्यासाठी तुम्हाला पुन्हा साइन इन करावे लागेल.';

  @override
  String get profile_action_clearing_guest => 'अतिथी डेटा साफ करत आहे...';

  @override
  String get profile_action_logging_out => 'लॉग आउट होत आहे...';

  @override
  String get profile_delete_title => 'खाते हटवायचे?';

  @override
  String get profile_delete_msg =>
      'यामुळे तुमचे खाते आणि तुमचा सर्व डेटा कायमचा हटवला जाईल. हे पूर्ववत करता येणार नाही.';

  @override
  String get profile_delete_btn_confirm => 'हटवा';

  @override
  String get profile_delete_cannot_undo => 'ही क्रिया पूर्ववत करता येणार नाही.';

  @override
  String get profile_action_deleting_account => 'खाते हटवत आहे...';

  @override
  String get profile_delete_success => 'खाते यशस्वीरीत्या हटवले';

  @override
  String get profile_verify_title => 'पडताळणी आवश्यक';

  @override
  String get profile_verify_msg =>
      'तुमचे खाते हटवण्यासाठी Google ला ओळख पडताळणीची आवश्यकता आहे. तुम्ही आता Google सह पडताळणी करू इच्छिता का?';

  @override
  String get profile_verify_btn_confirm => 'पडताळणी करा आणि हटवा';

  @override
  String get profile_verify_cancelled => 'खाते हटवणे रद्द केले.';

  @override
  String get profile_action_verifying_google => 'ओळख पडताळत आहे...';

  @override
  String get profile_verify_google_cancelled =>
      'Google पडताळणी रद्द केली. खाते हटवले नाही.';

  @override
  String get profile_action_verifying_pwd => 'पासवर्ड पडताळत आहे...';

  @override
  String get profile_verify_pwd_incorrect => 'चुकीचा पासवर्ड. खाते हटवले नाही.';

  @override
  String get profile_final_confirm_title => 'अंतिम पुष्टीकरण';

  @override
  String get profile_final_confirm_prefix =>
      'कृपया तुमचे खाते आणि सर्व डेटा कायमचा मिटवण्यासाठी खाली ';

  @override
  String get profile_final_confirm_keyword => 'DELETE';

  @override
  String get profile_final_confirm_suffix => ' टाइप करा.';

  @override
  String get profile_final_confirm_btn => 'सर्व काही हटवा';

  @override
  String get profile_pwd_confirm_title => 'पासवर्डची पुष्टी करा';

  @override
  String get profile_pwd_confirm_msg =>
      'कायमचे हटवण्यास अधिकृत करण्यासाठी कृपया तुमच्या खात्याचा पासवर्ड प्रविष्ट करा.';

  @override
  String get profile_pwd_confirm_hint => 'तुमचा पासवर्ड';

  @override
  String get profile_pwd_confirm_btn => 'खाते हटवा';

  @override
  String profile_snack_error(String error) {
    return 'त्रुटी: $error';
  }

  @override
  String get feedback_err_play_store => 'Google Play Store उघडता आले नाही';

  @override
  String feedback_info_email_copied(String email) {
    return 'कोणतेही मेल अ‍ॅप आढळले नाही. डेव्हलपर ईमेल ($email) क्लिपबोर्डवर कॉपी केला!';
  }

  @override
  String support_snack_copied(String url) {
    return 'सपोर्ट लिंक क्लिपबोर्डवर कॉपी केली: $url';
  }

  @override
  String get support_prompt_title => 'Buddy चा आनंद घेत आहात? ☕';

  @override
  String get support_prompt_msg =>
      'तुम्ही एका महिन्यापेक्षा जास्त काळ Buddy सह तुमचे खर्च ट्रॅक करत आहात! 💛\n\nBuddy पूर्णपणे मोफत आणि जाहिरातमुक्त आहे. जर याने तुमचे आर्थिक जीवन सोपे केले असेल, तर अ‍ॅप चालू ठेवण्यास मदत करण्यासाठी डेव्हलपरसाठी चहा घेण्याचा विचार करा!';

  @override
  String get support_prompt_btn_chai => 'मला चहा खरेदी करा ☕';

  @override
  String get support_prompt_btn_rate => 'अ‍ॅपला रेटिंग द्या / अभिप्राय पाठवा';

  @override
  String get support_prompt_btn_later => 'कदाचित नंतर';

  @override
  String legal_err_cannot_open(String label) {
    return '$label उघडता आले नाही';
  }

  @override
  String legal_err_opening(String label, String error) {
    return '$label उघडण्यात त्रुटी: $error';
  }

  @override
  String get nav_home => 'होम';

  @override
  String get nav_stats => 'आकडेवारी';

  @override
  String get nav_debts => 'कर्जे';

  @override
  String get nav_profile => 'प्रोफाईल';

  @override
  String csv_import_err_prefix(String error) {
    return 'आयात त्रुटी: $error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return 'आयात अयशस्वी: $message';
  }

  @override
  String get csv_import_btn_keep_saved => 'सेव्ह केलेले ठेवा';

  @override
  String get csv_import_btn_undo_now => 'आता पूर्ववत करा';

  @override
  String csv_import_undo_failed(String error) {
    return 'पूर्ववत करणे अयशस्वी: $error';
  }

  @override
  String get csv_import_no_categories_type =>
      'या प्रकारासाठी कोणतीही वर्गवारी आढळली नाही';

  @override
  String get settings_btn_enable => 'सक्षम करा';

  @override
  String get notif_action_yes => '✅ होय, जोडा';

  @override
  String get notif_action_no => '❌ नाही, दुर्लक्ष करा';

  @override
  String notif_duplicate_big_text(int count) {
    return 'मागील 24 तासांत $count समान व्यवहार आढळले.\n\nहा व्यवहार जोडण्यासाठी \"होय\" किंवा दुर्लक्ष करण्यासाठी \"नाही\" वर टॅप करा.';
  }

  @override
  String get notif_duplicate_big_title => '⚠️ संभाव्य डुप्लिकेट';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ डुप्लिकेट व्यवहार?';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) - $count समान आढळले';
  }

  @override
  String get notif_added_big_text =>
      'तुमचा व्यवहार आपोआप तुमच्या खर्च ट्रॅकरमध्ये जोडला गेला आहे.';

  @override
  String get notif_added_title => '✅ व्यवहार जोडला';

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
    return '📅 आगामी: $person कडून $amount येणे आहे';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 आगामी: तुम्हाला $person ला $amount देणे आहे';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return '$person 2 दिवसांत $amount परतफेड करणार आहे. तुम्ही आठवण पाठवू शकता!';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return '$person ला तुमची $amount ची परतफेड 2 दिवसांत देय आहे. नियोजन करा!';
  }

  @override
  String get notif_debt_advance_summary => '2 दिवसांत देय';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 परतफेड आज देय आहे: $person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 परतफेड आज देय आहे: $person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return '$person आज $amount परतफेड करणार आहे. तपशील तपासण्यासाठी टॅप करा!';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return 'आज $person ला $amount परतफेड करण्याची तुमची नियोजित तारीख आहे.';
  }

  @override
  String get notif_debt_due_summary_lend => 'कर्जदाराची परतफेड देय';

  @override
  String get notif_debt_due_summary_borrow => 'कर्जदात्याची परतफेड देय';

  @override
  String csv_export_err_prefix(String error) {
    return 'निर्यात त्रुटी: $error';
  }

  @override
  String get settings_snack_enable_buddy =>
      'सूचना अ‍ॅक्सेस सेटिंग्जमध्ये \"Buddy\" सक्षम करा, नंतर परत या';

  @override
  String get pdf_receipt_income => 'उत्पन्न पावती';

  @override
  String get pdf_receipt_expense => 'खर्च पावती';

  @override
  String pdf_receipt_number(String shortId) {
    return 'पावती #$shortId';
  }

  @override
  String get pdf_receipt_total_income => 'एकूण प्राप्त उत्पन्न';

  @override
  String get pdf_receipt_total_expense => 'एकूण भरलेली रक्कम';

  @override
  String get pdf_receipt_verified => '[OK] Buddy मध्ये पडताळले आणि नोंदवले';

  @override
  String get pdf_receipt_specs => 'व्यवहार तपशील';

  @override
  String get pdf_col_category => 'वर्गवारी';

  @override
  String get pdf_col_type => 'व्यवहार प्रकार';

  @override
  String get pdf_col_date => 'नोंदवलेली तारीख';

  @override
  String get pdf_col_time => 'नोंदवलेली वेळ';

  @override
  String get pdf_col_entry_method => 'नोंद पद्धत';

  @override
  String get pdf_col_reference => 'अंतर्गत संदर्भ';

  @override
  String get pdf_notes_remarks => 'नोंदी आणि टिप्पण्या';

  @override
  String get pdf_kpi_total_income => 'एकूण उत्पन्न';

  @override
  String get pdf_kpi_total_expense => 'एकूण खर्च';

  @override
  String get pdf_kpi_net_balance => 'निव्वळ शिल्लक';

  @override
  String get pdf_kpi_savings_rate => 'बचत दर';

  @override
  String pdf_itemized_log(int count) {
    return 'तपशीलवार व्यवहार लॉग ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return '$total पैकी पृष्ठ $page';
  }

  @override
  String get lang_picker_footer_note => 'काही भाषांतरे मशीन-सहाय्यित आहेत.';

  @override
  String get nav_home_short => 'होम';

  @override
  String get nav_stats_short => 'आकडेवारी';

  @override
  String get nav_debts_short => 'कर्जे';

  @override
  String get nav_profile_short => 'प्रोफाईल';

  @override
  String get home_tab_balance_short => 'शिल्लक';

  @override
  String get home_tab_income_short => 'उत्पन्न';

  @override
  String get home_tab_expense_short => 'खर्च';

  @override
  String get type_income_short => 'उत्पन्न';

  @override
  String get type_expense_short => 'खर्च';

  @override
  String get debt_tab_to_receive_short => 'येणे बाकी';

  @override
  String get debt_tab_to_pay_short => 'देणे बाकी';

  @override
  String get debt_tab_lent_short => 'उसने दिले';

  @override
  String get debt_tab_borrowed_short => 'उसने घेतले';

  @override
  String get debt_status_all_short => 'सर्व';

  @override
  String get debt_status_pending_short => 'प्रलंबित';

  @override
  String get debt_status_settled_short => 'चुकता';

  @override
  String get debt_urgency_flexible_short => 'लवचिक';

  @override
  String get debt_urgency_normal_short => 'सामान्य';

  @override
  String get debt_urgency_strict_short => 'कडक';

  @override
  String get common_save_short => 'सेव्ह करा';

  @override
  String get common_cancel_short => 'रद्द करा';

  @override
  String get common_done_short => 'झाले';

  @override
  String get txn_save_expense_short => 'खर्च सेव्ह करा';

  @override
  String get txn_save_income_short => 'उत्पन्न सेव्ह करा';

  @override
  String get cat_save_button_short => 'वर्गवारी सेव्ह करा';

  @override
  String get debt_btn_save_lent_short => 'उसने दिले नोंद सेव्ह करा';

  @override
  String get debt_btn_save_borrow_short => 'उसने घेतले नोंद सेव्ह करा';

  @override
  String get debt_btn_record_settlement_short => 'निपटारा नोंदवा';

  @override
  String get guest_modal_google_save_short => 'Google सह सेव्ह करा';

  @override
  String get guest_modal_btn_save_account_short => 'खाते सेव्ह करा';

  @override
  String get filtered_toggle_today_short => 'आज';

  @override
  String get filtered_toggle_this_month_short => 'या महिन्यात';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return '$total ओळी वाचल्या: $ready तयार, $duplicates डुप्लिकेट, $errors त्रुटी, $skipped वगळल्या';
  }

  @override
  String get csv_import_reconciliation_tap_hint =>
      'वगळलेल्या ओळी आणि कारणे पाहण्यासाठी टॅप करा';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return 'वगळलेल्या ओळी ($count)';
  }

  @override
  String get csv_import_skipped_blank => 'रिकामी ओळ';

  @override
  String get csv_import_skipped_summary => 'सारांश किंवा एकूण ओळ';

  @override
  String get csv_import_skipped_header => 'पुन्हा आलेला हेडर';

  @override
  String get csv_import_skipped_preamble => 'स्टेटमेंट शीर्षक ओळ';

  @override
  String get csv_import_skipped_transfer => 'ट्रान्सफर (डिफॉल्टनुसार वगळले)';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ओळींमध्ये श्रेणी नव्हती, त्या Other म्हणून आयात केल्या जातील',
      one: '1 ओळीत श्रेणी नव्हती, ती Other म्हणून आयात केली जाईल',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button => 'नाकारलेल्या ओळी जतन करा';

  @override
  String get csv_import_save_rejected_button_short => 'नाकारलेल्या जतन';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return '$count नाकारलेल्या ओळी Downloads मध्ये $fileName म्हणून जतन केल्या';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return 'या $count ओळी खर्च माना';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return '$count खर्च माना';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return 'या $count ओळी उत्पन्न माना';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return '$count उत्पन्न माना';
  }

  @override
  String get csv_import_no_transactions_found =>
      'या फाइलमध्ये कोणतेही व्यवहार सापडले नाहीत.';

  @override
  String get csv_import_unclosed_quote_banner =>
      'बंद न केलेले अवतरण चिन्ह आढळले. आयात करण्यापूर्वी त्रुटी यादी तपासा.';

  @override
  String get csv_import_intro_title => 'व्यवहार इम्पोर्ट करा';

  @override
  String get csv_import_intro_body =>
      'कोणत्याही बँक/अॅप CSV किंवा Buddy एक्सपोर्टसह काम करते. Excel साठी आधी Save As > CSV करा.';

  @override
  String get csv_import_choose_file_btn => 'फाइल निवडा';

  @override
  String get csv_import_download_sample_btn => 'नमुना फाइल डाउनलोड करा';

  @override
  String csv_import_sample_saved(String fileName) {
    return 'नमुना फाइल $fileName म्हणून सेव्ह केली';
  }

  @override
  String get csv_import_reading_file => 'तुमची फाइल वाचत आहे…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count व्यवहार आढळले',
      one: '1 व्यवहार आढळला',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => 'तयार';

  @override
  String get csv_import_status_attention => 'तपासणी आवश्यक';

  @override
  String get csv_import_status_attention_short => 'तपासा';

  @override
  String get csv_import_status_skipped => 'वगळले';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return 'ओळखले: $delimiter, $dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => 'स्वल्पविराम-विभक्त';

  @override
  String get csv_import_delimiter_word_semicolon => 'अर्धविराम-विभक्त';

  @override
  String get csv_import_delimiter_word_tab => 'टॅब-विभक्त';

  @override
  String get csv_import_delimiter_word_pipe => 'पाईप-विभक्त';

  @override
  String get csv_import_date_word_dmy => 'दिवस/महिना/वर्ष';

  @override
  String get csv_import_date_word_mdy => 'महिना/दिवस/वर्ष';

  @override
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  ) {
    return '$sample ही तारीख $currentDate वाचली जात आहे. $alternateDate करावी का?';
  }

  @override
  String get csv_import_switch_btn => 'बदला';

  @override
  String get csv_import_keep_btn => 'तसेच ठेवा';

  @override
  String get csv_import_encoding_tie_question => 'योग्य वाचनीय मजकूर निवडा:';

  @override
  String get csv_import_match_title => 'स्तंभ जुळवा';

  @override
  String get csv_import_match_subtitle =>
      'फाइलमधील प्रत्येक स्तंभात काय आहे ते Buddy ला सांगा.';

  @override
  String get csv_import_match_continue => 'सारांशाकडे पुढे जा';

  @override
  String csv_import_sample_values_label(String examples) {
    return 'नमुने: $examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return 'हा $role आहे';
  }

  @override
  String get csv_import_preview_top_title => 'व्यवहार पूर्वावलोकन';

  @override
  String get csv_import_see_all => 'सर्व पहा';

  @override
  String get csv_import_filter_all => 'सर्व';

  @override
  String get csv_import_zero_disabled_reason =>
      'इम्पोर्टसाठी कोणतेही तयार व्यवहार नाहीत';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नवीन श्रेणी तयार होतील',
      one: '1 नवीन श्रेणी तयार होईल',
      zero: 'सर्व श्रेणी जुळल्या',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other =>
      'न जुळलेल्या सर्व \'Other\' मध्ये ठेवा';

  @override
  String get csv_import_put_all_other_short => 'सर्व Other मध्ये';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आधीच Buddy मध्ये आहेत (वगळले)',
      one: '1 आधीच Buddy मध्ये आहे (वगळले)',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => 'व्यवहार पहा';

  @override
  String get csv_import_overflow_not_right => 'योग्य वाचले जात नाही का?';

  @override
  String get csv_import_advanced_title => 'प्रगत पर्याय';

  @override
  String get csv_import_fix_everything => 'शक्य ते सर्व दुरुस्त करा';

  @override
  String get csv_import_fix_everything_short => 'सर्व दुरुस्त करा';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: '$fixed समस्या दुरुस्त केल्या',
      one: '1 समस्या दुरुस्त केली',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ओळींचा प्रकार अज्ञात',
      one: '1 ओळीचा प्रकार अज्ञात',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc =>
      'हे खर्च, उत्पन्न की वगळायचे ते निवडा.';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count उत्पन्नांच्या रकमा ऋण आहेत',
      one: '1 उत्पन्नाची रक्कम ऋण आहे',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc => 'ऋण उत्पन्न सहसा खर्च असतो.';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ओळींच्या तारखा चुकीच्या',
      one: '1 ओळीची तारीख चुकीची',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc =>
      'तारीख निवडा, मागील वैध तारीख वापरा किंवा वगळा.';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ओळींच्या रकमा चुकीच्या किंवा 0',
      one: '1 ओळीची रक्कम चुकीची किंवा 0',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc =>
      'रकमेचा अंदाज बांधता येत नाही. संपादित करण्यासाठी टॅप करा किंवा वगळा.';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ओळींत जादा स्तंभ आहेत',
      one: '1 ओळीत जादा स्तंभ आहेत',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc =>
      'नोटमधील स्वल्पविरामांमुळे जादा स्तंभ येऊ शकतात.';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ओळींत अवतरण चिन्हे अपूर्ण आहेत',
      one: '1 ओळीत अवतरण चिन्ह अपूर्ण आहे',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc =>
      'अपूर्ण अवतरण चिन्हामुळे अनेक ओळी एकत्र येऊ शकतात.';

  @override
  String get csv_import_action_expense => 'खर्च';

  @override
  String get csv_import_action_income => 'उत्पन्न';

  @override
  String get csv_import_action_skip_these => 'हे वगळा';

  @override
  String get csv_import_action_treat_expense => 'खर्च म्हणून धरा';

  @override
  String get csv_import_action_pick_date => 'सर्वांसाठी तारीख निवडा';

  @override
  String get csv_import_action_prev_date => 'मागील वैध तारीख वापरा';

  @override
  String get csv_import_action_merge_note => 'अतिरिक्त मजकूर नोटमध्ये जोडा';

  @override
  String get csv_import_action_skip_damaged => 'खराब भाग वगळा';

  @override
  String get csv_import_action_cancel_file => 'रद्द करा आणि फाइल सुधारा';

  @override
  String get csv_import_action_keep_skipped => 'वगळलेले ठेवा';

  @override
  String get csv_import_action_as_expense => 'खर्च म्हणून इम्पोर्ट';

  @override
  String get csv_import_action_as_income => 'उत्पन्न म्हणून इम्पोर्ट';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count छोटे बदल',
      one: '1 छोटा बदल',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बिगर-व्यवहार ओळी दुर्लक्षित',
      one: '1 बिगर-व्यवहार ओळ दुर्लक्षित',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => 'ओळ संपादित करा';

  @override
  String get csv_import_edit_save_include => 'सेव्ह करा आणि समाविष्ट करा';

  @override
  String get csv_import_edit_amount_error => '0 पेक्षा जास्त रक्कम टाका';

  @override
  String get csv_import_sample_rows_hint =>
      'बदल करण्यासाठी कोणत्याही ओळीवर टॅप करा';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'शेवटचा इम्पोर्ट: $count व्यवहार ($date)',
      one: 'शेवटचा इम्पोर्ट: 1 व्यवहार ($date)',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बदल सिंकच्या प्रतीक्षेत आहेत',
      one: '1 बदल सिंकच्या प्रतीक्षेत आहे',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count सिंक बाकी';
  }

  @override
  String get auth_pending_sync_title => 'सिंक न झालेले बदल';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count बदल अद्याप सिंक झालेले नाहीत. साइन आउट केल्यास ते गमावले जाऊ शकतात.',
      one:
          '1 बदल अद्याप सिंक झालेला नाही. साइन आउट केल्यास तो गमावला जाऊ शकतो.',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => 'थांबा';

  @override
  String get auth_pending_sync_sign_out_anyway => 'तरीही साइन आउट करा';

  @override
  String get auth_pending_sync_delete_anyway => 'तरीही पुढे जा';

  @override
  String get draft_restored_hint => 'मसुदा पुनर्प्राप्त झाला';

  @override
  String get draft_discard_btn => 'काढून टाका';

  @override
  String import_interrupted_title(int saved, int total) {
    return 'इम्पोर्ट थांबला: $total पैकी $saved जतन झाले';
  }

  @override
  String get import_interrupted_continue => 'सुरू ठेवा';

  @override
  String get import_interrupted_undo => 'मागे घ्या';

  @override
  String get import_interrupted_keep => 'जतन केलेले ठेवा';

  @override
  String get import_limit_disabled_msg =>
      'CSV इम्पोर्ट तात्पुरता बंद आहे. कृपया नंतर पुन्हा प्रयत्न करा.';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return 'पुढील इम्पोर्ट सुरू करण्यापूर्वी कृपया $seconds सेकंद थांबा.';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return 'आजची इम्पोर्ट मर्यादा ($used/$limit ओळी) पूर्ण झाली आहे. या ओळी उद्यासाठी प्रलंबित म्हणून जतन करायच्या का?';
  }

  @override
  String get import_limit_over_cap_title => 'मोठा इम्पोर्ट विभागा';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return 'सध्या $total पैकी फक्त $allowed ओळी इम्पोर्ट करता येतील (आज $used/$dailyCap वापरले). आता $allowed इम्पोर्ट करून उर्वरित $remaining प्रलंबित ठेवायच्या का?';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return 'आता $count इम्पोर्ट करा';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return 'प्रलंबित जतन करा ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return 'आजची इम्पोर्ट शिल्लक: $limit पैकी $remaining';
  }

  @override
  String settings_pending_import_title(int count) {
    return 'प्रलंबित CSV इम्पोर्ट ($count)';
  }

  @override
  String get settings_pending_import_subtitle =>
      'उर्वरित ओळी सुरू ठेवण्यासाठी किंवा काढण्यासाठी टॅप करा';

  @override
  String get settings_pending_import_resume => 'इम्पोर्ट सुरू ठेवा';

  @override
  String get settings_pending_import_discard => 'काढून टाका';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return 'पुन्हा एक्सपोर्ट करण्यापूर्वी कृपया $seconds सेकंद थांबा.';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return '$deleted नोंदी काढल्या ($remaining हटवता आल्या नाहीत — पुन्हा प्रयत्न करण्यासाठी Undo वर टॅप करा).';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return 'क्लाउड लेखन मर्यादा पूर्ण झाली. $saved जतन झाल्या; उर्वरित ओळी स्थानिक पातळीवर सुरक्षित आहेत.';
  }

  @override
  String get windowed_loading_older_transactions =>
      'जुने व्यवहार लोड होत आहेत...';

  @override
  String get windowed_load_older_error => 'जुने व्यवहार लोड करता आले नाहीत.';

  @override
  String get windowed_retry_btn => 'पुन्हा प्रयत्न करा';

  @override
  String get windowed_search_older_btn => 'जुने व्यवहार शोधा';

  @override
  String get windowed_search_older_desc =>
      'अलीकडील कालावधीपूर्वीचे व्यवहार लोड करा.';

  @override
  String get windowed_full_export_warn_title =>
      'संपूर्ण इतिहास निर्यात करायचा का?';

  @override
  String get windowed_full_export_warn_body =>
      'अलीकडील कालावधीबाहेरील जुने व्यवहार एकदा लोड करून या डिव्हाइसवर जतन केले जातील.';

  @override
  String get windowed_full_export_confirm_btn => 'सर्व निर्यात करा';
}
