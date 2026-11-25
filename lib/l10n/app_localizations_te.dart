// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => 'సేవ్ చేయండి';

  @override
  String get common_cancel => 'రద్దు చేయండి';

  @override
  String get common_delete => 'తొలగించండి';

  @override
  String get common_edit => 'సవరించండి';

  @override
  String get common_done => 'పూర్తయింది';

  @override
  String get common_ok => 'సరే';

  @override
  String get common_close => 'మూసివేయండి';

  @override
  String get common_add => 'జోడించండి';

  @override
  String get common_back => 'వెనుకకు';

  @override
  String get common_loading => 'లోడ్ అవుతోంది…';

  @override
  String get common_error => 'ఏదో తప్పు జరిగింది. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get common_retry => 'మళ్లీ ప్రయత్నించండి';

  @override
  String get common_confirm => 'నిర్ధారించండి';

  @override
  String get lang_picker_title => 'భాషను ఎంచుకోండి';

  @override
  String get lang_picker_subtitle =>
      'మీరు సెట్టింగ్‌లలో దీన్ని ఎప్పుడైనా మార్చుకోవచ్చు.';

  @override
  String get lang_picker_continue => 'కొనసాగించండి';

  @override
  String get settings_language => 'భాష';

  @override
  String get settings_language_subtitle => 'యాప్ ప్రదర్శన భాషను ఎంచుకోండి';

  @override
  String get settings_title => 'సెట్టింగ్‌లు';

  @override
  String get settings_subtitle => 'Buddyని మీ అవసరాలకు తగినట్లు మార్చుకోండి';

  @override
  String get settings_chip_autodetect => 'ఆటో-డిటెక్ట్';

  @override
  String get settings_chip_on => 'ఆన్';

  @override
  String get settings_chip_off => 'ఆఫ్';

  @override
  String get settings_chip_theme => 'థీమ్';

  @override
  String get settings_section_appearance => 'రూపురేఖలు';

  @override
  String get settings_section_currency_region => 'కరెన్సీ & ప్రాంతం';

  @override
  String get settings_country_currency_title => 'దేశం & కరెన్సీ';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol  (ప్రదర్శన కొరకు మాత్రమే — మొత్తాలు మార్చబడవు)';
  }

  @override
  String get settings_non_india_tip_active =>
      'ఆటోమేటిక్ ట్రాకింగ్ కోసం, మీ బ్యాంక్ యాప్‌లో లావాదేవీ హెచ్చరికలను ఆన్ చేయండి. Buddy వాటిని ఆటోమేటిక్‌గా గుర్తిస్తుంది.';

  @override
  String get settings_non_india_tip_pending =>
      'మీ దేశం కోసం ఆటోమేటిక్ గుర్తింపు క్రమంగా ప్రారంభించబడుతోంది. ప్రస్తుతానికి లావాదేవీలను మాన్యువల్‌గా జోడించండి — సిద్ధమైనప్పుడు ఇది సక్రియం అవుతుంది.';

  @override
  String get settings_section_home_balance => 'హోమ్ బ్యాలెన్స్';

  @override
  String get settings_home_balance_debts_title =>
      'అప్పులు ఇవ్వడం & తీసుకోవడం చేర్చండి';

  @override
  String get settings_home_balance_debts_sub_on =>
      'అప్పులు మీ బ్యాలెన్స్‌లో లెక్కించబడతాయి';

  @override
  String get settings_home_balance_debts_sub_off =>
      'అప్పులు విడిగా ట్రాక్ చేయబడతాయి';

  @override
  String get settings_section_smart_tracking => 'స్మార్ట్ ట్రాకింగ్';

  @override
  String get settings_smart_tracking_title =>
      'బ్యాంక్ నోటిఫికేషన్‌లను ట్రాక్ చేయండి';

  @override
  String get settings_smart_tracking_subtitle =>
      'వచ్చే లావాదేవీలను ఆటోమేటిక్‌గా రికార్డ్ చేయండి';

  @override
  String get settings_battery_optimization_title =>
      'బ్యాటరీ ఆప్టిమైజేషన్‌ను నిలిపివేయండి';

  @override
  String get settings_battery_optimization_subtitle =>
      'బ్యాక్‌గ్రౌండ్‌లో గుర్తింపును విశ్వసనీయంగా ఉంచుతుంది';

  @override
  String get settings_autostart_title =>
      'ఆటోస్టార్ట్ యాక్సెస్‌ను ప్రారంభించండి';

  @override
  String get settings_autostart_subtitle =>
      'Vivo, Xiaomi, Oppo & Samsung పరికరాల్లో అవసరం';

  @override
  String get settings_snack_auto_detect_enabled =>
      'ఆటో-డిటెక్షన్ ప్రారంభించబడింది!';

  @override
  String get settings_snack_auto_detect_disabled =>
      'ఆటో-డిటెక్షన్ నిలిపివేయబడింది';

  @override
  String settings_snack_error_toggle(String error) {
    return 'లోపం: $error';
  }

  @override
  String get settings_section_data => 'డేటా';

  @override
  String get settings_clear_today_title => 'ఈరోజు డేటాను తొలగించండి';

  @override
  String get settings_clear_today_subtitle =>
      'ఈరోజు నమోదైన రికార్డులను మాత్రమే తొలగించండి';

  @override
  String get settings_clear_today_dialog_title => 'ఈరోజు డేటాను తొలగించాలా?';

  @override
  String get settings_clear_today_dialog_msg =>
      'ఇది ఈరోజు లావాదేవీలన్నింటినీ తొలగిస్తుంది. దీన్ని వెనక్కి తీసుకోలేరు.';

  @override
  String settings_snack_deleted_today(int count) {
    return 'ఈరోజు నుండి $count లావాదేవీ(లు) తొలగించబడ్డాయి';
  }

  @override
  String get settings_clear_month_title => 'ఈ నెల డేటాను తొలగించండి';

  @override
  String get settings_clear_month_subtitle =>
      'ఈ నెలలో నమోదైన రికార్డులను తొలగించండి';

  @override
  String get settings_clear_month_dialog_title => 'ఈ నెల డేటాను తొలగించాలా?';

  @override
  String get settings_clear_month_dialog_msg =>
      'ఇది ఈ నెల లావాదేవీలన్నింటినీ తొలగిస్తుంది. దీన్ని వెనక్కి తీసుకోలేరు.';

  @override
  String settings_snack_deleted_month(int count) {
    return 'ఈ నెల నుండి $count లావాదేవీ(లు) తొలగించబడ్డాయి';
  }

  @override
  String get settings_clear_all_title => 'మొత్తం డేటాను తొలగించండి';

  @override
  String get settings_clear_all_subtitle =>
      'ప్రతి లావాదేవీని శాశ్వతంగా తుడిచివేయండి';

  @override
  String get settings_clear_all_dialog_title => 'మొత్తం డేటాను తొలగించాలా?';

  @override
  String get settings_clear_all_dialog_msg =>
      'ఇది అన్ని లావాదేవీలను శాశ్వతంగా తొలగిస్తుంది. దీన్ని వెనక్కి తీసుకోలేరు.';

  @override
  String get settings_snack_all_data_cleared => 'మొత్తం డేటా తొలగించబడింది';

  @override
  String settings_undo_import_failed(String error) {
    return 'రద్దు చేయడం విఫలమైంది: $error';
  }

  @override
  String get settings_section_help_support => 'సహాయం & మద్దతు';

  @override
  String get settings_rate_play_title => 'Google Playలో రేట్ చేయండి';

  @override
  String get settings_rate_play_subtitle =>
      'Play Storeలో సమీక్ష & రేటింగ్‌ను భాగస్వామ్యం చేయండి';

  @override
  String get settings_report_bug_title => 'బగ్‌ను నివేదించండి';

  @override
  String get settings_report_bug_subtitle =>
      'డెవలపర్‌కు నేరుగా సమస్య వివరాలను ఈమెయిల్ చేయండి';

  @override
  String get settings_request_feature_title => 'కొత్త ఫీచర్‌ను అభ్యర్థించండి';

  @override
  String get settings_request_feature_subtitle =>
      'Buddyని మరింత మెరుగుపరచడానికి మీ ఆలోచనలను పంచుకోండి';

  @override
  String get settings_buy_chai_title => 'డెవలపర్‌కు ఒక ఛాయ్ తాగించండి ☕';

  @override
  String get settings_buy_chai_subtitle => 'Buddy అభివృద్ధికి మద్దతు ఇవ్వండి';

  @override
  String get settings_privacy_policy_title => 'గోప్యతా విధానం';

  @override
  String get settings_privacy_policy_subtitle =>
      'Buddy మీ డేటా & నోటిఫికేషన్‌లను ఎలా రక్షిస్తుందో చూడండి';

  @override
  String get settings_terms_title => 'సేవా నిబంధనలు';

  @override
  String get settings_terms_subtitle => 'అప్లికేషన్ నిబంధనలు మరియు షరతులు';

  @override
  String get settings_section_account => 'ఖాతా';

  @override
  String get settings_save_account_title => 'డేటాను సురక్షితం చేసుకోండి';

  @override
  String get settings_save_account_subtitle =>
      'పరికరం మార్చినప్పుడు రికార్డులను కాపాడుకోవడానికి సైన్ ఇన్ చేయండి';

  @override
  String get settings_sign_out_title => 'సైన్ అవుట్ చేయండి';

  @override
  String get settings_sign_out_subtitle =>
      'మీ ఖాతా నుండి సురక్షితంగా సైన్ అవుట్ అవ్వండి';

  @override
  String get settings_delete_account_title => 'ఖాతాను తొలగించండి';

  @override
  String get settings_delete_account_subtitle =>
      'ఖాతా & క్లౌడ్ డేటాను శాశ్వతంగా తీసివేయండి';

  @override
  String get settings_action_msg_wait => 'దయచేసి వేచి ఉండండి...';

  @override
  String get settings_action_msg_wait_moment =>
      'దయచేసి కొద్దిసేపు వేచి ఉండండి...';

  @override
  String get settings_logout_dialog_title => 'లాగ్ అవుట్ చేయాలా?';

  @override
  String get settings_logout_dialog_msg =>
      'మీ డేటాను యాక్సెస్ చేయడానికి మీరు మళ్లీ సైన్ ఇన్ చేయాల్సి ఉంటుంది.';

  @override
  String get settings_btn_logout => 'లాగ్ అవుట్';

  @override
  String get settings_action_msg_logging_out => 'లాగ్ అవుట్ అవుతోంది...';

  @override
  String get settings_delete_account_dialog_title => 'ఖాతాను తొలగించాలా?';

  @override
  String get settings_delete_account_dialog_msg =>
      'ఇది మీ ఖాతాను మరియు మీ మొత్తం డేటాను (లావాదేవీలు, వర్గాలు, అప్పులు, సెట్టింగ్‌లు) శాశ్వతంగా తొలగిస్తుంది. ఈ చర్యను వెనక్కి తీసుకోలేరు.';

  @override
  String get settings_action_msg_deleting => 'ఖాతా తొలగించబడుతోంది...';

  @override
  String get settings_snack_account_deleted => 'ఖాతా విజయవంతంగా తొలగించబడింది';

  @override
  String get settings_reauth_dialog_title => 'ధృవీకరణ అవసరం';

  @override
  String get settings_reauth_dialog_msg =>
      'మీ ఖాతాను తొలగించడానికి Google గుర్తింపు ధృవీకరణ అవసరం. మీరు ఇప్పుడు Googleతో ధృవీకరించాలనుకుంటున్నారా?';

  @override
  String get settings_btn_verify_delete => 'ధృవీకరించి తొలగించండి';

  @override
  String get settings_snack_deletion_cancelled =>
      'ఖాతా తొలగింపు రద్దు చేయబడింది.';

  @override
  String get settings_action_msg_verifying_identity =>
      'గుర్తింపును ధృవీకరిస్తోంది...';

  @override
  String get settings_snack_google_cancelled =>
      'Google ధృవీకరణ రద్దు చేయబడింది. ఖాతా తొలగించబడలేదు.';

  @override
  String get settings_action_msg_verifying_password =>
      'పాస్‌వర్డ్‌ను ధృవీకరిస్తోంది...';

  @override
  String get settings_snack_incorrect_password =>
      'తప్పుడు పాస్‌వర్డ్. ఖాతా తొలగించబడలేదు.';

  @override
  String get settings_btn_cancel => 'రద్దు చేయండి';

  @override
  String get settings_btn_delete => 'తొలగించండి';

  @override
  String get settings_btn_confirm => 'నిర్ధారించండి';

  @override
  String get settings_type_delete_title => 'తుది నిర్ధారణ';

  @override
  String get settings_type_delete_prefix => 'టైప్ చేయండి ';

  @override
  String get settings_type_delete_keyword => 'DELETE';

  @override
  String get settings_type_delete_suffix =>
      ' మీ ఖాతాను మరియు మొత్తం డేటాను శాశ్వతంగా తీసివేయడానికి.';

  @override
  String get settings_type_delete_hint => 'DELETE';

  @override
  String get settings_btn_delete_forever => 'శాశ్వతంగా తొలగించండి';

  @override
  String get settings_password_dialog_title =>
      'పాస్‌వర్డ్‌ను మళ్లీ నమోదు చేయండి';

  @override
  String get settings_password_dialog_msg =>
      'భద్రత కొరకు, ఖాతా తొలగింపును నిర్ధారించడానికి దయచేసి మీ పాస్‌వర్డ్‌ను మళ్లీ నమోదు చేయండి.';

  @override
  String get settings_password_dialog_hint => 'పాస్‌వర్డ్';

  @override
  String settings_footer_version(String version) {
    return 'Buddy $version';
  }

  @override
  String get settings_footer_tagline =>
      'సులభమైన వ్యక్తిగత ఆర్థిక నిర్వహణ కోసం రూపొందించబడింది';

  @override
  String get settings_export_csv => 'CSVని ఎగుమతి చేయండి';

  @override
  String get settings_export_csv_subtitle =>
      'లావాదేవీలను RFC-4180 CSV ఫైల్‌కు ఎగుమతి చేయండి';

  @override
  String get csv_export_title => 'CSVని ఎగుమతి చేయండి';

  @override
  String get csv_export_range_all => 'మొత్తం సమయం';

  @override
  String get csv_export_range_this_month => 'ఈ నెల';

  @override
  String get csv_export_range_custom => 'అనుకూల తేదీ పరిధి';

  @override
  String get csv_export_select_range => 'తేదీ పరిధిని ఎంచుకోండి';

  @override
  String get csv_export_empty =>
      'ఎగుమతి చేయడానికి ఎలాంటి లావాదేవీలు కనుగొనబడలేదు';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count లావాదేవీలు విజయవంతంగా ఎగుమతి చేయబడ్డాయి',
      one: '1 లావాదేవీ విజయవంతంగా ఎగుమతి చేయబడింది',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject => 'Buddy లావాదేవీల ఎగుమతి';

  @override
  String csv_export_share_text(int count) {
    return 'Buddy నుండి $count లావాదేవీలు ఎగుమతి చేయబడ్డాయి';
  }

  @override
  String get csv_export_saved_title => 'డౌన్‌లోడ్‌లలో సేవ్ చేయబడింది';

  @override
  String csv_export_saved_message(String fileName) {
    return 'డౌన్‌లోడ్‌లలో $fileNameగా సేవ్ చేయబడింది';
  }

  @override
  String get common_share => 'భాగస్వామ్యం చేయండి';

  @override
  String get settings_import_csv => 'CSV ఫైల్‌ను దిగుమతి చేయండి';

  @override
  String get settings_import_csv_subtitle =>
      'CSV ఫైల్ నుండి లావాదేవీలను దిగుమతి చేయండి';

  @override
  String get csv_import_title => 'CSVని దిగుమతి చేయండి';

  @override
  String get csv_import_empty_file => 'ఎంచుకున్న ఫైల్ ఖాళీగా ఉంది.';

  @override
  String get csv_excel_file_unsupported =>
      'ఇది Excel ఫైల్. దీన్ని తెరిచి Save As > CSVని ఉపయోగించండి, ఆపై CSVని దిగుమతి చేయండి.';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return 'ఫైల్‌లో $count వరుసలు ఉన్నాయి, ఇది గరిష్ట పరిమితి అయిన $max వరుసల కంటే ఎక్కువ.';
  }

  @override
  String get csv_import_format => 'ఫార్మాట్';

  @override
  String get csv_import_encoding => 'ఎన్‌కోడింగ్';

  @override
  String get csv_import_delimiter => 'విభాజకం';

  @override
  String get csv_import_date_format => 'తేదీ ఫార్మాట్';

  @override
  String get csv_import_format_autodetect => 'ఆటో-డిటెక్ట్';

  @override
  String get csv_import_format_buddy => 'Buddy ఎగుమతి';

  @override
  String get csv_import_format_other => 'ఇతర CSV ఫైల్';

  @override
  String get csv_import_format_generic => 'ఇతర CSV ఫైల్';

  @override
  String get csv_import_delimiter_comma => 'కామా (,)';

  @override
  String get csv_import_delimiter_semicolon => 'సెమికోలన్ (;)';

  @override
  String get csv_import_delimiter_tab => 'ట్యాబ్';

  @override
  String get csv_import_delimiter_pipe => 'పైప్ (|)';

  @override
  String get csv_import_date_auto => 'ఆటో';

  @override
  String get csv_import_date_day_first => 'DD/MM/YYYY';

  @override
  String get csv_import_date_month_first => 'MM/DD/YYYY';

  @override
  String get csv_import_encoding_utf8 => 'UTF-8';

  @override
  String get csv_import_encoding_windows1256 => 'Windows-1256 (అరబిక్)';

  @override
  String get csv_import_encoding_windows1252 => 'Windows-1252 (పాశ్చాత్య)';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సిద్ధంగా ఉన్నాయి',
      one: '1 సిద్ధంగా ఉంది',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count డూప్లికేట్‌లు',
      one: '1 డూప్లికేట్',
    );
    return '$_temp0';
  }

  @override
  String csv_import_errors_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count లోపాలు',
      one: '1 లోపం',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count బదిలీలు దాటవేయబడ్డాయి',
      one: '1 బదిలీ దాటవేయబడింది',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return 'దాటవేయబడిన డూప్లికేట్‌లు ($count)';
  }

  @override
  String get csv_import_duplicates_toggle =>
      'ఏమైనప్పటికీ డూప్లికేట్‌లను దిగుమతి చేయండి';

  @override
  String csv_import_transfers_title(int count) {
    return 'దాటవేయబడిన బదిలీలు ($count)';
  }

  @override
  String get csv_import_transfers_toggle =>
      'ఏమైనప్పటికీ బదిలీలను దిగుమతి చేయండి';

  @override
  String csv_import_errors_title(int count) {
    return 'లోపాలు ఉన్న వరుసలు ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return 'ప్రివ్యూ ($total వరుసలలో మొదటి $shown వరుసలు)';
  }

  @override
  String get csv_import_category_mapping_title => 'వర్గాల మ్యాపింగ్';

  @override
  String get csv_import_category_mapping_button => 'వర్గాలను మ్యాప్ చేయండి';

  @override
  String get csv_import_category_mapping_subtitle =>
      'మూల వర్గాలను Buddy వర్గాలకు మ్యాప్ చేయండి';

  @override
  String get csv_import_column_mapping_title => 'నిలువు వరుసల మ్యాపింగ్';

  @override
  String get csv_import_change_columns_button => 'నిలువు వరుసలను మార్చండి';

  @override
  String get csv_import_column_col_date => 'తేదీ';

  @override
  String get csv_import_column_col_time => 'సమయం';

  @override
  String get csv_import_column_col_amount => 'మొత్తం';

  @override
  String get csv_import_column_col_income => 'ఆదాయం మొత్తం';

  @override
  String get csv_import_column_col_expense => 'ఖర్చు మొత్తం';

  @override
  String get csv_import_column_col_type => 'రకం';

  @override
  String get csv_import_column_col_category => 'వర్గం';

  @override
  String get csv_import_column_col_note => 'గమనిక';

  @override
  String get csv_import_column_col_wallet => 'వాలెట్ / ఖాతా (విస్మరించబడింది)';

  @override
  String get csv_import_column_col_currency => 'కరెన్సీ (విస్మరించబడింది)';

  @override
  String get csv_import_column_col_ignore => 'విస్మరించండి';

  @override
  String get csv_import_column_apply =>
      'నిలువు వరుసల మ్యాపింగ్‌ను వర్తింపజేయండి';

  @override
  String get csv_import_column_required_error =>
      'దయచేసి తేదీ మరియు మొత్తం (లేదా వేర్వేరు ఆదాయం/ఖర్చు) నిలువు వరుసలను ఎంచుకోండి';

  @override
  String csv_import_writes_count(int count) {
    return 'చేయవలసిన రికార్డులు: $count';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count లావాదేవీలను దిగుమతి చేయండి',
      one: '1 లావాదేవీని దిగుమతి చేయండి',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_preview_mode_notice =>
      'దిగుమతి ప్రివ్యూ మోడ్ (దశ B2). ఎలాంటి డేటా నమోదు చేయబడలేదు.';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return 'ఈ ఫైల్‌లో $count వాలెట్‌లు/ఖాతాలు ఉన్నాయి. అన్ని లావాదేవీలు మీ ఒకే Buddy ఖాతాలోకి దిగుమతి చేయబడతాయి.';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return 'ఈ ఫైల్‌లో $count కరెన్సీలు ఉన్నాయి. అన్ని లావాదేవీలు మీ ప్రస్తుత కరెన్సీలోకి దిగుమతి చేయబడతాయి.';
  }

  @override
  String csv_import_row_number(int number) {
    return 'వరుస $number';
  }

  @override
  String get csv_import_cat_mapping_expense_section => 'ఖర్చు వర్గాలు';

  @override
  String get csv_import_cat_mapping_income_section => 'ఆదాయ వర్గాలు';

  @override
  String csv_import_cat_create_new(String name) {
    return 'కొత్త \"$name\"ని సృష్టించండి';
  }

  @override
  String get csv_import_cat_status_exact => 'ఖచ్చితమైనది';

  @override
  String get csv_import_cat_status_alias => 'సరిపోలింది';

  @override
  String get csv_import_cat_status_unmatched => 'సరిపోలనిది';

  @override
  String get settings_undo_import => 'చివరిగా దిగుమతి చేసినదాన్ని రద్దు చేయండి';

  @override
  String get settings_undo_import_subtitle =>
      'చివరి దిగుమతి నుండి లావాదేవీలను తొలగించండి';

  @override
  String get csv_import_progress_title => 'లావాదేవీలను దిగుమతి చేస్తోంది...';

  @override
  String csv_import_progress_status(int completed, int total) {
    return '$totalలో $completed లావాదేవీలను దిగుమతి చేస్తోంది...';
  }

  @override
  String get csv_import_progress_offline =>
      'ఆఫ్‌లైన్ మోడ్ — డేటా స్థానికంగా సేవ్ చేయబడుతోంది';

  @override
  String get csv_import_cancel_button => 'దిగుమతిని రద్దు చేయండి';

  @override
  String get csv_import_cancel_confirm_title => 'దిగుమతిని రద్దు చేయాలా?';

  @override
  String get csv_import_cancel_confirm_message =>
      'ఇప్పటికే దిగుమతి చేసిన లావాదేవీలు అలాగే ఉంచబడతాయి. మీరు మిగిలిన వాటిని ఆపివేయాలనుకుంటున్నారా?';

  @override
  String get csv_import_cancel_confirm_yes => 'అవును, ఆపివేయండి';

  @override
  String get csv_import_cancel_confirm_no => 'దిగుమతిని కొనసాగించండి';

  @override
  String get csv_import_success_title => 'దిగుమతి పూర్తయింది';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count లావాదేవీలు విజయవంతంగా దిగుమతి చేయబడ్డాయి',
      one: '1 లావాదేవీ విజయవంతంగా దిగుమతి చేయబడింది',
    );
    return '$_temp0';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count లావాదేవీలు స్థానికంగా సేవ్ చేయబడ్డాయి. ఆన్‌లైన్‌లోకి వచ్చినప్పుడు సమకాలీకరించబడతాయి.',
      one:
          '1 లావాదేవీ స్థానికంగా సేవ్ చేయబడింది. ఆన్‌లైన్‌లోకి వచ్చినప్పుడు సమకాలీకరించబడుతుంది.',
    );
    return '$_temp0';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'దిగుమతి రద్దు చేయబడింది. $count లావాదేవీలు సేవ్ చేయబడ్డాయి.',
      one: 'దిగుమతి రద్దు చేయబడింది. 1 లావాదేవీ సేవ్ చేయబడింది.',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_undo_action => 'రద్దు చేయండి';

  @override
  String get csv_import_undo_title => 'దిగుమతిని రద్దు చేయాలా?';

  @override
  String get csv_import_undo_confirm_title =>
      'దిగుమతిని రద్దు చేయడాన్ని నిర్ధారించండి';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return '$dateన దిగుమతి చేసుకున్న $count లావాదేవీలను మీరు ఖచ్చితంగా తొలగించాలనుకుంటున్నారా? వాటికి చేసిన ఏవైనా మార్పులు కూడా శాశ్వతంగా తొలగించబడతాయి.';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return 'ఈ దిగుమతి సమయంలో సృష్టించబడిన ఉపయోగించని వర్గాలను కూడా తొలగించండి ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'దిగుమతి చేసిన $count లావాదేవీలు విజయవంతంగా తొలగించబడ్డాయి',
      one: 'దిగుమతి చేసిన 1 లావాదేవీ విజయవంతంగా తొలగించబడింది',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_undo_already_undone =>
      'ఈ బ్యాచ్ ఇప్పటికే రద్దు చేయబడింది';

  @override
  String get csv_import_no_batches_to_undo =>
      'రద్దు చేయడానికి ఎలాంటి దిగుమతి బ్యాచ్‌లు కనుగొనబడలేదు';

  @override
  String get csv_import_select_batch_to_undo =>
      'రద్దు చేయడానికి బ్యాచ్‌ను ఎంచుకోండి';

  @override
  String get csv_import_quota_warning =>
      'మీరు ఉచిత దిగుమతి పరిమితిని సమీపిస్తున్నారు';

  @override
  String get common_skip => 'దాటవేయండి';

  @override
  String get common_continue => 'కొనసాగించండి';

  @override
  String get common_now => 'ఇప్పుడే';

  @override
  String get common_just_now => 'ఇప్పుడే';

  @override
  String get common_not_now => 'ఇప్పుడు కాదు';

  @override
  String get auth_already_have_account => 'ఇప్పటికే ఖాతా ఉందా?  ';

  @override
  String get auth_sign_in => 'సైన్ ఇన్ చేయండి';

  @override
  String get onboarding_step0_headline => 'మీ భాషను ఎంచుకోండి';

  @override
  String get onboarding_step0_body =>
      'మీరు సెట్టింగ్‌లలో దీన్ని ఎప్పుడైనా మార్చుకోవచ్చు.';

  @override
  String get onboarding_step1_headline =>
      'మీరు ఎక్కడ నివసిస్తున్నారు?\nమీ కరెన్సీని ఎంచుకోండి.';

  @override
  String get onboarding_step1_body =>
      'ఆటో-ట్రాకింగ్ మరియు కరెన్సీ గుర్తులు మీ దేశం కోసం ప్రత్యేకంగా సెట్ చేయబడతాయి.';

  @override
  String get onboarding_step2_headline => 'మీ ఖర్చులు\nవాటంతట అవే నమోదవుతాయి.';

  @override
  String get onboarding_step2_body =>
      'ఎప్పటిలాగే ఏ బ్యాంక్ లేదా వాలెట్ ద్వారానైనా చెల్లించండి. Buddy చెల్లింపు హెచ్చరికను గుర్తించి మీ కోసం నమోదు చేస్తుంది.';

  @override
  String get onboarding_step3_headline => 'మేము మీ OTPలను\nఎప్పటికీ చదవము.';

  @override
  String get onboarding_step3_body =>
      'హెచ్చరికలు మీ ఫోన్‌లోనే ఫిల్టర్ చేయబడతాయి. బ్యాంక్ OTPలు మరియు వ్యక్తిగత చాట్‌లు విస్మరించబడతాయి.';

  @override
  String onboarding_step4_headline(String symbol) {
    return 'ప్రతి ప్రో టూల్.\nఎప్పటికీ ${symbol}0.';
  }

  @override
  String get onboarding_step4_body =>
      'హీట్‌మ్యాప్‌లు, కేటగిరీ విశ్లేషణలు మరియు స్నేహితుల అప్పుల ట్రాకింగ్ మొదటి రోజు నుంచే ఉచితం.';

  @override
  String get onboarding_step4_cta => 'ఉచితంగా ట్రాకింగ్ ప్రారంభించండి';

  @override
  String get onboarding_footer_free_forever =>
      'ఎప్పటికీ ఉచితం. ప్రకటనలు లేవు. పూర్తి గోప్యత.';

  @override
  String get onboarding_permission_title =>
      'నోటిఫికేషన్ యాక్సెస్‌ను అనుమతించండి';

  @override
  String get onboarding_permission_body =>
      'మీ ఖర్చులను నమోదు చేయడానికి Buddy మీ ఫోన్‌లోని బ్యాంక్ మరియు UPI చెల్లింపు హెచ్చరికలను చదువుతుంది. OTPలు మరియు వ్యక్తిగత చాట్‌లు విస్మరించబడతాయి మరియు మీరు దీన్ని సెట్టింగ్‌లలో ఎప్పుడైనా ఆపివేయవచ్చు.';

  @override
  String get onboarding_permission_allow => 'అనుమతించి కొనసాగించండి';

  @override
  String get onboarding_stage_bank_alert => 'బ్యాంక్ అలర్ట్';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return '$channel ద్వారా $merchantకి $amount చెల్లించబడింది';
  }

  @override
  String get onboarding_categorized_and_logged => 'వర్గీకరించి నమోదు చేయబడింది';

  @override
  String get onboarding_reading_alert => 'హెచ్చరికను చదువుతోంది…';

  @override
  String get onboarding_filter_active_title => 'ఆన్-డివైస్ ఫిల్టర్ సక్రియం';

  @override
  String get onboarding_filter_active_subtitle =>
      'చెల్లింపు హెచ్చరికలు మాత్రమే ఉపయోగించబడతాయి. మరేమీ కాదు.';

  @override
  String get onboarding_sample_otp_title => 'మీ లాగిన్ OTP 482910';

  @override
  String get onboarding_sample_otp_sub => 'OTP మరియు పాస్‌వర్డ్ SMS';

  @override
  String get onboarding_badge_ignored => 'విస్మరించబడింది';

  @override
  String get onboarding_sample_chat_title => 'లంచ్ కోసం కలుస్తున్నామా?';

  @override
  String get onboarding_sample_chat_sub => 'వ్యక్తిగత చాట్';

  @override
  String get onboarding_sample_bank_sub =>
      'ధృవీకరించబడిన బ్యాంక్ లావాదేవీ హెచ్చరిక';

  @override
  String get onboarding_badge_logged => 'నమోదు చేయబడింది';

  @override
  String get onboarding_tab_heatmaps => 'హీట్‌మ్యాప్‌లు';

  @override
  String get onboarding_tab_borrow_lend => 'అప్పులు తీసుకోవడం & ఇవ్వడం';

  @override
  String get onboarding_tab_categories => 'వర్గాలు';

  @override
  String onboarding_heatmap_title(String month) {
    return '$month ఖర్చుల హీట్‌మ్యాప్';
  }

  @override
  String get onboarding_heatmap_daily_avg => 'రోజువారీ సగటు';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return 'గరిష్టం ($monthShort 5)';
  }

  @override
  String get onboarding_debt_tracker_title => 'అప్పుల ట్రాకర్';

  @override
  String get onboarding_sample_debt_sub =>
      'అప్పు ఇచ్చాను • డిన్నర్ బిల్లు పంపకం';

  @override
  String get onboarding_sample_debt_due => '3 రోజుల్లో చెల్లించాలి';

  @override
  String get onboarding_sample_debt_settle => '1-ట్యాప్ పరిష్కారం';

  @override
  String get onboarding_top_categories_title => 'అగ్ర ఖర్చు వర్గాలు';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return 'మొత్తం $symbol$amount';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return 'మొత్తంలో $pct% • $count లావాదేవీలు';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return '${symbol}0 / ఎప్పటికీ';
  }

  @override
  String get onboarding_no_subscriptions => 'చందాలు లేవు. ప్రకటనలు లేవు.';

  @override
  String get onboarding_pro_unlocked =>
      'ప్రతి ప్రో ఫీచర్ మొదటి రోజు నుంచే అన్‌లాక్ చేయబడింది.';

  @override
  String get onboarding_country_title =>
      'మీరు ఎక్కడ నివసిస్తున్నారు?\nమీ కరెన్సీని ఎంచుకోండి.';

  @override
  String get onboarding_country_search_hint =>
      '195+ దేశాలు లేదా కరెన్సీలను శోధించండి...';

  @override
  String get onboarding_country_no_match => 'సరిపోలే దేశం కనుగొనబడలేదు';

  @override
  String get onboarding_country_no_match_hint =>
      'ఎగువ చిప్స్‌లో \"ఇతర...\" పై ట్యాప్ చేయండి లేదా అక్షరక్రమాన్ని తనిఖీ చేయండి';

  @override
  String onboarding_country_private_badge(String symbol) {
    return '100% ప్రైవేట్ • బ్యాంక్ లాగిన్ అవసరం లేదు • ఎప్పటికీ ${symbol}0';
  }

  @override
  String get onboarding_pride_title_in =>
      'గర్వంగా భారతదేశం కోసం రూపొందించబడింది 🇮🇳';

  @override
  String get onboarding_pride_title_ae => 'యుఎఇ కోసం ఆప్టిమైజ్ చేయబడింది 🇦🇪';

  @override
  String get onboarding_pride_title_us =>
      'యునైటెడ్ స్టేట్స్ కోసం రూపొందించబడింది 🇺🇸';

  @override
  String get onboarding_pride_title_gb =>
      'యునైటెడ్ కింగ్‌డమ్ కోసం రూపొందించబడింది 🇬🇧';

  @override
  String get onboarding_pride_title_sa =>
      'గర్వంగా సౌదీ అరేబియా కోసం తయారు చేయబడింది 🇸🇦';

  @override
  String get onboarding_pride_title_ca => 'కెనడా కోసం రూపొందించబడింది 🇨🇦';

  @override
  String get onboarding_pride_title_au =>
      'ఆస్ట్రేలియా కోసం ఆప్టిమైజ్ చేయబడింది 🇦🇺';

  @override
  String get onboarding_pride_title_sg => 'సింగపూర్ కోసం రూపొందించబడింది 🇸🇬';

  @override
  String get onboarding_pride_title_pk =>
      'పాకిస్తాన్ కోసం రూపొందించబడింది 🇵🇰';

  @override
  String get onboarding_pride_title_bd =>
      'బంగ్లాదేశ్ కోసం రూపొందించబడింది 🇧🇩';

  @override
  String get onboarding_pride_title_ng => 'నైజీరియా కోసం రూపొందించబడింది 🇳🇬';

  @override
  String get onboarding_pride_title_ke => 'కెన్యా కోసం రూపొందించబడింది 🇰🇪';

  @override
  String get onboarding_pride_title_de =>
      'జర్మనీ కోసం ఆప్టిమైజ్ చేయబడింది 🇩🇪';

  @override
  String get onboarding_pride_title_fr =>
      'ఫ్రాన్స్ కోసం ఆప్టిమైజ్ చేయబడింది 🇫🇷';

  @override
  String get onboarding_pride_title_jp => 'జపాన్ కోసం రూపొందించబడింది 🇯🇵';

  @override
  String get onboarding_pride_title_br => 'బ్రెజిల్ కోసం రూపొందించబడింది 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return '$name $flag కోసం రూపొందించబడింది';
  }

  @override
  String get onboarding_pride_sub_in =>
      '₹ (INR)లో UPI & 40+ భారతీయ బ్యాంకులను ఆటో-డిటెక్ట్ చేస్తుంది';

  @override
  String get onboarding_pride_sub_ae =>
      'AEDలో ENBD, ADCB, FAB & కార్డులను ఆటో-డిటెక్ట్ చేస్తుంది';

  @override
  String get onboarding_pride_sub_us =>
      '\$లో Chase, BoA, Amex & Apple Payని ఆటో-డిటెక్ట్ చేస్తుంది';

  @override
  String get onboarding_pride_sub_gb =>
      '£లో Monzo, Barclays, Revolut & కార్డులను ఆటో-డిటెక్ట్ చేస్తుంది';

  @override
  String get onboarding_pride_sub_sa =>
      'SARలో Al Rajhi, SNB, Riyad & madaని ఆటో-డిటెక్ట్ చేస్తుంది';

  @override
  String get onboarding_pride_sub_ca =>
      'CA\$లో RBC, TD, Scotiabank & Interacని ఆటో-డిటెక్ట్ చేస్తుంది';

  @override
  String get onboarding_pride_sub_au =>
      'A\$లో CommBank, ANZ, NAB & కార్డులను ఆటో-డిటెక్ట్ చేస్తుంది';

  @override
  String get onboarding_pride_sub_sg =>
      'S\$లో DBS, OCBC, UOB & PayNowని ఆటో-డిటెక్ట్ చేస్తుంది';

  @override
  String get onboarding_pride_sub_pk =>
      'Rsలో HBL, Meezan, Raast & JazzCashని ఆటో-డిటెక్ట్ చేస్తుంది';

  @override
  String get onboarding_pride_sub_bd =>
      '৳లో bKash, Nagad & స్థానిక బ్యాంకులను ఆటో-డిటెక్ట్ చేస్తుంది';

  @override
  String get onboarding_pride_sub_ng =>
      '₦లో GTBank, Access, Zenith & బదిలీలను ఆటో-డిటెక్ట్ చేస్తుంది';

  @override
  String get onboarding_pride_sub_ke =>
      'KShలో M-PESA & కెన్యా బ్యాంక్ హెచ్చరికలను ఆటో-డిటెక్ట్ చేస్తుంది';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return '$symbol ($code)లో 100% ఆన్-డివైస్ ప్రైవేట్ ట్రాకింగ్';
  }

  @override
  String get category_food_and_dining => 'ఆహారం & భోజనం';

  @override
  String get category_groceries => 'నిత్యావసరాలు';

  @override
  String get category_transport => 'రవాణా';

  @override
  String get category_fuel => 'ఇంధనం';

  @override
  String get category_gym_and_fitness => 'జిమ్ & ఫిట్‌నెస్';

  @override
  String get category_medical => 'వైద్యం';

  @override
  String get category_education => 'విద్య';

  @override
  String get category_rent => 'అద్దె';

  @override
  String get category_bills_and_utilities => 'బిల్లులు & యుటిలిటీలు';

  @override
  String get category_recharge => 'రీఛార్జ్';

  @override
  String get category_coffee => 'కాఫీ';

  @override
  String get category_travel => 'ప్రయాణం';

  @override
  String get category_party => 'పార్టీ';

  @override
  String get category_gifts_and_charity => 'బహుమతులు & విరాళాలు';

  @override
  String get category_subscriptions => 'సబ్‌స్క్రిప్షన్‌లు';

  @override
  String get category_local_food => 'స్థానిక ఆహారం';

  @override
  String get category_wifi => 'వైఫై';

  @override
  String get category_lending => 'అప్పు ఇచ్చాను';

  @override
  String get category_salary => 'జీతం';

  @override
  String get category_freelance => 'ఫ్రీలాన్స్';

  @override
  String get category_business => 'వ్యాపారం';

  @override
  String get category_investment => 'పెట్టుబడి';

  @override
  String get category_interest => 'వడ్డీ';

  @override
  String get category_refund => 'రీఫండ్';

  @override
  String get category_gift => 'బహుమతి';

  @override
  String get category_cashback => 'క్యాష్‌బ్యాక్';

  @override
  String get category_rental_income => 'అద్దె ఆదాయం';

  @override
  String get category_borrowing => 'అప్పు తీసుకున్నాను';

  @override
  String get category_other => 'ఇతర';

  @override
  String get type_income => 'ఆదాయం';

  @override
  String get type_expense => 'ఖర్చు';

  @override
  String onboarding_step_indicator(int current, int total) {
    return '$totalలో $currentవ దశ';
  }

  @override
  String get auth_sign_in_button => 'సైన్ ఇన్';

  @override
  String get auth_create_account => 'ఖాతాను సృష్టించండి';

  @override
  String get auth_no_internet =>
      'ఇంటర్నెట్ కనెక్షన్ లేదు. దయచేసి మీ నెట్‌వర్క్‌ను తనిఖీ చేయండి.';

  @override
  String get auth_login_success => 'విజయవంతంగా లాగిన్ అయ్యారు!';

  @override
  String get auth_google_success => 'Googleతో విజయవంతంగా సైన్ ఇన్ అయ్యారు!';

  @override
  String get auth_sign_in_cancelled => 'సైన్-ఇన్ రద్దు చేయబడింది';

  @override
  String get auth_guest_success => 'గెస్ట్‌గా కొనసాగుతున్నారు';

  @override
  String get auth_enter_email_first =>
      'ముందుగా పైన ఉన్న పెట్టెలో మీ ఈమెయిల్‌ను నమోదు చేయండి';

  @override
  String get auth_password_reset_sent =>
      'పాస్‌వర్డ్ రీసెట్ లింక్ పంపబడింది! మీ ఇన్‌బాక్స్‌ను తనిఖీ చేయండి.';

  @override
  String get auth_welcome_back => 'పునఃస్వాగతం';

  @override
  String get auth_sign_in_subtitle => 'మీ Buddy ఖాతాలోకి సైన్ ఇన్ చేయండి';

  @override
  String get auth_label_email_address => 'ఈమెయిల్ చిరునామా';

  @override
  String get auth_hint_email => 'మీ ఈమెయిల్‌ను నమోదు చేయండి';

  @override
  String get auth_error_enter_email => 'దయచేసి మీ ఈమెయిల్‌ను నమోదు చేయండి';

  @override
  String get auth_error_valid_email => 'సరైన ఈమెయిల్ చిరునామాను నమోదు చేయండి';

  @override
  String get auth_label_password => 'పాస్‌వర్డ్';

  @override
  String get auth_hint_password => 'మీ పాస్‌వర్డ్‌ను నమోదు చేయండి';

  @override
  String get auth_error_enter_password =>
      'దయచేసి మీ పాస్‌వర్డ్‌ను నమోదు చేయండి';

  @override
  String get auth_error_password_min_length =>
      'పాస్‌వర్డ్ కనీసం 6 అక్షరాలు ఉండాలి';

  @override
  String get auth_forgot_password => 'పాస్‌వర్డ్ మర్చిపోయారా?';

  @override
  String get auth_signing_in => 'సైన్ ఇన్ అవుతోంది...';

  @override
  String get auth_or_continue_with => 'లేదా వీటితో కొనసాగించండి';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => 'గెస్ట్';

  @override
  String get auth_dont_have_account => 'ఖాతా లేదా? ';

  @override
  String get auth_signup_success => 'ఖాతా విజయవంతంగా సృష్టించబడింది!';

  @override
  String get auth_signup_subtitle =>
      'మీ డబ్బును సులభంగా ట్రాక్ చేయడం ప్రారంభించండి';

  @override
  String get auth_label_full_name => 'పూర్తి పేరు';

  @override
  String get auth_hint_full_name => 'మీ పూర్తి పేరును నమోదు చేయండి';

  @override
  String get auth_error_enter_name => 'దయచేసి మీ పేరును నమోదు చేయండి';

  @override
  String get auth_error_name_min_length => 'పేరు కనీసం 2 అక్షరాలు ఉండాలి';

  @override
  String get auth_hint_email_example => 'name@example.com';

  @override
  String get auth_hint_password_min => 'కనీసం 6 అక్షరాలు';

  @override
  String get auth_error_enter_password_signup =>
      'దయచేసి పాస్‌వర్డ్‌ను నమోదు చేయండి';

  @override
  String get auth_label_confirm_password => 'పాస్‌వర్డ్‌ను నిర్ధారించండి';

  @override
  String get auth_hint_confirm_password =>
      'మీ పాస్‌వర్డ్‌ను మళ్లీ నమోదు చేయండి';

  @override
  String get auth_error_confirm_password =>
      'దయచేసి మీ పాస్‌వర్డ్‌ను నిర్ధారించండి';

  @override
  String get auth_error_passwords_do_not_match => 'పాస్‌వర్డ్‌లు సరిపోలడం లేదు';

  @override
  String get auth_creating_account => 'ఖాతాను సృష్టిస్తోంది...';

  @override
  String get common_or => 'లేదా';

  @override
  String get auth_continue_with_google => 'Googleతో కొనసాగించండి';

  @override
  String get auth_already_have_account_prompt => 'ఇప్పటికే ఖాతా ఉందా? ';

  @override
  String get auth_explore_as_guest =>
      'సైన్ ఇన్ చేయకుండా గెస్ట్‌గా అన్వేషించండి';

  @override
  String get auth_password_weak =>
      'బలహీనమైనది (8+ అక్షరాలు & సంఖ్యలను ఉపయోగించండి)';

  @override
  String get auth_password_good => 'మంచి పాస్‌వర్డ్';

  @override
  String get auth_password_strong => 'బలమైన పాస్‌వర్డ్';

  @override
  String get auth_password_min_chars => 'కనీసం 6 అక్షరాలు';

  @override
  String get auth_trust_encryption =>
      '256-బిట్ AES ఎన్‌క్రిప్షన్  •  ఆఫ్‌లైన్-ఫస్ట్  •  ప్రైవేట్';

  @override
  String get auth_trust_consent =>
      'మీ అనుమతి లేకుండా మీ ఆర్థిక సమాచారం మీ పరికరం నుండి బయటకు వెళ్లదు.';

  @override
  String get date_today => 'ఈరోజు';

  @override
  String get date_yesterday => 'నిన్న';

  @override
  String get home_greeting_morning => 'శుభోదయం,';

  @override
  String get home_greeting_afternoon => 'శుభ మధ్యాహ్నం,';

  @override
  String get home_greeting_evening => 'శుభ సాయంత్రం,';

  @override
  String get home_balance_label => 'బ్యాలెన్స్';

  @override
  String get home_monthly_income_label => 'నెలవారీ ఆదాయం';

  @override
  String get home_monthly_expenses_label => 'నెలవారీ ఖర్చులు';

  @override
  String get home_tab_balance => 'బ్యాలెన్స్';

  @override
  String get home_tab_income => 'ఆదాయం';

  @override
  String get home_tab_expense => 'ఖర్చు';

  @override
  String get home_badge_net_available => 'నికర అందుబాటులో ఉన్నది';

  @override
  String get home_badge_deficit => 'ఈ నెల లోటు';

  @override
  String get home_badge_received => 'ఈ నెల మొత్తం వచ్చినది';

  @override
  String get home_badge_spent => 'ఈ నెల మొత్తం ఖర్చు';

  @override
  String get home_badge_debts_excluded => 'అప్పులు చేర్చబడలేదు';

  @override
  String get home_header_recent_income => 'ఇటీవలి ఆదాయం';

  @override
  String get home_header_recent_expenses => 'ఇటీవలి ఖర్చులు';

  @override
  String get home_header_recent_transactions => 'ఇటీవలి లావాదేవీలు';

  @override
  String get home_header_history => 'చరిత్ర';

  @override
  String get home_empty_income_title => 'ఆదాయ లావాదేవీలు ఏవీ లేవు';

  @override
  String get home_empty_expenses_title => 'ఖర్చు లావాదేవీలు ఏవీ లేవు';

  @override
  String get home_empty_transactions_title => 'ఇంకా ఎలాంటి లావాదేవీలు లేవు';

  @override
  String get home_empty_income_sub =>
      'ఆదాయ లావాదేవీని జోడించడానికి ట్యాప్ చేయండి';

  @override
  String get home_empty_expenses_sub =>
      'ఖర్చు లావాదేవీని జోడించడానికి ట్యాప్ చేయండి';

  @override
  String get home_empty_transactions_sub =>
      'మీ మొదటి లావాదేవీని జోడించడానికి ట్యాప్ చేయండి';

  @override
  String get home_cta_view_all_income => 'చరిత్రలో మొత్తం ఆదాయాన్ని చూడండి';

  @override
  String get home_cta_view_all_expenses => 'చరిత్రలో మొత్తం ఖర్చులను చూడండి';

  @override
  String get home_cta_view_all_transactions =>
      'చరిత్రలో అన్ని లావాదేవీలను చూడండి';

  @override
  String get home_prompt_active_snackbar =>
      'ఆటో-ట్రాకింగ్ సక్రియంగా ఉంది! బ్యాంక్ & UPI SMSలు స్వయంచాలకంగా నమోదవుతాయి.';

  @override
  String get home_prompt_title => 'ఆటో-ట్రాకింగ్‌ను ఆన్ చేయాలా?';

  @override
  String get home_prompt_desc =>
      'Buddy మీ బ్యాంక్ & UPI నోటిఫికేషన్‌లను సురక్షితంగా చదవడం ద్వారా మీ ఖర్చులను ఆటోమేటిక్‌గా ట్రాక్ చేయగలదు, తద్వారా మీరు వాటిని మాన్యువల్‌గా నమోదు చేయాల్సిన అవసరం ఉండదు.';

  @override
  String get home_prompt_f1_title => 'తక్షణ & శ్రమలేనిది';

  @override
  String get home_prompt_f1_desc =>
      'GPay, PhonePe, Paytm & SMSల నుండి ఖర్చులను ఆటో-లాగ్ చేస్తుంది';

  @override
  String get home_prompt_f2_title => '100% ప్రైవేట్ & ఆన్-డివైస్';

  @override
  String get home_prompt_f2_desc =>
      'నోటిఫికేషన్‌లు స్థానికంగానే చదవబడతాయి. ఎలాంటి SMS డేటా మీ పరికరాన్ని దాటి వెళ్లదు';

  @override
  String get home_prompt_f3_title => 'ఎప్పుడైనా పూర్తి నియంత్రణ';

  @override
  String get home_prompt_f3_desc =>
      'మీకు కావలసినప్పుడు సెట్టింగ్‌లలో దీన్ని పాజ్ చేయండి లేదా ఆపివేయండి';

  @override
  String get home_prompt_enable_snackbar =>
      'ఆటో-ట్రాకింగ్‌ను ప్రారంభించడానికి నోటిఫికేషన్ యాక్సెస్ సెట్టింగ్‌లలో \"Buddy\"ని ప్రారంభించండి!';

  @override
  String get home_prompt_btn_turn_on => 'ఆటో-ట్రాకింగ్‌ను ఆన్ చేయండి';

  @override
  String get home_prompt_btn_maybe_later => 'తరువాత చేస్తాను';

  @override
  String get txn_edit_title => 'లావాదేవీని సవరించండి';

  @override
  String get txn_new_title => 'కొత్త లావాదేవీ';

  @override
  String get txn_record_expense_subtitle => 'మీరు చేసిన ఖర్చును నమోదు చేయండి';

  @override
  String get txn_record_income_subtitle => 'మీకు వచ్చిన ఆదాయాన్ని నమోదు చేయండి';

  @override
  String get txn_amount_label => 'మొత్తం';

  @override
  String get txn_category_label => 'వర్గం';

  @override
  String get txn_note_optional_label => 'గమనిక (ఐచ్ఛికం)';

  @override
  String get txn_date_label => 'తేదీ';

  @override
  String get txn_note_hint => 'ఉదా., స్నేహితులతో లంచ్, నిత్యావసరాలు...';

  @override
  String txn_view_all_categories(int count) {
    return 'అన్నీ చూడండి ($count)';
  }

  @override
  String txn_more_count(int count) {
    return 'మరిన్ని ($count)';
  }

  @override
  String get txn_category_selected => 'ఎంచుకోబడింది';

  @override
  String get txn_more_categories => 'మరిన్ని వర్గాలు';

  @override
  String txn_more_options_count(int count) {
    return '+$count మరిన్ని ఎంపికలు';
  }

  @override
  String get txn_view_all_category_options => 'అన్ని వర్గాల ఎంపికలను చూడండి';

  @override
  String get txn_expense_categories_title => 'ఖర్చు వర్గాలు';

  @override
  String get txn_income_categories_title => 'ఆదాయ వర్గాలు';

  @override
  String txn_categories_available(int count) {
    return '$count వర్గాలు అందుబాటులో ఉన్నాయి';
  }

  @override
  String get txn_search_categories_hint => 'వర్గాలను శోధించండి...';

  @override
  String get txn_no_categories_found => 'ఎలాంటి వర్గాలు కనుగొనబడలేదు';

  @override
  String get txn_delete_category_title => 'వర్గాన్ని తొలగించాలా?';

  @override
  String txn_delete_category_confirm(String name) {
    return 'మీరు ఖచ్చితంగా \"$name\"ని తొలగించాలనుకుంటున్నారా?\n\nఈ వర్గంతో ఉన్న ఇప్పటికే నమోదైన లావాదేవీలు అలాగే ఉంటాయి, కానీ ఈ వర్గం మీ జాబితా నుండి తీసివేయబడుతుంది.';
  }

  @override
  String txn_category_deleted(String name) {
    return 'వర్గం \"$name\" తొలగించబడింది';
  }

  @override
  String txn_delete_category_error(String error) {
    return 'వర్గాన్ని తొలగించడం విఫలమైంది: $error';
  }

  @override
  String get txn_update_expense => 'ఖర్చును నవీకరించండి';

  @override
  String get txn_update_income => 'ఆదాయాన్ని నవీకరించండి';

  @override
  String get txn_save_expense => 'ఖర్చును సేవ్ చేయండి';

  @override
  String get txn_save_income => 'ఆదాయాన్ని సేవ్ చేయండి';

  @override
  String get txn_error_enter_amount => 'దయచేసి మొత్తాన్ని నమోదు చేయండి';

  @override
  String get txn_error_valid_amount => 'దయచేసి సరైన మొత్తాన్ని నమోదు చేయండి';

  @override
  String get txn_error_select_category => 'దయచేసి ఒక వర్గాన్ని ఎంచుకోండి';

  @override
  String get txn_updated_online => 'లావాదేవీ నవీకరించబడింది!';

  @override
  String get txn_updated_offline =>
      'లావాదేవీ స్థానికంగా నవీకరించబడింది! (ఆన్‌లైన్‌లోకి వచ్చినప్పుడు సమకాలీకరించబడుతుంది)';

  @override
  String get txn_saved_online => 'లావాదేవీ సేవ్ చేయబడింది!';

  @override
  String get txn_saved_offline =>
      'లావాదేవీ స్థానికంగా సేవ్ చేయబడింది! (ఆన్‌లైన్‌లోకి వచ్చినప్పుడు సమకాలీకరించబడుతుంది)';

  @override
  String get txn_save_failed =>
      'సేవ్ చేయడం విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get cat_create_title => 'వర్గాన్ని సృష్టించండి';

  @override
  String get cat_add_custom_expense => 'కస్టమ్ ఖర్చు వర్గాన్ని జోడించండి';

  @override
  String get cat_add_custom_income => 'కస్టమ్ ఆదాయ వర్గాన్ని జోడించండి';

  @override
  String get cat_preview_default => 'వర్గం ప్రివ్యూ';

  @override
  String get cat_expense_custom_subtitle => 'ఖర్చు • కస్టమ్ వర్గం';

  @override
  String get cat_income_custom_subtitle => 'ఆదాయం • కస్టమ్ వర్గం';

  @override
  String get cat_preview_badge => 'ప్రివ్యూ';

  @override
  String get cat_name_label => 'వర్గం పేరు';

  @override
  String get cat_name_hint => 'ఉదా., స్టార్‌బక్స్, పుస్తకాలు, జిమ్';

  @override
  String get cat_color_label => 'వర్గం రంగు';

  @override
  String get cat_choose_icon_label => 'ఐకాన్‌ను ఎంచుకోండి';

  @override
  String get cat_save_button => 'వర్గాన్ని సేవ్ చేయండి';

  @override
  String cat_added_success(String name) {
    return 'వర్గం \"$name\" జోడించబడింది';
  }

  @override
  String get detail_appbar_title => 'లావాదేవీ వివరాలు';

  @override
  String get detail_subtitle_income => 'ఆదాయం • Buddyలో నమోదు చేయబడింది';

  @override
  String get detail_subtitle_expense => 'ఖర్చు • Buddyలో నమోదు చేయబడింది';

  @override
  String get detail_badge_auto => 'ఆటో';

  @override
  String get detail_total_income_received => 'స్వీకరించిన మొత్తం ఆదాయం';

  @override
  String get detail_total_amount_spent => 'ఖర్చు చేసిన మొత్తం';

  @override
  String get detail_recorded_in_buddy => 'Buddyలో నమోదు చేయబడింది';

  @override
  String get detail_meta_time_label => 'సమయం';

  @override
  String get detail_meta_time_subvalue => 'నమోదు చేసిన సమయం';

  @override
  String get detail_meta_category_subvalue => 'వర్గీకరణ';

  @override
  String get detail_meta_id_label => 'లావాదేవీ ID';

  @override
  String get detail_meta_id_subvalue => 'సిస్టమ్ రిఫరెన్స్';

  @override
  String get detail_entry_source_header => 'ఎంట్రీ మూలం';

  @override
  String get detail_source_manual_name => 'మాన్యువల్ ఎంట్రీ';

  @override
  String get detail_source_manual_sub => 'Buddyలో మాన్యువల్‌గా సృష్టించబడింది';

  @override
  String get detail_source_manual_badge => 'మాన్యువల్';

  @override
  String get detail_source_bank_sms => 'బ్యాంక్ SMS';

  @override
  String get detail_source_smart_auto => 'స్మార్ట్ ఆటో-డిటెక్షన్';

  @override
  String get detail_source_auto_payment => 'ఆటో-డిటెక్ట్ చేయబడిన చెల్లింపు';

  @override
  String get detail_source_auto_bank_alert =>
      'ఆటో-డిటెక్ట్ చేయబడిన బ్యాంక్ అలర్ట్';

  @override
  String get detail_source_smart_sms => 'స్మార్ట్ SMS గుర్తింపు';

  @override
  String get detail_source_auto_sms => 'SMS ద్వారా ఆటో-డిటెక్ట్ చేయబడింది';

  @override
  String get detail_source_auto_generic => 'ఆటో-డిటెక్ట్ చేయబడింది';

  @override
  String get detail_source_auto_app => 'ఆటో-డిటెక్ట్ చేయబడిన అప్లికేషన్';

  @override
  String get detail_source_auto_card => 'ఆటో-డిటెక్ట్ చేయబడిన కార్డ్/చెల్లింపు';

  @override
  String get detail_notes_and_remarks => 'నోట్స్ & రిమార్క్స్';

  @override
  String get detail_open_receipt => 'రసీదును తెరవండి';

  @override
  String get detail_sheet_title => 'రసీదు & ఎగుమతి';

  @override
  String get detail_sheet_subtitle => 'డిజిటల్ PDF స్టేట్‌మెంట్ సిద్ధంగా ఉంది';

  @override
  String get detail_action_open_title => 'పత్రాన్ని తెరవండి';

  @override
  String get detail_action_open_sub =>
      'మీ పరికరంలో హై-రిజల్యూషన్ రసీదును చూడండి';

  @override
  String get detail_action_share_title => 'PDF రసీదును భాగస్వామ్యం చేయండి';

  @override
  String get detail_action_share_sub =>
      'WhatsApp, Mail, Telegram లేదా AirDrop ద్వారా పంపండి';

  @override
  String get detail_action_print_title => 'రసీదును ప్రింట్ చేయండి';

  @override
  String get detail_action_print_sub =>
      'కనెక్ట్ చేయబడిన వైర్‌లెస్ ప్రింటర్‌కు పంపండి';

  @override
  String get detail_delete_title => 'లావాదేవీని తొలగించాలా?';

  @override
  String get detail_delete_confirm =>
      'మీరు ఖచ్చితంగా ఈ లావాదేవీని తొలగించాలనుకుంటున్నారా? ఈ చర్యను వెనక్కి తీసుకోలేరు.';

  @override
  String detail_pdf_error(String error) {
    return 'PDF రూపొందించడంలో లోపం: $error';
  }

  @override
  String get filtered_title_all => 'అన్ని లావాదేవీలు';

  @override
  String get filtered_title_income => 'ఆదాయ లావాదేవీలు';

  @override
  String get filtered_title_expense => 'ఖర్చు లావాదేవీలు';

  @override
  String get filtered_toggle_today => 'ఈరోజు';

  @override
  String get filtered_toggle_this_month => 'ఈ నెల';

  @override
  String get filtered_total_label => 'మొత్తం';

  @override
  String get filtered_empty_all => 'ఎలాంటి లావాదేవీలు లేవు';

  @override
  String get filtered_empty_income => 'ఆదాయ లావాదేవీలు ఏవీ లేవు';

  @override
  String get filtered_empty_expense => 'ఖర్చు లావాదేవీలు ఏవీ లేవు';

  @override
  String filtered_empty_for_date(String date) {
    return '$date కొరకు';
  }

  @override
  String get stats_appbar_title => 'గణాంకాలు';

  @override
  String get stats_pdf_no_txns => 'ఈ కాలానికి ఎలాంటి లావాదేవీలు కనుగొనబడలేదు';

  @override
  String get stats_report_daily => 'రోజువారీ నివేదిక';

  @override
  String get stats_report_weekly => 'వారపు నివేదిక';

  @override
  String get stats_report_monthly => 'నెలవారీ నివేదిక';

  @override
  String get stats_report_yearly => 'వార్షిక నివేదిక';

  @override
  String get stats_report_ready => 'నివేదిక సిద్ధంగా ఉంది';

  @override
  String get stats_pdf_open => 'PDFని తెరవండి';

  @override
  String get stats_pdf_share => 'PDFని భాగస్వామ్యం చేయండి';

  @override
  String get stats_pdf_print => 'PDFని ప్రింట్ చేయండి';

  @override
  String get stats_picker_select_day => 'రోజును ఎంచుకోండి';

  @override
  String get stats_picker_select_week => 'వారాన్ని ఎంచుకోండి';

  @override
  String get stats_picker_select_month => 'నెలను ఎంచుకోండి';

  @override
  String get stats_picker_select_year => 'సంవత్సరాన్ని ఎంచుకోండి';

  @override
  String get stats_this_week => 'ఈ వారం';

  @override
  String get stats_last_week => 'గత వారం';

  @override
  String get stats_period_day => 'రోజు';

  @override
  String get stats_period_week => 'వారం';

  @override
  String get stats_period_month => 'నెల';

  @override
  String get stats_period_year => 'సంవత్సరం';

  @override
  String get stats_mode_chart => 'చార్ట్';

  @override
  String get stats_mode_calendar => 'క్యాలెండర్';

  @override
  String get stats_total_spent => 'మొత్తం ఖర్చు';

  @override
  String get stats_total_earned => 'మొత్తం ఆదాయం';

  @override
  String stats_pct_of_total(String pct) {
    return 'మొత్తంలో $pct%';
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
      other: '$countString వర్గాలు',
      one: '1 వర్గం',
    );
    return '$_temp0';
  }

  @override
  String get stats_compare_yesterday => 'నిన్న';

  @override
  String get stats_compare_last_week => 'గత వారం';

  @override
  String get stats_compare_last_month => 'గత నెల';

  @override
  String get stats_compare_last_year => 'గత సంవత్సరం';

  @override
  String stats_reset_filter(String name) {
    return 'రీసెట్ చేయండి: $name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '$periodతో పోలిస్తే $pct%';
  }

  @override
  String get stats_tap_slice_to_filter =>
      'ఫిల్టర్ చేయడానికి ఏదైనా భాగాన్ని ట్యాప్ చేయండి';

  @override
  String get stats_no_txns_today => 'ఈరోజు ఎలాంటి లావాదేవీలు నమోదు కాలేదు';

  @override
  String stats_nothing_recorded(String range) {
    return '$range కొరకు ఏదీ నమోదు కాలేదు';
  }

  @override
  String get stats_category_breakdown => 'వర్గాల వివరాలు';

  @override
  String get stats_reset => 'రీసెట్';

  @override
  String get stats_peak_none => 'ఏదీ లేదు';

  @override
  String get stats_avg_txn => 'సగటు / లావాదేవీ';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ఈరోజు $countString లావాదేవీలు',
      one: 'ఈరోజు 1 లావాదేవీ',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => 'నెలవారీ సగటు';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString సక్రియ నెలలు',
      one: '1 సక్రియ నెల',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => 'రోజువారీ సగటు';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString సక్రియ రోజులు',
      one: '1 సక్రియ రోజు',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => 'గరిష్ట ఖర్చు';

  @override
  String get stats_peak_income => 'గరిష్ట ఆదాయం';

  @override
  String stats_peak_label(String label) {
    return 'గరిష్టం · $label';
  }

  @override
  String get stats_no_activity => 'ఎలాంటి కార్యాచరణ లేదు';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString లావాదేవీలు',
      one: '1 లావాదేవీ',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => 'ఇక్కడ ఎలాంటి ఖర్చులు లేవు';

  @override
  String get stats_empty_title_income => 'ఇక్కడ ఎలాంటి ఆదాయం లేదు';

  @override
  String get stats_empty_sub =>
      'మరొక కాలాన్ని వీక్షించడానికి పైన ఉన్న బాణాలను ఉపయోగించండి.';

  @override
  String get stats_no_txns_found => 'ఎలాంటి లావాదేవీలు కనుగొనబడలేదు.';

  @override
  String get debt_snack_separate_on =>
      'విడిగా మోడ్: అప్పుల బకాయిలు మీ ప్రధాన వాలెట్ బ్యాలెన్స్‌ను ప్రభావితం చేయవు';

  @override
  String get debt_snack_separate_off =>
      'ఉమ్మడి మోడ్: అప్పుల బకాయిలు మీ ప్రధాన వాలెట్ బ్యాలెన్స్‌కు జోడించబడతాయి';

  @override
  String get debt_title => 'అప్పులు తీసుకోవడం & ఇవ్వడం';

  @override
  String get debt_subtitle =>
      'స్నేహితుల బకాయిలు, అప్పులు & తిరిగి చెల్లింపులను ట్రాక్ చేయండి';

  @override
  String get debt_separate_toggle => 'విడిగా';

  @override
  String get debt_hero_net_balance => 'నికర బ్యాలెన్స్';

  @override
  String get debt_hero_to_receive_lent => 'రావలసినవి (ఇచ్చినవి)';

  @override
  String get debt_hero_to_pay_borrowed => 'చెల్లించాల్సినవి (తీసుకున్నవి)';

  @override
  String get debt_hero_all_settled => 'అన్నీ పరిష్కరించబడ్డాయి';

  @override
  String get debt_hero_you_are_owed_net => 'మీకు రావలసిన నికర బకాయి';

  @override
  String get debt_hero_you_owe_net => 'మీరు చెల్లించాల్సిన నికర బకాయి';

  @override
  String get debt_hero_no_pending_dues => 'ఎలాంటి బకాయిలు లేవు';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'రావలసినవి $countString బాకీలు ఉన్నాయి',
      one: 'రావలసినది 1 బాకీ ఉంది',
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
      other: 'చెల్లించాల్సినవి $countString బాకీలు ఉన్నాయి',
      one: 'చెల్లించాల్సింది 1 బాకీ ఉంది',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => 'రావలసినవి';

  @override
  String get debt_tab_to_pay => 'చెల్లించాల్సినవి';

  @override
  String get debt_sync_dialog_title => 'బకాయిలను విడిగా ఉంచాలా?';

  @override
  String get debt_sync_dialog_subtitle =>
      'వ్యక్తిగత అప్పుల డబ్బు మీ ప్రధాన వాలెట్ బ్యాలెన్స్‌ను మార్చాలో లేదో ఎంచుకోండి.';

  @override
  String get debt_sync_keep_separate => 'విడిగా ఉంచండి';

  @override
  String get debt_sync_on_desc => 'ఆన్: బకాయిలు ఈ ట్యాబ్‌లో మాత్రమే ఉంటాయి';

  @override
  String get debt_sync_off_desc =>
      'ఆఫ్ (డిఫాల్ట్): బకాయిలు మీ వాలెట్ బ్యాలెన్స్‌తో కలుపబడతాయి';

  @override
  String get debt_sync_bullet1_title => 'ఆఫ్‌లో ఉన్నప్పుడు (డిఫాల్ట్ — ఉమ్మడి)';

  @override
  String get debt_sync_bullet1_desc =>
      'స్నేహితులు మీకు ఇవ్వాల్సిన డబ్బు మీ మొత్తం బ్యాలెన్స్‌కు జోడించబడుతుంది. మీరు ఇతరులకు ఇవ్వాల్సిన డబ్బు తీసివేయబడుతుంది. రెండూ హోమ్ మరియు గణాంకాలలో ప్రతిబింబిస్తాయి.';

  @override
  String get debt_sync_bullet2_title => 'ఆన్‌లో ఉన్నప్పుడు (విడిగా)';

  @override
  String get debt_sync_bullet2_desc =>
      'అప్పులు తీసుకోవడం & ఇవ్వడం ఈ ట్యాబ్‌లో మాత్రమే ఉంటాయి. మీ ప్రధాన వాలెట్ బ్యాలెన్స్ మరియు గణాంకాలు స్నేహితుల బకాయిలను పూర్తిగా విస్మరిస్తాయి.';

  @override
  String get debt_sync_bullet3_title => 'మీ ఖాతాలో సేవ్ చేయబడింది';

  @override
  String get debt_sync_bullet3_desc =>
      'యాప్ రీస్టార్ట్ చేసినా లేదా మళ్లీ ఇన్‌స్టాల్ చేసినా మీ ఎంపిక ఆటోమేటిక్‌గా గుర్తుంచుకోబడుతుంది.';

  @override
  String get debt_sync_got_it => 'అర్థమైంది';

  @override
  String get debt_status_all => 'అన్నీ';

  @override
  String get debt_status_pending => 'పెండింగ్‌లో ఉన్నవి';

  @override
  String get debt_status_settled => 'పరిష్కరించబడినవి';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return 'సమయానికి చెల్లించబడింది ($date)';
  }

  @override
  String get debt_status_paid_on_time => 'సమయానికి చెల్లించబడింది';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return '$days రోజులు ఆలస్యంగా చెల్లించబడింది ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return '$days రోజులు ఆలస్యంగా చెల్లించబడింది';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return '$dateన పరిష్కరించబడింది';
  }

  @override
  String get debt_status_settled_alone => 'పరిష్కరించబడింది';

  @override
  String get debt_status_due_today => 'ఈరోజే గడువు!';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రోజుల గడువు ముగిసింది',
      one: '1 రోజు గడువు ముగిసింది',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => 'రేపు గడువు';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రోజుల్లో చెల్లించాలి',
      one: '1 రోజులో చెల్లించాలి',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => 'స్నేహితుడు (అప్పు ఇచ్చాను)';

  @override
  String get debt_fallback_friend_borrowed => 'స్నేహితుడు (అప్పు తీసుకున్నాను)';

  @override
  String debt_given_on_date(String date) {
    return '$dateన ఇవ్వబడింది';
  }

  @override
  String debt_taken_on_date(String date) {
    return '$dateన తీసుకోబడింది';
  }

  @override
  String get debt_repayment_progress => 'తిరిగి చెల్లింపు పురోగతి';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '$percent% • $totalలో $paid చెల్లించబడింది';
  }

  @override
  String debt_repay_date(String date) {
    return 'తిరిగి చెల్లింపు: $date';
  }

  @override
  String get debt_action_remind => 'గుర్తు చేయండి';

  @override
  String get debt_action_settle => 'పరిష్కరించండి';

  @override
  String get debt_action_repay => 'తిరిగి చెల్లించండి';

  @override
  String get debt_action_reopen => 'మళ్లీ తెరవండి';

  @override
  String get debt_empty_filtered_title => 'సరిపోలే రికార్డులు ఏవీ లేవు';

  @override
  String get debt_empty_title => 'ఇంకా ఎలాంటి అప్పు రికార్డులు లేవు';

  @override
  String get debt_empty_filtered_subtitle =>
      'పైన వేరే ఫిల్టర్‌ని ఎంచుకోవడానికి ప్రయత్నించండి';

  @override
  String get debt_empty_subtitle =>
      'స్నేహితులకు అప్పు ఇవ్వడం లేదా మీరు ఇవ్వాల్సిన మొత్తాలను ట్రాక్ చేయండి.\nస్వయంచాలక ఖర్చు & ఆదాయ ట్రాకింగ్ అంతర్నిర్మితంగా ఉంది!';

  @override
  String get debt_empty_show_all => 'అన్ని రికార్డులను చూపించండి';

  @override
  String get debt_empty_add_first => 'మొదటి రికార్డును జోడించండి';

  @override
  String get debt_tab_lent => 'ఇచ్చినవి';

  @override
  String get debt_tab_borrowed => 'తీసుకున్నవి';

  @override
  String get debt_sheet_edit_title => 'బాకీ రికార్డును సవరించండి';

  @override
  String get debt_sheet_new_lent_title => 'కొత్తగా ఇచ్చిన అప్పు రికార్డు';

  @override
  String get debt_sheet_new_borrow_title => 'కొత్తగా తీసుకున్న అప్పు రికార్డు';

  @override
  String get debt_sheet_lent_sub =>
      'తరువాత తీసుకోవడానికి ఇచ్చిన డబ్బును నమోదు చేయండి';

  @override
  String get debt_sheet_borrow_sub =>
      'తరువాత తిరిగి చెల్లించడానికి తీసుకున్న డబ్బును నమోదు చేయండి';

  @override
  String get debt_contact_select_title => 'గత పరిచయాన్ని ఎంచుకోండి';

  @override
  String get debt_contact_search_hint => 'పరిచయం పేరును శోధించండి...';

  @override
  String get debt_contact_empty => 'పరిచయాలు ఏవీ కనుగొనబడలేదు';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count బాకీ రికార్డులు',
      one: '1 బాకీ రికార్డు',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => 'తిరిగి చెల్లింపు తేదీ';

  @override
  String get debt_date_lent => 'అప్పు ఇచ్చిన తేదీ';

  @override
  String get debt_date_borrowed => 'అప్పు తీసుకున్న తేదీ';

  @override
  String get debt_error_enter_valid_amount =>
      'దయచేసి సరైన మొత్తాన్ని నమోదు చేయండి';

  @override
  String get debt_error_enter_contact => 'దయచేసి పరిచయం పేరును నమోదు చేయండి';

  @override
  String get debt_snack_updated_offline =>
      'రికార్డు స్థానికంగా నవీకరించబడింది (ఆఫ్‌లైన్)';

  @override
  String get debt_snack_saved_offline =>
      'రికార్డు స్థానికంగా సేవ్ చేయబడింది (ఆఫ్‌లైన్)';

  @override
  String get debt_snack_updated => 'రికార్డు నవీకరించబడింది!';

  @override
  String get debt_snack_lent_saved => 'ఇచ్చిన అప్పు రికార్డు సేవ్ చేయబడింది!';

  @override
  String get debt_snack_borrow_saved =>
      'తీసుకున్న అప్పు రికార్డు సేవ్ చేయబడింది!';

  @override
  String debt_snack_save_failed(String error) {
    return 'సేవ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get debt_error_enter_amount => 'దయచేసి మొత్తాన్ని నమోదు చేయండి';

  @override
  String get debt_error_enter_valid_number =>
      'దయచేసి సరైన సంఖ్యను నమోదు చేయండి';

  @override
  String get debt_amount_label => 'మొత్తం';

  @override
  String get debt_contact_hint_lent => 'ఉదా., రాహుల్, ప్రియ...';

  @override
  String get debt_contact_hint_borrow => 'ఉదా., రాహుల్, ప్రియ...';

  @override
  String get debt_error_contact_required => 'పరిచయం పేరు అవసరం';

  @override
  String get debt_contact_recent_label => 'ఇటీవలి పరిచయాలు';

  @override
  String get debt_contact_suggestions_label => 'సూచించబడిన పరిచయాలు';

  @override
  String debt_contact_more_count(int count) {
    return '+$count మరిన్ని';
  }

  @override
  String get debt_timeline_title => 'గడువు కాలక్రమం';

  @override
  String get debt_timeline_overdue => 'గడువు ముగిసింది';

  @override
  String debt_timeline_days_remaining(int days) {
    return '$days రోజులు మిగిలి ఉన్నాయి';
  }

  @override
  String debt_timeline_in_days(int days) {
    return '$days రోజుల్లో';
  }

  @override
  String get debt_quick_3_days => '3 రోజులు';

  @override
  String get debt_quick_1_week => '1 వారం';

  @override
  String get debt_quick_2_weeks => '2 వారాలు';

  @override
  String get debt_quick_1_month => '1 నెల';

  @override
  String get debt_urgency_flexible => 'ఫ్లెక్సిబుల్';

  @override
  String get debt_urgency_normal => 'సాధారణ';

  @override
  String get debt_urgency_strict => 'ఖచ్చితమైనది';

  @override
  String get debt_note_hint => 'గమనికను జోడించండి (ఐచ్ఛికం)...';

  @override
  String get debt_remind_switch_label =>
      'తిరిగి చెల్లింపు తేదీన నాకు గుర్తు చేయండి';

  @override
  String get debt_btn_update => 'రికార్డును నవీకరించండి';

  @override
  String get debt_btn_save_lent => 'ఇచ్చిన అప్పును సేవ్ చేయండి';

  @override
  String get debt_btn_save_borrow => 'తీసుకున్న అప్పును సేవ్ చేయండి';

  @override
  String debt_reminder_subject(String amount) {
    return 'స్నేహపూర్వక తిరిగి చెల్లింపు రిమైండర్ ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return 'నమస్తే $name,\n\nబాగున్నారా! $dateన తీసుకున్న $amountకు సంబంధించిన ఒక స్నేహపూర్వక రిమైండర్.\nమనం మాట్లాడుకున్న ప్రకారం, తిరిగి చెల్లించాల్సిన తేదీ $dueDate.\n\nమీకు వీలైనప్పుడు బదిలీ చేయగలరు. ధన్యవాదాలు!';
  }

  @override
  String debt_snack_share_failed(String error) {
    return 'షేర్ తెరవడం విఫలమైంది: $error';
  }

  @override
  String get debt_settle_title_lent => 'ఇచ్చిన మొత్తాన్ని పరిష్కరించండి';

  @override
  String get debt_settle_title_borrow => 'తీసుకున్న మొత్తాన్ని పరిష్కరించండి';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • మిగిలినది: $remaining';
  }

  @override
  String get debt_settle_prompt_lent => 'ఎంత మొత్తం తిరిగి స్వీకరించబడింది?';

  @override
  String get debt_settle_prompt_borrow => 'ఎంత మొత్తం తిరిగి చెల్లించబడింది?';

  @override
  String get debt_settle_full_chip => 'పూర్తి మొత్తం';

  @override
  String get debt_settle_note_hint => 'పరిష్కార గమనిక (ఐచ్ఛికం)...';

  @override
  String get debt_settle_label_settling => 'పరిష్కరిస్తున్నది';

  @override
  String get debt_settle_label_fully_settled => 'పూర్తిగా పరిష్కరించబడింది';

  @override
  String get debt_settle_label_remaining => 'మిగిలిన బకాయి';

  @override
  String get debt_settle_value_done => 'పూర్తయింది';

  @override
  String get debt_settle_record_as_income =>
      'ఆదాయ లావాదేవీగా కూడా రికార్డ్ చేయండి';

  @override
  String get debt_settle_record_as_expense =>
      'ఖర్చు లావాదేవీగా కూడా రికార్డ్ చేయండి';

  @override
  String get debt_snack_fully_settled => 'బాకీ పూర్తిగా పరిష్కరించబడింది!';

  @override
  String debt_snack_partial_payment(String amount) {
    return '$amount పాక్షిక చెల్లింపు నమోదు చేయబడింది.';
  }

  @override
  String get debt_btn_confirm_full_settlement =>
      'పూర్తి పరిష్కారాన్ని నిర్ధారించండి';

  @override
  String get debt_btn_confirm_full_repayment =>
      'పూర్తి తిరిగి చెల్లింపును నిర్ధారించండి';

  @override
  String get debt_btn_record_partial_settlement =>
      'పాక్షిక పరిష్కారాన్ని నమోదు చేయండి';

  @override
  String get debt_btn_record_partial_repayment =>
      'పాక్షిక చెల్లింపును నమోదు చేయండి';

  @override
  String get debt_snack_reopened => 'బాకీ రికార్డు మళ్లీ తెరవబడింది';

  @override
  String get debt_detail_title => 'బాకీ వివరాలు';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • ఇచ్చిన అప్పు';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • తీసుకున్న అప్పు';
  }

  @override
  String get debt_detail_direction_lent => 'ఇచ్చిన అప్పు';

  @override
  String get debt_detail_direction_borrowed => 'తీసుకున్న అప్పు';

  @override
  String get debt_detail_amount_fully_settled => 'పూర్తిగా పరిష్కరించబడింది';

  @override
  String get debt_detail_amount_remaining => 'మిగిలినది';

  @override
  String get debt_detail_amount_to_receive => 'రావలసినది';

  @override
  String get debt_detail_amount_to_repay => 'చెల్లించాల్సింది';

  @override
  String debt_detail_of_original(String amount) {
    return 'మొత్తం $amountలో';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return 'చెల్లించినది: $amount ($percent%)';
  }

  @override
  String get debt_detail_100_repaid => '100% చెల్లించబడింది';

  @override
  String debt_detail_left_amount(String amount) {
    return 'మిగిలినది: $amount';
  }

  @override
  String get debt_detail_meta_initiated => 'ప్రారంభించిన తేదీ';

  @override
  String debt_detail_repaid_on(String date) {
    return 'చెల్లించిన తేదీ: $date';
  }

  @override
  String get debt_detail_settled => 'పరిష్కరించబడింది';

  @override
  String get debt_detail_due_today => 'ఈరోజే గడువు';

  @override
  String debt_detail_days_overdue(num days) {
    return '$days రోజులు గడువు ముగిసింది';
  }

  @override
  String debt_detail_in_days(num days) {
    return '$days రోజుల్లో';
  }

  @override
  String get debt_detail_notif_active => 'నోటిఫికేషన్ రిమైండర్ ఆన్‌లో ఉంది';

  @override
  String get debt_detail_note_label => 'గమనిక';

  @override
  String debt_detail_history_title(int count) {
    return 'పరిష్కార చరిత్ర ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return 'మొత్తం: +$amount';
  }

  @override
  String get debt_settlement_note_full => 'పూర్తి పరిష్కారం';

  @override
  String get debt_settlement_note_partial => 'పాక్షిక చెల్లింపు';

  @override
  String get debt_btn_record_settlement => 'పరిష్కారాన్ని నమోదు చేయండి';

  @override
  String get debt_btn_record_repayment => 'తిరిగి చెల్లింపును నమోదు చేయండి';

  @override
  String get debt_btn_send_whatsapp => 'WhatsApp రిమైండర్ పంపండి';

  @override
  String get debt_btn_reopen => 'బాకీని మళ్లీ తెరవండి';

  @override
  String get debt_status_due_today_caps => 'ఈరోజే గడువు';

  @override
  String debt_status_overdue_days_abs(num days) {
    return '$days రోజుల గడువు ముగిసింది';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return 'పెండింగ్ • $days రోజుల్లో గడువు';
  }

  @override
  String get debt_delete_dialog_title => 'రికార్డును తొలగించాలా?';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return '$name ($amount) కోసం ఉన్న ఈ అప్పు రికార్డును మీరు ఖచ్చితంగా తొలగించాలనుకుంటున్నారా?';
  }

  @override
  String get debt_delete_linked_txn =>
      'అనుబంధిత ఖర్చు/ఆదాయ లావాదేవీని కూడా తొలగించండి';

  @override
  String get debt_snack_deleted => 'రికార్డు తొలగించబడింది';

  @override
  String get offline_banner_offline =>
      'మీరు ఆఫ్‌లైన్‌లో ఉన్నారు • స్థానికంగా పనిచేస్తున్నారు';

  @override
  String get offline_banner_online =>
      'తిరిగి ఆన్‌లైన్‌లోకి వచ్చారు • మార్పులను సమకాలీకరిస్తున్నారు';

  @override
  String get offline_banner_check => 'తనిఖీ చేయండి';

  @override
  String get currency_picker_title_existing => 'మీ దేశం & కరెన్సీని ఎంచుకోండి';

  @override
  String get currency_picker_title_normal => 'దేశం & కరెన్సీ';

  @override
  String get currency_picker_note_existing =>
      'Buddy ఇప్పుడు 195+ దేశాలకు మద్దతు ఇస్తుంది! డబ్బు చిహ్నాలు మరియు ఆటో-ట్రాకింగ్ మీ స్థానిక కరెన్సీకి సరిపోయేలా దయచేసి మీ దేశాన్ని ఎంచుకోండి. ఇప్పటికే ఉన్న లావాదేవీల మొత్తాలు మారవు.';

  @override
  String get currency_picker_note_normal =>
      'కరెన్సీని మార్చడం వలన ప్రదర్శన చిహ్నం మరియు ఆటో-ట్రాకింగ్ నియమాలు మాత్రమే అప్‌డేట్ అవుతాయి. మీ ఇప్పటికే ఉన్న లావాదేవీ మొత్తాలు మార్చబడవు.';

  @override
  String get currency_picker_search_hint => 'దేశం లేదా కరెన్సీని శోధించండి...';

  @override
  String get currency_picker_select_country => 'ఒక దేశాన్ని ఎంచుకోండి';

  @override
  String currency_picker_save(String flag, String code) {
    return 'సేవ్ చేయండి — $flag $code';
  }

  @override
  String get guest_modal_saved_google =>
      'Googleతో ఖాతా సేవ్ చేయబడింది! డేటా భద్రపరచబడింది.';

  @override
  String get guest_modal_merged_success =>
      'విజయవంతంగా విలీనం చేయబడింది! అన్ని గెస్ట్ డేటా సేవ్ చేయబడింది.';

  @override
  String get guest_modal_linked_google =>
      'Googleతో ఖాతా లింక్ చేయబడింది! డేటా భద్రపరచబడింది.';

  @override
  String get guest_modal_merged_guest_added =>
      'విజయవంతంగా విలీనం చేయబడింది! గెస్ట్ డేటా ఖాతాకు జోడించబడింది.';

  @override
  String get guest_modal_created_success =>
      'ఖాతా సృష్టించబడింది! మీ డేటా మొత్తం సేవ్ చేయబడింది.';

  @override
  String get guest_modal_signed_in_merged =>
      'సైన్ ఇన్ అయ్యారు! గెస్ట్ లావాదేవీలు ఖాతాలోకి విలీనం చేయబడ్డాయి.';

  @override
  String get guest_modal_existing_title => 'ఇప్పటికే ఉన్న ఖాతా కనుగొనబడింది';

  @override
  String guest_modal_existing_msg(String email) {
    return '$emailతో ఇప్పటికే ఒక ఖాతా ఉంది. మీరు మీ అన్ని గెస్ట్ లావాదేవీలను ఈ ఖాతాలోకి విలీనం చేయాలనుకుంటున్నారా?';
  }

  @override
  String get guest_modal_btn_merge => 'డేటాను విలీనం చేయండి';

  @override
  String get guest_modal_account_exists_title => 'ఖాతా ఇప్పటికే ఉంది';

  @override
  String guest_modal_account_exists_msg(String email) {
    return '$email కోసం ఇప్పటికే ఒక ఖాతా నమోదు చేయబడింది. మీరు సైన్ ఇన్ చేసి మీ గెస్ట్ డేటాను విలీనం చేయాలనుకుంటున్నారా?';
  }

  @override
  String get guest_modal_btn_signin_merge => 'సైన్ ఇన్ చేసి విలీనం చేయండి';

  @override
  String get guest_modal_header_save => 'మీ ఖాతాను సేవ్ చేసుకోండి';

  @override
  String get guest_modal_sub_preserve =>
      'మీ అన్ని లావాదేవీలను శాశ్వతంగా భద్రపరుచుకోండి';

  @override
  String get guest_modal_sub_merge =>
      'మీ గెస్ట్ డేటాను ఇప్పటికే ఉన్న ఖాతాలోకి విలీనం చేయండి';

  @override
  String get guest_modal_google_save => 'Googleతో సేవ్ చేయండి';

  @override
  String get guest_modal_google_signin =>
      'Googleతో సైన్ ఇన్ చేసి విలీనం చేయండి';

  @override
  String get guest_modal_divider_save => 'లేదా ఈమెయిల్‌తో సేవ్ చేయండి';

  @override
  String get guest_modal_divider_signin => 'లేదా ఈమెయిల్‌తో సైన్ ఇన్ చేయండి';

  @override
  String get guest_modal_btn_save_account => 'ఖాతాను సేవ్ చేయండి';

  @override
  String get guest_modal_btn_signin_merge_data =>
      'సైన్ ఇన్ చేసి డేటాను విలీనం చేయండి';

  @override
  String get guest_modal_loading_saving => 'ఖాతాను సేవ్ చేస్తోంది...';

  @override
  String get guest_modal_loading_merging => 'డేటాను విలీనం చేస్తోంది...';

  @override
  String get guest_modal_hint_password_create =>
      'పాస్‌వర్డ్‌ను సృష్టించండి (కనీసం 6 అక్షరాలు)';

  @override
  String get guest_modal_hint_password_enter =>
      'మీ ఖాతా పాస్‌వర్డ్‌ను నమోదు చేయండి';

  @override
  String get profile_action_loading => 'దయచేసి వేచి ఉండండి...';

  @override
  String get profile_action_loading_moment =>
      'దయచేసి కొద్దిసేపు వేచి ఉండండి...';

  @override
  String get profile_member_recent => 'ఇటీవల';

  @override
  String get profile_section_appearance => 'రూపురేఖలు';

  @override
  String get profile_section_help => 'సహాయం & మద్దతు';

  @override
  String get profile_rate_playstore => 'Play Storeలో మమ్మల్ని రేట్ చేయండి';

  @override
  String get profile_rate_playstore_sub =>
      'మీకు Buddy నచ్చితే, దయచేసి సమీక్ష రాయండి';

  @override
  String get profile_report_bug => 'బగ్‌ను నివేదించండి';

  @override
  String get profile_request_feature => 'ఫీచర్‌ను అభ్యర్థించండి';

  @override
  String get profile_buy_chai => 'నాకు ఒక ఛాయ్ తాగించండి';

  @override
  String get profile_privacy_policy => 'గోప్యతా విధానం';

  @override
  String get profile_terms => 'సేవా నిబంధనలు';

  @override
  String get profile_section_account => 'ఖాతా';

  @override
  String get profile_signin_save => 'సైన్ ఇన్ / ఖాతాను సేవ్ చేయండి';

  @override
  String get profile_signin_save_sub =>
      'మీ అన్ని గెస్ట్ డేటాను శాశ్వతంగా ఉంచండి';

  @override
  String get profile_logout => 'లాగ్ అవుట్';

  @override
  String get profile_delete_account => 'ఖాతాను తొలగించండి';

  @override
  String get profile_delete_account_sub => 'మీ డేటాను శాశ్వతంగా తీసివేస్తుంది';

  @override
  String get profile_guest_banner_title => 'మీ గెస్ట్ డేటాను సేవ్ చేసుకోండి';

  @override
  String get profile_guest_banner_sub =>
      'శాశ్వతంగా సమకాలీకరించడానికి సైన్ ఇన్ చేయండి లేదా ఖాతాను సృష్టించండి.';

  @override
  String get profile_guest_user => 'గెస్ట్ యూజర్';

  @override
  String get profile_add_name => 'మీ పేరును జోడించండి';

  @override
  String get profile_guest_signin_badge => 'సైన్ ఇన్';

  @override
  String get profile_guest_tap_save =>
      'సైన్ ఇన్ చేసి మీ లావాదేవీలను సేవ్ చేయడానికి ట్యాప్ చేయండి';

  @override
  String profile_member_since(String date) {
    return '$date నుండి సభ్యుడు';
  }

  @override
  String get profile_balance_this_month => 'ఈ నెల బ్యాలెన్స్';

  @override
  String get profile_income_chip => 'ఆదాయం';

  @override
  String get profile_expenses_chip => 'ఖర్చులు';

  @override
  String get profile_stat_top_category => 'అగ్ర వర్గం';

  @override
  String get profile_stat_saved => 'పొదుపు';

  @override
  String get profile_stat_transactions => 'లావాదేవీలు';

  @override
  String get profile_theme_system => 'సిస్టమ్';

  @override
  String get profile_theme_light => 'లైట్';

  @override
  String get profile_theme_dark => 'డార్క్';

  @override
  String get profile_name_updated => 'పేరు నవీకరించబడింది';

  @override
  String get profile_edit_name_title => 'పేరును సవరించండి';

  @override
  String get profile_edit_name_sub => 'మీ ప్రొఫైల్ పేరును మార్చండి';

  @override
  String get profile_edit_name_hint => 'మీ పేరును నమోదు చేయండి';

  @override
  String get profile_btn_cancel => 'రద్దు చేయండి';

  @override
  String get profile_btn_save => 'సేవ్ చేయండి';

  @override
  String get profile_logout_guest_title => 'గెస్ట్ సెషన్‌ను ముగించాలా?';

  @override
  String get profile_logout_guest_msg =>
      'మీరు ఖాతాను సేవ్ చేయకపోతే మీ డేటా మొత్తం కోల్పోతారు. కొనసాగించే ముందు సైన్ ఇన్ చేయాలని మేము సిఫార్సు చేస్తున్నాము.';

  @override
  String get profile_logout_guest_btn_delete =>
      'డేటాను తొలగించి లాగ్ అవుట్ అవ్వండి';

  @override
  String get profile_logout_guest_btn_save => 'ముందుగా ఖాతాను సేవ్ చేయండి';

  @override
  String get profile_logout_title => 'లాగ్ అవుట్ చేయాలా?';

  @override
  String get profile_logout_msg =>
      'మీరు మీ ఖాతా నుండి లాగ్ అవుట్ అవుతున్నారు. మీ డేటా క్లౌడ్‌లో సురక్షితంగా ఉంటుంది.';

  @override
  String get profile_action_clearing_guest => 'గెస్ట్ డేటాను తొలగిస్తోంది...';

  @override
  String get profile_action_logging_out => 'లాగ్ అవుట్ అవుతోంది...';

  @override
  String get profile_delete_title => 'ఖాతాను తొలగించాలా?';

  @override
  String get profile_delete_msg =>
      'ఇది మీ ఖాతాను మరియు మొత్తం అనుబంధిత డేటాను శాశ్వతంగా తొలగిస్తుంది.';

  @override
  String get profile_delete_btn_confirm => 'ఖాతాను తొలగించండి';

  @override
  String get profile_delete_cannot_undo => 'ఈ చర్యను వెనక్కి తీసుకోలేరు.';

  @override
  String get profile_action_deleting_account => 'ఖాతా తొలగించబడుతోంది...';

  @override
  String get profile_delete_success => 'ఖాతా విజయవంతంగా తొలగించబడింది';

  @override
  String get profile_verify_title => 'గుర్తింపును ధృవీకరించండి';

  @override
  String get profile_verify_msg =>
      'భద్రత కొరకు, దయచేసి ఖాతా తొలగింపును నిర్ధారించడానికి మీ గుర్తింపును ధృవీకరించండి.';

  @override
  String get profile_verify_btn_confirm => 'ధృవీకరించండి';

  @override
  String get profile_verify_cancelled => 'ధృవీకరణ రద్దు చేయబడింది';

  @override
  String get profile_action_verifying_google => 'Googleతో ధృవీకరిస్తోంది...';

  @override
  String get profile_verify_google_cancelled =>
      'Google ధృవీకరణ రద్దు చేయబడింది';

  @override
  String get profile_action_verifying_pwd => 'పాస్‌వర్డ్‌ను ధృవీకరిస్తోంది...';

  @override
  String get profile_verify_pwd_incorrect => 'తప్పుడు పాస్‌వర్డ్';

  @override
  String get profile_final_confirm_title => 'తుది నిర్ధారణ';

  @override
  String get profile_final_confirm_prefix =>
      'ఖాతా తొలగింపును నిర్ధారించడానికి ';

  @override
  String get profile_final_confirm_keyword => 'DELETE';

  @override
  String get profile_final_confirm_suffix => ' అని టైప్ చేయండి.';

  @override
  String get profile_final_confirm_btn => 'శాశ్వతంగా తొలగించండి';

  @override
  String get profile_pwd_confirm_title => 'పాస్‌వర్డ్‌ను నిర్ధారించండి';

  @override
  String get profile_pwd_confirm_msg =>
      'దయచేసి మీ ఖాతా పాస్‌వర్డ్‌ను నమోదు చేయండి';

  @override
  String get profile_pwd_confirm_hint => 'పాస్‌వర్డ్';

  @override
  String get profile_pwd_confirm_btn => 'నిర్ధారించండి';

  @override
  String profile_snack_error(String error) {
    return 'లోపం: $error';
  }

  @override
  String get feedback_err_play_store => 'Play Storeను తెరవడం సాధ్యం కాలేదు';

  @override
  String feedback_info_email_copied(String email) {
    return 'ఈమెయిల్ యాప్ ఏదీ కనుగొనబడలేదు. డెవలపర్ ఈమెయిల్ ($email) క్లిప్‌బోర్డ్‌కి కాపీ చేయబడింది!';
  }

  @override
  String support_snack_copied(String url) {
    return 'మద్దతు లింక్ క్లిప్‌బోర్డ్‌కి కాపీ చేయబడింది: $url';
  }

  @override
  String get support_prompt_title => 'Buddyని ఆస్వాదిస్తున్నారా?';

  @override
  String get support_prompt_msg =>
      'Buddy 100% ఉచితం మరియు ప్రకటనలు లేనిది. డెవలపర్‌కు ఒక ఛాయ్ తాగించడం లేదా సమీక్ష ఇవ్వడం ద్వారా మద్దతు ఇవ్వండి!';

  @override
  String get support_prompt_btn_chai => 'ఛాయ్ తాగించండి ☕';

  @override
  String get support_prompt_btn_rate => 'రేట్ చేయండి ★';

  @override
  String get support_prompt_btn_later => 'తరువాత';

  @override
  String legal_err_cannot_open(String label) {
    return '$label తెరవడం సాధ్యం కాలేదు';
  }

  @override
  String legal_err_opening(String label, String error) {
    return '$label తెరవడంలో లోపం: $error';
  }

  @override
  String get nav_home => 'హోమ్';

  @override
  String get nav_stats => 'గణాంకాలు';

  @override
  String get nav_debts => 'అప్పులు';

  @override
  String get nav_profile => 'ప్రొఫైల్';

  @override
  String csv_import_err_prefix(String error) {
    return 'దిగుమతి లోపం: $error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return 'దిగుమతి విఫలమైంది: $message';
  }

  @override
  String get csv_import_btn_keep_saved => 'దిగుమతి చేసిన వాటిని ఉంచండి';

  @override
  String get csv_import_btn_undo_now => 'ఇప్పుడే రద్దు చేయండి';

  @override
  String csv_import_undo_failed(String error) {
    return 'రద్దు చేయడం విఫలమైంది: $error';
  }

  @override
  String get csv_import_no_categories_type =>
      'ఈ రకానికి ఎలాంటి వర్గాలు అందుబాటులో లేవు';

  @override
  String get settings_btn_enable => 'ప్రారంభించండి';

  @override
  String get notif_action_yes => 'అవును';

  @override
  String get notif_action_no => 'కాదు';

  @override
  String notif_duplicate_big_text(int count) {
    return 'గత 24 గంటల్లో $count సారూప్య లావాదేవీ(లు) కనుగొనబడ్డాయి.\n\nఈ లావాదేవీని జోడించడానికి \"అవును\" లేదా విస్మరించడానికి \"కాదు\" పై ట్యాప్ చేయండి.';
  }

  @override
  String get notif_duplicate_big_title =>
      '⚠️ డూప్లికేట్ లావాదేవీని గుర్తించాము';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ డూప్లికేట్ లావాదేవీ';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) - $count సారూప్యమైనవి కనుగొనబడ్డాయి';
  }

  @override
  String get notif_added_big_text =>
      'మీ లావాదేవీ మీ ఖర్చు ట్రాకర్‌కు ఆటోమేటిక్‌గా జోడించబడింది.';

  @override
  String get notif_added_title => '✅ లావాదేవీ జోడించబడింది';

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
    return '📅 రాబోయేది: $person $amount ఇవ్వాలి';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 రాబోయేది: మీరు $personకి $amount చెల్లించాలి';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return '$person 2 రోజుల్లో $amount తిరిగి చెల్లించాల్సి ఉంది. మీరు రిమైండర్ పంపాలనుకోవచ్చు!';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return '$personకి మీ $amount తిరిగి చెల్లింపు 2 రోజుల్లో గడువు ముగుస్తుంది. ముందుగానే ప్లాన్ చేసుకోండి!';
  }

  @override
  String get notif_debt_advance_summary => '2 రోజుల్లో గడువు';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 ఈరోజు తిరిగి చెల్లింపు గడువు: $person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 ఈరోజు తిరిగి చెల్లింపు గడువు: $person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return '$person ఈరోజు $amount తిరిగి చెల్లించాల్సి ఉంది. వివరాలను చూడటానికి ట్యాప్ చేయండి!';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return 'ఈరోజు $personకి $amount తిరిగి చెల్లించాల్సిన నిర్ణీత తేదీ.';
  }

  @override
  String get notif_debt_due_summary_lend => 'రుణగ్రహీత తిరిగి చెల్లింపు గడువు';

  @override
  String get notif_debt_due_summary_borrow => 'రుణదాత తిరిగి చెల్లింపు గడువు';

  @override
  String csv_export_err_prefix(String error) {
    return 'ఎగుమతి లోపం: $error';
  }

  @override
  String get settings_snack_enable_buddy =>
      'నోటిఫికేషన్ యాక్సెస్ సెట్టింగ్‌లలో \"Buddy\"ని ప్రారంభించి, ఆపై తిరిగి రండి';

  @override
  String get pdf_receipt_income => 'ఆదాయ రసీదు';

  @override
  String get pdf_receipt_expense => 'ఖర్చు రసీదు';

  @override
  String pdf_receipt_number(String shortId) {
    return 'రసీదు #$shortId';
  }

  @override
  String get pdf_receipt_total_income => 'స్వీకరించిన మొత్తం ఆదాయం';

  @override
  String get pdf_receipt_total_expense => 'చెల్లించిన మొత్తం';

  @override
  String get pdf_receipt_verified =>
      '[సరే] Buddyలో ధృవీకరించబడి & నమోదు చేయబడింది';

  @override
  String get pdf_receipt_specs => 'లావాదేవీ వివరాలు';

  @override
  String get pdf_col_category => 'వర్గం';

  @override
  String get pdf_col_type => 'లావాదేవీ రకం';

  @override
  String get pdf_col_date => 'నమోదు చేసిన తేదీ';

  @override
  String get pdf_col_time => 'నమోదు చేసిన సమయం';

  @override
  String get pdf_col_entry_method => 'ఎంట్రీ విధానం';

  @override
  String get pdf_col_reference => 'అంతర్గత రిఫరెన్స్';

  @override
  String get pdf_notes_remarks => 'నోట్స్ & రిమార్క్స్';

  @override
  String get pdf_kpi_total_income => 'మొత్తం ఆదాయం';

  @override
  String get pdf_kpi_total_expense => 'మొత్తం ఖర్చు';

  @override
  String get pdf_kpi_net_balance => 'నికర బ్యాలెన్స్';

  @override
  String get pdf_kpi_savings_rate => 'పొదుపు రేటు';

  @override
  String pdf_itemized_log(int count) {
    return 'లావాదేవీల వివరణాత్మక లాగ్ ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return 'పేజీ $page / $total';
  }

  @override
  String get lang_picker_footer_note =>
      'కొన్ని అనువాదాలు మెషిన్-సహాయంతో చేయబడ్డాయి.';

  @override
  String get nav_home_short => 'హోమ్';

  @override
  String get nav_stats_short => 'గణాంకాలు';

  @override
  String get nav_debts_short => 'అప్పులు';

  @override
  String get nav_profile_short => 'ప్రొఫైల్';

  @override
  String get home_tab_balance_short => 'బ్యాలెన్స్';

  @override
  String get home_tab_income_short => 'ఆదాయం';

  @override
  String get home_tab_expense_short => 'ఖర్చు';

  @override
  String get type_income_short => 'ఆదాయం';

  @override
  String get type_expense_short => 'ఖర్చు';

  @override
  String get debt_tab_to_receive_short => 'రావలసినవి';

  @override
  String get debt_tab_to_pay_short => 'చెల్లించాల్సినవి';

  @override
  String get debt_tab_lent_short => 'ఇచ్చినవి';

  @override
  String get debt_tab_borrowed_short => 'తీసుకున్నవి';

  @override
  String get debt_status_all_short => 'అన్నీ';

  @override
  String get debt_status_pending_short => 'పెండింగ్‌లో ఉన్నవి';

  @override
  String get debt_status_settled_short => 'పరిష్కరించబడినవి';

  @override
  String get debt_urgency_flexible_short => 'ఫ్లెక్సిబుల్';

  @override
  String get debt_urgency_normal_short => 'సాధారణ';

  @override
  String get debt_urgency_strict_short => 'ఖచ్చితమైనది';

  @override
  String get common_save_short => 'సేవ్ చేయండి';

  @override
  String get common_cancel_short => 'రద్దు చేయండి';

  @override
  String get common_done_short => 'పూర్తయింది';

  @override
  String get txn_save_expense_short => 'ఖర్చును సేవ్ చేయండి';

  @override
  String get txn_save_income_short => 'ఆదాయాన్ని సేవ్ చేయండి';

  @override
  String get cat_save_button_short => 'వర్గాన్ని సేవ్ చేయండి';

  @override
  String get debt_btn_save_lent_short => 'ఇచ్చిన అప్పును సేవ్ చేయండి';

  @override
  String get debt_btn_save_borrow_short => 'తీసుకున్న అప్పును సేవ్ చేయండి';

  @override
  String get debt_btn_record_settlement_short => 'పరిష్కారాన్ని నమోదు చేయండి';

  @override
  String get guest_modal_google_save_short => 'Googleతో సేవ్ చేయండి';

  @override
  String get guest_modal_btn_save_account_short => 'ఖాతాను సేవ్ చేయండి';

  @override
  String get filtered_toggle_today_short => 'ఈరోజు';

  @override
  String get filtered_toggle_this_month_short => 'ఈ నెల';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return '$total వరుసలు చదవబడ్డాయి: $ready సిద్ధం, $duplicates నకిలీలు, $errors లోపాలు, $skipped దాటవేయబడినవి';
  }

  @override
  String get csv_import_reconciliation_tap_hint =>
      'దాటవేసిన వరుసలు మరియు కారణాలను చూడటానికి నొక్కండి';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return 'దాటవేసిన వరుసలు ($count)';
  }

  @override
  String get csv_import_skipped_blank => 'ఖాళీ వరుస';

  @override
  String get csv_import_skipped_summary => 'సారాంశం లేదా మొత్తం వరుస';

  @override
  String get csv_import_skipped_header => 'పునరావృత హెడర్ వరుస';

  @override
  String get csv_import_skipped_preamble => 'స్టేట్‌మెంట్ శీర్షిక పంక్తి';

  @override
  String get csv_import_skipped_transfer =>
      'బదిలీ (డిఫాల్ట్‌గా మినహాయించబడింది)';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count వరుసలకు వర్గం లేదు, Other గా దిగుమతి చేయబడతాయి',
      one: '1 వరుసకు వర్గం లేదు, Other గా దిగుమతి చేయబడుతుంది',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button =>
      'తిరస్కరించబడిన వరుసలను సేవ్ చేయండి';

  @override
  String get csv_import_save_rejected_button_short => 'తిరస్కరించినవి సేవ్';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return '$count తిరస్కరించబడిన వరుసలు Downloads లో $fileName గా సేవ్ చేయబడ్డాయి';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return 'ఈ $count వరుసలను ఖర్చుగా పరిగణించండి';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return '$count ఖర్చుగా';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return 'ఈ $count వరుసలను ఆదాయంగా పరిగణించండి';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return '$count ఆదాయంగా';
  }

  @override
  String get csv_import_no_transactions_found =>
      'ఈ ఫైల్‌లో లావాదేవీలు ఏవీ కనుగొనబడలేదు.';

  @override
  String get csv_import_unclosed_quote_banner =>
      'మూయని కోట్ గుర్తించబడింది. దిగుమతి చేసే ముందు లోపాల జాబితాను తనిఖీ చేయండి.';

  @override
  String get csv_import_intro_title => 'లావాదేవీలను దిగుమతి చేయండి';

  @override
  String get csv_import_intro_body =>
      'ఏదైనా బ్యాంక్/యాప్ CSV లేదా Buddy ఎగుమతితో పనిచేస్తుంది. Excel ఫైళ్ల కోసం ముందుగా Save As > CSV చేయండి.';

  @override
  String get csv_import_choose_file_btn => 'ఫైల్ ఎంచుకోండి';

  @override
  String get csv_import_download_sample_btn => 'నమూనా ఫైల్ డౌన్‌లోడ్ చేయండి';

  @override
  String csv_import_sample_saved(String fileName) {
    return 'నమూనా ఫైల్ $fileName గా సేవ్ చేయబడింది';
  }

  @override
  String get csv_import_reading_file => 'మీ ఫైల్ చదువుతోంది…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count లావాదేవీలు కనుగొనబడ్డాయి',
      one: '1 లావాదేవీ కనుగొనబడింది',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => 'సిద్ధంగా';

  @override
  String get csv_import_status_attention => 'పరిశీలన అవసరం';

  @override
  String get csv_import_status_attention_short => 'పరిశీలించు';

  @override
  String get csv_import_status_skipped => 'వదిలేసినవి';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return 'గుర్తించబడింది: $delimiter, $dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => 'కామా-వేరు';

  @override
  String get csv_import_delimiter_word_semicolon => 'సెమికోలన్-వేరు';

  @override
  String get csv_import_delimiter_word_tab => 'ట్యాబ్-వేరు';

  @override
  String get csv_import_delimiter_word_pipe => 'పైప్-వేరు';

  @override
  String get csv_import_date_word_dmy => 'రోజు/నెల/సంవత్సరం';

  @override
  String get csv_import_date_word_mdy => 'నెల/రోజు/సంవత్సరం';

  @override
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  ) {
    return '$sample అనేది $currentDate గా చదవబడుతోంది. $alternateDate కు మార్చాలా?';
  }

  @override
  String get csv_import_switch_btn => 'మార్చు';

  @override
  String get csv_import_keep_btn => 'అలాగే ఉంచు';

  @override
  String get csv_import_encoding_tie_question =>
      'సరైన టెక్స్ట్ శైలిని ఎంచుకోండి:';

  @override
  String get csv_import_match_title => 'నిలువు వరుసలను సరిపోల్చండి';

  @override
  String get csv_import_match_subtitle =>
      'మీ ఫైల్‌లోని ప్రతి నిలువు వరుసలో ఏముందో Buddyకి చెప్పండి.';

  @override
  String get csv_import_match_continue => 'సారాంశానికి కొనసాగండి';

  @override
  String csv_import_sample_values_label(String examples) {
    return 'నమూనాలు: $examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return 'ఇది $role';
  }

  @override
  String get csv_import_preview_top_title => 'లావాదేవీల ప్రివ్యూ';

  @override
  String get csv_import_see_all => 'అన్నీ చూడండి';

  @override
  String get csv_import_filter_all => 'అన్నీ';

  @override
  String get csv_import_zero_disabled_reason =>
      'దిగుమతికి సిద్ధమైన లావాదేవీలు లేవు';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count కొత్త వర్గాలు సృష్టించబడతాయి',
      one: '1 కొత్త వర్గం సృష్టించబడుతుంది',
      zero: 'అన్ని వర్గాలు సరిపోలాయి',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other => 'సరిపోలనివన్నీ \'Other\'లో ఉంచు';

  @override
  String get csv_import_put_all_other_short => 'అన్నీ Other';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఇప్పటికే Buddyలో ఉన్నాయి (వదిలేయబడ్డాయి)',
      one: '1 ఇప్పటికే Buddyలో ఉంది (వదిలేయబడింది)',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => 'లావాదేవీలు చూడండి';

  @override
  String get csv_import_overflow_not_right => 'సరిగ్గా చదవలేదా?';

  @override
  String get csv_import_advanced_title => 'అధునాతన ఎంపికలు';

  @override
  String get csv_import_fix_everything => 'సాధ్యమైనవన్నీ సరిచేయి';

  @override
  String get csv_import_fix_everything_short => 'అన్నీ సరిచేయి';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: '$fixed సమస్యలు పరిష్కరించబడ్డాయి',
      one: '1 సమస్య పరిష్కరించబడింది',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count వరుసల రకం తెలియదు',
      one: '1 వరుస రకం తెలియదు',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc =>
      'ఇవి ఖర్చో, ఆదాయమో లేక వదిలేయాలో ఎంచుకోండి.';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఆదాయ వరుసలలో రుణ మొత్తాలు ఉన్నాయి',
      one: '1 ఆదాయ వరుసలో రుణ మొత్తం ఉంది',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc => 'రుణ ఆదాయం సాధారణంగా ఖర్చు.';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count వరుసలలో తేదీలు చెల్లవు',
      one: '1 వరుసలో తేదీ చెల్లదు',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc =>
      'తేదీని ఎంచుకోండి, మునుపటి వరుస తేదీని వాడండి లేదా వదిలేయండి.';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count వరుసలలో మొత్తాలు చెల్లవు లేదా 0',
      one: '1 వరుసలో మొత్తం చెల్లదు లేదా 0',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc =>
      'మొత్తాలను ఊహించలేము. సవరించడానికి నొక్కండి లేదా వదిలేయండి.';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count వరుసలలో అదనపు నిలువు వరుసలు',
      one: '1 వరుసలో అదనపు నిలువు వరుసలు',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc =>
      'గమనికలలోని కామాల వల్ల అదనపు నిలువు వరుసలు రావచ్చు.';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count వరుసలలో మూయని కోట్లు ఉన్నాయి',
      one: '1 వరుసలో మూయని కోట్ ఉంది',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc =>
      'మూయని కోట్ అనేక పంక్తులను ఒకే వరుసలో కలపవచ్చు.';

  @override
  String get csv_import_action_expense => 'ఖర్చు';

  @override
  String get csv_import_action_income => 'ఆదాయం';

  @override
  String get csv_import_action_skip_these => 'వీటిని వదిలేయి';

  @override
  String get csv_import_action_treat_expense => 'ఖర్చుగా పరిగణించు';

  @override
  String get csv_import_action_pick_date => 'అన్నింటికీ తేదీ ఎంచుకో';

  @override
  String get csv_import_action_prev_date => 'మునుపటి సరైన తేదీని వాడు';

  @override
  String get csv_import_action_merge_note => 'అదనపు టెక్స్ట్‌ను గమనికలో చేర్చు';

  @override
  String get csv_import_action_skip_damaged => 'దెబ్బతిన్న భాగాన్ని వదిలేయి';

  @override
  String get csv_import_action_cancel_file => 'రద్దు చేసి ఫైల్ సరిచేయి';

  @override
  String get csv_import_action_keep_skipped => 'వదిలేసినట్లు ఉంచు';

  @override
  String get csv_import_action_as_expense => 'ఖర్చుగా దిగుమతి చేయి';

  @override
  String get csv_import_action_as_income => 'ఆదాయంగా దిగుమతి చేయి';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count చిన్న సర్దుబాట్లు',
      one: '1 చిన్న సర్దుబాటు',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count లావాదేవీ లేని పంక్తులు విస్మరించబడ్డాయి',
      one: '1 లావాదేవీ లేని పంక్తి విస్మరించబడింది',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => 'వరుసను సవరించు';

  @override
  String get csv_import_edit_save_include => 'సేవ్ చేసి చేర్చు';

  @override
  String get csv_import_edit_amount_error =>
      '0 కంటే ఎక్కువ మొత్తం నమోదు చేయండి';

  @override
  String get csv_import_sample_rows_hint =>
      'సవరించడానికి ఏదైనా వరుసపై నొక్కండి';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'చివరి దిగుమతి: $count లావాదేవీలు ($date)',
      one: 'చివరి దిగుమతి: 1 లావాదేవీ ($date)',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count మార్పులు సింక్ కోసం వేచి ఉన్నాయి',
      one: '1 మార్పు సింక్ కోసం వేచి ఉంది',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count సింక్';
  }

  @override
  String get auth_pending_sync_title => 'సింక్ కాని మార్పులు';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count మార్పులు ఇంకా సింక్ కాలేదు. సైన్ అవుట్ చేస్తే అవి పోవచ్చు.',
      one: '1 మార్పు ఇంకా సింక్ కాలేదు. సైన్ అవుట్ చేస్తే అది పోవచ్చు.',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => 'వేచి ఉండండి';

  @override
  String get auth_pending_sync_sign_out_anyway => 'అయినా సైన్ అవుట్ చేయండి';

  @override
  String get auth_pending_sync_delete_anyway => 'అయినా కొనసాగండి';

  @override
  String get draft_restored_hint => 'డ్రాఫ్ట్ పునరుద్ధరించబడింది';

  @override
  String get draft_discard_btn => 'విస్మరించు';

  @override
  String import_interrupted_title(int saved, int total) {
    return 'దిగుమతి ఆగిపోయింది: $total లో $saved సేవ్ అయ్యాయి';
  }

  @override
  String get import_interrupted_continue => 'కొనసాగించు';

  @override
  String get import_interrupted_undo => 'రద్దు చేయి';

  @override
  String get import_interrupted_keep => 'సేవ్ చేసినవి ఉంచు';

  @override
  String get import_limit_disabled_msg =>
      'CSV దిగుమతి తాత్కాలికంగా అందుబాటులో లేదు. దయచేసి తర్వాత మళ్ళీ ప్రయత్నించండి.';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return 'మరో దిగుమతి ప్రారంభించే ముందు $seconds సెకన్లు వేచి ఉండండి.';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return 'నేటి దిగుమతి పరిమితి ($used/$limit వరుసలు) పూర్తయింది. రేపటి కోసం పెండింగ్ దిగుమతిగా సేవ్ చేయాలా?';
  }

  @override
  String get import_limit_over_cap_title => 'పెద్ద దిగుమతిని విభజించండి';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return 'ఇప్పుడు $total లో $allowed వరుసలు మాత్రమే దిగుమతి చేయవచ్చు (నేడు $used/$dailyCap). ఇప్పుడు $allowed దిగుమతి చేసి $remaining పెండింగ్‌లో సేవ్ చేయాలా?';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return 'ఇప్పుడు $count దిగుమతి చేయి';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return 'పెండింగ్ సేవ్ ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return 'నేటి దిగుమతి కోటా: $limit లో $remaining మిగిలాయి';
  }

  @override
  String settings_pending_import_title(int count) {
    return 'పెండింగ్ CSV దిగుమతి ($count)';
  }

  @override
  String get settings_pending_import_subtitle =>
      'మిగిలిన వరుసలను కొనసాగించడానికి లేదా తొలగించడానికి నొక్కండి';

  @override
  String get settings_pending_import_resume => 'దిగుమతి కొనసాగించు';

  @override
  String get settings_pending_import_discard => 'విస్మరించు';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return 'మళ్ళీ ఎగుమతి చేసే ముందు $seconds సెకన్లు వేచి ఉండండి.';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return '$deleted అంశాలు తొలగించబడ్డాయి ($remaining తొలగించలేకపోయాము — మళ్ళీ ప్రయత్నించడానికి Undo నొక్కండి).';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return 'క్లౌడ్ పరిమితి చేరుకుంది. $saved సేవ్ అయ్యాయి; మిగిలినవి స్థానికంగా సురక్షితంగా ఉన్నాయి.';
  }

  @override
  String get windowed_loading_older_transactions =>
      'పాత లావాదేవీలు లోడ్ అవుతున్నాయి...';

  @override
  String get windowed_load_older_error =>
      'పాత లావాదేవీలను లోడ్ చేయడం సాధ్యం కాలేదు.';

  @override
  String get windowed_retry_btn => 'మళ్ళీ ప్రయత్నించండి';

  @override
  String get windowed_search_older_btn => 'పాత లావాదేవీలను వెతకండి';

  @override
  String get windowed_search_older_desc =>
      'ఇటీవలి వ్యవధికి ముందు జరిగిన లావాదేవీలను లోడ్ చేయండి.';

  @override
  String get windowed_full_export_warn_title =>
      'పూర్తి చరిత్రను ఎగుమతి చేయాలా?';

  @override
  String get windowed_full_export_warn_body =>
      'ఇటీవలి వ్యవధికి వెలుపల ఉన్న పాత లావాదేవీలు ఒకసారి లోడ్ అయి ఈ పరికరంలో క్యాష్ చేయబడతాయి.';

  @override
  String get windowed_full_export_confirm_btn => 'అన్నీ ఎగుమతి చేయండి';
}
