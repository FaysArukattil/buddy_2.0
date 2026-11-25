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
  String get settings_language => 'ഭാഷ';

  @override
  String get settings_language_subtitle => 'ആപ്പ് പ്രദർശന ഭാഷ തിരഞ്ഞെടുക്കുക';

  @override
  String get settings_title => 'ക്രമീകരണങ്ങൾ';

  @override
  String get settings_subtitle =>
      'ബഡ്ഡിയെ നിങ്ങളുടെ ഇഷ്ടത്തിനനുസരിച്ച് മാറ്റുക';

  @override
  String get settings_chip_autodetect => 'സ്വയമേവ കണ്ടെത്തൽ';

  @override
  String get settings_chip_on => 'ഓൺ';

  @override
  String get settings_chip_off => 'ഓഫ്';

  @override
  String get settings_chip_theme => 'തീം';

  @override
  String get settings_section_appearance => 'രൂപഭാവം';

  @override
  String get settings_section_currency_region => 'കറൻസിയും പ്രദേശവും';

  @override
  String get settings_country_currency_title => 'രാജ്യവും കറൻസിയും';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol  (പ്രദർശനത്തിന് മാത്രം — തുകകൾ മാറ്റുന്നില്ല)';
  }

  @override
  String get settings_non_india_tip_active =>
      'യാന്ത്രിക ട്രാക്കിംഗിനായി, നിങ്ങളുടെ ബാങ്ക് ആപ്പിൽ ഇടപാട് അലേർട്ടുകൾ ഓണാക്കുക. ബഡ്ഡി അവ സ്വയമേവ കണ്ടെത്തും.';

  @override
  String get settings_non_india_tip_pending =>
      'നിങ്ങളുടെ രാജ്യത്തിനായി സ്വയമേവ കണ്ടെത്തൽ ക്രമേണ ലഭ്യമാക്കുന്നു. ഇപ്പോൾ ഇടപാടുകൾ നേരിട്ട് ചേർക്കുക — തയ്യാറാകുമ്പോൾ ഇത് സജീവമാകും.';

  @override
  String get settings_section_home_balance => 'ഹോം ബാലൻസ്';

  @override
  String get settings_home_balance_debts_title =>
      'കടം വാങ്ങലും നൽകലും ഉൾപ്പെടുത്തുക';

  @override
  String get settings_home_balance_debts_sub_on =>
      'കടങ്ങൾ നിങ്ങളുടെ ബാലൻസിൽ ഉൾപ്പെടുത്തുന്നു';

  @override
  String get settings_home_balance_debts_sub_off =>
      'കടങ്ങൾ പ്രത്യേകം ട്രാക്ക് ചെയ്യുന്നു';

  @override
  String get settings_section_smart_tracking => 'സ്മാർട്ട് ട്രാക്കിംഗ്';

  @override
  String get settings_smart_tracking_title =>
      'ബാങ്ക് അറിയിപ്പുകൾ ട്രാക്ക് ചെയ്യുക';

  @override
  String get settings_smart_tracking_subtitle =>
      'വരുന്ന ഇടപാടുകൾ സ്വയമേവ രേഖപ്പെടുത്തുക';

  @override
  String get settings_battery_optimization_title =>
      'ബാറ്ററി ഒപ്റ്റിമൈസേഷൻ പ്രവർത്തനരഹിതമാക്കുക';

  @override
  String get settings_battery_optimization_subtitle =>
      'പശ്ചാത്തലത്തിൽ കണ്ടെത്തൽ കൃത്യമായി നിലനിർത്തുന്നു';

  @override
  String get settings_autostart_title =>
      'ഓട്ടോസ്റ്റാർട്ട് ആക്സസ് പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get settings_autostart_subtitle =>
      'Vivo, Xiaomi, Oppo, Samsung എന്നിവയിൽ ആവശ്യമാണ്';

  @override
  String get settings_snack_auto_detect_enabled =>
      'യാന്ത്രിക കണ്ടെത്തൽ പ്രവർത്തനക്ഷമമാക്കി!';

  @override
  String get settings_snack_auto_detect_disabled =>
      'യാന്ത്രിക കണ്ടെത്തൽ പ്രവർത്തനരഹിതമാക്കി';

  @override
  String settings_snack_error_toggle(String error) {
    return 'പിശക്: $error';
  }

  @override
  String get settings_section_data => 'ഡാറ്റ';

  @override
  String get settings_clear_today_title => 'ഇന്നത്തെ ഡാറ്റ മായ്ക്കുക';

  @override
  String get settings_clear_today_subtitle =>
      'ഇന്ന് രേഖപ്പെടുത്തിയ ഇടപാടുകൾ മാത്രം ഇല്ലാതാക്കുക';

  @override
  String get settings_clear_today_dialog_title => 'ഇന്നത്തെ ഡാറ്റ മായ്‌ക്കണോ?';

  @override
  String get settings_clear_today_dialog_msg =>
      'ഇത് ഇന്നത്തെ എല്ലാ ഇടപാടുകളും ഇല്ലാതാക്കും. ഇത് പഴയപടിയാക്കാൻ കഴിയില്ല.';

  @override
  String settings_snack_deleted_today(int count) {
    return 'ഇന്നത്തെ $count ഇടപാടുകൾ ഇല്ലാതാക്കി';
  }

  @override
  String get settings_clear_month_title => 'ഈ മാസത്തെ ഡാറ്റ മായ്ക്കുക';

  @override
  String get settings_clear_month_subtitle =>
      'ഈ മാസം രേഖപ്പെടുത്തിയ ഇടപാടുകൾ ഇല്ലാതാക്കുക';

  @override
  String get settings_clear_month_dialog_title => 'ഈ മാസത്തെ ഡാറ്റ മായ്‌ക്കണോ?';

  @override
  String get settings_clear_month_dialog_msg =>
      'ഇത് ഈ മാസത്തെ എല്ലാ ഇടപാടുകളും ഇല്ലാതാക്കും. ഇത് പഴയപടിയാക്കാൻ കഴിയില്ല.';

  @override
  String settings_snack_deleted_month(int count) {
    return 'ഈ മാസത്തെ $count ഇടപാടുകൾ ഇല്ലാതാക്കി';
  }

  @override
  String get settings_clear_all_title => 'എല്ലാ ഡാറ്റയും മായ്ക്കുക';

  @override
  String get settings_clear_all_subtitle =>
      'എല്ലാ ഇടപാടുകളും ശാശ്വതമായി മായ്ക്കുക';

  @override
  String get settings_clear_all_dialog_title => 'എല്ലാ ഡാറ്റയും മായ്‌ക്കണോ?';

  @override
  String get settings_clear_all_dialog_msg =>
      'ഇത് എല്ലാ ഇടപാടുകളും ശാശ്വതമായി ഇല്ലാതാക്കും. ഇത് പഴയപടിയാക്കാൻ കഴിയില്ല.';

  @override
  String get settings_snack_all_data_cleared => 'എല്ലാ ഡാറ്റയും മായ്‌ച്ചു';

  @override
  String settings_undo_import_failed(String error) {
    return 'പഴയപടിയാക്കൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get settings_section_help_support => 'സഹായവും പിന്തുണയും';

  @override
  String get settings_rate_play_title => 'Play Store-ൽ റേറ്റുചെയ്യുക';

  @override
  String get settings_rate_play_subtitle =>
      'Play Store-ൽ ഒരു അവലോകനവും റേറ്റിംഗും പങ്കിടുക';

  @override
  String get settings_report_bug_title => 'ഒരു ബഗ് റിപ്പോർട്ട് ചെയ്യുക';

  @override
  String get settings_report_bug_subtitle =>
      'ഡെവലപ്പർക്ക് നേരിട്ട് ഡയഗ്നോസ്റ്റിക്സ് ഇമെയിൽ ചെയ്യുക';

  @override
  String get settings_request_feature_title => 'ഒരു ഫീച്ചർ അഭ്യർത്ഥിക്കുക';

  @override
  String get settings_request_feature_subtitle =>
      'ബഡ്ഡി മെച്ചപ്പെടുത്താൻ നിങ്ങളുടെ ആശയങ്ങൾ പങ്കിടുക';

  @override
  String get settings_buy_chai_title => 'ഡെവലപ്പർക്ക് ചായ വാങ്ങി തരൂ ☕';

  @override
  String get settings_buy_chai_subtitle => 'ബഡ്ഡിയുടെ വികസനത്തെ പിന്തുണയ്ക്കുക';

  @override
  String get settings_privacy_policy_title => 'സ്വകാര്യതാ നയം';

  @override
  String get settings_privacy_policy_subtitle =>
      'ബഡ്ഡി നിങ്ങളുടെ ഡാറ്റയും അറിയിപ്പുകളും എങ്ങനെ സംരക്ഷിക്കുന്നു';

  @override
  String get settings_terms_title => 'സേവന നിബന്ധനകൾ';

  @override
  String get settings_terms_subtitle => 'ആപ്ലിക്കേഷൻ നിബന്ധനകളും വ്യവസ്ഥകളും';

  @override
  String get settings_section_account => 'അക്കൗണ്ട്';

  @override
  String get settings_save_account_title => 'സൈൻ ഇൻ / അക്കൗണ്ട് സംരക്ഷിക്കുക';

  @override
  String get settings_save_account_subtitle =>
      'നിങ്ങളുടെ എല്ലാ അതിഥി ഡാറ്റയും ശാശ്വതമായി സൂക്ഷിക്കുക';

  @override
  String get settings_sign_out_title => 'സൈൻ ഔട്ട്';

  @override
  String get settings_sign_out_subtitle =>
      'നിങ്ങളുടെ അക്കൗണ്ടിൽ നിന്ന് സുരക്ഷിതമായി സൈൻ ഔട്ട് ചെയ്യുക';

  @override
  String get settings_delete_account_title => 'അക്കൗണ്ട് ഇല്ലാതാക്കുക';

  @override
  String get settings_delete_account_subtitle =>
      'അക്കൗണ്ടും ക്ലൗഡ് ഡാറ്റയും ശാശ്വതമായി നീക്കംചെയ്യുക';

  @override
  String get settings_action_msg_wait => 'ദയവായി കാത്തിരിക്കുക...';

  @override
  String get settings_action_msg_wait_moment =>
      'ദയവായി ഒരു നിമിഷം കാത്തിരിക്കൂ...';

  @override
  String get settings_logout_dialog_title => 'ലോഗ് ഔട്ട് ചെയ്യണോ?';

  @override
  String get settings_logout_dialog_msg =>
      'നിങ്ങളുടെ ഡാറ്റ ആക്‌സസ് ചെയ്യാൻ നിങ്ങൾ വീണ്ടും സൈൻ ഇൻ ചെയ്യേണ്ടതുണ്ട്.';

  @override
  String get settings_btn_logout => 'ലോഗ് ഔട്ട്';

  @override
  String get settings_action_msg_logging_out => 'ലോഗ് ഔട്ട് ചെയ്യുന്നു...';

  @override
  String get settings_delete_account_dialog_title => 'അക്കൗണ്ട് ഇല്ലാതാക്കണോ?';

  @override
  String get settings_delete_account_dialog_msg =>
      'ഇത് നിങ്ങളുടെ അക്കൗണ്ടും എല്ലാ ഡാറ്റയും (ഇടപാടുകൾ, വിഭാഗങ്ങൾ, കടങ്ങൾ, ക്രമീകരണങ്ങൾ) ശാശ്വതമായി ഇല്ലാതാക്കും. ഈ പ്രവർത്തനം പഴയപടിയാക്കാൻ കഴിയില്ല.';

  @override
  String get settings_action_msg_deleting => 'അക്കൗണ്ട് ഇല്ലാതാക്കുന്നു...';

  @override
  String get settings_snack_account_deleted =>
      'അക്കൗണ്ട് വിജയകരമായി ഇല്ലാതാക്കി';

  @override
  String get settings_reauth_dialog_title => 'സ്ഥിരീകരണം ആവശ്യമാണ്';

  @override
  String get settings_reauth_dialog_msg =>
      'നിങ്ങളുടെ അക്കൗണ്ട് ഇല്ലാതാക്കാൻ Google-ന് ഐഡന്റിറ്റി സ്ഥിരീകരണം ആവശ്യമാണ്. ഇപ്പോൾ Google ഉപയോഗിച്ച് സ്ഥിരീകരിക്കാൻ നിങ്ങൾ ആഗ്രഹിക്കുന്നുണ്ടോ?';

  @override
  String get settings_btn_verify_delete => 'സ്ഥിരീകരിച്ച് ഇല്ലാതാക്കുക';

  @override
  String get settings_snack_deletion_cancelled =>
      'അക്കൗണ്ട് ഇല്ലാതാക്കൽ റദ്ദാക്കി.';

  @override
  String get settings_action_msg_verifying_identity =>
      'ഐഡന്റിറ്റി പരിശോധിക്കുന്നു...';

  @override
  String get settings_snack_google_cancelled =>
      'Google സ്ഥിരീകരണം റദ്ദാക്കി. അക്കൗണ്ട് ഇല്ലാതാക്കിയില്ല.';

  @override
  String get settings_action_msg_verifying_password =>
      'പാസ്‌വേഡ് പരിശോധിക്കുന്നു...';

  @override
  String get settings_snack_incorrect_password =>
      'തെറ്റായ പാസ്‌വേഡ്. അക്കൗണ്ട് ഇല്ലാതാക്കിയില്ല.';

  @override
  String get settings_btn_cancel => 'റദ്ദാക്കുക';

  @override
  String get settings_btn_delete => 'ഇല്ലാതാക്കുക';

  @override
  String get settings_btn_confirm => 'സ്ഥിരീകരിക്കുക';

  @override
  String get settings_type_delete_title => 'അവസാന സ്ഥിരീകരണം';

  @override
  String get settings_type_delete_prefix => 'ടൈപ്പ് ചെയ്യുക ';

  @override
  String get settings_type_delete_keyword => 'DELETE';

  @override
  String get settings_type_delete_suffix =>
      ' നിങ്ങളുടെ അക്കൗണ്ടും എല്ലാ ഡാറ്റയും ശാശ്വതമായി നീക്കംചെയ്യുന്നതിന്.';

  @override
  String get settings_type_delete_hint => 'DELETE';

  @override
  String get settings_btn_delete_forever => 'എന്നെന്നേക്കുമായി ഇല്ലാതാക്കുക';

  @override
  String get settings_password_dialog_title => 'പാസ്‌വേഡ് വീണ്ടും നൽകുക';

  @override
  String get settings_password_dialog_msg =>
      'സുരക്ഷയ്ക്കായി, അക്കൗണ്ട് ഇല്ലാതാക്കൽ സ്ഥിരീകരിക്കുന്നതിന് ദയവായി നിങ്ങളുടെ പാസ്‌വേഡ് വീണ്ടും നൽകുക.';

  @override
  String get settings_password_dialog_hint => 'പാസ്‌വേഡ്';

  @override
  String settings_footer_version(String version) {
    return 'ബഡ്ഡി $version';
  }

  @override
  String get settings_footer_tagline =>
      'ലളിതമായ വ്യക്തിഗത ധനകാര്യത്തിനായി രൂപകൽപ്പന ചെയ്തത്';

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
  String get csv_export_saved_title => 'ഡൗൺലോഡ്സിൽ സേവ് ചെയ്തു';

  @override
  String csv_export_saved_message(String fileName) {
    return '$fileName എന്ന പേരിൽ ഡൗൺലോഡ്സിൽ സേവ് ചെയ്തു';
  }

  @override
  String get common_share => 'പങ്കിടുക';

  @override
  String get settings_import_csv => 'CSV ഫയൽ ഇമ്പോർട്ട് ചെയ്യുക';

  @override
  String get settings_import_csv_subtitle =>
      'ഒരു CSV ഫയലിൽ നിന്ന് ഇടപാടുകൾ ഇമ്പോർട്ട് ചെയ്യുക';

  @override
  String get csv_import_title => 'CSV ഇമ്പോർട്ട് ചെയ്യുക';

  @override
  String get csv_import_empty_file => 'തിരഞ്ഞെടുത്ത ഫയൽ ശൂന്യമാണ്.';

  @override
  String get csv_excel_file_unsupported =>
      'ഇതൊരു Excel ഫയലാണ്. ഇത് തുറന്ന് Save As > CSV നൽകി സേവ് ചെയ്ത ശേഷം CSV ഇമ്പോർട്ട് ചെയ്യുക.';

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
  String get csv_import_format_autodetect => 'സ്വയം കണ്ടെത്തുക';

  @override
  String get csv_import_format_buddy => 'Buddy എക്സ്പോർട്ട്';

  @override
  String get csv_import_format_other => 'മറ്റ് CSV ഫയൽ';

  @override
  String get csv_import_format_generic => 'മറ്റ് CSV ഫയൽ';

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
  String csv_import_transfers_title(int count) {
    return 'ഒഴിവാക്കിയ കൈമാറ്റങ്ങൾ ($count)';
  }

  @override
  String get csv_import_transfers_toggle =>
      'എന്നിരുന്നാലും കൈമാറ്റങ്ങൾ ഇമ്പോർട്ടുചെയ്യുക';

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
  String get csv_import_column_mapping_title => 'കോളം മാപ്പിംഗ്';

  @override
  String get csv_import_change_columns_button => 'കോളങ്ങൾ മാറ്റുക';

  @override
  String get csv_import_column_col_date => 'തീയതി';

  @override
  String get csv_import_column_col_time => 'സമയം';

  @override
  String get csv_import_column_col_amount => 'തുക';

  @override
  String get csv_import_column_col_income => 'വരവ് തുക';

  @override
  String get csv_import_column_col_expense => 'ചെലവ് തുക';

  @override
  String get csv_import_column_col_type => 'തരം';

  @override
  String get csv_import_column_col_category => 'വിഭാഗം';

  @override
  String get csv_import_column_col_note => 'കുറിപ്പ്';

  @override
  String get csv_import_column_col_wallet => 'വാലറ്റ് / അക്കൗണ്ട് (ഒഴിവാക്കും)';

  @override
  String get csv_import_column_col_currency => 'കറൻസി (ഒഴിവാക്കും)';

  @override
  String get csv_import_column_col_ignore => 'ഒഴിവാക്കുക';

  @override
  String get csv_import_column_apply => 'കോളം മാപ്പിംഗ് പ്രയോഗിക്കുക';

  @override
  String get csv_import_column_required_error =>
      'ദയവായി തീയതിയും തുകയും (അല്ലെങ്കിൽ പ്രത്യേക വരവ്/ചെലവ്) കോളങ്ങൾ തിരഞ്ഞെടുക്കുക';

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

  @override
  String get settings_undo_import => 'ഇമ്പോർട്ട് പഴയപടിയാക്കുക';

  @override
  String get settings_undo_import_subtitle =>
      'സമീപകാല CSV ഇമ്പോർട്ടുകൾ പിൻവലിക്കുകയും ഇടപാടുകൾ നീക്കം ചെയ്യുകയും ചെയ്യുക';

  @override
  String get csv_import_progress_title => 'ഇടപാടുകൾ ഇമ്പോർട്ട് ചെയ്യുന്നു';

  @override
  String csv_import_progress_status(int completed, int total) {
    return '$total-ൽ $completed ഇടപാടുകൾ ഇമ്പോർട്ട് ചെയ്യുന്നു...';
  }

  @override
  String get csv_import_progress_offline =>
      'ഈ ഉപകരണത്തിൽ സൂക്ഷിച്ചു, ഓൺലൈനാകുമ്പോൾ സമന്വയിപ്പിക്കും';

  @override
  String get csv_import_cancel_button => 'റദ്ദാക്കുക';

  @override
  String get csv_import_cancel_confirm_title => 'ഇമ്പോർട്ട് റദ്ദാക്കണോ?';

  @override
  String get csv_import_cancel_confirm_message =>
      'ഇമ്പോർട്ട് ചെയ്യുന്നത് നിർത്തണമെന്ന് ഉറപ്പാണോ? ഇതിനകം സൂക്ഷിച്ച ഇടപാടുകൾ അക്കൗണ്ടിൽ നിലനിൽക്കും, പിന്നീട് ഒഴിവാക്കാനും സാധിക്കും.';

  @override
  String get csv_import_cancel_confirm_yes => 'ഇമ്പോർട്ട് റദ്ദാക്കുക';

  @override
  String get csv_import_cancel_confirm_no => 'ഇമ്പോർട്ട് തുടരുക';

  @override
  String get csv_import_success_title => 'ഇമ്പോർട്ട് പൂർത്തിയായി';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഇടപാടുകൾ',
      one: '1 ഇടപാട്',
    );
    return '$_temp0 വിജയകരമായി ഇമ്പോർട്ട് ചെയ്തു';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഇടപാടുകൾ',
      one: '1 ഇടപാട്',
    );
    return '$_temp0 ഉപകരണത്തിൽ സൂക്ഷിച്ചു. ഓൺലൈനാകുമ്പോൾ സമന്വയിപ്പിക്കും.';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ഇമ്പോർട്ട് റദ്ദാക്കി. $count ഇടപാടുകൾ സൂക്ഷിച്ചു.',
      one: 'ഇമ്പോർട്ട് റദ്ദാക്കി. 1 ഇടപാട് സൂക്ഷിച്ചു.',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_undo_action => 'പഴയപടിയാക്കുക';

  @override
  String get csv_import_undo_title => 'ഇമ്പോർട്ട് പഴയപടിയാക്കുക';

  @override
  String get csv_import_undo_confirm_title =>
      'ഇമ്പോർട്ട് ചെയ്ത ഇടപാടുകൾ ഇല്ലാതാക്കണോ?';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return '$date-ൽ ഇമ്പോർട്ട് ചെയ്ത $count ഇടപാടുകൾ ഇല്ലാതാക്കണമെന്ന് ഉറപ്പാണോ? അവയിൽ വരുത്തിയ മാറ്റങ്ങളും ശാശ്വതമായി ഇല്ലാതാകും.';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return 'ഈ ഇമ്പോർട്ടിൽ സൃഷ്ടിച്ച ഉപയോഗിക്കാത്ത വിഭാഗങ്ങളും ഇല്ലാതാക്കുക ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഇടപാടുകൾ',
      one: '1 ഇടപാട്',
    );
    return 'ഇമ്പോർട്ട് ചെയ്ത $_temp0 വിജയകരമായി ഇല്ലാതാക്കി';
  }

  @override
  String get csv_import_undo_already_undone =>
      'ഈ ഇമ്പോർട്ട് ബാച്ച് ഇതിനകം പഴയപടിയാക്കിയിട്ടുണ്ട്';

  @override
  String get csv_import_no_batches_to_undo =>
      'പഴയപടിയാക്കാൻ സമീപകാല ഇമ്പോർട്ടുകൾ ലഭ്യമല്ല';

  @override
  String get csv_import_select_batch_to_undo =>
      'പഴയപടിയാക്കാൻ ഒരു ഇമ്പോർട്ട് തിരഞ്ഞെടുക്കുക';

  @override
  String get csv_import_quota_warning =>
      'വലിയ ഫയലുകൾ ഇമ്പോർട്ട് ചെയ്യുന്നത് ദൈനംദിന ഫയർബേസ് പരിധി കവിയാനിടയുണ്ട്';

  @override
  String get common_skip => 'ഒഴിവാക്കുക';

  @override
  String get common_continue => 'തുടരുക';

  @override
  String get common_now => 'ഇപ്പോൾ';

  @override
  String get common_just_now => 'ഇപ്പോൾ തന്നെ';

  @override
  String get common_not_now => 'ഇപ്പോൾ വേണ്ട';

  @override
  String get auth_already_have_account =>
      'നിങ്ങൾക്ക് ഇതിനകം ഒരു അക്കൗണ്ട് ഉണ്ടോ?  ';

  @override
  String get auth_sign_in => 'സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get onboarding_step0_headline => 'നിങ്ങളുടെ ഭാഷ തിരഞ്ഞെടുക്കുക';

  @override
  String get onboarding_step0_body =>
      'നിങ്ങൾക്ക് ക്രമീകരണങ്ങളിൽ ഇത് എപ്പോൾ വേണമെങ്കിലും മാറ്റാം.';

  @override
  String get onboarding_step1_headline =>
      'നിങ്ങൾ എവിടെയാണ് താമസിക്കുന്നത്?\nനിങ്ങളുടെ കറൻസി തിരഞ്ഞെടുക്കുക.';

  @override
  String get onboarding_step1_body =>
      'ഓട്ടോ-ട്രാക്കിംഗും കറൻസി ചിഹ്നങ്ങളും നിങ്ങളുടെ രാജ്യത്തിനനുസൃതമായി സജ്ജീകരിക്കും.';

  @override
  String get onboarding_step2_headline =>
      'നിങ്ങളുടെ ചെലവുകൾ\nസ്വയം രേഖപ്പെടുത്തുന്നു.';

  @override
  String get onboarding_step2_body =>
      'എപ്പോഴും പോലെ ഏത് ബാങ്കിൽ നിന്നോ വാലറ്റിൽ നിന്നോ പണമടയ്ക്കുക. ബഡി പേയ്‌മെൻ്റ് അലേർട്ട് കണ്ടെത്തി രേഖപ്പെടുത്തുന്നു.';

  @override
  String get onboarding_step3_headline =>
      'ഞങ്ങൾ ഒരിക്കലും നിങ്ങളുടെ\nഒടിപികൾ വായിക്കില്ല.';

  @override
  String get onboarding_step3_body =>
      'അലേർട്ടുകൾ നിങ്ങളുടെ ഫോണിൽ തന്നെ ഫിൽട്ടർ ചെയ്യപ്പെടുന്നു. ബാങ്ക് ഒടിപികളും വ്യക്തിഗത സന്ദേശങ്ങളും അവഗണിക്കുന്നു.';

  @override
  String onboarding_step4_headline(String symbol) {
    return 'എല്ലാ പ്രോ ഫീച്ചറുകളും.\n${symbol}0 എന്നേക്കുമായി.';
  }

  @override
  String get onboarding_step4_body =>
      'ഹീറ്റ്‌മാപ്പുകൾ, കാറ്റഗറി അനലിറ്റിക്സ്, സുഹൃത്തുക്കളുമായുള്ള കടം ട്രാക്കിംഗ് എന്നിവ ആദ്യ ദിവസം മുതൽ ലഭ്യമാണ്.';

  @override
  String get onboarding_step4_cta => 'സൗജന്യമായി ട്രാക്കിംഗ് ആരംഭിക്കുക';

  @override
  String get onboarding_footer_free_forever =>
      'എന്നേക്കും സൗജന്യം. പരസ്യങ്ങളില്ല. തികച്ചും സ്വകാര്യം.';

  @override
  String get onboarding_permission_title =>
      'അറിയിപ്പുകൾ ആക്‌സസ് ചെയ്യാൻ അനുവദിക്കുക';

  @override
  String get onboarding_permission_body =>
      'ചെലവുകൾ രേഖപ്പെടുത്താൻ നിങ്ങളുടെ ഫോണിലെ ബാങ്ക്, യുപിഐ പേയ്‌മെൻ്റ് അലേർട്ടുകൾ ബഡി വായിക്കുന്നു. ഒടിപികളും വ്യക്തിഗത ചാറ്റുകളും അവഗണിക്കപ്പെടുന്നു, ക്രമീകരണങ്ങളിൽ എപ്പോൾ വേണമെങ്കിലും ഇത് ഓഫാക്കാം.';

  @override
  String get onboarding_permission_allow => 'അനുവദിച്ചു തുടരുക';

  @override
  String get onboarding_stage_bank_alert => 'ബാങ്ക് അലേർട്ട്';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return '$channel വഴി $merchant-ലേക്ക് $amount നൽകി';
  }

  @override
  String get onboarding_categorized_and_logged => 'തരംതിരിച്ച് രേഖപ്പെടുത്തി';

  @override
  String get onboarding_reading_alert => 'അലേർട്ട് വായിക്കുന്നു…';

  @override
  String get onboarding_filter_active_title => 'ഓൺ-ഡിവൈസ് ഫിൽട്ടർ സജീവം';

  @override
  String get onboarding_filter_active_subtitle =>
      'പേയ്‌മെൻ്റ് അലേർട്ടുകൾ മാത്രമേ ഉപയോഗിക്കൂ. മറ്റൊന്നുമില്ല.';

  @override
  String get onboarding_sample_otp_title => 'നിങ്ങളുടെ ലോഗിൻ ഒടിപി 482910 ആണ്';

  @override
  String get onboarding_sample_otp_sub => 'ഒടിപിയും പാസ്‌വേഡ് എസ്എംഎസും';

  @override
  String get onboarding_badge_ignored => 'അവഗണിച്ചു';

  @override
  String get onboarding_sample_chat_title => 'നമുക്ക് ഉച്ചഭക്ഷണത്തിന് കാണാമോ?';

  @override
  String get onboarding_sample_chat_sub => 'വ്യക്തിഗത സന്ദേശം';

  @override
  String get onboarding_sample_bank_sub =>
      'സ്ഥിരീകരിച്ച ബാങ്ക് ഇടപാട് അലേർട്ട്';

  @override
  String get onboarding_badge_logged => 'രേഖപ്പെടുത്തി';

  @override
  String get onboarding_tab_heatmaps => 'ഹീറ്റ്‌മാപ്പുകൾ';

  @override
  String get onboarding_tab_borrow_lend => 'കടം കൊടുക്കൽ & വാങ്ങൽ';

  @override
  String get onboarding_tab_categories => 'വിഭാഗങ്ങൾ';

  @override
  String onboarding_heatmap_title(String month) {
    return '$month മാസത്തെ ചെലവ് ഹീറ്റ്‌മാപ്പ്';
  }

  @override
  String get onboarding_heatmap_daily_avg => 'പ്രതിദിന ശരാശരി';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return 'ഉയർന്നത് ($monthShort 5)';
  }

  @override
  String get onboarding_debt_tracker_title => 'കടം കൊടുക്കൽ-വാങ്ങൽ ട്രാക്കർ';

  @override
  String get onboarding_sample_debt_sub => 'നൽകിയത് • ഡിന്നർ ബിൽ വിഭജനം';

  @override
  String get onboarding_sample_debt_due => '3 ദിവസത്തിനകം നൽകണം';

  @override
  String get onboarding_sample_debt_settle => 'ഒറ്റ ടാപ്പിൽ തീർപ്പാക്കുക';

  @override
  String get onboarding_top_categories_title => 'കൂടുതൽ ചെലവായ വിഭാഗങ്ങൾ';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return 'ആകെ $symbol$amount';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return 'ആകെയുള്ളതിൻ്റെ $pct% • $count ഇടപാടുകൾ';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return '${symbol}0 / എന്നേക്കുമായി';
  }

  @override
  String get onboarding_no_subscriptions =>
      'സബ്‌സ്‌ക്രിപ്ഷനുകളില്ല. പരസ്യങ്ങളില്ല.';

  @override
  String get onboarding_pro_unlocked =>
      'എല്ലാ പ്രോ ഫീച്ചറുകളും ആദ്യ ദിനം മുതൽ അൺലോക്ക്ഡ്.';

  @override
  String get onboarding_country_title =>
      'നിങ്ങൾ എവിടെയാണ് താമസിക്കുന്നത്?\nനിങ്ങളുടെ കറൻസി തിരഞ്ഞെടുക്കുക.';

  @override
  String get onboarding_country_search_hint =>
      '195-ലധികം രാജ്യങ്ങളോ കറൻസികളോ തിരയുക...';

  @override
  String get onboarding_country_no_match =>
      'പൊരുത്തപ്പെടുന്ന രാജ്യം കണ്ടെത്തിയില്ല';

  @override
  String get onboarding_country_no_match_hint =>
      'മുകളിലെ ചിപ്‌സിൽ \"മറ്റുള്ളവ\" ടാപ്പ് ചെയ്യുക അല്ലെങ്കിൽ അക്ഷരവിന്യാസം പരിശോധിക്കുക';

  @override
  String onboarding_country_private_badge(String symbol) {
    return '100% സ്വകാര്യം • ബാങ്ക് ലോഗിൻ ആവശ്യമില്ല • ${symbol}0 എന്നേക്കും';
  }

  @override
  String get onboarding_pride_title_in =>
      'അഭിമാനത്തോടെ ഇന്ത്യക്കായി സജ്ജമാക്കിയത് 🇮🇳';

  @override
  String get onboarding_pride_title_ae => 'യുഎഇക്കായി ഒപ്റ്റിമൈസ് ചെയ്തത് 🇦🇪';

  @override
  String get onboarding_pride_title_us =>
      'യുണൈറ്റഡ് സ്റ്റേറ്റ്സിനായി രൂപകൽപ്പന ചെയ്തത് 🇺🇸';

  @override
  String get onboarding_pride_title_gb =>
      'യുണൈറ്റഡ് കിംഗ്ഡത്തിനായി സജ്ജമാക്കിയത് 🇬🇧';

  @override
  String get onboarding_pride_title_sa =>
      'സൗദി അറേബ്യയ്ക്കായി പ്രത്യേകം തയ്യാറാക്കിയത് 🇸🇦';

  @override
  String get onboarding_pride_title_ca => 'കാനഡയ്ക്കായി സജ്ജമാക്കിയത് 🇨🇦';

  @override
  String get onboarding_pride_title_au =>
      'ഓസ്ട്രേലിയക്കായി ഒപ്റ്റിമൈസ് ചെയ്തത് 🇦🇺';

  @override
  String get onboarding_pride_title_sg => 'സിംഗപ്പൂരിനായി സജ്ജമാക്കിയത് 🇸🇬';

  @override
  String get onboarding_pride_title_pk => 'പാകിസ്ഥാനായി സജ്ജമാക്കിയത് 🇵🇰';

  @override
  String get onboarding_pride_title_bd => 'ബംഗ്ലാദേശിനായി സജ്ജമാക്കിയത് 🇧🇩';

  @override
  String get onboarding_pride_title_ng => 'നൈജീരിയയ്ക്കായി സജ്ജമാക്കിയത് 🇳🇬';

  @override
  String get onboarding_pride_title_ke => 'കെനിയയ്ക്കായി സജ്ജമാക്കിയത് 🇰🇪';

  @override
  String get onboarding_pride_title_de =>
      'ജർമ്മനിക്കായി ഒപ്റ്റിമൈസ് ചെയ്തത് 🇩🇪';

  @override
  String get onboarding_pride_title_fr =>
      'ഫ്രാൻസിനായി ഒപ്റ്റിമൈസ് ചെയ്തത് 🇫🇷';

  @override
  String get onboarding_pride_title_jp => 'ജപ്പാനായി സജ്ജമാക്കിയത് 🇯🇵';

  @override
  String get onboarding_pride_title_br => 'ബ്രസീലിനായി സജ്ജമാക്കിയത് 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return '$name $flag-നായി സജ്ജമാക്കിയത്';
  }

  @override
  String get onboarding_pride_sub_in =>
      '₹ (INR)-ൽ യുപിഐയും 40+ ഇന്ത്യൻ ബാങ്കുകളും സ്വയമേവ കണ്ടെത്തുന്നു';

  @override
  String get onboarding_pride_sub_ae =>
      'AED-ൽ ENBD, ADCB, FAB, കാർഡുകൾ എന്നിവ സ്വയമേവ കണ്ടെത്തുന്നു';

  @override
  String get onboarding_pride_sub_us =>
      '\$-ൽ ചേസ്, ബിഒഎ, ആമെക്സ്, ആപ്പിൾ പേ എന്നിവ സ്വയമേവ കണ്ടെത്തുന്നു';

  @override
  String get onboarding_pride_sub_gb =>
      '£-ൽ മോൺസോ, ബാർക്ലേയ്‌സ്, റെവലൂട്ട് എന്നിവ സ്വയമേവ കണ്ടെത്തുന്നു';

  @override
  String get onboarding_pride_sub_sa =>
      'SAR-ൽ അൽ രാജ്ഹി, എസ്എൻബി, റിയാദ്, മാഡ എന്നിവ കണ്ടെത്തുന്നു';

  @override
  String get onboarding_pride_sub_ca =>
      'CA\$-ൽ RBC, TD, സ്കോഷ്യബാങ്ക്, ഇൻ്ററാക് എന്നിവ കണ്ടെത്തുന്നു';

  @override
  String get onboarding_pride_sub_au =>
      'A\$-ൽ കോംബാങ്ക്, ANZ, NAB എന്നിവ കണ്ടെത്തുന്നു';

  @override
  String get onboarding_pride_sub_sg =>
      'S\$-ൽ DBS, OCBC, UOB, പേനൗ എന്നിവ കണ്ടെത്തുന്നു';

  @override
  String get onboarding_pride_sub_pk =>
      'Rs-ൽ HBL, മീസാൻ, റാസ്ത്, ജാസ്ക്യാഷ് എന്നിവ കണ്ടെത്തുന്നു';

  @override
  String get onboarding_pride_sub_bd =>
      '৳-ൽ ബികാഷ്, നഗദ്, ലോക്കൽ ബാങ്കുകൾ എന്നിവ കണ്ടെത്തുന്നു';

  @override
  String get onboarding_pride_sub_ng =>
      '₦-ൽ ജിടിബാങ്ക്, ആക്സസ്, സെനിത്ത് എന്നിവ കണ്ടെത്തുന്നു';

  @override
  String get onboarding_pride_sub_ke =>
      'KSh-ൽ എം-പെസയും കെനിയൻ ബാങ്ക് അലേർട്ടുകളും കണ്ടെത്തുന്നു';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return '$symbol ($code)-ൽ 100% സ്വകാര്യ ഓൺ-ഡിവൈസ് ട്രാക്കിംഗ്';
  }

  @override
  String get category_food_and_dining => 'ഭക്ഷണവും ഡൈനിംഗും';

  @override
  String get category_groceries => 'പലചരക്ക്';

  @override
  String get category_transport => 'ഗതാഗതം';

  @override
  String get category_fuel => 'ഇന്ധനം';

  @override
  String get category_gym_and_fitness => 'ജിമ്മും ഫിറ്റ്‌നസും';

  @override
  String get category_medical => 'ചികിത്സ';

  @override
  String get category_education => 'വിദ്യാഭ്യാസം';

  @override
  String get category_rent => 'വാടക';

  @override
  String get category_bills_and_utilities => 'ബില്ലുകളും യൂട്ടിലിറ്റികളും';

  @override
  String get category_recharge => 'റീചാർജ്';

  @override
  String get category_coffee => 'കോഫി';

  @override
  String get category_travel => 'യാത്ര';

  @override
  String get category_party => 'പാർട്ടി';

  @override
  String get category_gifts_and_charity => 'സമ്മാനങ്ങളും ദാനങ്ങളും';

  @override
  String get category_subscriptions => 'സബ്‌സ്‌ക്രിപ്ഷനുകൾ';

  @override
  String get category_local_food => 'പ്രാദേശിക ഭക്ഷണം';

  @override
  String get category_wifi => 'വൈഫൈ';

  @override
  String get category_lending => 'കടം കൊടുത്തത്';

  @override
  String get category_salary => 'ശമ്പളം';

  @override
  String get category_freelance => 'ഫ്രീലാൻസ്';

  @override
  String get category_business => 'ബിസിനസ്സ്';

  @override
  String get category_investment => 'നിക്ഷേപം';

  @override
  String get category_interest => 'പലിശ';

  @override
  String get category_refund => 'റീഫണ്ട്';

  @override
  String get category_gift => 'സമ്മാനം';

  @override
  String get category_cashback => 'ക്യാഷ്ബാക്ക്';

  @override
  String get category_rental_income => 'വാടക വരുമാനം';

  @override
  String get category_borrowing => 'കടം വാങ്ങിയത്';

  @override
  String get category_other => 'മറ്റുള്ളവ';

  @override
  String get type_income => 'വരുമാനം';

  @override
  String get type_expense => 'ചെലവ്';

  @override
  String onboarding_step_indicator(int current, int total) {
    return 'ഘട്ടം $current/$total';
  }

  @override
  String get auth_sign_in_button => 'സൈൻ ഇൻ';

  @override
  String get auth_create_account => 'അക്കൗണ്ട് ഉണ്ടാക്കുക';

  @override
  String get auth_no_internet =>
      'ഇന്റർനെറ്റ് കണക്ഷനില്ല. ദയവായി നിങ്ങളുടെ നെറ്റ്‌വർക്ക് പരിശോധിക്കുക.';

  @override
  String get auth_login_success => 'വിജയകരമായി ലോഗിൻ ചെയ്തു!';

  @override
  String get auth_google_success =>
      'Google ഉപയോഗിച്ച് വിജയകരമായി സൈൻ ഇൻ ചെയ്തു!';

  @override
  String get auth_sign_in_cancelled => 'സൈൻ-ഇൻ റദ്ദാക്കി';

  @override
  String get auth_guest_success => 'ഗസ്റ്റായി തുടരുന്നു';

  @override
  String get auth_enter_email_first =>
      'ആദ്യം മുകളിലുള്ള ബോക്സിൽ നിങ്ങളുടെ ഇമെയിൽ നൽകുക';

  @override
  String get auth_password_reset_sent =>
      'പാസ്‌വേഡ് റീസെറ്റ് ലിങ്ക് അയച്ചു! നിങ്ങളുടെ ഇൻബോക്സ് പരിശോധിക്കുക.';

  @override
  String get auth_welcome_back => 'വീണ്ടും സ്വാഗതം';

  @override
  String get auth_sign_in_subtitle =>
      'നിങ്ങളുടെ Buddy അക്കൗണ്ടിലേക്ക് സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get auth_label_email_address => 'ഇമെയിൽ വിലാസം';

  @override
  String get auth_hint_email => 'നിങ്ങളുടെ ഇമെയിൽ നൽകുക ';

  @override
  String get auth_error_enter_email => 'ദയവായി നിങ്ങളുടെ ഇമെയിൽ നൽകുക';

  @override
  String get auth_error_valid_email => 'സാധുവായ ഒരു ഇമെയിൽ നൽകുക';

  @override
  String get auth_label_password => 'പാസ്‌വേഡ്';

  @override
  String get auth_hint_password => 'നിങ്ങളുടെ പാസ്‌വേഡ് നൽകുക';

  @override
  String get auth_error_enter_password => 'ദയവായി നിങ്ങളുടെ പാസ്‌വേഡ് നൽകുക';

  @override
  String get auth_error_password_min_length =>
      'പാസ്‌വേഡിന് കുറഞ്ഞത് 6 അക്ഷരങ്ങളെങ്കിലും ഉണ്ടായിരിക്കണം';

  @override
  String get auth_forgot_password => 'പാസ്‌വേഡ് മറന്നോ?';

  @override
  String get auth_signing_in => 'സൈൻ ഇൻ ചെയ്യുന്നു...';

  @override
  String get auth_or_continue_with => 'അല്ലെങ്കിൽ ഇതുവഴി തുടരുക';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => 'ഗസ്റ്റ്';

  @override
  String get auth_dont_have_account => 'അക്കൗണ്ട് ഇല്ലേ? ';

  @override
  String get auth_signup_success => 'അക്കൗണ്ട് വിജയകരമായി സൃഷ്ടിച്ചു!';

  @override
  String get auth_signup_subtitle =>
      'നിങ്ങളുടെ പണം അനായാസമായി ട്രാക്ക് ചെയ്യാൻ ആരംഭിക്കുക';

  @override
  String get auth_label_full_name => 'പൂർണ്ണ നാമം';

  @override
  String get auth_hint_full_name => 'നിങ്ങളുടെ പൂർണ്ണ നാമം നൽകുക';

  @override
  String get auth_error_enter_name => 'ദയവായി നിങ്ങളുടെ പേര് നൽകുക';

  @override
  String get auth_error_name_min_length =>
      'പേരിന് കുറഞ്ഞത് 2 അക്ഷരങ്ങളെങ്കിലും ഉണ്ടായിരിക്കണം';

  @override
  String get auth_hint_email_example => 'name@example.com';

  @override
  String get auth_hint_password_min => 'കുറഞ്ഞത് 6 അക്ഷരങ്ങൾ';

  @override
  String get auth_error_enter_password_signup => 'ദയവായി ഒരു പാസ്‌വേഡ് നൽകുക';

  @override
  String get auth_label_confirm_password => 'പാസ്‌വേഡ് സ്ഥിരീകരിക്കുക';

  @override
  String get auth_hint_confirm_password => 'നിങ്ങളുടെ പാസ്‌വേഡ് വീണ്ടും നൽകുക';

  @override
  String get auth_error_confirm_password =>
      'ദയവായി നിങ്ങളുടെ പാസ്‌വേഡ് സ്ഥിരീകരിക്കുക';

  @override
  String get auth_error_passwords_do_not_match =>
      'പാസ്‌വേഡുകൾ പൊരുത്തപ്പെടുന്നില്ല';

  @override
  String get auth_creating_account => 'അക്കൗണ്ട് സൃഷ്ടിക്കുന്നു...';

  @override
  String get common_or => 'അല്ലെങ്കിൽ';

  @override
  String get auth_continue_with_google => 'Google ഉപയോഗിച്ച് തുടരുക';

  @override
  String get auth_already_have_account_prompt => 'ഇതിനകം ഒരു അക്കൗണ്ട് ഉണ്ടോ? ';

  @override
  String get auth_explore_as_guest => 'സൈൻ ഇൻ ചെയ്യാതെ ഗസ്റ്റായി കാണുക';

  @override
  String get auth_password_weak =>
      'ദുർബലം (8+ അക്ഷരങ്ങളും അക്കങ്ങളും ഉപയോഗിക്കുക)';

  @override
  String get auth_password_good => 'നല്ല പാസ്‌വേഡ്';

  @override
  String get auth_password_strong => 'ശക്തമായ പാസ്‌വേഡ്';

  @override
  String get auth_password_min_chars => 'കുറഞ്ഞത് 6 അക്ഷരങ്ങൾ';

  @override
  String get auth_trust_encryption =>
      '256-ബിറ്റ് AES എൻക്രിപ്ഷൻ  •  ഓഫ്‌ലൈൻ-ആദ്യം  •  സ്വകാര്യം';

  @override
  String get auth_trust_consent =>
      'നിങ്ങളുടെ സാമ്പത്തിക വിവരങ്ങൾ നിങ്ങളുടെ സമ്മതമില്ലാതെ ഒരിക്കലും ഉപകരണത്തിന് പുറത്തുപോകില്ല.';

  @override
  String get date_today => 'ഇന്ന്';

  @override
  String get date_yesterday => 'ഇന്നലെ';

  @override
  String get home_greeting_morning => 'സുപ്രഭാതം,';

  @override
  String get home_greeting_afternoon => 'ശുഭ ഉച്ചതിരിഞ്ഞ്,';

  @override
  String get home_greeting_evening => 'ശുഭ സായാഹ്നം,';

  @override
  String get home_balance_label => 'ബാക്കി തുക';

  @override
  String get home_monthly_income_label => 'പ്രതിമാസ വരുമാനം';

  @override
  String get home_monthly_expenses_label => 'പ്രതിമാസ ചെലവുകൾ';

  @override
  String get home_tab_balance => 'ബാക്കി തുക';

  @override
  String get home_tab_income => 'വരുമാനം';

  @override
  String get home_tab_expense => 'ചെലവ്';

  @override
  String get home_badge_net_available => 'ബാക്കിയുള്ള തുക';

  @override
  String get home_badge_deficit => 'ഈ മാസത്തെ കമ്മി';

  @override
  String get home_badge_received => 'ഈ മാസം ലഭിച്ച ആകെ തുക';

  @override
  String get home_badge_spent => 'ഈ മാസം ചിലവഴിച്ച ആകെ തുക';

  @override
  String get home_badge_debts_excluded => 'കടങ്ങൾ ഒഴിവാക്കി';

  @override
  String get home_header_recent_income => 'സമീപകാല വരുമാനം';

  @override
  String get home_header_recent_expenses => 'സമീപകാല ചെലവുകൾ';

  @override
  String get home_header_recent_transactions => 'സമീപകാല ഇടപാടുകൾ';

  @override
  String get home_header_history => 'ചരിത്രം';

  @override
  String get home_empty_income_title => 'വരുമാന ഇടപാടുകളൊന്നുമില്ല';

  @override
  String get home_empty_expenses_title => 'ചെലവ് ഇടപാടുകളൊന്നുമില്ല';

  @override
  String get home_empty_transactions_title => 'ഇടപാടുകളൊന്നും ഇതുവരെയില്ല';

  @override
  String get home_empty_income_sub => 'വരുമാന ഇടപാട് ചേർക്കാൻ ടാപ്പ് ചെയ്യുക';

  @override
  String get home_empty_expenses_sub => 'ചെലവ് ഇടപാട് ചേർക്കാൻ ടാപ്പ് ചെയ്യുക';

  @override
  String get home_empty_transactions_sub =>
      'നിങ്ങളുടെ ആദ്യ ഇടപാട് ചേർക്കാൻ ടാപ്പ് ചെയ്യുക';

  @override
  String get home_cta_view_all_income => 'ചരിത്രത്തിൽ എല്ലാ വരുമാനവും കാണുക';

  @override
  String get home_cta_view_all_expenses => 'ചരിത്രത്തിൽ എല്ലാ ചെലവുകളും കാണുക';

  @override
  String get home_cta_view_all_transactions =>
      'ചരിത്രത്തിൽ എല്ലാ ഇടപാടുകളും കാണുക';

  @override
  String get home_prompt_active_snackbar =>
      'യാന്ത്രിക ട്രാക്കിംഗ് സജീവമാണ്! ബാങ്ക്, യുപിഐ എസ്എംഎസുകൾ സ്വയമേവ ലോഗ് ചെയ്യപ്പെടും.';

  @override
  String get home_prompt_title => 'ഓട്ടോ-ട്രാക്കിംഗ് ഓണാക്കണോ?';

  @override
  String get home_prompt_desc =>
      'ബാങ്ക്, യുപിഐ അറിയിപ്പുകൾ സുരക്ഷിതമായി വായിച്ചുകൊണ്ട് ബഡ്ഡിക്ക് നിങ്ങളുടെ ചെലവുകൾ സ്വയമേവ ട്രാക്ക് ചെയ്യാൻ കഴിയും, അതിനാൽ നിങ്ങൾ ഒരിക്കലും അവ നേരിട്ട് രേഖപ്പെടുത്തേണ്ടതില്ല.';

  @override
  String get home_prompt_f1_title => 'തൽക്ഷണവും ലളിതവും';

  @override
  String get home_prompt_f1_desc =>
      'GPay, PhonePe, Paytm, SMS എന്നിവയിൽ നിന്നുള്ള ചെലവുകൾ സ്വയമേവ ലോഗ് ചെയ്യുന്നു';

  @override
  String get home_prompt_f2_title => '100% സ്വകാര്യവും ഉപകരണത്തിൽ മാത്രവും';

  @override
  String get home_prompt_f2_desc =>
      'അറിയിപ്പുകൾ പ്രാദേശികമായി വായിക്കുന്നു. ഒരു എസ്എംഎസ് വിവരവും നിങ്ങളുടെ ഉപകരണം വിട്ടുപോകില്ല';

  @override
  String get home_prompt_f3_title => 'എപ്പോൾ വേണമെങ്കിലും പൂർണ്ണ നിയന്ത്രണം';

  @override
  String get home_prompt_f3_desc =>
      'നിങ്ങൾക്ക് താൽപ്പര്യമുള്ളപ്പോഴെല്ലാം ക്രമീകരണങ്ങളിൽ ഇത് താൽക്കാലികമായി നിർത്തുകയോ ഓഫാക്കുകയോ ചെയ്യാം';

  @override
  String get home_prompt_enable_snackbar =>
      'യാന്ത്രിക ട്രാക്കിംഗ് ആരംഭിക്കുന്നതിന് അറിയിപ്പ് ആക്‌സസ് ക്രമീകരണങ്ങളിൽ \"Buddy\" പ്രവർത്തനക്ഷമമാക്കുക!';

  @override
  String get home_prompt_btn_turn_on => 'ഓട്ടോ-ട്രാക്കിംഗ് ഓണാക്കുക';

  @override
  String get home_prompt_btn_maybe_later => 'പിന്നീടാകാം';

  @override
  String get txn_edit_title => 'ഇടപാട് എഡിറ്റ് ചെയ്യുക';

  @override
  String get txn_new_title => 'പുതിയ ഇടപാട്';

  @override
  String get txn_record_expense_subtitle =>
      'നിങ്ങൾ നടത്തിയ ഒരു ചെലവ് രേഖപ്പെടുത്തുക';

  @override
  String get txn_record_income_subtitle =>
      'നിങ്ങൾക്ക് ലഭിച്ച വരുമാനം രേഖപ്പെടുത്തുക';

  @override
  String get txn_amount_label => 'തുക';

  @override
  String get txn_category_label => 'വിഭാഗം';

  @override
  String get txn_note_optional_label => 'കുറിപ്പ് (ഓപ്ഷണൽ)';

  @override
  String get txn_date_label => 'തീയതി';

  @override
  String get txn_note_hint =>
      'ഉദാ., സുഹൃത്തുക്കളുമൊത്തുള്ള ഉച്ചഭക്ഷണം, പലചരക്ക് സാധനങ്ങൾ...';

  @override
  String txn_view_all_categories(int count) {
    return 'എല്ലാം കാണുക ($count)';
  }

  @override
  String txn_more_count(int count) {
    return 'കൂടുതൽ ($count)';
  }

  @override
  String get txn_category_selected => 'തിരഞ്ഞെടുത്തു';

  @override
  String get txn_more_categories => 'കൂടുതൽ വിഭാഗങ്ങൾ';

  @override
  String txn_more_options_count(int count) {
    return '+$count കൂടുതൽ ഓപ്ഷനുകൾ';
  }

  @override
  String get txn_view_all_category_options => 'എല്ലാ വിഭാഗം ഓപ്ഷനുകളും കാണുക';

  @override
  String get txn_expense_categories_title => 'ചെലവ് വിഭാഗങ്ങൾ';

  @override
  String get txn_income_categories_title => 'വരുമാന വിഭാഗങ്ങൾ';

  @override
  String txn_categories_available(int count) {
    return '$count വിഭാഗങ്ങൾ ലഭ്യമാണ്';
  }

  @override
  String get txn_search_categories_hint => 'വിഭാഗങ്ങൾ തിരയുക...';

  @override
  String get txn_no_categories_found => 'വിഭാഗങ്ങളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get txn_delete_category_title => 'വിഭാഗം ഇല്ലാതാക്കണോ?';

  @override
  String txn_delete_category_confirm(String name) {
    return '\"$name\" ഇല്ലാതാക്കണമെന്ന് ഉറപ്പാണോ?\n\nഈ വിഭാഗത്തിലുള്ള നിലവിലെ ഇടപാടുകൾ അതേപടി തുടരും, എന്നാൽ ഈ വിഭാഗം നിങ്ങളുടെ ലിസ്റ്റിൽ നിന്ന് നീക്കംചെയ്യപ്പെടും.';
  }

  @override
  String txn_category_deleted(String name) {
    return 'വിഭാഗം \"$name\" ഇല്ലാതാക്കി';
  }

  @override
  String txn_delete_category_error(String error) {
    return 'വിഭാഗം ഇല്ലാതാക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get txn_update_expense => 'ചെലവ് പുതുക്കുക';

  @override
  String get txn_update_income => 'വരുമാനം പുതുക്കുക';

  @override
  String get txn_save_expense => 'ചെലവ് സംരക്ഷിക്കുക';

  @override
  String get txn_save_income => 'വരുമാനം സംരക്ഷിക്കുക';

  @override
  String get txn_error_enter_amount => 'ദയവായി ഒരു തുക നൽകുക';

  @override
  String get txn_error_valid_amount => 'ദയവായി സാധുവായ ഒരു തുക നൽകുക';

  @override
  String get txn_error_select_category => 'ദയവായി ഒരു വിഭാഗം തിരഞ്ഞെടുക്കുക';

  @override
  String get txn_updated_online => 'ഇടപാട് പുതുക്കി!';

  @override
  String get txn_updated_offline =>
      'ഇടപാട് ഉപകരണത്തിൽ പുതുക്കി! (ഓൺലൈനാകുമ്പോൾ സമന്വയിപ്പിക്കും)';

  @override
  String get txn_saved_online => 'ഇടപാട് സംരക്ഷിച്ചു!';

  @override
  String get txn_saved_offline =>
      'ഇടപാട് ഉപകരണത്തിൽ സംരക്ഷിച്ചു! (ഓൺലൈനാകുമ്പോൾ സമന്വയിപ്പിക്കും)';

  @override
  String get txn_save_failed =>
      'സംരക്ഷിക്കാൻ കഴിഞ്ഞില്ല. ദയവായി വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get cat_create_title => 'വിഭാഗം സൃഷ്ടിക്കുക';

  @override
  String get cat_add_custom_expense => 'ഒരു പ്രത്യേക ചെലവ് വിഭാഗം ചേർക്കുക';

  @override
  String get cat_add_custom_income => 'ഒരു പ്രത്യേക വരുമാന വിഭാഗം ചേർക്കുക';

  @override
  String get cat_preview_default => 'വിഭാഗം പ്രിവ്യൂ';

  @override
  String get cat_expense_custom_subtitle => 'ചെലവ് • പ്രത്യേക വിഭാഗം';

  @override
  String get cat_income_custom_subtitle => 'വരുമാനം • പ്രത്യേക വിഭാഗം';

  @override
  String get cat_preview_badge => 'പ്രിവ്യൂ';

  @override
  String get cat_name_label => 'വിഭാഗത്തിന്റെ പേര്';

  @override
  String get cat_name_hint => 'ഉദാ., സ്റ്റാർബക്സ്, പുസ്തകങ്ങൾ, ജിം';

  @override
  String get cat_color_label => 'വിഭാഗത്തിന്റെ നിറം';

  @override
  String get cat_choose_icon_label => 'ഐക്കൺ തിരഞ്ഞെടുക്കുക';

  @override
  String get cat_save_button => 'വിഭാഗം സംരക്ഷിക്കുക';

  @override
  String cat_added_success(String name) {
    return 'വിഭാഗം \"$name\" ചേർത്തു';
  }

  @override
  String get detail_appbar_title => 'ഇടപാട് വിവരങ്ങൾ';

  @override
  String get detail_subtitle_income => 'വരുമാനം • ബഡിയിൽ രേഖപ്പെടുത്തിയത്';

  @override
  String get detail_subtitle_expense => 'ചെലവ് • ബഡിയിൽ രേഖപ്പെടുത്തിയത്';

  @override
  String get detail_badge_auto => 'ഓട്ടോ';

  @override
  String get detail_total_income_received => 'ലഭിച്ച ആകെ വരുമാനം';

  @override
  String get detail_total_amount_spent => 'ചെലവഴിച്ച ആകെ തുക';

  @override
  String get detail_recorded_in_buddy => 'ബഡിയിൽ രേഖപ്പെടുത്തിയത്';

  @override
  String get detail_meta_time_label => 'സമയം';

  @override
  String get detail_meta_time_subvalue => 'രേഖപ്പെടുത്തിയത്';

  @override
  String get detail_meta_category_subvalue => 'വർഗ്ഗീകരണം';

  @override
  String get detail_meta_id_label => 'ഇടപാട് ഐഡി';

  @override
  String get detail_meta_id_subvalue => 'സിസ്റ്റം റഫറൻസ്';

  @override
  String get detail_entry_source_header => 'എൻട്രി ഉറവിടം';

  @override
  String get detail_source_manual_name => 'മാനുവൽ എൻട്രി';

  @override
  String get detail_source_manual_sub => 'ബഡിയിൽ സ്വമേധയാ ചേർത്തത്';

  @override
  String get detail_source_manual_badge => 'മാനുവൽ';

  @override
  String get detail_source_bank_sms => 'ബാങ്ക് എസ്എംഎസ്';

  @override
  String get detail_source_smart_auto => 'സ്മാർട്ട് ഓട്ടോ-ഡിറ്റക്ഷൻ';

  @override
  String get detail_source_auto_payment => 'സ്വയമേവ തിരിച്ചറിഞ്ഞ പേയ്‌മെന്റ്';

  @override
  String get detail_source_auto_bank_alert =>
      'സ്വയമേവ തിരിച്ചറിഞ്ഞ ബാങ്ക് അലേർട്ട്';

  @override
  String get detail_source_smart_sms => 'സ്മാർട്ട് എസ്എംഎസ് ഡിറ്റക്ഷൻ';

  @override
  String get detail_source_auto_sms => 'എസ്എംഎസ് വഴി കണ്ടെത്തിയത്';

  @override
  String get detail_source_auto_generic => 'ഓട്ടോ-ഡിറ്റക്റ്റഡ്';

  @override
  String get detail_source_auto_app => 'സ്വയമേവ തിരിച്ചറിഞ്ഞ ആപ്ലിക്കേഷൻ';

  @override
  String get detail_source_auto_card =>
      'സ്വയമേവ തിരിച്ചറിഞ്ഞ കാർഡ്/പേയ്‌മെന്റ്';

  @override
  String get detail_notes_and_remarks => 'കുറിപ്പുകളും പരാമർശങ്ങളും';

  @override
  String get detail_open_receipt => 'രസീത് തുറക്കുക';

  @override
  String get detail_sheet_title => 'രസീതും എക്‌സ്‌പോർട്ടും';

  @override
  String get detail_sheet_subtitle =>
      'ഡിജിറ്റൽ പിഡിഎഫ് സ്റ്റേറ്റ്‌മെന്റ് തയാറാണ്';

  @override
  String get detail_action_open_title => 'രേഖ തുറക്കുക';

  @override
  String get detail_action_open_sub =>
      'നിങ്ങളുടെ ഉപകരണത്തിൽ ഹൈ-റെസല്യൂഷൻ രസീത് കാണുക';

  @override
  String get detail_action_share_title => 'പിഡിഎഫ് രസീത് പങ്കിടുക';

  @override
  String get detail_action_share_sub =>
      'വാട്ട്‌സ്ആപ്പ്, മെയിൽ, ടെലിഗ്രാം അല്ലെങ്കിൽ എയർഡ്രോപ്പ് വഴി അയയ്ക്കുക';

  @override
  String get detail_action_print_title => 'രസീത് പ്രിന്റ് ചെയ്യുക';

  @override
  String get detail_action_print_sub => 'വയർലെസ് പ്രിന്ററിലേക്ക് അയയ്ക്കുക';

  @override
  String get detail_delete_title => 'ഇടപാട് ഇല്ലാതാക്കണോ?';

  @override
  String get detail_delete_confirm =>
      'ഈ ഇടപാട് ഇല്ലാതാക്കാൻ നിങ്ങൾ ആഗ്രഹിക്കുന്നുവെന്ന് ഉറപ്പാണോ? ഈ നടപടി തിരിച്ചെടുക്കാൻ കഴിയില്ല.';

  @override
  String detail_pdf_error(String error) {
    return 'പിഡിഎഫ് തയ്യാറാക്കുന്നതിൽ പിശക്: $error';
  }

  @override
  String get filtered_title_all => 'എല്ലാ ഇടപാടുകളും';

  @override
  String get filtered_title_income => 'വരുമാന ഇടപാടുകൾ';

  @override
  String get filtered_title_expense => 'ചെലവ് ഇടപാടുകൾ';

  @override
  String get filtered_toggle_today => 'ഇന്ന്';

  @override
  String get filtered_toggle_this_month => 'ഈ മാസം';

  @override
  String get filtered_total_label => 'ആകെ';

  @override
  String get filtered_empty_all => 'ഇടപാടുകളൊന്നുമില്ല';

  @override
  String get filtered_empty_income => 'വരുമാന ഇടപാടുകളൊന്നുമില്ല';

  @override
  String get filtered_empty_expense => 'ചെലവ് ഇടപാടുകളൊന്നുമില്ല';

  @override
  String filtered_empty_for_date(String date) {
    return '$date-ലേക്ക്';
  }

  @override
  String get stats_appbar_title => 'സ്ഥിതിവിവരക്കണക്കുകൾ';

  @override
  String get stats_pdf_no_txns => 'ഈ കാലയളവിലെ ഇടപാടുകളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get stats_report_daily => 'പ്രതിദിന റിപ്പോർട്ട്';

  @override
  String get stats_report_weekly => 'പ്രതിവാര റിപ്പോർട്ട്';

  @override
  String get stats_report_monthly => 'പ്രതിമാസ റിപ്പോർട്ട്';

  @override
  String get stats_report_yearly => 'വാർഷിക റിപ്പോർട്ട്';

  @override
  String get stats_report_ready => 'റിപ്പോർട്ട് തയ്യാറാണ്';

  @override
  String get stats_pdf_open => 'പിഡിഎഫ് തുറക്കുക';

  @override
  String get stats_pdf_share => 'പിഡിഎഫ് പങ്കിടുക';

  @override
  String get stats_pdf_print => 'പിഡിഎഫ് പ്രിന്റ് ചെയ്യുക';

  @override
  String get stats_picker_select_day => 'ദിവസം തിരഞ്ഞെടുക്കുക';

  @override
  String get stats_picker_select_week => 'ആഴ്ച തിരഞ്ഞെടുക്കുക';

  @override
  String get stats_picker_select_month => 'മാസം തിരഞ്ഞെടുക്കുക';

  @override
  String get stats_picker_select_year => 'വർഷം തിരഞ്ഞെടുക്കുക';

  @override
  String get stats_this_week => 'ഈ ആഴ്ച';

  @override
  String get stats_last_week => 'കഴിഞ്ഞ ആഴ്ച';

  @override
  String get stats_period_day => 'ദിവസം';

  @override
  String get stats_period_week => 'ആഴ്ച';

  @override
  String get stats_period_month => 'മാസം';

  @override
  String get stats_period_year => 'വർഷം';

  @override
  String get stats_mode_chart => 'ചാർട്ട്';

  @override
  String get stats_mode_calendar => 'കലണ്ടർ';

  @override
  String get stats_total_spent => 'ആകെ ചിലവഴിച്ചത്';

  @override
  String get stats_total_earned => 'ആകെ നേടിയത്';

  @override
  String stats_pct_of_total(String pct) {
    return 'ആകെ തുകയുടെ $pct%';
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
      other: '$countString വിഭാഗങ്ങൾ',
      one: '1 വിഭാഗം',
    );
    return '$_temp0';
  }

  @override
  String get stats_compare_yesterday => 'ഇന്നലെ';

  @override
  String get stats_compare_last_week => 'കഴിഞ്ഞ ആഴ്ച';

  @override
  String get stats_compare_last_month => 'കഴിഞ്ഞ മാസം';

  @override
  String get stats_compare_last_year => 'കഴിഞ്ഞ വർഷം';

  @override
  String stats_reset_filter(String name) {
    return 'റീസെറ്റ്: $name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '$period-മായി താരതമ്യം ചെയ്യുമ്പോൾ $pct%';
  }

  @override
  String get stats_tap_slice_to_filter =>
      'ഫിൽട്ടർ ചെയ്യാൻ ഒരു സ്ലൈസിൽ ടാപ്പ് ചെയ്യുക';

  @override
  String get stats_no_txns_today =>
      'ഇന്നത്തേക്ക് ഇടപാടുകളൊന്നും രേഖപ്പെടുത്തിയിട്ടില്ല';

  @override
  String stats_nothing_recorded(String range) {
    return '$range-ലേക്ക് ഒന്നും രേഖപ്പെടുത്തിയിട്ടില്ല';
  }

  @override
  String get stats_category_breakdown => 'വിഭാഗം തിരിച്ചുള്ള വിവരങ്ങൾ';

  @override
  String get stats_reset => 'റീസെറ്റ്';

  @override
  String get stats_peak_none => 'ഒന്നുമില്ല';

  @override
  String get stats_avg_txn => 'ശരാശരി / ഇടപാട്';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ഇന്ന് $countString ഇടപാടുകൾ',
      one: 'ഇന്ന് 1 ഇടപാട്',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => 'പ്രതിമാസ ശരാശരി';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString സജീവ മാസങ്ങൾ',
      one: '1 സജീവ മാസം',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => 'പ്രതിദിന ശരാശരി';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString സജീവ ദിവസങ്ങൾ',
      one: '1 സജീവ ദിവസം',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => 'കൂടിയ ചിലവ്';

  @override
  String get stats_peak_income => 'കൂടിയ വരുമാനം';

  @override
  String stats_peak_label(String label) {
    return 'ഉയർന്നത് · $label';
  }

  @override
  String get stats_no_activity => 'പ്രവർത്തനങ്ങളൊന്നുമില്ല';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ഇടപാടുകൾ',
      one: '1 ഇടപാട്',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => 'ഇവിടെ ചെലവുകളൊന്നുമില്ല';

  @override
  String get stats_empty_title_income => 'ഇവിടെ വരുമാനമൊന്നുമില്ല';

  @override
  String get stats_empty_sub =>
      'മറ്റൊരു കാലയളവ് കാണാൻ മുകളിലെ അമ്പടയാളങ്ങൾ ഉപയോഗിക്കുക.';

  @override
  String get stats_no_txns_found => 'ഇടപാടുകളൊന്നും കണ്ടെത്തിയില്ല.';

  @override
  String get debt_snack_separate_on =>
      'പ്രത്യേക മോഡ് ഓൺ: കുടിശ്ശികകൾ നിങ്ങളുടെ പ്രധാന വാലറ്റ് ബാലൻസിനെ ബാധിക്കില്ല';

  @override
  String get debt_snack_separate_off =>
      'സംയോജിത മോഡ്: കുടിശ്ശികകൾ നിങ്ങളുടെ പ്രധാന വാലറ്റ് ബാലൻസിൽ ചേർക്കുന്നു';

  @override
  String get debt_title => 'കടം വാങ്ങലും നൽകലും';

  @override
  String get debt_subtitle =>
      'സുഹൃത്തുക്കളുടെ കുടിശ്ശികകളും തിരിച്ചടവുകളും ട്രാക്ക് ചെയ്യുക';

  @override
  String get debt_separate_toggle => 'പ്രത്യേകം';

  @override
  String get debt_hero_net_balance => 'അറ്റ ബാലൻസ്';

  @override
  String get debt_hero_to_receive_lent => 'ലഭിക്കാനുള്ളത് (നൽകിയത്)';

  @override
  String get debt_hero_to_pay_borrowed => 'നൽകാനുള്ളത് (വാങ്ങിയത്)';

  @override
  String get debt_hero_all_settled => 'എല്ലാം തീർപ്പാക്കി';

  @override
  String get debt_hero_you_are_owed_net => 'നിങ്ങൾക്ക് ലഭിക്കാനുള്ള അറ്റത്തുക';

  @override
  String get debt_hero_you_owe_net => 'നിങ്ങൾ നൽകാനുള്ള അറ്റത്തുക';

  @override
  String get debt_hero_no_pending_dues =>
      'തീർപ്പുകൽപ്പിക്കാത്ത കുടിശ്ശികകളില്ല';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ലഭിക്കാനായി ബാക്കിയുണ്ട്',
      one: '1 ലഭിക്കാനായി ബാക്കിയുണ്ട്',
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
      other: '$countString നൽകാനായി ബാക്കിയുണ്ട്',
      one: '1 നൽകാനായി ബാക്കിയുണ്ട്',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => 'ലഭിക്കാനുള്ളത്';

  @override
  String get debt_tab_to_pay => 'നൽകാനുള്ളത്';

  @override
  String get debt_sync_dialog_title => 'കുടിശ്ശികകൾ വേറിട്ട് സൂക്ഷിക്കണമോ?';

  @override
  String get debt_sync_dialog_subtitle =>
      'കടം വാങ്ങലും നൽകലും പ്രധാന വാലറ്റ് ബാലൻസിനെ മാറ്റണമോ എന്ന് തിരഞ്ഞെടുക്കുക.';

  @override
  String get debt_sync_keep_separate => 'പ്രത്യേകമായി സൂക്ഷിക്കുക';

  @override
  String get debt_sync_on_desc => 'ഓൺ: കുടിശ്ശികകൾ ഈ ടാബിൽ മാത്രം നിൽക്കും';

  @override
  String get debt_sync_off_desc =>
      'ഓഫ് (ഡിഫോൾട്ട്): കുടിശ്ശികകൾ വാലറ്റ് ബാലൻസുമായി ചേർക്കുന്നു';

  @override
  String get debt_sync_bullet1_title =>
      'ഓഫ് ആയിരിക്കുമ്പോൾ (ഡിഫോൾട്ട് — സംയോജിതം)';

  @override
  String get debt_sync_bullet1_desc =>
      'സുഹൃത്തുക്കൾ നൽകാനുള്ള പണം നിങ്ങളുടെ ആകെ ബാലൻസിൽ ചേരും. നിങ്ങൾ നൽകാനുള്ളത് കുറയ്ക്കും. രണ്ടും ഹോമിലും സ്ഥിതിവിവരക്കണക്കുകളിലും പ്രതിഫലിക്കും.';

  @override
  String get debt_sync_bullet2_title => 'ഓൺ ആയിരിക്കുമ്പോൾ (പ്രത്യേകം)';

  @override
  String get debt_sync_bullet2_desc =>
      'കടം വാങ്ങലും നൽകലും ഈ ടാബിൽ മാത്രം നിൽക്കും. പ്രധാന വാലറ്റ് ബാലൻസും സ്റ്റാറ്റിസ്റ്റിക്സും ഇവ പൂർണ്ണമായി അവഗണിക്കും.';

  @override
  String get debt_sync_bullet3_title => 'നിങ്ങളുടെ അക്കൗണ്ടിൽ സംരക്ഷിച്ചു';

  @override
  String get debt_sync_bullet3_desc =>
      'ആപ്പ് പുനരാരംഭിക്കുമ്പോഴും വീണ്ടും ഇൻസ്റ്റാൾ ചെയ്യുമ്പോഴും നിങ്ങളുടെ തിരഞ്ഞെടുപ്പ് ഓർമ്മിക്കപ്പെടും.';

  @override
  String get debt_sync_got_it => 'മനസ്സിലായി';

  @override
  String get debt_status_all => 'എല്ലാം';

  @override
  String get debt_status_pending => 'തീർപ്പുകൽപ്പിക്കാത്തവ';

  @override
  String get debt_status_settled => 'തീർപ്പാക്കിയവ';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return 'കൃത്യസമയത്ത് അടച്ചു ($date)';
  }

  @override
  String get debt_status_paid_on_time => 'കൃത്യസമയത്ത് അടച്ചു';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return '$days ദിവസം വൈകി അടച്ചു ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return '$days ദിവസം വൈകി അടച്ചു';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return '$date-ൽ തീർപ്പാക്കി';
  }

  @override
  String get debt_status_settled_alone => 'തീർപ്പാക്കി';

  @override
  String get debt_status_due_today => 'ഇന്ന് നൽകണം!';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ദിവസങ്ങൾ വൈകി',
      one: '1 ദിവസം വൈകി',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => 'നാളെ നൽകണം';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ദിവസങ്ങൾക്കുള്ളിൽ നൽകണം',
      one: '1 ദിവസത്തിനുള്ളിൽ നൽകണം',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => 'സുഹൃത്ത് (നൽകിയത്)';

  @override
  String get debt_fallback_friend_borrowed => 'സുഹൃത്ത് (വാങ്ങിയത്)';

  @override
  String debt_given_on_date(String date) {
    return '$date-ൽ നൽകി';
  }

  @override
  String debt_taken_on_date(String date) {
    return '$date-ൽ വാങ്ങി';
  }

  @override
  String get debt_repayment_progress => 'തിരിച്ചടവ് പുരോഗതി';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '$percent% • $total-ൽ $paid അടച്ചു';
  }

  @override
  String debt_repay_date(String date) {
    return 'തിരിച്ചടവ്: $date';
  }

  @override
  String get debt_action_remind => 'ഓർമ്മിപ്പിക്കുക';

  @override
  String get debt_action_settle => 'തീർപ്പാക്കുക';

  @override
  String get debt_action_repay => 'തിരിച്ചടയ്ക്കുക';

  @override
  String get debt_action_reopen => 'വീണ്ടും തുറക്കുക';

  @override
  String get debt_empty_filtered_title =>
      'പൊരുത്തപ്പെടുന്ന റെക്കോർഡുകളൊന്നുമില്ല';

  @override
  String get debt_empty_title => 'കടം വാങ്ങിയതോ നൽകിയതോ ആയ രേഖകൾ ഇതുവരെയില്ല';

  @override
  String get debt_empty_filtered_subtitle =>
      'മുകളിലെ മറ്റൊരു ഫിൽട്ടർ തിരഞ്ഞെടുക്കാൻ ശ്രമിക്കുക';

  @override
  String get debt_empty_subtitle =>
      'സുഹൃത്തുക്കൾക്ക് പണം കടം കൊടുക്കുക അല്ലെങ്കിൽ നിങ്ങൾ നൽകാനുള്ളത് ട്രാക്ക് ചെയ്യുക.\nഓട്ടോമാറ്റിക് ചെലവ്, വരുമാന ട്രാക്കിംഗ് ഉൾപ്പെടുത്തിയിട്ടുണ്ട്!';

  @override
  String get debt_empty_show_all => 'എല്ലാ റെക്കോർഡുകളും കാണിക്കുക';

  @override
  String get debt_empty_add_first => 'ആദ്യ റെക്കോർഡ് ചേർക്കുക';

  @override
  String get debt_tab_lent => 'നൽകിയത്';

  @override
  String get debt_tab_borrowed => 'വാങ്ങിയത്';

  @override
  String get debt_sheet_edit_title => 'കുടിശ്ശിക റെക്കോർഡ് എഡിറ്റ് ചെയ്യുക';

  @override
  String get debt_sheet_new_lent_title => 'പുതിയ വായ്പ നൽകിയ റെക്കോർഡ്';

  @override
  String get debt_sheet_new_borrow_title => 'പുതിയ വായ്പ വാങ്ങിയ റെക്കോർഡ്';

  @override
  String get debt_sheet_lent_sub =>
      'പിന്നീട് തിരികെ വാങ്ങാൻ നൽകിയ പണം രേഖപ്പെടുത്തുക';

  @override
  String get debt_sheet_borrow_sub =>
      'പിന്നീട് തിരിച്ചടയ്ക്കാൻ വാങ്ങിയ പണം രേഖപ്പെടുത്തുക';

  @override
  String get debt_contact_select_title => 'മുൻ കോൺടാക്റ്റ് തിരഞ്ഞെടുക്കുക';

  @override
  String get debt_contact_search_hint => 'കോൺടാക്റ്റ് പേര് തിരയുക...';

  @override
  String get debt_contact_empty => 'കോൺടാക്റ്റുകളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count കുടിശ്ശിക റെക്കോർഡുകൾ',
      one: '1 കുടിശ്ശിക റെക്കോർഡ്',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => 'തിരിച്ചടവ് തീയതി';

  @override
  String get debt_date_lent => 'നൽകിയ തീയതി';

  @override
  String get debt_date_borrowed => 'വാങ്ങിയ തീയതി';

  @override
  String get debt_error_enter_valid_amount => 'സാധുവായ തുക നൽകുക';

  @override
  String get debt_error_enter_contact => 'കോൺടാക്റ്റ് പേര് നൽകുക';

  @override
  String get debt_snack_updated_offline =>
      'റെക്കോർഡ് ലോക്കലായി അപ്ഡേറ്റ് ചെയ്തു! (ഓൺലൈനാകുമ്പോൾ സമന്വയിപ്പിക്കും)';

  @override
  String get debt_snack_saved_offline =>
      'റെക്കോർഡ് ലോക്കലായി സംരക്ഷിച്ചു! (ഓൺലൈനാകുമ്പോൾ സമന്വയിപ്പിക്കും)';

  @override
  String get debt_snack_updated => 'റെക്കോർഡ് അപ്ഡേറ്റ് ചെയ്തു!';

  @override
  String get debt_snack_lent_saved => 'നൽകിയ റെക്കോർഡ് സംരക്ഷിച്ചു!';

  @override
  String get debt_snack_borrow_saved => 'വാങ്ങിയ റെക്കോർഡ് സംരക്ഷിച്ചു!';

  @override
  String debt_snack_save_failed(String error) {
    return 'സംരക്ഷിക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get debt_error_enter_amount => 'തുക നൽകുക';

  @override
  String get debt_error_enter_valid_number => 'സാധുവായ സംഖ്യ നൽകുക';

  @override
  String get debt_amount_label => 'തുക';

  @override
  String get debt_contact_hint_lent =>
      'സുഹൃത്തിന്റെ അല്ലെങ്കിൽ കോൺടാക്റ്റിന്റെ പേര്';

  @override
  String get debt_contact_hint_borrow =>
      'കടം തന്നയാളുടെ അല്ലെങ്കിൽ കോൺടാക്റ്റിന്റെ പേര്';

  @override
  String get debt_error_contact_required => 'കോൺടാക്റ്റ് പേര് ആവശ്യമാണ്';

  @override
  String get debt_contact_recent_label => 'സമീപകാലത്ത്:';

  @override
  String get debt_contact_suggestions_label => 'നിർദ്ദേശങ്ങൾ:';

  @override
  String debt_contact_more_count(int count) {
    return '+$count കൂടുതൽ';
  }

  @override
  String get debt_timeline_title => 'തിരിച്ചടവ് സമയക്രമം';

  @override
  String get debt_timeline_overdue => 'കാലഹരണപ്പെട്ടു';

  @override
  String debt_timeline_days_remaining(int days) {
    return '$days ദിവസം ബാക്കി';
  }

  @override
  String debt_timeline_in_days(int days) {
    return '$days ദിവസത്തിനുള്ളിൽ';
  }

  @override
  String get debt_quick_3_days => '+3 ദിവസം';

  @override
  String get debt_quick_1_week => '+1 ആഴ്ച';

  @override
  String get debt_quick_2_weeks => '+2 ആഴ്ച';

  @override
  String get debt_quick_1_month => '+1 മാസം';

  @override
  String get debt_urgency_flexible => 'ഫ്ലെക്സിബിൾ';

  @override
  String get debt_urgency_normal => 'സാധാരണ';

  @override
  String get debt_urgency_strict => 'കർശനമായത്';

  @override
  String get debt_note_hint => 'കുറിപ്പ് അല്ലെങ്കിൽ കാരണം (ഐച്ഛികം)';

  @override
  String get debt_remind_switch_label => 'തിരിച്ചടവ് ദിവസം ഓർമ്മിപ്പിക്കുക';

  @override
  String get debt_btn_update => 'റെക്കോർഡ് അപ്ഡേറ്റ് ചെയ്യുക';

  @override
  String get debt_btn_save_lent => 'നൽകിയ റെക്കോർഡ് സംരക്ഷിക്കുക';

  @override
  String get debt_btn_save_borrow => 'വാങ്ങിയ റെക്കോർഡ് സംരക്ഷിക്കുക';

  @override
  String debt_reminder_subject(String amount) {
    return 'സൗഹൃദപരമായ തിരിച്ചടവ് ഓർമ്മപ്പെടുത്തൽ ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return 'ഹലോ $name,\n\nസുഖമെന്ന് കരുതുന്നു! $date-ൽ വാങ്ങിയ $amount-നെ സംബന്ധിച്ചുള്ള ഒരു സൗഹൃദ ഓർമ്മപ്പെടുത്തൽ മാത്രമാണിത്.\nനമ്മൾ സംസാരിച്ചതുപോലെ, തിരിച്ചടക്കേണ്ട തീയതി $dueDate ആയിരുന്നു.\n\nപണം അയക്കാൻ സൗകര്യപ്രദമാകുമ്പോൾ ദയവായി അറിയിക്കുക. നന്ദി!';
  }

  @override
  String debt_snack_share_failed(String error) {
    return 'പങ്കിടൽ തുറക്കുന്നതിൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get debt_settle_title_lent => 'നൽകിയ തുക തീർപ്പാക്കുക';

  @override
  String get debt_settle_title_borrow => 'തിരിച്ചടവ് രേഖപ്പെടുത്തുക';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • ബാക്കി: $remaining';
  }

  @override
  String get debt_settle_prompt_lent => 'അവർ എത്ര രൂപ തിരികെ നൽകി?';

  @override
  String get debt_settle_prompt_borrow => 'നിങ്ങൾ എത്ര തിരിച്ചടയ്ക്കുന്നു?';

  @override
  String get debt_settle_full_chip => 'മുഴുവൻ';

  @override
  String get debt_settle_note_hint =>
      'കുറിപ്പ് (ഐച്ഛികം, ഉദാ. GPay, പണം, ഭാഗം 1)';

  @override
  String get debt_settle_label_settling => 'തീർപ്പാക്കുന്നു';

  @override
  String get debt_settle_label_fully_settled => '✅ പൂർണ്ണമായി തീർപ്പാക്കി';

  @override
  String get debt_settle_label_remaining => 'ബാക്കി';

  @override
  String get debt_settle_value_done => 'പൂർത്തിയായി!';

  @override
  String get debt_settle_record_as_income =>
      'ട്രാക്കറിൽ വരുമാനമായി രേഖപ്പെടുത്തുക';

  @override
  String get debt_settle_record_as_expense =>
      'ട്രാക്കറിൽ ചെലവായി രേഖപ്പെടുത്തുക';

  @override
  String get debt_snack_fully_settled => 'പൂർണ്ണമായി തീർപ്പാക്കി!';

  @override
  String debt_snack_partial_payment(String amount) {
    return '$amount-ന്റെ ഭാഗിക പേയ്‌മെന്റ് രേഖപ്പെടുത്തി.';
  }

  @override
  String get debt_btn_confirm_full_settlement =>
      'പൂർണ്ണമായ തീർപ്പാക്കൽ സ്ഥിരീകരിക്കുക';

  @override
  String get debt_btn_confirm_full_repayment =>
      'പൂർണ്ണമായ തിരിച്ചടവ് സ്ഥിരീകരിക്കുക';

  @override
  String get debt_btn_record_partial_settlement =>
      'ഭാഗിക തീർപ്പാക്കൽ രേഖപ്പെടുത്തുക';

  @override
  String get debt_btn_record_partial_repayment =>
      'ഭാഗിക തിരിച്ചടവ് രേഖപ്പെടുത്തുക';

  @override
  String get debt_snack_reopened =>
      'റെക്കോർഡ് തീർപ്പുകൽപ്പിക്കാത്തതായി വീണ്ടും തുറന്നു';

  @override
  String get debt_detail_title => 'കുടിശ്ശിക റെക്കോർഡ് വിശദാംശങ്ങൾ';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • നൽകിയ പണം';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • വാങ്ങിയ പണം';
  }

  @override
  String get debt_detail_direction_lent => 'നിങ്ങൾ നൽകിയത് (ലഭിക്കാനുള്ളത്)';

  @override
  String get debt_detail_direction_borrowed => 'നിങ്ങൾ വാങ്ങിയത് (നൽകാനുള്ളത്)';

  @override
  String get debt_detail_amount_fully_settled => 'പൂർണ്ണമായി തീർപ്പാക്കി';

  @override
  String get debt_detail_amount_remaining => 'ബാക്കി ബാലൻസ്';

  @override
  String get debt_detail_amount_to_receive => 'ലഭിക്കാനുള്ള തുക';

  @override
  String get debt_detail_amount_to_repay => 'തിരിച്ചടയ്ക്കാനുള്ള തുക';

  @override
  String debt_detail_of_original(String amount) {
    return '$amount-ൽ';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return 'അടച്ചത്: $amount ($percent%)';
  }

  @override
  String get debt_detail_100_repaid => '100% തിരിച്ചടച്ചു';

  @override
  String debt_detail_left_amount(String amount) {
    return 'ബാക്കി: $amount';
  }

  @override
  String get debt_detail_meta_initiated => 'ആരംഭിച്ച തീയതി';

  @override
  String debt_detail_repaid_on(String date) {
    return '$date-ൽ തിരിച്ചടച്ചു';
  }

  @override
  String get debt_detail_settled => 'തീർപ്പാക്കി';

  @override
  String get debt_detail_due_today => 'ഇന്ന് നൽകണം';

  @override
  String debt_detail_days_overdue(num days) {
    return '$days ദിവസം വൈകി';
  }

  @override
  String debt_detail_in_days(num days) {
    return '$days ദിവസത്തിനുള്ളിൽ';
  }

  @override
  String get debt_detail_notif_active => 'ഡ്യൂ ഡേറ്റ് പുഷ് അറിയിപ്പ് സജീവമാണ്';

  @override
  String get debt_detail_note_label => 'കുറിപ്പ്';

  @override
  String debt_detail_history_title(int count) {
    return 'തീർപ്പാക്കൽ ചരിത്രം ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return 'ആകെ: +$amount';
  }

  @override
  String get debt_settlement_note_full => 'പൂർണ്ണമായ തീർപ്പാക്കൽ';

  @override
  String get debt_settlement_note_partial => 'ഭാഗിക പേയ്‌മെന്റ്';

  @override
  String get debt_btn_record_settlement => 'തീർപ്പാക്കൽ രേഖപ്പെടുത്തുക';

  @override
  String get debt_btn_record_repayment => 'തിരിച്ചടവ് രേഖപ്പെടുത്തുക';

  @override
  String get debt_btn_send_whatsapp => 'വാട്ട്‌സ്ആപ്പ് ഓർമ്മപ്പെടുത്തൽ അയക്കുക';

  @override
  String get debt_btn_reopen =>
      'തീർപ്പുകൽപ്പിക്കാത്ത കുടിശ്ശികയായി വീണ്ടും തുറക്കുക';

  @override
  String get debt_status_due_today_caps => 'ഇന്ന് നൽകണം';

  @override
  String debt_status_overdue_days_abs(num days) {
    return '$days ദിവസങ്ങൾ വൈകി';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return 'തീർപ്പുകൽപ്പിക്കാത്തവ • $days ദിവസത്തിനുള്ളിൽ നൽകണം';
  }

  @override
  String get debt_delete_dialog_title => 'റെക്കോർഡ് ഇല്ലാതാക്കണോ?';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return '$name-നുള്ള ഈ കുടിശ്ശിക റെക്കോർഡ് ($amount) ഇല്ലാതാക്കണമെന്ന് ഉറപ്പാണോ?';
  }

  @override
  String get debt_delete_linked_txn =>
      'ബന്ധപ്പെട്ട ചെലവ്/വരുമാന ഇടപാടുകൂടി ഇല്ലാതാക്കുക';

  @override
  String get debt_snack_deleted => 'റെക്കോർഡ് ഇല്ലാതാക്കി';

  @override
  String get offline_banner_offline =>
      'നിങ്ങൾ ഓഫ്‌ലൈനിലാണ് • ലോക്കലായി പ്രവർത്തിക്കുന്നു';

  @override
  String get offline_banner_online =>
      'വീണ്ടും ഓൺലൈനിൽ • മാറ്റങ്ങൾ സമന്വയിപ്പിക്കുന്നു';

  @override
  String get offline_banner_check => 'പരിശോധിക്കുക';

  @override
  String get currency_picker_title_existing =>
      'നിങ്ങളുടെ രാജ്യവും കറൻസിയും തിരഞ്ഞെടുക്കുക';

  @override
  String get currency_picker_title_normal => 'രാജ്യവും കറൻസിയും';

  @override
  String get currency_picker_note_existing =>
      'Buddy ഇപ്പോൾ 195+ രാജ്യങ്ങളെ പിന്തുണയ്ക്കുന്നു! മണി ലോഗോകളും ഓട്ടോ-ട്രാക്കിംഗും നിങ്ങളുടെ പ്രാദേശിക കറൻസിയുമായി പൊരുത്തപ്പെടുന്നതിന് ദയവായി നിങ്ങളുടെ രാജ്യം തിരഞ്ഞെടുക്കുക. നിലവിലുള്ള ഇടപാട് തുകകൾ മാറ്റമില്ലാതെ തുടരും.';

  @override
  String get currency_picker_note_normal =>
      'കറൻസി മാറ്റുന്നത് ഡിസ്പ്ലേ ചിഹ്നവും ഓട്ടോ-ട്രാക്കിംഗ് നിയമങ്ങളും മാത്രമേ അപ്‌ഡേറ്റ് ചെയ്യൂ. നിങ്ങളുടെ നിലവിലുള്ള ഇടപാട് തുകകൾ പരിവർത്തനം ചെയ്യപ്പെടില്ല.';

  @override
  String get currency_picker_search_hint => 'രാജ്യമോ കറൻസിയോ തിരയുക...';

  @override
  String get currency_picker_select_country => 'ഒരു രാജ്യം തിരഞ്ഞെടുക്കുക';

  @override
  String currency_picker_save(String flag, String code) {
    return 'സംരക്ഷിക്കുക — $flag $code';
  }

  @override
  String get guest_modal_saved_google =>
      'Google ഉപയോഗിച്ച് അക്കൗണ്ട് സംരക്ഷിച്ചു! ഡാറ്റ സൂക്ഷിച്ചിരിക്കുന്നു.';

  @override
  String get guest_modal_merged_success =>
      'വിജയകരമായി ലയിപ്പിച്ചു! എല്ലാ ഗസ്റ്റ് ഡാറ്റയും സംരക്ഷിച്ചു.';

  @override
  String get guest_modal_linked_google =>
      'Google ഉപയോഗിച്ച് അക്കൗണ്ട് ലിങ്ക് ചെയ്‌തു! ഡാറ്റ സൂക്ഷിച്ചിരിക്കുന്നു.';

  @override
  String get guest_modal_merged_guest_added =>
      'വിജയകരമായി ലയിപ്പിച്ചു! ഗസ്റ്റ് ഡാറ്റ അക്കൗണ്ടിലേക്ക് ചേർത്തു.';

  @override
  String get guest_modal_created_success =>
      'അക്കൗണ്ട് സൃഷ്‌ടിച്ചു! നിങ്ങളുടെ എല്ലാ ഡാറ്റയും സംരക്ഷിച്ചിരിക്കുന്നു.';

  @override
  String get guest_modal_signed_in_merged =>
      'സൈൻ ഇൻ ചെയ്‌തു! ഗസ്റ്റ് ഇടപാടുകൾ അക്കൗണ്ടിലേക്ക് ലയിപ്പിച്ചു.';

  @override
  String get guest_modal_existing_title => 'നിലവിലുള്ള അക്കൗണ്ട് കണ്ടെത്തി';

  @override
  String guest_modal_existing_msg(String email) {
    return '$email എന്നതിൽ ഇതിനകം ഒരു അക്കൗണ്ട് നിലവിലുണ്ട്. നിങ്ങളുടെ എല്ലാ ഗസ്റ്റ് ഇടപാടുകളും ഈ അക്കൗണ്ടിലേക്ക് ലയിപ്പിക്കാൻ താൽപ്പര്യമുണ്ടോ?';
  }

  @override
  String get guest_modal_btn_merge => 'ഡാറ്റ ലയിപ്പിക്കുക';

  @override
  String get guest_modal_account_exists_title => 'അക്കൗണ്ട് ഇതിനകം നിലവിലുണ്ട്';

  @override
  String guest_modal_account_exists_msg(String email) {
    return '$email-നായി ഇതിനകം ഒരു അക്കൗണ്ട് രജിസ്റ്റർ ചെയ്തിട്ടുണ്ട്. സൈൻ ഇന്നിലേക്ക് മാറി ഗസ്റ്റ് ഡാറ്റ ലയിപ്പിക്കാൻ താൽപ്പര്യമുണ്ടോ?';
  }

  @override
  String get guest_modal_btn_signin_merge => 'സൈൻ ഇൻ ചെയ്ത് ലയിപ്പിക്കുക';

  @override
  String get guest_modal_header_save => 'നിങ്ങളുടെ അക്കൗണ്ട് സംരക്ഷിക്കുക';

  @override
  String get guest_modal_sub_preserve =>
      'നിങ്ങളുടെ എല്ലാ ഇടപാടുകളും ശാശ്വതമായി സൂക്ഷിക്കുക';

  @override
  String get guest_modal_sub_merge =>
      'നിങ്ങളുടെ ഗസ്റ്റ് ഡാറ്റ നിലവിലുള്ള അക്കൗണ്ടിലേക്ക് ലയിപ്പിക്കുക';

  @override
  String get guest_modal_google_save => 'Google ഉപയോഗിച്ച് സംരക്ഷിക്കുക';

  @override
  String get guest_modal_google_signin =>
      'Google ഉപയോഗിച്ച് സൈൻ ഇൻ ചെയ്ത് ലയിപ്പിക്കുക';

  @override
  String get guest_modal_divider_save => 'അല്ലെങ്കിൽ ഇമെയിൽ വഴി സംരക്ഷിക്കുക';

  @override
  String get guest_modal_divider_signin =>
      'അല്ലെങ്കിൽ ഇമെയിൽ വഴി സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get guest_modal_btn_save_account => 'അക്കൗണ്ട് സംരക്ഷിക്കുക';

  @override
  String get guest_modal_btn_signin_merge_data =>
      'സൈൻ ഇൻ ചെയ്ത് ഡാറ്റ ലയിപ്പിക്കുക';

  @override
  String get guest_modal_loading_saving => 'അക്കൗണ്ട് സംരക്ഷിക്കുന്നു...';

  @override
  String get guest_modal_loading_merging => 'ഡാറ്റ ലയിപ്പിക്കുന്നു...';

  @override
  String get guest_modal_hint_password_create =>
      'ഒരു പാസ്‌വേഡ് സൃഷ്‌ടിക്കുക (കുറഞ്ഞത് 6 അക്ഷരങ്ങൾ)';

  @override
  String get guest_modal_hint_password_enter =>
      'നിങ്ങളുടെ അക്കൗണ്ട് പാസ്‌വേഡ് നൽകുക';

  @override
  String get profile_action_loading => 'ദയവായി കാത്തിരിക്കൂ...';

  @override
  String get profile_action_loading_moment =>
      'ദയവായി ഒരു നിമിഷം കാത്തിരിക്കൂ...';

  @override
  String get profile_member_recent => 'അടുത്തിടെ';

  @override
  String get profile_section_appearance => 'രൂപഭാവം';

  @override
  String get profile_section_help => 'സഹായവും പിന്തുണയും';

  @override
  String get profile_rate_playstore => 'Play Store-ൽ ഞങ്ങളെ റേറ്റുചെയ്യുക';

  @override
  String get profile_rate_playstore_sub =>
      'നിങ്ങൾക്ക് Buddy ഇഷ്ടമാണെങ്കിൽ, ദയവായി ഒരു അവലോകനം നൽകുക';

  @override
  String get profile_report_bug => 'ഒരു ബഗ് റിപ്പോർട്ട് ചെയ്യുക';

  @override
  String get profile_request_feature => 'ഒരു ഫീച്ചർ അഭ്യർത്ഥിക്കുക';

  @override
  String get profile_buy_chai => 'എനിക്ക് ചായ വാങ്ങി തരൂ';

  @override
  String get profile_privacy_policy => 'സ്വകാര്യതാ നയം';

  @override
  String get profile_terms => 'സേവന നിബന്ധനകൾ';

  @override
  String get profile_section_account => 'അക്കൗണ്ട്';

  @override
  String get profile_signin_save => 'സൈൻ ഇൻ ചെയ്യുക / അക്കൗണ്ട് സംരക്ഷിക്കുക';

  @override
  String get profile_signin_save_sub =>
      'നിങ്ങളുടെ എല്ലാ ഗസ്റ്റ് ഡാറ്റയും ശാശ്വതമായി സൂക്ഷിക്കുക';

  @override
  String get profile_logout => 'ലോഗ് ഔട്ട്';

  @override
  String get profile_delete_account => 'അക്കൗണ്ട് ഇല്ലാതാക്കുക';

  @override
  String get profile_delete_account_sub =>
      'നിങ്ങളുടെ ഡാറ്റ ശാശ്വതമായി നീക്കംചെയ്യുന്നു';

  @override
  String get profile_guest_banner_title =>
      'നിങ്ങളുടെ ഗസ്റ്റ് ഡാറ്റ സംരക്ഷിക്കുക';

  @override
  String get profile_guest_banner_sub =>
      'ശാശ്വതമായി സമന്വയിപ്പിക്കാൻ സൈൻ ഇൻ ചെയ്യുക അല്ലെങ്കിൽ അക്കൗണ്ട് സൃഷ്‌ടിക്കുക.';

  @override
  String get profile_guest_user => 'ഗസ്റ്റ് ഉപയോക്താവ്';

  @override
  String get profile_add_name => 'നിങ്ങളുടെ പേര് ചേർക്കുക';

  @override
  String get profile_guest_signin_badge => 'സൈൻ ഇൻ';

  @override
  String get profile_guest_tap_save =>
      'സൈൻ ഇൻ ചെയ്യാനും ഇടപാടുകൾ സംരക്ഷിക്കാനും ടാപ്പ് ചെയ്യുക';

  @override
  String profile_member_since(String date) {
    return '$date മുതൽ അംഗം';
  }

  @override
  String get profile_balance_this_month => 'ഈ മാസത്തെ ബാലൻസ്';

  @override
  String get profile_income_chip => 'വരുമാനം';

  @override
  String get profile_expenses_chip => 'ചെലവുകൾ';

  @override
  String get profile_stat_top_category => 'പ്രധാന വിഭാഗം';

  @override
  String get profile_stat_saved => 'സംരക്ഷിച്ചത്';

  @override
  String get profile_stat_transactions => 'ഇടപാടുകൾ';

  @override
  String get profile_theme_system => 'സിസ്റ്റം';

  @override
  String get profile_theme_light => 'ലൈറ്റ്';

  @override
  String get profile_theme_dark => 'ഡാർക്ക്';

  @override
  String get profile_name_updated => 'പേര് അപ്‌ഡേറ്റ് ചെയ്‌തു';

  @override
  String get profile_edit_name_title => 'പേര് എഡിറ്റ് ചെയ്യുക';

  @override
  String get profile_edit_name_sub =>
      'നിങ്ങളുടെ പ്രൊഫൈലിലും റിപ്പോർട്ടുകളിലും പ്രദർശിപ്പിക്കാൻ ആഗ്രഹിക്കുന്ന പേര് നൽകുക.';

  @override
  String get profile_edit_name_hint => 'നിങ്ങളുടെ പേര്';

  @override
  String get profile_btn_cancel => 'റദ്ദാക്കുക';

  @override
  String get profile_btn_save => 'സംരക്ഷിക്കുക';

  @override
  String get profile_logout_guest_title => 'ഗസ്റ്റായി ലോഗ് ഔട്ട് ചെയ്യണോ?';

  @override
  String get profile_logout_guest_msg =>
      'നിങ്ങളുടെ എല്ലാ ഇടപാടുകളും വിഭാഗങ്ങളും കടങ്ങളും ശാശ്വതമായി ഇല്ലാതാക്കപ്പെടും.\n\nഎല്ലാ ഡാറ്റയും സുരക്ഷിതമായി സൂക്ഷിക്കാൻ ആദ്യം നിങ്ങളുടെ അക്കൗണ്ട് സംരക്ഷിക്കുക!';

  @override
  String get profile_logout_guest_btn_delete =>
      'ലോഗ് ഔട്ട് ചെയ്ത് ഇല്ലാതാക്കുക';

  @override
  String get profile_logout_guest_btn_save => 'ആദ്യം അക്കൗണ്ട് സംരക്ഷിക്കുക';

  @override
  String get profile_logout_title => 'ലോഗ് ഔട്ട് ചെയ്യണോ?';

  @override
  String get profile_logout_msg =>
      'നിങ്ങളുടെ ഡാറ്റ ആക്‌സസ് ചെയ്യുന്നതിന് നിങ്ങൾ വീണ്ടും സൈൻ ഇൻ ചെയ്യേണ്ടതുണ്ട്.';

  @override
  String get profile_action_clearing_guest => 'ഗസ്റ്റ് ഡാറ്റ മായ്ക്കുന്നു...';

  @override
  String get profile_action_logging_out => 'ലോഗ് ഔട്ട് ചെയ്യുന്നു...';

  @override
  String get profile_delete_title => 'അക്കൗണ്ട് ഇല്ലാതാക്കണോ?';

  @override
  String get profile_delete_msg =>
      'ഇത് നിങ്ങളുടെ അക്കൗണ്ടും എല്ലാ ഡാറ്റയും ശാശ്വതമായി ഇല്ലാതാക്കുന്നു. ഇത് പഴയപടിയാക്കാൻ കഴിയില്ല.';

  @override
  String get profile_delete_btn_confirm => 'ഇല്ലാതാക്കുക';

  @override
  String get profile_delete_cannot_undo =>
      'ഈ പ്രവർത്തനം പഴയപടിയാക്കാൻ കഴിയില്ല.';

  @override
  String get profile_action_deleting_account => 'അക്കൗണ്ട് ഇല്ലാതാക്കുന്നു...';

  @override
  String get profile_delete_success => 'അക്കൗണ്ട് വിജയകരമായി ഇല്ലാതാക്കി';

  @override
  String get profile_verify_title => 'സ്ഥിരീകരണം ആവശ്യമാണ്';

  @override
  String get profile_verify_msg =>
      'നിങ്ങളുടെ അക്കൗണ്ട് ഇല്ലാതാക്കാൻ Google ഐഡന്റിറ്റി സ്ഥിരീകരണം ആവശ്യപ്പെടുന്നു. Google വഴി ഇപ്പോൾ സ്ഥിരീകരിക്കാൻ താൽപ്പര്യമുണ്ടോ?';

  @override
  String get profile_verify_btn_confirm => 'സ്ഥിരീകരിച്ച് ഇല്ലാതാക്കുക';

  @override
  String get profile_verify_cancelled => 'അക്കൗണ്ട് ഇല്ലാതാക്കൽ റദ്ദാക്കി.';

  @override
  String get profile_action_verifying_google =>
      'ഐഡന്റിറ്റി സ്ഥിരീകരിക്കുന്നു...';

  @override
  String get profile_verify_google_cancelled =>
      'Google സ്ഥിരീകരണം റദ്ദാക്കി. അക്കൗണ്ട് ഇല്ലാതാക്കിയില്ല.';

  @override
  String get profile_action_verifying_pwd => 'പാസ്‌വേഡ് സ്ഥിരീകരിക്കുന്നു...';

  @override
  String get profile_verify_pwd_incorrect =>
      'തെറ്റായ പാസ്‌വേഡ്. അക്കൗണ്ട് ഇല്ലാതാക്കിയില്ല.';

  @override
  String get profile_final_confirm_title => 'അന്തിമ സ്ഥിരീകരണം';

  @override
  String get profile_final_confirm_prefix =>
      'നിങ്ങളുടെ അക്കൗണ്ടും എല്ലാ ഡാറ്റയും ശാശ്വതമായി മായ്ക്കുന്നതിന് ദയവായി താഴെ ';

  @override
  String get profile_final_confirm_keyword => 'DELETE';

  @override
  String get profile_final_confirm_suffix => ' എന്ന് ടൈപ്പ് ചെയ്യുക.';

  @override
  String get profile_final_confirm_btn => 'എല്ലാം ഇല്ലാതാക്കുക';

  @override
  String get profile_pwd_confirm_title => 'പാസ്‌വേഡ് സ്ഥിരീകരിക്കുക';

  @override
  String get profile_pwd_confirm_msg =>
      'സ്ഥിരമായി ഇല്ലാതാക്കുന്നതിന് ദയവായി നിങ്ങളുടെ അക്കൗണ്ട് പാസ്‌വേഡ് നൽകുക.';

  @override
  String get profile_pwd_confirm_hint => 'നിങ്ങളുടെ പാസ്‌വേഡ്';

  @override
  String get profile_pwd_confirm_btn => 'അക്കൗണ്ട് ഇല്ലാതാക്കുക';

  @override
  String profile_snack_error(String error) {
    return 'പിശക്: $error';
  }

  @override
  String get feedback_err_play_store => 'Google Play Store തുറക്കാനായില്ല';

  @override
  String feedback_info_email_copied(String email) {
    return 'മെയിൽ ആപ്പ് കണ്ടെത്തിയില്ല. ഡെവലപ്പർ ഇമെയിൽ ($email) ക്ലിപ്പ്ബോർഡിലേക്ക് പകർത്തി!';
  }

  @override
  String support_snack_copied(String url) {
    return 'പിന്തുണ ലിങ്ക് ക്ലിപ്പ്ബോർഡിലേക്ക് പകർത്തി: $url';
  }

  @override
  String get support_prompt_title => 'ബഡ്ഡി ഇഷ്ടപ്പെടുന്നുണ്ടോ? ☕';

  @override
  String get support_prompt_msg =>
      'നിങ്ങൾ ഒരു മാസത്തിലേറെയായി ബഡ്ഡി ഉപയോഗിച്ച് നിങ്ങളുടെ ചെലവുകൾ ട്രാക്ക് ചെയ്യുന്നു! 💛\n\nബഡ്ഡി പൂർണ്ണമായും സൗജന്യവും പരസ്യരഹിതവുമാണ്. ഇത് നിങ്ങളുടെ സാമ്പത്തിക ജീവിതം എളുപ്പമാക്കിയെങ്കിൽ, ആപ്പ് വളർത്താൻ ഡെവലപ്പർക്ക് ഒരു ചായ വാങ്ങി നൽകുന്നത് പരിഗണിക്കുക!';

  @override
  String get support_prompt_btn_chai => 'എനിക്ക് ഒരു ചായ വാങ്ങി തരൂ ☕';

  @override
  String get support_prompt_btn_rate =>
      'ആപ്പ് റേറ്റ് ചെയ്യുക / ഫീഡ്‌ബാക്ക് അയക്കുക';

  @override
  String get support_prompt_btn_later => 'ഒരുപക്ഷേ പിന്നീട്';

  @override
  String legal_err_cannot_open(String label) {
    return '$label തുറക്കാനായില്ല';
  }

  @override
  String legal_err_opening(String label, String error) {
    return '$label തുറക്കുന്നതിൽ പിശക്: $error';
  }

  @override
  String get nav_home => 'ഹോം';

  @override
  String get nav_stats => 'സ്ഥിതിവിവരങ്ങൾ';

  @override
  String get nav_debts => 'കടങ്ങൾ';

  @override
  String get nav_profile => 'പ്രൊഫൈൽ';

  @override
  String csv_import_err_prefix(String error) {
    return 'ഇറക്കുമതി പിശക്: $error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return 'ഇറക്കുമതി പരാജയപ്പെട്ടു: $message';
  }

  @override
  String get csv_import_btn_keep_saved => 'സംരക്ഷിച്ചത് സൂക്ഷിക്കുക';

  @override
  String get csv_import_btn_undo_now => 'ഇപ്പോൾ പഴയപടിയാക്കുക';

  @override
  String csv_import_undo_failed(String error) {
    return 'പഴയപടിയാക്കൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get csv_import_no_categories_type =>
      'ഈ തരത്തിൽ വിഭാഗങ്ങളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get settings_btn_enable => 'പ്രവർത്തനക്ഷമമാക്കുക';

  @override
  String get notif_action_yes => '✅ അതെ, ചേർക്കുക';

  @override
  String get notif_action_no => '❌ അല്ല, അവഗണിക്കുക';

  @override
  String notif_duplicate_big_text(int count) {
    return 'കഴിഞ്ഞ 24 മണിക്കൂറിനുള്ളിൽ സമാനമായ $count ഇടപാടുകൾ കണ്ടെത്തി.\n\nഈ ഇടപാട് ചേർക്കാൻ \"അതെ\" അല്ലെങ്കിൽ അവഗണിക്കാൻ \"അല്ല\" എന്നത് ടാപ്പ് ചെയ്യുക.';
  }

  @override
  String get notif_duplicate_big_title => '⚠️ സാധ്യമായ തനിപ്പകർപ്പ്';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ തനിപ്പകർപ്പ് ഇടപാടാണോ?';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) - സമാനമായ $count എണ്ണം കണ്ടെത്തി';
  }

  @override
  String get notif_added_big_text =>
      'നിങ്ങളുടെ ഇടപാട് ചെലവ് ട്രാക്കറിലേക്ക് സ്വയമേവ ചേർത്തു.';

  @override
  String get notif_added_title => '✅ ഇടപാട് ചേർത്തു';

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
    return '📅 വരാനിരിക്കുന്നത്: $person $amount നൽകാനുണ്ട്';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 വരാനിരിക്കുന്നത്: നിങ്ങൾ $person-ന് $amount നൽകാനുണ്ട്';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return '$person 2 ദിവസത്തിനുള്ളിൽ $amount തിരിച്ചടക്കാൻ നിശ്ചയിച്ചിട്ടുണ്ട്. നിങ്ങൾക്ക് ഒരു ഓർമ്മപ്പെടുത്തൽ അയക്കാം!';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return '$person-നുള്ള നിങ്ങളുടെ $amount തിരിച്ചടവ് 2 ദിവസത്തിനുള്ളിൽ നൽകേണ്ടതാണ്. മുൻകൂട്ടി ആസൂത്രണം ചെയ്യുക!';
  }

  @override
  String get notif_debt_advance_summary => '2 ദിവസത്തിനുള്ളിൽ നൽകണം';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 ഇന്ന് തിരിച്ചടവ് നൽകേണ്ട ദിവസം: $person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 ഇന്ന് തിരിച്ചടവ് നൽകേണ്ട ദിവസം: $person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return '$person ഇന്ന് $amount തിരിച്ചടക്കാൻ നിശ്ചയിച്ചിട്ടുണ്ട്. വിശദാംശങ്ങൾ പരിശോധിക്കാൻ ടാപ്പ് ചെയ്യുക!';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return 'ഇന്ന് $person-ന് $amount തിരിച്ചടയ്ക്കാനുള്ള നിങ്ങളുടെ നിശ്ചിത തീയതിയാണ്.';
  }

  @override
  String get notif_debt_due_summary_lend =>
      'കടം വാങ്ങിയയാളുടെ തിരിച്ചടവ് തീയതി';

  @override
  String get notif_debt_due_summary_borrow =>
      'കടം കൊടുത്തയാളുടെ തിരിച്ചടവ് തീയതി';

  @override
  String csv_export_err_prefix(String error) {
    return 'എക്സ്പോർട്ട് പിശക്: $error';
  }

  @override
  String get settings_snack_enable_buddy =>
      'അറിയിപ്പ് ആക്‌സസ്സ് ക്രമീകരണങ്ങളിൽ \"Buddy\" പ്രവർത്തനക്ഷമമാക്കുക, തുടർന്ന് തിരികെ വരിക';

  @override
  String get pdf_receipt_income => 'വരവ് രസീത്';

  @override
  String get pdf_receipt_expense => 'ചെലവ് രസീത്';

  @override
  String pdf_receipt_number(String shortId) {
    return 'രസീത് #$shortId';
  }

  @override
  String get pdf_receipt_total_income => 'ലഭിച്ച ആകെ വരവ്';

  @override
  String get pdf_receipt_total_expense => 'നൽകിയ ആകെ തുക';

  @override
  String get pdf_receipt_verified => '[OK] ബഡിയിൽ സ്ഥിരീകരിച്ച് രേഖപ്പെടുത്തി';

  @override
  String get pdf_receipt_specs => 'ഇടപാട് വിവരങ്ങൾ';

  @override
  String get pdf_col_category => 'വിഭാഗം';

  @override
  String get pdf_col_type => 'ഇടപാട് തരം';

  @override
  String get pdf_col_date => 'രേഖപ്പെടുത്തിയ തീയതി';

  @override
  String get pdf_col_time => 'രേഖപ്പെടുത്തിയ സമയം';

  @override
  String get pdf_col_entry_method => 'രേഖപ്പെടുത്തിയ രീതി';

  @override
  String get pdf_col_reference => 'ആന്തരിക റഫറൻസ്';

  @override
  String get pdf_notes_remarks => 'കുറിപ്പുകളും പരാമർശങ്ങളും';

  @override
  String get pdf_kpi_total_income => 'ആകെ വരവ്';

  @override
  String get pdf_kpi_total_expense => 'ആകെ ചെലവ്';

  @override
  String get pdf_kpi_net_balance => 'അറ്റ നീക്കിയിരിപ്പ്';

  @override
  String get pdf_kpi_savings_rate => 'സമ്പാദ്യ നിരക്ക്';

  @override
  String pdf_itemized_log(int count) {
    return 'ഇടപാടുകളുടെ വിശദമായ ലോഗ് ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return 'പേജ് $page / $total';
  }

  @override
  String get lang_picker_footer_note =>
      'ചില വിവർത്തനങ്ങൾ മെഷീൻ സഹായത്തോടെ തയ്യാറാക്കിയതാണ്.';

  @override
  String get nav_home_short => 'ഹോം';

  @override
  String get nav_stats_short => 'വിവരങ്ങൾ';

  @override
  String get nav_debts_short => 'കടങ്ങൾ';

  @override
  String get nav_profile_short => 'പ്രൊഫൈൽ';

  @override
  String get home_tab_balance_short => 'ബാക്കി';

  @override
  String get home_tab_income_short => 'വരവ്';

  @override
  String get home_tab_expense_short => 'ചെലവ്';

  @override
  String get type_income_short => 'വരവ്';

  @override
  String get type_expense_short => 'ചെലവ്';

  @override
  String get debt_tab_to_receive_short => 'കിട്ടാനുള്ളത്';

  @override
  String get debt_tab_to_pay_short => 'നൽകാനുള്ളത്';

  @override
  String get debt_tab_lent_short => 'നൽകിയത്';

  @override
  String get debt_tab_borrowed_short => 'വാങ്ങിയത്';

  @override
  String get debt_status_all_short => 'എല്ലാം';

  @override
  String get debt_status_pending_short => 'ബാക്കി';

  @override
  String get debt_status_settled_short => 'തീർത്തു';

  @override
  String get debt_urgency_flexible_short => 'ലളിതം';

  @override
  String get debt_urgency_normal_short => 'സാധാരണ';

  @override
  String get debt_urgency_strict_short => 'കർക്കശം';

  @override
  String get common_save_short => 'സേവ്';

  @override
  String get common_cancel_short => 'വേണ്ട';

  @override
  String get common_done_short => 'കഴിഞ്ഞു';

  @override
  String get txn_save_expense_short => 'ചെലവ് സേവ് ചെയ്യുക';

  @override
  String get txn_save_income_short => 'വരവ് സേവ് ചെയ്യുക';

  @override
  String get cat_save_button_short => 'സേവ് ചെയ്യുക';

  @override
  String get debt_btn_save_lent_short => 'നൽകിയത് സേവ്';

  @override
  String get debt_btn_save_borrow_short => 'വാങ്ങിയത് സേവ്';

  @override
  String get debt_btn_record_settlement_short => 'തീർപ്പാക്കൽ സേവ്';

  @override
  String get guest_modal_google_save_short => 'Google വഴി സേവ്';

  @override
  String get guest_modal_btn_save_account_short => 'അക്കൗണ്ട് സേവ്';

  @override
  String get filtered_toggle_today_short => 'ഇന്ന്';

  @override
  String get filtered_toggle_this_month_short => 'ഈ മാസം';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return '$total വരികൾ വായിച്ചു: $ready തയ്യാർ, $duplicates ഡ്യൂപ്ലിക്കേറ്റുകൾ, $errors പിശകുകൾ, $skipped ഒഴിവാക്കി';
  }

  @override
  String get csv_import_reconciliation_tap_hint =>
      'ഒഴിവാക്കിയ വരികളും കാരണങ്ങളും കാണാൻ ടാപ്പ് ചെയ്യുക';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return 'ഒഴിവാക്കിയ വരികൾ ($count)';
  }

  @override
  String get csv_import_skipped_blank => 'ശൂന്യമായ വരി';

  @override
  String get csv_import_skipped_summary => 'സംഗ്രഹം അല്ലെങ്കിൽ ആകെ വരി';

  @override
  String get csv_import_skipped_header => 'ആവർത്തിച്ച ഹെഡർ വരി';

  @override
  String get csv_import_skipped_preamble => 'സ്റ്റേറ്റ്‌മെന്റ് തലക്കെട്ട് വരി';

  @override
  String get csv_import_skipped_transfer => 'ട്രാൻസ്ഫർ (സ്വതവേ ഒഴിവാക്കിയത്)';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count വരികൾക്ക് വിഭാഗം ഇല്ലാതിരുന്നതിനാൽ Other ആയി ഇറക്കുമതി ചെയ്യും',
      one: '1 വരിക്ക് വിഭാഗം ഇല്ലാതിരുന്നതിനാൽ Other ആയി ഇറക്കുമതി ചെയ്യും',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button => 'നിരസിച്ച വരികൾ സംരക്ഷിക്കുക';

  @override
  String get csv_import_save_rejected_button_short => 'നിരസിച്ചവ സംരക്ഷിക്കുക';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return '$count നിരസിച്ച വരികൾ Downloads-ൽ $fileName ആയി സംരക്ഷിച്ചു';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return 'ഈ $count വരികളെ ചെലവായി പരിഗണിക്കുക';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return '$count ചെലവായി';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return 'ഈ $count വരികളെ വരുമാനമായി പരിഗണിക്കുക';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return '$count വരുമാനമായി';
  }

  @override
  String get csv_import_no_transactions_found =>
      'ഈ ഫയലിൽ ഇടപാടുകളൊന്നും കണ്ടെത്തിയില്ല.';

  @override
  String get csv_import_unclosed_quote_banner =>
      'അടയ്ക്കാത്ത ക്വോട്ട് കണ്ടെത്തി. ഇറക്കുമതി ചെയ്യുന്നതിന് മുമ്പ് പിശക് പട്ടിക പരിശോധിക്കുക.';

  @override
  String get csv_import_intro_title => 'ഇടപാടുകൾ ഇമ്പോർട്ട് ചെയ്യുക';

  @override
  String get csv_import_intro_body =>
      'ഏത് ബാങ്ക്/ആപ്പ് CSV ഫയലിലും Buddy എക്സ്പോർട്ടിലും പ്രവർത്തിക്കുന്നു. Excel ഫയലുകൾ ആദ്യം Save As > CSV ആക്കുക.';

  @override
  String get csv_import_choose_file_btn => 'ഫയൽ തിരഞ്ഞെടുക്കുക';

  @override
  String get csv_import_download_sample_btn => 'സാമ്പിൾ ഫയൽ ഡൗൺലോഡ്';

  @override
  String csv_import_sample_saved(String fileName) {
    return 'സാമ്പിൾ ഫയൽ $fileName ആയി സേവ് ചെയ്തു';
  }

  @override
  String get csv_import_reading_file => 'ഫയൽ വായിക്കുന്നു…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഇടപാടുകൾ കണ്ടെത്തി',
      one: '1 ഇടപാട് കണ്ടെത്തി',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => 'തയ്യാർ';

  @override
  String get csv_import_status_attention => 'ശ്രദ്ധ വേണം';

  @override
  String get csv_import_status_attention_short => 'ശ്രദ്ധ';

  @override
  String get csv_import_status_skipped => 'ഒഴിവാക്കി';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return 'കണ്ടെത്തിയത്: $delimiter, $dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => 'കോമ വേർതിരിച്ചത്';

  @override
  String get csv_import_delimiter_word_semicolon => 'സെമികോളൻ വേർതിരിച്ചത്';

  @override
  String get csv_import_delimiter_word_tab => 'ടാബ് വേർതിരിച്ചത്';

  @override
  String get csv_import_delimiter_word_pipe => 'പൈപ്പ് വേർതിരിച്ചത്';

  @override
  String get csv_import_date_word_dmy => 'ദിവസം/മാസം/വർഷം';

  @override
  String get csv_import_date_word_mdy => 'മാസം/ദിവസം/വർഷം';

  @override
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  ) {
    return '$sample എന്നത് $currentDate ആയി വായിക്കുന്നു. $alternateDate ആക്കണോ?';
  }

  @override
  String get csv_import_switch_btn => 'മാറ്റുക';

  @override
  String get csv_import_keep_btn => 'അങ്ങനെ തുടരുക';

  @override
  String get csv_import_encoding_tie_question =>
      'ടെക്സ്റ്റ് എൻകോഡിംഗ് ഉറപ്പിക്കുക:';

  @override
  String get csv_import_match_title => 'നിരകൾ യോജിപ്പിക്കുക';

  @override
  String get csv_import_match_subtitle =>
      'ഫയലിലെ ഓരോ നിരയിലും എന്താണെന്ന് Buddy-ക്ക് പറഞ്ഞുതരിക.';

  @override
  String get csv_import_match_continue => 'സംഗ്രഹത്തിലേക്ക് തുടരുക';

  @override
  String csv_import_sample_values_label(String examples) {
    return 'സാമ്പിളുകൾ: $examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return 'ഇതാണ് $role';
  }

  @override
  String get csv_import_preview_top_title => 'ഇടപാടുകളുടെ പ്രിവ്യൂ';

  @override
  String get csv_import_see_all => 'എല്ലാം കാണുക';

  @override
  String get csv_import_filter_all => 'എല്ലാം';

  @override
  String get csv_import_zero_disabled_reason =>
      'ഇമ്പോർട്ട് ചെയ്യാൻ ഇടപാടുകളില്ല';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പുതിയ വിഭാഗങ്ങൾ സൃഷ്ടിക്കും',
      one: '1 പുതിയ വിഭാഗം സൃഷ്ടിക്കും',
      zero: 'എല്ലാ വിഭാഗങ്ങളും യോജിച്ചു',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other =>
      'യോജിക്കാത്തവ എല്ലാം \'Other\'-ലാക്കുക';

  @override
  String get csv_import_put_all_other_short => 'എല്ലാം Other';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count എണ്ണം ഇതിനകം Buddy-യിൽ ഉണ്ട് (ഒഴിവാക്കി)',
      one: '1 എണ്ണം ഇതിനകം Buddy-യിൽ ഉണ്ട് (ഒഴിവാക്കി)',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => 'ഇടപാടുകൾ കാണുക';

  @override
  String get csv_import_overflow_not_right => 'വായന ശരിയല്ലേ?';

  @override
  String get csv_import_advanced_title => 'വിപുലമായ ഓപ്ഷനുകൾ';

  @override
  String get csv_import_fix_everything => 'കഴിയുന്നതെല്ലാം ശരിയാക്കുക';

  @override
  String get csv_import_fix_everything_short => 'എല്ലാം ശരിയാക്കൂ';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: '$fixed പ്രശ്നങ്ങൾ ശരിയാക്കി',
      one: '1 പ്രശ്നം ശരിയാക്കി',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count വരികളുടെ തരം വ്യക്തമല്ല',
      one: '1 വരിയുടെ തരം വ്യക്തമല്ല',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc =>
      'ഇവ ചെലവോ വരുമാനമോ ആക്കണോ ഒഴിവാക്കണോ എന്ന് തിരഞ്ഞെടുക്കുക.';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count വരുമാന വരികളിൽ നെഗറ്റീവ് തുകയുണ്ട്',
      one: '1 വരുമാന വരിയിൽ നെഗറ്റീവ് തുകയുണ്ട്',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc =>
      'നെഗറ്റീവ് വരുമാനം സാധാരണയായി ചെലവാണ്.';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count വരികളിൽ തീയതി തെറ്റാണ്',
      one: '1 വരിയിൽ തീയതി തെറ്റാണ്',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc =>
      'ഒരു തീയതി തിരഞ്ഞെടുക്കുകയോ മുമ്പത്തെ വരിയുടെ തീയതി ഉപയോഗിക്കുകയോ ഒഴിവാക്കുകയോ ചെയ്യുക.';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count വരികളിൽ തുക തെറ്റാണ് അല്ലെങ്കിൽ 0 ആണ്',
      one: '1 വരിയിൽ തുക തെറ്റാണ് അല്ലെങ്കിൽ 0 ആണ്',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc =>
      'തുക സ്വയം ഊഹിക്കാനാവില്ല. തിരുത്താൻ വരി ടാപ്പ് ചെയ്യുക അല്ലെങ്കിൽ ഒഴിവാക്കുക.';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count വരികളിൽ അധിക നിരകളുണ്ട്',
      one: '1 വരിയിൽ അധിക നിരകളുണ്ട്',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc =>
      'കുറിപ്പുകളിലെ കോമകൾ കാരണമാകാം അധിക നിരകൾ വരുന്നത്.';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count വരികളിൽ അടയ്ക്കാത്ത ഉദ്ധരണി ചിഹ്നമുണ്ട്',
      one: '1 വരിയിൽ അടയ്ക്കാത്ത ഉദ്ധരണി ചിഹ്നമുണ്ട്',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc =>
      'അടയ്ക്കാത്ത ഉദ്ധരണി ചിഹ്നം തുടർന്നുള്ള വരികളെയും വിഴുങ്ങാം.';

  @override
  String get csv_import_action_expense => 'ചെലവ്';

  @override
  String get csv_import_action_income => 'വരുമാനം';

  @override
  String get csv_import_action_skip_these => 'ഇവ ഒഴിവാക്കുക';

  @override
  String get csv_import_action_treat_expense => 'ചെലവായി കണക്കാക്കുക';

  @override
  String get csv_import_action_pick_date => 'എല്ലാറ്റിനും തീയതി തിരഞ്ഞെടുക്കുക';

  @override
  String get csv_import_action_prev_date =>
      'മുമ്പത്തെ ശരിയായ തീയതി ഉപയോഗിക്കുക';

  @override
  String get csv_import_action_merge_note => 'അധിക വിവരങ്ങൾ കുറിപ്പിൽ ചേർക്കുക';

  @override
  String get csv_import_action_skip_damaged => 'തകരാറുള്ള ഭാഗം ഒഴിവാക്കുക';

  @override
  String get csv_import_action_cancel_file => 'റദ്ദാക്കി ഫയൽ ശരിയാക്കുക';

  @override
  String get csv_import_action_keep_skipped => 'ഒഴിവാക്കി നിർത്തുക';

  @override
  String get csv_import_action_as_expense => 'ചെലവായി ഇമ്പോർട്ട്';

  @override
  String get csv_import_action_as_income => 'വരുമാനമായി ഇമ്പോർട്ട്';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ചെറിയ ക്രമീകരണങ്ങൾ',
      one: '1 ചെറിയ ക്രമീകരണം',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഇടപാടല്ലാത്ത വരികൾ ഒഴിവാക്കി',
      one: '1 ഇടപാടല്ലാത്ത വരി ഒഴിവാക്കി',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => 'വരി തിരുത്തുക';

  @override
  String get csv_import_edit_save_include => 'സേവ് ചെയ്ത് ഉൾപ്പെടുത്തുക';

  @override
  String get csv_import_edit_amount_error => '0-നേക്കാൾ വലിയ തുക നൽകുക';

  @override
  String get csv_import_sample_rows_hint =>
      'തിരുത്താൻ ഏതെങ്കിലും വരിയിൽ ടാപ്പ് ചെയ്യുക';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'അവസാന ഇമ്പോർട്ട്: $count ഇടപാടുകൾ ($date)',
      one: 'അവസാന ഇമ്പോർട്ട്: 1 ഇടപാട് ($date)',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count മാറ്റങ്ങൾ സിങ്ക് ചെയ്യാനുണ്ട്',
      one: '1 മാറ്റം സിങ്ക് ചെയ്യാനുണ്ട്',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count സിങ്ക്';
  }

  @override
  String get auth_pending_sync_title => 'സിങ്ക് ചെയ്യാത്ത മാറ്റങ്ങൾ';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count മാറ്റങ്ങൾ ഇതുവരെ സിങ്ക് ചെയ്തിട്ടില്ല. സൈൻ ഔട്ട് ചെയ്താൽ അവ നഷ്ടപ്പെടാം.',
      one:
          '1 മാറ്റം ഇതുവരെ സിങ്ക് ചെയ്തിട്ടില്ല. സൈൻ ഔട്ട് ചെയ്താൽ അത് നഷ്ടപ്പെടാം.',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => 'കാത്തിരിക്കുക';

  @override
  String get auth_pending_sync_sign_out_anyway => 'എങ്കിലും സൈൻ ഔട്ട് ചെയ്യുക';

  @override
  String get auth_pending_sync_delete_anyway => 'എങ്കിലും തുടരുക';

  @override
  String get draft_restored_hint => 'ഡ്രാഫ്റ്റ് പുനഃസ്ഥാപിച്ചു';

  @override
  String get draft_discard_btn => 'ഉപേക്ഷിക്കുക';

  @override
  String import_interrupted_title(int saved, int total) {
    return 'ഇംപോർട്ട് തടസ്സപ്പെട്ടു: $total-ൽ $saved സേവ് ചെയ്തു';
  }

  @override
  String get import_interrupted_continue => 'തുടരുക';

  @override
  String get import_interrupted_undo => 'പഴയപടിയാക്കുക';

  @override
  String get import_interrupted_keep => 'സേവ് ചെയ്തവ സൂക്ഷിക്കുക';

  @override
  String get import_limit_disabled_msg =>
      'CSV ഇംപോർട്ട് താൽക്കാലികമായി ലഭ്യമല്ല. ദയവായി പിന്നീട് വീണ്ടും ശ്രമിക്കുക.';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return 'മറ്റൊരു ഇംപോർട്ട് തുടങ്ങുന്നതിന് മുമ്പ് $seconds സെക്കൻഡ് കാത്തിരിക്കുക.';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return 'ഇന്നത്തെ ഇംപോർട്ട് പരിധി ($used/$limit വരികൾ) എത്തി. ഇവ നാളത്തേക്കായി പെൻഡിംഗ് ആയി സേവ് ചെയ്യണോ?';
  }

  @override
  String get import_limit_over_cap_title => 'വലിയ ഇംപോർട്ട് വിഭജിക്കുക';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return 'ഇപ്പോൾ $total-ൽ $allowed വരികൾ മാത്രമേ ഇംപോർട്ട് ചെയ്യാനാകൂ (ഇന്ന് $used/$dailyCap ഉപയോഗിച്ചു). ഇപ്പോൾ $allowed ഇംപോർട്ട് ചെയ്ത് ബാക്കി $remaining പെൻഡിംഗ് ആക്കണോ?';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return 'ഇപ്പോൾ $count ഇംപോർട്ട് ചെയ്യുക';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return 'പെൻഡിംഗ് സേവ് ചെയ്യുക ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return 'ഇന്നത്തെ ഇംപോർട്ട് പരിധി: $limit-ൽ $remaining ബാക്കി';
  }

  @override
  String settings_pending_import_title(int count) {
    return 'പെൻഡിംഗ് CSV ഇംപോർട്ട് ($count)';
  }

  @override
  String get settings_pending_import_subtitle =>
      'ബാക്കി വരികൾ തുടരാനോ ഉപേക്ഷിക്കാനോ ടാപ്പ് ചെയ്യുക';

  @override
  String get settings_pending_import_resume => 'ഇംപോർട്ട് തുടരുക';

  @override
  String get settings_pending_import_discard => 'ഉപേക്ഷിക്കുക';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return 'വീണ്ടും എക്സ്പോർട്ട് ചെയ്യുന്നതിന് മുമ്പ് $seconds സെക്കൻഡ് കാത്തിരിക്കുക.';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return '$deleted എണ്ണം നീക്കം ചെയ്തു ($remaining എണ്ണം നീക്കാനായില്ല — വീണ്ടും ശ്രമിക്കാൻ Undo ടാപ്പ് ചെയ്യുക).';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return 'ക്ലൗഡ് പരിധി എത്തി. $saved സേവ് ചെയ്തു; ബാക്കി വരികൾ ലോക്കലായി സുരക്ഷിതമാണ്.';
  }

  @override
  String get windowed_loading_older_transactions =>
      'പഴയ ഇടപാടുകൾ ലോഡ് ചെയ്യുന്നു...';

  @override
  String get windowed_load_older_error =>
      'പഴയ ഇടപാടുകൾ ലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല.';

  @override
  String get windowed_retry_btn => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get windowed_search_older_btn => 'പഴയ ഇടപാടുകൾ തിരയുക';

  @override
  String get windowed_search_older_desc =>
      'സമീപകാല പരിധിക്ക് മുമ്പുള്ള ഇടപാടുകൾ ലോഡ് ചെയ്യുക.';

  @override
  String get windowed_full_export_warn_title =>
      'മുഴുവൻ ചരിത്രവും എക്സ്പോർട്ട് ചെയ്യണോ?';

  @override
  String get windowed_full_export_warn_body =>
      'സമീപകാല പരിധിക്ക് പുറത്തുള്ള പഴയ ഇടപാടുകൾ ഒരിക്കൽ ലോഡ് ചെയ്ത് ഈ ഉപകരണത്തിൽ ക്യാഷ് ചെയ്യും.';

  @override
  String get windowed_full_export_confirm_btn => 'എല്ലാം എക്സ്പോർട്ട് ചെയ്യുക';
}
