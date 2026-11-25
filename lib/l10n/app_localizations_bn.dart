// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => 'সংরক্ষণ করুন';

  @override
  String get common_cancel => 'বাতিল করুন';

  @override
  String get common_delete => 'মুছে ফেলুন';

  @override
  String get common_edit => 'সম্পাদনা করুন';

  @override
  String get common_done => 'সম্পন্ন';

  @override
  String get common_ok => 'ঠিক আছে';

  @override
  String get common_close => 'বন্ধ করুন';

  @override
  String get common_add => 'যোগ করুন';

  @override
  String get common_back => 'পেছনে যান';

  @override
  String get common_loading => 'লোড হচ্ছে…';

  @override
  String get common_error => 'কিছু ভুল হয়েছে। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get common_retry => 'আবার চেষ্টা করুন';

  @override
  String get common_confirm => 'নিশ্চিত করুন';

  @override
  String get lang_picker_title => 'ভাষা বেছে নিন';

  @override
  String get lang_picker_subtitle =>
      'আপনি সেটিংস থেকে যেকোনো সময় এটি পরিবর্তন করতে পারবেন।';

  @override
  String get lang_picker_continue => 'চালিয়ে যান';

  @override
  String get settings_language => 'ভাষা';

  @override
  String get settings_language_subtitle =>
      'অ্যাপের প্রদর্শনের ভাষা নির্বাচন করুন';

  @override
  String get settings_title => 'সেটিংস';

  @override
  String get settings_subtitle => 'Buddy-কে নিজের মতো সাজান';

  @override
  String get settings_chip_autodetect => 'অটো-ডিটেক্ট';

  @override
  String get settings_chip_on => 'চালু';

  @override
  String get settings_chip_off => 'বন্ধ';

  @override
  String get settings_chip_theme => 'থিম';

  @override
  String get settings_section_appearance => 'অ্যাপিয়ারেন্স';

  @override
  String get settings_section_currency_region => 'মুদ্রা ও অঞ্চল';

  @override
  String get settings_country_currency_title => 'দেশ ও মুদ্রা';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol  (শুধুমাত্র প্রদর্শনের জন্য — পরিমাণ রূপান্তরিত হয় না)';
  }

  @override
  String get settings_non_india_tip_active =>
      'স্বয়ংক্রিয় ট্র্যাকিংয়ের জন্য, আপনার ব্যাংক অ্যাপে লেনদেনের অ্যালার্ট চালু করুন। Buddy সেগুলো স্বয়ংক্রিয়ভাবে সনাক্ত করবে।';

  @override
  String get settings_non_india_tip_pending =>
      'আপনার দেশের জন্য স্বয়ংক্রিয় সনাক্তকরণ পর্যায়ক্রমে চালু হচ্ছে। আপাতত ম্যানুয়ালি লেনদেন যোগ করুন — প্রস্তুত হলে এটি সক্রিয় হবে।';

  @override
  String get settings_section_home_balance => 'হোম ব্যালেন্স';

  @override
  String get settings_home_balance_debts_title => 'ঋণ ও পাওনা অন্তর্ভুক্ত করুন';

  @override
  String get settings_home_balance_debts_sub_on =>
      'ঋণ আপনার মূল ব্যালেন্সে গণনা করা হয়';

  @override
  String get settings_home_balance_debts_sub_off =>
      'ঋণ আলাদাভাবে ট্র্যাক করা হয়';

  @override
  String get settings_section_smart_tracking => 'স্মার্ট ট্র্যাকিং';

  @override
  String get settings_smart_tracking_title => 'ব্যাংক নোটিফিকেশন ট্র্যাক করুন';

  @override
  String get settings_smart_tracking_subtitle =>
      'ইনকামিং লেনদেন স্বয়ংক্রিয়ভাবে রেকর্ড করুন';

  @override
  String get settings_battery_optimization_title =>
      'ব্যাটারি অপ্টিমাইজেশন নিষ্ক্রিয় করুন';

  @override
  String get settings_battery_optimization_subtitle =>
      'ব্যাকগ্রাউন্ডে ট্র্যাকিং নির্ভরযোগ্য রাখে';

  @override
  String get settings_autostart_title => 'অটোস্টার্ট অ্যাক্সেস চালু করুন';

  @override
  String get settings_autostart_subtitle =>
      'Vivo, Xiaomi, Oppo ও Samsung-এর জন্য প্রয়োজন';

  @override
  String get settings_snack_auto_detect_enabled =>
      'অটো-ডিটেকশন সক্রিয় করা হয়েছে!';

  @override
  String get settings_snack_auto_detect_disabled =>
      'অটো-ডিটেকশন নিষ্ক্রিয় করা হয়েছে';

  @override
  String settings_snack_error_toggle(String error) {
    return 'ত্রুটি: $error';
  }

  @override
  String get settings_section_data => 'ডেটা';

  @override
  String get settings_clear_today_title => 'আজকের ডেটা মুছুন';

  @override
  String get settings_clear_today_subtitle =>
      'শুধুমাত্র আজ নথিবদ্ধ রেকর্ড মুছুন';

  @override
  String get settings_clear_today_dialog_title => 'আজকের ডেটা মুছবেন?';

  @override
  String get settings_clear_today_dialog_msg =>
      'এটি আজকের সমস্ত লেনদেন মুছে ফেলবে। এটি আর ফিরিয়ে আনা যাবে না।';

  @override
  String settings_snack_deleted_today(int count) {
    return 'আজকের $countটি লেনদেন মুছে ফেলা হয়েছে';
  }

  @override
  String get settings_clear_month_title => 'এই মাসের ডেটা মুছুন';

  @override
  String get settings_clear_month_subtitle => 'এই মাসে নথিবদ্ধ রেকর্ড মুছুন';

  @override
  String get settings_clear_month_dialog_title => 'এই মাসের ডেটা মুছবেন?';

  @override
  String get settings_clear_month_dialog_msg =>
      'এটি এই মাসের সমস্ত লেনদেন মুছে ফেলবে। এটি আর ফিরিয়ে আনা যাবে না।';

  @override
  String settings_snack_deleted_month(int count) {
    return 'এই মাসের $countটি লেনদেন মুছে ফেলা হয়েছে';
  }

  @override
  String get settings_clear_all_title => 'সমস্ত ডেটা মুছুন';

  @override
  String get settings_clear_all_subtitle =>
      'স্থায়ীভাবে প্রতিটি লেনদেন মুছে ফেলুন';

  @override
  String get settings_clear_all_dialog_title => 'সমস্ত ডেটা মুছবেন?';

  @override
  String get settings_clear_all_dialog_msg =>
      'এটি স্থায়ীভাবে সমস্ত লেনদেন মুছে ফেলবে। এটি আর ফিরিয়ে আনা যাবে না।';

  @override
  String get settings_snack_all_data_cleared => 'সমস্ত ডেটা মুছে ফেলা হয়েছে';

  @override
  String settings_undo_import_failed(String error) {
    return 'পূর্বাবস্থায় ফেরানো ব্যর্থ হয়েছে: $error';
  }

  @override
  String get settings_section_help_support => 'সাহায্য ও সহায়তা';

  @override
  String get settings_rate_play_title => 'Google Play-তে রেটিং দিন';

  @override
  String get settings_rate_play_subtitle =>
      'Play Store-এ রিভিউ ও রেটিং শেয়ার করুন';

  @override
  String get settings_report_bug_title => 'সমস্যা জানান (বাগ রিপোর্ট)';

  @override
  String get settings_report_bug_subtitle =>
      'ডেভেলপারের কাছে সরাসরি ডায়াগনস্টিক তথ্য পাঠান';

  @override
  String get settings_request_feature_title => 'নতুন ফিচারের অনুরোধ করুন';

  @override
  String get settings_request_feature_subtitle =>
      'Buddy উন্নত করতে আপনার মতামত শেয়ার করুন';

  @override
  String get settings_buy_chai_title => 'ডেভেলপারকে এক কাপ চা খাওয়ান ☕';

  @override
  String get settings_buy_chai_subtitle => 'Buddy-এর উন্নয়নে সহায়তা করুন';

  @override
  String get settings_privacy_policy_title => 'গোপনীয়তা নীতি';

  @override
  String get settings_privacy_policy_subtitle =>
      'Buddy যেভাবে আপনার ডেটা ও নোটিফিকেশন সুরক্ষিত রাখে';

  @override
  String get settings_terms_title => 'ব্যবহারের শর্তাবলী';

  @override
  String get settings_terms_subtitle => 'অ্যাপ্লিকেশনের নিয়ম ও শর্তাবলী';

  @override
  String get settings_section_account => 'অ্যাকাউন্ট';

  @override
  String get settings_save_account_title => 'সাইন ইন / অ্যাকাউন্ট সংরক্ষণ';

  @override
  String get settings_save_account_subtitle =>
      'আপনার সমস্ত গেস্ট ডেটা স্থায়ীভাবে রাখুন';

  @override
  String get settings_sign_out_title => 'সাইন আউট';

  @override
  String get settings_sign_out_subtitle =>
      'নিরাপদে আপনার অ্যাকাউন্ট থেকে সাইন আউট করুন';

  @override
  String get settings_delete_account_title => 'অ্যাকাউন্ট মুছে ফেলুন';

  @override
  String get settings_delete_account_subtitle =>
      'স্থায়ীভাবে অ্যাকাউন্ট ও ক্লাউড ডেটা মুছে ফেলুন';

  @override
  String get settings_action_msg_wait => 'অনুগ্রহ করে অপেক্ষা করুন...';

  @override
  String get settings_action_msg_wait_moment =>
      'অনুগ্রহ করে কিছুক্ষণ অপেক্ষা করুন...';

  @override
  String get settings_logout_dialog_title => 'লগ আউট করবেন?';

  @override
  String get settings_logout_dialog_msg =>
      'আপনার ডেটা দেখতে আপনাকে আবার সাইন ইন করতে হবে।';

  @override
  String get settings_btn_logout => 'লগ আউট';

  @override
  String get settings_action_msg_logging_out => 'লগ আউট হচ্ছে...';

  @override
  String get settings_delete_account_dialog_title => 'অ্যাকাউন্ট মুছে ফেলবেন?';

  @override
  String get settings_delete_account_dialog_msg =>
      'এটি স্থায়ীভাবে আপনার অ্যাকাউন্ট এবং সমস্ত ডেটা (লেনদেন, বিভাগ, ঋণ, সেটিংস) মুছে ফেলবে। এই কাজটি আর ফিরিয়ে আনা যাবে না।';

  @override
  String get settings_action_msg_deleting => 'অ্যাকাউন্ট মুছে ফেলা হচ্ছে...';

  @override
  String get settings_snack_account_deleted =>
      'অ্যাকাউন্ট সফলভাবে মুছে ফেলা হয়েছে';

  @override
  String get settings_reauth_dialog_title => 'যাচাইকরণ প্রয়োজন';

  @override
  String get settings_reauth_dialog_msg =>
      'আপনার অ্যাকাউন্ট মুছতে Google-এর পরিচয় যাচাই প্রয়োজন। আপনি কি এখন Google দিয়ে যাচাই করতে চান?';

  @override
  String get settings_btn_verify_delete => 'যাচাই করুন ও মুছুন';

  @override
  String get settings_snack_deletion_cancelled =>
      'অ্যাকাউন্ট মুছে ফেলা বাতিল করা হয়েছে।';

  @override
  String get settings_action_msg_verifying_identity =>
      'পরিচয় যাচাই করা হচ্ছে...';

  @override
  String get settings_snack_google_cancelled =>
      'Google যাচাইকরণ বাতিল করা হয়েছে। অ্যাকাউন্ট মোছা হয়নি।';

  @override
  String get settings_action_msg_verifying_password =>
      'পাসওয়ার্ড যাচাই করা হচ্ছে...';

  @override
  String get settings_snack_incorrect_password =>
      'ভুল পাসওয়ার্ড। অ্যাকাউন্ট মোছা হয়নি।';

  @override
  String get settings_btn_cancel => 'বাতিল করুন';

  @override
  String get settings_btn_delete => 'মুছে ফেলুন';

  @override
  String get settings_btn_confirm => 'নিশ্চিত করুন';

  @override
  String get settings_type_delete_title => 'চূড়ান্ত নিশ্চিতকরণ';

  @override
  String get settings_type_delete_prefix =>
      'আপনার অ্যাকাউন্ট ও সমস্ত ডেটা স্থায়ীভাবে মুছে ফেলতে ';

  @override
  String get settings_type_delete_keyword => 'DELETE';

  @override
  String get settings_type_delete_suffix => ' টাইপ করুন।';

  @override
  String get settings_type_delete_hint => 'DELETE';

  @override
  String get settings_btn_delete_forever => 'চিরতরে মুছে ফেলুন';

  @override
  String get settings_password_dialog_title => 'পাসওয়ার্ড পুনরায় লিখুন';

  @override
  String get settings_password_dialog_msg =>
      'নিরাপত্তার স্বার্থে, অ্যাকাউন্ট মুছে ফেলার বিষয়টি নিশ্চিত করতে অনুগ্রহ করে আপনার পাসওয়ার্ড পুনরায় লিখুন।';

  @override
  String get settings_password_dialog_hint => 'পাসওয়ার্ড';

  @override
  String settings_footer_version(String version) {
    return 'Buddy $version';
  }

  @override
  String get settings_footer_tagline =>
      'সহজ ব্যক্তিগত আর্থিক হিসাবের জন্য নির্মিত';

  @override
  String get settings_export_csv => 'CSV এক্সপোর্ট করুন';

  @override
  String get settings_export_csv_subtitle =>
      'RFC-4180 CSV ফাইলে লেনদেন এক্সপোর্ট করুন';

  @override
  String get csv_export_title => 'CSV এক্সপোর্ট করুন';

  @override
  String get csv_export_range_all => 'সব সময়';

  @override
  String get csv_export_range_this_month => 'এই মাস';

  @override
  String get csv_export_range_custom => 'কাস্টম তারিখের ব্যাপ্তি';

  @override
  String get csv_export_select_range => 'তারিখের ব্যাপ্তি নির্বাচন করুন';

  @override
  String get csv_export_empty => 'এক্সপোর্ট করার মতো কোনো লেনদেন পাওয়া যায়নি';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি লেনদেন সফলভাবে এক্সপোর্ট করা হয়েছে',
      one: '1টি লেনদেন সফলভাবে এক্সপোর্ট করা হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject => 'Buddy লেনদেন এক্সপোর্ট';

  @override
  String csv_export_share_text(int count) {
    return 'Buddy থেকে $countটি লেনদেন এক্সপোর্ট করা হয়েছে';
  }

  @override
  String get csv_export_saved_title => 'ডাউনলোডসে সংরক্ষিত';

  @override
  String csv_export_saved_message(String fileName) {
    return '$fileName হিসেবে ডাউনলোডসে সংরক্ষিত হয়েছে';
  }

  @override
  String get common_share => 'শেয়ার করুন';

  @override
  String get settings_import_csv => 'CSV ফাইল ইম্পোর্ট করুন';

  @override
  String get settings_import_csv_subtitle =>
      'একটি CSV ফাইল থেকে লেনদেন ইম্পোর্ট করুন';

  @override
  String get csv_import_title => 'CSV ইম্পোর্ট করুন';

  @override
  String get csv_import_empty_file => 'নির্বাচিত ফাইলটি খালি।';

  @override
  String get csv_excel_file_unsupported =>
      'এটি একটি এক্সেল ফাইল। এটি খুলে Save As > CSV করুন, তারপর CSV ফাইলটি ইম্পোর্ট করুন।';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return 'ফাইলে $countটি সারি আছে, যা নিরাপদ সীমা $max সারি অতিক্রম করেছে।';
  }

  @override
  String get csv_import_format => 'ফরম্যাট';

  @override
  String get csv_import_encoding => 'এনকোডিং';

  @override
  String get csv_import_delimiter => 'ডিলিমিটার';

  @override
  String get csv_import_date_format => 'তারিখের ফরম্যাট';

  @override
  String get csv_import_format_autodetect => 'অটো-ডিটেক্ট';

  @override
  String get csv_import_format_buddy => 'Buddy এক্সপোর্ট';

  @override
  String get csv_import_format_other => 'অন্যান্য CSV ফাইল';

  @override
  String get csv_import_format_generic => 'অন্যান্য CSV ফাইল';

  @override
  String get csv_import_delimiter_comma => 'কমা (,)';

  @override
  String get csv_import_delimiter_semicolon => 'সেমিকোলন (;)';

  @override
  String get csv_import_delimiter_tab => 'ট্যাব';

  @override
  String get csv_import_delimiter_pipe => 'পাইপ (|)';

  @override
  String get csv_import_date_auto => 'অটো';

  @override
  String get csv_import_date_day_first => 'DD/MM/YYYY';

  @override
  String get csv_import_date_month_first => 'MM/DD/YYYY';

  @override
  String get csv_import_encoding_utf8 => 'UTF-8';

  @override
  String get csv_import_encoding_windows1256 => 'Windows-1256 (আরবি)';

  @override
  String get csv_import_encoding_windows1252 => 'Windows-1252 (পাশ্চাত্য)';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি প্রস্তুত',
      one: '1টি প্রস্তুত',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ডুপ্লিকেট',
      one: '1টি ডুপ্লিকেট',
    );
    return '$_temp0';
  }

  @override
  String csv_import_errors_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ত্রুটি',
      one: '1টি ত্রুটি',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ট্রান্সফার বাদ দেওয়া হয়েছে',
      one: '1টি ট্রান্সফার বাদ দেওয়া হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return 'বাদ দেওয়া ডুপ্লিকেট ($count)';
  }

  @override
  String get csv_import_duplicates_toggle => 'তবুও ডুপ্লিকেট ইম্পোর্ট করুন';

  @override
  String csv_import_transfers_title(int count) {
    return 'বাদ দেওয়া ট্রান্সফার ($count)';
  }

  @override
  String get csv_import_transfers_toggle => 'তবুও ট্রান্সফার ইম্পোর্ট করুন';

  @override
  String csv_import_errors_title(int count) {
    return 'ত্রুটিযুক্ত সারি ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return 'প্রিভিউ (মোট $total সারির মধ্যে প্রথম $shownটি)';
  }

  @override
  String get csv_import_category_mapping_title => 'বিভাগ মিলানো';

  @override
  String get csv_import_category_mapping_button => 'বিভাগ মিলান';

  @override
  String get csv_import_category_mapping_subtitle =>
      'উৎস বিভাগগুলোকে Buddy বিভাগের সাথে মিলান';

  @override
  String get csv_import_column_mapping_title => 'কলাম মিলানো';

  @override
  String get csv_import_change_columns_button => 'কলাম পরিবর্তন করুন';

  @override
  String get csv_import_column_col_date => 'তারিখ';

  @override
  String get csv_import_column_col_time => 'সময়';

  @override
  String get csv_import_column_col_amount => 'পরিমাণ';

  @override
  String get csv_import_column_col_income => 'আয়ের পরিমাণ';

  @override
  String get csv_import_column_col_expense => 'ব্যয়ের পরিমাণ';

  @override
  String get csv_import_column_col_type => 'ধরন';

  @override
  String get csv_import_column_col_category => 'বিভাগ';

  @override
  String get csv_import_column_col_note => 'নোট';

  @override
  String get csv_import_column_col_wallet => 'ওয়ালেট / অ্যাকাউন্ট (উপেক্ষিত)';

  @override
  String get csv_import_column_col_currency => 'মুদ্রা (উপেক্ষিত)';

  @override
  String get csv_import_column_col_ignore => 'উপেক্ষা করুন';

  @override
  String get csv_import_column_apply => 'কলাম মিলানো প্রয়োগ করুন';

  @override
  String get csv_import_column_required_error =>
      'অনুগ্রহ করে তারিখ এবং পরিমাণ (বা আলাদা আয়/ব্যয়) কলাম নির্বাচন করুন';

  @override
  String csv_import_writes_count(int count) {
    return 'সম্পন্ন করার রাইটস: $count';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি লেনদেন',
      one: '1টি লেনদেন',
    );
    return 'ইম্পোর্ট করুন $_temp0';
  }

  @override
  String get csv_import_preview_mode_notice =>
      'ইম্পোর্ট প্রিভিউ মোড (পর্যায় B2)। কোনো ডেটা লেখা হয়নি।';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return 'এই ফাইলে $countটি ওয়ালেট/অ্যাকাউন্ট রয়েছে। সমস্ত লেনদেন আপনার একটিমাত্র Buddy অ্যাকাউন্টে ইম্পোর্ট করা হবে।';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return 'এই ফাইলে $countটি মুদ্রা রয়েছে। সমস্ত লেনদেন আপনার বর্তমান মুদ্রায় ইম্পোর্ট করা হবে।';
  }

  @override
  String csv_import_row_number(int number) {
    return 'সারি $number';
  }

  @override
  String get csv_import_cat_mapping_expense_section => 'ব্যয়ের বিভাগসমূহ';

  @override
  String get csv_import_cat_mapping_income_section => 'আয়ের বিভাগসমূহ';

  @override
  String csv_import_cat_create_new(String name) {
    return 'নতুন \"$name\" তৈরি করুন';
  }

  @override
  String get csv_import_cat_status_exact => 'হুবহু মিল';

  @override
  String get csv_import_cat_status_alias => 'মিলিত';

  @override
  String get csv_import_cat_status_unmatched => 'অমিল';

  @override
  String get settings_undo_import => 'ইম্পোর্ট পূর্বাবস্থায় ফেরান';

  @override
  String get settings_undo_import_subtitle =>
      'সাম্প্রতিক CSV ইম্পোর্ট বাতিল করুন এবং ইম্পোর্ট করা লেনদেন মুছে ফেলুন';

  @override
  String get csv_import_progress_title => 'লেনদেন ইম্পোর্ট হচ্ছে';

  @override
  String csv_import_progress_status(int completed, int total) {
    return '$totalটি লেনদেনের মধ্যে $completedটি ইম্পোর্ট হচ্ছে...';
  }

  @override
  String get csv_import_progress_offline =>
      'এই ডিভাইসে সংরক্ষিত হয়েছে, অনলাইনে এলে সিঙ্ক হবে';

  @override
  String get csv_import_cancel_button => 'বাতিল করুন';

  @override
  String get csv_import_cancel_confirm_title => 'ইম্পোর্ট বাতিল করবেন?';

  @override
  String get csv_import_cancel_confirm_message =>
      'আপনি কি নিশ্চিত যে আপনি ইম্পোর্ট বন্ধ করতে চান? ইতিমধ্যে সংরক্ষিত যেকোনো লেনদেন আপনার অ্যাকাউন্টে থাকবে এবং তা পূর্বাবস্থায় ফেরানো যাবে।';

  @override
  String get csv_import_cancel_confirm_yes => 'ইম্পোর্ট বাতিল করুন';

  @override
  String get csv_import_cancel_confirm_no => 'ইম্পোর্ট চালিয়ে যান';

  @override
  String get csv_import_success_title => 'ইম্পোর্ট সম্পন্ন';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি লেনদেন',
      one: '1টি লেনদেন',
    );
    return 'সফলভাবে $_temp0 ইম্পোর্ট করা হয়েছে';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি লেনদেন',
      one: '1টি লেনদেন',
    );
    return '$_temp0 লোকাল ডিভাইসে সংরক্ষিত হয়েছে। অনলাইনে এলে সিঙ্ক হবে।';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি লেনদেন সংরক্ষিত হয়েছে।',
      one: '1টি লেনদেন সংরক্ষিত হয়েছে।',
    );
    return 'ইম্পোর্ট বাতিল করা হয়েছে। $_temp0';
  }

  @override
  String get csv_import_undo_action => 'পূর্বাবস্থায় ফেরান';

  @override
  String get csv_import_undo_title => 'ইম্পোর্ট পূর্বাবস্থায় ফেরান';

  @override
  String get csv_import_undo_confirm_title =>
      'ইম্পোর্ট করা লেনদেন মুছে ফেলবেন?';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return 'আপনি কি নিশ্চিত যে আপনি $date তারিখে ইম্পোর্ট করা $countটি লেনদেন মুছে ফেলতে চান? এগুলোতে করা যেকোনো সম্পাদনাও স্থায়ীভাবে মুছে যাবে।';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return 'এই ইম্পোর্টের সময় তৈরি করা অব্যবহৃত বিভাগগুলোও মুছুন ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ইম্পোর্ট করা লেনদেন',
      one: '1টি ইম্পোর্ট করা লেনদেন',
    );
    return 'সফলভাবে $_temp0 মুছে ফেলা হয়েছে';
  }

  @override
  String get csv_import_undo_already_undone =>
      'এই ইম্পোর্ট ব্যাচটি আগেই পূর্বাবস্থায় ফেরানো হয়েছে';

  @override
  String get csv_import_no_batches_to_undo =>
      'পূর্বাবস্থায় ফেরানোর মতো সাম্প্রতিক কোনো ইম্পোর্ট নেই';

  @override
  String get csv_import_select_batch_to_undo =>
      'পূর্বাবস্থায় ফেরাতে একটি ইম্পোর্ট নির্বাচন করুন';

  @override
  String get csv_import_quota_warning =>
      'বড় আকারের ইম্পোর্ট উল্লেখযোগ্য পরিমাণে দৈনিক Firebase কোটা ব্যবহার করতে পারে';

  @override
  String get common_skip => 'এড়িয়ে যান';

  @override
  String get common_continue => 'চালিয়ে যান';

  @override
  String get common_now => 'এখন';

  @override
  String get common_just_now => 'এইমাত্র';

  @override
  String get common_not_now => 'এখন নয়';

  @override
  String get auth_already_have_account => 'ইতিমধ্যে একটি অ্যাকাউন্ট আছে?  ';

  @override
  String get auth_sign_in => 'সাইন ইন করুন';

  @override
  String get onboarding_step0_headline => 'আপনার ভাষা বেছে নিন';

  @override
  String get onboarding_step0_body =>
      'আপনি সেটিংস থেকে যেকোনো সময় এটি পরিবর্তন করতে পারবেন।';

  @override
  String get onboarding_step1_headline =>
      'আপনি কোথায় থাকেন?\nআপনার মুদ্রা বেছে নিন।';

  @override
  String get onboarding_step1_body =>
      'Buddy আপনার স্থানীয় মুদ্রার সাথে খাপ খায়। কোনো ব্যাংক লগইন নেই, 100% ব্যক্তিগত।';

  @override
  String get onboarding_step2_headline =>
      'শূন্য টাইপিং।\nসম্পূর্ণ স্বয়ংক্রিয়।';

  @override
  String get onboarding_step2_body =>
      'স্বাভাবিকভাবে খরচ করুন। Buddy পেমেন্ট অ্যালার্ট সনাক্ত করে আপনার জন্য স্বয়ংক্রিয়ভাবে নথিবদ্ধ করবে।';

  @override
  String get onboarding_step3_headline => 'আমরা কখনোই আপনার\nOTP পড়ি না।';

  @override
  String get onboarding_step3_body =>
      'অ্যালার্টগুলো আপনার ফোনেই ফিল্টার হয়। ব্যাংক OTP এবং ব্যক্তিগত বার্তা সম্পূর্ণ উপেক্ষা করা হয়।';

  @override
  String onboarding_step4_headline(String symbol) {
    return 'প্রতিটি প্রো টুল।\nচিরতরে ${symbol}0।';
  }

  @override
  String get onboarding_step4_body =>
      'হিটম্যাপ, বিভাগভিত্তিক বিশ্লেষণ এবং বন্ধুদের ঋণের হিসাব প্রথম দিন থেকেই উন্মুক্ত।';

  @override
  String get onboarding_step4_cta => 'বিনামূল্যে ট্র্যাকিং শুরু করুন';

  @override
  String get onboarding_footer_free_forever =>
      'চিরতরে বিনামূল্যে। কোনো বিজ্ঞাপন নেই। ব্যক্তিগতভাবে সুরক্ষিত।';

  @override
  String get onboarding_permission_title => 'নোটিফিকেশন অ্যাক্সেসের অনুমতি দিন';

  @override
  String get onboarding_permission_body =>
      'খরচ নথিবদ্ধ করতে Buddy আপনার ফোনের ব্যাংক ও UPI পেমেন্ট অ্যালার্ট পড়ে। OTP ও ব্যক্তিগত বার্তা উপেক্ষা করা হয়, এবং সেটিংসে যেকোনো সময় এটি বন্ধ করতে পারবেন।';

  @override
  String get onboarding_permission_allow => 'অনুমতি দিন ও এগিয়ে যান';

  @override
  String get onboarding_stage_bank_alert => 'ব্যাংক অ্যালার্ট';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return '$channel-এর মাধ্যমে $merchant-কে $amount পরিশোধ করা হয়েছে';
  }

  @override
  String get onboarding_categorized_and_logged => 'শ্রেণিভুক্ত ও নথিবদ্ধ';

  @override
  String get onboarding_reading_alert => 'অ্যালার্ট পড়া হচ্ছে…';

  @override
  String get onboarding_filter_active_title =>
      'ডিভাইসের ভেতরের ফিল্টার সক্রিয়';

  @override
  String get onboarding_filter_active_subtitle =>
      'শুধুমাত্র পেমেন্ট অ্যালার্ট ব্যবহার করা হয়। অন্য কিছু নয়।';

  @override
  String get onboarding_sample_otp_title => 'আপনার লগইন OTP হল 482910';

  @override
  String get onboarding_sample_otp_sub => 'OTP এবং পাসওয়ার্ড SMS';

  @override
  String get onboarding_badge_ignored => 'উপেক্ষিত';

  @override
  String get onboarding_sample_chat_title => 'আরে, আমরা কি লাঞ্চে দেখা করছি?';

  @override
  String get onboarding_sample_chat_sub => 'ব্যক্তিগত বার্তা';

  @override
  String get onboarding_sample_bank_sub => 'যাচাইকৃত ব্যাংক লেনদেন অ্যালার্ট';

  @override
  String get onboarding_badge_logged => 'নথিবদ্ধ';

  @override
  String get onboarding_tab_heatmaps => 'হিটম্যাপ';

  @override
  String get onboarding_tab_borrow_lend => 'ঋণ ও পাওনা';

  @override
  String get onboarding_tab_categories => 'বিভাগসমূহ';

  @override
  String onboarding_heatmap_title(String month) {
    return '$month-এর খরচের হিটম্যাপ';
  }

  @override
  String get onboarding_heatmap_daily_avg => 'দৈনিক গড়';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return 'সর্বোচ্চ ($monthShort 5)';
  }

  @override
  String get onboarding_debt_tracker_title => 'ঋণ ও পাওনা ট্র্যাকার';

  @override
  String get onboarding_sample_debt_sub => 'ঋণ দেওয়া হয়েছে • ডিনার বিল ভাগ';

  @override
  String get onboarding_sample_debt_due => '3 দিনের মধ্যে দেয়';

  @override
  String get onboarding_sample_debt_settle => '1-ট্যাপে নিষ্পত্তি';

  @override
  String get onboarding_top_categories_title => 'সর্বোচ্চ খরচের বিভাগ';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return 'মোট $symbol$amount';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return 'মোটের $pct% • $countটি লেনদেন';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return '${symbol}0 / চিরতরে';
  }

  @override
  String get onboarding_no_subscriptions =>
      'কোনো সাবস্ক্রিপশন নেই। কোনো বিজ্ঞাপন নেই।';

  @override
  String get onboarding_pro_unlocked =>
      'প্রতিটি প্রো ফিচার প্রথম দিন থেকেই উন্মুক্ত।';

  @override
  String get onboarding_country_title =>
      'আপনি কোথায় থাকেন?\nআপনার মুদ্রা বেছে নিন।';

  @override
  String get onboarding_country_search_hint => '195+ দেশ বা মুদ্রা খুঁজুন...';

  @override
  String get onboarding_country_no_match => 'কোনো মিল পাওয়া যায়নি';

  @override
  String get onboarding_country_no_match_hint =>
      'উপরের চিপসে \"অন্যান্য\" ট্যাপ করুন বা বানান যাচাই করুন';

  @override
  String onboarding_country_private_badge(String symbol) {
    return '100% ব্যক্তিগত • কোনো ব্যাংক লগইন নেই • চিরতরে ${symbol}0';
  }

  @override
  String get onboarding_pride_title_in => 'ভারতের জন্য অপ্টিমাইজড 🇮🇳';

  @override
  String get onboarding_pride_title_ae =>
      'সংযুক্ত আরব আমিরাতের জন্য অপ্টিমাইজড 🇦🇪';

  @override
  String get onboarding_pride_title_us => 'যুক্তরাষ্ট্রের জন্য অপ্টিমাইজড 🇺🇸';

  @override
  String get onboarding_pride_title_gb => 'যুক্তরাজ্যের জন্য অপ্টিমাইজড 🇬🇧';

  @override
  String get onboarding_pride_title_sa => 'সৌদি আরবের জন্য অপ্টিমাইজড 🇸🇦';

  @override
  String get onboarding_pride_title_ca => 'কানাডার জন্য অপ্টিমাইজড 🇨🇦';

  @override
  String get onboarding_pride_title_au => 'অস্ট্রেলিয়ার জন্য অপ্টিমাইজড 🇦🇺';

  @override
  String get onboarding_pride_title_sg => 'সিঙ্গাপুরের জন্য অপ্টিমাইজড 🇸🇬';

  @override
  String get onboarding_pride_title_pk => 'পাকিস্তানের জন্য অপ্টিমাইজড 🇵🇰';

  @override
  String get onboarding_pride_title_bd => 'বাংলাদেশের জন্য অপ্টিমাইজড 🇧🇩';

  @override
  String get onboarding_pride_title_ng => 'নাইজেরিয়ার জন্য অপ্টিমাইজড 🇳🇬';

  @override
  String get onboarding_pride_title_ke => 'কেনিয়ার জন্য অপ্টিমাইজড 🇰🇪';

  @override
  String get onboarding_pride_title_de => 'জার্মানির জন্য অপ্টিমাইজড 🇩🇪';

  @override
  String get onboarding_pride_title_fr => 'ফ্রান্সের জন্য অপ্টিমাইজড 🇫🇷';

  @override
  String get onboarding_pride_title_jp => 'জাপানের জন্য অপ্টিমাইজড 🇯🇵';

  @override
  String get onboarding_pride_title_br => 'ব্রাজিলের জন্য অপ্টিমাইজড 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return '$name-এর জন্য অপ্টিমাইজড $flag';
  }

  @override
  String get onboarding_pride_sub_in =>
      '₹ (INR)-এ UPI ও 40+ ভারতীয় ব্যাংক স্বয়ংক্রিয়ভাবে শনাক্ত করে';

  @override
  String get onboarding_pride_sub_ae =>
      'AED-এ ENBD, ADCB, FAB ও কার্ড স্বয়ংক্রিয়ভাবে শনাক্ত করে';

  @override
  String get onboarding_pride_sub_us =>
      '\$-এ Chase, BoA, Amex ও Apple Pay স্বয়ংক্রিয়ভাবে শনাক্ত করে';

  @override
  String get onboarding_pride_sub_gb =>
      '£-এ Monzo, Barclays, Revolut ও কার্ড স্বয়ংক্রিয়ভাবে শনাক্ত করে';

  @override
  String get onboarding_pride_sub_sa =>
      'SAR-এ Al Rajhi, SNB, Riyad ও mada স্বয়ংক্রিয়ভাবে শনাক্ত করে';

  @override
  String get onboarding_pride_sub_ca =>
      'CA\$-এ RBC, TD, Scotiabank ও Interac স্বয়ংক্রিয়ভাবে শনাক্ত করে';

  @override
  String get onboarding_pride_sub_au =>
      'A\$-এ CommBank, ANZ, NAB ও কার্ড স্বয়ংক্রিয়ভাবে শনাক্ত করে';

  @override
  String get onboarding_pride_sub_sg =>
      'S\$-এ DBS, OCBC, UOB ও PayNow স্বয়ংক্রিয়ভাবে শনাক্ত করে';

  @override
  String get onboarding_pride_sub_pk =>
      'Rs-এ HBL, Meezan, Raast ও JazzCash স্বয়ংক্রিয়ভাবে শনাক্ত করে';

  @override
  String get onboarding_pride_sub_bd =>
      '৳-এ bKash, Nagad এবং স্থানীয় ব্যাংক স্বয়ংক্রিয়ভাবে শনাক্ত করে';

  @override
  String get onboarding_pride_sub_ng =>
      '₦-এ GTBank, Access, Zenith ও ট্রান্সফার স্বয়ংক্রিয়ভাবে শনাক্ত করে';

  @override
  String get onboarding_pride_sub_ke =>
      'KSh-এ M-PESA ও কেনিয়ার ব্যাংকের অ্যালার্ট স্বয়ংক্রিয়ভাবে শনাক্ত করে';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return '$symbol ($code)-এ 100% ডিভাইসের মধ্যে ব্যক্তিগত ট্র্যাকিং';
  }

  @override
  String get category_food_and_dining => 'খাবার ও ডাইনিং';

  @override
  String get category_groceries => 'মুদি সামগ্রী';

  @override
  String get category_transport => 'পরিবহন';

  @override
  String get category_fuel => 'জ্বালানি';

  @override
  String get category_gym_and_fitness => 'জিম ও ফিটনেস';

  @override
  String get category_medical => 'চিকিৎসা';

  @override
  String get category_education => 'শিক্ষা';

  @override
  String get category_rent => 'ভাড়া';

  @override
  String get category_bills_and_utilities => 'বিল ও ইউটিলিটি';

  @override
  String get category_recharge => 'রিচার্জ';

  @override
  String get category_coffee => 'কফি';

  @override
  String get category_travel => 'ভ্রমণ';

  @override
  String get category_party => 'পার্টি';

  @override
  String get category_gifts_and_charity => 'উপহার ও অনুদান';

  @override
  String get category_subscriptions => 'সাবস্ক্রিপশন';

  @override
  String get category_local_food => 'স্থানীয় খাবার';

  @override
  String get category_wifi => 'ওয়াই-ফাই';

  @override
  String get category_lending => 'ঋণ প্রদান';

  @override
  String get category_salary => 'বেতন';

  @override
  String get category_freelance => 'ফ্রিল্যান্স';

  @override
  String get category_business => 'ব্যবসা';

  @override
  String get category_investment => 'বিনিয়োগ';

  @override
  String get category_interest => 'সুদ';

  @override
  String get category_refund => 'রিফান্ড';

  @override
  String get category_gift => 'উপহার';

  @override
  String get category_cashback => 'ক্যাশব্যাক';

  @override
  String get category_rental_income => 'ভাড়া থেকে আয়';

  @override
  String get category_borrowing => 'ঋণ গ্রহণ';

  @override
  String get category_other => 'অন্যান্য';

  @override
  String get type_income => 'আয়';

  @override
  String get type_expense => 'ব্যয়';

  @override
  String onboarding_step_indicator(int current, int total) {
    return 'ধাপ $current / $total';
  }

  @override
  String get auth_sign_in_button => 'সাইন ইন';

  @override
  String get auth_create_account => 'অ্যাকাউন্ট তৈরি করুন';

  @override
  String get auth_no_internet =>
      'কোনো ইন্টারনেট সংযোগ নেই। অনুগ্রহ করে আপনার নেটওয়ার্ক পরীক্ষা করুন।';

  @override
  String get auth_login_success => 'সফলভাবে লগইন হয়েছে!';

  @override
  String get auth_google_success => 'Google দিয়ে সফলভাবে সাইন ইন হয়েছে!';

  @override
  String get auth_sign_in_cancelled => 'সাইন-ইন বাতিল করা হয়েছে';

  @override
  String get auth_guest_success => 'গেস্ট হিসেবে চালিয়ে যাচ্ছেন';

  @override
  String get auth_enter_email_first =>
      'প্রথমে উপরের বক্সে আপনার ইমেইল ঠিকানা লিখুন';

  @override
  String get auth_password_reset_sent =>
      'পাসওয়ার্ড রিসেট লিঙ্ক পাঠানো হয়েছে! আপনার ইনবক্স চেক করুন।';

  @override
  String get auth_welcome_back => 'স্বাগতম';

  @override
  String get auth_sign_in_subtitle => 'আপনার Buddy অ্যাকাউন্টে সাইন ইন করুন';

  @override
  String get auth_label_email_address => 'ইমেইল ঠিকানা';

  @override
  String get auth_hint_email => 'আপনার ইমেইল লিখুন';

  @override
  String get auth_error_enter_email => 'অনুগ্রহ করে আপনার ইমেইল লিখুন';

  @override
  String get auth_error_valid_email => 'একটি সঠিক ইমেইল ঠিকানা লিখুন';

  @override
  String get auth_label_password => 'পাসওয়ার্ড';

  @override
  String get auth_hint_password => 'আপনার পাসওয়ার্ড লিখুন';

  @override
  String get auth_error_enter_password => 'অনুগ্রহ করে আপনার পাসওয়ার্ড লিখুন';

  @override
  String get auth_error_password_min_length =>
      'পাসওয়ার্ড কমপক্ষে 6 অক্ষরের হতে হবে';

  @override
  String get auth_forgot_password => 'পাসওয়ার্ড ভুলে গেছেন?';

  @override
  String get auth_signing_in => 'সাইন ইন হচ্ছে...';

  @override
  String get auth_or_continue_with => 'অথবা এর মাধ্যমে চালিয়ে যান';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => 'গেস্ট';

  @override
  String get auth_dont_have_account => 'কোনো অ্যাকাউন্ট নেই? ';

  @override
  String get auth_signup_success => 'অ্যাকাউন্ট সফলভাবে তৈরি হয়েছে!';

  @override
  String get auth_signup_subtitle => 'সহজেই আপনার আর্থিক হিসাব রাখা শুরু করুন';

  @override
  String get auth_label_full_name => 'পুরো নাম';

  @override
  String get auth_hint_full_name => 'আপনার পুরো নাম লিখুন';

  @override
  String get auth_error_enter_name => 'অনুগ্রহ করে আপনার নাম লিখুন';

  @override
  String get auth_error_name_min_length => 'নাম কমপক্ষে 2 অক্ষরের হতে হবে';

  @override
  String get auth_hint_email_example => 'name@example.com';

  @override
  String get auth_hint_password_min => 'কমপক্ষে 6 অক্ষর';

  @override
  String get auth_error_enter_password_signup =>
      'অনুগ্রহ করে একটি পাসওয়ার্ড লিখুন';

  @override
  String get auth_label_confirm_password => 'পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get auth_hint_confirm_password => 'আপনার পাসওয়ার্ড পুনরায় লিখুন';

  @override
  String get auth_error_confirm_password =>
      'অনুগ্রহ করে পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get auth_error_passwords_do_not_match => 'পাসওয়ার্ড মিলছে না';

  @override
  String get auth_creating_account => 'অ্যাকাউন্ট তৈরি হচ্ছে...';

  @override
  String get common_or => 'বা';

  @override
  String get auth_continue_with_google => 'Google দিয়ে চালিয়ে যান';

  @override
  String get auth_already_have_account_prompt =>
      'ইতিমধ্যে একটি অ্যাকাউন্ট আছে? ';

  @override
  String get auth_explore_as_guest => 'সাইন ইন না করে গেস্ট হিসেবে ঘুরে দেখুন';

  @override
  String get auth_password_weak => 'দুর্বল (8+ অক্ষর ও সংখ্যা ব্যবহার করুন)';

  @override
  String get auth_password_good => 'ভালো পাসওয়ার্ড';

  @override
  String get auth_password_strong => 'শক্তিশালী পাসওয়ার্ড';

  @override
  String get auth_password_min_chars => 'কমপক্ষে 6 অক্ষর';

  @override
  String get auth_trust_encryption =>
      '256-বিট AES এনক্রিপশন  •  অফলাইন-ফার্স্ট  •  ব্যক্তিগত';

  @override
  String get auth_trust_consent =>
      'আপনার সম্মতি ছাড়া আপনার আর্থিক ডেটা কখনোই আপনার ডিভাইস ছেড়ে যায় না।';

  @override
  String get date_today => 'আজ';

  @override
  String get date_yesterday => 'গতকাল';

  @override
  String get home_greeting_morning => 'সুप्रभात,';

  @override
  String get home_greeting_afternoon => 'শুভ দুপুর,';

  @override
  String get home_greeting_evening => 'শুভ সন্ধ্যা,';

  @override
  String get home_balance_label => 'ব্যালেন্স';

  @override
  String get home_monthly_income_label => 'মাসিক আয়';

  @override
  String get home_monthly_expenses_label => 'মাসিক ব্যয়';

  @override
  String get home_tab_balance => 'ব্যালেন্স';

  @override
  String get home_tab_income => 'আয়';

  @override
  String get home_tab_expense => 'ব্যয়';

  @override
  String get home_badge_net_available => 'নেট অবশিষ্ট';

  @override
  String get home_badge_deficit => 'এই মাসে ঘাটতি';

  @override
  String get home_badge_received => 'এই মাসে মোট প্রাপ্তি';

  @override
  String get home_badge_spent => 'এই মাসে মোট খরচ';

  @override
  String get home_badge_debts_excluded => 'ঋণ অন্তর্ভুক্ত নয়';

  @override
  String get home_header_recent_income => 'সাম্প্রতিক আয়';

  @override
  String get home_header_recent_expenses => 'সাম্প্রতিক ব্যয়';

  @override
  String get home_header_recent_transactions => 'সাম্প্রতিক লেনদেন';

  @override
  String get home_header_history => 'ইতিহাস';

  @override
  String get home_empty_income_title => 'কোনো আয়ের লেনদেন নেই';

  @override
  String get home_empty_expenses_title => 'কোনো ব্যয়ের লেনদেন নেই';

  @override
  String get home_empty_transactions_title => 'এখনও কোনো লেনদেন নেই';

  @override
  String get home_empty_income_sub => 'আয়ের লেনদেন যোগ করতে ট্যাপ করুন';

  @override
  String get home_empty_expenses_sub => 'ব্যয়ের লেনদেন যোগ করতে ট্যাপ করুন';

  @override
  String get home_empty_transactions_sub =>
      'আপনার প্রথম লেনদেন যোগ করতে ট্যাপ করুন';

  @override
  String get home_cta_view_all_income => 'ইতিহাসে সমস্ত আয় দেখুন';

  @override
  String get home_cta_view_all_expenses => 'ইতিহাসে সমস্ত ব্যয় দেখুন';

  @override
  String get home_cta_view_all_transactions => 'ইতিহাসে সমস্ত লেনদেন দেখুন';

  @override
  String get home_prompt_active_snackbar =>
      'অটো-ট্র্যাকিং সক্রিয়! ব্যাংক ও UPI SMS স্বয়ংক্রিয়ভাবে রেকর্ড হবে।';

  @override
  String get home_prompt_title => 'অটো-ট্র্যাকিং চালু করবেন?';

  @override
  String get home_prompt_desc =>
      'Buddy আপনার ব্যাংক ও UPI নোটিফিকেশন নিরাপদে পড়ে খরচ স্বয়ংক্রিয়ভাবে ট্র্যাক করতে পারে, যাতে আপনাকে ম্যানুয়ালি এন্ট্রি করতে না হয়।';

  @override
  String get home_prompt_f1_title => 'তাৎক্ষণিক ও ঝামেলামুক্ত';

  @override
  String get home_prompt_f1_desc =>
      'GPay, PhonePe, Paytm ও SMS থেকে খরচ স্বয়ংক্রিয়ভাবে রেকর্ড করে';

  @override
  String get home_prompt_f2_title => '100% ব্যক্তিগত ও ডিভাইসের ভেতরে';

  @override
  String get home_prompt_f2_desc =>
      'নোটিফিকেশন শুধুমাত্র ডিভাইসেই পড়া হয়। কোনো SMS ডেটা কখনো আপনার ফোন থেকে বের হয় না';

  @override
  String get home_prompt_f3_title => 'যেকোনো সময় সম্পূর্ণ নিয়ন্ত্রণ';

  @override
  String get home_prompt_f3_desc =>
      'সেটিংসে গিয়ে যখন খুশি এটি বন্ধ বা সাময়িক স্থগিত করতে পারেন';

  @override
  String get home_prompt_enable_snackbar =>
      'অটো-ট্র্যাকিং শুরু করতে নোটিফিকেশন অ্যাক্সেস সেটিংসে \"Buddy\" চালু করুন!';

  @override
  String get home_prompt_btn_turn_on => 'অটো-ট্র্যাকিং চালু করুন';

  @override
  String get home_prompt_btn_maybe_later => 'হয়তো পরে';

  @override
  String get txn_edit_title => 'লেনদেন সম্পাদনা করুন';

  @override
  String get txn_new_title => 'নতুন লেনদেন';

  @override
  String get txn_record_expense_subtitle => 'আপনার করা একটি খরচ নথিবদ্ধ করুন';

  @override
  String get txn_record_income_subtitle => 'আপনার পাওয়া একটি আয় নথিবদ্ধ করুন';

  @override
  String get txn_amount_label => 'পরিমাণ';

  @override
  String get txn_category_label => 'বিভাগ';

  @override
  String get txn_note_optional_label => 'নোট (ঐচ্ছিক)';

  @override
  String get txn_date_label => 'তারিখ';

  @override
  String get txn_note_hint => 'যেমন, বন্ধুদের সাথে লাঞ্চ, মুদি বাজার...';

  @override
  String txn_view_all_categories(int count) {
    return 'সব দেখুন ($count)';
  }

  @override
  String txn_more_count(int count) {
    return 'আরও ($count)';
  }

  @override
  String get txn_category_selected => 'নির্বাচিত';

  @override
  String get txn_more_categories => 'আরও বিভাগ';

  @override
  String txn_more_options_count(int count) {
    return '+$countটি অতিরিক্ত অপশন';
  }

  @override
  String get txn_view_all_category_options => 'বিভাগের সব অপশন দেখুন';

  @override
  String get txn_expense_categories_title => 'ব্যয়ের বিভাগসমূহ';

  @override
  String get txn_income_categories_title => 'আয়ের বিভাগসমূহ';

  @override
  String txn_categories_available(int count) {
    return '$countটি বিভাগ উপলভ্য';
  }

  @override
  String get txn_search_categories_hint => 'বিভাগ খুঁজুন...';

  @override
  String get txn_no_categories_found => 'কোনো বিভাগ পাওয়া যায়নি';

  @override
  String get txn_delete_category_title => 'বিভাগ মুছে ফেলবেন?';

  @override
  String txn_delete_category_confirm(String name) {
    return 'আপনি কি নিশ্চিত যে আপনি \"$name\" মুছে ফেলতে চান?\\n\\nএই বিভাগের অধীনে থাকা পূর্ববর্তী লেনদেন অক্ষুণ্ণ থাকবে, কিন্তু বিভাগটি আপনার তালিকা থেকে সরানো হবে।';
  }

  @override
  String txn_category_deleted(String name) {
    return 'বিভাগ \"$name\" মুছে ফেলা হয়েছে';
  }

  @override
  String txn_delete_category_error(String error) {
    return 'বিভাগ মুছতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get txn_update_expense => 'ব্যয় আপডেট করুন';

  @override
  String get txn_update_income => 'আয় আপডেট করুন';

  @override
  String get txn_save_expense => 'ব্যয় সংরক্ষণ করুন';

  @override
  String get txn_save_income => 'আয় সংরক্ষণ করুন';

  @override
  String get txn_error_enter_amount => 'অনুগ্রহ করে একটি পরিমাণ লিখুন';

  @override
  String get txn_error_valid_amount => 'অনুগ্রহ করে একটি সঠিক পরিমাণ লিখুন';

  @override
  String get txn_error_select_category =>
      'অনুগ্রহ করে একটি বিভাগ নির্বাচন করুন';

  @override
  String get txn_updated_online => 'লেনদেন আপডেট করা হয়েছে!';

  @override
  String get txn_updated_offline =>
      'লেনদেন লোকাল ডিভাইসে আপডেট করা হয়েছে! (অনলাইনে এলে সিঙ্ক হবে)';

  @override
  String get txn_saved_online => 'লেনদেন সংরক্ষণ করা হয়েছে!';

  @override
  String get txn_saved_offline =>
      'লেনদেন লোকাল ডিভাইসে সংরক্ষিত হয়েছে! (অনলাইনে এলে সিঙ্ক হবে)';

  @override
  String get txn_save_failed =>
      'সংরক্ষণ করতে ব্যর্থ হয়েছে। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get cat_create_title => 'বিভাগ তৈরি করুন';

  @override
  String get cat_add_custom_expense => 'একটি নিজস্ব ব্যয়ের বিভাগ যোগ করুন';

  @override
  String get cat_add_custom_income => 'একটি নিজস্ব আয়ের বিভাগ যোগ করুন';

  @override
  String get cat_preview_default => 'বিভাগ প্রিভিউ';

  @override
  String get cat_expense_custom_subtitle => 'ব্যয় • নিজস্ব বিভাগ';

  @override
  String get cat_income_custom_subtitle => 'আয় • নিজস্ব বিভাগ';

  @override
  String get cat_preview_badge => 'প্রিভিউ';

  @override
  String get cat_name_label => 'বিভাগের নাম';

  @override
  String get cat_name_hint => 'যেমন, স্টারবাক্স, বই, জিম';

  @override
  String get cat_color_label => 'বিভাগের রঙ';

  @override
  String get cat_choose_icon_label => 'আইকন বেছে নিন';

  @override
  String get cat_save_button => 'বিভাগ সংরক্ষণ করুন';

  @override
  String cat_added_success(String name) {
    return 'বিভাগ \"$name\" যোগ করা হয়েছে';
  }

  @override
  String get detail_appbar_title => 'লেনদেনের বিবরণ';

  @override
  String get detail_subtitle_income => 'আয় • Buddy-তে সংরক্ষিত';

  @override
  String get detail_subtitle_expense => 'ব্যয় • Buddy-তে সংরক্ষিত';

  @override
  String get detail_badge_auto => 'অটো';

  @override
  String get detail_total_income_received => 'প্রাপ্ত মোট আয়';

  @override
  String get detail_total_amount_spent => 'মোট ব্যয়ের পরিমাণ';

  @override
  String get detail_recorded_in_buddy => 'Buddy-তে সংরক্ষিত';

  @override
  String get detail_meta_time_label => 'সময়';

  @override
  String get detail_meta_time_subvalue => 'নথিবদ্ধের সময়';

  @override
  String get detail_meta_category_subvalue => 'শ্রেণিবিভাগ';

  @override
  String get detail_meta_id_label => 'লেনদেন আইডি';

  @override
  String get detail_meta_id_subvalue => 'সিস্টেম রেফারেন্স';

  @override
  String get detail_entry_source_header => 'এন্ট্রির উৎস';

  @override
  String get detail_source_manual_name => 'ম্যানুয়াল এন্ট্রি';

  @override
  String get detail_source_manual_sub => 'Buddy-তে ম্যানুয়ালি যুক্ত';

  @override
  String get detail_source_manual_badge => 'ম্যানুয়াল';

  @override
  String get detail_source_bank_sms => 'ব্যাংক SMS';

  @override
  String get detail_source_smart_auto => 'স্মার্ট অটো-ডিটেকশন';

  @override
  String get detail_source_auto_payment => 'স্বয়ংক্রিয় শনাক্ত পেমেন্ট';

  @override
  String get detail_source_auto_bank_alert =>
      'স্বয়ংক্রিয় শনাক্ত ব্যাংক অ্যালার্ট';

  @override
  String get detail_source_smart_sms => 'স্মার্ট SMS ডিটেকশন';

  @override
  String get detail_source_auto_sms => 'SMS-এর মাধ্যমে স্বয়ংক্রিয় শনাক্ত';

  @override
  String get detail_source_auto_generic => 'স্বয়ংক্রিয় শনাক্ত';

  @override
  String get detail_source_auto_app => 'স্বয়ংক্রিয় শনাক্ত অ্যাপ';

  @override
  String get detail_source_auto_card => 'স্বয়ংক্রিয় শনাক্ত কার্ড/পেমেন্ট';

  @override
  String get detail_notes_and_remarks => 'নোট ও মন্তব্য';

  @override
  String get detail_open_receipt => 'রসিদ খুলুন';

  @override
  String get detail_sheet_title => 'রসিদ ও এক্সপোর্ট';

  @override
  String get detail_sheet_subtitle => 'ডিজিটাল PDF বিবরণী প্রস্তুত';

  @override
  String get detail_action_open_title => 'ডকুমেন্ট খুলুন';

  @override
  String get detail_action_open_sub => 'আপনার ডিভাইসে হাই-রেজোলিউশন রসিদ দেখুন';

  @override
  String get detail_action_share_title => 'PDF রসিদ শেয়ার করুন';

  @override
  String get detail_action_share_sub =>
      'WhatsApp, Mail, Telegram বা AirDrop-এর মাধ্যমে পাঠান';

  @override
  String get detail_action_print_title => 'রসিদ প্রিন্ট করুন';

  @override
  String get detail_action_print_sub => 'সংযুক্ত ওয়্যারলেস প্রিন্টারে পাঠান';

  @override
  String get detail_delete_title => 'লেনদেন মুছে ফেলবেন?';

  @override
  String get detail_delete_confirm =>
      'আপনি কি নিশ্চিত যে আপনি এই লেনদেনটি মুছে ফেলতে চান? এই কাজটি আর ফিরিয়ে আনা যাবে না।';

  @override
  String detail_pdf_error(String error) {
    return 'PDF তৈরিতে ত্রুটি: $error';
  }

  @override
  String get filtered_title_all => 'সমস্ত লেনদেন';

  @override
  String get filtered_title_income => 'আয়ের লেনদেন';

  @override
  String get filtered_title_expense => 'ব্যয়ের লেনদেন';

  @override
  String get filtered_toggle_today => 'আজ';

  @override
  String get filtered_toggle_this_month => 'এই মাস';

  @override
  String get filtered_total_label => 'মোট';

  @override
  String get filtered_empty_all => 'কোনো লেনদেন নেই';

  @override
  String get filtered_empty_income => 'কোনো আয়ের লেনদেন নেই';

  @override
  String get filtered_empty_expense => 'কোনো ব্যয়ের লেনদেন নেই';

  @override
  String filtered_empty_for_date(String date) {
    return '$date-এর জন্য';
  }

  @override
  String get stats_appbar_title => 'পরিসংখ্যান';

  @override
  String get stats_pdf_no_txns => 'এই সময়ের জন্য কোনো লেনদেন পাওয়া যায়নি';

  @override
  String get stats_report_daily => 'দৈনিক রিপোর্ট';

  @override
  String get stats_report_weekly => 'সাপ্তাহিক রিপোর্ট';

  @override
  String get stats_report_monthly => 'মাসিক রিপোর্ট';

  @override
  String get stats_report_yearly => 'বার্ষিক রিপোর্ট';

  @override
  String get stats_report_ready => 'রিপোর্ট প্রস্তুত';

  @override
  String get stats_pdf_open => 'PDF খুলুন';

  @override
  String get stats_pdf_share => 'PDF শেয়ার করুন';

  @override
  String get stats_pdf_print => 'PDF প্রিন্ট করুন';

  @override
  String get stats_picker_select_day => 'দিন বেছে নিন';

  @override
  String get stats_picker_select_week => 'সপ্তাহ বেছে নিন';

  @override
  String get stats_picker_select_month => 'মাস বেছে নিন';

  @override
  String get stats_picker_select_year => 'বছর বেছে নিন';

  @override
  String get stats_this_week => 'এই সপ্তাহ';

  @override
  String get stats_last_week => 'গত সপ্তাহ';

  @override
  String get stats_period_day => 'দিন';

  @override
  String get stats_period_week => 'সপ্তাহ';

  @override
  String get stats_period_month => 'মাস';

  @override
  String get stats_period_year => 'বছর';

  @override
  String get stats_mode_chart => 'চার্ট';

  @override
  String get stats_mode_calendar => 'ক্যালেন্ডার';

  @override
  String get stats_total_spent => 'মোট খরচ';

  @override
  String get stats_total_earned => 'মোট আয়';

  @override
  String stats_pct_of_total(String pct) {
    return 'মোটের $pct%';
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
      other: '$countStringটি বিভাগ',
      one: '1টি বিভাগ',
    );
    return '$_temp0';
  }

  @override
  String get stats_compare_yesterday => 'গতকাল';

  @override
  String get stats_compare_last_week => 'গত সপ্তাহ';

  @override
  String get stats_compare_last_month => 'গত মাস';

  @override
  String get stats_compare_last_year => 'গত বছর';

  @override
  String stats_reset_filter(String name) {
    return 'রিসেট: $name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '$period-এর তুলনায় $pct%';
  }

  @override
  String get stats_tap_slice_to_filter => 'ফিল্টার করতে স্লাইসে ট্যাপ করুন';

  @override
  String get stats_no_txns_today => 'আজকের জন্য কোনো লেনদেন নথিবদ্ধ নেই';

  @override
  String stats_nothing_recorded(String range) {
    return '$range-এর জন্য কিছু নথিবদ্ধ নেই';
  }

  @override
  String get stats_category_breakdown => 'বিভাগভিত্তিক বিশ্লেষণ';

  @override
  String get stats_reset => 'রিসেট';

  @override
  String get stats_peak_none => 'কিছু নেই';

  @override
  String get stats_avg_txn => 'গড় / লেনদেন';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আজ $countStringটি লেনদেন',
      one: 'আজ 1টি লেনদেন',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => 'মাসিক গড়';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি সক্রিয় মাস',
      one: '1টি সক্রিয় মাস',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => 'দৈনিক গড়';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি সক্রিয় দিন',
      one: '1টি সক্রিয় দিন',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => 'সর্বোচ্চ খরচ';

  @override
  String get stats_peak_income => 'সর্বোচ্চ আয়';

  @override
  String stats_peak_label(String label) {
    return 'সর্বোচ্চ · $label';
  }

  @override
  String get stats_no_activity => 'কোনো কার্যক্রম নেই';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি লেনদেন',
      one: '1টি লেনদেন',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => 'এখানে কোনো খরচ নেই';

  @override
  String get stats_empty_title_income => 'এখানে কোনো আয় নেই';

  @override
  String get stats_empty_sub =>
      'অন্য সময়সীমা দেখতে উপরের তীর চিহ্ন ব্যবহার করুন।';

  @override
  String get stats_no_txns_found => 'কোনো লেনদেন পাওয়া যায়নি।';

  @override
  String get debt_snack_separate_on =>
      'আলাদা মোড চালু: বকেয়া আপনার মূল ব্যালেন্সকে প্রভাবিত করবে না';

  @override
  String get debt_snack_separate_off =>
      'সম্মিলিত মোড: বকেয়া আপনার মূল ব্যালেন্সে যোগ করা হয়';

  @override
  String get debt_title => 'ঋণ ও পাওনা';

  @override
  String get debt_subtitle => 'বন্ধুদের বকেয়া, ঋণ এবং পরিশোধের হিসাব রাখুন';

  @override
  String get debt_separate_toggle => 'আলাদা';

  @override
  String get debt_hero_net_balance => 'নেট ব্যালেন্স';

  @override
  String get debt_hero_to_receive_lent => 'পাওনা (ঋণ দেওয়া)';

  @override
  String get debt_hero_to_pay_borrowed => 'দেনা (ঋণ নেওয়া)';

  @override
  String get debt_hero_all_settled => 'সব পরিশোধিত';

  @override
  String get debt_hero_you_are_owed_net => 'আপনি মোট পাবেন';

  @override
  String get debt_hero_you_owe_net => 'আপনার মোট দেনা আছে';

  @override
  String get debt_hero_no_pending_dues => 'কোনো বকেয়া নেই';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি পাওনা বাকি আছে',
      one: '1টি পাওনা বাকি আছে',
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
      other: '$countStringটি দেনা বাকি আছে',
      one: '1টি দেনা বাকি আছে',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => 'পাওনা';

  @override
  String get debt_tab_to_pay => 'দেনা';

  @override
  String get debt_sync_dialog_title => 'বকেয়া আলাদা রাখবেন?';

  @override
  String get debt_sync_dialog_subtitle =>
      'ব্যক্তিগত ঋণ ও দেনা আপনার মূল ওয়ালেট ব্যালেন্সকে প্রভাবিত করবে কি না তা বেছে নিন।';

  @override
  String get debt_sync_keep_separate => 'আলাদা রাখুন';

  @override
  String get debt_sync_on_desc => 'চালু: বকেয়া শুধুমাত্র এই ট্যাবে থাকবে';

  @override
  String get debt_sync_off_desc =>
      'বন্ধ (ডিফল্ট): বকেয়া আপনার ওয়ালেট ব্যালেন্সের সাথে যুক্ত হবে';

  @override
  String get debt_sync_bullet1_title => 'যখন বন্ধ থাকবে (ডিফল্ট — সম্মিলিত)';

  @override
  String get debt_sync_bullet1_desc =>
      'বন্ধুদের কাছে আপনার পাওনা মূল ব্যালেন্সে যোগ হবে। অন্যদের কাছে আপনার দেনা বাদ যাবে। উভয়ই হোম ও পরিসংখ্যানে প্রদর্শিত হবে।';

  @override
  String get debt_sync_bullet2_title => 'যখন চালু থাকবে (আলাদা)';

  @override
  String get debt_sync_bullet2_desc =>
      'ঋণ ও পাওনা শুধুমাত্র এই ট্যাবেই থাকবে। আপনার মূল ওয়ালেট ব্যালেন্স এবং পরিসংখ্যান বন্ধুদের বকেয়া সম্পূর্ণ উপেক্ষা করবে।';

  @override
  String get debt_sync_bullet3_title => 'আপনার অ্যাকাউন্টে সংরক্ষিত';

  @override
  String get debt_sync_bullet3_desc =>
      'অ্যাপ রিস্টার্ট বা পুনরায় ইনস্টল করলেও আপনার পছন্দ স্বয়ংক্রিয়ভাবে মনে রাখা হবে।';

  @override
  String get debt_sync_got_it => 'বুঝেছি';

  @override
  String get debt_status_all => 'সব';

  @override
  String get debt_status_pending => 'বকেয়া';

  @override
  String get debt_status_settled => 'পরিশোধিত';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return 'সময়ে পরিশোধিত ($date)';
  }

  @override
  String get debt_status_paid_on_time => 'সময়ে পরিশোধিত';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return '$days দিন দেরিতে পরিশোধিত ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return '$days দিন দেরিতে পরিশোধিত';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return '$date তারিখে পরিশোধিত';
  }

  @override
  String get debt_status_settled_alone => 'পরিশোধিত';

  @override
  String get debt_status_due_today => 'আজ পরিশোধের দিন!';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিন বিলম্বিত',
      one: '1 দিন বিলম্বিত',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => 'আগামীকাল পরিশোধের দিন';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিনের মধ্যে দেয়',
      one: '1 দিনের মধ্যে দেয়',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => 'বন্ধু (ঋণ দেওয়া)';

  @override
  String get debt_fallback_friend_borrowed => 'বন্ধু (ঋণ নেওয়া)';

  @override
  String debt_given_on_date(String date) {
    return '$date তারিখে দেওয়া হয়েছে';
  }

  @override
  String debt_taken_on_date(String date) {
    return '$date তারিখে নেওয়া হয়েছে';
  }

  @override
  String get debt_repayment_progress => 'পরিশোধের অগ্রগতি';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '$percent% • মোট $total-এর মধ্যে $paid পরিশোধিত';
  }

  @override
  String debt_repay_date(String date) {
    return 'পরিশোধ: $date';
  }

  @override
  String get debt_action_remind => 'রিমাইন্ডার দিন';

  @override
  String get debt_action_settle => 'নিষ্পত্তি';

  @override
  String get debt_action_repay => 'পরিশোধ';

  @override
  String get debt_action_reopen => 'পুনরায় খুলুন';

  @override
  String get debt_empty_filtered_title => 'কোনো মিল পাওয়া যায়নি';

  @override
  String get debt_empty_title => 'এখনও কোনো ঋণ বা দেনার রেকর্ড নেই';

  @override
  String get debt_empty_filtered_subtitle =>
      'উপরে অন্য একটি ফিল্টার নির্বাচন করে দেখুন';

  @override
  String get debt_empty_subtitle =>
      'বন্ধুদের টাকা ধার দিন বা আপনার দেনার হিসাব রাখুন।\nস্বয়ংক্রিয় ব্যয় ও আয় ট্র্যাকিং অন্তর্ভুক্ত!';

  @override
  String get debt_empty_show_all => 'সমস্ত রেকর্ড দেখুন';

  @override
  String get debt_empty_add_first => 'প্রথম রেকর্ড যোগ করুন';

  @override
  String get debt_tab_lent => 'দেওয়া ঋণ';

  @override
  String get debt_tab_borrowed => 'নেওয়া ঋণ';

  @override
  String get debt_sheet_edit_title => 'বকেয়া রেকর্ড সম্পাদনা';

  @override
  String get debt_sheet_new_lent_title => 'নতুন দেওয়া ঋণের রেকর্ড';

  @override
  String get debt_sheet_new_borrow_title => 'নতুন নেওয়া ঋণের রেকর্ড';

  @override
  String get debt_sheet_lent_sub =>
      'পরে ফেরত পাওয়ার জন্য দেওয়া টাকা নথিবদ্ধ করুন';

  @override
  String get debt_sheet_borrow_sub =>
      'পরে পরিশোধের জন্য নেওয়া টাকা নথিবদ্ধ করুন';

  @override
  String get debt_contact_select_title => 'পূর্ববর্তী পরিচিতি নির্বাচন করুন';

  @override
  String get debt_contact_search_hint => 'পরিচিতির নাম খুঁজুন...';

  @override
  String get debt_contact_empty => 'কোনো পরিচিতি পাওয়া যায়নি';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি বকেয়া রেকর্ড',
      one: '1টি বকেয়া রেকর্ড',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => 'পরিশোধের তারিখ';

  @override
  String get debt_date_lent => 'দেওয়ার তারিখ';

  @override
  String get debt_date_borrowed => 'নেওয়ার তারিখ';

  @override
  String get debt_error_enter_valid_amount =>
      'অনুগ্রহ করে একটি সঠিক পরিমাণ লিখুন';

  @override
  String get debt_error_enter_contact => 'অনুগ্রহ করে পরিচিতির নাম লিখুন';

  @override
  String get debt_snack_updated_offline =>
      'রেকর্ড লোকাল ডিভাইসে আপডেট করা হয়েছে! (অনলাইনে এলে সিঙ্ক হবে)';

  @override
  String get debt_snack_saved_offline =>
      'রেকর্ড লোকাল ডিভাইসে সংরক্ষিত হয়েছে! (অনলাইনে এলে সিঙ্ক হবে)';

  @override
  String get debt_snack_updated => 'রেকর্ড আপডেট করা হয়েছে!';

  @override
  String get debt_snack_lent_saved => 'দেওয়া ঋণের রেকর্ড সংরক্ষণ করা হয়েছে!';

  @override
  String get debt_snack_borrow_saved =>
      'নেওয়া ঋণের রেকর্ড সংরক্ষণ করা হয়েছে!';

  @override
  String debt_snack_save_failed(String error) {
    return 'সংরক্ষণ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get debt_error_enter_amount => 'পরিমাণ লিখুন';

  @override
  String get debt_error_enter_valid_number => 'সঠিক সংখ্যা লিখুন';

  @override
  String get debt_amount_label => 'পরিমাণ';

  @override
  String get debt_contact_hint_lent => 'বন্ধু বা পরিচিতির নাম';

  @override
  String get debt_contact_hint_borrow => 'ঋণদাতা বা পরিচিতির নাম';

  @override
  String get debt_error_contact_required => 'পরিচিতির নাম আবশ্যক';

  @override
  String get debt_contact_recent_label => 'সাম্প্রতিক:';

  @override
  String get debt_contact_suggestions_label => 'পরামর্শ:';

  @override
  String debt_contact_more_count(int count) {
    return '+$count আরও';
  }

  @override
  String get debt_timeline_title => 'পরিশোধের সময়সীমা';

  @override
  String get debt_timeline_overdue => 'বিলম্বিত';

  @override
  String debt_timeline_days_remaining(int days) {
    return '$days দিন বাকি';
  }

  @override
  String debt_timeline_in_days(int days) {
    return '$days দিনের মধ্যে';
  }

  @override
  String get debt_quick_3_days => '+3 দিন';

  @override
  String get debt_quick_1_week => '+1 সপ্তাহ';

  @override
  String get debt_quick_2_weeks => '+2 সপ্তাহ';

  @override
  String get debt_quick_1_month => '+1 মাস';

  @override
  String get debt_urgency_flexible => 'নমনীয়';

  @override
  String get debt_urgency_normal => 'সাধারণ';

  @override
  String get debt_urgency_strict => 'কঠোর';

  @override
  String get debt_note_hint => 'নোট বা কারণ (ঐচ্ছিক)';

  @override
  String get debt_remind_switch_label => 'পরিশোধের দিনে মনে করিয়ে দিন';

  @override
  String get debt_btn_update => 'রেকর্ড আপডেট করুন';

  @override
  String get debt_btn_save_lent => 'দেওয়া ঋণের রেকর্ড সংরক্ষণ';

  @override
  String get debt_btn_save_borrow => 'নেওয়া ঋণের রেকর্ড সংরক্ষণ';

  @override
  String debt_reminder_subject(String amount) {
    return 'টাকা পরিশোধের বন্ধুত্বপূর্ণ রিমাইন্ডার ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return 'হ্যালো $name,\\n\\nআশা করি ভালো আছেন! $date তারিখে নেওয়া $amount-এর বিষয়ে একটি রিমাইন্ডার দিচ্ছি।\\nআমাদের কথা অনুযায়ী, পরিশোধের প্রত্যাশিত তারিখ ছিল $dueDate।\\n\\nসুবিধাজনক সময়ে টাকা পাঠানোর ব্যবস্থা করলে ভালো হয়। ধন্যবাদ!';
  }

  @override
  String debt_snack_share_failed(String error) {
    return 'শেয়ার খুলতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get debt_settle_title_lent => 'পাওনা অর্থ নিষ্পত্তি করুন';

  @override
  String get debt_settle_title_borrow => 'দেনা পরিশোধের রেকর্ড করুন';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • অবশিষ্ট: $remaining';
  }

  @override
  String get debt_settle_prompt_lent => 'তারা কত টাকা ফেরত দিয়েছে?';

  @override
  String get debt_settle_prompt_borrow => 'আপনি কত টাকা পরিশোধ করছেন?';

  @override
  String get debt_settle_full_chip => 'সম্পূর্ণ';

  @override
  String get debt_settle_note_hint => 'নোট (ঐচ্ছিক, যেমন GPay, নগদ, অংশ 1)';

  @override
  String get debt_settle_label_settling => 'পরিশোধ করা হচ্ছে';

  @override
  String get debt_settle_label_fully_settled => '✅ সম্পূর্ণ পরিশোধিত';

  @override
  String get debt_settle_label_remaining => 'অবশিষ্ট';

  @override
  String get debt_settle_value_done => 'সম্পন্ন!';

  @override
  String get debt_settle_record_as_income =>
      'আপনার ট্র্যাকারে আয় হিসেবে রেকর্ড করুন';

  @override
  String get debt_settle_record_as_expense =>
      'আপনার ট্র্যাকারে ব্যয় হিসেবে রেকর্ড করুন';

  @override
  String get debt_snack_fully_settled => 'সম্পূর্ণ নিষ্পত্তি হয়েছে!';

  @override
  String debt_snack_partial_payment(String amount) {
    return '$amount-এর আংশিক পরিশোধ রেকর্ড করা হয়েছে।';
  }

  @override
  String get debt_btn_confirm_full_settlement =>
      'সম্পূর্ণ নিষ্পত্তি নিশ্চিত করুন';

  @override
  String get debt_btn_confirm_full_repayment => 'সম্পূর্ণ পরিশোধ নিশ্চিত করুন';

  @override
  String get debt_btn_record_partial_settlement =>
      'আংশিক নিষ্পত্তি রেকর্ড করুন';

  @override
  String get debt_btn_record_partial_repayment => 'আংশিক পরিশোধ রেকর্ড করুন';

  @override
  String get debt_snack_reopened => 'রেকর্ডটি আবার বকেয়া হিসেবে খোলা হয়েছে';

  @override
  String get debt_detail_title => 'বকেয়া রেকর্ডের বিবরণ';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • ঋণ দেওয়া হয়েছে';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • ঋণ নেওয়া হয়েছে';
  }

  @override
  String get debt_detail_direction_lent => 'আপনি দিয়েছেন (পাওনা)';

  @override
  String get debt_detail_direction_borrowed => 'আপনি নিয়েছেন (দেনা)';

  @override
  String get debt_detail_amount_fully_settled => 'সম্পূর্ণ পরিশোধিত';

  @override
  String get debt_detail_amount_remaining => 'অবশিষ্ট ব্যালেন্স';

  @override
  String get debt_detail_amount_to_receive => 'পাওনার পরিমাণ';

  @override
  String get debt_detail_amount_to_repay => 'পরিশোধের পরিমাণ';

  @override
  String debt_detail_of_original(String amount) {
    return 'মূল $amount-এর মধ্যে';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return 'পরিশোধিত: $amount ($percent%)';
  }

  @override
  String get debt_detail_100_repaid => '100% পরিশোধিত';

  @override
  String debt_detail_left_amount(String amount) {
    return 'বাকি: $amount';
  }

  @override
  String get debt_detail_meta_initiated => 'শুরুর তারিখ';

  @override
  String debt_detail_repaid_on(String date) {
    return 'পরিশোধ হয়েছে $date';
  }

  @override
  String get debt_detail_settled => 'পরিশোধিত';

  @override
  String get debt_detail_due_today => 'আজ পরিশোধের দিন';

  @override
  String debt_detail_days_overdue(num days) {
    return '$days দিন বিলম্বিত';
  }

  @override
  String debt_detail_in_days(num days) {
    return '$days দিনের মধ্যে';
  }

  @override
  String get debt_detail_notif_active =>
      'পরিশোধের তারিখের পুশ নোটিফিকেশন রিমাইন্ডার সক্রিয়';

  @override
  String get debt_detail_note_label => 'নোট';

  @override
  String debt_detail_history_title(int count) {
    return 'নিষ্পত্তির ইতিহাস ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return 'মোট: +$amount';
  }

  @override
  String get debt_settlement_note_full => 'সম্পূর্ণ নিষ্পত্তি';

  @override
  String get debt_settlement_note_partial => 'আংশিক পরিশোধ';

  @override
  String get debt_btn_record_settlement => 'নিষ্পত্তি রেকর্ড করুন';

  @override
  String get debt_btn_record_repayment => 'পরিশোধ রেকর্ড করুন';

  @override
  String get debt_btn_send_whatsapp => 'WhatsApp-এ রিমাইন্ডার পাঠান';

  @override
  String get debt_btn_reopen => 'বকেয়া হিসেবে পুনরায় খুলুন';

  @override
  String get debt_status_due_today_caps => 'আজ পরিশোধের দিন';

  @override
  String debt_status_overdue_days_abs(num days) {
    return '$days দিন বিলম্বিত';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return 'বকেয়া • $days দিনের মধ্যে দেয়';
  }

  @override
  String get debt_delete_dialog_title => 'রেকর্ড মুছে ফেলবেন?';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return 'আপনি কি নিশ্চিত যে আপনি $name ($amount)-এর এই ঋণের রেকর্ডটি মুছে ফেলতে চান?';
  }

  @override
  String get debt_delete_linked_txn =>
      'সম্পর্কিত ব্যয়/আয়ের লেনদেনও মুছে ফেলুন';

  @override
  String get debt_snack_deleted => 'রেকর্ড মুছে ফেলা হয়েছে';

  @override
  String get offline_banner_offline =>
      'আপনি অফলাইনে আছেন • ডিভাইসে সংরক্ষিত হচ্ছে';

  @override
  String get offline_banner_online =>
      'আবার অনলাইনে ফিরে এসেছে • পরিবর্তন সিঙ্ক হচ্ছে';

  @override
  String get offline_banner_check => 'পরীক্ষা করুন';

  @override
  String get currency_picker_title_existing =>
      'আপনার দেশ ও মুদ্রা নির্বাচন করুন';

  @override
  String get currency_picker_title_normal => 'দেশ ও মুদ্রা';

  @override
  String get currency_picker_note_existing =>
      'Buddy এখন 195+ দেশকে সমর্থন করে! অনুগ্রহ করে আপনার দেশ নির্বাচন করুন যাতে কারেন্সি প্রতীক এবং অটো-ট্র্যাকিং আপনার স্থানীয় মুদ্রার সাথে মিলে যায়। বিদ্যমান লেনদেনের পরিমাণ অপরিবর্তিত থাকবে।';

  @override
  String get currency_picker_note_normal =>
      'মুদ্রা পরিবর্তন শুধুমাত্র প্রদর্শন প্রতীক এবং অটো-ট্র্যাকিং নিয়ম আপডেট করে। আপনার বিদ্যমান লেনদেনের পরিমাণ রূপান্তরিত হয় না।';

  @override
  String get currency_picker_search_hint => 'দেশ বা মুদ্রা খুঁজুন...';

  @override
  String get currency_picker_select_country => 'একটি দেশ নির্বাচন করুন';

  @override
  String currency_picker_save(String flag, String code) {
    return 'সংরক্ষণ করুন — $flag $code';
  }

  @override
  String get guest_modal_saved_google =>
      'Google-এ অ্যাকাউন্ট সংরক্ষণ করা হয়েছে! ডেটা সুরক্ষিত।';

  @override
  String get guest_modal_merged_success =>
      'সফলভাবে মার্জ করা হয়েছে! সমস্ত গেস্ট ডেটা সংরক্ষণ করা হয়েছে।';

  @override
  String get guest_modal_linked_google =>
      'Google-এর সাথে অ্যাকাউন্ট লিঙ্ক হয়েছে! ডেটা সুরক্ষিত।';

  @override
  String get guest_modal_merged_guest_added =>
      'সফলভাবে মার্জ করা হয়েছে! গেস্ট ডেটা অ্যাকাউন্টে যোগ করা হয়েছে।';

  @override
  String get guest_modal_created_success =>
      'অ্যাকাউন্ট তৈরি হয়েছে! আপনার সমস্ত ডেটা সংরক্ষিত।';

  @override
  String get guest_modal_signed_in_merged =>
      'সাইন ইন সম্পন্ন! গেস্ট লেনদেন অ্যাকাউন্টে মার্জ করা হয়েছে।';

  @override
  String get guest_modal_existing_title => 'বিদ্যমান অ্যাকাউন্ট পাওয়া গেছে';

  @override
  String guest_modal_existing_msg(String email) {
    return '$email-এর একটি অ্যাকাউন্ট ইতিমধ্যে বিদ্যমান। আপনি কি আপনার সমস্ত গেস্ট লেনদেন এই অ্যাকাউন্টে মার্জ করতে চান?';
  }

  @override
  String get guest_modal_btn_merge => 'ডেটা মার্জ করুন';

  @override
  String get guest_modal_account_exists_title => 'অ্যাকাউন্ট ইতিমধ্যে বিদ্যমান';

  @override
  String guest_modal_account_exists_msg(String email) {
    return '$email-এর একটি অ্যাকাউন্ট ইতিমধ্যে নিবন্ধিত। আপনি কি সাইন ইন করে আপনার গেস্ট ডেটা মার্জ করতে চান?';
  }

  @override
  String get guest_modal_btn_signin_merge => 'সাইন ইন ও মার্জ করুন';

  @override
  String get guest_modal_header_save => 'আপনার অ্যাকাউন্ট সংরক্ষণ করুন';

  @override
  String get guest_modal_sub_preserve =>
      'আপনার সমস্ত লেনদেন স্থায়ীভাবে সুরক্ষিত রাখুন';

  @override
  String get guest_modal_sub_merge =>
      'আপনার গেস্ট ডেটা বিদ্যমান অ্যাকাউন্টে মার্জ করুন';

  @override
  String get guest_modal_google_save => 'Google দিয়ে সংরক্ষণ করুন';

  @override
  String get guest_modal_google_signin => 'Google দিয়ে সাইন ইন ও মার্জ করুন';

  @override
  String get guest_modal_divider_save => 'অথবা ইমেইল দিয়ে সংরক্ষণ করুন';

  @override
  String get guest_modal_divider_signin => 'অথবা ইমেইল দিয়ে সাইন ইন করুন';

  @override
  String get guest_modal_btn_save_account => 'অ্যাকাউন্ট সংরক্ষণ করুন';

  @override
  String get guest_modal_btn_signin_merge_data => 'সাইন ইন ও ডেটা মার্জ করুন';

  @override
  String get guest_modal_loading_saving => 'অ্যাকাউন্ট সংরক্ষণ করা হচ্ছে...';

  @override
  String get guest_modal_loading_merging => 'ডেটা মার্জ করা হচ্ছে...';

  @override
  String get guest_modal_hint_password_create =>
      'একটি পাসওয়ার্ড তৈরি করুন (কমপক্ষে 6 অক্ষর)';

  @override
  String get guest_modal_hint_password_enter =>
      'আপনার অ্যাকাউন্ট পাসওয়ার্ড লিখুন';

  @override
  String get profile_action_loading => 'অনুগ্রহ করে অপেক্ষা করুন...';

  @override
  String get profile_action_loading_moment =>
      'অনুগ্রহ করে কিছুক্ষণ অপেক্ষা করুন...';

  @override
  String get profile_member_recent => 'সাম্প্রতিক';

  @override
  String get profile_section_appearance => 'অ্যাপিয়ারেন্স';

  @override
  String get profile_section_help => 'সাহায্য ও সহায়তা';

  @override
  String get profile_rate_playstore => 'Play Store-এ রেটিং দিন';

  @override
  String get profile_rate_playstore_sub =>
      'Buddy পছন্দ হলে দয়া করে একটি রিভিউ দিন';

  @override
  String get profile_report_bug => 'সমস্যা জানান (বাগ রিপোর্ট)';

  @override
  String get profile_request_feature => 'নতুন ফিচারের অনুরোধ করুন';

  @override
  String get profile_buy_chai => 'আমাকে এক কাপ চা খাওয়ান';

  @override
  String get profile_privacy_policy => 'গোপনীয়তা নীতি';

  @override
  String get profile_terms => 'ব্যবহারের শর্তাবলী';

  @override
  String get profile_section_account => 'অ্যাকাউন্ট';

  @override
  String get profile_signin_save => 'সাইন ইন / অ্যাকাউন্ট সংরক্ষণ';

  @override
  String get profile_signin_save_sub =>
      'আপনার সমস্ত গেস্ট ডেটা স্থায়ীভাবে রাখুন';

  @override
  String get profile_logout => 'লগ আউট';

  @override
  String get profile_delete_account => 'অ্যাকাউন্ট মুছে ফেলুন';

  @override
  String get profile_delete_account_sub => 'স্থায়ীভাবে আপনার ডেটা মুছে ফেলে';

  @override
  String get profile_guest_banner_title => 'গেস্ট ডেটা সংরক্ষণ করুন';

  @override
  String get profile_guest_banner_sub =>
      'স্থায়ীভাবে সিঙ্ক করতে সাইন ইন করুন বা অ্যাকাউন্ট তৈরি করুন।';

  @override
  String get profile_guest_user => 'গেস্ট ব্যবহারকারী';

  @override
  String get profile_add_name => 'আপনার নাম যোগ করুন';

  @override
  String get profile_guest_signin_badge => 'সাইন ইন';

  @override
  String get profile_guest_tap_save =>
      'সাইন ইন করতে ও লেনদেন সংরক্ষণ করতে ট্যাপ করুন';

  @override
  String profile_member_since(String date) {
    return 'সদস্য হয়েছেন $date থেকে';
  }

  @override
  String get profile_balance_this_month => 'এই মাসের ব্যালেন্স';

  @override
  String get profile_income_chip => 'আয়';

  @override
  String get profile_expenses_chip => 'ব্যয়';

  @override
  String get profile_stat_top_category => 'শীর্ষ বিভাগ';

  @override
  String get profile_stat_saved => 'সঞ্চিত';

  @override
  String get profile_stat_transactions => 'লেনদেন';

  @override
  String get profile_theme_system => 'সিস্টেম';

  @override
  String get profile_theme_light => 'লাইট';

  @override
  String get profile_theme_dark => 'ডার্ক';

  @override
  String get profile_name_updated => 'নাম আপডেট হয়েছে';

  @override
  String get profile_edit_name_title => 'নাম সম্পাদনা';

  @override
  String get profile_edit_name_sub =>
      'আপনার প্রোফাইল এবং রিপোর্টে যে নাম প্রদর্শন করতে চান তা লিখুন।';

  @override
  String get profile_edit_name_hint => 'আপনার নাম';

  @override
  String get profile_btn_cancel => 'বাতিল করুন';

  @override
  String get profile_btn_save => 'সংরক্ষণ করুন';

  @override
  String get profile_logout_guest_title => 'গেস্ট হিসেবে লগ আউট করবেন?';

  @override
  String get profile_logout_guest_msg =>
      'আপনার সমস্ত লেনদেন, বিভাগ এবং ঋণ স্থায়ীভাবে মুছে ফেলা হবে।\\n\\nসব ডেটা সুরক্ষিত রাখতে প্রথমে অ্যাকাউন্ট সংরক্ষণ করুন!';

  @override
  String get profile_logout_guest_btn_delete => 'লগ আউট ও মুছে ফেলুন';

  @override
  String get profile_logout_guest_btn_save => 'প্রথমে অ্যাকাউন্ট সংরক্ষণ করুন';

  @override
  String get profile_logout_title => 'লগ আউট করবেন?';

  @override
  String get profile_logout_msg =>
      'আপনার ডেটা দেখতে আপনাকে আবার সাইন ইন করতে হবে।';

  @override
  String get profile_action_clearing_guest => 'গেস্ট ডেটা মুছে ফেলা হচ্ছে...';

  @override
  String get profile_action_logging_out => 'লগ আউট হচ্ছে...';

  @override
  String get profile_delete_title => 'অ্যাকাউন্ট মুছে ফেলবেন?';

  @override
  String get profile_delete_msg =>
      'এটি স্থায়ীভাবে আপনার অ্যাকাউন্ট এবং সমস্ত ডেটা মুছে ফেলবে। এটি আর ফিরিয়ে আনা যাবে না।';

  @override
  String get profile_delete_btn_confirm => 'মুছে ফেলুন';

  @override
  String get profile_delete_cannot_undo => 'এই কাজটি আর ফিরিয়ে আনা যাবে না।';

  @override
  String get profile_action_deleting_account => 'অ্যাকাউন্ট মুছে ফেলা হচ্ছে...';

  @override
  String get profile_delete_success => 'অ্যাকাউন্ট সফলভাবে মুছে ফেলা হয়েছে';

  @override
  String get profile_verify_title => 'যাচাইকরণ প্রয়োজন';

  @override
  String get profile_verify_msg =>
      'আপনার অ্যাকাউন্ট মুছতে Google-এর পরিচয় যাচাই প্রয়োজন। আপনি কি এখন Google দিয়ে যাচাই করতে চান?';

  @override
  String get profile_verify_btn_confirm => 'যাচাই করুন ও মুছুন';

  @override
  String get profile_verify_cancelled =>
      'অ্যাকাউন্ট মুছে ফেলা বাতিল করা হয়েছে।';

  @override
  String get profile_action_verifying_google => 'পরিচয় যাচাই করা হচ্ছে...';

  @override
  String get profile_verify_google_cancelled =>
      'Google যাচাইকরণ বাতিল করা হয়েছে। অ্যাকাউন্ট মোছা হয়নি।';

  @override
  String get profile_action_verifying_pwd => 'পাসওয়ার্ড যাচাই করা হচ্ছে...';

  @override
  String get profile_verify_pwd_incorrect =>
      'ভুল পাসওয়ার্ড। অ্যাকাউন্ট মোছা হয়নি।';

  @override
  String get profile_final_confirm_title => 'চূড়ান্ত নিশ্চিতকরণ';

  @override
  String get profile_final_confirm_prefix =>
      'আপনার অ্যাকাউন্ট ও সমস্ত ডেটা স্থায়ীভাবে মুছে ফেলতে নিচে ';

  @override
  String get profile_final_confirm_keyword => 'DELETE';

  @override
  String get profile_final_confirm_suffix => ' টাইপ করুন।';

  @override
  String get profile_final_confirm_btn => 'সব কিছু মুছে ফেলুন';

  @override
  String get profile_pwd_confirm_title => 'পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get profile_pwd_confirm_msg =>
      'স্থায়ীভাবে মুছে ফেলার অনুমতি দিতে অনুগ্রহ করে আপনার অ্যাকাউন্টের পাসওয়ার্ড লিখুন।';

  @override
  String get profile_pwd_confirm_hint => 'আপনার পাসওয়ার্ড';

  @override
  String get profile_pwd_confirm_btn => 'অ্যাকাউন্ট মুছে ফেলুন';

  @override
  String profile_snack_error(String error) {
    return 'ত্রুটি: $error';
  }

  @override
  String get feedback_err_play_store => 'Google Play Store খোলা যায়নি';

  @override
  String feedback_info_email_copied(String email) {
    return 'কোনো মেল অ্যাপ পাওয়া যায়নি। ডেভেলপারের ইমেইল ($email) ক্লিপবোর্ডে কপি করা হয়েছে!';
  }

  @override
  String support_snack_copied(String url) {
    return 'সাপোর্ট লিঙ্ক ক্লিপবোর্ডে কপি করা হয়েছে: $url';
  }

  @override
  String get support_prompt_title => 'Buddy পছন্দ হচ্ছে? ☕';

  @override
  String get support_prompt_msg =>
      'আপনি এক মাসেরও বেশি সময় ধরে Buddy দিয়ে খরচ ট্র্যাক করছেন! 💛\\n\\nBuddy সম্পূর্ণ বিনামূল্যে এবং বিজ্ঞাপন-মুক্ত। এটি যদি আপনার আর্থিক জীবন সহজ করে থাকে, তবে অ্যাপটির উন্নতি বজায় রাখতে ডেভেলপারকে এক কাপ চা খাওয়াতে পারেন!';

  @override
  String get support_prompt_btn_chai => 'আমাকে এক কাপ চা খাওয়ান ☕';

  @override
  String get support_prompt_btn_rate => 'অ্যাপ রেট করুন / মতামত দিন';

  @override
  String get support_prompt_btn_later => 'হয়তো পরে';

  @override
  String legal_err_cannot_open(String label) {
    return '$label খোলা যায়নি';
  }

  @override
  String legal_err_opening(String label, String error) {
    return '$label খুলতে ত্রুটি: $error';
  }

  @override
  String get nav_home => 'হোম';

  @override
  String get nav_stats => 'পরিসংখ্যান';

  @override
  String get nav_debts => 'ঋণ';

  @override
  String get nav_profile => 'প্রোফাইল';

  @override
  String csv_import_err_prefix(String error) {
    return 'ইম্পোর্ট ত্রুটি: $error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return 'ইম্পোর্ট ব্যর্থ হয়েছে: $message';
  }

  @override
  String get csv_import_btn_keep_saved => 'সংরক্ষিত রাখুন';

  @override
  String get csv_import_btn_undo_now => 'এখনই পূর্বাবস্থায় ফেরান';

  @override
  String csv_import_undo_failed(String error) {
    return 'পূর্বাবস্থায় ফেরানো ব্যর্থ হয়েছে: $error';
  }

  @override
  String get csv_import_no_categories_type =>
      'এই ধরনের জন্য কোনো বিভাগ পাওয়া যায়নি';

  @override
  String get settings_btn_enable => 'চালু করুন';

  @override
  String get notif_action_yes => '✅ হ্যাঁ, যোগ করুন';

  @override
  String get notif_action_no => '❌ না, উপেক্ষা করুন';

  @override
  String notif_duplicate_big_text(int count) {
    return 'গত 24 ঘণ্টায় $countটি অনুরূপ লেনদেন পাওয়া গেছে।\\n\\nএই লেনদেনটি যোগ করতে \"হ্যাঁ\" বা উপেক্ষা করতে \"না\" ট্যাপ করুন।';
  }

  @override
  String get notif_duplicate_big_title => '⚠️ সম্ভাব্য ডুপ্লিকেট';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ ডুপ্লিকেট লেনদেন?';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) - $countটি অনুরূপ পাওয়া গেছে';
  }

  @override
  String get notif_added_big_text =>
      'আপনার লেনদেনটি স্বয়ংক্রিয়ভাবে আপনার এক্সপেন্স ট্র্যাকার-এ যোগ করা হয়েছে।';

  @override
  String get notif_added_title => '✅ লেনদেন যোগ করা হয়েছে';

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
    return '📅 আসন্ন: $person-এর কাছে $amount পাওনা আছে';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 আসন্ন: $person-কে আপনার $amount পরিশোধ করতে হবে';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return '$person-এর 2 দিনের মধ্যে $amount পরিশোধ করার কথা। আপনি একটি রিমাইন্ডার পাঠাতে পারেন!';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return '$person-কে আপনার $amount পরিশোধ করার সময়সীমা 2 দিনের মধ্যে। প্রস্তুত থাকুন!';
  }

  @override
  String get notif_debt_advance_summary => '2 দিনের মধ্যে দেয়';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 আজ ঋণ পরিশোধের দিন: $person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 আজ ঋণ পরিশোধের দিন: $person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return '$person-এর আজ $amount পরিশোধ করার কথা। বিস্তারিত দেখতে ট্যাপ করুন!';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return 'আজ $person-কে $amount পরিশোধ করার নির্ধারিত দিন।';
  }

  @override
  String get notif_debt_due_summary_lend => 'ঋণগ্রহীতার পরিশোধ বাকি';

  @override
  String get notif_debt_due_summary_borrow => 'ঋণদাতার পরিশোধ বাকি';

  @override
  String csv_export_err_prefix(String error) {
    return 'এক্সপোর্ট ত্রুটি: $error';
  }

  @override
  String get settings_snack_enable_buddy =>
      'নোটিফিকেশন অ্যাক্সেস সেটিংসে \"Buddy\" চালু করুন, তারপর ফিরে আসুন';

  @override
  String get pdf_receipt_income => 'আয়ের রসিদ';

  @override
  String get pdf_receipt_expense => 'ব্যয়ের রসিদ';

  @override
  String pdf_receipt_number(String shortId) {
    return 'রসিদ #$shortId';
  }

  @override
  String get pdf_receipt_total_income => 'প্রাপ্ত মোট আয়';

  @override
  String get pdf_receipt_total_expense => 'পরিশোধিত মোট পরিমাণ';

  @override
  String get pdf_receipt_verified => '[OK] Buddy-তে যাচাইকৃত ও সংরক্ষিত';

  @override
  String get pdf_receipt_specs => 'লেনদেনের বিবরণ';

  @override
  String get pdf_col_category => 'বিভাগ';

  @override
  String get pdf_col_type => 'লেনদেনের ধরন';

  @override
  String get pdf_col_date => 'নথিবদ্ধ করার তারিখ';

  @override
  String get pdf_col_time => 'নথিবদ্ধ করার সময়';

  @override
  String get pdf_col_entry_method => 'এন্ট্রির মাধ্যম';

  @override
  String get pdf_col_reference => 'অভ্যন্তরীণ রেফারেন্স';

  @override
  String get pdf_notes_remarks => 'নোট ও মন্তব্য';

  @override
  String get pdf_kpi_total_income => 'মোট আয়';

  @override
  String get pdf_kpi_total_expense => 'মোট ব্যয়';

  @override
  String get pdf_kpi_net_balance => 'নেট ব্যালেন্স';

  @override
  String get pdf_kpi_savings_rate => 'সঞ্চয় হার';

  @override
  String pdf_itemized_log(int count) {
    return 'বিস্তারিত লেনদেন লগ ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return 'পৃষ্ঠা $page / $total';
  }

  @override
  String get lang_picker_footer_note => 'কিছু অনুবাদ মেশিন-সহায়তাপ্রাপ্ত।';

  @override
  String get nav_home_short => 'হোম';

  @override
  String get nav_stats_short => 'পরিসংখ্যান';

  @override
  String get nav_debts_short => 'ঋণ';

  @override
  String get nav_profile_short => 'প্রোফাইল';

  @override
  String get home_tab_balance_short => 'ব্যালেন্স';

  @override
  String get home_tab_income_short => 'আয়';

  @override
  String get home_tab_expense_short => 'ব্যয়';

  @override
  String get type_income_short => 'আয়';

  @override
  String get type_expense_short => 'ব্যয়';

  @override
  String get debt_tab_to_receive_short => 'পাওনা';

  @override
  String get debt_tab_to_pay_short => 'দেনা';

  @override
  String get debt_tab_lent_short => 'দেওয়া ঋণ';

  @override
  String get debt_tab_borrowed_short => 'নেওয়া ঋণ';

  @override
  String get debt_status_all_short => 'সব';

  @override
  String get debt_status_pending_short => 'বকেয়া';

  @override
  String get debt_status_settled_short => 'পরিশোধিত';

  @override
  String get debt_urgency_flexible_short => 'নমনীয়';

  @override
  String get debt_urgency_normal_short => 'সাধারণ';

  @override
  String get debt_urgency_strict_short => 'কঠোর';

  @override
  String get common_save_short => 'সংরক্ষণ করুন';

  @override
  String get common_cancel_short => 'বাতিল করুন';

  @override
  String get common_done_short => 'সম্পন্ন';

  @override
  String get txn_save_expense_short => 'ব্যয় সংরক্ষণ করুন';

  @override
  String get txn_save_income_short => 'আয় সংরক্ষণ করুন';

  @override
  String get cat_save_button_short => 'বিভাগ সংরক্ষণ করুন';

  @override
  String get debt_btn_save_lent_short => 'দেওয়া ঋণের রেকর্ড সংরক্ষণ';

  @override
  String get debt_btn_save_borrow_short => 'নেওয়া ঋণের রেকর্ড সংরক্ষণ';

  @override
  String get debt_btn_record_settlement_short => 'নিষ্পত্তি রেকর্ড করুন';

  @override
  String get guest_modal_google_save_short => 'Google দিয়ে সংরক্ষণ করুন';

  @override
  String get guest_modal_btn_save_account_short => 'অ্যাকাউন্ট সংরক্ষণ করুন';

  @override
  String get filtered_toggle_today_short => 'আজ';

  @override
  String get filtered_toggle_this_month_short => 'এই মাস';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return '$totalটি সারি পড়া হয়েছে: $readyটি প্রস্তুত, $duplicatesটি ডুপ্লিকেট, $errorsটি ত্রুটি, $skippedটি এড়ানো হয়েছে';
  }

  @override
  String get csv_import_reconciliation_tap_hint =>
      'এড়ানো সারি ও কারণ দেখতে ট্যাপ করুন';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return 'এড়ানো সারি ($count)';
  }

  @override
  String get csv_import_skipped_blank => 'ফাঁকা সারি';

  @override
  String get csv_import_skipped_summary => 'সারাংশ বা মোট সারি';

  @override
  String get csv_import_skipped_header => 'পুনরাবৃত্ত হেডার সারি';

  @override
  String get csv_import_skipped_preamble => 'বিবৃতি শিরোনাম লাইন';

  @override
  String get csv_import_skipped_transfer =>
      'ট্রান্সফার (ডিফল্টরূপে বাদ দেওয়া)';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countটি সারিতে কোনো বিভাগ ছিল না এবং এগুলো Other হিসেবে আমদানি হবে',
      one: '1টি সারিতে কোনো বিভাগ ছিল না এবং এটি Other হিসেবে আমদানি হবে',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button => 'বাতিল সারি সংরক্ষণ করুন';

  @override
  String get csv_import_save_rejected_button_short => 'বাতিল সংরক্ষণ';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return '$countটি বাতিল সারি Downloads-এ $fileName নামে সংরক্ষিত হয়েছে';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return 'এই $countটি সারিকে ব্যয় হিসেবে ধরুন';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return '$countটি ব্যয়';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return 'এই $countটি সারিকে আয় হিসেবে ধরুন';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return '$countটি আয়';
  }

  @override
  String get csv_import_no_transactions_found =>
      'এই ফাইলে কোনো লেনদেন পাওয়া যায়নি।';

  @override
  String get csv_import_unclosed_quote_banner =>
      'সম্ভবত বন্ধ না করা উদ্ধৃতি চিহ্ন পাওয়া গেছে। আমদানির আগে ত্রুটির তালিকা দেখুন।';

  @override
  String get csv_import_intro_title => 'লেনদেন ইম্পোর্ট করুন';

  @override
  String get csv_import_intro_body =>
      'যেকোনো ব্যাংক/অ্যাপ CSV বা Buddy এক্সপোর্ট ফাইলে কাজ করে। Excel ফাইলের জন্য প্রথমে Save As > CSV করুন।';

  @override
  String get csv_import_choose_file_btn => 'ফাইল বেছে নিন';

  @override
  String get csv_import_download_sample_btn => 'নমুনা ফাইল ডাউনলোড';

  @override
  String csv_import_sample_saved(String fileName) {
    return 'নমুনা ফাইল $fileName নামে সেভ হয়েছে';
  }

  @override
  String get csv_import_reading_file => 'ফাইল পড়া হচ্ছে…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি লেনদেন পাওয়া গেছে',
      one: '1টি লেনদেন পাওয়া গেছে',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => 'প্রস্তুত';

  @override
  String get csv_import_status_attention => 'নজর দিন';

  @override
  String get csv_import_status_attention_short => 'নজর দিন';

  @override
  String get csv_import_status_skipped => 'বাদ দেওয়া';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return 'সনাক্ত: $delimiter, $dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => 'কমা-পৃথক';

  @override
  String get csv_import_delimiter_word_semicolon => 'সেমিকোলন-পৃথক';

  @override
  String get csv_import_delimiter_word_tab => 'ট্যাব-পৃথক';

  @override
  String get csv_import_delimiter_word_pipe => 'পাইপ-পৃথক';

  @override
  String get csv_import_date_word_dmy => 'দিন/মাস/বছর';

  @override
  String get csv_import_date_word_mdy => 'মাস/দিন/বছর';

  @override
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  ) {
    return '$sample-কে $currentDate হিসেবে পড়া হচ্ছে। $alternateDate করবেন?';
  }

  @override
  String get csv_import_switch_btn => 'পরিবর্তন';

  @override
  String get csv_import_keep_btn => 'এভাবেই রাখুন';

  @override
  String get csv_import_encoding_tie_question => 'সঠিক পাঠ্য ধরন বেছে নিন:';

  @override
  String get csv_import_match_title => 'কলাম মিলান';

  @override
  String get csv_import_match_subtitle =>
      'আপনার ফাইলের প্রতিটি কলামে কী আছে তা Buddy-কে জানান।';

  @override
  String get csv_import_match_continue => 'সারসংক্ষেপে যান';

  @override
  String csv_import_sample_values_label(String examples) {
    return 'নমুনা: $examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return 'এটি হলো $role';
  }

  @override
  String get csv_import_preview_top_title => 'লেনদেনের পূর্বরূপ';

  @override
  String get csv_import_see_all => 'সব দেখুন';

  @override
  String get csv_import_filter_all => 'সব';

  @override
  String get csv_import_zero_disabled_reason =>
      'ইম্পোর্ট করার মতো কোনো লেনদেন নেই';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি নতুন ক্যাটাগরি তৈরি হবে',
      one: '1টি নতুন ক্যাটাগরি তৈরি হবে',
      zero: 'সব ক্যাটাগরি মিলেছে',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other => 'সব অমিল \'Other\'-এ রাখুন';

  @override
  String get csv_import_put_all_other_short => 'সব Other-এ';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ইতিমধ্যেই Buddy-তে আছে (বাদ দেওয়া হয়েছে)',
      one: '1টি ইতিমধ্যেই Buddy-তে আছে (বাদ দেওয়া হয়েছে)',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => 'লেনদেন দেখুন';

  @override
  String get csv_import_overflow_not_right => 'ঠিকমতো পড়ছে না?';

  @override
  String get csv_import_advanced_title => 'উন্নত বিকল্প';

  @override
  String get csv_import_fix_everything => 'সম্ভব সব ঠিক করুন';

  @override
  String get csv_import_fix_everything_short => 'সব ঠিক করুন';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: '$fixedটি সমস্যা সমাধান হয়েছে',
      one: '1টি সমস্যা সমাধান হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সারির ধরন অজানা',
      one: '1টি সারির ধরন অজানা',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc =>
      'এগুলো খরচ, আয় নাকি বাদ যাবে তা বাছুন।';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আয়ে ঋণাত্মক পরিমাণ',
      one: '1টি আয়ে ঋণাত্মক পরিমাণ',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc => 'ঋণাত্মক আয় সাধারণত খরচ হয়।';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সারির তারিখ ভুল',
      one: '1টি সারির তারিখ ভুল',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc =>
      'একটি তারিখ বেছে নিন, আগের সঠিক তারিখ ব্যবহার করুন বা বাদ দিন।';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সারির পরিমাণ ভুল বা 0',
      one: '1টি সারির পরিমাণ ভুল বা 0',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc =>
      'পরিমাণ অনুমান করা যাবে না। ঠিক করতে ট্যাপ করুন বা বাদ দিন।';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সারিতে অতিরিক্ত কলাম',
      one: '1টি সারিতে অতিরিক্ত কলাম',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc =>
      'নোটে কমা থাকার কারণে অতিরিক্ত কলাম হতে পারে।';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সারিতে উদ্ধৃতি চিহ্ন খোলা আছে',
      one: '1টি সারিতে উদ্ধৃতি চিহ্ন খোলা আছে',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc =>
      'অসম্পূর্ণ উদ্ধৃতি চিহ্ন একাধিক লাইনকে এক করে ফেলতে পারে।';

  @override
  String get csv_import_action_expense => 'খরচ';

  @override
  String get csv_import_action_income => 'আয়';

  @override
  String get csv_import_action_skip_these => 'বাদ দিন';

  @override
  String get csv_import_action_treat_expense => 'খরচ হিসেবে ধরুন';

  @override
  String get csv_import_action_pick_date => 'সবগুলোর জন্য তারিখ বাছুন';

  @override
  String get csv_import_action_prev_date => 'আগের সঠিক তারিখ ব্যবহার করুন';

  @override
  String get csv_import_action_merge_note => 'অতিরিক্ত লেখা নোটে যোগ করুন';

  @override
  String get csv_import_action_skip_damaged => 'ক্ষতিগ্রস্ত অংশ বাদ দিন';

  @override
  String get csv_import_action_cancel_file => 'বাতিল করে ফাইল ঠিক করুন';

  @override
  String get csv_import_action_keep_skipped => 'বাদ রাখা থাকুক';

  @override
  String get csv_import_action_as_expense => 'খরচ হিসেবে ইম্পোর্ট';

  @override
  String get csv_import_action_as_income => 'আয় হিসেবে ইম্পোর্ট';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ছোট পরিবর্তন',
      one: '1টি ছোট পরিবর্তন',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অ-লেনদেন লাইন উপেক্ষা করা হয়েছে',
      one: '1টি অ-লেনদেন লাইন উপেক্ষা করা হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => 'সারি সম্পাদনা';

  @override
  String get csv_import_edit_save_include => 'সেভ ও যুক্ত করুন';

  @override
  String get csv_import_edit_amount_error => '0-এর বেশি পরিমাণ লিখুন';

  @override
  String get csv_import_sample_rows_hint =>
      'সম্পাদনা করতে যেকোনো সারিতে ট্যাপ করুন';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'শেষ ইম্পোর্ট: $countটি লেনদেন ($date)',
      one: 'শেষ ইম্পোর্ট: 1টি লেনদেন ($date)',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি পরিবর্তন সিঙ্কের অপেক্ষায়',
      one: '১টি পরিবর্তন সিঙ্কের অপেক্ষায়',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count সিঙ্ক হচ্ছে';
  }

  @override
  String get auth_pending_sync_title => 'অ-সিঙ্ককৃত পরিবর্তন';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countটি পরিবর্তন এখনও সিঙ্ক হয়নি। সাইন আউট করলে সেগুলো হারাতে পারে।',
      one: '১টি পরিবর্তন এখনও সিঙ্ক হয়নি। সাইন আউট করলে এটি হারাতে পারে।',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => 'অপেক্ষা করুন';

  @override
  String get auth_pending_sync_sign_out_anyway => 'তবুও সাইন আউট করুন';

  @override
  String get auth_pending_sync_delete_anyway => 'তবুও চালিয়ে যান';

  @override
  String get draft_restored_hint => 'খসড়া পুনরুদ্ধার হয়েছে';

  @override
  String get draft_discard_btn => 'বাতিল';

  @override
  String import_interrupted_title(int saved, int total) {
    return 'ইমপোর্ট বিঘ্নিত হয়েছে: $total-এর মধ্যে $saved সংরক্ষিত';
  }

  @override
  String get import_interrupted_continue => 'চালিয়ে যান';

  @override
  String get import_interrupted_undo => 'পূর্বাবস্থায় ফেরান';

  @override
  String get import_interrupted_keep => 'যা সংরক্ষিত হয়েছে তা রাখুন';

  @override
  String get import_limit_disabled_msg =>
      'CSV ইমপোর্ট সাময়িকভাবে অনুপলব্ধ। অনুগ্রহ করে পরে আবার চেষ্টা করুন।';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return 'আরেকটি ইমপোর্ট শুরু করার আগে $seconds সেকেন্ড অপেক্ষা করুন।';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return 'আজকের ইমপোর্ট সীমা ($used/$limit সারি) পূর্ণ হয়েছে। আগামীকালের জন্য মুলতুবি ইমপোর্ট হিসেবে সংরক্ষণ করবেন?';
  }

  @override
  String get import_limit_over_cap_title => 'বড় ইমপোর্ট ভাগ করুন';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return 'এখন $total-এর মধ্যে কেবল $allowedটি সারি ইমপোর্ট করা যাবে (আজ ব্যবহৃত $used/$dailyCap)। এখন $allowedটি ইমপোর্ট করে বাকি $remainingটি মুলতুবি রাখবেন?';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return 'এখন $countটি ইমপোর্ট করুন';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return 'মুলতুবি রাখুন ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return 'আজকের ইমপোর্ট অবশিষ্ট: $limit-এর মধ্যে $remaining';
  }

  @override
  String settings_pending_import_title(int count) {
    return 'মুলতুবি CSV ইমপোর্ট ($count)';
  }

  @override
  String get settings_pending_import_subtitle =>
      'বাকি সারিগুলো পুনরায় শুরু বা বাতিল করতে ট্যাপ করুন';

  @override
  String get settings_pending_import_resume => 'ইমপোর্ট চালিয়ে যান';

  @override
  String get settings_pending_import_discard => 'বাতিল করুন';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return 'আবার এক্সপোর্ট করার আগে $seconds সেকেন্ড অপেক্ষা করুন।';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return '$deletedটি আইটেম সরানো হয়েছে ($remainingটি মোছা যায়নি — আবার চেষ্টা করতে Undo ট্যাপ করুন)।';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return 'ক্লাউড রাইট সীমা পূর্ণ হয়েছে। $savedটি সংরক্ষিত; বাকি সারিগুলো স্থানীয়ভাবে সুরক্ষিত আছে।';
  }

  @override
  String get windowed_loading_older_transactions =>
      'পুরানো লেনদেন লোড হচ্ছে...';

  @override
  String get windowed_load_older_error => 'পুরানো লেনদেন লোড করা যায়নি।';

  @override
  String get windowed_retry_btn => 'আবার চেষ্টা করুন';

  @override
  String get windowed_search_older_btn => 'পুরানো লেনদেন খুঁজুন';

  @override
  String get windowed_search_older_desc =>
      'সাম্প্রতিক সময়ের আগের লেনদেন লোড করুন।';

  @override
  String get windowed_full_export_warn_title =>
      'সম্পূর্ণ ইতিহাস রপ্তানি করবেন?';

  @override
  String get windowed_full_export_warn_body =>
      'সাম্প্রতিক সময়ের বাইরের পুরানো লেনদেন একবার লোড হয়ে এই ডিভাইসে সংরক্ষিত হবে।';

  @override
  String get windowed_full_export_confirm_btn => 'সব রপ্তানি করুন';
}
