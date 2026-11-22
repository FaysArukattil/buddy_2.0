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
}
