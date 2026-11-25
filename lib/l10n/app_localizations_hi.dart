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
  String get settings_language => 'भाषा';

  @override
  String get settings_language_subtitle => 'ऐप की भाषा चुनें';

  @override
  String get settings_title => 'सेटिंग्स';

  @override
  String get settings_subtitle => 'बडी को अपने अनुसार अनुकूलित करें';

  @override
  String get settings_chip_autodetect => 'ऑटो-डिटेक्ट';

  @override
  String get settings_chip_on => 'चालू';

  @override
  String get settings_chip_off => 'बंद';

  @override
  String get settings_chip_theme => 'थीम';

  @override
  String get settings_section_appearance => 'दिखावट';

  @override
  String get settings_section_currency_region => 'मुद्रा और क्षेत्र';

  @override
  String get settings_country_currency_title => 'देश और मुद्रा';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol  (केवल प्रदर्शन — राशियां परिवर्तित नहीं की जाती हैं)';
  }

  @override
  String get settings_non_india_tip_active =>
      'स्वचालित ट्रैकिंग के लिए, अपने बैंक ऐप में लेनदेन अलर्ट चालू करें। बडी उन्हें स्वचालित रूप से पहचान लेगा।';

  @override
  String get settings_non_india_tip_pending =>
      'आपके देश के लिए स्वचालित पहचान धीरे-धीरे शुरू की जा रही है। अभी के लिए लेनदेन मैन्युअल रूप से जोड़ें — तैयार होने पर यह सक्रिय हो जाएगा।';

  @override
  String get settings_section_home_balance => 'होम बैलेंस';

  @override
  String get settings_home_balance_debts_title => 'उधार और ऋण शामिल करें';

  @override
  String get settings_home_balance_debts_sub_on =>
      'ऋण आपके बैलेंस में गिने जाते हैं';

  @override
  String get settings_home_balance_debts_sub_off =>
      'ऋण अलग से ट्रैक किए जाते हैं';

  @override
  String get settings_section_smart_tracking => 'स्मार्ट ट्रैकिंग';

  @override
  String get settings_smart_tracking_title => 'बैंक सूचनाएं ट्रैक करें';

  @override
  String get settings_smart_tracking_subtitle =>
      'आने वाले लेनदेन को स्वचालित रूप से रिकॉर्ड करें';

  @override
  String get settings_battery_optimization_title => 'बैटरी अनुकूलन अक्षम करें';

  @override
  String get settings_battery_optimization_subtitle =>
      'पृष्ठभूमि में पहचान को विश्वसनीय रखता है';

  @override
  String get settings_autostart_title => 'ऑटोस्टार्ट एक्सेस सक्षम करें';

  @override
  String get settings_autostart_subtitle =>
      'Vivo, Xiaomi, Oppo और Samsung पर आवश्यक है';

  @override
  String get settings_snack_auto_detect_enabled =>
      'ऑटो-डिटेक्शन सक्षम किया गया!';

  @override
  String get settings_snack_auto_detect_disabled =>
      'ऑटो-डिटेक्शन अक्षम किया गया';

  @override
  String settings_snack_error_toggle(String error) {
    return 'त्रुटि: $error';
  }

  @override
  String get settings_section_data => 'डेटा';

  @override
  String get settings_clear_today_title => 'आज का डेटा साफ़ करें';

  @override
  String get settings_clear_today_subtitle =>
      'केवल आज दर्ज किए गए रिकॉर्ड हटाएं';

  @override
  String get settings_clear_today_dialog_title => 'आज का डेटा साफ़ करें?';

  @override
  String get settings_clear_today_dialog_msg =>
      'यह आज के सभी लेनदेन को हटा देगा। इसे पूर्ववत नहीं किया जा सकता।';

  @override
  String settings_snack_deleted_today(int count) {
    return 'आज से $count लेनदेन हटा दिए गए';
  }

  @override
  String get settings_clear_month_title => 'इस महीने का डेटा साफ़ करें';

  @override
  String get settings_clear_month_subtitle =>
      'इस महीने दर्ज किए गए रिकॉर्ड हटाएं';

  @override
  String get settings_clear_month_dialog_title => 'इस महीने का डेटा साफ़ करें?';

  @override
  String get settings_clear_month_dialog_msg =>
      'यह इस महीने के सभी लेनदेन को हटा देगा। इसे पूर्ववत नहीं किया जा सकता।';

  @override
  String settings_snack_deleted_month(int count) {
    return 'इस महीने से $count लेनदेन हटा दिए गए';
  }

  @override
  String get settings_clear_all_title => 'सभी डेटा साफ़ करें';

  @override
  String get settings_clear_all_subtitle => 'हर लेनदेन को स्थायी रूप से मिटाएं';

  @override
  String get settings_clear_all_dialog_title => 'सभी डेटा साफ़ करें?';

  @override
  String get settings_clear_all_dialog_msg =>
      'यह सभी लेनदेन को स्थायी रूप से हटा देगा। इसे पूर्ववत नहीं किया जा सकता।';

  @override
  String get settings_snack_all_data_cleared => 'सभी डेटा साफ़ कर दिया गया';

  @override
  String settings_undo_import_failed(String error) {
    return 'पूर्ववत करना विफल रहा: $error';
  }

  @override
  String get settings_section_help_support => 'सहायता और समर्थन';

  @override
  String get settings_rate_play_title => 'Google Play पर रेटिंग दें';

  @override
  String get settings_rate_play_subtitle =>
      'Play Store पर समीक्षा और रेटिंग साझा करें';

  @override
  String get settings_report_bug_title => 'समस्या की रिपोर्ट करें';

  @override
  String get settings_report_bug_subtitle =>
      'डेवलपर को सीधे समस्या विवरण ईमेल करें';

  @override
  String get settings_request_feature_title => 'नई सुविधा का अनुरोध करें';

  @override
  String get settings_request_feature_subtitle =>
      'बडी को बेहतर बनाने के लिए अपने विचार साझा करें';

  @override
  String get settings_buy_chai_title => 'डेवलपर को चाय पिलाएं ☕';

  @override
  String get settings_buy_chai_subtitle => 'बडी के विकास का समर्थन करें';

  @override
  String get settings_privacy_policy_title => 'गोपनीयता नीति';

  @override
  String get settings_privacy_policy_subtitle =>
      'बडी आपके डेटा और सूचनाओं की सुरक्षा कैसे करता है';

  @override
  String get settings_terms_title => 'सेवा की शर्तें';

  @override
  String get settings_terms_subtitle => 'आवेदन के नियम और शर्तें';

  @override
  String get settings_section_account => 'खाता';

  @override
  String get settings_save_account_title => 'साइन इन करें / खाता सहेजें';

  @override
  String get settings_save_account_subtitle =>
      'अपने सभी गेस्ट डेटा को स्थायी रूप से सुरक्षित रखें';

  @override
  String get settings_sign_out_title => 'साइन आउट';

  @override
  String get settings_sign_out_subtitle =>
      'अपने खाते से सुरक्षित रूप से साइन आउट करें';

  @override
  String get settings_delete_account_title => 'खाता हटाएं';

  @override
  String get settings_delete_account_subtitle =>
      'खाता और क्लाउड डेटा स्थायी रूप से हटाएं';

  @override
  String get settings_action_msg_wait => 'कृपया प्रतीक्षा करें...';

  @override
  String get settings_action_msg_wait_moment =>
      'कृपया कुछ क्षण प्रतीक्षा करें...';

  @override
  String get settings_logout_dialog_title => 'लॉग आउट करें?';

  @override
  String get settings_logout_dialog_msg =>
      'अपने डेटा तक पहुँचने के लिए आपको फिर से साइन इन करना होगा।';

  @override
  String get settings_btn_logout => 'लॉग आउट';

  @override
  String get settings_action_msg_logging_out => 'लॉग आउट हो रहा है...';

  @override
  String get settings_delete_account_dialog_title => 'खाता हटाएं?';

  @override
  String get settings_delete_account_dialog_msg =>
      'यह आपके खाते और सभी डेटा (लेनदेन, श्रेणियां, ऋण, सेटिंग्स) को स्थायी रूप से हटा देगा। इसे पूर्ववत नहीं किया जा सकता।';

  @override
  String get settings_action_msg_deleting => 'खाता हटाया जा रहा है...';

  @override
  String get settings_snack_account_deleted => 'खाता सफलतापूर्वक हटा दिया गया';

  @override
  String get settings_reauth_dialog_title => 'सत्यापन आवश्यक';

  @override
  String get settings_reauth_dialog_msg =>
      'Google को आपका खाता हटाने के लिए पहचान सत्यापन की आवश्यकता है। क्या आप अभी Google से सत्यापित करना चाहते हैं?';

  @override
  String get settings_btn_verify_delete => 'सत्यापित करें और हटाएं';

  @override
  String get settings_snack_deletion_cancelled =>
      'खाता हटाना रद्द कर दिया गया।';

  @override
  String get settings_action_msg_verifying_identity =>
      'पहचान सत्यापित की जा रही है...';

  @override
  String get settings_snack_google_cancelled =>
      'Google सत्यापन रद्द कर दिया गया। खाता नहीं हटाया गया।';

  @override
  String get settings_action_msg_verifying_password =>
      'पासवर्ड सत्यापित किया जा रहा है...';

  @override
  String get settings_snack_incorrect_password =>
      'गलत पासवर्ड। खाता नहीं हटाया गया।';

  @override
  String get settings_btn_cancel => 'रद्द करें';

  @override
  String get settings_btn_delete => 'हटाएं';

  @override
  String get settings_btn_confirm => 'पुष्टि करें';

  @override
  String get settings_type_delete_title => 'अंतिम पुष्टि';

  @override
  String get settings_type_delete_prefix => 'टाइप करें ';

  @override
  String get settings_type_delete_keyword => 'DELETE';

  @override
  String get settings_type_delete_suffix =>
      ' अपने खाते और सभी डेटा को स्थायी रूप से हटाने के लिए।';

  @override
  String get settings_type_delete_hint => 'DELETE';

  @override
  String get settings_btn_delete_forever => 'हमेशा के लिए हटाएं';

  @override
  String get settings_password_dialog_title => 'पासवर्ड फिर से दर्ज करें';

  @override
  String get settings_password_dialog_msg =>
      'सुरक्षा के लिए, खाता हटाने की पुष्टि करने के लिए कृपया अपना पासवर्ड फिर से दर्ज करें।';

  @override
  String get settings_password_dialog_hint => 'पासवर्ड';

  @override
  String settings_footer_version(String version) {
    return 'बडी $version';
  }

  @override
  String get settings_footer_tagline =>
      'सरल व्यक्तिगत वित्त प्रबंधन के लिए निर्मित';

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
  String get csv_export_saved_title => 'डाउनलोड्स में सहेजा गया';

  @override
  String csv_export_saved_message(String fileName) {
    return 'डाउनलोड्स में $fileName के रूप में सहेजा गया';
  }

  @override
  String get common_share => 'साझा करें';

  @override
  String get settings_import_csv => 'CSV फ़ाइल आयात करें';

  @override
  String get settings_import_csv_subtitle => 'CSV फ़ाइल से लेन-देन आयात करें';

  @override
  String get csv_import_title => 'CSV आयात करें';

  @override
  String get csv_import_empty_file => 'चयनित फ़ाइल खाली है।';

  @override
  String get csv_excel_file_unsupported =>
      'यह एक Excel फ़ाइल है। इसे खोलें और Save As > CSV का उपयोग करें, फिर CSV आयात करें।';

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
  String get csv_import_format_autodetect => 'स्वतः पहचान';

  @override
  String get csv_import_format_buddy => 'Buddy निर्यात';

  @override
  String get csv_import_format_other => 'अन्य CSV फ़ाइल';

  @override
  String get csv_import_format_generic => 'अन्य CSV फ़ाइल';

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
  String csv_import_transfers_title(int count) {
    return 'छोड़े गए अंतरण ($count)';
  }

  @override
  String get csv_import_transfers_toggle => 'फिर भी अंतरण आयात करें';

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
  String get csv_import_column_mapping_title => 'कॉलम मैपिंग';

  @override
  String get csv_import_change_columns_button => 'कॉलम बदलें';

  @override
  String get csv_import_column_col_date => 'दिनांक';

  @override
  String get csv_import_column_col_time => 'समय';

  @override
  String get csv_import_column_col_amount => 'राशि';

  @override
  String get csv_import_column_col_income => 'आय राशि';

  @override
  String get csv_import_column_col_expense => 'खर्च राशि';

  @override
  String get csv_import_column_col_type => 'प्रकार';

  @override
  String get csv_import_column_col_category => 'श्रेणी';

  @override
  String get csv_import_column_col_note => 'विवरण';

  @override
  String get csv_import_column_col_wallet => 'खाता / बटुआ (अनदेखा)';

  @override
  String get csv_import_column_col_currency => 'मुद्रा (अनदेखा)';

  @override
  String get csv_import_column_col_ignore => 'अनदेखा करें';

  @override
  String get csv_import_column_apply => 'कॉलम मैपिंग लागू करें';

  @override
  String get csv_import_column_required_error =>
      'कृपया दिनांक और राशि (या अलग आय/खर्च) कॉलम चुनें';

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

  @override
  String get settings_undo_import => 'आयात पूर्ववत करें';

  @override
  String get settings_undo_import_subtitle =>
      'हाल के CSV आयात वापस लें और आयातित लेनदेन हटाएं';

  @override
  String get csv_import_progress_title => 'लेनदेन आयात हो रहे हैं';

  @override
  String csv_import_progress_status(int completed, int total) {
    return '$total में से $completed लेनदेन आयात हो रहे हैं...';
  }

  @override
  String get csv_import_progress_offline =>
      'इस डिवाइस पर सहेजा गया, ऑनलाइन होने पर सिंक होगा';

  @override
  String get csv_import_cancel_button => 'रद्द करें';

  @override
  String get csv_import_cancel_confirm_title => 'आयात रद्द करें?';

  @override
  String get csv_import_cancel_confirm_message =>
      'क्या आप आयात रोकना चाहते हैं? पहले से सहेजे गए सभी लेनदेन आपके खाते में रहेंगे और उन्हें पूर्ववत किया जा सकता है।';

  @override
  String get csv_import_cancel_confirm_yes => 'आयात रद्द करें';

  @override
  String get csv_import_cancel_confirm_no => 'आयात जारी रखें';

  @override
  String get csv_import_success_title => 'आयात पूरा हुआ';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लेनदेन',
      one: '1 लेनदेन',
    );
    return 'सफलतापूर्वक $_temp0 आयात किए गए';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लेनदेन',
      one: '1 लेनदेन',
    );
    return '$_temp0 स्थानीय रूप से सहेजे गए। ऑनलाइन होने पर सिंक होंगे।';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आयात रद्द किया गया। $count लेनदेन सहेजे गए।',
      one: 'आयात रद्द किया गया। 1 लेनदेन सहेजा गया।',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_undo_action => 'पूर्ववत करें';

  @override
  String get csv_import_undo_title => 'आयात पूर्ववत करें';

  @override
  String get csv_import_undo_confirm_title => 'आयातित लेनदेन हटाएं?';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return 'क्या आप $date को आयातित $count लेनदेन हटाना चाहते हैं? उनमें किया गया कोई भी संपादन भी स्थायी रूप से हट जाएगा।';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return 'इस आयात के दौरान बनाई गई अप्रयुक्त श्रेणियां भी हटाएं ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आयातित लेनदेन हटा दिए गए',
      one: '1 आयातित लेनदेन हटाया गया',
    );
    return 'सफलतापूर्वक $_temp0';
  }

  @override
  String get csv_import_undo_already_undone =>
      'यह आयात बैच पहले ही पूर्ववत किया जा चुका है';

  @override
  String get csv_import_no_batches_to_undo =>
      'पूर्ववत करने के लिए कोई हालिया आयात उपलब्ध नहीं है';

  @override
  String get csv_import_select_batch_to_undo =>
      'पूर्ववत करने के लिए आयात चुनें';

  @override
  String get csv_import_quota_warning =>
      'बड़ी फ़ाइलें आयात करने से Firebase की दैनिक सीमा समाप्त हो सकती है';

  @override
  String get common_skip => 'छोड़ें';

  @override
  String get common_continue => 'जारी रखें';

  @override
  String get common_now => 'अभी';

  @override
  String get common_just_now => 'अभी-अभी';

  @override
  String get common_not_now => 'अभी नहीं';

  @override
  String get auth_already_have_account => 'क्या आपके पास पहले से खाता है?  ';

  @override
  String get auth_sign_in => 'साइन इन करें';

  @override
  String get onboarding_step0_headline => 'अपनी भाषा चुनें';

  @override
  String get onboarding_step0_body => 'आप इसे कभी भी सेटिंग में बदल सकते हैं।';

  @override
  String get onboarding_step1_headline =>
      'आप कहाँ स्थित हैं?\nअपनी मुद्रा चुनें।';

  @override
  String get onboarding_step1_body =>
      'ऑटो-ट्रैकिंग और मुद्रा प्रतीक विशेष रूप से आपके देश के अनुसार सेट किए जाएंगे।';

  @override
  String get onboarding_step2_headline => 'आपका खर्च\nखुद दर्ज होता है।';

  @override
  String get onboarding_step2_body =>
      'हमेशा की तरह किसी भी बैंक या वॉलेट से भुगतान करें। बडी भुगतान अलर्ट पहचानकर उसे दर्ज कर लेता है।';

  @override
  String get onboarding_step3_headline => 'हम कभी आपके\nओटीपी नहीं पढ़ते।';

  @override
  String get onboarding_step3_body =>
      'अलर्ट आपके फ़ोन पर ही फ़िल्टर होते हैं। बैंक ओटीपी और व्यक्तिगत चैट अनदेखे किए जाते हैं।';

  @override
  String onboarding_step4_headline(String symbol) {
    return 'हर प्रो टूल।\n${symbol}0 हमेशा के लिए।';
  }

  @override
  String get onboarding_step4_body =>
      'हीटमैप, श्रेणी विश्लेषण और दोस्तों के साथ उधारी ट्रैकिंग पहले दिन से अनलॉक हैं।';

  @override
  String get onboarding_step4_cta => 'मुफ्त ट्रैकिंग शुरू करें';

  @override
  String get onboarding_footer_free_forever =>
      'हमेशा के लिए मुफ्त। कोई विज्ञापन नहीं। पूरी तरह निजी।';

  @override
  String get onboarding_permission_title => 'नोटिफिकेशन एक्सेस की अनुमति दें';

  @override
  String get onboarding_permission_body =>
      'बडी आपके खर्चों को दर्ज करने के लिए आपके फोन पर बैंक और यूपीआई भुगतान अलर्ट पढ़ता है। ओटीपी और व्यक्तिगत चैट को नजरअंदाज किया जाता है, और आप इसे कभी भी सेटिंग्स में बंद कर सकते हैं।';

  @override
  String get onboarding_permission_allow => 'अनुमति दें और जारी रखें';

  @override
  String get onboarding_stage_bank_alert => 'बैंक अलर्ट';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return '$merchant को $channel से $amount भुगतान किया';
  }

  @override
  String get onboarding_categorized_and_logged => 'वर्गीकृत और दर्ज किया गया';

  @override
  String get onboarding_reading_alert => 'अलर्ट पढ़ा जा रहा है…';

  @override
  String get onboarding_filter_active_title => 'ऑन-डिवाइस फ़िल्टर सक्रिय';

  @override
  String get onboarding_filter_active_subtitle =>
      'केवल भुगतान अलर्ट उपयोग किए जाते हैं। कुछ और नहीं।';

  @override
  String get onboarding_sample_otp_title => 'आपका लॉगिन ओटीपी 482910 है';

  @override
  String get onboarding_sample_otp_sub => 'ओटीपी और पासवर्ड एसएमएस';

  @override
  String get onboarding_badge_ignored => 'अनदेखा';

  @override
  String get onboarding_sample_chat_title =>
      'अरे, क्या हम दोपहर के भोजन के लिए मिल रहे हैं?';

  @override
  String get onboarding_sample_chat_sub => 'व्यक्तिगत चैट';

  @override
  String get onboarding_sample_bank_sub => 'सत्यापित बैंक लेनदेन अलर्ट';

  @override
  String get onboarding_badge_logged => 'दर्ज किया';

  @override
  String get onboarding_tab_heatmaps => 'हीटमैप';

  @override
  String get onboarding_tab_borrow_lend => 'उधार व कर्ज';

  @override
  String get onboarding_tab_categories => 'श्रेणियाँ';

  @override
  String onboarding_heatmap_title(String month) {
    return '$month खर्च हीटमैप';
  }

  @override
  String get onboarding_heatmap_daily_avg => 'दैनिक औसत';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return 'अधिकतम ($monthShort 5)';
  }

  @override
  String get onboarding_debt_tracker_title => 'उधार व कर्ज ट्रैकर';

  @override
  String get onboarding_sample_debt_sub => 'दिया • डिनर बिल विभाजन';

  @override
  String get onboarding_sample_debt_due => '3 दिनों में देय';

  @override
  String get onboarding_sample_debt_settle => '1-टैप सेटल';

  @override
  String get onboarding_top_categories_title => 'शीर्ष खर्च श्रेणियाँ';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return 'कुल $symbol$amount';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return 'कुल का $pct% • $count लेनदेन';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return '${symbol}0 / हमेशा के लिए';
  }

  @override
  String get onboarding_no_subscriptions =>
      'कोई सदस्यता नहीं। कोई विज्ञापन नहीं।';

  @override
  String get onboarding_pro_unlocked => 'हर प्रो फ़ीचर पहले दिन से अनलॉक।';

  @override
  String get onboarding_country_title =>
      'आप कहाँ स्थित हैं?\nअपनी मुद्रा चुनें।';

  @override
  String get onboarding_country_search_hint => '195+ देश या मुद्राएँ खोजें...';

  @override
  String get onboarding_country_no_match => 'कोई मेल खाता देश नहीं मिला';

  @override
  String get onboarding_country_no_match_hint =>
      'ऊपर दिए गए चिप्स में \"अन्य\" पर टैप करें या वर्तनी जांचें';

  @override
  String onboarding_country_private_badge(String symbol) {
    return '100% निजी • कोई बैंक लॉगिन नहीं • ${symbol}0 हमेशा';
  }

  @override
  String get onboarding_pride_title_in => 'गर्व से भारत के लिए तैयार 🇮🇳';

  @override
  String get onboarding_pride_title_ae => 'यूएई के लिए अनुकूलित 🇦🇪';

  @override
  String get onboarding_pride_title_us =>
      'संयुक्त राज्य अमेरिका के लिए निर्मित 🇺🇸';

  @override
  String get onboarding_pride_title_gb => 'यूनाइटेड किंगडम के लिए तैयार 🇬🇧';

  @override
  String get onboarding_pride_title_sa =>
      'सऊदी अरब के लिए विशेष रूप से तैयार 🇸🇦';

  @override
  String get onboarding_pride_title_ca => 'कनाडा के लिए तैयार 🇨🇦';

  @override
  String get onboarding_pride_title_au => 'ऑस्ट्रेलिया के लिए अनुकूलित 🇦🇺';

  @override
  String get onboarding_pride_title_sg => 'सिंगापुर के लिए तैयार 🇸🇬';

  @override
  String get onboarding_pride_title_pk => 'पाकिस्तान के लिए तैयार 🇵🇰';

  @override
  String get onboarding_pride_title_bd => 'बांग्लादेश के लिए तैयार 🇧🇩';

  @override
  String get onboarding_pride_title_ng => 'नाइजीरिया के लिए तैयार 🇳🇬';

  @override
  String get onboarding_pride_title_ke => 'केन्या के लिए तैयार 🇰🇪';

  @override
  String get onboarding_pride_title_de => 'जर्मनी के लिए अनुकूलित 🇩🇪';

  @override
  String get onboarding_pride_title_fr => 'फ्रांस के लिए अनुकूलित 🇫🇷';

  @override
  String get onboarding_pride_title_jp => 'जापान के लिए तैयार 🇯🇵';

  @override
  String get onboarding_pride_title_br => 'ब्राजील के लिए तैयार 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return '$name $flag के लिए तैयार';
  }

  @override
  String get onboarding_pride_sub_in =>
      '₹ (INR) में UPI और 40+ भारतीय बैंकों का ऑटो-डिटेक्शन';

  @override
  String get onboarding_pride_sub_ae =>
      'AED में ENBD, ADCB, FAB और कार्ड्स का ऑटो-डिटेक्शन';

  @override
  String get onboarding_pride_sub_us =>
      '\$ में Chase, BoA, Amex और Apple Pay का ऑटो-डिटेक्शन';

  @override
  String get onboarding_pride_sub_gb =>
      '£ में Monzo, Barclays, Revolut और कार्ड्स का ऑटो-डिटेक्शन';

  @override
  String get onboarding_pride_sub_sa =>
      'SAR में Al Rajhi, SNB, Riyad और mada का ऑटो-डिटेक्शन';

  @override
  String get onboarding_pride_sub_ca =>
      'CA\$ में RBC, TD, Scotiabank और Interac का ऑटो-डिटेक्शन';

  @override
  String get onboarding_pride_sub_au =>
      'A\$ में CommBank, ANZ, NAB और कार्ड्स का ऑटो-डिटेक्शन';

  @override
  String get onboarding_pride_sub_sg =>
      'S\$ में DBS, OCBC, UOB और PayNow का ऑटो-डिटेक्शन';

  @override
  String get onboarding_pride_sub_pk =>
      'Rs में HBL, Meezan, Raast और JazzCash का ऑटो-डिटेक्शन';

  @override
  String get onboarding_pride_sub_bd =>
      '৳ में bKash, Nagad और स्थानीय बैंकों का ऑटो-डिटेक्शन';

  @override
  String get onboarding_pride_sub_ng =>
      '₦ में GTBank, Access, Zenith और ट्रांसफ़र का ऑटो-डिटेक्शन';

  @override
  String get onboarding_pride_sub_ke =>
      'KSh में M-PESA और केन्याई बैंक अलर्ट का ऑटो-डिटेक्शन';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return '$symbol ($code) में 100% ऑन-डिवाइस निजी ट्रैकिंग';
  }

  @override
  String get category_food_and_dining => 'भोजन व खानपान';

  @override
  String get category_groceries => 'किराना';

  @override
  String get category_transport => 'परिवहन';

  @override
  String get category_fuel => 'ईंधन';

  @override
  String get category_gym_and_fitness => 'जिम और फिटनेस';

  @override
  String get category_medical => 'चिकित्सा';

  @override
  String get category_education => 'शिक्षा';

  @override
  String get category_rent => 'किराया';

  @override
  String get category_bills_and_utilities => 'बिल व उपयोगिताएँ';

  @override
  String get category_recharge => 'रिचार्ज';

  @override
  String get category_coffee => 'कॉफ़ी';

  @override
  String get category_travel => 'यात्रा';

  @override
  String get category_party => 'पार्टी';

  @override
  String get category_gifts_and_charity => 'उपहार और दान';

  @override
  String get category_subscriptions => 'सदस्यताएँ';

  @override
  String get category_local_food => 'स्थानीय भोजन';

  @override
  String get category_wifi => 'वाई-फ़ाई';

  @override
  String get category_lending => 'उधार दिया';

  @override
  String get category_salary => 'वेतन';

  @override
  String get category_freelance => 'फ़्रीलांस';

  @override
  String get category_business => 'व्यापार';

  @override
  String get category_investment => 'निवेश';

  @override
  String get category_interest => 'ब्याज';

  @override
  String get category_refund => 'रिफंड';

  @override
  String get category_gift => 'उपहार';

  @override
  String get category_cashback => 'कैशबैक';

  @override
  String get category_rental_income => 'किराया आय';

  @override
  String get category_borrowing => 'उधार लिया';

  @override
  String get category_other => 'अन्य';

  @override
  String get type_income => 'आय';

  @override
  String get type_expense => 'व्यय';

  @override
  String onboarding_step_indicator(int current, int total) {
    return 'चरण $current का $total';
  }

  @override
  String get auth_sign_in_button => 'साइन इन';

  @override
  String get auth_create_account => 'खाता बनाएं';

  @override
  String get auth_no_internet =>
      'इंटरनेट कनेक्शन नहीं है। कृपया अपना नेटवर्क जांचें।';

  @override
  String get auth_login_success => 'सफलतापूर्वक लॉगिन हो गया!';

  @override
  String get auth_google_success =>
      'Google के साथ सफलतापूर्वक साइन इन किया गया!';

  @override
  String get auth_sign_in_cancelled => 'साइन-इन रद्द किया गया';

  @override
  String get auth_guest_success => 'अतिथि के रूप में जारी रख रहे हैं';

  @override
  String get auth_enter_email_first =>
      'पहले ऊपर दिए गए बॉक्स में अपना ईमेल दर्ज करें';

  @override
  String get auth_password_reset_sent =>
      'पासवर्ड रीसेट लिंक भेज दिया गया! अपना इनबॉक्स जांचें।';

  @override
  String get auth_welcome_back => 'वापसी पर स्वागत है';

  @override
  String get auth_sign_in_subtitle => 'अपने Buddy खाते में साइन इन करें';

  @override
  String get auth_label_email_address => 'ईमेल पता';

  @override
  String get auth_hint_email => 'अपना ईमेल दर्ज करें ';

  @override
  String get auth_error_enter_email => 'कृपया अपना ईमेल दर्ज करें';

  @override
  String get auth_error_valid_email => 'एक मान्य ईमेल पता दर्ज करें';

  @override
  String get auth_label_password => 'पासवर्ड';

  @override
  String get auth_hint_password => 'अपना पासवर्ड दर्ज करें';

  @override
  String get auth_error_enter_password => 'कृपया अपना पासवर्ड दर्ज करें';

  @override
  String get auth_error_password_min_length =>
      'पासवर्ड कम से कम 6 अक्षरों का होना चाहिए';

  @override
  String get auth_forgot_password => 'पासवर्ड भूल गए?';

  @override
  String get auth_signing_in => 'साइन इन हो रहा है...';

  @override
  String get auth_or_continue_with => 'या इसके साथ जारी रखें';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => 'अतिथि';

  @override
  String get auth_dont_have_account => 'खाता नहीं है? ';

  @override
  String get auth_signup_success => 'खाता सफलतापूर्वक बन गया!';

  @override
  String get auth_signup_subtitle =>
      'आसानी से अपने पैसों को ट्रैक करना शुरू करें';

  @override
  String get auth_label_full_name => 'पूरा नाम';

  @override
  String get auth_hint_full_name => 'अपना पूरा नाम दर्ज करें';

  @override
  String get auth_error_enter_name => 'कृपया अपना नाम दर्ज करें';

  @override
  String get auth_error_name_min_length =>
      'नाम कम से कम 2 अक्षरों का होना चाहिए';

  @override
  String get auth_hint_email_example => 'name@example.com';

  @override
  String get auth_hint_password_min => 'कम से कम 6 अक्षर';

  @override
  String get auth_error_enter_password_signup => 'कृपया एक पासवर्ड दर्ज करें';

  @override
  String get auth_label_confirm_password => 'पासवर्ड की पुष्टि करें';

  @override
  String get auth_hint_confirm_password => 'अपना पासवर्ड फिर से दर्ज करें';

  @override
  String get auth_error_confirm_password => 'कृपया अपने पासवर्ड की पुष्टि करें';

  @override
  String get auth_error_passwords_do_not_match => 'पासवर्ड मेल नहीं खाते';

  @override
  String get auth_creating_account => 'खाता बन रहा है...';

  @override
  String get common_or => 'या';

  @override
  String get auth_continue_with_google => 'Google के साथ जारी रखें';

  @override
  String get auth_already_have_account_prompt => 'पहले से एक खाता है? ';

  @override
  String get auth_explore_as_guest =>
      'साइन इन किए बिना अतिथि के रूप में एक्सप्लोर करें';

  @override
  String get auth_password_weak => 'कमज़ोर (8+ वर्ण और संख्याएं उपयोग करें)';

  @override
  String get auth_password_good => 'अच्छा पासवर्ड';

  @override
  String get auth_password_strong => 'मजबूत पासवर्ड';

  @override
  String get auth_password_min_chars => 'कम से कम 6 अक्षर';

  @override
  String get auth_trust_encryption =>
      '256-बिट AES एन्क्रिप्शन  •  ऑफलाइन-फर्स्ट  •  निजी';

  @override
  String get auth_trust_consent =>
      'आपकी वित्तीय जानकारी आपकी अनुमति के बिना कभी भी आपके डिवाइस से बाहर नहीं जाती।';

  @override
  String get date_today => 'आज';

  @override
  String get date_yesterday => 'कल';

  @override
  String get home_greeting_morning => 'सुप्रभात,';

  @override
  String get home_greeting_afternoon => 'शुभ दोपहर,';

  @override
  String get home_greeting_evening => 'शुभ संध्या,';

  @override
  String get home_balance_label => 'बैलेंस';

  @override
  String get home_monthly_income_label => 'मासिक आय';

  @override
  String get home_monthly_expenses_label => 'मासिक खर्च';

  @override
  String get home_tab_balance => 'बैलेंस';

  @override
  String get home_tab_income => 'आय';

  @override
  String get home_tab_expense => 'खर्च';

  @override
  String get home_badge_net_available => 'शुद्ध उपलब्ध';

  @override
  String get home_badge_deficit => 'इस महीने घाटा';

  @override
  String get home_badge_received => 'इस महीने कुल प्राप्त';

  @override
  String get home_badge_spent => 'इस महीने कुल खर्च';

  @override
  String get home_badge_debts_excluded => 'ऋण शामिल नहीं';

  @override
  String get home_header_recent_income => 'हालिया आय';

  @override
  String get home_header_recent_expenses => 'हालिया खर्च';

  @override
  String get home_header_recent_transactions => 'हाल के लेनदेन';

  @override
  String get home_header_history => 'इतिहास';

  @override
  String get home_empty_income_title => 'कोई आय लेनदेन नहीं';

  @override
  String get home_empty_expenses_title => 'कोई खर्च लेनदेन नहीं';

  @override
  String get home_empty_transactions_title => 'अभी तक कोई लेनदेन नहीं';

  @override
  String get home_empty_income_sub => 'आय लेनदेन जोड़ने के लिए टैप करें';

  @override
  String get home_empty_expenses_sub => 'खर्च लेनदेन जोड़ने के लिए टैप करें';

  @override
  String get home_empty_transactions_sub =>
      'अपना पहला लेनदेन जोड़ने के लिए टैप करें';

  @override
  String get home_cta_view_all_income => 'इतिहास में सभी आय देखें';

  @override
  String get home_cta_view_all_expenses => 'इतिहास में सभी खर्च देखें';

  @override
  String get home_cta_view_all_transactions => 'इतिहास में सभी लेनदेन देखें';

  @override
  String get home_prompt_active_snackbar =>
      'ऑटो-ट्रैकिंग सक्रिय है! बैंक और UPI SMS स्वचालित रूप से लॉग होंगे।';

  @override
  String get home_prompt_title => 'ऑटो-ट्रैकिंग चालू करें?';

  @override
  String get home_prompt_desc =>
      'बडी बैंक और UPI सूचनाओं को सुरक्षित रूप से पढ़कर आपके खर्चों को स्वचालित रूप से ट्रैक कर सकता है ताकि आपको उन्हें कभी भी मैन्युअल रूप से लॉग न करना पड़े।';

  @override
  String get home_prompt_f1_title => 'त्वरित और परेशानी मुक्त';

  @override
  String get home_prompt_f1_desc =>
      'GPay, PhonePe, Paytm और SMS से खर्चों को स्वतः लॉग करता है';

  @override
  String get home_prompt_f2_title => '100% निजी और डिवाइस पर';

  @override
  String get home_prompt_f2_desc =>
      'सूचनाएं स्थानीय रूप से पढ़ी जाती हैं। कोई भी SMS डेटा कभी भी आपके डिवाइस से बाहर नहीं जाता है';

  @override
  String get home_prompt_f3_title => 'किसी भी समय पूर्ण नियंत्रण';

  @override
  String get home_prompt_f3_desc => 'जब चाहें सेटिंग में इसे रोकें या बंद करें';

  @override
  String get home_prompt_enable_snackbar =>
      'ऑटो-ट्रैकिंग शुरू करने के लिए नोटिफिकेशन एक्सेस सेटिंग्स में \"Buddy\" को सक्षम करें!';

  @override
  String get home_prompt_btn_turn_on => 'ऑटो-ट्रैकिंग चालू करें';

  @override
  String get home_prompt_btn_maybe_later => 'शायद बाद में';

  @override
  String get txn_edit_title => 'लेनदेन संपादित करें';

  @override
  String get txn_new_title => 'नया लेनदेन';

  @override
  String get txn_record_expense_subtitle => 'अपना किया गया खर्च दर्ज करें';

  @override
  String get txn_record_income_subtitle => 'अपनी प्राप्त आय दर्ज करें';

  @override
  String get txn_amount_label => 'राशि';

  @override
  String get txn_category_label => 'श्रेणी';

  @override
  String get txn_note_optional_label => 'नोट (वैकल्पिक)';

  @override
  String get txn_date_label => 'तारीख';

  @override
  String get txn_note_hint =>
      'उदा., दोस्तों के साथ दोपहर का भोजन, किराने का सामान...';

  @override
  String txn_view_all_categories(int count) {
    return 'सभी देखें ($count)';
  }

  @override
  String txn_more_count(int count) {
    return 'अधिक ($count)';
  }

  @override
  String get txn_category_selected => 'चयनित';

  @override
  String get txn_more_categories => 'अधिक श्रेणियां';

  @override
  String txn_more_options_count(int count) {
    return '+$count और विकल्प';
  }

  @override
  String get txn_view_all_category_options => 'सभी श्रेणी विकल्प देखें';

  @override
  String get txn_expense_categories_title => 'खर्च श्रेणियां';

  @override
  String get txn_income_categories_title => 'आय श्रेणियां';

  @override
  String txn_categories_available(int count) {
    return '$count श्रेणियां उपलब्ध';
  }

  @override
  String get txn_search_categories_hint => 'श्रेणियां खोजें...';

  @override
  String get txn_no_categories_found => 'कोई श्रेणी नहीं मिली';

  @override
  String get txn_delete_category_title => 'श्रेणी हटाएं?';

  @override
  String txn_delete_category_confirm(String name) {
    return 'क्या आप वाकई \"$name\" को हटाना चाहते हैं?\n\nइस श्रेणी के मौजूदा लेनदेन बरकरार रहेंगे, लेकिन यह श्रेणी आपकी सूची से हटा दी जाएगी।';
  }

  @override
  String txn_category_deleted(String name) {
    return 'श्रेणी \"$name\" हटा दी गई';
  }

  @override
  String txn_delete_category_error(String error) {
    return 'श्रेणी हटाने में विफल: $error';
  }

  @override
  String get txn_update_expense => 'खर्च अपडेट करें';

  @override
  String get txn_update_income => 'आय अपडेट करें';

  @override
  String get txn_save_expense => 'खर्च सहेजें';

  @override
  String get txn_save_income => 'आय सहेजें';

  @override
  String get txn_error_enter_amount => 'कृपया एक राशि दर्ज करें';

  @override
  String get txn_error_valid_amount => 'कृपया एक वैध राशि दर्ज करें';

  @override
  String get txn_error_select_category => 'कृपया एक श्रेणी चुनें';

  @override
  String get txn_updated_online => 'लेनदेन अपडेट हो गया!';

  @override
  String get txn_updated_offline =>
      'लेनदेन स्थानीय रूप से अपडेट हो गया! (ऑनलाइन होने पर सिंक होगा)';

  @override
  String get txn_saved_online => 'लेनदेन सहेजा गया!';

  @override
  String get txn_saved_offline =>
      'लेनदेन स्थानीय रूप से सहेजा गया! (ऑनलाइन होने पर सिंक होगा)';

  @override
  String get txn_save_failed => 'सहेजने में विफल। कृपया पुन: प्रयास करें।';

  @override
  String get cat_create_title => 'श्रेणी बनाएं';

  @override
  String get cat_add_custom_expense => 'एक कस्टम खर्च श्रेणी जोड़ें';

  @override
  String get cat_add_custom_income => 'एक कस्टम आय श्रेणी जोड़ें';

  @override
  String get cat_preview_default => 'श्रेणी पूर्वावलोकन';

  @override
  String get cat_expense_custom_subtitle => 'खर्च • कस्टम श्रेणी';

  @override
  String get cat_income_custom_subtitle => 'आय • कस्टम श्रेणी';

  @override
  String get cat_preview_badge => 'पूर्वावलोकन';

  @override
  String get cat_name_label => 'श्रेणी का नाम';

  @override
  String get cat_name_hint => 'उदा., स्टारबक्स, किताबें, जिम';

  @override
  String get cat_color_label => 'श्रेणी का रंग';

  @override
  String get cat_choose_icon_label => 'आइकन चुनें';

  @override
  String get cat_save_button => 'श्रेणी सहेजें';

  @override
  String cat_added_success(String name) {
    return 'श्रेणी \"$name\" जोड़ी गई';
  }

  @override
  String get detail_appbar_title => 'लेनदेन विवरण';

  @override
  String get detail_subtitle_income => 'आय • बडी में दर्ज';

  @override
  String get detail_subtitle_expense => 'खर्च • बडी में दर्ज';

  @override
  String get detail_badge_auto => 'ऑटो';

  @override
  String get detail_total_income_received => 'प्राप्त कुल आय';

  @override
  String get detail_total_amount_spent => 'खर्च की गई कुल राशि';

  @override
  String get detail_recorded_in_buddy => 'बडी में दर्ज';

  @override
  String get detail_meta_time_label => 'समय';

  @override
  String get detail_meta_time_subvalue => 'दर्ज किया गया';

  @override
  String get detail_meta_category_subvalue => 'वर्गीकरण';

  @override
  String get detail_meta_id_label => 'लेनदेन आईडी';

  @override
  String get detail_meta_id_subvalue => 'सिस्टम संदर्भ';

  @override
  String get detail_entry_source_header => 'प्रविष्टि स्रोत';

  @override
  String get detail_source_manual_name => 'मैन्युअल प्रविष्टि';

  @override
  String get detail_source_manual_sub => 'बडी में मैन्युअल रूप से बनाया गया';

  @override
  String get detail_source_manual_badge => 'मैन्युअल';

  @override
  String get detail_source_bank_sms => 'बैंक एसएमएस';

  @override
  String get detail_source_smart_auto => 'स्मार्ट ऑटो-डिटेक्शन';

  @override
  String get detail_source_auto_payment => 'ऑटो-डिटेक्टेड भुगतान';

  @override
  String get detail_source_auto_bank_alert => 'ऑटो-डिटेक्टेड बैंक अलर्ट';

  @override
  String get detail_source_smart_sms => 'स्मार्ट एसएमएस डिटेक्शन';

  @override
  String get detail_source_auto_sms => 'एसएमएस के माध्यम से ऑटो-डिटेक्टेड';

  @override
  String get detail_source_auto_generic => 'ऑटो-डिटेक्टेड';

  @override
  String get detail_source_auto_app => 'ऑटो-डिटेक्टेड एप्लिकेशन';

  @override
  String get detail_source_auto_card => 'ऑटो-डिटेक्टेड कार्ड/भुगतान';

  @override
  String get detail_notes_and_remarks => 'नोट्स और टिप्पणियाँ';

  @override
  String get detail_open_receipt => 'रसीद खोलें';

  @override
  String get detail_sheet_title => 'रसीद और निर्यात';

  @override
  String get detail_sheet_subtitle => 'डिजिटल पीडीएफ विवरण तैयार है';

  @override
  String get detail_action_open_title => 'दस्तावेज़ खोलें';

  @override
  String get detail_action_open_sub =>
      'अपने डिवाइस पर उच्च-रिज़ॉल्यूशन रसीद देखें';

  @override
  String get detail_action_share_title => 'पीडीएफ रसीद साझा करें';

  @override
  String get detail_action_share_sub =>
      'व्हाट्सएप, मेल, टेलीग्राम या एयरड्रॉप के माध्यम से भेजें';

  @override
  String get detail_action_print_title => 'रसीद प्रिंट करें';

  @override
  String get detail_action_print_sub => 'कनेक्टेड वायरलेस प्रिंटर पर भेजें';

  @override
  String get detail_delete_title => 'लेनदेन हटाएं?';

  @override
  String get detail_delete_confirm =>
      'क्या आप वाकई इस लेनदेन को हटाना चाहते हैं? यह क्रिया पूर्ववत नहीं की जा सकती।';

  @override
  String detail_pdf_error(String error) {
    return 'पीडीएफ जनरेट करने में त्रुटि: $error';
  }

  @override
  String get filtered_title_all => 'सभी लेनदेन';

  @override
  String get filtered_title_income => 'आय लेनदेन';

  @override
  String get filtered_title_expense => 'खर्च लेनदेन';

  @override
  String get filtered_toggle_today => 'आज';

  @override
  String get filtered_toggle_this_month => 'इस महीने';

  @override
  String get filtered_total_label => 'कुल';

  @override
  String get filtered_empty_all => 'कोई लेनदेन नहीं';

  @override
  String get filtered_empty_income => 'कोई आय लेनदेन नहीं';

  @override
  String get filtered_empty_expense => 'कोई खर्च लेनदेन नहीं';

  @override
  String filtered_empty_for_date(String date) {
    return '$date के लिए';
  }

  @override
  String get stats_appbar_title => 'आँकड़े';

  @override
  String get stats_pdf_no_txns => 'इस अवधि के लिए कोई लेनदेन नहीं मिला';

  @override
  String get stats_report_daily => 'दैनिक रिपोर्ट';

  @override
  String get stats_report_weekly => 'साप्ताहिक रिपोर्ट';

  @override
  String get stats_report_monthly => 'मासिक रिपोर्ट';

  @override
  String get stats_report_yearly => 'वार्षिक रिपोर्ट';

  @override
  String get stats_report_ready => 'रिपोर्ट तैयार है';

  @override
  String get stats_pdf_open => 'पीडीएफ खोलें';

  @override
  String get stats_pdf_share => 'पीडीएफ साझा करें';

  @override
  String get stats_pdf_print => 'पीडीएफ प्रिंट करें';

  @override
  String get stats_picker_select_day => 'दिन चुनें';

  @override
  String get stats_picker_select_week => 'सप्ताह चुनें';

  @override
  String get stats_picker_select_month => 'महीना चुनें';

  @override
  String get stats_picker_select_year => 'वर्ष चुनें';

  @override
  String get stats_this_week => 'इस सप्ताह';

  @override
  String get stats_last_week => 'पिछले सप्ताह';

  @override
  String get stats_period_day => 'दिन';

  @override
  String get stats_period_week => 'सप्ताह';

  @override
  String get stats_period_month => 'महीना';

  @override
  String get stats_period_year => 'वर्ष';

  @override
  String get stats_mode_chart => 'चार्ट';

  @override
  String get stats_mode_calendar => 'कैलेंडर';

  @override
  String get stats_total_spent => 'कुल खर्च';

  @override
  String get stats_total_earned => 'कुल कमाई';

  @override
  String stats_pct_of_total(String pct) {
    return 'कुल का $pct%';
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
      other: '$countString श्रेणियां',
      one: '1 श्रेणी',
    );
    return '$_temp0';
  }

  @override
  String get stats_compare_yesterday => 'कल';

  @override
  String get stats_compare_last_week => 'पिछले सप्ताह';

  @override
  String get stats_compare_last_month => 'पिछले महीने';

  @override
  String get stats_compare_last_year => 'पिछले वर्ष';

  @override
  String stats_reset_filter(String name) {
    return 'रीसेट: $name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '$period की तुलना में $pct%';
  }

  @override
  String get stats_tap_slice_to_filter =>
      'फ़िल्टर करने के लिए किसी भाग पर टैप करें';

  @override
  String get stats_no_txns_today => 'आज के लिए कोई लेनदेन दर्ज नहीं है';

  @override
  String stats_nothing_recorded(String range) {
    return '$range के लिए कुछ भी दर्ज नहीं है';
  }

  @override
  String get stats_category_breakdown => 'श्रेणी विवरण';

  @override
  String get stats_reset => 'रीसेट';

  @override
  String get stats_peak_none => 'कोई नहीं';

  @override
  String get stats_avg_txn => 'औसत / लेनदेन';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आज $countString लेनदेन',
      one: 'आज 1 लेनदेन',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => 'मासिक औसत';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString सक्रिय महीने',
      one: '1 सक्रिय महीना',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => 'दैनिक औसत';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString सक्रिय दिन',
      one: '1 सक्रिय दिन',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => 'अधिकतम खर्च';

  @override
  String get stats_peak_income => 'अधिकतम आय';

  @override
  String stats_peak_label(String label) {
    return 'अधिकतम · $label';
  }

  @override
  String get stats_no_activity => 'कोई गतिविधि नहीं';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString लेनदेन',
      one: '1 लेनदेन',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => 'यहाँ कोई खर्च नहीं है';

  @override
  String get stats_empty_title_income => 'यहाँ कोई आय नहीं है';

  @override
  String get stats_empty_sub =>
      'किसी अन्य अवधि को देखने के लिए ऊपर दिए गए तीरों का उपयोग करें।';

  @override
  String get stats_no_txns_found => 'कोई लेनदेन नहीं मिला।';

  @override
  String get debt_snack_separate_on =>
      'अलग मोड चालू: बकाया राशि आपके मुख्य वॉलेट बैलेंस को प्रभावित नहीं करेगी';

  @override
  String get debt_snack_separate_off =>
      'संयुक्त मोड: बकाया राशि आपके मुख्य वॉलेट बैलेंस में जोड़ी जाती है';

  @override
  String get debt_title => 'उधार और ऋण';

  @override
  String get debt_subtitle =>
      'दोस्तों के बकाए, ऋण और पुनर्भुगतान को ट्रैक करें';

  @override
  String get debt_separate_toggle => 'अलग';

  @override
  String get debt_hero_net_balance => 'शुद्ध शेष (नेट बैलेंस)';

  @override
  String get debt_hero_to_receive_lent => 'प्राप्त करना है (उधार दिया)';

  @override
  String get debt_hero_to_pay_borrowed => 'भुगतान करना है (उधार लिया)';

  @override
  String get debt_hero_all_settled => 'सब चुकता';

  @override
  String get debt_hero_you_are_owed_net => 'आपको कुल बकाया मिलना है';

  @override
  String get debt_hero_you_owe_net => 'आपको कुल बकाया देना है';

  @override
  String get debt_hero_no_pending_dues => 'कोई बकाया नहीं';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString प्राप्त करने के लिए लंबित',
      one: '1 प्राप्त करने के लिए लंबित',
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
      other: '$countString भुगतान के लिए लंबित',
      one: '1 भुगतान के लिए लंबित',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => 'प्राप्त करना है';

  @override
  String get debt_tab_to_pay => 'भुगतान करना है';

  @override
  String get debt_sync_dialog_title => 'क्या बकाए को अलग रखना चाहते हैं?';

  @override
  String get debt_sync_dialog_subtitle =>
      'चुनें कि क्या व्यक्तिगत उधार व ऋण का पैसा आपके मुख्य वॉलेट बैलेंस को बदलता है।';

  @override
  String get debt_sync_keep_separate => 'अलग रखें';

  @override
  String get debt_sync_on_desc => 'चालू: बकाया केवल इसी टैब में रहेगा';

  @override
  String get debt_sync_off_desc =>
      'बंद (डिफ़ॉल्ट): बकाया आपके वॉलेट बैलेंस के साथ संयुक्त होगा';

  @override
  String get debt_sync_bullet1_title => 'जब बंद हो (डिफ़ॉल्ट — संयुक्त)';

  @override
  String get debt_sync_bullet1_desc =>
      'दोस्तों द्वारा दिया जाने वाला पैसा आपके कुल बैलेंस में जुड़ता है। जो पैसा आपको देना है वह कट जाता है। दोनों होम और सांख्यिकी में दिखते हैं।';

  @override
  String get debt_sync_bullet2_title => 'जब चालू हो (अलग)';

  @override
  String get debt_sync_bullet2_desc =>
      'उधार और ऋण केवल इसी टैब में रहेगा। आपका मुख्य वॉलेट बैलेंस और सांख्यिकी दोस्तों के बकाए को पूरी तरह अनदेखा करेंगे।';

  @override
  String get debt_sync_bullet3_title => 'आपके खाते में सुरक्षित';

  @override
  String get debt_sync_bullet3_desc =>
      'ऐप रीस्टार्ट और री-इंस्टॉल के दौरान आपकी पसंद स्वचालित रूप से याद रखी जाती है।';

  @override
  String get debt_sync_got_it => 'समझ गया';

  @override
  String get debt_status_all => 'सभी';

  @override
  String get debt_status_pending => 'लंबित';

  @override
  String get debt_status_settled => 'चुकता';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return 'समय पर भुगतान किया ($date)';
  }

  @override
  String get debt_status_paid_on_time => 'समय पर भुगतान किया';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return '$days दिन देर से भुगतान किया ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return '$days दिन देर से भुगतान किया';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return '$date को चुकता किया';
  }

  @override
  String get debt_status_settled_alone => 'चुकता';

  @override
  String get debt_status_due_today => 'आज देय है!';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिनों से बकाया',
      one: '1 दिन से बकाया',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => 'कल देय है';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिनों में देय',
      one: '1 दिन में देय',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => 'दोस्त (उधार दिया)';

  @override
  String get debt_fallback_friend_borrowed => 'दोस्त (उधार लिया)';

  @override
  String debt_given_on_date(String date) {
    return '$date को दिया';
  }

  @override
  String debt_taken_on_date(String date) {
    return '$date को लिया';
  }

  @override
  String get debt_repayment_progress => 'पुनर्भुगतान प्रगति';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '$percent% • $total में से $paid भुगतान किया';
  }

  @override
  String debt_repay_date(String date) {
    return 'चुकता तिथि: $date';
  }

  @override
  String get debt_action_remind => 'याद दिलाएं';

  @override
  String get debt_action_settle => 'चुकता करें';

  @override
  String get debt_action_repay => 'पुनर्भुगतान करें';

  @override
  String get debt_action_reopen => 'पुनः खोलें';

  @override
  String get debt_empty_filtered_title => 'कोई मेल खाता रिकॉर्ड नहीं';

  @override
  String get debt_empty_title => 'अभी तक कोई उधार या ऋण रिकॉर्ड नहीं है';

  @override
  String get debt_empty_filtered_subtitle =>
      'ऊपर एक अलग फ़िल्टर चुनने का प्रयास करें';

  @override
  String get debt_empty_subtitle =>
      'दोस्तों को पैसे उधार दें या देखें कि आपको क्या देना है।\nस्वचालित व्यय और आय ट्रैकिंग पहले से शामिल है!';

  @override
  String get debt_empty_show_all => 'सभी रिकॉर्ड दिखाएं';

  @override
  String get debt_empty_add_first => 'पहला रिकॉर्ड जोड़ें';

  @override
  String get debt_tab_lent => 'उधार दिया';

  @override
  String get debt_tab_borrowed => 'उधार लिया';

  @override
  String get debt_sheet_edit_title => 'बकाया रिकॉर्ड संपादित करें';

  @override
  String get debt_sheet_new_lent_title => 'नया उधार दिया रिकॉर्ड';

  @override
  String get debt_sheet_new_borrow_title => 'नया उधार लिया रिकॉर्ड';

  @override
  String get debt_sheet_lent_sub => 'बाद में लेने के लिए दिए गए पैसे दर्ज करें';

  @override
  String get debt_sheet_borrow_sub =>
      'बाद में चुकाने के लिए उधार लिए गए पैसे दर्ज करें';

  @override
  String get debt_contact_select_title => 'पिछला संपर्क चुनें';

  @override
  String get debt_contact_search_hint => 'संपर्क नाम खोजें...';

  @override
  String get debt_contact_empty => 'कोई संपर्क नहीं मिला';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बकाया रिकॉर्ड',
      one: '1 बकाया रिकॉर्ड',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => 'चुकौती तिथि';

  @override
  String get debt_date_lent => 'उधार देने की तिथि';

  @override
  String get debt_date_borrowed => 'उधार लेने की तिथि';

  @override
  String get debt_error_enter_valid_amount => 'कृपया एक वैध राशि दर्ज करें';

  @override
  String get debt_error_enter_contact => 'कृपया संपर्क नाम दर्ज करें';

  @override
  String get debt_snack_updated_offline =>
      'रिकॉर्ड स्थानीय रूप से अपडेट किया गया! (ऑनलाइन होने पर सिंक होगा)';

  @override
  String get debt_snack_saved_offline =>
      'रिकॉर्ड स्थानीय रूप से सहेजा गया! (ऑनलाइन होने पर सिंक होगा)';

  @override
  String get debt_snack_updated => 'रिकॉर्ड अपडेट हो गया!';

  @override
  String get debt_snack_lent_saved => 'उधार दिया रिकॉर्ड सहेजा गया!';

  @override
  String get debt_snack_borrow_saved => 'उधार लिया रिकॉर्ड सहेजा गया!';

  @override
  String debt_snack_save_failed(String error) {
    return 'सहेजने में विफल: $error';
  }

  @override
  String get debt_error_enter_amount => 'राशि दर्ज करें';

  @override
  String get debt_error_enter_valid_number => 'वैध संख्या दर्ज करें';

  @override
  String get debt_amount_label => 'राशि';

  @override
  String get debt_contact_hint_lent => 'मित्र या संपर्क का नाम';

  @override
  String get debt_contact_hint_borrow => 'ऋणदाता या संपर्क का नाम';

  @override
  String get debt_error_contact_required => 'संपर्क नाम आवश्यक है';

  @override
  String get debt_contact_recent_label => 'हाल ही में:';

  @override
  String get debt_contact_suggestions_label => 'सुझाव:';

  @override
  String debt_contact_more_count(int count) {
    return '+$count और';
  }

  @override
  String get debt_timeline_title => 'चुकौती समयरेखा';

  @override
  String get debt_timeline_overdue => 'अतिदेय';

  @override
  String debt_timeline_days_remaining(int days) {
    return '$days दिन शेष';
  }

  @override
  String debt_timeline_in_days(int days) {
    return '$days दिनों में';
  }

  @override
  String get debt_quick_3_days => '+3 दिन';

  @override
  String get debt_quick_1_week => '+1 सप्ताह';

  @override
  String get debt_quick_2_weeks => '+2 सप्ताह';

  @override
  String get debt_quick_1_month => '+1 महीना';

  @override
  String get debt_urgency_flexible => 'लचीला';

  @override
  String get debt_urgency_normal => 'सामान्य';

  @override
  String get debt_urgency_strict => 'सख्त';

  @override
  String get debt_note_hint => 'नोट या कारण (वैकल्पिक)';

  @override
  String get debt_remind_switch_label => 'चुकौती के दिन याद दिलाएं';

  @override
  String get debt_btn_update => 'रिकॉर्ड अपडेट करें';

  @override
  String get debt_btn_save_lent => 'उधार दिया रिकॉर्ड सहेजें';

  @override
  String get debt_btn_save_borrow => 'उधार लिया रिकॉर्ड सहेजें';

  @override
  String debt_reminder_subject(String amount) {
    return 'दोस्ताना चुकौती अनुस्मारक ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return 'नमस्ते $name,\n\nआशा है आप सकुशल होंगे! $date को उधार लिए गए $amount के संबंध में बस एक दोस्ताना अनुस्मारक।\nजैसी चर्चा हुई थी, अपेक्षित चुकौती तिथि $dueDate थी।\n\nकृपया ट्रांसफर करने के लिए सुविधाजनक समय बताएं। धन्यवाद!';
  }

  @override
  String debt_snack_share_failed(String error) {
    return 'शेयर खोलने में विफल: $error';
  }

  @override
  String get debt_settle_title_lent => 'उधार दी गई राशि चुकता करें';

  @override
  String get debt_settle_title_borrow => 'चुकौती दर्ज करें';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • शेष: $remaining';
  }

  @override
  String get debt_settle_prompt_lent => 'उन्होंने कितना वापस भुगतान किया?';

  @override
  String get debt_settle_prompt_borrow => 'आप कितना चुका रहे हैं?';

  @override
  String get debt_settle_full_chip => 'पूरा';

  @override
  String get debt_settle_note_hint => 'नोट (वैकल्पिक, उदा. GPay, नकद, भाग 1)';

  @override
  String get debt_settle_label_settling => 'चुकता कर रहे हैं';

  @override
  String get debt_settle_label_fully_settled => '✅ पूरी तरह चुकता';

  @override
  String get debt_settle_label_remaining => 'शेष';

  @override
  String get debt_settle_value_done => 'हो गया!';

  @override
  String get debt_settle_record_as_income =>
      'अपने ट्रैकर में आय के रूप में दर्ज करें';

  @override
  String get debt_settle_record_as_expense =>
      'अपने ट्रैकर में व्यय के रूप में दर्ज करें';

  @override
  String get debt_snack_fully_settled => 'पूरी तरह चुकता किया गया!';

  @override
  String debt_snack_partial_payment(String amount) {
    return '$amount का आंशिक भुगतान दर्ज किया गया।';
  }

  @override
  String get debt_btn_confirm_full_settlement => 'पूर्ण निपटान की पुष्टि करें';

  @override
  String get debt_btn_confirm_full_repayment => 'पूर्ण चुकौती की पुष्टि करें';

  @override
  String get debt_btn_record_partial_settlement => 'आंशिक निपटान दर्ज करें';

  @override
  String get debt_btn_record_partial_repayment => 'आंशिक चुकौती दर्ज करें';

  @override
  String get debt_snack_reopened =>
      'रिकॉर्ड को लंबित के रूप में फिर से खोला गया';

  @override
  String get debt_detail_title => 'बकाया रिकॉर्ड का विवरण';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • उधार दिया धन';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • उधार लिया धन';
  }

  @override
  String get debt_detail_direction_lent => 'आपने उधार दिया (लेना है)';

  @override
  String get debt_detail_direction_borrowed => 'आपने उधार लिया (देना है)';

  @override
  String get debt_detail_amount_fully_settled => 'पूरी तरह चुकता';

  @override
  String get debt_detail_amount_remaining => 'शेष राशि';

  @override
  String get debt_detail_amount_to_receive => 'प्राप्त करने योग्य राशि';

  @override
  String get debt_detail_amount_to_repay => 'चुकाने योग्य राशि';

  @override
  String debt_detail_of_original(String amount) {
    return '$amount में से';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return 'भुगतान किया: $amount ($percent%)';
  }

  @override
  String get debt_detail_100_repaid => '100% चुकता';

  @override
  String debt_detail_left_amount(String amount) {
    return 'शेष: $amount';
  }

  @override
  String get debt_detail_meta_initiated => 'प्रारंभ तिथि';

  @override
  String debt_detail_repaid_on(String date) {
    return '$date को चुकाया';
  }

  @override
  String get debt_detail_settled => 'चुकता';

  @override
  String get debt_detail_due_today => 'आज देय है';

  @override
  String debt_detail_days_overdue(num days) {
    return '$days दिन से अतिदेय';
  }

  @override
  String debt_detail_in_days(num days) {
    return '$days दिनों में';
  }

  @override
  String get debt_detail_notif_active =>
      'देय तिथि पुश सूचना अनुस्मारक सक्रिय है';

  @override
  String get debt_detail_note_label => 'नोट';

  @override
  String debt_detail_history_title(int count) {
    return 'निपटान इतिहास ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return 'कुल: +$amount';
  }

  @override
  String get debt_settlement_note_full => 'पूर्ण निपटान';

  @override
  String get debt_settlement_note_partial => 'आंशिक भुगतान';

  @override
  String get debt_btn_record_settlement => 'निपटान दर्ज करें';

  @override
  String get debt_btn_record_repayment => 'चुकौती दर्ज करें';

  @override
  String get debt_btn_send_whatsapp => 'व्हाट्सएप अनुस्मारक भेजें';

  @override
  String get debt_btn_reopen => 'लंबित बकाया के रूप में पुनः खोलें';

  @override
  String get debt_status_due_today_caps => 'आज देय है';

  @override
  String debt_status_overdue_days_abs(num days) {
    return '$days दिनों से बकाया';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return 'लंबित • $days दिनों में देय';
  }

  @override
  String get debt_delete_dialog_title => 'रिकॉर्ड हटाएं?';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return 'क्या आप वाकई $name ($amount) के लिए इस बकाया रिकॉर्ड को हटाना चाहते हैं?';
  }

  @override
  String get debt_delete_linked_txn => 'संबंधित व्यय/आय लेनदेन भी हटाएं';

  @override
  String get debt_snack_deleted => 'रिकॉर्ड हटा दिया गया';

  @override
  String get offline_banner_offline =>
      'आप ऑफ़लाइन हैं • स्थानीय रूप से काम कर रहे हैं';

  @override
  String get offline_banner_online => 'वापस ऑनलाइन • परिवर्तन सिंक हो रहे हैं';

  @override
  String get offline_banner_check => 'जांचें';

  @override
  String get currency_picker_title_existing => 'अपना देश और मुद्रा चुनें';

  @override
  String get currency_picker_title_normal => 'देश और मुद्रा';

  @override
  String get currency_picker_note_existing =>
      'Buddy अब 195+ देशों का समर्थन करता है! कृपया अपना देश चुनें ताकि मनी लोगो और ऑटो-ट्रैकिंग आपकी स्थानीय मुद्रा से मेल खाएं। मौजूदा लेनदेन की राशि अपरिवर्तित रहेगी।';

  @override
  String get currency_picker_note_normal =>
      'मुद्रा बदलने से केवल प्रदर्शन प्रतीक और ऑटो-ट्रैकिंग नियम अपडेट होते हैं। आपके मौजूदा लेनदेन की राशि परिवर्तित नहीं होती है।';

  @override
  String get currency_picker_search_hint => 'देश या मुद्रा खोजें...';

  @override
  String get currency_picker_select_country => 'एक देश चुनें';

  @override
  String currency_picker_save(String flag, String code) {
    return 'सहेजें — $flag $code';
  }

  @override
  String get guest_modal_saved_google =>
      'Google से खाता सहेजा गया! डेटा सुरक्षित है।';

  @override
  String get guest_modal_merged_success =>
      'सफलतापूर्वक मर्ज किया गया! सभी गेस्ट डेटा सहेजा गया।';

  @override
  String get guest_modal_linked_google =>
      'Google से खाता लिंक किया गया! डेटा सुरक्षित है।';

  @override
  String get guest_modal_merged_guest_added =>
      'सफलतापूर्वक मर्ज किया गया! गेस्ट डेटा खाते में जोड़ा गया।';

  @override
  String get guest_modal_created_success =>
      'खाता बनाया गया! आपका सारा डेटा सहेज लिया गया है।';

  @override
  String get guest_modal_signed_in_merged =>
      'साइन इन हो गया! गेस्ट लेनदेन खाते में मर्ज हो गए।';

  @override
  String get guest_modal_existing_title => 'मौजूदा खाता मिला';

  @override
  String guest_modal_existing_msg(String email) {
    return '$email के साथ एक खाता पहले से मौजूद है। क्या आप अपने सभी गेस्ट लेनदेन को इस खाते में मर्ज करना चाहते हैं?';
  }

  @override
  String get guest_modal_btn_merge => 'डेटा मर्ज करें';

  @override
  String get guest_modal_account_exists_title => 'खाता पहले से मौजूद है';

  @override
  String guest_modal_account_exists_msg(String email) {
    return '$email के लिए एक खाता पहले से पंजीकृत है। क्या आप साइन इन पर स्विच करके अपना गेस्ट डेटा मर्ज करना चाहते हैं?';
  }

  @override
  String get guest_modal_btn_signin_merge => 'साइन इन करें और मर्ज करें';

  @override
  String get guest_modal_header_save => 'अपना खाता सहेजें';

  @override
  String get guest_modal_sub_preserve =>
      'अपने सभी लेनदेन को हमेशा के लिए सुरक्षित रखें';

  @override
  String get guest_modal_sub_merge =>
      'अपने गेस्ट डेटा को मौजूदा खाते में मर्ज करें';

  @override
  String get guest_modal_google_save => 'Google से सहेजें';

  @override
  String get guest_modal_google_signin => 'Google से साइन इन करें और मर्ज करें';

  @override
  String get guest_modal_divider_save => 'या ईमेल से सहेजें';

  @override
  String get guest_modal_divider_signin => 'या ईमेल से साइन इन करें';

  @override
  String get guest_modal_btn_save_account => 'खाता सहेजें';

  @override
  String get guest_modal_btn_signin_merge_data =>
      'साइन इन करें और डेटा मर्ज करें';

  @override
  String get guest_modal_loading_saving => 'खाता सहेजा जा रहा है...';

  @override
  String get guest_modal_loading_merging => 'डेटा मर्ज किया जा रहा है...';

  @override
  String get guest_modal_hint_password_create =>
      'एक पासवर्ड बनाएं (कम से कम 6 वर्ण)';

  @override
  String get guest_modal_hint_password_enter => 'अपना खाता पासवर्ड दर्ज करें';

  @override
  String get profile_action_loading => 'कृपया प्रतीक्षा करें...';

  @override
  String get profile_action_loading_moment =>
      'कृपया कुछ क्षण प्रतीक्षा करें...';

  @override
  String get profile_member_recent => 'हाल ही में';

  @override
  String get profile_section_appearance => 'दिखावट';

  @override
  String get profile_section_help => 'सहायता और समर्थन';

  @override
  String get profile_rate_playstore => 'Play Store पर हमें रेटिंग दें';

  @override
  String get profile_rate_playstore_sub =>
      'यदि आपको Buddy पसंद है, तो कृपया समीक्षा लिखें';

  @override
  String get profile_report_bug => 'बग की रिपोर्ट करें';

  @override
  String get profile_request_feature => 'सुविधा का अनुरोध करें';

  @override
  String get profile_buy_chai => 'मुझे चाय पिलाएं';

  @override
  String get profile_privacy_policy => 'गोपनीयता नीति';

  @override
  String get profile_terms => 'सेवा की शर्तें';

  @override
  String get profile_section_account => 'खाता';

  @override
  String get profile_signin_save => 'साइन इन करें / खाता सहेजें';

  @override
  String get profile_signin_save_sub =>
      'अपने सभी गेस्ट डेटा को हमेशा के लिए रखें';

  @override
  String get profile_logout => 'लॉग आउट करें';

  @override
  String get profile_delete_account => 'खाता हटाएं';

  @override
  String get profile_delete_account_sub =>
      'स्थायी रूप से आपका डेटा हटा देता है';

  @override
  String get profile_guest_banner_title => 'अपना गेस्ट डेटा सहेजें';

  @override
  String get profile_guest_banner_sub =>
      'स्थायी रूप से सिंक करने के लिए साइन इन करें या खाता बनाएं।';

  @override
  String get profile_guest_user => 'गेस्ट उपयोगकर्ता';

  @override
  String get profile_add_name => 'अपना नाम जोड़ें';

  @override
  String get profile_guest_signin_badge => 'साइन इन करें';

  @override
  String get profile_guest_tap_save =>
      'साइन इन करने और अपने लेनदेन सहेजने के लिए टैप करें';

  @override
  String profile_member_since(String date) {
    return '$date से सदस्य';
  }

  @override
  String get profile_balance_this_month => 'इस महीने का बैलेंस';

  @override
  String get profile_income_chip => 'आय';

  @override
  String get profile_expenses_chip => 'खर्च';

  @override
  String get profile_stat_top_category => 'शीर्ष श्रेणी';

  @override
  String get profile_stat_saved => 'सहेजा गया';

  @override
  String get profile_stat_transactions => 'लेनदेन';

  @override
  String get profile_theme_system => 'सिस्टम';

  @override
  String get profile_theme_light => 'लाइट';

  @override
  String get profile_theme_dark => 'डार्क';

  @override
  String get profile_name_updated => 'नाम अपडेट किया गया';

  @override
  String get profile_edit_name_title => 'नाम संपादित करें';

  @override
  String get profile_edit_name_sub =>
      'वह नाम दर्ज करें जिसे आप अपनी प्रोफ़ाइल और रिपोर्ट पर प्रदर्शित करना चाहते हैं।';

  @override
  String get profile_edit_name_hint => 'आपका नाम';

  @override
  String get profile_btn_cancel => 'रद्द करें';

  @override
  String get profile_btn_save => 'सहेजें';

  @override
  String get profile_logout_guest_title => 'गेस्ट के रूप में लॉग आउट करें?';

  @override
  String get profile_logout_guest_msg =>
      'आपके सभी लेनदेन, श्रेणियां और बकाया स्थायी रूप से हटा दिए जाएंगे।\n\nअपने सभी डेटा को सुरक्षित रखने के लिए पहले अपना खाता सहेजें!';

  @override
  String get profile_logout_guest_btn_delete => 'लॉग आउट करें और हटाएं';

  @override
  String get profile_logout_guest_btn_save => 'पहले खाता सहेजें';

  @override
  String get profile_logout_title => 'लॉग आउट करें?';

  @override
  String get profile_logout_msg =>
      'अपने डेटा तक पहुंचने के लिए आपको फिर से साइन इन करना होगा।';

  @override
  String get profile_action_clearing_guest =>
      'गेस्ट डेटा साफ किया जा रहा है...';

  @override
  String get profile_action_logging_out => 'लॉग आउट हो रहा है...';

  @override
  String get profile_delete_title => 'खाता हटाएं?';

  @override
  String get profile_delete_msg =>
      'यह आपके खाते और आपके सभी डेटा को स्थायी रूप से हटा देता है। इसे पूर्ववत नहीं किया जा सकता है।';

  @override
  String get profile_delete_btn_confirm => 'हटाएं';

  @override
  String get profile_delete_cannot_undo =>
      'इस कार्रवाई को पूर्ववत नहीं किया जा सकता।';

  @override
  String get profile_action_deleting_account => 'खाता हटाया जा रहा है...';

  @override
  String get profile_delete_success => 'खाता सफलतापूर्वक हटा दिया गया';

  @override
  String get profile_verify_title => 'सत्यापन आवश्यक है';

  @override
  String get profile_verify_msg =>
      'Google को आपका खाता हटाने के लिए पहचान सत्यापन की आवश्यकता है। क्या आप अभी Google से सत्यापित करना चाहते हैं?';

  @override
  String get profile_verify_btn_confirm => 'सत्यापित करें और हटाएं';

  @override
  String get profile_verify_cancelled => 'खाता हटाना रद्द कर दिया गया।';

  @override
  String get profile_action_verifying_google =>
      'पहचान सत्यापित की जा रही है...';

  @override
  String get profile_verify_google_cancelled =>
      'Google सत्यापन रद्द कर दिया गया। खाता हटाया नहीं गया।';

  @override
  String get profile_action_verifying_pwd =>
      'पासवर्ड सत्यापित किया जा रहा है...';

  @override
  String get profile_verify_pwd_incorrect =>
      'गलत पासवर्ड। खाता हटाया नहीं गया।';

  @override
  String get profile_final_confirm_title => 'अंतिम पुष्टि';

  @override
  String get profile_final_confirm_prefix => 'कृपया नीचे ';

  @override
  String get profile_final_confirm_keyword => 'DELETE';

  @override
  String get profile_final_confirm_suffix =>
      ' टाइप करें ताकि आपका खाता और सारा डेटा स्थायी रूप से मिट जाए।';

  @override
  String get profile_final_confirm_btn => 'सब कुछ हटाएं';

  @override
  String get profile_pwd_confirm_title => 'पासवर्ड की पुष्टि करें';

  @override
  String get profile_pwd_confirm_msg =>
      'स्थायी रूप से हटाने के लिए कृपया अपना खाता पासवर्ड दर्ज करें।';

  @override
  String get profile_pwd_confirm_hint => 'आपका पासवर्ड';

  @override
  String get profile_pwd_confirm_btn => 'खाता हटाएं';

  @override
  String profile_snack_error(String error) {
    return 'त्रुटि: $error';
  }

  @override
  String get feedback_err_play_store => 'Google Play Store नहीं खोला जा सका';

  @override
  String feedback_info_email_copied(String email) {
    return 'कोई मेल ऐप नहीं मिला। डेवलपर का ईमेल ($email) क्लिपबोर्ड पर कॉपी किया गया!';
  }

  @override
  String support_snack_copied(String url) {
    return 'सपोर्ट लिंक क्लिपबोर्ड पर कॉपी किया गया: $url';
  }

  @override
  String get support_prompt_title => 'बडी का आनंद ले रहे हैं? ☕';

  @override
  String get support_prompt_msg =>
      'आप एक महीने से अधिक समय से बडी के साथ अपने खर्चों को ट्रैक कर रहे हैं! 💛\n\nबडी पूरी तरह से मुफ़्त और विज्ञापन-मुक्त है। यदि इसने आपके वित्तीय जीवन को आसान बना दिया है, तो ऐप को आगे बढ़ाने में मदद करने के लिए डेवलपर को एक चाय पिलाने पर विचार करें!';

  @override
  String get support_prompt_btn_chai => 'मुझे एक चाय पिलाएं ☕';

  @override
  String get support_prompt_btn_rate => 'ऐप को रेट करें / फ़ीडबैक भेजें';

  @override
  String get support_prompt_btn_later => 'शायद बाद में';

  @override
  String legal_err_cannot_open(String label) {
    return '$label नहीं खोला जा सका';
  }

  @override
  String legal_err_opening(String label, String error) {
    return '$label खोलने में त्रुटि: $error';
  }

  @override
  String get nav_home => 'होम';

  @override
  String get nav_stats => 'आंकड़े';

  @override
  String get nav_debts => 'ऋण';

  @override
  String get nav_profile => 'प्रोफ़ाइल';

  @override
  String csv_import_err_prefix(String error) {
    return 'आयात त्रुटि: $error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return 'आयात विफल: $message';
  }

  @override
  String get csv_import_btn_keep_saved => 'सहेजा हुआ रखें';

  @override
  String get csv_import_btn_undo_now => 'अभी पूर्ववत करें';

  @override
  String csv_import_undo_failed(String error) {
    return 'पूर्ववत करना विफल: $error';
  }

  @override
  String get csv_import_no_categories_type =>
      'इस प्रकार के लिए कोई श्रेणी नहीं मिली';

  @override
  String get settings_btn_enable => 'सक्षम करें';

  @override
  String get notif_action_yes => '✅ हाँ, जोड़ें';

  @override
  String get notif_action_no => '❌ नहीं, अनदेखा करें';

  @override
  String notif_duplicate_big_text(int count) {
    return 'पिछले 24 घंटों में $count समान लेनदेन मिले।\n\nइस लेनदेन को जोड़ने के लिए \"हाँ\" या इसे अनदेखा करने के लिए \"नहीं\" पर टैप करें।';
  }

  @override
  String get notif_duplicate_big_title => '⚠️ संभावित डुप्लिकेट';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ डुप्लिकेट लेनदेन?';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) - $count समान मिले';
  }

  @override
  String get notif_added_big_text =>
      'आपका लेनदेन स्वचालित रूप से आपके खर्च ट्रैकर में जोड़ दिया गया है।';

  @override
  String get notif_added_title => '✅ लेनदेन जोड़ा गया';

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
    return '📅 आगामी: $person पर $amount बकाया है';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 आगामी: आपको $person को $amount देना है';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return '$person 2 दिनों में $amount चुकाने वाला है। आप एक अनुस्मारक भेजना चाह सकते हैं!';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return '$person को आपका $amount का भुगतान 2 दिनों में देय है। आगे की योजना बनाएं!';
  }

  @override
  String get notif_debt_advance_summary => '2 दिनों में देय';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 आज देय पुनर्भुगतान: $person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 आज देय पुनर्भुगतान: $person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return '$person आज $amount चुकाने वाला है। विवरण जांचने के लिए टैप करें!';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return 'आज $person को $amount चुकाने की आपकी निर्धारित तिथि है।';
  }

  @override
  String get notif_debt_due_summary_lend => 'उधारकर्ता पुनर्भुगतान देय';

  @override
  String get notif_debt_due_summary_borrow => 'ऋणदाता पुनर्भुगतान देय';

  @override
  String csv_export_err_prefix(String error) {
    return 'निर्यात त्रुटि: $error';
  }

  @override
  String get settings_snack_enable_buddy =>
      'सूचना एक्सेस सेटिंग्स में \"Buddy\" को सक्षम करें, फिर वापस आएं';

  @override
  String get pdf_receipt_income => 'आय रसीद';

  @override
  String get pdf_receipt_expense => 'व्यय रसीद';

  @override
  String pdf_receipt_number(String shortId) {
    return 'रसीद #$shortId';
  }

  @override
  String get pdf_receipt_total_income => 'प्राप्त कुल आय';

  @override
  String get pdf_receipt_total_expense => 'कुल भुगतान राशि';

  @override
  String get pdf_receipt_verified => '[OK] बडी में सत्यापित एवं दर्ज';

  @override
  String get pdf_receipt_specs => 'लेन-देन विवरण';

  @override
  String get pdf_col_category => 'श्रेणी';

  @override
  String get pdf_col_type => 'लेन-देन का प्रकार';

  @override
  String get pdf_col_date => 'दर्ज करने की तिथि';

  @override
  String get pdf_col_time => 'दर्ज करने का समय';

  @override
  String get pdf_col_entry_method => 'प्रविष्टि विधि';

  @override
  String get pdf_col_reference => 'आंतरिक संदर्भ';

  @override
  String get pdf_notes_remarks => 'टिप्पणियाँ एवं विवरण';

  @override
  String get pdf_kpi_total_income => 'कुल आय';

  @override
  String get pdf_kpi_total_expense => 'कुल व्यय';

  @override
  String get pdf_kpi_net_balance => 'शुद्ध शेष';

  @override
  String get pdf_kpi_savings_rate => 'बचत दर';

  @override
  String pdf_itemized_log(int count) {
    return 'विस्तृत लेन-देन लॉग ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return 'पृष्ठ $page में से $total';
  }

  @override
  String get lang_picker_footer_note => 'कुछ अनुवाद मशीन-सहायता प्राप्त हैं।';

  @override
  String get nav_home_short => 'होम';

  @override
  String get nav_stats_short => 'आंकड़े';

  @override
  String get nav_debts_short => 'उधार';

  @override
  String get nav_profile_short => 'प्रोफाइल';

  @override
  String get home_tab_balance_short => 'बैलेंस';

  @override
  String get home_tab_income_short => 'आय';

  @override
  String get home_tab_expense_short => 'व्यय';

  @override
  String get type_income_short => 'आय';

  @override
  String get type_expense_short => 'व्यय';

  @override
  String get debt_tab_to_receive_short => 'पाना है';

  @override
  String get debt_tab_to_pay_short => 'देना है';

  @override
  String get debt_tab_lent_short => 'दिया';

  @override
  String get debt_tab_borrowed_short => 'लिया';

  @override
  String get debt_status_all_short => 'सभी';

  @override
  String get debt_status_pending_short => 'लंबित';

  @override
  String get debt_status_settled_short => 'पूर्ण';

  @override
  String get debt_urgency_flexible_short => 'लचीला';

  @override
  String get debt_urgency_normal_short => 'सामान्य';

  @override
  String get debt_urgency_strict_short => 'सख्त';

  @override
  String get common_save_short => 'सहेजें';

  @override
  String get common_cancel_short => 'रद्द करें';

  @override
  String get common_done_short => 'पूर्ण';

  @override
  String get txn_save_expense_short => 'व्यय सहेजें';

  @override
  String get txn_save_income_short => 'आय सहेजें';

  @override
  String get cat_save_button_short => 'सहेजें';

  @override
  String get debt_btn_save_lent_short => 'उधार सहेजें';

  @override
  String get debt_btn_save_borrow_short => 'ऋण सहेजें';

  @override
  String get debt_btn_record_settlement_short => 'निपटान सहेजें';

  @override
  String get guest_modal_google_save_short => 'Google से सहेजें';

  @override
  String get guest_modal_btn_save_account_short => 'खाता सहेजें';

  @override
  String get filtered_toggle_today_short => 'आज';

  @override
  String get filtered_toggle_this_month_short => 'यह माह';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return '$total पंक्तियाँ पढ़ी गईं: $ready तैयार, $duplicates डुप्लिकेट, $errors त्रुटियाँ, $skipped छोड़ी गईं';
  }

  @override
  String get csv_import_reconciliation_tap_hint =>
      'छोड़ी गई पंक्तियाँ और कारण देखने के लिए टैप करें';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return 'छोड़ी गई पंक्तियाँ ($count)';
  }

  @override
  String get csv_import_skipped_blank => 'खाली पंक्ति';

  @override
  String get csv_import_skipped_summary => 'सारांश या कुल पंक्ति';

  @override
  String get csv_import_skipped_header => 'दोहराया गया हेडर';

  @override
  String get csv_import_skipped_preamble => 'विवरण शीर्षक पंक्ति';

  @override
  String get csv_import_skipped_transfer => 'ट्रांसफर (डिफ़ॉल्ट रूप से बाहर)';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count पंक्तियों में कोई श्रेणी नहीं थी और इन्हें Other के रूप में आयात किया जाएगा',
      one:
          '1 पंक्ति में कोई श्रेणी नहीं थी और इसे Other के रूप में आयात किया जाएगा',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button => 'अस्वीकृत पंक्तियाँ सहेजें';

  @override
  String get csv_import_save_rejected_button_short => 'अस्वीकृत सहेजें';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return '$count अस्वीकृत पंक्तियाँ Downloads में $fileName के रूप में सहेजी गईं';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return 'इन $count पंक्तियों को खर्च मानें';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return '$count खर्च मानें';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return 'इन $count पंक्तियों को आय मानें';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return '$count आय मानें';
  }

  @override
  String get csv_import_no_transactions_found =>
      'इस फ़ाइल में कोई लेनदेन नहीं मिला।';

  @override
  String get csv_import_unclosed_quote_banner =>
      'संभवतः बंद न किया गया उद्धरण मिला। आयात करने से पहले त्रुटि सूची जांचें।';

  @override
  String get csv_import_intro_title => 'लेन-देन इम्पोर्ट करें';

  @override
  String get csv_import_intro_body =>
      'किसी भी बैंक या ऐप की CSV फ़ाइल या Buddy एक्सपोर्ट के साथ काम करता है। Excel फ़ाइल को पहले Save As > CSV करें।';

  @override
  String get csv_import_choose_file_btn => 'फ़ाइल चुनें';

  @override
  String get csv_import_download_sample_btn => 'नमूना फ़ाइल डाउनलोड करें';

  @override
  String csv_import_sample_saved(String fileName) {
    return 'नमूना फ़ाइल $fileName के रूप में सहेजी गई';
  }

  @override
  String get csv_import_reading_file => 'आपकी फ़ाइल पढ़ी जा रही है…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लेन-देन मिले',
      one: '1 लेन-देन मिला',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => 'तैयार';

  @override
  String get csv_import_status_attention => 'ध्यान दें';

  @override
  String get csv_import_status_attention_short => 'ध्यान दें';

  @override
  String get csv_import_status_skipped => 'छोड़े गए';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return 'पहचाना गया: $delimiter, $dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => 'कॉमा-अलग';

  @override
  String get csv_import_delimiter_word_semicolon => 'सेमीकोलन-अलग';

  @override
  String get csv_import_delimiter_word_tab => 'टैब-अलग';

  @override
  String get csv_import_delimiter_word_pipe => 'पाइप-अलग';

  @override
  String get csv_import_date_word_dmy => 'दिन/माह/वर्ष';

  @override
  String get csv_import_date_word_mdy => 'माह/दिन/वर्ष';

  @override
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  ) {
    return '$sample को $currentDate पढ़ा जा रहा है। क्या $alternateDate पर बदलें?';
  }

  @override
  String get csv_import_switch_btn => 'बदलें';

  @override
  String get csv_import_keep_btn => 'यही रखें';

  @override
  String get csv_import_encoding_tie_question => 'सही टेक्स्ट शैली चुनें:';

  @override
  String get csv_import_match_title => 'कॉलम मिलान करें';

  @override
  String get csv_import_match_subtitle =>
      'बताएं कि आपकी फ़ाइल के प्रत्येक कॉलम में क्या है।';

  @override
  String get csv_import_match_continue => 'सारांश पर आगे बढ़ें';

  @override
  String csv_import_sample_values_label(String examples) {
    return 'उदाहरण: $examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return 'यह $role है';
  }

  @override
  String get csv_import_preview_top_title => 'लेन-देन पूर्वावलोकन';

  @override
  String get csv_import_see_all => 'सभी देखें';

  @override
  String get csv_import_filter_all => 'सभी';

  @override
  String get csv_import_zero_disabled_reason =>
      'इम्पोर्ट करने के लिए कोई तैयार लेन-देन नहीं';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नई श्रेणियां बनाई जाएंगी',
      one: '1 नई श्रेणी बनाई जाएगी',
      zero: 'सभी श्रेणियां मिल गईं',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other => 'अन्य सभी को \'Other\' में डालें';

  @override
  String get csv_import_put_all_other_short => 'सभी Other में';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पहले से Buddy में हैं (छोड़े गए)',
      one: '1 पहले से Buddy में है (छोड़ा गया)',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => 'लेन-देन देखें';

  @override
  String get csv_import_overflow_not_right => 'सही नहीं पढ़ा जा रहा?';

  @override
  String get csv_import_advanced_title => 'उन्नत विकल्प';

  @override
  String get csv_import_fix_everything => 'जो संभव हो ठीक करें';

  @override
  String get csv_import_fix_everything_short => 'सभी ठीक करें';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: '$fixed समस्याएं ठीक की गईं',
      one: '1 समस्या ठीक की गई',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पंक्तियों का प्रकार अज्ञात है',
      one: '1 पंक्ति का प्रकार अज्ञात है',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc =>
      'चुनें कि ये खर्च हैं, आय हैं या इन्हें छोड़ना है।';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आय पंक्तियों में ऋणात्मक राशि है',
      one: '1 आय पंक्ति में ऋणात्मक राशि है',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc =>
      'ऋणात्मक आय आमतौर पर खर्च होती है।';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पंक्तियों में दिनांक अमान्य या अनुपस्थित है',
      one: '1 पंक्ति में दिनांक अमान्य या अनुपस्थित है',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc =>
      'सबके लिए दिनांक चुनें, पिछला वैध दिनांक चुनें या छोड़ें।';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पंक्तियों में अमान्य या 0 राशि है',
      one: '1 पंक्ति में अमान्य या 0 राशि है',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc =>
      'राशि का अनुमान नहीं लगाया जा सकता। संपादित करने के लिए टैप करें या छोड़ें।';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पंक्तियों में अतिरिक्त कॉलम हैं',
      one: '1 पंक्ति में अतिरिक्त कॉलम हैं',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc =>
      'नोट्स में कॉमा होने से अतिरिक्त कॉलम आ सकते हैं।';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पंक्तियों में अपूर्ण उद्धरण चिह्न हैं',
      one: '1 पंक्ति में अपूर्ण उद्धरण चिह्न है',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc =>
      'अपूर्ण उद्धरण चिह्न कई पंक्तियों को एक में मिला सकता है।';

  @override
  String get csv_import_action_expense => 'खर्च';

  @override
  String get csv_import_action_income => 'आय';

  @override
  String get csv_import_action_skip_these => 'इन्हें छोड़ें';

  @override
  String get csv_import_action_treat_expense => 'खर्च के रूप में मानें';

  @override
  String get csv_import_action_pick_date => 'सभी के लिए दिनांक चुनें';

  @override
  String get csv_import_action_prev_date =>
      'पिछली वैध पंक्ति का दिनांक उपयोग करें';

  @override
  String get csv_import_action_merge_note => 'अतिरिक्त टेक्स्ट नोट में जोड़ें';

  @override
  String get csv_import_action_skip_damaged => 'क्षतिग्रस्त भाग छोड़ें';

  @override
  String get csv_import_action_cancel_file => 'रद्द करें और फ़ाइल सुधारें';

  @override
  String get csv_import_action_keep_skipped => 'छोड़ा हुआ रखें';

  @override
  String get csv_import_action_as_expense => 'खर्च के रूप में इम्पोर्ट करें';

  @override
  String get csv_import_action_as_income => 'आय के रूप में इम्पोर्ट करें';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count छोटे सुधार',
      one: '1 छोटा सुधार',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count गैर-लेन-देन पंक्तियां छोड़ी गईं',
      one: '1 गैर-लेन-देन पंक्ति छोड़ी गई',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => 'पंक्ति संपादित करें';

  @override
  String get csv_import_edit_save_include => 'सहेजें और शामिल करें';

  @override
  String get csv_import_edit_amount_error => '0 से अधिक राशि दर्ज करें';

  @override
  String get csv_import_sample_rows_hint =>
      'संपादित करने के लिए किसी भी पंक्ति पर टैप करें';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अंतिम इम्पोर्ट: $count लेन-देन ($date)',
      one: 'अंतिम इम्पोर्ट: 1 लेन-देन ($date)',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बदलाव सिंक के लिए बाकी हैं',
      one: '1 बदलाव सिंक के लिए बाकी है',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count सिंक बाकी';
  }

  @override
  String get auth_pending_sync_title => 'असिंक्ड बदलाव';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count बदलाव अभी तक सिंक नहीं हुए हैं। साइन आउट करने से ये खो सकते हैं।',
      one: '1 बदलाव अभी तक सिंक नहीं हुआ है। साइन आउट करने से यह खो सकता है।',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => 'प्रतीक्षा करें';

  @override
  String get auth_pending_sync_sign_out_anyway => 'फिर भी साइन आउट करें';

  @override
  String get auth_pending_sync_delete_anyway => 'फिर भी जारी रखें';

  @override
  String get draft_restored_hint => 'ड्राफ्ट पुनः लोड हुआ';

  @override
  String get draft_discard_btn => 'हटाएं';

  @override
  String import_interrupted_title(int saved, int total) {
    return 'इम्पोर्ट रुका: $total में से $saved सेव हुए';
  }

  @override
  String get import_interrupted_continue => 'जारी रखें';

  @override
  String get import_interrupted_undo => 'वापस लें';

  @override
  String get import_interrupted_keep => 'जो सेव हुआ वह रखें';

  @override
  String get import_limit_disabled_msg =>
      'CSV इम्पोर्ट अस्थायी रूप से बंद है। कृपया बाद में पुनः प्रयास करें।';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return 'नया इम्पोर्ट शुरू करने से पहले $seconds सेकंड प्रतीक्षा करें।';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return 'आज की इम्पोर्ट सीमा ($used/$limit पंक्तियाँ) पूरी हो गई है। क्या इन्हें कल के लिए लंबित इम्पोर्ट में सहेजें?';
  }

  @override
  String get import_limit_over_cap_title => 'बड़ा इम्पोर्ट विभाजित करें';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return 'अभी $total में से केवल $allowed पंक्तियाँ इम्पोर्ट हो सकती हैं (आज उपयोग $used/$dailyCap)। अभी $allowed इम्पोर्ट करें और $remaining लंबित सहेजें?';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return 'अभी $count इम्पोर्ट करें';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return 'लंबित सहेजें ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return 'आज की इम्पोर्ट सीमा: $limit में से $remaining शेष';
  }

  @override
  String settings_pending_import_title(int count) {
    return 'लंबित CSV इम्पोर्ट ($count)';
  }

  @override
  String get settings_pending_import_subtitle =>
      'बची हुई पंक्तियाँ फिर से शुरू करने या हटाने के लिए टैप करें';

  @override
  String get settings_pending_import_resume => 'इम्पोर्ट जारी रखें';

  @override
  String get settings_pending_import_discard => 'हटाएं';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return 'दोबारा एक्सपोर्ट करने से पहले $seconds सेकंड प्रतीक्षा करें।';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return '$deleted आइटम हटाए गए ($remaining नहीं हट सके — पुनः प्रयास करने के लिए Undo पर टैप करें)।';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return 'क्लाउड लिखने की सीमा पूरी हो गई। $saved सेव हुए; बाकी पंक्तियाँ लोकल रूप से सुरक्षित हैं।';
  }

  @override
  String get windowed_loading_older_transactions =>
      'पुराने लेन-देन लोड हो रहे हैं...';

  @override
  String get windowed_load_older_error => 'पुराने लेन-देन लोड नहीं हो सके।';

  @override
  String get windowed_retry_btn => 'पुनः प्रयास करें';

  @override
  String get windowed_search_older_btn => 'पुराने लेन-देन खोजें';

  @override
  String get windowed_search_older_desc =>
      'हाल की अवधि से पहले के लेन-देन लोड करें।';

  @override
  String get windowed_full_export_warn_title => 'पूरा इतिहास निर्यात करें?';

  @override
  String get windowed_full_export_warn_body =>
      'हाल की अवधि से पहले के पुराने लेन-देन एक बार लोड होकर इस डिवाइस पर सहेजे जाएंगे।';

  @override
  String get windowed_full_export_confirm_btn => 'सभी निर्यात करें';
}
