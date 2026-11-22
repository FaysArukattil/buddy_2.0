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
  String get settings_import_csv => 'استيراد CSV';

  @override
  String get settings_import_csv_subtitle =>
      'استيراد من Buddy أو Money Lover أو ملف CSV عام';

  @override
  String get csv_import_title => 'استيراد CSV';

  @override
  String get csv_import_empty_file => 'الملف المحدد فارغ.';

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
  String get csv_import_format_buddy => 'Buddy';

  @override
  String get csv_import_format_money_lover => 'Money Lover';

  @override
  String get csv_import_format_generic => 'عام';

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
    return 'تم إلغاء الاستيراد. تم حفظ $count معاملة.';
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
}
