// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => 'محفوظ کریں';

  @override
  String get common_cancel => 'منسوخ کریں';

  @override
  String get common_delete => 'حذف کریں';

  @override
  String get common_edit => 'ترمیم کریں';

  @override
  String get common_done => 'مکمل';

  @override
  String get common_ok => 'ٹھیک ہے';

  @override
  String get common_close => 'بند کریں';

  @override
  String get common_add => 'شامل کریں';

  @override
  String get common_back => 'واپس';

  @override
  String get common_loading => 'لوڈ ہو رہا ہے…';

  @override
  String get common_error => 'کچھ خرابی پیش آگئی۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get common_retry => 'دوبارہ کوشش کریں';

  @override
  String get common_confirm => 'تصدیق کریں';

  @override
  String get lang_picker_title => 'زبان منتخب کریں';

  @override
  String get lang_picker_subtitle =>
      'آپ ترتیبات میں اسے کسی بھی وقت تبدیل کر سکتے ہیں۔';

  @override
  String get lang_picker_continue => 'جاری رکھیں';

  @override
  String get settings_language => 'زبان';

  @override
  String get settings_language_subtitle => 'ایپ کی ڈسپلے زبان منتخب کریں';

  @override
  String get settings_title => 'ترتیبات';

  @override
  String get settings_subtitle => 'Buddy کو اپنی مرضی کے مطابق بنائیں';

  @override
  String get settings_chip_autodetect => 'خودکار شناخت';

  @override
  String get settings_chip_on => 'آن';

  @override
  String get settings_chip_off => 'آف';

  @override
  String get settings_chip_theme => 'تھیم';

  @override
  String get settings_section_appearance => 'ظاہری شکل';

  @override
  String get settings_section_currency_region => 'کرنسی اور خطہ';

  @override
  String get settings_country_currency_title => 'ملک اور کرنسی';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol  (صرف دکھانے کے لیے — رقم تبدیل نہیں کی جاتی)';
  }

  @override
  String get settings_non_india_tip_active =>
      'خودکار ٹریکنگ کے لیے، اپنی بینک ایپ میں لین دین کے الرٹس آن کریں۔ Buddy خودکار طور پر ان کا پتہ لگا لے گا۔';

  @override
  String get settings_non_india_tip_pending =>
      'آپ کے ملک کے لیے خودکار شناخت آہستہ آہستہ شروع کی جا رہی ہے۔ فی الحال دستی طور پر لین دین شامل کریں — تیار ہونے پر یہ خود فعال ہو جائے گا۔';

  @override
  String get settings_section_home_balance => 'ہوم بیلنس';

  @override
  String get settings_home_balance_debts_title => 'قرض لینا اور دینا شامل کریں';

  @override
  String get settings_home_balance_debts_sub_on =>
      'قرضے آپ کے بیلنس میں شمار ہوتے ہیں';

  @override
  String get settings_home_balance_debts_sub_off =>
      'قرضے الگ سے ٹریک کیے جاتے ہیں';

  @override
  String get settings_section_smart_tracking => 'سمارٹ ٹریکنگ';

  @override
  String get settings_smart_tracking_title => 'بینک نوٹیفیکیشنز ٹریک کریں';

  @override
  String get settings_smart_tracking_subtitle =>
      'موصول ہونے والے لین دین خودکار طور پر ریکارڈ کریں';

  @override
  String get settings_battery_optimization_title =>
      'بیٹری آپٹیمائزیشن غیر فعال کریں';

  @override
  String get settings_battery_optimization_subtitle =>
      'پس منظر میں شناخت کو قابل اعتماد رکھتا ہے';

  @override
  String get settings_autostart_title => 'آٹو اسٹارٹ تک رسائی فعال کریں';

  @override
  String get settings_autostart_subtitle =>
      'Vivo، Xiaomi، Oppo اور Samsung پر لازمی ہے';

  @override
  String get settings_snack_auto_detect_enabled => 'خودکار شناخت فعال ہو گئی!';

  @override
  String get settings_snack_auto_detect_disabled =>
      'خودکار شناخت غیر فعال کر دی گئی';

  @override
  String settings_snack_error_toggle(String error) {
    return 'خرابی: $error';
  }

  @override
  String get settings_section_data => 'ڈیٹا';

  @override
  String get settings_clear_today_title => 'آج کا ڈیٹا صاف کریں';

  @override
  String get settings_clear_today_subtitle =>
      'صرف آج ریکارڈ کیے گئے اندراجات حذف کریں';

  @override
  String get settings_clear_today_dialog_title => 'آج کا ڈیٹا صاف کریں؟';

  @override
  String get settings_clear_today_dialog_msg =>
      'یہ آج کے تمام لین دین کو حذف کر دے گا۔ اسے واپس نہیں لایا جا سکتا۔';

  @override
  String settings_snack_deleted_today(int count) {
    return 'آج کے $count لین دین حذف کر دیے گئے';
  }

  @override
  String get settings_clear_month_title => 'اس مہینے کا ڈیٹا صاف کریں';

  @override
  String get settings_clear_month_subtitle =>
      'اس مہینے ریکارڈ کیے گئے اندراجات حذف کریں';

  @override
  String get settings_clear_month_dialog_title => 'اس مہینے کا ڈیٹا صاف کریں؟';

  @override
  String get settings_clear_month_dialog_msg =>
      'یہ اس مہینے کے تمام لین دین کو حذف کر دے گا۔ اسے واپس نہیں لایا جا سکتا۔';

  @override
  String settings_snack_deleted_month(int count) {
    return 'اس مہینے کے $count لین دین حذف کر دیے گئے';
  }

  @override
  String get settings_clear_all_title => 'تمام ڈیٹا صاف کریں';

  @override
  String get settings_clear_all_subtitle =>
      'ہر لین دین کو مستقل طور پر صاف کریں';

  @override
  String get settings_clear_all_dialog_title => 'تمام ڈیٹا صاف کریں؟';

  @override
  String get settings_clear_all_dialog_msg =>
      'یہ تمام لین دین کو مستقل طور پر حذف کر دے گا۔ اسے واپس نہیں لایا جا سکتا۔';

  @override
  String get settings_snack_all_data_cleared => 'تمام ڈیٹا صاف کر دیا گیا';

  @override
  String settings_undo_import_failed(String error) {
    return 'واپسی ناکام رہی: $error';
  }

  @override
  String get settings_section_help_support => 'مدد اور سپورٹ';

  @override
  String get settings_rate_play_title => 'Google Play پر ریٹنگ دیں';

  @override
  String get settings_rate_play_subtitle =>
      'Play Store پر اپنے تاثرات اور ریٹنگ کا اشتراک کریں';

  @override
  String get settings_report_bug_title => 'خرابی کی اطلاع دیں';

  @override
  String get settings_report_bug_subtitle =>
      'مسئلے کی تفصیلات براہ راست ڈویلپر کو ای میل کریں';

  @override
  String get settings_request_feature_title => 'نئی خصوصیت کی درخواست کریں';

  @override
  String get settings_request_feature_subtitle =>
      'Buddy کو بہتر بنانے کے لیے اپنی تجاویز شیئر کریں';

  @override
  String get settings_buy_chai_title => 'ڈویلپر کو چائے پلائیں ☕';

  @override
  String get settings_buy_chai_subtitle => 'Buddy کی ترقی میں تعاون کریں';

  @override
  String get settings_privacy_policy_title => 'رازداری کی پالیسی';

  @override
  String get settings_privacy_policy_subtitle =>
      'Buddy آپ کے ڈیٹا اور نوٹیفیکیشنز کی حفاظت کیسے کرتا ہے';

  @override
  String get settings_terms_title => 'سروس کی شرائط';

  @override
  String get settings_terms_subtitle => 'درخواست کے قواعد و ضوابط';

  @override
  String get settings_section_account => 'اکاؤنٹ';

  @override
  String get settings_save_account_title => 'سائن ان کریں / اکاؤنٹ محفوظ کریں';

  @override
  String get settings_save_account_subtitle =>
      'اپنے تمام گیسٹ ڈیٹا کو مستقل طور پر محفوظ رکھیں';

  @override
  String get settings_sign_out_title => 'سائن آؤٹ';

  @override
  String get settings_sign_out_subtitle =>
      'اپنے اکاؤنٹ سے باحفاظت سائن آؤٹ کریں';

  @override
  String get settings_delete_account_title => 'اکاؤنٹ حذف کریں';

  @override
  String get settings_delete_account_subtitle =>
      'اکاؤنٹ اور کلاؤڈ ڈیٹا مستقل طور پر ہٹائیں';

  @override
  String get settings_action_msg_wait => 'براہ کرم انتظار کریں...';

  @override
  String get settings_action_msg_wait_moment =>
      'براہ کرم کچھ دیر انتظار کریں...';

  @override
  String get settings_logout_dialog_title => 'لاگ آؤٹ کریں؟';

  @override
  String get settings_logout_dialog_msg =>
      'اپنے ڈیٹا تک رسائی کے لیے آپ کو دوبارہ سائن ان کرنا ہوگا۔';

  @override
  String get settings_btn_logout => 'لاگ آؤٹ';

  @override
  String get settings_action_msg_logging_out => 'لاگ آؤٹ ہو رہا ہے...';

  @override
  String get settings_delete_account_dialog_title => 'اکاؤنٹ حذف کریں؟';

  @override
  String get settings_delete_account_dialog_msg =>
      'یہ آپ کے اکاؤنٹ اور تمام ڈیٹا (لین دین، زمرے، قرضے، ترتیبات) کو مستقل طور پر حذف کر دے گا۔ اس عمل کو واپس نہیں لایا جا سکتا۔';

  @override
  String get settings_action_msg_deleting => 'اکاؤنٹ حذف کیا جا رہا ہے...';

  @override
  String get settings_snack_account_deleted =>
      'اکاؤنٹ کامیابی سے حذف کر دیا گیا';

  @override
  String get settings_reauth_dialog_title => 'تصدیق درکار ہے';

  @override
  String get settings_reauth_dialog_msg =>
      'Google کو آپ کا اکاؤنٹ حذف کرنے کے لیے شناخت کی تصدیق درکار ہے۔ کیا آپ ابھی Google سے تصدیق کرنا چاہتے ہیں؟';

  @override
  String get settings_btn_verify_delete => 'تصدیق کریں اور حذف کریں';

  @override
  String get settings_snack_deletion_cancelled =>
      'اکاؤنٹ حذف کرنا منسوخ کر دیا گیا۔';

  @override
  String get settings_action_msg_verifying_identity =>
      'شناخت کی تصدیق کی جا رہی ہے...';

  @override
  String get settings_snack_google_cancelled =>
      'Google تصدیق منسوخ کر دی گئی۔ اکاؤنٹ حذف نہیں کیا گیا۔';

  @override
  String get settings_action_msg_verifying_password =>
      'پاس ورڈ کی تصدیق کی جا رہی ہے...';

  @override
  String get settings_snack_incorrect_password =>
      'غلط پاس ورڈ۔ اکاؤنٹ حذف نہیں کیا گیا۔';

  @override
  String get settings_btn_cancel => 'منسوخ کریں';

  @override
  String get settings_btn_delete => 'حذف کریں';

  @override
  String get settings_btn_confirm => 'تصدیق کریں';

  @override
  String get settings_type_delete_title => 'حتمی تصدیق';

  @override
  String get settings_type_delete_prefix => 'ٹائپ کریں ';

  @override
  String get settings_type_delete_keyword => 'DELETE';

  @override
  String get settings_type_delete_suffix =>
      ' اپنے اکاؤنٹ اور تمام ڈیٹا کو مستقل طور پر ہٹانے کے لیے۔';

  @override
  String get settings_type_delete_hint => 'DELETE';

  @override
  String get settings_btn_delete_forever => 'ہمیشہ کے لیے حذف کریں';

  @override
  String get settings_password_dialog_title => 'پاس ورڈ دوبارہ درج کریں';

  @override
  String get settings_password_dialog_msg =>
      'سیکیورٹی کے لیے، اکاؤنٹ حذف کرنے کی تصدیق کی خاطر براہ کرم اپنا پاس ورڈ دوبارہ درج کریں۔';

  @override
  String get settings_password_dialog_hint => 'پاس ورڈ';

  @override
  String settings_footer_version(String version) {
    return 'Buddy $version';
  }

  @override
  String get settings_footer_tagline =>
      'آسان ذاتی مالیاتی انتظام کے لیے تیار کردہ';

  @override
  String get settings_export_csv => 'CSV برآمد کریں';

  @override
  String get settings_export_csv_subtitle =>
      'لین دین کو RFC-4180 CSV فائل میں برآمد کریں';

  @override
  String get csv_export_title => 'CSV برآمد کریں';

  @override
  String get csv_export_range_all => 'ہمیشہ کا';

  @override
  String get csv_export_range_this_month => 'اس مہینے';

  @override
  String get csv_export_range_custom => 'حسب ضرورت تاریخ کی حد';

  @override
  String get csv_export_select_range => 'تاریخ کی حد منتخب کریں';

  @override
  String get csv_export_empty => 'برآمد کے لیے کوئی لین دین نہیں ملا';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لین دین برآمد کیے گئے',
      one: '1 لین دین برآمد کیا گیا',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject => 'Buddy لین دین برآمد';

  @override
  String csv_export_share_text(int count) {
    return 'Buddy سے $count لین دین برآمد کیے گئے';
  }

  @override
  String get csv_export_saved_title => 'ڈاؤن لوڈز میں محفوظ کر دیا گیا';

  @override
  String csv_export_saved_message(String fileName) {
    return 'ڈاؤن لوڈز میں $fileName کے طور پر محفوظ کیا گیا';
  }

  @override
  String get common_share => 'شیئر کریں';

  @override
  String get settings_import_csv => 'CSV فائل درآمد کریں';

  @override
  String get settings_import_csv_subtitle => 'CSV فائل سے لین دین درآمد کریں';

  @override
  String get csv_import_title => 'CSV درآمد کریں';

  @override
  String get csv_import_empty_file => 'منتخب کردہ فائل خالی ہے۔';

  @override
  String get csv_excel_file_unsupported =>
      'یہ ایک Excel فائل ہے۔ اسے کھولیں اور Save As > CSV کریں، پھر CSV درآمد کریں۔';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return 'فائل میں $count قطاریں ہیں، جو $max قطاروں کی محفوظ حد سے زیادہ ہیں۔';
  }

  @override
  String get csv_import_format => 'فارمیٹ';

  @override
  String get csv_import_encoding => 'انکوڈنگ';

  @override
  String get csv_import_delimiter => 'جدا کرنے والا نشان';

  @override
  String get csv_import_date_format => 'تاریخ کا فارمیٹ';

  @override
  String get csv_import_format_autodetect => 'خودکار شناخت';

  @override
  String get csv_import_format_buddy => 'Buddy برآمد';

  @override
  String get csv_import_format_other => 'دیگر CSV فائل';

  @override
  String get csv_import_format_generic => 'دیگر CSV فائل';

  @override
  String get csv_import_delimiter_comma => 'کوما (,)';

  @override
  String get csv_import_delimiter_semicolon => 'سیمی کولن (;)';

  @override
  String get csv_import_delimiter_tab => 'ٹیب';

  @override
  String get csv_import_delimiter_pipe => 'پائپ (|)';

  @override
  String get csv_import_date_auto => 'خودکار';

  @override
  String get csv_import_date_day_first => 'DD/MM/YYYY';

  @override
  String get csv_import_date_month_first => 'MM/DD/YYYY';

  @override
  String get csv_import_encoding_utf8 => 'UTF-8';

  @override
  String get csv_import_encoding_windows1256 => 'Windows-1256 (عربی)';

  @override
  String get csv_import_encoding_windows1252 => 'Windows-1252 (مغربی)';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تیار',
      one: '1 تیار',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ڈپلیکیٹ',
      one: '1 ڈپلیکیٹ',
    );
    return '$_temp0';
  }

  @override
  String csv_import_errors_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خرابیاں',
      one: '1 خرابی',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منتقلیاں چھوڑی گئیں',
      one: '1 منتقلی چھوڑی گئی',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return 'چھوڑے گئے ڈپلیکیٹس ($count)';
  }

  @override
  String get csv_import_duplicates_toggle => 'پھر بھی ڈپلیکیٹس درآمد کریں';

  @override
  String csv_import_transfers_title(int count) {
    return 'چھوڑی گئی منتقلیاں ($count)';
  }

  @override
  String get csv_import_transfers_toggle => 'پھر بھی منتقلیاں درآمد کریں';

  @override
  String csv_import_errors_title(int count) {
    return 'خرابی والی قطاریں ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return 'پیش نظارہ ($total میں سے پہلی $shown قطاریں)';
  }

  @override
  String get csv_import_category_mapping_title => 'زمرہ کا ملاپ';

  @override
  String get csv_import_category_mapping_button => 'زمرے ملائیں';

  @override
  String get csv_import_category_mapping_subtitle =>
      'ماخذ کے زمروں کو Buddy کے زمروں سے ملائیں';

  @override
  String get csv_import_column_mapping_title => 'کالموں کا ملاپ';

  @override
  String get csv_import_change_columns_button => 'کالم تبدیل کریں';

  @override
  String get csv_import_column_col_date => 'تاریخ';

  @override
  String get csv_import_column_col_time => 'وقت';

  @override
  String get csv_import_column_col_amount => 'رقم';

  @override
  String get csv_import_column_col_income => 'آمدنی کی رقم';

  @override
  String get csv_import_column_col_expense => 'خرچ کی رقم';

  @override
  String get csv_import_column_col_type => 'قسم';

  @override
  String get csv_import_column_col_category => 'زمرہ';

  @override
  String get csv_import_column_col_note => 'نوٹ';

  @override
  String get csv_import_column_col_wallet =>
      'والٹ / اکاؤنٹ (نظر انداز کیا گیا)';

  @override
  String get csv_import_column_col_currency => 'کرنسی (نظر انداز کی گئی)';

  @override
  String get csv_import_column_col_ignore => 'نظر انداز کریں';

  @override
  String get csv_import_column_apply => 'کالم ملاپ لاگو کریں';

  @override
  String get csv_import_column_required_error =>
      'براہ کرم تاریخ اور رقم (یا الگ الگ آمدنی/خرچ) کے کالم منتخب کریں';

  @override
  String csv_import_writes_count(int count) {
    return 'کیے جانے والے اندراجات: $count';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لین دین',
      one: '1 لین دین',
    );
    return 'درآمد کریں $_temp0';
  }

  @override
  String get csv_import_preview_mode_notice =>
      'درآمد پیش نظارہ موڈ (مرحلہ B2)۔ کوئی ڈیٹا محفوظ نہیں کیا گیا۔';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return 'اس فائل میں $count والٹس/اکاؤنٹس ہیں۔ تمام لین دین آپ کے واحد Buddy اکاؤنٹ میں درآمد کیے جائیں گے۔';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return 'اس فائل میں $count کرنسیاں ہیں۔ تمام لین دین آپ کی موجودہ کرنسی میں درآمد کیے جائیں گے۔';
  }

  @override
  String csv_import_row_number(int number) {
    return 'قطار $number';
  }

  @override
  String get csv_import_cat_mapping_expense_section => 'اخراجات کے زمرے';

  @override
  String get csv_import_cat_mapping_income_section => 'آمدنی کے زمرے';

  @override
  String csv_import_cat_create_new(String name) {
    return 'نیا زمرہ بنائیں \"$name\"';
  }

  @override
  String get csv_import_cat_status_exact => 'بالکل درست';

  @override
  String get csv_import_cat_status_alias => 'مل گیا';

  @override
  String get csv_import_cat_status_unmatched => 'غیر مماثل';

  @override
  String get settings_undo_import => 'درآمد واپس لیں';

  @override
  String get settings_undo_import_subtitle =>
      'حالیہ CSV درآمدات کو واپس لیں اور درآمد شدہ لین دین حذف کریں';

  @override
  String get csv_import_progress_title => 'لین دین درآمد ہو رہے ہیں';

  @override
  String csv_import_progress_status(int completed, int total) {
    return '$total میں سے $completed لین دین درآمد ہو رہے ہیں...';
  }

  @override
  String get csv_import_progress_offline =>
      'اس ڈیوائس پر محفوظ ہو گیا، آن لائن ہونے پر ہم آہنگ ہوگا';

  @override
  String get csv_import_cancel_button => 'منسوخ کریں';

  @override
  String get csv_import_cancel_confirm_title => 'درآمد منسوخ کریں؟';

  @override
  String get csv_import_cancel_confirm_message =>
      'کیا آپ واقعی درآمد روکنا چاہتے ہیں؟ پہلے سے محفوظ کیے گئے تمام لین دین آپ کے اکاؤنٹ میں رہیں گے اور انہیں واپس لیا جا سکتا ہے۔';

  @override
  String get csv_import_cancel_confirm_yes => 'درآمد منسوخ کریں';

  @override
  String get csv_import_cancel_confirm_no => 'درآمد جاری رکھیں';

  @override
  String get csv_import_success_title => 'درآمد مکمل ہو گئی';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لین دین کامیابی سے درآمد کیے گئے',
      one: '1 لین دین کامیابی سے درآمد کیا گیا',
    );
    return '$_temp0';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count لین دین مقامی طور پر محفوظ کیے گئے۔ آن لائن ہونے پر ہم آہنگ ہوں گے۔',
      one:
          '1 لین دین مقامی طور پر محفوظ کیا گیا۔ آن لائن ہونے پر ہم آہنگ ہوگا۔',
    );
    return '$_temp0';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'درآمد منسوخ کر دی گئی۔ $count لین دین محفوظ کیے گئے۔',
      one: 'درآمد منسوخ کر دی گئی۔ 1 لین دین محفوظ کیا گیا۔',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_undo_action => 'واپس لیں';

  @override
  String get csv_import_undo_title => 'درآمد واپس لیں';

  @override
  String get csv_import_undo_confirm_title => 'درآمد شدہ لین دین حذف کریں؟';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return 'کیا آپ واقعی $date کو درآمد کیے گئے $count لین دین حذف کرنا چاہتے ہیں؟ ان میں کی گئی کوئی بھی ترمیم بھی مستقل طور پر حذف ہو جائے گی۔';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return 'اس درآمد کے دوران بنائے گئے غیر استعمال شدہ زمرے بھی حذف کریں ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count درآمد شدہ لین دین کامیابی سے حذف کر دیے گئے',
      one: '1 درآمد شدہ لین دین کامیابی سے حذف کر دیا گیا',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_undo_already_undone =>
      'یہ درآمد پہلے ہی واپس لی جا چکی ہے';

  @override
  String get csv_import_no_batches_to_undo =>
      'واپس لینے کے لیے کوئی حالیہ درآمد دستیاب نہیں ہے';

  @override
  String get csv_import_select_batch_to_undo =>
      'واپس لینے کے لیے درآمد منتخب کریں';

  @override
  String get csv_import_quota_warning =>
      'بڑی فائلیں درآمد کرنے سے Firebase کا یومیہ کوٹہ زیادہ خرچ ہو سکتا ہے';

  @override
  String get common_skip => 'چھوڑیں';

  @override
  String get common_continue => 'جاری رکھیں';

  @override
  String get common_now => 'ابھی';

  @override
  String get common_just_now => 'ابھی ابھی';

  @override
  String get common_not_now => 'ابھی نہیں';

  @override
  String get auth_already_have_account => 'کیا آپ کے پاس پہلے سے اکاؤنٹ ہے؟  ';

  @override
  String get auth_sign_in => 'سائن ان کریں';

  @override
  String get onboarding_step0_headline => 'اپنی زبان منتخب کریں';

  @override
  String get onboarding_step0_body =>
      'آپ ترتیبات میں اسے کسی بھی وقت تبدیل کر سکتے ہیں۔';

  @override
  String get onboarding_step1_headline =>
      'آپ کہاں مقیم ہیں؟\nاپنی کرنسی منتخب کریں۔';

  @override
  String get onboarding_step1_body =>
      'آٹو ٹریکنگ اور کرنسی کے نشانات خاص طور پر آپ کے ملک کے مطابق ترتیب دیے جائیں گے۔';

  @override
  String get onboarding_step2_headline => 'آپ کا خرچ\nخود ریکارڈ ہوتا ہے۔';

  @override
  String get onboarding_step2_body =>
      'ہمیشہ کی طرح کسی بھی بینک یا والٹ سے ادائیگی کریں۔ Buddy ادائیگی کے الرٹ کو پہچان کر خودکار طور پر درج کر لیتا ہے۔';

  @override
  String get onboarding_step3_headline => 'ہم آپ کے OTPs\nکبھی نہیں پڑھتے۔';

  @override
  String get onboarding_step3_body =>
      'الرٹس آپ کے فون پر ہی فلٹر ہوتے ہیں۔ بینک کے OTPs اور ذاتی چیٹس کو مکمل طور پر نظر انداز کیا جاتا ہے۔';

  @override
  String onboarding_step4_headline(String symbol) {
    return 'ہر پرو ٹول۔\nہمیشہ کے لیے ${symbol}0۔';
  }

  @override
  String get onboarding_step4_body =>
      'ہیٹ میپس، زمرہ جاتی تجزیات اور دوستوں کے قرضے پہلے ہی دن سے دستیاب ہیں۔';

  @override
  String get onboarding_step4_cta => 'مفت ٹریکنگ شروع کریں';

  @override
  String get onboarding_footer_free_forever =>
      'ہمیشہ کے لیے مفت۔ کوئی اشتہارات نہیں۔ مکمل طور پر محفوظ اور نجی۔';

  @override
  String get onboarding_permission_title => 'نوٹیفکیشن تک رسائی کی اجازت دیں';

  @override
  String get onboarding_permission_body =>
      'Buddy آپ کے اخراجات درج کرنے کے لیے آپ کے فون پر بینک اور UPI ادائیگی کے الرٹس پڑھتا ہے۔ OTPs اور ذاتی چیٹس کو نظر انداز کیا جاتا ہے، اور آپ ترتیبات میں اسے کسی بھی وقت بند کر سکتے ہیں۔';

  @override
  String get onboarding_permission_allow => 'اجازت دیں اور جاری رکھیں';

  @override
  String get onboarding_stage_bank_alert => 'بینک الرٹ';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return '$channel کے ذریعے $merchant کو $amount ادا کیے';
  }

  @override
  String get onboarding_categorized_and_logged => 'درجہ بندی اور اندراج مکمل';

  @override
  String get onboarding_reading_alert => 'الرٹ پڑھا جا رہا ہے…';

  @override
  String get onboarding_filter_active_title => 'آن ڈیوائس فلٹر فعال ہے';

  @override
  String get onboarding_filter_active_subtitle =>
      'صرف ادائیگی کے الرٹس استعمال ہوتے ہیں۔ کچھ اور نہیں۔';

  @override
  String get onboarding_sample_otp_title => 'آپ کا لاگ ان OTP ہے 482910';

  @override
  String get onboarding_sample_otp_sub => 'OTP اور پاس ورڈ SMS';

  @override
  String get onboarding_badge_ignored => 'نظر انداز کیا گیا';

  @override
  String get onboarding_sample_chat_title =>
      'کیا ہم دوپہر کے کھانے پر مل رہے ہیں؟';

  @override
  String get onboarding_sample_chat_sub => 'ذاتی چیٹ';

  @override
  String get onboarding_sample_bank_sub => 'تصدیق شدہ بینک ٹرانزیکشن الرٹ';

  @override
  String get onboarding_badge_logged => 'درج ہو گیا';

  @override
  String get onboarding_tab_heatmaps => 'ہیٹ میپس';

  @override
  String get onboarding_tab_borrow_lend => 'قرض لینا اور دینا';

  @override
  String get onboarding_tab_categories => 'زمرے';

  @override
  String onboarding_heatmap_title(String month) {
    return '$month اخراجات کا ہیٹ میپ';
  }

  @override
  String get onboarding_heatmap_daily_avg => 'روزانہ کا اوسط';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return 'سب سے زیادہ ($monthShort 5)';
  }

  @override
  String get onboarding_debt_tracker_title => 'قرض ٹریکر';

  @override
  String get onboarding_sample_debt_sub => 'قرض دیا • ڈنر بل تقسیم';

  @override
  String get onboarding_sample_debt_due => '3 دنوں میں واجب الادا';

  @override
  String get onboarding_sample_debt_settle => '1-ٹیپ سیٹل';

  @override
  String get onboarding_top_categories_title => 'زیادہ خرچ والے زمرے';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return 'کل $symbol$amount';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return 'کل کا $pct% • $count لین دین';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return '${symbol}0 / ہمیشہ کے لیے';
  }

  @override
  String get onboarding_no_subscriptions =>
      'کوئی سبسکرپشن نہیں۔ کوئی اشتہارات نہیں۔';

  @override
  String get onboarding_pro_unlocked => 'ہر پرو فیچر پہلے ہی دن سے انلاک ہے۔';

  @override
  String get onboarding_country_title =>
      'آپ کہاں مقیم ہیں؟\nاپنی کرنسی منتخب کریں۔';

  @override
  String get onboarding_country_search_hint =>
      '195+ ممالک یا کرنسیاں تلاش کریں...';

  @override
  String get onboarding_country_no_match => 'کوئی مماثل ملک نہیں ملا';

  @override
  String get onboarding_country_no_match_hint =>
      'اوپر دیے گئے چپس میں \"دیگر\" پر ٹیپ کریں یا ہجے چیک کریں';

  @override
  String onboarding_country_private_badge(String symbol) {
    return '100% نجی • کوئی بینک لاگ ان نہیں • ہمیشہ کے لیے ${symbol}0';
  }

  @override
  String get onboarding_pride_title_in =>
      'خصوصی طور پر بھارت کے لیے تیار کردہ 🇮🇳';

  @override
  String get onboarding_pride_title_ae => 'متحدہ عرب امارات کے لیے موزوں 🇦🇪';

  @override
  String get onboarding_pride_title_us =>
      'ریاستہائے متحدہ امریکہ کے لیے تیار کردہ 🇺🇸';

  @override
  String get onboarding_pride_title_gb => 'برطانیہ کے لیے تیار کردہ 🇬🇧';

  @override
  String get onboarding_pride_title_sa => 'سعودی عرب کے لیے تیار کردہ 🇸🇦';

  @override
  String get onboarding_pride_title_ca => 'کینیڈا کے لیے تیار کردہ 🇨🇦';

  @override
  String get onboarding_pride_title_au => 'آسٹریلیا کے لیے موزوں 🇦🇺';

  @override
  String get onboarding_pride_title_sg => 'سنگاپور کے لیے تیار کردہ 🇸🇬';

  @override
  String get onboarding_pride_title_pk => 'پاکستان کے لیے تیار کردہ 🇵🇰';

  @override
  String get onboarding_pride_title_bd => 'بنگلہ دیش کے لیے تیار کردہ 🇧🇩';

  @override
  String get onboarding_pride_title_ng => 'نائجیریا کے لیے تیار کردہ 🇳🇬';

  @override
  String get onboarding_pride_title_ke => 'کینیا کے لیے تیار کردہ 🇰🇪';

  @override
  String get onboarding_pride_title_de => 'جرمنی کے لیے موزوں 🇩🇪';

  @override
  String get onboarding_pride_title_fr => 'فرانس کے لیے موزوں 🇫🇷';

  @override
  String get onboarding_pride_title_jp => 'جاپان کے لیے تیار کردہ 🇯🇵';

  @override
  String get onboarding_pride_title_br => 'برازیل کے لیے تیار کردہ 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return '$name $flag کے لیے تیار کردہ';
  }

  @override
  String get onboarding_pride_sub_in =>
      '₹ (INR) میں UPI اور 40+ بھارتی بینکوں کی خودکار شناخت';

  @override
  String get onboarding_pride_sub_ae =>
      'AED میں ENBD، ADCB، FAB اور کارڈز کی خودکار شناخت';

  @override
  String get onboarding_pride_sub_us =>
      '\$ میں Chase، BoA، Amex اور Apple Pay کی خودکار شناخت';

  @override
  String get onboarding_pride_sub_gb =>
      '£ میں Monzo، Barclays، Revolut اور کارڈز کی خودکار شناخت';

  @override
  String get onboarding_pride_sub_sa =>
      'SAR میں Al Rajhi، SNB، Riyad اور مدى کی خودکار شناخت';

  @override
  String get onboarding_pride_sub_ca =>
      'CA\$ میں RBC، TD، Scotiabank اور Interac کی خودکار شناخت';

  @override
  String get onboarding_pride_sub_au =>
      'A\$ میں CommBank، ANZ، NAB اور کارڈز کی خودکار شناخت';

  @override
  String get onboarding_pride_sub_sg =>
      'S\$ میں DBS، OCBC، UOB اور PayNow کی خودکار شناخت';

  @override
  String get onboarding_pride_sub_pk =>
      'Rs میں HBL، Meezan، Raast اور JazzCash کی خودکار شناخت';

  @override
  String get onboarding_pride_sub_bd =>
      '৳ میں bKash، Nagad اور مقامی بینکوں کی خودکار شناخت';

  @override
  String get onboarding_pride_sub_ng =>
      '₦ میں GTBank، Access، Zenith اور منتقلیوں کی خودکار شناخت';

  @override
  String get onboarding_pride_sub_ke =>
      'KSh میں M-PESA اور کینیا کے بینک الرٹس کی خودکار شناخت';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return '$symbol ($code) میں 100% آن ڈیوائس نجی ٹریکنگ';
  }

  @override
  String get category_food_and_dining => 'کھانا اور ڈائننگ';

  @override
  String get category_groceries => 'راشن / کریانہ';

  @override
  String get category_transport => 'ٹرانسپورٹ';

  @override
  String get category_fuel => 'ایندھن';

  @override
  String get category_gym_and_fitness => 'جم اور فٹنس';

  @override
  String get category_medical => 'طبی / علاج';

  @override
  String get category_education => 'تعلیم';

  @override
  String get category_rent => 'کرایہ';

  @override
  String get category_bills_and_utilities => 'بلز اور یوٹیلیٹیز';

  @override
  String get category_recharge => 'ریچارج';

  @override
  String get category_coffee => 'کافی';

  @override
  String get category_travel => 'سفر';

  @override
  String get category_party => 'پارٹی';

  @override
  String get category_gifts_and_charity => 'تحائف اور خیرات';

  @override
  String get category_subscriptions => 'سبسکرپشنز';

  @override
  String get category_local_food => 'مقامی کھانا';

  @override
  String get category_wifi => 'وائی فائی';

  @override
  String get category_lending => 'قرض دیا';

  @override
  String get category_salary => 'تنخواہ';

  @override
  String get category_freelance => 'فری لانس';

  @override
  String get category_business => 'کاروبار';

  @override
  String get category_investment => 'سرمایہ کاری';

  @override
  String get category_interest => 'سود / منافع';

  @override
  String get category_refund => 'رقم کی واپسی';

  @override
  String get category_gift => 'تحفہ';

  @override
  String get category_cashback => 'کیش بیک';

  @override
  String get category_rental_income => 'کرایہ آمدنی';

  @override
  String get category_borrowing => 'قرض لیا';

  @override
  String get category_other => 'دیگر';

  @override
  String get type_income => 'آمدنی';

  @override
  String get type_expense => 'خرچ';

  @override
  String onboarding_step_indicator(int current, int total) {
    return 'مرحلہ $current از $total';
  }

  @override
  String get auth_sign_in_button => 'سائن ان کریں';

  @override
  String get auth_create_account => 'اکاؤنٹ بنائیں';

  @override
  String get auth_no_internet =>
      'انٹرنیٹ کنکشن نہیں ہے۔ براہ کرم اپنا نیٹ ورک چیک کریں۔';

  @override
  String get auth_login_success => 'کامیابی سے لاگ ان ہو گیا!';

  @override
  String get auth_google_success => 'Google کے ساتھ کامیابی سے سائن ان ہو گیا!';

  @override
  String get auth_sign_in_cancelled => 'سائن ان منسوخ کر دیا گیا';

  @override
  String get auth_guest_success => 'بطور مہمان جاری رکھا جا رہا ہے';

  @override
  String get auth_enter_email_first =>
      'پہلے اوپر والے باکس میں اپنا ای میل درج کریں';

  @override
  String get auth_password_reset_sent =>
      'پاس ورڈ ری سیٹ کا لنک بھیج دیا گیا! اپنا ان باکس چیک کریں۔';

  @override
  String get auth_welcome_back => 'خوش آمدید';

  @override
  String get auth_sign_in_subtitle => 'اپنے Buddy اکاؤنٹ میں سائن ان کریں';

  @override
  String get auth_label_email_address => 'ای میل ایڈریس';

  @override
  String get auth_hint_email => 'اپنا ای میل درج کریں ';

  @override
  String get auth_error_enter_email => 'براہ کرم اپنا ای میل درج کریں';

  @override
  String get auth_error_valid_email => 'درست ای میل ایڈریس درج کریں';

  @override
  String get auth_label_password => 'پاس ورڈ';

  @override
  String get auth_hint_password => 'اپنا پاس ورڈ درج کریں';

  @override
  String get auth_error_enter_password => 'براہ کرم اپنا پاس ورڈ درج کریں';

  @override
  String get auth_error_password_min_length =>
      'پاس ورڈ کم از کم 6 حروف پر مشتمل ہونا چاہیے';

  @override
  String get auth_forgot_password => 'پاس ورڈ بھول گئے؟';

  @override
  String get auth_signing_in => 'سائن ان ہو رہا ہے...';

  @override
  String get auth_or_continue_with => 'یا اس کے ساتھ جاری رکھیں';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => 'مہمان';

  @override
  String get auth_dont_have_account => 'کیا اکاؤنٹ نہیں ہے؟ ';

  @override
  String get auth_signup_success => 'اکاؤنٹ کامیابی سے بن گیا!';

  @override
  String get auth_signup_subtitle =>
      'آسانی سے اپنے پیسوں کو ٹریک کرنا شروع کریں';

  @override
  String get auth_label_full_name => 'پورا نام';

  @override
  String get auth_hint_full_name => 'اپنا پورا نام درج کریں';

  @override
  String get auth_error_enter_name => 'براہ کرم اپنا نام درج کریں';

  @override
  String get auth_error_name_min_length =>
      'نام کم از کم 2 حروف پر مشتمل ہونا چاہیے';

  @override
  String get auth_hint_email_example => 'name@example.com';

  @override
  String get auth_hint_password_min => 'کم از کم 6 حروف';

  @override
  String get auth_error_enter_password_signup =>
      'براہ کرم ایک پاس ورڈ درج کریں';

  @override
  String get auth_label_confirm_password => 'پاس ورڈ کی تصدیق کریں';

  @override
  String get auth_hint_confirm_password => 'اپنا پاس ورڈ دوبارہ درج کریں';

  @override
  String get auth_error_confirm_password =>
      'براہ کرم اپنے پاس ورڈ کی تصدیق کریں';

  @override
  String get auth_error_passwords_do_not_match => 'پاس ورڈ مماثل نہیں ہیں';

  @override
  String get auth_creating_account => 'اکاؤنٹ بنایا جا رہا ہے...';

  @override
  String get common_or => 'یا';

  @override
  String get auth_continue_with_google => 'Google کے ساتھ جاری رکھیں';

  @override
  String get auth_already_have_account_prompt =>
      'کیا پہلے سے اکاؤنٹ موجود ہے؟ ';

  @override
  String get auth_explore_as_guest =>
      'سائن ان کیے بغیر بطور مہمان استعمال کریں';

  @override
  String get auth_password_weak => 'کمزور (8+ حروف اور اعداد استعمال کریں)';

  @override
  String get auth_password_good => 'اچھا پاس ورڈ';

  @override
  String get auth_password_strong => 'مضبوط پاس ورڈ';

  @override
  String get auth_password_min_chars => 'کم از کم 6 حروف';

  @override
  String get auth_trust_encryption => '256-بٹ AES انکرپشن • آف لائن فرسٹ • نجی';

  @override
  String get auth_trust_consent =>
      'آپ کی مالی معلومات آپ کی اجازت کے بغیر کبھی بھی آپ کے فون سے باہر نہیں جاتیں۔';

  @override
  String get date_today => 'آج';

  @override
  String get date_yesterday => 'کل';

  @override
  String get home_greeting_morning => 'صبح بخیر،';

  @override
  String get home_greeting_afternoon => 'دوپہر بخیر،';

  @override
  String get home_greeting_evening => 'شام بخیر،';

  @override
  String get home_balance_label => 'بیلنس';

  @override
  String get home_monthly_income_label => 'ماہانہ آمدنی';

  @override
  String get home_monthly_expenses_label => 'ماہانہ اخراجات';

  @override
  String get home_tab_balance => 'بیلنس';

  @override
  String get home_tab_income => 'آمدنی';

  @override
  String get home_tab_expense => 'خرچ';

  @override
  String get home_badge_net_available => 'خالص دستیاب';

  @override
  String get home_badge_deficit => 'اس مہینے خسارہ';

  @override
  String get home_badge_received => 'اس مہینے کل موصول شدہ';

  @override
  String get home_badge_spent => 'اس مہینے کل خرچ';

  @override
  String get home_badge_debts_excluded => 'قرضے شامل نہیں';

  @override
  String get home_header_recent_income => 'حالیہ آمدنی';

  @override
  String get home_header_recent_expenses => 'حالیہ اخراجات';

  @override
  String get home_header_recent_transactions => 'حالیہ لین دین';

  @override
  String get home_header_history => 'تاریخچہ';

  @override
  String get home_empty_income_title => 'کوئی آمدنی کا لین دین نہیں';

  @override
  String get home_empty_expenses_title => 'کوئی خرچ کا لین دین نہیں';

  @override
  String get home_empty_transactions_title => 'ابھی تک کوئی لین دین نہیں';

  @override
  String get home_empty_income_sub =>
      'آمدنی کا لین دین شامل کرنے کے لیے ٹیپ کریں';

  @override
  String get home_empty_expenses_sub =>
      'خرچ کا لین دین شامل کرنے کے لیے ٹیپ کریں';

  @override
  String get home_empty_transactions_sub =>
      'اپنا پہلا لین دین شامل کرنے کے لیے ٹیپ کریں';

  @override
  String get home_cta_view_all_income => 'تاریخچے میں تمام آمدنی دیکھیں';

  @override
  String get home_cta_view_all_expenses => 'تاریخچے میں تمام اخراجات دیکھیں';

  @override
  String get home_cta_view_all_transactions =>
      'تاریخچے میں تمام لین دین دیکھیں';

  @override
  String get home_prompt_active_snackbar =>
      'خودکار ٹریکنگ فعال ہے! بینک اور UPI کے SMS خود بخود لاگ ہوں گے۔';

  @override
  String get home_prompt_title => 'خودکار ٹریکنگ آن کریں؟';

  @override
  String get home_prompt_desc =>
      'Buddy بینک اور UPI کے نوٹیفیکیشنز کو محفوظ طریقے سے پڑھ کر آپ کے اخراجات خودکار طور پر ٹریک کر سکتا ہے تاکہ آپ کو دستی طور پر درج نہ کرنا پڑے۔';

  @override
  String get home_prompt_f1_title => 'فوری اور خودکار';

  @override
  String get home_prompt_f1_desc =>
      'GPay، PhonePe، Paytm اور SMS سے اخراجات خود بخود لاگ کرتا ہے';

  @override
  String get home_prompt_f2_title => '100% نجی اور ڈیوائس پر';

  @override
  String get home_prompt_f2_desc =>
      'نوٹیفیکیشنز مقامی طور پر پڑھے جاتے ہیں۔ کوئی SMS ڈیٹا آپ کے فون سے باہر نہیں جاتا';

  @override
  String get home_prompt_f3_title => 'کسی بھی وقت مکمل کنٹرول';

  @override
  String get home_prompt_f3_desc =>
      'جب چاہیں ترتیبات میں اسے روکیں یا بند کریں';

  @override
  String get home_prompt_enable_snackbar =>
      'خودکار ٹریکنگ شروع کرنے کے لیے نوٹیفیکیشن رسائی کی ترتیبات میں \"Buddy\" کو فعال کریں!';

  @override
  String get home_prompt_btn_turn_on => 'خودکار ٹریکنگ آن کریں';

  @override
  String get home_prompt_btn_maybe_later => 'شاید بعد میں';

  @override
  String get txn_edit_title => 'لین دین میں ترمیم کریں';

  @override
  String get txn_new_title => 'نیا لین دین';

  @override
  String get txn_record_expense_subtitle => 'اپنا کیا گیا خرچ درج کریں';

  @override
  String get txn_record_income_subtitle => 'اپنی موصول شدہ آمدنی درج کریں';

  @override
  String get txn_amount_label => 'رقم';

  @override
  String get txn_category_label => 'زمرہ';

  @override
  String get txn_note_optional_label => 'نوٹ (اختیاری)';

  @override
  String get txn_date_label => 'تاریخ';

  @override
  String get txn_note_hint => 'مثلاً دوستوں کے ساتھ کھانا، سودا سلف...';

  @override
  String txn_view_all_categories(int count) {
    return 'تمام دیکھیں ($count)';
  }

  @override
  String txn_more_count(int count) {
    return 'مزید ($count)';
  }

  @override
  String get txn_category_selected => 'منتخب کردہ';

  @override
  String get txn_more_categories => 'مزید زمرے';

  @override
  String txn_more_options_count(int count) {
    return '+$count مزید اختیارات';
  }

  @override
  String get txn_view_all_category_options => 'تمام زمروں کے اختیارات دیکھیں';

  @override
  String get txn_expense_categories_title => 'اخراجات کے زمرے';

  @override
  String get txn_income_categories_title => 'آمدنی کے زمرے';

  @override
  String txn_categories_available(int count) {
    return '$count زمرے دستیاب ہیں';
  }

  @override
  String get txn_search_categories_hint => 'زمرے تلاش کریں...';

  @override
  String get txn_no_categories_found => 'کوئی زمرہ نہیں ملا';

  @override
  String get txn_delete_category_title => 'زمرہ حذف کریں؟';

  @override
  String txn_delete_category_confirm(String name) {
    return 'کیا آپ واقعی \"$name\" کو حذف کرنا چاہتے ہیں؟\n\nاس زمرے کے موجودہ لین دین برقرار رہیں گے، لیکن یہ زمرہ آپ کی فہرست سے ہٹا دیا جائے گا۔';
  }

  @override
  String txn_category_deleted(String name) {
    return 'زمرہ \"$name\" حذف کر دیا گیا';
  }

  @override
  String txn_delete_category_error(String error) {
    return 'زمرہ حذف کرنے میں ناکامی: $error';
  }

  @override
  String get txn_update_expense => 'خرچ اپ ڈیٹ کریں';

  @override
  String get txn_update_income => 'آمدنی اپ ڈیٹ کریں';

  @override
  String get txn_save_expense => 'خرچ محفوظ کریں';

  @override
  String get txn_save_income => 'آمدنی محفوظ کریں';

  @override
  String get txn_error_enter_amount => 'براہ کرم رقم درج کریں';

  @override
  String get txn_error_valid_amount => 'براہ کرم ایک درست رقم درج کریں';

  @override
  String get txn_error_select_category => 'براہ کرم ایک زمرہ منتخب کریں';

  @override
  String get txn_updated_online => 'لین دین اپ ڈیٹ ہو گیا!';

  @override
  String get txn_updated_offline =>
      'لین دین مقامی طور پر اپ ڈیٹ ہو گیا! (آن لائن ہونے پر ہم آہنگ ہوگا)';

  @override
  String get txn_saved_online => 'لین دین محفوظ ہو گیا!';

  @override
  String get txn_saved_offline =>
      'لین دین مقامی طور پر محفوظ ہو گیا! (آن لائن ہونے پر ہم آہنگ ہوگا)';

  @override
  String get txn_save_failed =>
      'محفوظ کرنے میں ناکامی۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get cat_create_title => 'زمرہ بنائیں';

  @override
  String get cat_add_custom_expense => 'اخراجات کا کسٹم زمرہ شامل کریں';

  @override
  String get cat_add_custom_income => 'آمدنی کا کسٹم زمرہ شامل کریں';

  @override
  String get cat_preview_default => 'زمرے کا پیش نظارہ';

  @override
  String get cat_expense_custom_subtitle => 'خرچ • کسٹم زمرہ';

  @override
  String get cat_income_custom_subtitle => 'آمدنی • کسٹم زمرہ';

  @override
  String get cat_preview_badge => 'پیش نظارہ';

  @override
  String get cat_name_label => 'زمرے کا نام';

  @override
  String get cat_name_hint => 'مثلاً اسٹاربکس، کتابیں، جم';

  @override
  String get cat_color_label => 'زمرے کا رنگ';

  @override
  String get cat_choose_icon_label => 'آئیکن منتخب کریں';

  @override
  String get cat_save_button => 'زمرہ محفوظ کریں';

  @override
  String cat_added_success(String name) {
    return 'زمرہ \"$name\" شامل کر دیا گیا';
  }

  @override
  String get detail_appbar_title => 'لین دین کی تفصیلات';

  @override
  String get detail_subtitle_income => 'آمدنی • Buddy میں درج';

  @override
  String get detail_subtitle_expense => 'خرچ • Buddy میں درج';

  @override
  String get detail_badge_auto => 'خودکار';

  @override
  String get detail_total_income_received => 'کل موصول شدہ آمدنی';

  @override
  String get detail_total_amount_spent => 'کل خرچ شدہ رقم';

  @override
  String get detail_recorded_in_buddy => 'Buddy میں درج';

  @override
  String get detail_meta_time_label => 'وقت';

  @override
  String get detail_meta_time_subvalue => 'درج کیا گیا وقت';

  @override
  String get detail_meta_category_subvalue => 'درجہ بندی';

  @override
  String get detail_meta_id_label => 'ٹرانزیکشن ID';

  @override
  String get detail_meta_id_subvalue => 'سسٹم حوالہ';

  @override
  String get detail_entry_source_header => 'اندراج کا ذریعہ';

  @override
  String get detail_source_manual_name => 'دستی اندراج';

  @override
  String get detail_source_manual_sub => 'Buddy میں دستی طور پر درج کیا گیا';

  @override
  String get detail_source_manual_badge => 'دستی';

  @override
  String get detail_source_bank_sms => 'بینک SMS';

  @override
  String get detail_source_smart_auto => 'سمارٹ خودکار شناخت';

  @override
  String get detail_source_auto_payment => 'خودکار شناخت شدہ ادائیگی';

  @override
  String get detail_source_auto_bank_alert => 'خودکار شناخت شدہ بینک الرٹ';

  @override
  String get detail_source_smart_sms => 'سمارٹ SMS شناخت';

  @override
  String get detail_source_auto_sms => 'SMS کے ذریعے خودکار شناخت شدہ';

  @override
  String get detail_source_auto_generic => 'خودکار شناخت شدہ';

  @override
  String get detail_source_auto_app => 'خودکار شناخت شدہ ایپلیکیشن';

  @override
  String get detail_source_auto_card => 'خودکار شناخت شدہ کارڈ/ادائیگی';

  @override
  String get detail_notes_and_remarks => 'نوٹس اور تبصرے';

  @override
  String get detail_open_receipt => 'رسید کھولیں';

  @override
  String get detail_sheet_title => 'رسید اور برآمد';

  @override
  String get detail_sheet_subtitle => 'ڈیجیٹل PDF اسٹیٹمنٹ تیار ہے';

  @override
  String get detail_action_open_title => 'دستاویز کھولیں';

  @override
  String get detail_action_open_sub =>
      'اپنی ڈیوائس پر ہائی ریزولوشن رسید دیکھیں';

  @override
  String get detail_action_share_title => 'PDF رسید شیئر کریں';

  @override
  String get detail_action_share_sub =>
      'WhatsApp، میل، Telegram یا AirDrop کے ذریعے بھیجیں';

  @override
  String get detail_action_print_title => 'رسید پرنٹ کریں';

  @override
  String get detail_action_print_sub => 'منسلک وائرلیس پرنٹر پر بھیجیں';

  @override
  String get detail_delete_title => 'لین دین حذف کریں؟';

  @override
  String get detail_delete_confirm =>
      'کیا آپ واقعی یہ لین دین حذف کرنا چاہتے ہیں؟ اس عمل کو واپس نہیں لایا جا سکتا۔';

  @override
  String detail_pdf_error(String error) {
    return 'PDF بنانے میں خرابی: $error';
  }

  @override
  String get filtered_title_all => 'تمام لین دین';

  @override
  String get filtered_title_income => 'آمدنی کے لین دین';

  @override
  String get filtered_title_expense => 'اخراجات کے لین دین';

  @override
  String get filtered_toggle_today => 'آج';

  @override
  String get filtered_toggle_this_month => 'اس مہینے';

  @override
  String get filtered_total_label => 'کل';

  @override
  String get filtered_empty_all => 'کوئی لین دین نہیں';

  @override
  String get filtered_empty_income => 'آمدنی کا کوئی لین دین نہیں';

  @override
  String get filtered_empty_expense => 'خرچ کا کوئی لین دین نہیں';

  @override
  String filtered_empty_for_date(String date) {
    return '$date کے لیے';
  }

  @override
  String get stats_appbar_title => 'اعدادوشمار';

  @override
  String get stats_pdf_no_txns => 'اس مدت کے لیے کوئی لین دین نہیں ملا';

  @override
  String get stats_report_daily => 'روزانہ کی رپورٹ';

  @override
  String get stats_report_weekly => 'ہفتہ وار رپورٹ';

  @override
  String get stats_report_monthly => 'ماہانہ رپورٹ';

  @override
  String get stats_report_yearly => 'سالانہ رپورٹ';

  @override
  String get stats_report_ready => 'رپورٹ تیار ہے';

  @override
  String get stats_pdf_open => 'PDF کھولیں';

  @override
  String get stats_pdf_share => 'PDF شیئر کریں';

  @override
  String get stats_pdf_print => 'PDF پرنٹ کریں';

  @override
  String get stats_picker_select_day => 'دن منتخب کریں';

  @override
  String get stats_picker_select_week => 'ہفتہ منتخب کریں';

  @override
  String get stats_picker_select_month => 'مہینہ منتخب کریں';

  @override
  String get stats_picker_select_year => 'سال منتخب کریں';

  @override
  String get stats_this_week => 'اس ہفتے';

  @override
  String get stats_last_week => 'پچھلے ہفتے';

  @override
  String get stats_period_day => 'دن';

  @override
  String get stats_period_week => 'ہفتہ';

  @override
  String get stats_period_month => 'مہینہ';

  @override
  String get stats_period_year => 'سال';

  @override
  String get stats_mode_chart => 'چارٹ';

  @override
  String get stats_mode_calendar => 'کیلنڈر';

  @override
  String get stats_total_spent => 'کل خرچ';

  @override
  String get stats_total_earned => 'کل کمائی';

  @override
  String stats_pct_of_total(String pct) {
    return 'کل کا $pct%';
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
      other: '$countString زمرے',
      one: '1 زمرہ',
    );
    return '$_temp0';
  }

  @override
  String get stats_compare_yesterday => 'کل';

  @override
  String get stats_compare_last_week => 'پچھلے ہفتے';

  @override
  String get stats_compare_last_month => 'پچھلے مہینے';

  @override
  String get stats_compare_last_year => 'پچھلے سال';

  @override
  String stats_reset_filter(String name) {
    return 'دوبارہ ترتیب دیں: $name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '$pct% بمقابلہ $period';
  }

  @override
  String get stats_tap_slice_to_filter => 'فلٹر کرنے کے لیے حصے پر ٹیپ کریں';

  @override
  String get stats_no_txns_today => 'آج کا کوئی لین دین درج نہیں ہے';

  @override
  String stats_nothing_recorded(String range) {
    return '$range کے لیے کچھ بھی درج نہیں ہے';
  }

  @override
  String get stats_category_breakdown => 'زمرہ جاتی تفریق';

  @override
  String get stats_reset => 'دوبارہ ترتیب دیں';

  @override
  String get stats_peak_none => 'کوئی نہیں';

  @override
  String get stats_avg_txn => 'اوسط / لین دین';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'آج $countString لین دین',
      one: 'آج 1 لین دین',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => 'ماہانہ اوسط';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString فعال مہینے',
      one: '1 فعال مہینہ',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => 'روزانہ کا اوسط';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString فعال دن',
      one: '1 فعال دن',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => 'سب سے زیادہ خرچ';

  @override
  String get stats_peak_income => 'سب سے زیادہ آمدنی';

  @override
  String stats_peak_label(String label) {
    return 'عروج · $label';
  }

  @override
  String get stats_no_activity => 'کوئی سرگرمی نہیں';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString لین دین',
      one: '1 لین دین',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => 'یہاں کوئی اخراجات نہیں ہیں';

  @override
  String get stats_empty_title_income => 'یہاں کوئی آمدنی نہیں ہے';

  @override
  String get stats_empty_sub =>
      'دوسری مدت دیکھنے کے لیے اوپر دیے گئے تیروں کا استعمال کریں۔';

  @override
  String get stats_no_txns_found => 'کوئی لین دین نہیں ملا۔';

  @override
  String get debt_snack_separate_on =>
      'الگ موڈ آن: واجبات آپ کے مرکزی والٹ کے بیلنس کو متاثر نہیں کریں گے';

  @override
  String get debt_snack_separate_off =>
      'مشترکہ موڈ: واجبات آپ کے مرکزی والٹ کے بیلنس میں شامل کیے جاتے ہیں';

  @override
  String get debt_title => 'قرض لینا اور دینا';

  @override
  String get debt_subtitle => 'دوستوں کے واجبات، قرضے اور ادائیگیاں ٹریک کریں';

  @override
  String get debt_separate_toggle => 'الگ';

  @override
  String get debt_hero_net_balance => 'خالص بیلنس';

  @override
  String get debt_hero_to_receive_lent => 'وصول کرنا ہے (قرض دیا)';

  @override
  String get debt_hero_to_pay_borrowed => 'ادائیگی کرنی ہے (قرض لیا)';

  @override
  String get debt_hero_all_settled => 'سب بے باق ہو گیا';

  @override
  String get debt_hero_you_are_owed_net => 'آپ کو ملنا باقی ہے';

  @override
  String get debt_hero_you_owe_net => 'آپ پر دینا باقی ہے';

  @override
  String get debt_hero_no_pending_dues => 'کوئی واجبات باقی نہیں';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString وصولی کے لیے زیر التواء',
      one: '1 وصولی کے لیے زیر التواء',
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
      other: '$countString ادائیگی کے لیے زیر التواء',
      one: '1 ادائیگی کے لیے زیر التواء',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => 'وصول کرنا ہے';

  @override
  String get debt_tab_to_pay => 'ادائیگی کرنی ہے';

  @override
  String get debt_sync_dialog_title => 'کیا واجبات الگ رکھیں؟';

  @override
  String get debt_sync_dialog_subtitle =>
      'منتخب کریں کہ آیا ذاتی قرضے آپ کے مرکزی والٹ کے بیلنس کو تبدیل کریں۔';

  @override
  String get debt_sync_keep_separate => 'الگ رکھیں';

  @override
  String get debt_sync_on_desc => 'آن: واجبات صرف اسی ٹیب میں رہیں گے';

  @override
  String get debt_sync_off_desc =>
      'آف (ڈیفالٹ): واجبات آپ کے والٹ بیلنس میں شامل ہوں گے';

  @override
  String get debt_sync_bullet1_title => 'جب آف ہو (ڈیفالٹ — مشترکہ)';

  @override
  String get debt_sync_bullet1_desc =>
      'جو رقم دوستوں نے دینی ہے وہ آپ کے کل بیلنس میں شامل ہوگی۔ جو رقم آپ نے دینی ہے وہ منہا ہوگی۔ دونوں ہوم اور اعدادوشمار میں نظر آئیں گے۔';

  @override
  String get debt_sync_bullet2_title => 'جب آن ہو (الگ)';

  @override
  String get debt_sync_bullet2_desc =>
      'قرض لینا اور دینا صرف اسی ٹیب میں رہے گا۔ آپ کا مرکزی والٹ بیلنس اور اعدادوشمار دوستوں کے واجبات کو مکمل طور پر نظر انداز کریں گے۔';

  @override
  String get debt_sync_bullet3_title => 'آپ کے اکاؤنٹ میں محفوظ';

  @override
  String get debt_sync_bullet3_desc =>
      'آپ کا انتخاب ایپ دوبارہ کھولنے یا انسٹال کرنے پر خودکار طور پر یاد رکھا جاتا ہے۔';

  @override
  String get debt_sync_got_it => 'سمجھ گیا';

  @override
  String get debt_status_all => 'سب';

  @override
  String get debt_status_pending => 'زیر التواء';

  @override
  String get debt_status_settled => 'بے باق';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return 'وقت پر ادا کیا گیا ($date)';
  }

  @override
  String get debt_status_paid_on_time => 'وقت پر ادا کیا گیا';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return '$days دن تاخیر سے ادا کیا گیا ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return '$days دن تاخیر سے ادا کیا گیا';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return '$date کو بے باق ہوا';
  }

  @override
  String get debt_status_settled_alone => 'بے باق';

  @override
  String get debt_status_due_today => 'آج واجب الادا ہے!';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دنوں کی تاخیر',
      one: '1 دن کی تاخیر',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => 'کل واجب الادا ہے';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دنوں میں واجب الادا',
      one: '1 دن میں واجب الادا',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => 'دوست (قرض دیا)';

  @override
  String get debt_fallback_friend_borrowed => 'دوست (قرض لیا)';

  @override
  String debt_given_on_date(String date) {
    return '$date کو دیا گیا';
  }

  @override
  String debt_taken_on_date(String date) {
    return '$date کو لیا گیا';
  }

  @override
  String get debt_repayment_progress => 'ادائیگی کی پیش رفت';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '$percent% • $total میں سے $paid ادا کیے';
  }

  @override
  String debt_repay_date(String date) {
    return 'ادائیگی کی تاریخ: $date';
  }

  @override
  String get debt_action_remind => 'یاد دہانی';

  @override
  String get debt_action_settle => 'بے باق کریں';

  @override
  String get debt_action_repay => 'ادائیگی کریں';

  @override
  String get debt_action_reopen => 'دوبارہ کھولیں';

  @override
  String get debt_empty_filtered_title => 'کوئی مماثل ریکارڈ نہیں';

  @override
  String get debt_empty_title => 'ابھی تک قرض کا کوئی ریکارڈ نہیں ہے';

  @override
  String get debt_empty_filtered_subtitle =>
      'اوپر سے کوئی دوسرا فلٹر منتخب کرنے کی کوشش کریں';

  @override
  String get debt_empty_subtitle =>
      'دوستوں کو پیسے دیں یا دیکھیں کہ آپ پر کیا واجب الادا ہے۔\nخودکار اخراجات اور آمدنی کی ٹریکنگ شامل ہے!';

  @override
  String get debt_empty_show_all => 'تمام ریکارڈز دکھائیں';

  @override
  String get debt_empty_add_first => 'پہلا ریکارڈ شامل کریں';

  @override
  String get debt_tab_lent => 'قرض دیا';

  @override
  String get debt_tab_borrowed => 'قرض لیا';

  @override
  String get debt_sheet_edit_title => 'واجبات کے ریکارڈ میں ترمیم کریں';

  @override
  String get debt_sheet_new_lent_title => 'نیا قرض دیا ریکارڈ';

  @override
  String get debt_sheet_new_borrow_title => 'نیا قرض لیا ریکارڈ';

  @override
  String get debt_sheet_lent_sub =>
      'بعد میں وصول کرنے کے لیے دی گئی رقم درج کریں';

  @override
  String get debt_sheet_borrow_sub =>
      'بعد میں ادا کرنے کے لیے لی گئی رقم درج کریں';

  @override
  String get debt_contact_select_title => 'سابقہ رابطہ منتخب کریں';

  @override
  String get debt_contact_search_hint => 'رابطے کا نام تلاش کریں...';

  @override
  String get debt_contact_empty => 'کوئی رابطہ نہیں ملا';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count واجب الادا ریکارڈز',
      one: '1 واجب الادا ریکارڈ',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => 'ادائیگی کی تاریخ';

  @override
  String get debt_date_lent => 'قرض دینے کی تاریخ';

  @override
  String get debt_date_borrowed => 'قرض لینے کی تاریخ';

  @override
  String get debt_error_enter_valid_amount => 'براہ کرم درست رقم درج کریں';

  @override
  String get debt_error_enter_contact => 'براہ کرم رابطے کا نام درج کریں';

  @override
  String get debt_snack_updated_offline =>
      'ریکارڈ مقامی طور پر اپ ڈیٹ ہو گیا! (آن لائن ہونے پر ہم آہنگ ہوگا)';

  @override
  String get debt_snack_saved_offline =>
      'ریکارڈ مقامی طور پر محفوظ ہو گیا! (آن لائن ہونے پر ہم آہنگ ہوگا)';

  @override
  String get debt_snack_updated => 'ریکارڈ اپ ڈیٹ ہو گیا!';

  @override
  String get debt_snack_lent_saved => 'قرض دیا کا ریکارڈ محفوظ ہو گیا!';

  @override
  String get debt_snack_borrow_saved => 'قرض لیا کا ریکارڈ محفوظ ہو گیا!';

  @override
  String debt_snack_save_failed(String error) {
    return 'محفوظ کرنے میں ناکامی: $error';
  }

  @override
  String get debt_error_enter_amount => 'رقم درج کریں';

  @override
  String get debt_error_enter_valid_number => 'درست نمبر درج کریں';

  @override
  String get debt_amount_label => 'رقم';

  @override
  String get debt_contact_hint_lent => 'دوست یا رابطے کا نام';

  @override
  String get debt_contact_hint_borrow => 'قرض خواہ یا رابطے کا نام';

  @override
  String get debt_error_contact_required => 'رابطے کا نام درکار ہے';

  @override
  String get debt_contact_recent_label => 'حالیہ:';

  @override
  String get debt_contact_suggestions_label => 'تجاویز:';

  @override
  String debt_contact_more_count(int count) {
    return '+$count مزید';
  }

  @override
  String get debt_timeline_title => 'ادائیگی کی ٹائم لائن';

  @override
  String get debt_timeline_overdue => 'میعاد ختم';

  @override
  String debt_timeline_days_remaining(int days) {
    return '$days دن باقی ہیں';
  }

  @override
  String debt_timeline_in_days(int days) {
    return '$days دنوں میں';
  }

  @override
  String get debt_quick_3_days => '+3 دن';

  @override
  String get debt_quick_1_week => '+1 ہفتہ';

  @override
  String get debt_quick_2_weeks => '+2 ہفتے';

  @override
  String get debt_quick_1_month => '+1 مہینہ';

  @override
  String get debt_urgency_flexible => 'لچکدار';

  @override
  String get debt_urgency_normal => 'عام';

  @override
  String get debt_urgency_strict => 'سخت';

  @override
  String get debt_note_hint => 'نوٹ یا وجہ (اختیاری)';

  @override
  String get debt_remind_switch_label => 'ادائیگی کے دن یاد دہانی کرائیں';

  @override
  String get debt_btn_update => 'ریکارڈ اپ ڈیٹ کریں';

  @override
  String get debt_btn_save_lent => 'قرض دیا ریکارڈ محفوظ کریں';

  @override
  String get debt_btn_save_borrow => 'قرض لیا ریکارڈ محفوظ کریں';

  @override
  String debt_reminder_subject(String amount) {
    return 'دوستانہ ادائیگی کی یاد دہانی ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return 'سلام $name،\n\nامید ہے آپ خیریت سے ہوں گے! $date کو لیے گئے $amount کے حوالے سے بس ایک دوستانہ یاد دہانی۔\nجیسا کہ بات ہوئی تھی، متوقع ادائیگی کی تاریخ $dueDate تھی۔\n\nجب بھی رقم منتقل کرنا آسان ہو، براہ کرم مطلع فرمائیں۔ شکریہ!';
  }

  @override
  String debt_snack_share_failed(String error) {
    return 'شیئر کھولنے میں ناکامی: $error';
  }

  @override
  String get debt_settle_title_lent => 'قرض دی گئی رقم بے باق کریں';

  @override
  String get debt_settle_title_borrow => 'ادائیگی درج کریں';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • باقی: $remaining';
  }

  @override
  String get debt_settle_prompt_lent => 'انہوں نے کتنا واپس کیا؟';

  @override
  String get debt_settle_prompt_borrow => 'آپ کتنی ادائیگی کر رہے ہیں؟';

  @override
  String get debt_settle_full_chip => 'مکمل';

  @override
  String get debt_settle_note_hint => 'نوٹ (اختیاری، مثلاً نقد، حصہ 1 وغیرہ)';

  @override
  String get debt_settle_label_settling => 'بے باق کر رہے ہیں';

  @override
  String get debt_settle_label_fully_settled => '✅ مکمل بے باق';

  @override
  String get debt_settle_label_remaining => 'باقی';

  @override
  String get debt_settle_value_done => 'مکمل ہو گیا!';

  @override
  String get debt_settle_record_as_income =>
      'اپنے ٹریکر میں بطور آمدنی درج کریں';

  @override
  String get debt_settle_record_as_expense =>
      'اپنے ٹریکر میں بطور خرچ درج کریں';

  @override
  String get debt_snack_fully_settled => 'مکمل طور پر بے باق ہو گیا!';

  @override
  String debt_snack_partial_payment(String amount) {
    return '$amount کی جزوی ادائیگی درج کر لی گئی۔';
  }

  @override
  String get debt_btn_confirm_full_settlement => 'مکمل تصفیے کی تصدیق کریں';

  @override
  String get debt_btn_confirm_full_repayment => 'مکمل ادائیگی کی تصدیق کریں';

  @override
  String get debt_btn_record_partial_settlement => 'جزوی تصفیہ درج کریں';

  @override
  String get debt_btn_record_partial_repayment => 'جزوی ادائیگی درج کریں';

  @override
  String get debt_snack_reopened =>
      'ریکارڈ کو زیر التواء کے طور پر دوبارہ کھول دیا گیا';

  @override
  String get debt_detail_title => 'واجبات کے ریکارڈ کی تفصیلات';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • رقم قرض دی';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • رقم قرض لی';
  }

  @override
  String get debt_detail_direction_lent => 'آپ نے قرض دیا (وصول کرنا ہے)';

  @override
  String get debt_detail_direction_borrowed =>
      'آپ نے قرض لیا (ادائیگی کرنی ہے)';

  @override
  String get debt_detail_amount_fully_settled => 'مکمل بے باق';

  @override
  String get debt_detail_amount_remaining => 'باقی بیلنس';

  @override
  String get debt_detail_amount_to_receive => 'وصول کرنے والی رقم';

  @override
  String get debt_detail_amount_to_repay => 'ادا کرنے والی رقم';

  @override
  String debt_detail_of_original(String amount) {
    return '$amount میں سے';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return 'ادا شدہ: $amount ($percent%)';
  }

  @override
  String get debt_detail_100_repaid => '100% ادا شدہ';

  @override
  String debt_detail_left_amount(String amount) {
    return 'باقی: $amount';
  }

  @override
  String get debt_detail_meta_initiated => 'شروع کرنے کی تاریخ';

  @override
  String debt_detail_repaid_on(String date) {
    return 'ادائیگی کی تاریخ: $date';
  }

  @override
  String get debt_detail_settled => 'بے باق';

  @override
  String get debt_detail_due_today => 'آج واجب الادا ہے';

  @override
  String debt_detail_days_overdue(num days) {
    return '$days دن کی تاخیر';
  }

  @override
  String debt_detail_in_days(num days) {
    return '$days دنوں میں';
  }

  @override
  String get debt_detail_notif_active =>
      'واجب الادا تاریخ کا پش نوٹیفکیشن الرٹ فعال ہے';

  @override
  String get debt_detail_note_label => 'نوٹ';

  @override
  String debt_detail_history_title(int count) {
    return 'تصفیہ کی تاریخچہ ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return 'کل: +$amount';
  }

  @override
  String get debt_settlement_note_full => 'مکمل تصفیہ';

  @override
  String get debt_settlement_note_partial => 'جزوی ادائیگی';

  @override
  String get debt_btn_record_settlement => 'تصفیہ درج کریں';

  @override
  String get debt_btn_record_repayment => 'ادائیگی درج کریں';

  @override
  String get debt_btn_send_whatsapp => 'WhatsApp یاد دہانی بھیجیں';

  @override
  String get debt_btn_reopen => 'زیر التواء واجبات کے طور پر دوبارہ کھولیں';

  @override
  String get debt_status_due_today_caps => 'آج واجب الادا';

  @override
  String debt_status_overdue_days_abs(num days) {
    return '$days دنوں کی تاخیر';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return 'زیر التواء • $days دنوں میں واجب الادا';
  }

  @override
  String get debt_delete_dialog_title => 'ریکارڈ حذف کریں؟';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return 'کیا آپ واقعی $name ($amount) کا یہ قرض کا ریکارڈ حذف کرنا چاہتے ہیں؟';
  }

  @override
  String get debt_delete_linked_txn =>
      'متعلقہ خرچ/آمدنی کا لین دین بھی حذف کریں';

  @override
  String get debt_snack_deleted => 'ریکارڈ حذف کر دیا گیا';

  @override
  String get offline_banner_offline =>
      'آپ آف لائن ہیں • مقامی طور پر کام ہو رہا ہے';

  @override
  String get offline_banner_online =>
      'واپس آن لائن • تبدیلیاں ہم آہنگ ہو رہی ہیں';

  @override
  String get offline_banner_check => 'چیک کریں';

  @override
  String get currency_picker_title_existing => 'اپنا ملک اور کرنسی منتخب کریں';

  @override
  String get currency_picker_title_normal => 'ملک اور کرنسی';

  @override
  String get currency_picker_note_existing =>
      'Buddy اب 195+ ممالک کو سپورٹ کرتا ہے! براہ کرم اپنا ملک منتخب کریں تاکہ رقم کے نشانات اور خودکار ٹریکنگ آپ کی مقامی کرنسی سے مماثل ہوں۔ موجودہ لین دین کی رقوم تبدیل نہیں ہوں گی۔';

  @override
  String get currency_picker_note_normal =>
      'کرنسی تبدیل کرنے سے صرف ڈسپلے سمبل اور خودکار ٹریکنگ کے قواعد اپ ڈیٹ ہوتے ہیں۔ آپ کے موجودہ لین دین کی رقوم تبدیل نہیں کی جاتیں۔';

  @override
  String get currency_picker_search_hint => 'ملک یا کرنسی تلاش کریں...';

  @override
  String get currency_picker_select_country => 'ایک ملک منتخب کریں';

  @override
  String currency_picker_save(String flag, String code) {
    return 'محفوظ کریں — $flag $code';
  }

  @override
  String get guest_modal_saved_google =>
      'اکاؤنٹ Google کے ساتھ محفوظ ہو گیا! ڈیٹا برقرار ہے۔';

  @override
  String get guest_modal_merged_success =>
      'کامیابی سے ضم ہو گیا! تمام گیسٹ ڈیٹا محفوظ ہو گیا۔';

  @override
  String get guest_modal_linked_google =>
      'اکاؤنٹ Google سے لنک ہو گیا! ڈیٹا برقرار ہے۔';

  @override
  String get guest_modal_merged_guest_added =>
      'کامیابی سے ضم ہو گیا! گیسٹ ڈیٹا اکاؤنٹ میں شامل کر دیا گیا۔';

  @override
  String get guest_modal_created_success =>
      'اکاؤنٹ بن گیا! آپ کا تمام ڈیٹا محفوظ کر لیا گیا ہے۔';

  @override
  String get guest_modal_signed_in_merged =>
      'سائن ان ہو گیا! گیسٹ کے لین دین اکاؤنٹ میں ضم کر دیے گئے۔';

  @override
  String get guest_modal_existing_title => 'موجودہ اکاؤنٹ مل گیا';

  @override
  String guest_modal_existing_msg(String email) {
    return '$email کے ساتھ ایک اکاؤنٹ پہلے سے موجود ہے۔ کیا آپ اپنے تمام گیسٹ لین دین کو اس اکاؤنٹ میں ضم کرنا چاہتے ہیں؟';
  }

  @override
  String get guest_modal_btn_merge => 'ڈیٹا ضم کریں';

  @override
  String get guest_modal_account_exists_title => 'اکاؤنٹ پہلے سے موجود ہے';

  @override
  String guest_modal_account_exists_msg(String email) {
    return '$email کے لیے ایک اکاؤنٹ پہلے سے رجسٹرڈ ہے۔ کیا آپ سائن ان پر سوئچ کر کے اپنا گیسٹ ڈیٹا ضم کرنا چاہتے ہیں؟';
  }

  @override
  String get guest_modal_btn_signin_merge => 'سائن ان کریں اور ضم کریں';

  @override
  String get guest_modal_header_save => 'اپنا اکاؤنٹ محفوظ کریں';

  @override
  String get guest_modal_sub_preserve =>
      'اپنے تمام لین دین کو ہمیشہ کے لیے محفوظ رکھیں';

  @override
  String get guest_modal_sub_merge =>
      'اپنا گیسٹ ڈیٹا موجودہ اکاؤنٹ میں ضم کریں';

  @override
  String get guest_modal_google_save => 'Google کے ساتھ محفوظ کریں';

  @override
  String get guest_modal_google_signin =>
      'Google کے ساتھ سائن ان کریں اور ضم کریں';

  @override
  String get guest_modal_divider_save => 'یا ای میل کے ساتھ محفوظ کریں';

  @override
  String get guest_modal_divider_signin => 'یا ای میل کے ساتھ سائن ان کریں';

  @override
  String get guest_modal_btn_save_account => 'اکاؤنٹ محفوظ کریں';

  @override
  String get guest_modal_btn_signin_merge_data =>
      'سائن ان کریں اور ڈیٹا ضم کریں';

  @override
  String get guest_modal_loading_saving => 'اکاؤنٹ محفوظ ہو رہا ہے...';

  @override
  String get guest_modal_loading_merging => 'ڈیٹا ضم ہو رہا ہے...';

  @override
  String get guest_modal_hint_password_create =>
      'ایک پاس ورڈ بنائیں (کم از کم 6 حروف)';

  @override
  String get guest_modal_hint_password_enter =>
      'اپنے اکاؤنٹ کا پاس ورڈ درج کریں';

  @override
  String get profile_action_loading => 'براہ کرم انتظار کریں...';

  @override
  String get profile_action_loading_moment => 'براہ کرم کچھ دیر انتظار کریں...';

  @override
  String get profile_member_recent => 'حالیہ';

  @override
  String get profile_section_appearance => 'ظاہری شکل';

  @override
  String get profile_section_help => 'مدد اور سپورٹ';

  @override
  String get profile_rate_playstore => 'Play Store پر ہمیں ریٹنگ دیں';

  @override
  String get profile_rate_playstore_sub =>
      'اگر آپ کو Buddy پسند ہے، تو براہ کرم ایک تبصرہ لکھیں';

  @override
  String get profile_report_bug => 'خرابی کی اطلاع دیں';

  @override
  String get profile_request_feature => 'نئی خصوصیت کی درخواست کریں';

  @override
  String get profile_buy_chai => 'مجھے چائے پلائیں';

  @override
  String get profile_privacy_policy => 'رازداری کی پالیسی';

  @override
  String get profile_terms => 'سروس کی شرائط';

  @override
  String get profile_section_account => 'اکاؤنٹ';

  @override
  String get profile_signin_save => 'سائن ان کریں / اکاؤنٹ محفوظ کریں';

  @override
  String get profile_signin_save_sub =>
      'اپنے تمام گیسٹ ڈیٹا کو مستقل طور پر رکھیں';

  @override
  String get profile_logout => 'لاگ آؤٹ کریں';

  @override
  String get profile_delete_account => 'اکاؤنٹ حذف کریں';

  @override
  String get profile_delete_account_sub =>
      'آپ کے ڈیٹا کو مستقل طور پر ہٹا دیتا ہے';

  @override
  String get profile_guest_banner_title => 'اپنا گیسٹ ڈیٹا محفوظ کریں';

  @override
  String get profile_guest_banner_sub =>
      'مستقل طور پر ہم آہنگ کرنے کے لیے سائن ان کریں یا نیا اکاؤنٹ بنائیں۔';

  @override
  String get profile_guest_user => 'مہمان صارف';

  @override
  String get profile_add_name => 'اپنا نام شامل کریں';

  @override
  String get profile_guest_signin_badge => 'سائن ان کریں';

  @override
  String get profile_guest_tap_save =>
      'سائن ان کرنے اور اپنے لین دین محفوظ کرنے کے لیے ٹیپ کریں';

  @override
  String profile_member_since(String date) {
    return '$date سے ممبر';
  }

  @override
  String get profile_balance_this_month => 'اس مہینے کا بیلنس';

  @override
  String get profile_income_chip => 'آمدنی';

  @override
  String get profile_expenses_chip => 'اخراجات';

  @override
  String get profile_stat_top_category => 'سب سے بڑا زمرہ';

  @override
  String get profile_stat_saved => 'بچت';

  @override
  String get profile_stat_transactions => 'لین دین';

  @override
  String get profile_theme_system => 'سسٹم';

  @override
  String get profile_theme_light => 'لائٹ';

  @override
  String get profile_theme_dark => 'ڈارک';

  @override
  String get profile_name_updated => 'نام اپ ڈیٹ ہو گیا';

  @override
  String get profile_edit_name_title => 'نام میں ترمیم کریں';

  @override
  String get profile_edit_name_sub =>
      'وہ نام درج کریں جسے آپ اپنی پروفائل اور رپورٹس پر دکھانا چاہتے ہیں۔';

  @override
  String get profile_edit_name_hint => 'آپ کا نام';

  @override
  String get profile_btn_cancel => 'منسوخ کریں';

  @override
  String get profile_btn_save => 'محفوظ کریں';

  @override
  String get profile_logout_guest_title => 'بطور مہمان لاگ آؤٹ کریں؟';

  @override
  String get profile_logout_guest_msg =>
      'آپ کے تمام لین دین، زمرے اور قرضے مستقل طور پر حذف ہو جائیں گے۔\n\nاپنا تمام ڈیٹا محفوظ رکھنے کے لیے پہلے اپنا اکاؤنٹ محفوظ کریں!';

  @override
  String get profile_logout_guest_btn_delete => 'لاگ آؤٹ کریں اور حذف کریں';

  @override
  String get profile_logout_guest_btn_save => 'پہلے اکاؤنٹ محفوظ کریں';

  @override
  String get profile_logout_title => 'لاگ آؤٹ کریں؟';

  @override
  String get profile_logout_msg =>
      'اپنے ڈیٹا تک رسائی کے لیے آپ کو دوبارہ سائن ان کرنا ہوگا۔';

  @override
  String get profile_action_clearing_guest => 'گیسٹ ڈیٹا صاف کیا جا رہا ہے...';

  @override
  String get profile_action_logging_out => 'لاگ آؤٹ ہو رہا ہے...';

  @override
  String get profile_delete_title => 'اکاؤنٹ حذف کریں؟';

  @override
  String get profile_delete_msg =>
      'یہ آپ کے اکاؤنٹ اور تمام ڈیٹا کو مستقل طور پر حذف کر دے گا۔ اسے واپس نہیں لایا جا سکتا۔';

  @override
  String get profile_delete_btn_confirm => 'حذف کریں';

  @override
  String get profile_delete_cannot_undo => 'اس عمل کو واپس نہیں لایا جا سکتا۔';

  @override
  String get profile_action_deleting_account => 'اکاؤنٹ حذف کیا جا رہا ہے...';

  @override
  String get profile_delete_success => 'اکاؤنٹ کامیابی سے حذف کر دیا گیا';

  @override
  String get profile_verify_title => 'تصدیق درکار ہے';

  @override
  String get profile_verify_msg =>
      'Google کو آپ کا اکاؤنٹ حذف کرنے کے لیے شناخت کی تصدیق درکار ہے۔ کیا آپ ابھی Google سے تصدیق کرنا چاہتے ہیں؟';

  @override
  String get profile_verify_btn_confirm => 'تصدیق کریں اور حذف کریں';

  @override
  String get profile_verify_cancelled => 'اکاؤنٹ حذف کرنا منسوخ کر دیا گیا۔';

  @override
  String get profile_action_verifying_google =>
      'شناخت کی تصدیق کی جا رہی ہے...';

  @override
  String get profile_verify_google_cancelled =>
      'Google تصدیق منسوخ کر دی گئی۔ اکاؤنٹ حذف نہیں کیا گیا۔';

  @override
  String get profile_action_verifying_pwd => 'پاس ورڈ کی تصدیق کی جا رہی ہے...';

  @override
  String get profile_verify_pwd_incorrect =>
      'غلط پاس ورڈ۔ اکاؤنٹ حذف نہیں کیا گیا۔';

  @override
  String get profile_final_confirm_title => 'حتمی تصدیق';

  @override
  String get profile_final_confirm_prefix => 'براہ کرم نیچے ';

  @override
  String get profile_final_confirm_keyword => 'DELETE';

  @override
  String get profile_final_confirm_suffix =>
      ' ٹائپ کریں تاکہ آپ کا اکاؤنٹ اور تمام ڈیٹا مستقل طور پر مٹ جائے۔';

  @override
  String get profile_final_confirm_btn => 'سب کچھ حذف کریں';

  @override
  String get profile_pwd_confirm_title => 'پاس ورڈ کی تصدیق کریں';

  @override
  String get profile_pwd_confirm_msg =>
      'مستقل حذف کرنے کی اجازت کے لیے براہ کرم اپنے اکاؤنٹ کا پاس ورڈ درج کریں۔';

  @override
  String get profile_pwd_confirm_hint => 'آپ کا پاس ورڈ';

  @override
  String get profile_pwd_confirm_btn => 'اکاؤنٹ حذف کریں';

  @override
  String profile_snack_error(String error) {
    return 'خرابی: $error';
  }

  @override
  String get feedback_err_play_store => 'Google Play Store نہیں کھولا جا سکا';

  @override
  String feedback_info_email_copied(String email) {
    return 'کوئی میل ایپ نہیں ملی۔ ڈویلپر کا ای میل ($email) کلپ بورڈ پر کاپی ہو گیا!';
  }

  @override
  String support_snack_copied(String url) {
    return 'سپورٹ کا لنک کلپ بورڈ پر کاپی ہو گیا: $url';
  }

  @override
  String get support_prompt_title => 'Buddy پسند آ رہا ہے؟ ☕';

  @override
  String get support_prompt_msg =>
      'آپ ایک ماہ سے زائد عرصے سے Buddy کے ساتھ اپنے اخراجات ٹریک کر رہے ہیں! 💛\n\nBuddy مکمل طور پر مفت اور اشتہارات سے پاک ہے۔ اگر اس نے آپ کی مالی زندگی کو آسان بنایا ہے، تو ایپ کو جاری رکھنے میں مدد کے لیے ڈویلپر کو چائے پلانے پر غور کریں!';

  @override
  String get support_prompt_btn_chai => 'مجھے چائے پلائیں ☕';

  @override
  String get support_prompt_btn_rate => 'ایپ کو ریٹ کریں / فیڈ بیک بھیجیں';

  @override
  String get support_prompt_btn_later => 'شاید بعد میں';

  @override
  String legal_err_cannot_open(String label) {
    return '$label نہیں کھولا جا سکا';
  }

  @override
  String legal_err_opening(String label, String error) {
    return '$label کھولنے میں خرابی: $error';
  }

  @override
  String get nav_home => 'ہوم';

  @override
  String get nav_stats => 'اعدادوشمار';

  @override
  String get nav_debts => 'قرضے';

  @override
  String get nav_profile => 'پروفائل';

  @override
  String csv_import_err_prefix(String error) {
    return 'درآمد کی خرابی: $error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return 'درآمد ناکام رہی: $message';
  }

  @override
  String get csv_import_btn_keep_saved => 'محفوظ رکھیں';

  @override
  String get csv_import_btn_undo_now => 'ابھی واپس لیں';

  @override
  String csv_import_undo_failed(String error) {
    return 'واپسی ناکام رہی: $error';
  }

  @override
  String get csv_import_no_categories_type =>
      'اس قسم کے لیے کوئی زمرہ نہیں ملا';

  @override
  String get settings_btn_enable => 'فعال کریں';

  @override
  String get notif_action_yes => '✅ ہاں، شامل کریں';

  @override
  String get notif_action_no => '❌ نہیں، نظر انداز کریں';

  @override
  String notif_duplicate_big_text(int count) {
    return 'گزشتہ 24 گھنٹوں میں $count ملتے جلتے لین دین ملے۔\n\nاس لین دین کو شامل کرنے کے لیے \"ہاں\" یا نظر انداز کرنے کے لیے \"نہیں\" پر ٹیپ کریں۔';
  }

  @override
  String get notif_duplicate_big_title => '⚠️ ممکنہ ڈپلیکیٹ';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ ڈپلیکیٹ لین دین؟';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) - $count ملتے جلتے ملے';
  }

  @override
  String get notif_added_big_text =>
      'آپ کا لین دین خودکار طور پر آپ کے خرچ ٹریکر میں شامل کر دیا گیا ہے۔';

  @override
  String get notif_added_title => '✅ لین دین شامل کر دیا گیا';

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
    return '📅 آنے والا: $person نے $amount دینے ہیں';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 آنے والا: آپ نے $person کو $amount دینے ہیں';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return '$person نے 2 دنوں میں $amount واپس کرنے ہیں۔ آپ یاد دہانی بھیج سکتے ہیں!';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return '$person کو آپ کی $amount کی ادائیگی 2 دنوں میں واجب الادا ہے۔ پیشگی منصوبہ بندی کریں!';
  }

  @override
  String get notif_debt_advance_summary => '2 دنوں میں واجب الادا';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 آج واپسی واجب الادا ہے: $person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 آج واپسی واجب الادا ہے: $person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return '$person نے آج $amount واپس کرنے ہیں۔ تفصیلات چیک کرنے کے لیے ٹیپ کریں!';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return 'آج $person کو $amount واپس کرنے کی آپ کی مقررہ تاریخ ہے۔';
  }

  @override
  String get notif_debt_due_summary_lend => 'قرض دار کی واپسی واجب الادا';

  @override
  String get notif_debt_due_summary_borrow => 'قرض خواہ کی واپسی واجب الادا';

  @override
  String csv_export_err_prefix(String error) {
    return 'برآمد کی خرابی: $error';
  }

  @override
  String get settings_snack_enable_buddy =>
      'نوٹیفیکیشن رسائی کی ترتیبات میں \"Buddy\" کو فعال کریں، پھر واپس آئیں';

  @override
  String get pdf_receipt_income => 'آمدنی کی رسید';

  @override
  String get pdf_receipt_expense => 'خرچ کی رسید';

  @override
  String pdf_receipt_number(String shortId) {
    return 'رسید نمبر #$shortId';
  }

  @override
  String get pdf_receipt_total_income => 'کل موصول شدہ آمدنی';

  @override
  String get pdf_receipt_total_expense => 'کل ادا شدہ رقم';

  @override
  String get pdf_receipt_verified => '[OK] تصدیق شدہ اور Buddy میں درج';

  @override
  String get pdf_receipt_specs => 'لین دین کی تفصیلات';

  @override
  String get pdf_col_category => 'زمرہ';

  @override
  String get pdf_col_type => 'لین دین کی قسم';

  @override
  String get pdf_col_date => 'درج کرنے کی تاریخ';

  @override
  String get pdf_col_time => 'درج کرنے کا وقت';

  @override
  String get pdf_col_entry_method => 'اندراج کا طریقہ';

  @override
  String get pdf_col_reference => 'اندرونی حوالہ';

  @override
  String get pdf_notes_remarks => 'نوٹس اور تبصرے';

  @override
  String get pdf_kpi_total_income => 'کل آمدنی';

  @override
  String get pdf_kpi_total_expense => 'کل خرچ';

  @override
  String get pdf_kpi_net_balance => 'خالص بیلنس';

  @override
  String get pdf_kpi_savings_rate => 'بچت کی شرح';

  @override
  String pdf_itemized_log(int count) {
    return 'تفصیلی لین دین کا لاگ ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return 'صفحہ $page از $total';
  }

  @override
  String get lang_picker_footer_note =>
      'کچھ تراجم مشینی معاونت سے کیے گئے ہیں۔';

  @override
  String get nav_home_short => 'ہوم';

  @override
  String get nav_stats_short => 'اعدادوشمار';

  @override
  String get nav_debts_short => 'قرضے';

  @override
  String get nav_profile_short => 'پروفائل';

  @override
  String get home_tab_balance_short => 'بیلنس';

  @override
  String get home_tab_income_short => 'آمدنی';

  @override
  String get home_tab_expense_short => 'خرچ';

  @override
  String get type_income_short => 'آمدنی';

  @override
  String get type_expense_short => 'خرچ';

  @override
  String get debt_tab_to_receive_short => 'وصول کرنا ہے';

  @override
  String get debt_tab_to_pay_short => 'ادائیگی کرنی ہے';

  @override
  String get debt_tab_lent_short => 'قرض دیا';

  @override
  String get debt_tab_borrowed_short => 'قرض لیا';

  @override
  String get debt_status_all_short => 'سب';

  @override
  String get debt_status_pending_short => 'زیر التواء';

  @override
  String get debt_status_settled_short => 'بے باق';

  @override
  String get debt_urgency_flexible_short => 'لچکدار';

  @override
  String get debt_urgency_normal_short => 'عام';

  @override
  String get debt_urgency_strict_short => 'سخت';

  @override
  String get common_save_short => 'محفوظ کریں';

  @override
  String get common_cancel_short => 'منسوخ کریں';

  @override
  String get common_done_short => 'مکمل';

  @override
  String get txn_save_expense_short => 'خرچ محفوظ کریں';

  @override
  String get txn_save_income_short => 'آمدنی محفوظ کریں';

  @override
  String get cat_save_button_short => 'زمرہ محفوظ کریں';

  @override
  String get debt_btn_save_lent_short => 'قرض دیا ریکارڈ محفوظ کریں';

  @override
  String get debt_btn_save_borrow_short => 'قرض لیا ریکارڈ محفوظ کریں';

  @override
  String get debt_btn_record_settlement_short => 'تصفیہ درج کریں';

  @override
  String get guest_modal_google_save_short => 'Google کے ساتھ محفوظ کریں';

  @override
  String get guest_modal_btn_save_account_short => 'اکاؤنٹ محفوظ کریں';

  @override
  String get filtered_toggle_today_short => 'آج';

  @override
  String get filtered_toggle_this_month_short => 'اس مہینے';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return '$total قطاریں پڑھی گئیں: $ready تیار، $duplicates ڈپلیکیٹ، $errors غلطیاں، $skipped چھوڑی گئیں';
  }

  @override
  String get csv_import_reconciliation_tap_hint =>
      'چھوڑی گئی قطاریں اور وجوہات دیکھنے کے لیے ٹیپ کریں';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return 'چھوڑی گئی قطاریں ($count)';
  }

  @override
  String get csv_import_skipped_blank => 'خالی قطار';

  @override
  String get csv_import_skipped_summary => 'خلاصہ یا کل قطار';

  @override
  String get csv_import_skipped_header => 'دہرائی گئی ہیڈر قطار';

  @override
  String get csv_import_skipped_preamble => 'اسٹیٹمنٹ ہیڈر لائن';

  @override
  String get csv_import_skipped_transfer => 'ٹرانسفر (بطور ڈیفالٹ مستثنیٰ)';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count قطاروں میں کوئی زمرہ نہیں تھا اور انہیں Other کے طور پر درآمد کیا جائے گا',
      one:
          '1 قطار میں کوئی زمرہ نہیں تھا اور اسے Other کے طور پر درآمد کیا جائے گا',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button => 'مسترد قطاریں محفوظ کریں';

  @override
  String get csv_import_save_rejected_button_short => 'مسترد محفوظ';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return '$count مسترد قطاریں Downloads میں $fileName کے نام سے محفوظ ہو گئیں';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return 'ان $count قطاروں کو خرچ سمجھیں';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return '$count بطور خرچ';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return 'ان $count قطاروں کو آمدنی سمجھیں';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return '$count بطور آمدنی';
  }

  @override
  String get csv_import_no_transactions_found =>
      'اس فائل میں کوئی لین دین نہیں ملا۔';

  @override
  String get csv_import_unclosed_quote_banner =>
      'ممکنہ غیر بند اقتباس کا نشان ملا۔ درآمد سے پہلے غلطیوں کی فہرست چیک کریں۔';

  @override
  String get csv_import_intro_title => 'لین دین درآمد کریں';

  @override
  String get csv_import_intro_body =>
      'کسی بھی بینک/ایپ CSV یا Buddy ایکسپورٹ کے ساتھ کام کرتا ہے۔ Excel کے لیے پہلے Save As > CSV کریں۔';

  @override
  String get csv_import_choose_file_btn => 'فائل منتخب کریں';

  @override
  String get csv_import_download_sample_btn => 'نمونہ فائل ڈاؤن لوڈ کریں';

  @override
  String csv_import_sample_saved(String fileName) {
    return 'نمونہ فائل $fileName کے طور پر محفوظ ہوگئی';
  }

  @override
  String get csv_import_reading_file => 'آپ کی فائل پڑھی جا رہی ہے…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لین دین ملے',
      one: '1 لین دین ملا',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => 'تیار';

  @override
  String get csv_import_status_attention => 'توجہ درکار';

  @override
  String get csv_import_status_attention_short => 'توجہ';

  @override
  String get csv_import_status_skipped => 'چھوڑے گئے';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return 'شناخت شدہ: $delimiter، $dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => 'کوما سے الگ';

  @override
  String get csv_import_delimiter_word_semicolon => 'سیمی کولن سے الگ';

  @override
  String get csv_import_delimiter_word_tab => 'ٹیب سے الگ';

  @override
  String get csv_import_delimiter_word_pipe => 'پائپ سے الگ';

  @override
  String get csv_import_date_word_dmy => 'دن/ماہ/سال';

  @override
  String get csv_import_date_word_mdy => 'ماہ/دن/سال';

  @override
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  ) {
    return '$sample کو $currentDate پڑھا جا رہا ہے۔ کیا $alternateDate پر بدلیں؟';
  }

  @override
  String get csv_import_switch_btn => 'تبدیل کریں';

  @override
  String get csv_import_keep_btn => 'اسی طرح رکھیں';

  @override
  String get csv_import_encoding_tie_question =>
      'واضح نظر آنے والا متن منتخب کریں:';

  @override
  String get csv_import_match_title => 'کالم ملائیں';

  @override
  String get csv_import_match_subtitle =>
      'Buddy کو بتائیں کہ آپ کی فائل کے ہر کالم میں کیا ہے۔';

  @override
  String get csv_import_match_continue => 'خلاصے پر جاری رکھیں';

  @override
  String csv_import_sample_values_label(String examples) {
    return 'نمونے: $examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return 'یہ $role ہے';
  }

  @override
  String get csv_import_preview_top_title => 'لین دین کا پیش نظارہ';

  @override
  String get csv_import_see_all => 'سب دیکھیں';

  @override
  String get csv_import_filter_all => 'سب';

  @override
  String get csv_import_zero_disabled_reason =>
      'درآمد کے لیے کوئی تیار لین دین نہیں';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نئے زمرے بنائے جائیں گے',
      one: '1 نیا زمرہ بنایا جائے گا',
      zero: 'تمام زمرے مل گئے',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other => 'باقی سب کو \'Other\' میں ڈالیں';

  @override
  String get csv_import_put_all_other_short => 'سب Other میں';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پہلے ہی Buddy میں ہیں (چھوڑے گئے)',
      one: '1 پہلے ہی Buddy میں ہے (چھوڑا گیا)',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => 'لین دین دیکھیں';

  @override
  String get csv_import_overflow_not_right => 'صحیح نہیں پڑھا جا رہا؟';

  @override
  String get csv_import_advanced_title => 'اعلیٰ اختیارات';

  @override
  String get csv_import_fix_everything => 'ممکنہ سب ٹھیک کریں';

  @override
  String get csv_import_fix_everything_short => 'سب ٹھیک کریں';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: '$fixed مسائل حل ہوگئے',
      one: '1 مسئلہ حل ہوگیا',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قطاروں کی قسم نامعلوم ہے',
      one: '1 قطار کی قسم نامعلوم ہے',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc =>
      'منتخب کریں کہ یہ اخراجات ہیں، آمدنی ہیں یا چھوڑنی ہیں۔';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آمدنیوں میں منفی رقم ہے',
      one: '1 آمدنی میں منفی رقم ہے',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc =>
      'منفی آمدنی عام طور پر خرچ ہوتی ہے۔';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قطاروں کی تاریخیں غلط ہیں',
      one: '1 قطار کی تاریخ غلط ہے',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc =>
      'سب کے لیے تاریخ چنیں، پچھلی صحیح تاریخ لیں یا چھوڑ دیں۔';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قطاروں کی رقوم غلط یا 0 ہیں',
      one: '1 قطار کی رقم غلط یا 0 ہے',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc =>
      'رقم کا اندازہ نہیں لگایا جا سکتا۔ ترمیم کے لیے ٹیپ کریں یا چھوڑ دیں۔';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قطاروں میں اضافی کالم ہیں',
      one: '1 قطار میں اضافی کالم ہیں',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc =>
      'نوٹس میں کوما کی وجہ سے اضافی کالم آ سکتے ہیں۔';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count قطاروں میں غیر بند واوین ہیں',
      one: '1 قطار میں غیر بند واوین ہے',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc =>
      'کھلی واوین کئی سطروں کو یکجا کر سکتی ہے۔';

  @override
  String get csv_import_action_expense => 'خرچ';

  @override
  String get csv_import_action_income => 'آمدنی';

  @override
  String get csv_import_action_skip_these => 'انہیں چھوڑیں';

  @override
  String get csv_import_action_treat_expense => 'خرچ کے طور پر لیں';

  @override
  String get csv_import_action_pick_date => 'سب کے لیے تاریخ منتخب کریں';

  @override
  String get csv_import_action_prev_date => 'پچھلی درست تاریخ استعمال کریں';

  @override
  String get csv_import_action_merge_note => 'اضافی متن نوٹ میں شامل کریں';

  @override
  String get csv_import_action_skip_damaged => 'خراب حصہ چھوڑ دیں';

  @override
  String get csv_import_action_cancel_file => 'منسوخ کریں اور فائل ٹھیک کریں';

  @override
  String get csv_import_action_keep_skipped => 'چھوڑا ہوا رکھیں';

  @override
  String get csv_import_action_as_expense => 'بطور خرچ درآمد کریں';

  @override
  String get csv_import_action_as_income => 'بطور آمدنی درآمد کریں';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معمولی تبدیلیاں',
      one: '1 معمولی تبدیلی',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count غیر لین دین سطریں نظرانداز',
      one: '1 غیر لین دین سطر نظرانداز',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => 'قطار میں ترمیم کریں';

  @override
  String get csv_import_edit_save_include => 'محفوظ کریں اور شامل کریں';

  @override
  String get csv_import_edit_amount_error => '0 سے بڑی رقم درج کریں';

  @override
  String get csv_import_sample_rows_hint =>
      'ترمیم کے لیے کسی بھی قطار پر ٹیپ کریں';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'آخری درآمد: $count لین دین ($date)',
      one: 'آخری درآمد: 1 لین دین ($date)',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تبدیلیاں سنک ہونے کی منتظر ہیں',
      one: '1 تبدیلی سنک ہونے کی منتظر ہے',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count زیرِ سنک';
  }

  @override
  String get auth_pending_sync_title => 'غیر سنک شدہ تبدیلیاں';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count تبدیلیاں ابھی سنک نہیں ہوئیں۔ سائن آؤٹ کرنے سے یہ ضائع ہو سکتی ہیں۔',
      one: '1 تبدیلی ابھی سنک نہیں ہوئی۔ سائن آؤٹ کرنے سے یہ ضائع ہو سکتی ہے۔',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => 'انتظار کریں';

  @override
  String get auth_pending_sync_sign_out_anyway => 'پھر بھی سائن آؤٹ کریں';

  @override
  String get auth_pending_sync_delete_anyway => 'پھر بھی جاری رکھیں';

  @override
  String get draft_restored_hint => 'ڈرافٹ بحال ہو گیا';

  @override
  String get draft_discard_btn => 'مسترد کریں';

  @override
  String import_interrupted_title(int saved, int total) {
    return 'درآمد منقطع ہو گئی: $total میں سے $saved محفوظ';
  }

  @override
  String get import_interrupted_continue => 'جاری رکھیں';

  @override
  String get import_interrupted_undo => 'واپس لیں';

  @override
  String get import_interrupted_keep => 'محفوظ شدہ برقرار رکھیں';

  @override
  String get import_limit_disabled_msg =>
      'CSV درآمد عارضی طور پر دستیاب نہیں ہے۔ براہ کرم بعد میں کوشش کریں۔';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return 'دوسری درآمد شروع کرنے سے پہلے $seconds سیکنڈ انتظار کریں۔';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return 'آج کی درآمد کی حد ($used/$limit قطاریں) پوری ہو گئی ہے۔ کل کے لیے زیر التواء محفوظ کریں؟';
  }

  @override
  String get import_limit_over_cap_title => 'بڑی درآمد تقسیم کریں';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return 'ابھی $total میں سے صرف $allowed قطاریں درآمد ہو سکتی ہیں (آج استعمال $used/$dailyCap)۔ ابھی $allowed درآمد کریں اور باقی $remaining زیر التواء محفوظ کریں؟';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return 'ابھی $count درآمد کریں';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return 'زیر التواء محفوظ ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return 'آج کا درآمدی کوٹہ: $limit میں سے $remaining باقی';
  }

  @override
  String settings_pending_import_title(int count) {
    return 'زیر التواء CSV درآمد ($count)';
  }

  @override
  String get settings_pending_import_subtitle =>
      'باقی قطاریں جاری رکھنے یا ہٹانے کے لیے ٹیپ کریں';

  @override
  String get settings_pending_import_resume => 'درآمد جاری رکھیں';

  @override
  String get settings_pending_import_discard => 'مسترد کریں';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return 'دوبارہ برآمد کرنے سے پہلے $seconds سیکنڈ انتظار کریں۔';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return '$deleted آئٹمز ہٹا دیے گئے ($remaining حذف نہ ہو سکے — دوبارہ کوشش کے لیے واپس لیں پر ٹیپ کریں)۔';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return 'کلاؤڈ لکھنے کی حد پوری ہو گئی۔ $saved محفوظ؛ باقی قطاریں مقامی طور پر محفوظ ہیں۔';
  }

  @override
  String get windowed_loading_older_transactions =>
      'پرانے لین دین لوڈ ہو رہے ہیں...';

  @override
  String get windowed_load_older_error => 'پرانے لین دین لوڈ نہیں ہو سکے۔';

  @override
  String get windowed_retry_btn => 'دوبارہ کوشش کریں';

  @override
  String get windowed_search_older_btn => 'پرانے لین دین تلاش کریں';

  @override
  String get windowed_search_older_desc =>
      'حالیہ مدت سے پہلے کے لین دین لوڈ کریں۔';

  @override
  String get windowed_full_export_warn_title => 'مکمل تاریخ برآمد کریں؟';

  @override
  String get windowed_full_export_warn_body =>
      'حالیہ مدت سے باہر کے پرانے لین دین ایک بار لوڈ ہو کر اس ڈیوائس میں محفوظ ہو جائیں گے۔';

  @override
  String get windowed_full_export_confirm_btn => 'سب برآمد کریں';
}
