// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => 'حفظ';

  @override
  String get common_cancel => 'إلغاء';

  @override
  String get common_delete => 'حذف';

  @override
  String get common_edit => 'تعديل';

  @override
  String get common_done => 'تم';

  @override
  String get common_ok => 'موافق';

  @override
  String get common_close => 'إغلاق';

  @override
  String get common_add => 'إضافة';

  @override
  String get common_back => 'رجوع';

  @override
  String get common_loading => 'جارٍ التحميل…';

  @override
  String get common_error => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

  @override
  String get common_retry => 'إعادة المحاولة';

  @override
  String get common_confirm => 'تأكيد';

  @override
  String get lang_picker_title => 'اختر اللغة';

  @override
  String get lang_picker_subtitle => 'يمكنك تغيير هذا في أي وقت من الإعدادات.';

  @override
  String get lang_picker_continue => 'متابعة';

  @override
  String get settings_language => 'اللغة';

  @override
  String get settings_language_subtitle => 'حدد لغة عرض التطبيق';

  @override
  String get settings_title => 'الإعدادات';

  @override
  String get settings_subtitle => 'خصص بادي ليعمل بطريقتك';

  @override
  String get settings_chip_autodetect => 'كشف تلقائي';

  @override
  String get settings_chip_on => 'مفعل';

  @override
  String get settings_chip_off => 'معطل';

  @override
  String get settings_chip_theme => 'المظهر';

  @override
  String get settings_section_appearance => 'المظهر';

  @override
  String get settings_section_currency_region => 'العملة والمنطقة';

  @override
  String get settings_country_currency_title => 'البلد والعملة';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol  (للعرض فقط — لا يتم تحويل المبالغ)';
  }

  @override
  String get settings_non_india_tip_active =>
      'للتتبع التلقائي، قم بتشغيل تنبيهات المعاملات في تطبيق البنك الخاص بك. سيكتشفها بادي تلقائيًا.';

  @override
  String get settings_non_india_tip_pending =>
      'يتم طرح الكشف التلقائي تدريجيًا لبلدك. أضف المعاملات يدويًا الآن — سيتم تفعيله عندما يكون جاهزًا.';

  @override
  String get settings_section_home_balance => 'رصيد الصفحة الرئيسية';

  @override
  String get settings_home_balance_debts_title => 'تضمين الإقراض والاستدانة';

  @override
  String get settings_home_balance_debts_sub_on => 'تُحسب الديون ضمن رصيدك';

  @override
  String get settings_home_balance_debts_sub_off =>
      'يتم تتبع الديون بشكل منفصل';

  @override
  String get settings_section_smart_tracking => 'التتبع الذكي';

  @override
  String get settings_smart_tracking_title => 'تتبع إشعارات البنك';

  @override
  String get settings_smart_tracking_subtitle =>
      'تسجيل المعاملات الواردة تلقائيًا';

  @override
  String get settings_battery_optimization_title => 'تعطيل تحسين البطارية';

  @override
  String get settings_battery_optimization_subtitle =>
      'يحافظ على موثوقية الكشف في الخلفية';

  @override
  String get settings_autostart_title => 'تفعيل إذن التشغيل التلقائي';

  @override
  String get settings_autostart_subtitle =>
      'مطلوب على أجهزة فيفو، شاومي، أوبو وسامسونج';

  @override
  String get settings_snack_auto_detect_enabled => 'تم تفعيل الكشف التلقائي!';

  @override
  String get settings_snack_auto_detect_disabled => 'تم تعطيل الكشف التلقائي';

  @override
  String settings_snack_error_toggle(String error) {
    return 'خطأ: $error';
  }

  @override
  String get settings_section_data => 'البيانات';

  @override
  String get settings_clear_today_title => 'مسح بيانات اليوم';

  @override
  String get settings_clear_today_subtitle => 'حذف السجلات المسجلة اليوم فقط';

  @override
  String get settings_clear_today_dialog_title => 'هل تريد مسح بيانات اليوم؟';

  @override
  String get settings_clear_today_dialog_msg =>
      'سيؤدي هذا إلى حذف جميع معاملات اليوم. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String settings_snack_deleted_today(int count) {
    return 'تم حذف $count معاملة من اليوم';
  }

  @override
  String get settings_clear_month_title => 'مسح بيانات هذا الشهر';

  @override
  String get settings_clear_month_subtitle => 'حذف السجلات المسجلة هذا الشهر';

  @override
  String get settings_clear_month_dialog_title =>
      'هل تريد مسح بيانات هذا الشهر؟';

  @override
  String get settings_clear_month_dialog_msg =>
      'سيؤدي هذا إلى حذف جميع معاملات هذا الشهر. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String settings_snack_deleted_month(int count) {
    return 'تم حذف $count معاملة من هذا الشهر';
  }

  @override
  String get settings_clear_all_title => 'مسح جميع البيانات';

  @override
  String get settings_clear_all_subtitle => 'مسح كل معاملة نهائيًا';

  @override
  String get settings_clear_all_dialog_title => 'هل تريد مسح جميع البيانات؟';

  @override
  String get settings_clear_all_dialog_msg =>
      'سيؤدي هذا إلى حذف جميع المعاملات نهائيًا. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get settings_snack_all_data_cleared => 'تم مسح جميع البيانات';

  @override
  String settings_undo_import_failed(String error) {
    return 'فشل التراجع: $error';
  }

  @override
  String get settings_section_help_support => 'المساعدة والدعم';

  @override
  String get settings_rate_play_title => 'قيمنا على Google Play';

  @override
  String get settings_rate_play_subtitle =>
      'شارك تقييمك ومراجعتك على متجر Play';

  @override
  String get settings_report_bug_title => 'الإبلاغ عن خلل';

  @override
  String get settings_report_bug_subtitle =>
      'إرسال تفاصيل التشخيص مباشرة إلى المطور';

  @override
  String get settings_request_feature_title => 'طلب ميزة جديدة';

  @override
  String get settings_request_feature_subtitle => 'شارك أفكارك لتحسين بادي';

  @override
  String get settings_buy_chai_title => 'ادعم المطور بكوب شاي ☕';

  @override
  String get settings_buy_chai_subtitle => 'ادعم تطوير تطبيق بادي';

  @override
  String get settings_privacy_policy_title => 'سياسة الخصوصية';

  @override
  String get settings_privacy_policy_subtitle =>
      'كيف يحمي بادي بياناتك وإشعاراتك';

  @override
  String get settings_terms_title => 'شروط الخدمة';

  @override
  String get settings_terms_subtitle => 'شروط وأحكام استخدام التطبيق';

  @override
  String get settings_section_account => 'الحساب';

  @override
  String get settings_save_account_title => 'تسجيل الدخول / حفظ الحساب';

  @override
  String get settings_save_account_subtitle =>
      'احتفظ بجميع بيانات الضيف بشكل دائم';

  @override
  String get settings_sign_out_title => 'تسجيل الخروج';

  @override
  String get settings_sign_out_subtitle => 'تسجيل الخروج بأمان من حسابك';

  @override
  String get settings_delete_account_title => 'حذف الحساب';

  @override
  String get settings_delete_account_subtitle =>
      'حذف الحساب والبيانات السحابية نهائيًا';

  @override
  String get settings_action_msg_wait => 'يرجى الانتظار...';

  @override
  String get settings_action_msg_wait_moment => 'يرجى الانتظار لحظة...';

  @override
  String get settings_logout_dialog_title => 'هل تريد تسجيل الخروج؟';

  @override
  String get settings_logout_dialog_msg =>
      'ستحتاج إلى تسجيل الدخول مرة أخرى للوصول إلى بياناتك.';

  @override
  String get settings_btn_logout => 'تسجيل الخروج';

  @override
  String get settings_action_msg_logging_out => 'جارٍ تسجيل الخروج...';

  @override
  String get settings_delete_account_dialog_title => 'هل تريد حذف الحساب؟';

  @override
  String get settings_delete_account_dialog_msg =>
      'سيؤدي هذا إلى حذف حسابك وجميع بياناتك نهائيًا (المعاملات، الفئات، الديون، الإعدادات). لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get settings_action_msg_deleting => 'جارٍ حذف الحساب...';

  @override
  String get settings_snack_account_deleted => 'تم حذف الحساب بنجاح';

  @override
  String get settings_reauth_dialog_title => 'مطلوب التحقق';

  @override
  String get settings_reauth_dialog_msg =>
      'تتطلب Google التحقق من الهوية لحذف حسابك. هل ترغب في التحقق عبر Google الآن؟';

  @override
  String get settings_btn_verify_delete => 'تحقق واحذف';

  @override
  String get settings_snack_deletion_cancelled => 'تم إلغاء حذف الحساب.';

  @override
  String get settings_action_msg_verifying_identity =>
      'جارٍ التحقق من الهوية...';

  @override
  String get settings_snack_google_cancelled =>
      'تم إلغاء التحقق من Google. لم يتم حذف الحساب.';

  @override
  String get settings_action_msg_verifying_password =>
      'جارٍ التحقق من كلمة المرور...';

  @override
  String get settings_snack_incorrect_password =>
      'كلمة المرور غير صحيحة. لم يتم حذف الحساب.';

  @override
  String get settings_btn_cancel => 'إلغاء';

  @override
  String get settings_btn_delete => 'حذف';

  @override
  String get settings_btn_confirm => 'تأكيد';

  @override
  String get settings_type_delete_title => 'تأكيد نهائي';

  @override
  String get settings_type_delete_prefix => 'اكتب ';

  @override
  String get settings_type_delete_keyword => 'DELETE';

  @override
  String get settings_type_delete_suffix =>
      ' لإزالة حسابك وجميع بياناتك نهائيًا.';

  @override
  String get settings_type_delete_hint => 'DELETE';

  @override
  String get settings_btn_delete_forever => 'حذف نهائي';

  @override
  String get settings_password_dialog_title => 'أعد إدخال كلمة المرور';

  @override
  String get settings_password_dialog_msg =>
      'للأمان، يرجى إعادة إدخال كلمة المرور لتأكيد حذف الحساب.';

  @override
  String get settings_password_dialog_hint => 'كلمة المرور';

  @override
  String settings_footer_version(String version) {
    return 'بادي $version';
  }

  @override
  String get settings_footer_tagline => 'صُمم لإدارة أموالك الشخصية بكل سهولة';

  @override
  String get settings_export_csv => 'تصدير CSV';

  @override
  String get settings_export_csv_subtitle => 'تصدير المعاملات إلى ملف CSV';

  @override
  String get csv_export_title => 'تصدير CSV';

  @override
  String get csv_export_range_all => 'كل الأوقات';

  @override
  String get csv_export_range_this_month => 'هذا الشهر';

  @override
  String get csv_export_range_custom => 'نطاق زمني مخصص';

  @override
  String get csv_export_select_range => 'اختر الفترة الزمنية';

  @override
  String get csv_export_empty => 'لا توجد معاملات لتصديرها';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تصدير $count معاملة',
      many: 'تم تصدير $count معاملة',
      few: 'تم تصدير $count معاملات',
      two: 'تم تصدير معاملتين',
      one: 'تم تصدير معاملة واحدة',
      zero: 'لم يتم تصدير أي معاملة',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject => 'تصدير معاملات Buddy';

  @override
  String csv_export_share_text(int count) {
    return 'تم تصدير $count من المعاملات من تطبيق Buddy';
  }

  @override
  String get csv_export_saved_title => 'تم الحفظ في التنزيلات';

  @override
  String csv_export_saved_message(String fileName) {
    return 'تم الحفظ في التنزيلات باسم $fileName';
  }

  @override
  String get common_share => 'مشاركة';

  @override
  String get settings_import_csv => 'استيراد ملف CSV';

  @override
  String get settings_import_csv_subtitle => 'استيراد المعاملات من ملف CSV';

  @override
  String get csv_import_title => 'استيراد CSV';

  @override
  String get csv_import_empty_file => 'الملف المحدد فارغ.';

  @override
  String get csv_excel_file_unsupported =>
      'هذا ملف Excel. افتحه واستخدم حفظ باسم > CSV، ثم قم باستيراد ملف CSV.';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return 'يحتوي الملف على $count صفاً، وهو ما يتجاوز الحد الآمن البالغ $max صفاً.';
  }

  @override
  String get csv_import_format => 'التنسيق';

  @override
  String get csv_import_encoding => 'الترميز';

  @override
  String get csv_import_delimiter => 'الفاصل';

  @override
  String get csv_import_date_format => 'تنسيق التاريخ';

  @override
  String get csv_import_format_autodetect => 'اكتشاف تلقائي';

  @override
  String get csv_import_format_buddy => 'تصدير Buddy';

  @override
  String get csv_import_format_other => 'ملف CSV آخر';

  @override
  String get csv_import_format_generic => 'ملف CSV آخر';

  @override
  String get csv_import_delimiter_comma => 'فاصلة (,)';

  @override
  String get csv_import_delimiter_semicolon => 'فاصلة منقوطة (;)';

  @override
  String get csv_import_delimiter_tab => 'علامة جدولة (Tab)';

  @override
  String get csv_import_delimiter_pipe => 'خط عمودي (|)';

  @override
  String get csv_import_date_auto => 'تلقائي';

  @override
  String get csv_import_date_day_first => 'DD/MM/YYYY';

  @override
  String get csv_import_date_month_first => 'MM/DD/YYYY';

  @override
  String get csv_import_encoding_utf8 => 'UTF-8';

  @override
  String get csv_import_encoding_windows1256 => 'Windows-1256 (عربي)';

  @override
  String get csv_import_encoding_windows1252 => 'Windows-1252 (غربي)';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معاملة جاهزة',
      many: '$count معاملة جاهزة',
      few: '$count معاملات جاهزة',
      two: 'معاملتان جاهزتان',
      one: 'معاملة واحدة جاهزة',
      zero: 'لا توجد معاملات جاهزة',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معاملة مكررة',
      many: '$count معاملة مكررة',
      few: '$count معاملات مكررة',
      two: 'معاملتان مكررتان',
      one: 'معاملة مكررة واحدة',
      zero: 'لا توجد معاملات مكررة',
    );
    return '$_temp0';
  }

  @override
  String csv_import_errors_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خطأ',
      many: '$count خطأ',
      few: '$count أخطاء',
      two: 'خطآن',
      one: 'خطأ واحد',
      zero: 'لا توجد أخطاء',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تخطي $count تحويل',
      many: 'تم تخطي $count تحويلاً',
      few: 'تم تخطي $count تحويلات',
      two: 'تم تخطي تحويلين',
      one: 'تم تخطي تحويل واحد',
      zero: 'لم يتم تخطي أي تحويل',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return 'المعاملات المكررة التي تم تخطيها ($count)';
  }

  @override
  String get csv_import_duplicates_toggle => 'استيراد المكررات على أي حال';

  @override
  String csv_import_transfers_title(int count) {
    return 'التحويلات التي تم تخطيها ($count)';
  }

  @override
  String get csv_import_transfers_toggle => 'استيراد التحويلات على أي حال';

  @override
  String csv_import_errors_title(int count) {
    return 'صفوف تحتوي على أخطاء ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return 'معاينة (أول $shown من أصل $total صفاً)';
  }

  @override
  String get csv_import_category_mapping_title => 'ربط الفئات';

  @override
  String get csv_import_category_mapping_button => 'ربط الفئات';

  @override
  String get csv_import_category_mapping_subtitle =>
      'ربط فئات الملف المصدر بفئات Buddy';

  @override
  String get csv_import_column_mapping_title => 'تعيين الأعمدة';

  @override
  String get csv_import_change_columns_button => 'تغيير الأعمدة';

  @override
  String get csv_import_column_col_date => 'التاريخ';

  @override
  String get csv_import_column_col_time => 'الوقت';

  @override
  String get csv_import_column_col_amount => 'المبلغ';

  @override
  String get csv_import_column_col_income => 'مبلغ الدخل';

  @override
  String get csv_import_column_col_expense => 'مبلغ المصروف';

  @override
  String get csv_import_column_col_type => 'النوع';

  @override
  String get csv_import_column_col_category => 'الفئة';

  @override
  String get csv_import_column_col_note => 'ملاحظة';

  @override
  String get csv_import_column_col_wallet => 'المحفظة / الحساب (تجاهل)';

  @override
  String get csv_import_column_col_currency => 'العملة (تجاهل)';

  @override
  String get csv_import_column_col_ignore => 'تجاهل';

  @override
  String get csv_import_column_apply => 'تطبيق تعيين الأعمدة';

  @override
  String get csv_import_column_required_error =>
      'يرجى تحديد عمود التاريخ وعمود المبلغ (أو عمودي الدخل والمصروف)';

  @override
  String csv_import_writes_count(int count) {
    return 'عمليات الكتابة التي ستنفذ: $count';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معاملة',
      many: '$count معاملة',
      few: '$count معاملات',
      two: 'معاملتين',
      one: 'معاملة واحدة',
      zero: 'المعاملات',
    );
    return 'استيراد $_temp0';
  }

  @override
  String get csv_import_preview_mode_notice =>
      'وضع معاينة الاستيراد (المرحلة B2). لم يتم كتابة أي بيانات.';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return 'يحتوي هذا الملف على $count محافظ/حسابات. سيتم استيراد جميع المعاملات في حساب Buddy الوحيد الخاص بك.';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return 'يحتوي هذا الملف على $count عملات. سيتم استيراد جميع المبالغ بالعملة الحالية.';
  }

  @override
  String csv_import_row_number(int number) {
    return 'الصف $number';
  }

  @override
  String get csv_import_cat_mapping_expense_section => 'فئات المصروفات';

  @override
  String get csv_import_cat_mapping_income_section => 'فئات الدخل';

  @override
  String csv_import_cat_create_new(String name) {
    return 'إنشاء فئة جديدة \"$name\"';
  }

  @override
  String get csv_import_cat_status_exact => 'تطابق تام';

  @override
  String get csv_import_cat_status_alias => 'مطابق';

  @override
  String get csv_import_cat_status_unmatched => 'غير مطابق';

  @override
  String get settings_undo_import => 'التراجع عن الاستيراد';

  @override
  String get settings_undo_import_subtitle =>
      'إلغاء عمليات استيراد CSV الأخيرة وحذف المعاملات المستوردة';

  @override
  String get csv_import_progress_title => 'جارٍ استيراد المعاملات';

  @override
  String csv_import_progress_status(int completed, int total) {
    return 'جارٍ استيراد $completed من $total معاملة...';
  }

  @override
  String get csv_import_progress_offline =>
      'تم الحفظ على هذا الجهاز، ستتم المزامنة عند الاتصال';

  @override
  String get csv_import_cancel_button => 'إلغاء';

  @override
  String get csv_import_cancel_confirm_title => 'إلغاء الاستيراد؟';

  @override
  String get csv_import_cancel_confirm_message =>
      'هل أنت متأكد من إيقاف الاستيراد؟ ستبقى أي معاملات تم حفظها بالفعل في حسابك ويمكن التراجع عنها لاحقاً.';

  @override
  String get csv_import_cancel_confirm_yes => 'إلغاء الاستيراد';

  @override
  String get csv_import_cancel_confirm_no => 'متابعة الاستيراد';

  @override
  String get csv_import_success_title => 'اكتمل الاستيراد';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم استيراد $count معاملة بنجاح',
      many: 'تم استيراد $count معاملة بنجاح',
      few: 'تم استيراد $count معاملات بنجاح',
      two: 'تم استيراد معاملتين بنجاح',
      one: 'تم استيراد معاملة واحدة بنجاح',
      zero: 'تم استيراد المعاملات بنجاح',
    );
    return '$_temp0';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم حفظ $count معاملة محلياً',
      many: 'تم حفظ $count معاملة محلياً',
      few: 'تم حفظ $count معاملات محلياً',
      two: 'تم حفظ معاملتين محلياً',
      one: 'تم حفظ معاملة واحدة محلياً',
      zero: 'تم حفظ المعاملات محلياً',
    );
    return '$_temp0 على هذا الجهاز. ستتم المزامنة عند الاتصال.';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم إلغاء الاستيراد. تم حفظ $count معاملة.',
      many: 'تم إلغاء الاستيراد. تم حفظ $count معاملة.',
      few: 'تم إلغاء الاستيراد. تم حفظ $count معاملات.',
      two: 'تم إلغاء الاستيراد. تم حفظ معاملتين.',
      one: 'تم إلغاء الاستيراد. تم حفظ معاملة واحدة.',
      zero: 'تم إلغاء الاستيراد. لم يتم حفظ أي معاملة.',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_undo_action => 'تراجع';

  @override
  String get csv_import_undo_title => 'التراجع عن الاستيراد';

  @override
  String get csv_import_undo_confirm_title => 'حذف المعاملات المستوردة؟';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return 'هل أنت متأكد من رغبتك في حذف $count معاملة تم استيرادها في $date؟ سيتم أيضاً حذف أي تعديلات أجريت عليها بشكل دائم.';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return 'حذف الفئات غير المستخدمة التي تم إنشاؤها أثناء هذا الاستيراد أيضاً ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم حذف $count معاملة مستوردة بنجاح',
      many: 'تم حذف $count معاملة مستوردة بنجاح',
      few: 'تم حذف $count معاملات مستوردة بنجاح',
      two: 'تم حذف معاملتين مستوردتين بنجاح',
      one: 'تم حذف معاملة واحدة مستوردة بنجاح',
      zero: 'تم حذف المعاملات المستوردة بنجاح',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_undo_already_undone =>
      'تم التراجع عن دفعة الاستيراد هذه بالفعل';

  @override
  String get csv_import_no_batches_to_undo =>
      'لا توجد عمليات استيراد حديثة للتراجع عنها';

  @override
  String get csv_import_select_batch_to_undo => 'اختر استيراداً للتراجع عنه';

  @override
  String get csv_import_quota_warning =>
      'قد يستهلك الاستيراد الكبير جزءاً كبيراً من الحصة اليومية المجانية لـ Firebase';

  @override
  String get common_skip => 'تخطي';

  @override
  String get common_continue => 'متابعة';

  @override
  String get common_now => 'الآن';

  @override
  String get common_just_now => 'الآن';

  @override
  String get common_not_now => 'ليس الآن';

  @override
  String get auth_already_have_account => 'لديك حساب بالفعل؟  ';

  @override
  String get auth_sign_in => 'تسجيل الدخول';

  @override
  String get onboarding_step0_headline => 'اختر لغتك';

  @override
  String get onboarding_step0_body => 'يمكنك تغيير هذا في أي وقت من الإعدادات.';

  @override
  String get onboarding_step1_headline => 'أين تقيم؟\nاختر عملتك.';

  @override
  String get onboarding_step1_body =>
      'سيتم ضبط التتبع التلقائي ورموز العملة خصيصاً لبلدك.';

  @override
  String get onboarding_step2_headline => 'مصاريفك\nتسجل نفسها بنفسها.';

  @override
  String get onboarding_step2_body =>
      'ادفع بأي بنك أو محفظة كالمعتاد. يتعرف بادي على إشعار الدفع ويسجله لك.';

  @override
  String get onboarding_step3_headline =>
      'نحن لا نقرأ\nرموز OTP الخاصة بك أبداً.';

  @override
  String get onboarding_step3_body =>
      'تتم تصفية التنبيهات على هاتفك محلياً. يتم تجاهل رموز OTP والرسائل الشخصية.';

  @override
  String onboarding_step4_headline(String symbol) {
    return 'كل أدوات المحترفين.\n${symbol}0 للأبد.';
  }

  @override
  String get onboarding_step4_body =>
      'الخرائط الحرارية، وتحليلات الفئات، وتتبع ديون الأصدقاء متاحة من اليوم الأول.';

  @override
  String get onboarding_step4_cta => 'ابدأ التتبع مجاناً';

  @override
  String get onboarding_footer_free_forever =>
      'مجاني للأبد. بدون إعلانات. خصوصية تامة بالتصميم.';

  @override
  String get onboarding_permission_title => 'السماح بالوصول إلى الإشعارات';

  @override
  String get onboarding_permission_body =>
      'يقرأ بادي تنبيهات الدفع البنكية وتنبيهات UPI على هاتفك لتسجيل المصاريف نيابة عنك. يتم تجاهل رموز OTP والمحادثات الشخصية، ويمكنك إيقاف هذا في أي وقت من الإعدادات.';

  @override
  String get onboarding_permission_allow => 'سماح ومتابعة';

  @override
  String get onboarding_stage_bank_alert => 'تنبيه بنكي';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return 'تم دفع $amount إلى $merchant عبر $channel';
  }

  @override
  String get onboarding_categorized_and_logged => 'تم التصنيف والتسجيل';

  @override
  String get onboarding_reading_alert => 'قراءة التنبيه…';

  @override
  String get onboarding_filter_active_title => 'التصفية على الجهاز نشطة';

  @override
  String get onboarding_filter_active_subtitle =>
      'تُستخدم تنبيهات الدفع فقط. لا شيء آخر.';

  @override
  String get onboarding_sample_otp_title =>
      'رمز تسجيل الدخول OTP الخاص بك هو 482910';

  @override
  String get onboarding_sample_otp_sub => 'رسائل OTP وكلمات المرور';

  @override
  String get onboarding_badge_ignored => 'تم التجاهل';

  @override
  String get onboarding_sample_chat_title => 'مرحباً، هل سنلتقي لتناول الغداء؟';

  @override
  String get onboarding_sample_chat_sub => 'محادثة شخصية';

  @override
  String get onboarding_sample_bank_sub => 'تنبيه معاملة بنكية موثق';

  @override
  String get onboarding_badge_logged => 'تم التسجيل';

  @override
  String get onboarding_tab_heatmaps => 'الخرائط الحرارية';

  @override
  String get onboarding_tab_borrow_lend => 'الاستدانة والإقراض';

  @override
  String get onboarding_tab_categories => 'الفئات';

  @override
  String onboarding_heatmap_title(String month) {
    return 'خريطة إنفاق شهر $month';
  }

  @override
  String get onboarding_heatmap_daily_avg => 'المعدل اليومي';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return 'الذروة ($monthShort 5)';
  }

  @override
  String get onboarding_debt_tracker_title => 'متتبع الديون والإقراض';

  @override
  String get onboarding_sample_debt_sub => 'مُقرض • تقاسم فاتورة العشاء';

  @override
  String get onboarding_sample_debt_due => 'مستحق خلال 3 أيام';

  @override
  String get onboarding_sample_debt_settle => 'تسوية بلمسة واحدة';

  @override
  String get onboarding_top_categories_title => 'أعلى فئات الإنفاق';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return 'الإجمالي $symbol$amount';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return '$pct% من الإجمالي • $count معاملة';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return '${symbol}0 / للأبد';
  }

  @override
  String get onboarding_no_subscriptions => 'لا اشتراكات. لا إعلانات.';

  @override
  String get onboarding_pro_unlocked =>
      'كل ميزة احترافية متاحة من اليوم الأول.';

  @override
  String get onboarding_country_title => 'أين تقيم؟\nاختر عملتك.';

  @override
  String get onboarding_country_search_hint =>
      'ابحث في أكثر من 195 دولة أو عملة...';

  @override
  String get onboarding_country_no_match => 'لم يتم العثور على بلد مطابق';

  @override
  String get onboarding_country_no_match_hint =>
      'اضغط على \"أخرى\" في الخيارات أعلاه أو تحقق من الإملاء';

  @override
  String onboarding_country_private_badge(String symbol) {
    return 'خصوصية 100% • بدون تسجيل دخول بنكي • ${symbol}0 للأبد';
  }

  @override
  String get onboarding_pride_title_in => 'مضبوط بكل فخر للهند 🇮🇳';

  @override
  String get onboarding_pride_title_ae => 'مُحسّن للإمارات 🇦🇪';

  @override
  String get onboarding_pride_title_us => 'مُصمم للولايات المتحدة 🇺🇸';

  @override
  String get onboarding_pride_title_gb => 'مضبوط للمملكة المتحدة 🇬🇧';

  @override
  String get onboarding_pride_title_sa =>
      'صُنع بفخر للمملكة العربية السعودية 🇸🇦';

  @override
  String get onboarding_pride_title_ca => 'مضبوط لكندا 🇨🇦';

  @override
  String get onboarding_pride_title_au => 'مُحسّن لأستراليا 🇦🇺';

  @override
  String get onboarding_pride_title_sg => 'مضبوط لسنغافورة 🇸🇬';

  @override
  String get onboarding_pride_title_pk => 'مضبوط لباكستان 🇵🇰';

  @override
  String get onboarding_pride_title_bd => 'مضبوط لبنغلاديش 🇧🇩';

  @override
  String get onboarding_pride_title_ng => 'مضبوط لنيجيريا 🇳🇬';

  @override
  String get onboarding_pride_title_ke => 'مضبوط لكينيا 🇰🇪';

  @override
  String get onboarding_pride_title_de => 'مُحسّن لألمانيا 🇩🇪';

  @override
  String get onboarding_pride_title_fr => 'مُحسّن لفرنسا 🇫🇷';

  @override
  String get onboarding_pride_title_jp => 'مضبوط لليابان 🇯🇵';

  @override
  String get onboarding_pride_title_br => 'مضبوط للبرازيل 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return 'مضبوط لـ $name $flag';
  }

  @override
  String get onboarding_pride_sub_in =>
      'يكتشف تلقائياً UPI وأكثر من 40 بنكاً هندياً بـ ₹ (INR)';

  @override
  String get onboarding_pride_sub_ae =>
      'يكتشف تلقائياً ENBD و ADCB و FAB والبطاقات بـ AED';

  @override
  String get onboarding_pride_sub_us =>
      'يكتشف تلقائياً Chase و BoA و Amex و Apple Pay بـ \$';

  @override
  String get onboarding_pride_sub_gb =>
      'يكتشف تلقائياً Monzo و Barclays و Revolut والبطاقات بـ £';

  @override
  String get onboarding_pride_sub_sa =>
      'يكتشف تلقائياً الراجحي، الأهلي، الرياض ومدى بـ SAR';

  @override
  String get onboarding_pride_sub_ca =>
      'يكتشف تلقائياً RBC و TD و Scotiabank و Interac بـ CA\$';

  @override
  String get onboarding_pride_sub_au =>
      'يكتشف تلقائياً CommBank و ANZ و NAB والبطاقات بـ A\$';

  @override
  String get onboarding_pride_sub_sg =>
      'يكتشف تلقائياً DBS و OCBC و UOB و PayNow بـ S\$';

  @override
  String get onboarding_pride_sub_pk =>
      'يكتشف تلقائياً HBL و Meezan و Raast و JazzCash بـ Rs';

  @override
  String get onboarding_pride_sub_bd =>
      'يكتشف تلقائياً bKash و Nagad والبنوك المحلية بـ ৳';

  @override
  String get onboarding_pride_sub_ng =>
      'يكتشف تلقائياً GTBank و Access و Zenith والتحويلات بـ ₦';

  @override
  String get onboarding_pride_sub_ke =>
      'يكتشف تلقائياً M-PESA وتنبيهات البنوك الكينية بـ KSh';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return 'تتبع خاص 100% على الجهاز بـ $symbol ($code)';
  }

  @override
  String get category_food_and_dining => 'الطعام وتناول الطعام';

  @override
  String get category_groceries => 'البقالة';

  @override
  String get category_transport => 'المواصلات';

  @override
  String get category_fuel => 'الوقود';

  @override
  String get category_gym_and_fitness => 'اللياقة والرياضة';

  @override
  String get category_medical => 'الصحة والطب';

  @override
  String get category_education => 'التعليم';

  @override
  String get category_rent => 'الإيجار';

  @override
  String get category_bills_and_utilities => 'الفواتير والخدمات';

  @override
  String get category_recharge => 'شحن الرصيد';

  @override
  String get category_coffee => 'القهوة';

  @override
  String get category_travel => 'السفر';

  @override
  String get category_party => 'الحفلات';

  @override
  String get category_gifts_and_charity => 'الهدايا والتبرعات';

  @override
  String get category_subscriptions => 'الاشتراكات';

  @override
  String get category_local_food => 'طعام محلي';

  @override
  String get category_wifi => 'واي فاي';

  @override
  String get category_lending => 'إقراض';

  @override
  String get category_salary => 'الراتب';

  @override
  String get category_freelance => 'عمل حر';

  @override
  String get category_business => 'الأعمال';

  @override
  String get category_investment => 'الاستثمار';

  @override
  String get category_interest => 'الفائدة';

  @override
  String get category_refund => 'استرداد الأموال';

  @override
  String get category_gift => 'هدية';

  @override
  String get category_cashback => 'استرداد نقدي';

  @override
  String get category_rental_income => 'دخل الإيجار';

  @override
  String get category_borrowing => 'استدانة';

  @override
  String get category_other => 'أخرى';

  @override
  String get type_income => 'دخل';

  @override
  String get type_expense => 'مصروف';

  @override
  String onboarding_step_indicator(int current, int total) {
    return 'الخطوة $current من $total';
  }

  @override
  String get auth_sign_in_button => 'تسجيل الدخول';

  @override
  String get auth_create_account => 'إنشاء حساب';

  @override
  String get auth_no_internet =>
      'لا يوجد اتصال بالإنترنت. يرجى التحقق من الشبكة.';

  @override
  String get auth_login_success => 'تم تسجيل الدخول بنجاح!';

  @override
  String get auth_google_success => 'تم تسجيل الدخول عبر Google بنجاح!';

  @override
  String get auth_sign_in_cancelled => 'تم إلغاء تسجيل الدخول';

  @override
  String get auth_guest_success => 'المتابعة كضيف';

  @override
  String get auth_enter_email_first =>
      'أدخل عنوان بريدك الإلكتروني في المربع أعلاه أولاً';

  @override
  String get auth_password_reset_sent =>
      'تم إرسال رابط إعادة تعيين كلمة المرور! تحقق من صندوق الوارد.';

  @override
  String get auth_welcome_back => 'مرحباً بعودتك';

  @override
  String get auth_sign_in_subtitle => 'تسجيل الدخول إلى حسابك في Buddy';

  @override
  String get auth_label_email_address => 'البريد الإلكتروني';

  @override
  String get auth_hint_email => 'أدخل بريدك الإلكتروني ';

  @override
  String get auth_error_enter_email => 'يرجى إدخال بريدك الإلكتروني';

  @override
  String get auth_error_valid_email => 'أدخل عنوان بريد إلكتروني صالح';

  @override
  String get auth_label_password => 'كلمة المرور';

  @override
  String get auth_hint_password => 'أدخل كلمة المرور';

  @override
  String get auth_error_enter_password => 'يرجى إدخال كلمة المرور';

  @override
  String get auth_error_password_min_length =>
      'يجب أن تتكون كلمة المرور من 6 أحرف على الأقل';

  @override
  String get auth_forgot_password => 'نسيت كلمة المرور؟';

  @override
  String get auth_signing_in => 'جارٍ تسجيل الدخول...';

  @override
  String get auth_or_continue_with => 'أو المتابعة باستخدام';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => 'ضيف';

  @override
  String get auth_dont_have_account => 'ليس لديك حساب؟ ';

  @override
  String get auth_signup_success => 'تم إنشاء الحساب بنجاح!';

  @override
  String get auth_signup_subtitle => 'ابدأ بتتبع أموالك بكل سهولة';

  @override
  String get auth_label_full_name => 'الاسم الكامل';

  @override
  String get auth_hint_full_name => 'أدخل اسمك الكامل';

  @override
  String get auth_error_enter_name => 'يرجى إدخال اسمك';

  @override
  String get auth_error_name_min_length =>
      'يجب أن يتكون الاسم من حرفين على الأقل';

  @override
  String get auth_hint_email_example => 'name@example.com';

  @override
  String get auth_hint_password_min => '6 أحرف على الأقل';

  @override
  String get auth_error_enter_password_signup => 'يرجى إدخال كلمة مرور';

  @override
  String get auth_label_confirm_password => 'تأكيد كلمة المرور';

  @override
  String get auth_hint_confirm_password => 'أعد إدخال كلمة المرور';

  @override
  String get auth_error_confirm_password => 'يرجى تأكيد كلمة المرور';

  @override
  String get auth_error_passwords_do_not_match => 'كلمات المرور غير متطابقة';

  @override
  String get auth_creating_account => 'جارٍ إنشاء الحساب...';

  @override
  String get common_or => 'أو';

  @override
  String get auth_continue_with_google => 'المتابعة باستخدام Google';

  @override
  String get auth_already_have_account_prompt => 'هل لديك حساب بالفعل؟ ';

  @override
  String get auth_explore_as_guest => 'استكشف كضيف دون تسجيل الدخول';

  @override
  String get auth_password_weak => 'ضعيفة (استخدم 8+ أحرف وأرقام)';

  @override
  String get auth_password_good => 'كلمة مرور جيدة';

  @override
  String get auth_password_strong => 'كلمة مرور قوية';

  @override
  String get auth_password_min_chars => 'الحد الأدنى 6 أحرف';

  @override
  String get auth_trust_encryption =>
      'تشفير AES 256 بت  •  الأولوية للعمل بلا إنترنت  •  خاص';

  @override
  String get auth_trust_consent =>
      'بياناتك المالية لا تغادر جهازك أبدًا بدون موافقتك.';

  @override
  String get date_today => 'اليوم';

  @override
  String get date_yesterday => 'أمس';

  @override
  String get home_greeting_morning => 'صباح الخير،';

  @override
  String get home_greeting_afternoon => 'مساء الخير،';

  @override
  String get home_greeting_evening => 'مساء الخير،';

  @override
  String get home_balance_label => 'الرصيد';

  @override
  String get home_monthly_income_label => 'الدخل الشهري';

  @override
  String get home_monthly_expenses_label => 'المصاريف الشهرية';

  @override
  String get home_tab_balance => 'الرصيد';

  @override
  String get home_tab_income => 'الدخل';

  @override
  String get home_tab_expense => 'المصاريف';

  @override
  String get home_badge_net_available => 'الصافي المتاح';

  @override
  String get home_badge_deficit => 'عجز هذا الشهر';

  @override
  String get home_badge_received => 'إجمالي المستلم هذا الشهر';

  @override
  String get home_badge_spent => 'إجمالي المنفق هذا الشهر';

  @override
  String get home_badge_debts_excluded => 'الديون مستبعدة';

  @override
  String get home_header_recent_income => 'الدخل الأخير';

  @override
  String get home_header_recent_expenses => 'المصاريف الأخيرة';

  @override
  String get home_header_recent_transactions => 'المعاملات الأخيرة';

  @override
  String get home_header_history => 'السجل';

  @override
  String get home_empty_income_title => 'لا توجد معاملات دخل';

  @override
  String get home_empty_expenses_title => 'لا توجد معاملات مصاريف';

  @override
  String get home_empty_transactions_title => 'لا توجد معاملات بعد';

  @override
  String get home_empty_income_sub => 'اضغط لإضافة معاملة دخل';

  @override
  String get home_empty_expenses_sub => 'اضغط لإضافة معاملة مصروفات';

  @override
  String get home_empty_transactions_sub => 'اضغط لإضافة معاملتك الأولى';

  @override
  String get home_cta_view_all_income => 'عرض كل الدخل في السجل';

  @override
  String get home_cta_view_all_expenses => 'عرض كل المصاريف في السجل';

  @override
  String get home_cta_view_all_transactions => 'عرض جميع المعاملات في السجل';

  @override
  String get home_prompt_active_snackbar =>
      'التتبع التلقائي نشط! سيتم تسجيل رسائل البنوك وUPI القصيرة تلقائيًا.';

  @override
  String get home_prompt_title => 'هل تريد تفعيل التتبع التلقائي؟';

  @override
  String get home_prompt_desc =>
      'يمكن لـ Buddy تتبع مصاريفك تلقائيًا عن طريق قراءة إشعارات البنك وUPI بأمان حتى لا تضطر أبدًا إلى تسجيلها يدويًا.';

  @override
  String get home_prompt_f1_title => 'فوري وتلقائي';

  @override
  String get home_prompt_f1_desc =>
      'تسجيل المصاريف تلقائيًا من GPay وPhonePe وPaytm والرسائل القصيرة';

  @override
  String get home_prompt_f2_title => 'خصوصي 100% وعلى الجهاز';

  @override
  String get home_prompt_f2_desc =>
      'تتم قراءة الإشعارات محليًا. لا تغادر بيانات الرسائل القصيرة جهازك أبدًا';

  @override
  String get home_prompt_f3_title => 'تحكم كامل في أي وقت';

  @override
  String get home_prompt_f3_desc =>
      'قم بإيقافه مؤقتًا أو إيقاف تشغيله وقتما تشاء في الإعدادات';

  @override
  String get home_prompt_enable_snackbar =>
      'فعّل \"Buddy\" في إعدادات الوصول إلى الإشعارات لبدء التتبع التلقائي!';

  @override
  String get home_prompt_btn_turn_on => 'تفعيل التتبع التلقائي';

  @override
  String get home_prompt_btn_maybe_later => 'ربما لاحقاً';

  @override
  String get txn_edit_title => 'تعديل المعاملة';

  @override
  String get txn_new_title => 'معاملة جديدة';

  @override
  String get txn_record_expense_subtitle => 'سجل مصروفاً قمت به';

  @override
  String get txn_record_income_subtitle => 'سجل دخلاً استلمته';

  @override
  String get txn_amount_label => 'المبلغ';

  @override
  String get txn_category_label => 'الفئة';

  @override
  String get txn_note_optional_label => 'ملاحظة (اختياري)';

  @override
  String get txn_date_label => 'التاريخ';

  @override
  String get txn_note_hint => 'مثال: غداء مع الأصدقاء، بقالة...';

  @override
  String txn_view_all_categories(int count) {
    return 'عرض الكل ($count)';
  }

  @override
  String txn_more_count(int count) {
    return 'المزيد ($count)';
  }

  @override
  String get txn_category_selected => 'محدد';

  @override
  String get txn_more_categories => 'المزيد من الفئات';

  @override
  String txn_more_options_count(int count) {
    return '+$count خيارات إضافية';
  }

  @override
  String get txn_view_all_category_options => 'عرض جميع خيارات الفئات';

  @override
  String get txn_expense_categories_title => 'فئات المصاريف';

  @override
  String get txn_income_categories_title => 'فئات الدخل';

  @override
  String txn_categories_available(int count) {
    return '$count فئات متاحة';
  }

  @override
  String get txn_search_categories_hint => 'البحث في الفئات...';

  @override
  String get txn_no_categories_found => 'لم يتم العثور على فئات';

  @override
  String get txn_delete_category_title => 'حذف الفئة؟';

  @override
  String txn_delete_category_confirm(String name) {
    return 'هل أنت متأكد أنك تريد حذف \"$name\"؟\n\nستبقى المعاملات الحالية بهذه الفئة كما هي، ولكن ستتم إزالة هذه الفئة من قائمتك.';
  }

  @override
  String txn_category_deleted(String name) {
    return 'تم حذف الفئة \"$name\"';
  }

  @override
  String txn_delete_category_error(String error) {
    return 'فشل حذف الفئة: $error';
  }

  @override
  String get txn_update_expense => 'تحديث المصروف';

  @override
  String get txn_update_income => 'تحديث الدخل';

  @override
  String get txn_save_expense => 'حفظ المصروف';

  @override
  String get txn_save_income => 'حفظ الدخل';

  @override
  String get txn_error_enter_amount => 'يرجى إدخال مبلغ';

  @override
  String get txn_error_valid_amount => 'يرجى إدخال مبلغ صالح';

  @override
  String get txn_error_select_category => 'يرجى تحديد فئة';

  @override
  String get txn_updated_online => 'تم تحديث المعاملة!';

  @override
  String get txn_updated_offline =>
      'تم تحديث المعاملة محليًا! (ستتم المزامنة عند الاتصال بالإنترنت)';

  @override
  String get txn_saved_online => 'تم حفظ المعاملة!';

  @override
  String get txn_saved_offline =>
      'تم حفظ المعاملة محليًا! (ستتم المزامنة عند الاتصال بالإنترنت)';

  @override
  String get txn_save_failed => 'فشل الحفظ. يرجى المحاولة مرة أخرى.';

  @override
  String get cat_create_title => 'إنشاء فئة';

  @override
  String get cat_add_custom_expense => 'إضافة فئة مصاريف مخصصة';

  @override
  String get cat_add_custom_income => 'إضافة فئة دخل مخصصة';

  @override
  String get cat_preview_default => 'معاينة الفئة';

  @override
  String get cat_expense_custom_subtitle => 'مصاريف • فئة مخصصة';

  @override
  String get cat_income_custom_subtitle => 'دخل • فئة مخصصة';

  @override
  String get cat_preview_badge => 'معاينة';

  @override
  String get cat_name_label => 'اسم الفئة';

  @override
  String get cat_name_hint => 'مثال: ستاربكس، كتب، النادي الرياضي';

  @override
  String get cat_color_label => 'لون الفئة';

  @override
  String get cat_choose_icon_label => 'اختر أيقونة';

  @override
  String get cat_save_button => 'حفظ الفئة';

  @override
  String cat_added_success(String name) {
    return 'تمت إضافة الفئة \"$name\"';
  }

  @override
  String get detail_appbar_title => 'تفاصيل المعاملة';

  @override
  String get detail_subtitle_income => 'دخل • مسجل في بدي';

  @override
  String get detail_subtitle_expense => 'مصروف • مسجل في بدي';

  @override
  String get detail_badge_auto => 'تلقائي';

  @override
  String get detail_total_income_received => 'إجمالي الدخل المستلم';

  @override
  String get detail_total_amount_spent => 'إجمالي المبلغ المنفق';

  @override
  String get detail_recorded_in_buddy => 'مسجل في بدي';

  @override
  String get detail_meta_time_label => 'الوقت';

  @override
  String get detail_meta_time_subvalue => 'سجل في';

  @override
  String get detail_meta_category_subvalue => 'التصنيف';

  @override
  String get detail_meta_id_label => 'معرف المعاملة';

  @override
  String get detail_meta_id_subvalue => 'مرجع النظام';

  @override
  String get detail_entry_source_header => 'مصدر الإدخال';

  @override
  String get detail_source_manual_name => 'إدخال يدوي';

  @override
  String get detail_source_manual_sub => 'تم إنشاؤه يدوياً في بدي';

  @override
  String get detail_source_manual_badge => 'يدوي';

  @override
  String get detail_source_bank_sms => 'رسالة بنكية';

  @override
  String get detail_source_smart_auto => 'اكتشاف ذكي تلقائي';

  @override
  String get detail_source_auto_payment => 'دفعة مكتشفة تلقائياً';

  @override
  String get detail_source_auto_bank_alert => 'تنبيه بنكي مكتشف تلقائياً';

  @override
  String get detail_source_smart_sms => 'اكتشاف ذكي للرسائل';

  @override
  String get detail_source_auto_sms => 'مكتشف تلقائياً عبر الرسائل';

  @override
  String get detail_source_auto_generic => 'مكتشف تلقائياً';

  @override
  String get detail_source_auto_app => 'تطبيق مكتشف تلقائياً';

  @override
  String get detail_source_auto_card => 'بطاقة/دفعة مكتشفة تلقائياً';

  @override
  String get detail_notes_and_remarks => 'الملاحظات والتعليقات';

  @override
  String get detail_open_receipt => 'فتح الإيصال';

  @override
  String get detail_sheet_title => 'الإيصال والتصدير';

  @override
  String get detail_sheet_subtitle => 'كشف حساب PDF الرقمي جاهز';

  @override
  String get detail_action_open_title => 'فتح المستند';

  @override
  String get detail_action_open_sub => 'عرض إيصال عالي الدقة على جهازك';

  @override
  String get detail_action_share_title => 'مشاركة إيصال PDF';

  @override
  String get detail_action_share_sub =>
      'إرسال عبر واتساب، البريد، تيليجرام، أو أيردروب';

  @override
  String get detail_action_print_title => 'طباعة الإيصال';

  @override
  String get detail_action_print_sub => 'إرسال إلى طابعة لاسلكية متصلة';

  @override
  String get detail_delete_title => 'حذف المعاملة؟';

  @override
  String get detail_delete_confirm =>
      'هل أنت متأكد من رغبتك في حذف هذه المعاملة؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String detail_pdf_error(String error) {
    return 'حدث خطأ أثناء إنشاء ملف PDF: $error';
  }

  @override
  String get filtered_title_all => 'جميع المعاملات';

  @override
  String get filtered_title_income => 'معاملات الدخل';

  @override
  String get filtered_title_expense => 'معاملات المصروفات';

  @override
  String get filtered_toggle_today => 'اليوم';

  @override
  String get filtered_toggle_this_month => 'هذا الشهر';

  @override
  String get filtered_total_label => 'الإجمالي';

  @override
  String get filtered_empty_all => 'لا توجد معاملات';

  @override
  String get filtered_empty_income => 'لا توجد معاملات دخل';

  @override
  String get filtered_empty_expense => 'لا توجد معاملات مصروفات';

  @override
  String filtered_empty_for_date(String date) {
    return 'لـ $date';
  }

  @override
  String get stats_appbar_title => 'الإحصائيات';

  @override
  String get stats_pdf_no_txns => 'لم يتم العثور على معاملات لهذه الفترة';

  @override
  String get stats_report_daily => 'تقرير يومي';

  @override
  String get stats_report_weekly => 'تقرير أسبوعي';

  @override
  String get stats_report_monthly => 'تقرير شهري';

  @override
  String get stats_report_yearly => 'تقرير سنوي';

  @override
  String get stats_report_ready => 'التقرير جاهز';

  @override
  String get stats_pdf_open => 'فتح PDF';

  @override
  String get stats_pdf_share => 'مشاركة PDF';

  @override
  String get stats_pdf_print => 'طباعة PDF';

  @override
  String get stats_picker_select_day => 'اختر اليوم';

  @override
  String get stats_picker_select_week => 'اختر الأسبوع';

  @override
  String get stats_picker_select_month => 'اختر الشهر';

  @override
  String get stats_picker_select_year => 'اختر السنة';

  @override
  String get stats_this_week => 'هذا الأسبوع';

  @override
  String get stats_last_week => 'الأسبوع الماضي';

  @override
  String get stats_period_day => 'يوم';

  @override
  String get stats_period_week => 'أسبوع';

  @override
  String get stats_period_month => 'شهر';

  @override
  String get stats_period_year => 'سنة';

  @override
  String get stats_mode_chart => 'رسم بياني';

  @override
  String get stats_mode_calendar => 'التقويم';

  @override
  String get stats_total_spent => 'إجمالي المنصرف';

  @override
  String get stats_total_earned => 'إجمالي المكتسب';

  @override
  String stats_pct_of_total(String pct) {
    return '$pct% من الإجمالي';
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
      other: '$countString فئة',
      many: '$countString فئة',
      few: '$countString فئات',
      two: 'فئتان',
      one: 'فئة واحدة',
      zero: 'لا توجد فئات',
    );
    return '$_temp0';
  }

  @override
  String get stats_compare_yesterday => 'أمس';

  @override
  String get stats_compare_last_week => 'الأسبوع الماضي';

  @override
  String get stats_compare_last_month => 'الشهر الماضي';

  @override
  String get stats_compare_last_year => 'العام الماضي';

  @override
  String stats_reset_filter(String name) {
    return 'إعادة ضبط: $name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '$pct% مقارنة بـ $period';
  }

  @override
  String get stats_tap_slice_to_filter => 'اضغط على شريحة للتصفية';

  @override
  String get stats_no_txns_today => 'لم يتم تسجيل أي معاملات لليوم';

  @override
  String stats_nothing_recorded(String range) {
    return 'لم يتم تسجيل أي شيء لـ $range';
  }

  @override
  String get stats_category_breakdown => 'تفصيل الفئات';

  @override
  String get stats_reset => 'إعادة ضبط';

  @override
  String get stats_peak_none => 'لا شيء';

  @override
  String get stats_avg_txn => 'المتوسط / معاملة';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString معاملة اليوم',
      many: '$countString معاملة اليوم',
      few: '$countString معاملات اليوم',
      two: 'معاملتان اليوم',
      one: 'معاملة واحدة اليوم',
      zero: 'لا توجد معاملات اليوم',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => 'المتوسط الشهري';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString شهر نشط',
      many: '$countString شهراً نشطاً',
      few: '$countString أشهر نشطة',
      two: 'شهران نشطان',
      one: 'شهر واحد نشط',
      zero: 'لا توجد أشهر نشطة',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => 'المتوسط اليومي';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString يوم نشط',
      many: '$countString يوماً نشطاً',
      few: '$countString أيام نشطة',
      two: 'يومان نشطان',
      one: 'يوم واحد نشط',
      zero: 'لا توجد أيام نشطة',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => 'أعلى إنفاق';

  @override
  String get stats_peak_income => 'أعلى دخل';

  @override
  String stats_peak_label(String label) {
    return 'الذروة · $label';
  }

  @override
  String get stats_no_activity => 'لا يوجد نشاط';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString معاملة',
      many: '$countString معاملة',
      few: '$countString معاملات',
      two: 'معاملتان',
      one: 'معاملة واحدة',
      zero: 'لا توجد معاملات',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => 'لا توجد مصروفات هنا';

  @override
  String get stats_empty_title_income => 'لا يوجد دخل هنا';

  @override
  String get stats_empty_sub => 'استخدم الأسهم أعلاه للنظر في فترة أخرى.';

  @override
  String get stats_no_txns_found => 'لم يتم العثور على أي معاملات.';

  @override
  String get debt_snack_separate_on =>
      'وضع الفصل مفعّل: لن تؤثر المستحقات على رصيد محفظتك الرئيسي';

  @override
  String get debt_snack_separate_off =>
      'الوضع المدمج: تتم إضافة المستحقات إلى رصيد محفظتك الرئيسي';

  @override
  String get debt_title => 'الاستدانة والإقراض';

  @override
  String get debt_subtitle => 'تتبع مستحقات الأصدقاء والديون والسدادات';

  @override
  String get debt_separate_toggle => 'فصل';

  @override
  String get debt_hero_net_balance => 'صافي الرصيد';

  @override
  String get debt_hero_to_receive_lent => 'للاستلام (مُقرض)';

  @override
  String get debt_hero_to_pay_borrowed => 'للدفع (مستدان)';

  @override
  String get debt_hero_all_settled => 'تم تسوية الكل';

  @override
  String get debt_hero_you_are_owed_net => 'أنت مستحق لك بالصافي';

  @override
  String get debt_hero_you_owe_net => 'أنت مدين بالصافي';

  @override
  String get debt_hero_no_pending_dues => 'لا توجد مستحقات معلقة';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString مستحق معلق للاستلام',
      many: '$countString مستحقاً معلقاً للاستلام',
      few: '$countString مستحقات معلقة للاستلام',
      two: 'مستحقان معلقان للاستلام',
      one: 'مستحق واحد معلق للاستلام',
      zero: 'لا مستحقات معلقة للاستلام',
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
      other: '$countString مستحق معلق للدفع',
      many: '$countString مستحقاً معلقاً للدفع',
      few: '$countString مستحقات معلقة للدفع',
      two: 'مستحقان معلقان للدفع',
      one: 'مستحق واحد معلق للدفع',
      zero: 'لا مستحقات معلقة للدفع',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => 'للاستلام';

  @override
  String get debt_tab_to_pay => 'للدفع';

  @override
  String get debt_sync_dialog_title => 'هل تريد فصل المستحقات؟';

  @override
  String get debt_sync_dialog_subtitle =>
      'اختر ما إذا كانت أموال الاستدانة والإقراض تغير رصيد محفظتك الرئيسي.';

  @override
  String get debt_sync_keep_separate => 'إبقاء مفصولاً';

  @override
  String get debt_sync_on_desc => 'مفعّل: تبقى المستحقات في هذا التبويب فقط';

  @override
  String get debt_sync_off_desc =>
      'معطّل (افتراضي): تُدمج المستحقات مع رصيد محفظتك';

  @override
  String get debt_sync_bullet1_title => 'عند التعطيل (افتراضي — مدمج)';

  @override
  String get debt_sync_bullet1_desc =>
      'الأموال التي يدين بها الأصدقاء لك تُضاف إلى رصيدك الإجمالي. والأموال التي تدين بها للآخرين تُخصم. كلاهما ينعكس في الصفحة الرئيسية والإحصائيات.';

  @override
  String get debt_sync_bullet2_title => 'عند التفعيل (فصل)';

  @override
  String get debt_sync_bullet2_desc =>
      'تبقى الاستدانة والإقراض في هذا التبويب فقط. سيتجاهل رصيد محفظتك الرئيسي وإحصائياتك مستحقات الأصدقاء تماماً.';

  @override
  String get debt_sync_bullet3_title => 'محفوظ في حسابك';

  @override
  String get debt_sync_bullet3_desc =>
      'يتم تذكر اختيارك تلقائياً عبر عمليات إعادة تشغيل التطبيق وإعادة التثبيت.';

  @override
  String get debt_sync_got_it => 'فهمت ذلك';

  @override
  String get debt_status_all => 'الكل';

  @override
  String get debt_status_pending => 'معلق';

  @override
  String get debt_status_settled => 'تمت التسوية';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return 'دُفع في الوقت المحدد ($date)';
  }

  @override
  String get debt_status_paid_on_time => 'دُفع في الوقت المحدد';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return 'دُفع متأخراً $days يوم ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return 'دُفع متأخراً $days يوم';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return 'تمت التسوية في $date';
  }

  @override
  String get debt_status_settled_alone => 'تمت التسوية';

  @override
  String get debt_status_due_today => 'مستحق اليوم!';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'متأخر بـ $count يوم',
      many: 'متأخر بـ $count يوماً',
      few: 'متأخر بـ $count أيام',
      two: 'متأخر بيومين',
      one: 'متأخر بيوم واحد',
      zero: 'متأخر 0 يوم',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => 'مستحق غداً';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مستحق خلال $count يوم',
      many: 'مستحق خلال $count يوماً',
      few: 'مستحق خلال $count أيام',
      two: 'مستحق خلال يومين',
      one: 'مستحق خلال يوم واحد',
      zero: 'مستحق في 0 يوم',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => 'صديق (مُقرض)';

  @override
  String get debt_fallback_friend_borrowed => 'صديق (مستدان)';

  @override
  String debt_given_on_date(String date) {
    return 'أُعطيت في $date';
  }

  @override
  String debt_taken_on_date(String date) {
    return 'أُخذت في $date';
  }

  @override
  String get debt_repayment_progress => 'تقدم السداد';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '$percent% • دُفع $paid من $total';
  }

  @override
  String debt_repay_date(String date) {
    return 'السداد: $date';
  }

  @override
  String get debt_action_remind => 'تذكير';

  @override
  String get debt_action_settle => 'تسوية';

  @override
  String get debt_action_repay => 'سداد';

  @override
  String get debt_action_reopen => 'إعادة فتح';

  @override
  String get debt_empty_filtered_title => 'لا توجد سجلات مطابقة';

  @override
  String get debt_empty_title => 'لا توجد سجلات استدانة أو إقراض بعد';

  @override
  String get debt_empty_filtered_subtitle => 'جرب اختيار فلتر مختلف أعلاه';

  @override
  String get debt_empty_subtitle =>
      'أقرض المال للأصدقاء أو تتبع ما تدين به.\nتتبع المصاريف والدخل التلقائي مدمج!';

  @override
  String get debt_empty_show_all => 'إظهار كل السجلات';

  @override
  String get debt_empty_add_first => 'إضافة أول سجل';

  @override
  String get debt_tab_lent => 'مُقرض';

  @override
  String get debt_tab_borrowed => 'مُقترض';

  @override
  String get debt_sheet_edit_title => 'تعديل سجل المستحقات';

  @override
  String get debt_sheet_new_lent_title => 'سجل إقراض جديد';

  @override
  String get debt_sheet_new_borrow_title => 'سجل اقتراض جديد';

  @override
  String get debt_sheet_lent_sub => 'سجّل الأموال التي أعطيتها لتحصيلها لاحقاً';

  @override
  String get debt_sheet_borrow_sub =>
      'سجّل الأموال التي اقترضتها لسدادها لاحقاً';

  @override
  String get debt_contact_select_title => 'اختر جهة اتصال سابقة';

  @override
  String get debt_contact_search_hint => 'ابحث عن اسم جهة الاتصال...';

  @override
  String get debt_contact_empty => 'لم يتم العثور على جهات اتصال';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سجل مستحق',
      many: '$count سجلاً مستحقاً',
      few: '$count سجلات مستحقة',
      two: 'سجلان مستحقان',
      one: 'سجل مستحق واحد',
      zero: 'لا توجد سجلات مستحقة',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => 'تاريخ السداد';

  @override
  String get debt_date_lent => 'تاريخ الإقراض';

  @override
  String get debt_date_borrowed => 'تاريخ الاقتراض';

  @override
  String get debt_error_enter_valid_amount => 'يرجى إدخال مبلغ صحيح';

  @override
  String get debt_error_enter_contact => 'يرجى إدخال اسم جهة الاتصال';

  @override
  String get debt_snack_updated_offline =>
      'تم تحديث السجل محلياً! (سيتمت المزامنة عند الاتصال)';

  @override
  String get debt_snack_saved_offline =>
      'تم حفظ السجل محلياً! (سيتمت المزامنة عند الاتصال)';

  @override
  String get debt_snack_updated => 'تم تحديث السجل!';

  @override
  String get debt_snack_lent_saved => 'تم حفظ سجل الإقراض!';

  @override
  String get debt_snack_borrow_saved => 'تم حفظ سجل الاقتراض!';

  @override
  String debt_snack_save_failed(String error) {
    return 'فشل الحفظ: $error';
  }

  @override
  String get debt_error_enter_amount => 'أدخل المبلغ';

  @override
  String get debt_error_enter_valid_number => 'أدخل رقماً صحيحاً';

  @override
  String get debt_amount_label => 'المبلغ';

  @override
  String get debt_contact_hint_lent => 'اسم الصديق أو جهة الاتصال';

  @override
  String get debt_contact_hint_borrow => 'اسم المقرض أو جهة الاتصال';

  @override
  String get debt_error_contact_required => 'اسم جهة الاتصال مطلوب';

  @override
  String get debt_contact_recent_label => 'الأخيرة:';

  @override
  String get debt_contact_suggestions_label => 'اقتراحات:';

  @override
  String debt_contact_more_count(int count) {
    return '+$count المزيد';
  }

  @override
  String get debt_timeline_title => 'الجدول الزمني للسداد';

  @override
  String get debt_timeline_overdue => 'متأخر';

  @override
  String debt_timeline_days_remaining(int days) {
    return 'متبقٍ $days يوم';
  }

  @override
  String debt_timeline_in_days(int days) {
    return 'خلال $days يوم';
  }

  @override
  String get debt_quick_3_days => '+3 أيام';

  @override
  String get debt_quick_1_week => '+أسبوع';

  @override
  String get debt_quick_2_weeks => '+أسبوعان';

  @override
  String get debt_quick_1_month => '+شهر';

  @override
  String get debt_urgency_flexible => 'مرن';

  @override
  String get debt_urgency_normal => 'عادي';

  @override
  String get debt_urgency_strict => 'صارم';

  @override
  String get debt_note_hint => 'ملاحظة أو سبب (اختياري)';

  @override
  String get debt_remind_switch_label => 'تذكير في يوم السداد';

  @override
  String get debt_btn_update => 'تحديث السجل';

  @override
  String get debt_btn_save_lent => 'حفظ سجل الإقراض';

  @override
  String get debt_btn_save_borrow => 'حفظ سجل الاقتراض';

  @override
  String debt_reminder_subject(String amount) {
    return 'تذكير ودي بالسداد ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return 'مرحباً $name،\n\nأتمنى أن تكون بخير! مجرد تذكير ودي بشأن مبلغ $amount المستدان بتاريخ $date.\nكما اتفقنا، كان تاريخ السداد المتوقع $dueDate.\n\nيرجى إخباري متى ما كان مناسباً لك للتحويل. شكراً لك!';
  }

  @override
  String debt_snack_share_failed(String error) {
    return 'فشلت مشاركة الرسالة: $error';
  }

  @override
  String get debt_settle_title_lent => 'تسوية المبلغ المُقرض';

  @override
  String get debt_settle_title_borrow => 'تسجيل السداد';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • المتبقي: $remaining';
  }

  @override
  String get debt_settle_prompt_lent => 'كم دفعوا لك؟';

  @override
  String get debt_settle_prompt_borrow => 'كم المبلغ الذي تسدده؟';

  @override
  String get debt_settle_full_chip => 'الكل';

  @override
  String get debt_settle_note_hint =>
      'ملاحظة (اختياري، مثلاً GPay، نقداً، دفعة 1)';

  @override
  String get debt_settle_label_settling => 'التسوية';

  @override
  String get debt_settle_label_fully_settled => '✅ تمت التسوية بالكامل';

  @override
  String get debt_settle_label_remaining => 'المتبقي';

  @override
  String get debt_settle_value_done => 'تم!';

  @override
  String get debt_settle_record_as_income => 'تسجيل كدخل في متتبعك';

  @override
  String get debt_settle_record_as_expense => 'تسجيل كمصروف في متتبعك';

  @override
  String get debt_snack_fully_settled => 'تمت التسوية بالكامل!';

  @override
  String debt_snack_partial_payment(String amount) {
    return 'تم تسجيل دفعة جزئية بقيمة $amount.';
  }

  @override
  String get debt_btn_confirm_full_settlement => 'تأكيد التسوية الكاملة';

  @override
  String get debt_btn_confirm_full_repayment => 'تأكيد السداد الكامل';

  @override
  String get debt_btn_record_partial_settlement => 'تسجيل تسوية جزئية';

  @override
  String get debt_btn_record_partial_repayment => 'تسجيل سداد جزئي';

  @override
  String get debt_snack_reopened => 'تمت إعادة فتح السجل كمعلق';

  @override
  String get debt_detail_title => 'تفاصيل سجل المستحقات';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • أموال مُقرضة';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • أموال مستدانة';
  }

  @override
  String get debt_detail_direction_lent => 'أنت أقرضت (للاستلام)';

  @override
  String get debt_detail_direction_borrowed => 'أنت اقترضت (للدفع)';

  @override
  String get debt_detail_amount_fully_settled => 'تمت التسوية بالكامل';

  @override
  String get debt_detail_amount_remaining => 'الرصيد المتبقي';

  @override
  String get debt_detail_amount_to_receive => 'المبلغ المطلوب استلامه';

  @override
  String get debt_detail_amount_to_repay => 'المبلغ المطلوب سداده';

  @override
  String debt_detail_of_original(String amount) {
    return 'من أصل $amount';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return 'المدفوع: $amount ($percent%)';
  }

  @override
  String get debt_detail_100_repaid => 'تم السداد 100%';

  @override
  String debt_detail_left_amount(String amount) {
    return 'المتبقي: $amount';
  }

  @override
  String get debt_detail_meta_initiated => 'تاريخ البدء';

  @override
  String debt_detail_repaid_on(String date) {
    return 'دُفع في $date';
  }

  @override
  String get debt_detail_settled => 'تمت التسوية';

  @override
  String get debt_detail_due_today => 'مستحق اليوم';

  @override
  String debt_detail_days_overdue(num days) {
    return 'متأخر $days يوم';
  }

  @override
  String debt_detail_in_days(num days) {
    return 'خلال $days يوم';
  }

  @override
  String get debt_detail_notif_active => 'تذكير إشعار تاريخ الاستحقاق مفعّل';

  @override
  String get debt_detail_note_label => 'ملاحظة';

  @override
  String debt_detail_history_title(int count) {
    return 'سجل التسويات ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return 'الإجمالي: +$amount';
  }

  @override
  String get debt_settlement_note_full => 'تسوية كاملة';

  @override
  String get debt_settlement_note_partial => 'دفعة جزئية';

  @override
  String get debt_btn_record_settlement => 'تسجيل تسوية';

  @override
  String get debt_btn_record_repayment => 'تسجيل سداد';

  @override
  String get debt_btn_send_whatsapp => 'إرسال تذكير عبر واتساب';

  @override
  String get debt_btn_reopen => 'إعادة فتح كمستحق معلق';

  @override
  String get debt_status_due_today_caps => 'مستحق اليوم';

  @override
  String debt_status_overdue_days_abs(num days) {
    return 'متأخر بـ $days أيام';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return 'معلق • مستحق خلال $days يوم';
  }

  @override
  String get debt_delete_dialog_title => 'هل تريد حذف السجل؟';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return 'هل أنت متأكد من رغبتك في حذف سجل المستحقات هذا لـ $name ($amount)؟';
  }

  @override
  String get debt_delete_linked_txn =>
      'احذف أيضاً معاملة المصروف/الدخل المرتبطة';

  @override
  String get debt_snack_deleted => 'تم حذف السجل';

  @override
  String get offline_banner_offline => 'أنت غير متصل • تعمل محلياً';

  @override
  String get offline_banner_online => 'عدت متصلاً • جاري مزامنة التغييرات';

  @override
  String get offline_banner_check => 'فحص';

  @override
  String get currency_picker_title_existing => 'اختر دولتك وعملتك';

  @override
  String get currency_picker_title_normal => 'الدولة والعملة';

  @override
  String get currency_picker_note_existing =>
      'يدعم Buddy الآن أكثر من 195 دولة! يرجى تحديد دولتك حتى تتطابق رموز العملات والتتبع التلقائي مع عملتك المحلية. تظل مبالغ المعاملات الحالية كما هي دون تغيير.';

  @override
  String get currency_picker_note_normal =>
      'تغيير العملة يؤدي فقط إلى تحديث رمز العرض وقواعد التتبع التلقائي. لا يتم تحويل مبالغ معاملاتك الحالية.';

  @override
  String get currency_picker_search_hint => 'ابحث عن دولة أو عملة...';

  @override
  String get currency_picker_select_country => 'اختر دولة';

  @override
  String currency_picker_save(String flag, String code) {
    return 'حفظ — $flag $code';
  }

  @override
  String get guest_modal_saved_google =>
      'تم حفظ الحساب باستخدام Google! تم الحفاظ على البيانات.';

  @override
  String get guest_modal_merged_success =>
      'تم الدمج بنجاح! تم حفظ جميع بيانات الضيف.';

  @override
  String get guest_modal_linked_google =>
      'تم ربط الحساب باستخدام Google! تم الحفاظ على البيانات.';

  @override
  String get guest_modal_merged_guest_added =>
      'تم الدمج بنجاح! تمت إضافة بيانات الضيف إلى الحساب.';

  @override
  String get guest_modal_created_success =>
      'تم إنشاء الحساب! تم حفظ جميع بياناتك.';

  @override
  String get guest_modal_signed_in_merged =>
      'تم تسجيل الدخول! تم دمج معاملات الضيف في الحساب.';

  @override
  String get guest_modal_existing_title => 'تم العثور على حساب موجود';

  @override
  String guest_modal_existing_msg(String email) {
    return 'يوجد حساب بالفعل لـ $email. هل ترغب في دمج جميع معاملات الضيف في هذا الحساب؟';
  }

  @override
  String get guest_modal_btn_merge => 'دمج البيانات';

  @override
  String get guest_modal_account_exists_title => 'الحساب موجود بالفعل';

  @override
  String guest_modal_account_exists_msg(String email) {
    return 'هناك حساب مسجل بالفعل لـ $email. هل ترغب في التبديل إلى تسجيل الدخول ودمج بيانات الضيف؟';
  }

  @override
  String get guest_modal_btn_signin_merge => 'تسجيل الدخول والدمج';

  @override
  String get guest_modal_header_save => 'احفظ حسابك';

  @override
  String get guest_modal_sub_preserve => 'احتفظ بجميع معاملاتك بشكل دائم';

  @override
  String get guest_modal_sub_merge => 'ادمج بيانات الضيف في حسابك الحالي';

  @override
  String get guest_modal_google_save => 'الحفظ باستخدام Google';

  @override
  String get guest_modal_google_signin => 'تسجيل الدخول والدمج مع Google';

  @override
  String get guest_modal_divider_save => 'أو احفظ عبر البريد الإلكتروني';

  @override
  String get guest_modal_divider_signin =>
      'أو سجل الدخول عبر البريد الإلكتروني';

  @override
  String get guest_modal_btn_save_account => 'حفظ الحساب';

  @override
  String get guest_modal_btn_signin_merge_data => 'تسجيل الدخول ودمج البيانات';

  @override
  String get guest_modal_loading_saving => 'جاري حفظ الحساب...';

  @override
  String get guest_modal_loading_merging => 'جاري دمج البيانات...';

  @override
  String get guest_modal_hint_password_create =>
      'أنشئ كلمة مرور (6 أحرف على الأقل)';

  @override
  String get guest_modal_hint_password_enter => 'أدخل كلمة مرور حسابك';

  @override
  String get profile_action_loading => 'يرجى الانتظار...';

  @override
  String get profile_action_loading_moment => 'يرجى الانتظار لحظة...';

  @override
  String get profile_member_recent => 'حديثاً';

  @override
  String get profile_section_appearance => 'المظهر';

  @override
  String get profile_section_help => 'المساعدة والدعم';

  @override
  String get profile_rate_playstore => 'قيمنا على متجر Play';

  @override
  String get profile_rate_playstore_sub =>
      'إذا كنت تحب Buddy، يرجى كتابة مراجعة';

  @override
  String get profile_report_bug => 'الإبلاغ عن خطأ';

  @override
  String get profile_request_feature => 'طلب ميزة جديدة';

  @override
  String get profile_buy_chai => 'اشترِ لي شاياً';

  @override
  String get profile_privacy_policy => 'سياسة الخصوصية';

  @override
  String get profile_terms => 'شروط الخدمة';

  @override
  String get profile_section_account => 'الحساب';

  @override
  String get profile_signin_save => 'تسجيل الدخول / حفظ الحساب';

  @override
  String get profile_signin_save_sub => 'احتفظ بجميع بيانات الضيف بشكل دائم';

  @override
  String get profile_logout => 'تسجيل الخروج';

  @override
  String get profile_delete_account => 'حذف الحساب';

  @override
  String get profile_delete_account_sub => 'يحذف جميع بياناتك بشكل دائم';

  @override
  String get profile_guest_banner_title => 'احفظ بيانات الضيف الخاصة بك';

  @override
  String get profile_guest_banner_sub =>
      'سجل الدخول أو أنشئ حساباً للمزامنة بشكل دائم.';

  @override
  String get profile_guest_user => 'مستخدم ضيف';

  @override
  String get profile_add_name => 'أضف اسمك';

  @override
  String get profile_guest_signin_badge => 'تسجيل الدخول';

  @override
  String get profile_guest_tap_save => 'اضغط لتسجيل الدخول وحفظ معاملاتك';

  @override
  String profile_member_since(String date) {
    return 'عضو منذ $date';
  }

  @override
  String get profile_balance_this_month => 'رصيد هذا الشهر';

  @override
  String get profile_income_chip => 'الدخل';

  @override
  String get profile_expenses_chip => 'المصاريف';

  @override
  String get profile_stat_top_category => 'الفئة الأكثر إنفاقاً';

  @override
  String get profile_stat_saved => 'المدخرات';

  @override
  String get profile_stat_transactions => 'المعاملات';

  @override
  String get profile_theme_system => 'تلقائي';

  @override
  String get profile_theme_light => 'فاتح';

  @override
  String get profile_theme_dark => 'داكن';

  @override
  String get profile_name_updated => 'تم تحديث الاسم';

  @override
  String get profile_edit_name_title => 'تعديل الاسم';

  @override
  String get profile_edit_name_sub =>
      'أدخل الاسم الذي ترغب في عرضه في ملفك الشخصي وتقاريرك.';

  @override
  String get profile_edit_name_hint => 'اسمك';

  @override
  String get profile_btn_cancel => 'إلغاء';

  @override
  String get profile_btn_save => 'حفظ';

  @override
  String get profile_logout_guest_title => 'تسجيل الخروج كضيف؟';

  @override
  String get profile_logout_guest_msg =>
      'سيتم حذف جميع معاملاتك وفئاتك وديونك بشكل دائم.\n\nاحفظ حسابك أولاً للحفاظ على جميع بياناتك آمنة!';

  @override
  String get profile_logout_guest_btn_delete => 'تسجيل الخروج والحذف';

  @override
  String get profile_logout_guest_btn_save => 'احفظ الحساب أولاً';

  @override
  String get profile_logout_title => 'هل تريد تسجيل الخروج؟';

  @override
  String get profile_logout_msg =>
      'ستحتاج إلى تسجيل الدخول مرة أخرى للوصول إلى بياناتك.';

  @override
  String get profile_action_clearing_guest => 'جاري مسح بيانات الضيف...';

  @override
  String get profile_action_logging_out => 'جاري تسجيل الخروج...';

  @override
  String get profile_delete_title => 'حذف الحساب؟';

  @override
  String get profile_delete_msg =>
      'سيؤدي هذا إلى حذف حسابك وجميع بياناتك بشكل دائم. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get profile_delete_btn_confirm => 'حذف';

  @override
  String get profile_delete_cannot_undo => 'لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get profile_action_deleting_account => 'جاري حذف الحساب...';

  @override
  String get profile_delete_success => 'تم حذف الحساب بنجاح';

  @override
  String get profile_verify_title => 'مطلوب التحقق';

  @override
  String get profile_verify_msg =>
      'تتطلب Google التحقق من الهوية لحذف حسابك. هل ترغب في التحقق مع Google الآن؟';

  @override
  String get profile_verify_btn_confirm => 'تحقق واحذف';

  @override
  String get profile_verify_cancelled => 'تم إلغاء حذف الحساب.';

  @override
  String get profile_action_verifying_google => 'جاري التحقق من الهوية...';

  @override
  String get profile_verify_google_cancelled =>
      'تم إلغاء التحقق مع Google. لم يتم حذف الحساب.';

  @override
  String get profile_action_verifying_pwd => 'جاري التحقق من كلمة المرور...';

  @override
  String get profile_verify_pwd_incorrect =>
      'كلمة المرور غير صحيحة. لم يتم حذف الحساب.';

  @override
  String get profile_final_confirm_title => 'تأكيد نهائي';

  @override
  String get profile_final_confirm_prefix => 'يرجى كتابة ';

  @override
  String get profile_final_confirm_keyword => 'DELETE';

  @override
  String get profile_final_confirm_suffix =>
      ' أدناه لمسح حسابك وجميع بياناتك بشكل دائم.';

  @override
  String get profile_final_confirm_btn => 'حذف كل شيء';

  @override
  String get profile_pwd_confirm_title => 'تأكيد كلمة المرور';

  @override
  String get profile_pwd_confirm_msg =>
      'يرجى إدخال كلمة مرور حسابك لتفويض الحذف الدائم.';

  @override
  String get profile_pwd_confirm_hint => 'كلمة مرورك';

  @override
  String get profile_pwd_confirm_btn => 'حذف الحساب';

  @override
  String profile_snack_error(String error) {
    return 'خطأ: $error';
  }

  @override
  String get feedback_err_play_store => 'تعذر فتح متجر Google Play';

  @override
  String feedback_info_email_copied(String email) {
    return 'لم يتم العثور على تطبيق بريد. تم نسخ بريد المطور ($email) إلى الحافظة!';
  }

  @override
  String support_snack_copied(String url) {
    return 'تم نسخ رابط الدعم إلى الحافظة: $url';
  }

  @override
  String get support_prompt_title => 'هل تستمتع بـ Buddy؟ ☕';

  @override
  String get support_prompt_msg =>
      'لقد كنت تتبع نفقاتك مع Buddy لأكثر من شهر! 💛\n\nBuddy مجاني تمامًا وخالٍ من الإعلانات. إذا جعل حياتك المالية أسهل، ففكر في شراء شاي للمطور للمساعدة في استمرار تطوير التطبيق!';

  @override
  String get support_prompt_btn_chai => 'اشترِ لي شايًا ☕';

  @override
  String get support_prompt_btn_rate => 'تقييم التطبيق / إرسال ملاحظات';

  @override
  String get support_prompt_btn_later => 'ربما لاحقًا';

  @override
  String legal_err_cannot_open(String label) {
    return 'تعذر فتح $label';
  }

  @override
  String legal_err_opening(String label, String error) {
    return 'خطأ أثناء فتح $label: $error';
  }

  @override
  String get nav_home => 'الرئيسية';

  @override
  String get nav_stats => 'الإحصائيات';

  @override
  String get nav_debts => 'الديون';

  @override
  String get nav_profile => 'الملف الشخصي';

  @override
  String csv_import_err_prefix(String error) {
    return 'خطأ في الاستيراد: $error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return 'فشل الاستيراد: $message';
  }

  @override
  String get csv_import_btn_keep_saved => 'الاحتفاظ بالبيانات المحفوظة';

  @override
  String get csv_import_btn_undo_now => 'التراجع الآن';

  @override
  String csv_import_undo_failed(String error) {
    return 'فشل التراجع: $error';
  }

  @override
  String get csv_import_no_categories_type =>
      'لم يتم العثور على فئات لهذا النوع';

  @override
  String get settings_btn_enable => 'تفعيل';

  @override
  String get notif_action_yes => '✅ نعم، أضف';

  @override
  String get notif_action_no => '❌ لا، تجاهل';

  @override
  String notif_duplicate_big_text(int count) {
    return 'تم العثور على $count معاملة مماثلة في آخر 24 ساعة.\n\nاضغط على \"نعم\" لإضافة هذه المعاملة أو \"لا\" لتجاهلها.';
  }

  @override
  String get notif_duplicate_big_title => '⚠️ معاملة مكررة محتملة';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ هل المعاملة مكررة؟';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) - تم العثور على $count مماثلة';
  }

  @override
  String get notif_added_big_text =>
      'تمت إضافة معاملتك تلقائيًا إلى متتبع النفقات الخاص بك.';

  @override
  String get notif_added_title => '✅ تمت إضافة المعاملة';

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
    return '📅 قادم: $person يدين بمبلغ $amount';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 قادم: أنت مدين بمبلغ $amount إلى $person';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return 'من المقرر أن يسدد $person مبلغ $amount خلال يومين. قد ترغب في إرسال تذكير!';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return 'يحين موعد سدادك لمبلغ $amount إلى $person خلال يومين. خطط مسبقًا!';
  }

  @override
  String get notif_debt_advance_summary => 'مستحق خلال يومين';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 موعد السداد اليوم: $person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 موعد السداد اليوم: $person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return 'من المقرر أن يسدد $person مبلغ $amount اليوم. اضغط للتحقق من التفاصيل!';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return 'اليوم هو تاريخك المحدد لسداد مبلغ $amount إلى $person.';
  }

  @override
  String get notif_debt_due_summary_lend => 'استحقاق سداد المقترض';

  @override
  String get notif_debt_due_summary_borrow => 'استحقاق سداد المقرض';

  @override
  String csv_export_err_prefix(String error) {
    return 'خطأ في التصدير: $error';
  }

  @override
  String get settings_snack_enable_buddy =>
      'قم بتمكين \"Buddy\" في إعدادات الوصول إلى الإشعارات، ثم عد';

  @override
  String get pdf_receipt_income => 'إيصال دخل';

  @override
  String get pdf_receipt_expense => 'إيصال مصروف';

  @override
  String pdf_receipt_number(String shortId) {
    return 'إيصال #$shortId';
  }

  @override
  String get pdf_receipt_total_income => 'إجمالي الدخل المستلم';

  @override
  String get pdf_receipt_total_expense => 'إجمالي المبلغ المدفوع';

  @override
  String get pdf_receipt_verified => '[OK] تم التحقق والتسجيل في بادي';

  @override
  String get pdf_receipt_specs => 'تفاصيل المعاملة';

  @override
  String get pdf_col_category => 'الفئة';

  @override
  String get pdf_col_type => 'نوع المعاملة';

  @override
  String get pdf_col_date => 'تاريخ التسجيل';

  @override
  String get pdf_col_time => 'وقت التسجيل';

  @override
  String get pdf_col_entry_method => 'طريقة الإدخال';

  @override
  String get pdf_col_reference => 'المرجع الداخلي';

  @override
  String get pdf_notes_remarks => 'الملاحظات والتعليقات';

  @override
  String get pdf_kpi_total_income => 'إجمالي الدخل';

  @override
  String get pdf_kpi_total_expense => 'إجمالي المصروفات';

  @override
  String get pdf_kpi_net_balance => 'صافي الرصيد';

  @override
  String get pdf_kpi_savings_rate => 'معدل الادخار';

  @override
  String pdf_itemized_log(int count) {
    return 'سجل المعاملات المفصل ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return 'صفحة $page من $total';
  }

  @override
  String get lang_picker_footer_note =>
      'بعض الترجمات تمت بمساعدة الترجمة الآلية.';

  @override
  String get nav_home_short => 'الرئيسية';

  @override
  String get nav_stats_short => 'إحصائيات';

  @override
  String get nav_debts_short => 'ديون';

  @override
  String get nav_profile_short => 'الملف';

  @override
  String get home_tab_balance_short => 'الرصيد';

  @override
  String get home_tab_income_short => 'دخل';

  @override
  String get home_tab_expense_short => 'مصروف';

  @override
  String get type_income_short => 'دخل';

  @override
  String get type_expense_short => 'مصروف';

  @override
  String get debt_tab_to_receive_short => 'للقبض';

  @override
  String get debt_tab_to_pay_short => 'للدفع';

  @override
  String get debt_tab_lent_short => 'مُعار';

  @override
  String get debt_tab_borrowed_short => 'مُستدان';

  @override
  String get debt_status_all_short => 'الكل';

  @override
  String get debt_status_pending_short => 'معلق';

  @override
  String get debt_status_settled_short => 'مُسدد';

  @override
  String get debt_urgency_flexible_short => 'مرن';

  @override
  String get debt_urgency_normal_short => 'عادي';

  @override
  String get debt_urgency_strict_short => 'صارم';

  @override
  String get common_save_short => 'حفظ';

  @override
  String get common_cancel_short => 'إلغاء';

  @override
  String get common_done_short => 'تم';

  @override
  String get txn_save_expense_short => 'حفظ المصروف';

  @override
  String get txn_save_income_short => 'حفظ الدخل';

  @override
  String get cat_save_button_short => 'حفظ الفئة';

  @override
  String get debt_btn_save_lent_short => 'حفظ السلفة';

  @override
  String get debt_btn_save_borrow_short => 'حفظ الدين';

  @override
  String get debt_btn_record_settlement_short => 'تسجيل التسوية';

  @override
  String get guest_modal_google_save_short => 'حفظ بـ Google';

  @override
  String get guest_modal_btn_save_account_short => 'حفظ الحساب';

  @override
  String get filtered_toggle_today_short => 'اليوم';

  @override
  String get filtered_toggle_this_month_short => 'هذا الشهر';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return 'تمت قراءة $total صفًا: $ready جاهز، $duplicates مكرر، $errors أخطاء، $skipped متخطى';
  }

  @override
  String get csv_import_reconciliation_tap_hint =>
      'اضغط لعرض الصفوف المتخطاة والأسباب';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return 'الصفوف المتخطاة ($count)';
  }

  @override
  String get csv_import_skipped_blank => 'صف فارغ';

  @override
  String get csv_import_skipped_summary => 'صف ملخص أو إجمالي';

  @override
  String get csv_import_skipped_header => 'صف عنوان مكرر';

  @override
  String get csv_import_skipped_preamble => 'سطر ترويسة الكشف';

  @override
  String get csv_import_skipped_transfer => 'تحويل (مستبعد افتراضيًا)';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صفوف بلا فئة وسيتم استيرادها كـ أخرى',
      one: 'صف واحد بلا فئة وسيتم استيراده كـ أخرى',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button => 'حفظ الصفوف المرفوضة';

  @override
  String get csv_import_save_rejected_button_short => 'حفظ المرفوضة';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return 'تم حفظ $count صفًا مرفوضًا في التنزيلات باسم $fileName';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return 'تعامل مع هذه الـ $count صفوف كمصروف';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return '$count كمصروف';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return 'تعامل مع هذه الـ $count صفوف كدخل';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return '$count كدخل';
  }

  @override
  String get csv_import_no_transactions_found =>
      'لم يتم العثور على معاملات في هذا الملف.';

  @override
  String get csv_import_unclosed_quote_banner =>
      'تم اكتشاف علامة اقتباس غير مغلقة. راجع قائمة الأخطاء قبل الاستيراد.';

  @override
  String get csv_import_intro_title => 'استيراد المعاملات';

  @override
  String get csv_import_intro_body =>
      'يعمل مع أي ملف CSV من البنك أو التطبيقات أو تصدير Buddy. لملفات Excel استخدم «حفظ باسم > CSV» أولاً.';

  @override
  String get csv_import_choose_file_btn => 'اختر ملفاً';

  @override
  String get csv_import_download_sample_btn => 'تنزيل ملف نموذجي';

  @override
  String csv_import_sample_saved(String fileName) {
    return 'تم حفظ الملف النموذجي باسم $fileName';
  }

  @override
  String get csv_import_reading_file => 'جارٍ قراءة الملف…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم العثور على $count معاملة',
      many: 'تم العثور على $count معاملة',
      few: 'تم العثور على $count معاملات',
      two: 'تم العثور على معاملتين',
      one: 'تم العثور على معاملة واحدة',
      zero: 'لم يتم العثور على معاملات',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => 'جاهز';

  @override
  String get csv_import_status_attention => 'يحتاج مراجعة';

  @override
  String get csv_import_status_attention_short => 'مراجعة';

  @override
  String get csv_import_status_skipped => 'تم تخطيها';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return 'المكتشف: $delimiter، $dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => 'مفصول بفواصل';

  @override
  String get csv_import_delimiter_word_semicolon => 'مفصول بفاصلة منقوطة';

  @override
  String get csv_import_delimiter_word_tab => 'مفصول بعلامة جدولة';

  @override
  String get csv_import_delimiter_word_pipe => 'مفصول بخط عمودي';

  @override
  String get csv_import_date_word_dmy => 'يوم/شهر/سنة';

  @override
  String get csv_import_date_word_mdy => 'شهر/يوم/سنة';

  @override
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  ) {
    return 'يُقرأ $sample كتاريخ $currentDate. هل تريد التبديل إلى $alternateDate؟';
  }

  @override
  String get csv_import_switch_btn => 'تبديل';

  @override
  String get csv_import_keep_btn => 'إبقاء كما هو';

  @override
  String get csv_import_encoding_tie_question =>
      'تطابق أكثر من ترميز. اختر التنسيق الذي يظهر بوضوح:';

  @override
  String get csv_import_match_title => 'مطابقة الأعمدة';

  @override
  String get csv_import_match_subtitle => 'أخبر Buddy بمحتوى كل عمود في ملفك.';

  @override
  String get csv_import_match_continue => 'المتابعة إلى الملخص';

  @override
  String csv_import_sample_values_label(String examples) {
    return 'أمثلة: $examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return 'هذا العمود هو $role';
  }

  @override
  String get csv_import_preview_top_title => 'معاينة المعاملات';

  @override
  String get csv_import_see_all => 'عرض الكل';

  @override
  String get csv_import_filter_all => 'الكل';

  @override
  String get csv_import_zero_disabled_reason =>
      'لا توجد معاملات جاهزة للاستيراد';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سيتم إنشاء $count فئة جديدة',
      many: 'سيتم إنشاء $count فئة جديدة',
      few: 'سيتم إنشاء $count فئات جديدة',
      two: 'سيتم إنشاء فئتين جديدتين',
      one: 'سيتم إنشاء فئة جديدة واحدة',
      zero: 'تمت مطابقة جميع الفئات',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other => 'وضع غير المطابقة في «أخرى»';

  @override
  String get csv_import_put_all_other_short => 'الكل إلى أخرى';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count موجودة بالفعل (تم تخطيها)',
      many: '$count موجودة بالفعل (تم تخطيها)',
      few: '$count موجودة بالفعل (تم تخطيها)',
      two: 'معاملتان موجودتان بالفعل (تم تخطيهما)',
      one: 'معاملة واحدة موجودة بالفعل (تم تخطيها)',
      zero: 'لا توجد مكررات',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => 'عرض المعاملات';

  @override
  String get csv_import_overflow_not_right => 'القراءة غير صحيحة؟';

  @override
  String get csv_import_advanced_title => 'خيارات متقدمة';

  @override
  String get csv_import_fix_everything => 'إصلاح كل ما يمكنني';

  @override
  String get csv_import_fix_everything_short => 'إصلاح الكل';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: 'تم إصلاح $fixed مشكلة',
      many: 'تم إصلاح $fixed مشكلة',
      few: 'تم إصلاح $fixed مشاكل',
      two: 'تم إصلاح مشكلتين',
      one: 'تم إصلاح مشكلة واحدة',
      zero: 'لم يتم تغيير أي صف',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صف بنوع غير معروف',
      many: '$count صفاً بنوع غير معروف',
      few: '$count صفوف بنوع غير معروف',
      two: 'صفان بنوع غير معروف',
      one: 'صف واحد بنوع غير معروف',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc =>
      'اختر ما إذا كانت هذه الصفوف مصروفات أو دخلاً أو يتم تخطيها.';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صف دخل بمبلغ سالب',
      many: '$count صف دخل بمبلغ سالب',
      few: '$count صفوف دخل بمبلغ سالب',
      two: 'صفا دخل بمبلغ سالب',
      one: 'صف دخل واحد بمبلغ سالب',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc =>
      'الدخل السالب يكون عادةً مصروفاً أو خصماً.';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صف بتاريخ مفقود أو غير صالح',
      many: '$count صفاً بتاريخ مفقود أو غير صالح',
      few: '$count صفوف بتاريخ مفقود أو غير صالح',
      two: 'صفان بتاريخ مفقود أو غير صالح',
      one: 'صف واحد بتاريخ مفقود أو غير صالح',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc =>
      'اختر تاريخاً للجميع، انسخ تاريخ الصف الصالح السابق، أو تخطَّ هذه الصفوف.';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صف بمبلغ غير صالح أو صفر',
      many: '$count صفاً بمبلغ غير صالح أو صفر',
      few: '$count صفوف بمبلغ غير صالح أو صفر',
      two: 'صفان بمبلغ مفقود أو صفر',
      one: 'صف واحد بمبلغ مفقود أو صفر',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc =>
      'لا يمكن تخمين المبلغ بأمان. اضغط على الصف لتعديله أو تخطِّ هذه الصفوف.';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صف بأعمدة إضافية',
      many: '$count صفاً بأعمدة إضافية',
      few: '$count صفوف بأعمدة إضافية',
      two: 'صفان بأعمدة إضافية',
      one: 'صف واحد بأعمدة إضافية',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc =>
      'تنتج الأعمدة الإضافية عادةً عن فواصل داخل الملاحظات.';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صف بعلامة اقتباس غير مغلقة',
      many: '$count صفاً بعلامة اقتباس غير مغلقة',
      few: '$count صفوف بعلامة اقتباس غير مغلقة',
      two: 'صفان بعلامة اقتباس غير مغلقة',
      one: 'صف واحد بعلامة اقتباس غير مغلقة',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc =>
      'قد تؤدي علامة الاقتباس المفتوحة إلى دمج عدة أسطر في صف واحد.';

  @override
  String get csv_import_action_expense => 'مصروف';

  @override
  String get csv_import_action_income => 'دخل';

  @override
  String get csv_import_action_skip_these => 'تخطي هذه';

  @override
  String get csv_import_action_treat_expense => 'معاملة كمصروف';

  @override
  String get csv_import_action_pick_date => 'اختيار تاريخ للجميع';

  @override
  String get csv_import_action_prev_date => 'استخدام تاريخ الصف السابق';

  @override
  String get csv_import_action_merge_note => 'دمج النص الإضافي في الملاحظة';

  @override
  String get csv_import_action_skip_damaged => 'تخطي الجزء التالف';

  @override
  String get csv_import_action_cancel_file => 'إلغاء وإصلاح الملف';

  @override
  String get csv_import_action_keep_skipped => 'إبقاء متخطى';

  @override
  String get csv_import_action_as_expense => 'استيراد كمصروف';

  @override
  String get csv_import_action_as_income => 'استيراد كدخل';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تعديل بسيط',
      many: '$count تعديلاً بسيطاً',
      few: '$count تعديلات بسيطة',
      two: 'تعديلان بسيطان',
      one: 'تعديل بسيط واحد',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تجاهل $count سطر غير معاملة',
      many: 'تم تجاهل $count سطراً غير معاملات',
      few: 'تم تجاهل $count أسطر غير معاملات',
      two: 'تم تجاهل سطرين غير معاملة',
      one: 'تم تجاهل سطر واحد غير معاملة',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => 'تعديل الصف';

  @override
  String get csv_import_edit_save_include => 'حفظ وتضمين';

  @override
  String get csv_import_edit_amount_error => 'أدخل مبلغاً أكبر من 0';

  @override
  String get csv_import_sample_rows_hint => 'اضغط على أي صف للتعديل';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'آخر استيراد: $count معاملة بتاريخ $date',
      many: 'آخر استيراد: $count معاملة بتاريخ $date',
      few: 'آخر استيراد: $count معاملات بتاريخ $date',
      two: 'آخر استيراد: معاملتان بتاريخ $date',
      one: 'آخر استيراد: معاملة واحدة بتاريخ $date',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تغييرات بانتظار المزامنة',
      one: 'تغيير واحد بانتظار المزامنة',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count قيد المزامنة';
  }

  @override
  String get auth_pending_sync_title => 'تغييرات غير مزامنة';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'لم تتم مزامنة $count تغييرات بعد. قد يؤدي تسجيل الخروج إلى فقدانها.',
      one: 'لم تتم مزامنة تغيير واحد بعد. قد يؤدي تسجيل الخروج إلى فقدانه.',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => 'انتظار';

  @override
  String get auth_pending_sync_sign_out_anyway => 'تسجيل الخروج على أي حال';

  @override
  String get auth_pending_sync_delete_anyway => 'المتابعة على أي حال';

  @override
  String get draft_restored_hint => 'تمت استعادة المسودة';

  @override
  String get draft_discard_btn => 'تجاهل';

  @override
  String import_interrupted_title(int saved, int total) {
    return 'تمت مقاطعة الاستيراد: تم حفظ $saved من $total';
  }

  @override
  String get import_interrupted_continue => 'متابعة';

  @override
  String get import_interrupted_undo => 'تراجع';

  @override
  String get import_interrupted_keep => 'الاحتفاظ بما تم حفظه';

  @override
  String get import_limit_disabled_msg =>
      'استيراد CSV غير متاح مؤقتاً. يرجى المحاولة لاحقاً.';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return 'يرجى الانتظار $seconds ثانية قبل بدء استيراد آخر.';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return 'تم بلوغ الحد اليومي للاستيراد ($used/$limit صف). هل تريد حفظ هذه الصفوف كاستيراد معلق للغد؟';
  }

  @override
  String get import_limit_over_cap_title => 'تقسيم الاستيراد الكبير';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return 'يمكن استيراد $allowed من $total صف فقط الآن (المستخدم اليوم $used/$dailyCap). هل تريد استيراد $allowed الآن وحفظ $remaining كاستيراد معلق؟';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return 'استيراد $count الآن';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return 'حفظ معلق ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return 'حصة الاستيراد اليوم: متبقي $remaining من $limit';
  }

  @override
  String settings_pending_import_title(int count) {
    return 'استيراد CSV معلق ($count)';
  }

  @override
  String get settings_pending_import_subtitle =>
      'اضغط للاستئناف أو تجاهل الصفوف المتبقية';

  @override
  String get settings_pending_import_resume => 'استئناف الاستيراد';

  @override
  String get settings_pending_import_discard => 'تجاهل';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return 'يرجى الانتظار $seconds ثانية قبل التصدير مرة أخرى.';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return 'تمت إزالة $deleted عناصر (تعذر حذف $remaining — اضغط تراجع مجدداً لإعادة المحاولة).';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return 'تم بلوغ حد الكتابة السحابي. تم حفظ $saved؛ وتبقى الصفوف المتبقية محفوظة محلياً حتى لا يضيع شيء.';
  }

  @override
  String get windowed_loading_older_transactions =>
      'جارٍ تحميل المعاملات الأقدم...';

  @override
  String get windowed_load_older_error => 'تعذر تحميل المعاملات الأقدم.';

  @override
  String get windowed_retry_btn => 'إعادة المحاولة';

  @override
  String get windowed_search_older_btn => 'البحث في المعاملات الأقدم';

  @override
  String get windowed_search_older_desc =>
      'تحميل المعاملات السابقة للفترة الأخيرة.';

  @override
  String get windowed_full_export_warn_title => 'تصدير السجل الكامل؟';

  @override
  String get windowed_full_export_warn_body =>
      'سيتم تحميل المعاملات الأقدم خارج الفترة الأخيرة مرة واحدة وحفظها على هذا الجهاز.';

  @override
  String get windowed_full_export_confirm_btn => 'تصدير الكل';
}
