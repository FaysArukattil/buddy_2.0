// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => 'Kaydet';

  @override
  String get common_cancel => 'İptal';

  @override
  String get common_delete => 'Sil';

  @override
  String get common_edit => 'Düzenle';

  @override
  String get common_done => 'Bitti';

  @override
  String get common_ok => 'Tamam';

  @override
  String get common_close => 'Kapat';

  @override
  String get common_add => 'Ekle';

  @override
  String get common_back => 'Geri';

  @override
  String get common_loading => 'Yükleniyor…';

  @override
  String get common_error => 'Bir şeyler ters gitti. Lütfen tekrar deneyin.';

  @override
  String get common_retry => 'Tekrar Dene';

  @override
  String get common_confirm => 'Onayla';

  @override
  String get lang_picker_title => 'Dil seçin';

  @override
  String get lang_picker_subtitle =>
      'Bunu Ayarlar\'dan istediğiniz zaman değiştirebilirsiniz.';

  @override
  String get lang_picker_continue => 'Devam Et';

  @override
  String get settings_language => 'Dil';

  @override
  String get settings_language_subtitle => 'Uygulama görüntüleme dilini seçin';

  @override
  String get settings_title => 'Ayarlar';

  @override
  String get settings_subtitle => 'Buddy\'yi kendi tarzınıza göre özelleştirin';

  @override
  String get settings_chip_autodetect => 'Otomatik algıla';

  @override
  String get settings_chip_on => 'Açık';

  @override
  String get settings_chip_off => 'Kapalı';

  @override
  String get settings_chip_theme => 'Tema';

  @override
  String get settings_section_appearance => 'Görünüm';

  @override
  String get settings_section_currency_region => 'Para birimi & bölge';

  @override
  String get settings_country_currency_title => 'Ülke & para birimi';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol  (yalnızca görünüm — tutarlar dönüştürülmez)';
  }

  @override
  String get settings_non_india_tip_active =>
      'Otomatik takip için banka uygulamanızda işlem bildirimlerini açın. Buddy bunları otomatik olarak algılayacaktır.';

  @override
  String get settings_non_india_tip_pending =>
      'Otomatik algılama ülkeniz için kademeli olarak kullanıma sunuluyor. Şimdilik işlemleri manuel ekleyin — hazır olduğunda etkinleşecektir.';

  @override
  String get settings_section_home_balance => 'Ana sayfa bakiyesi';

  @override
  String get settings_home_balance_debts_title =>
      'Borç alma ve vermeyi dahil et';

  @override
  String get settings_home_balance_debts_sub_on =>
      'Borçlar bakiyenize dahil edilir';

  @override
  String get settings_home_balance_debts_sub_off =>
      'Borçlar ayrı olarak takip edilir';

  @override
  String get settings_section_smart_tracking => 'Akıllı takip';

  @override
  String get settings_smart_tracking_title => 'Banka bildirimlerini takip et';

  @override
  String get settings_smart_tracking_subtitle =>
      'Gelen işlemleri otomatik olarak kaydet';

  @override
  String get settings_battery_optimization_title =>
      'Pil optimizasyonunu devre dışı bırak';

  @override
  String get settings_battery_optimization_subtitle =>
      'Arka planda algılamanın güvenilir çalışmasını sağlar';

  @override
  String get settings_autostart_title =>
      'Otomatik başlatma erişimini etkinleştir';

  @override
  String get settings_autostart_subtitle =>
      'Vivo, Xiaomi, Oppo & Samsung cihazlarda gereklidir';

  @override
  String get settings_snack_auto_detect_enabled =>
      'Otomatik algılama etkinleştirildi!';

  @override
  String get settings_snack_auto_detect_disabled =>
      'Otomatik algılama devre dışı bırakıldı';

  @override
  String settings_snack_error_toggle(String error) {
    return 'Hata: $error';
  }

  @override
  String get settings_section_data => 'Veriler';

  @override
  String get settings_clear_today_title => 'Bugünün verilerini temizle';

  @override
  String get settings_clear_today_subtitle =>
      'Yalnızca bugün kaydedilen kayıtları sil';

  @override
  String get settings_clear_today_dialog_title =>
      'Bugünün Verileri Temizlensin mi?';

  @override
  String get settings_clear_today_dialog_msg =>
      'Bu işlem bugünkü tüm işlemleri silecektir. Bu işlem geri alınamaz.';

  @override
  String settings_snack_deleted_today(int count) {
    return 'Bugünden $count işlem silindi';
  }

  @override
  String get settings_clear_month_title => 'Bu ayı temizle';

  @override
  String get settings_clear_month_subtitle => 'Bu ay kaydedilen kayıtları sil';

  @override
  String get settings_clear_month_dialog_title =>
      'Bu Ayın Verileri Temizlensin mi?';

  @override
  String get settings_clear_month_dialog_msg =>
      'Bu işlem bu ayki tüm işlemleri silecektir. Bu işlem geri alınamaz.';

  @override
  String settings_snack_deleted_month(int count) {
    return 'Bu aydan $count işlem silindi';
  }

  @override
  String get settings_clear_all_title => 'Tüm verileri temizle';

  @override
  String get settings_clear_all_subtitle => 'Tüm işlemleri kalıcı olarak sil';

  @override
  String get settings_clear_all_dialog_title => 'Tüm Veriler Temizlensin mi?';

  @override
  String get settings_clear_all_dialog_msg =>
      'Bu işlem TÜM işlemleri kalıcı olarak silecektir. Bu işlem geri alınamaz.';

  @override
  String get settings_snack_all_data_cleared => 'Tüm veriler temizlendi';

  @override
  String settings_undo_import_failed(String error) {
    return 'Geri alma başarısız oldu: $error';
  }

  @override
  String get settings_section_help_support => 'Yardım & destek';

  @override
  String get settings_rate_play_title => 'Google Play\'de Değerlendirin';

  @override
  String get settings_rate_play_subtitle =>
      'Play Store\'da bir inceleme ve puan paylaşın';

  @override
  String get settings_report_bug_title => 'Hata bildir';

  @override
  String get settings_report_bug_subtitle =>
      'Teşhis bilgilerini doğrudan geliştiriciye e-postayla gönderin';

  @override
  String get settings_request_feature_title => 'Özellik isteğinde bulun';

  @override
  String get settings_request_feature_subtitle =>
      'Buddy\'yi geliştirmek için fikirlerinizi paylaşın';

  @override
  String get settings_buy_chai_title => 'Geliştiriciye bir çay ısmarla ☕';

  @override
  String get settings_buy_chai_subtitle => 'Buddy\'nin gelişimini destekleyin';

  @override
  String get settings_privacy_policy_title => 'Gizlilik politikası';

  @override
  String get settings_privacy_policy_subtitle =>
      'Buddy verilerinizi ve bildirimlerinizi nasıl korur';

  @override
  String get settings_terms_title => 'Hizmet şartları';

  @override
  String get settings_terms_subtitle => 'Uygulama şartları ve koşulları';

  @override
  String get settings_section_account => 'Hesap';

  @override
  String get settings_save_account_title => 'Giriş Yap / Hesabı Kaydet';

  @override
  String get settings_save_account_subtitle =>
      'Tüm misafir verilerinizi kalıcı olarak saklayın';

  @override
  String get settings_sign_out_title => 'Çıkış yap';

  @override
  String get settings_sign_out_subtitle => 'Hesabınızdan güvenle çıkış yapın';

  @override
  String get settings_delete_account_title => 'Hesabı sil';

  @override
  String get settings_delete_account_subtitle =>
      'Hesabı ve bulut verilerini kalıcı olarak kaldırın';

  @override
  String get settings_action_msg_wait => 'Lütfen bekleyin...';

  @override
  String get settings_action_msg_wait_moment => 'Lütfen biraz bekleyin...';

  @override
  String get settings_logout_dialog_title => 'Çıkış Yapılsın mı?';

  @override
  String get settings_logout_dialog_msg =>
      'Verilerinize erişmek için tekrar giriş yapmanız gerekecektir.';

  @override
  String get settings_btn_logout => 'Çıkış Yap';

  @override
  String get settings_action_msg_logging_out => 'Çıkış yapılıyor...';

  @override
  String get settings_delete_account_dialog_title => 'Hesap Silinsin mi?';

  @override
  String get settings_delete_account_dialog_msg =>
      'Bu işlem hesabınızı ve TÜM verilerinizi (işlemler, kategoriler, borçlar, ayarlar) kalıcı olarak silecektir. Bu işlem GERİ ALINAMAZ.';

  @override
  String get settings_action_msg_deleting => 'Hesap siliniyor...';

  @override
  String get settings_snack_account_deleted => 'Hesap başarıyla silindi';

  @override
  String get settings_reauth_dialog_title => 'Doğrulama Gerekli';

  @override
  String get settings_reauth_dialog_msg =>
      'Google, hesabınızı silmek için kimlik doğrulaması gerektirir. Şimdi Google ile doğrulamak ister misiniz?';

  @override
  String get settings_btn_verify_delete => 'Doğrula & Sil';

  @override
  String get settings_snack_deletion_cancelled =>
      'Hesap silme işlemi iptal edildi.';

  @override
  String get settings_action_msg_verifying_identity => 'Kimlik doğrulanıyor...';

  @override
  String get settings_snack_google_cancelled =>
      'Google doğrulaması iptal edildi. Hesap silinmedi.';

  @override
  String get settings_action_msg_verifying_password => 'Şifre doğrulanıyor...';

  @override
  String get settings_snack_incorrect_password =>
      'Hatalı şifre. Hesap silinmedi.';

  @override
  String get settings_btn_cancel => 'İptal';

  @override
  String get settings_btn_delete => 'Sil';

  @override
  String get settings_btn_confirm => 'Onayla';

  @override
  String get settings_type_delete_title => 'Son Onay';

  @override
  String get settings_type_delete_prefix =>
      'Hesabınızı ve tüm verilerinizi kalıcı olarak silmek için lütfen aşağıya ';

  @override
  String get settings_type_delete_keyword => 'SİL';

  @override
  String get settings_type_delete_suffix => ' yazın.';

  @override
  String get settings_type_delete_hint => 'SİL';

  @override
  String get settings_btn_delete_forever => 'Sonsuza Dek Sil';

  @override
  String get settings_password_dialog_title => 'Şifreyi Tekrar Girin';

  @override
  String get settings_password_dialog_msg =>
      'Güvenlik için hesap silme işlemini onaylamak üzere lütfen şifrenizi tekrar girin.';

  @override
  String get settings_password_dialog_hint => 'Şifre';

  @override
  String settings_footer_version(String version) {
    return 'Buddy $version';
  }

  @override
  String get settings_footer_tagline =>
      'Zahmetsiz kişisel finans için tasarlandı';

  @override
  String get settings_export_csv => 'CSV Dışa Aktar';

  @override
  String get settings_export_csv_subtitle =>
      'İşlemleri RFC-4180 uyumlu bir CSV dosyasına aktarın';

  @override
  String get csv_export_title => 'CSV Dışa Aktar';

  @override
  String get csv_export_range_all => 'Tüm zamanlar';

  @override
  String get csv_export_range_this_month => 'Bu ay';

  @override
  String get csv_export_range_custom => 'Özel tarih aralığı';

  @override
  String get csv_export_select_range => 'Tarih aralığı seçin';

  @override
  String get csv_export_empty => 'Dışa aktarılacak işlem bulunamadı';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count işlem dışa aktarıldı',
      one: '1 işlem dışa aktarıldı',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject => 'Buddy İşlemleri Dışa Aktarımı';

  @override
  String csv_export_share_text(int count) {
    return 'Buddy\'den $count işlem dışa aktarıldı';
  }

  @override
  String get csv_export_saved_title => 'İndirilenler\'e Kaydedildi';

  @override
  String csv_export_saved_message(String fileName) {
    return 'İndirilenler klasörüne $fileName olarak kaydedildi';
  }

  @override
  String get common_share => 'Paylaş';

  @override
  String get settings_import_csv => 'CSV dosyasını içe aktar';

  @override
  String get settings_import_csv_subtitle =>
      'Bir CSV dosyasından işlemleri içe aktarın';

  @override
  String get csv_import_title => 'CSV İçe Aktar';

  @override
  String get csv_import_empty_file => 'Seçilen dosya boş.';

  @override
  String get csv_excel_file_unsupported =>
      'Bu bir Excel dosyasıdır. Dosyayı açıp Farklı Kaydet > CSV seçeneğini kullanın, ardından CSV\'yi içe aktarın.';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return 'Dosya $count satır içeriyor; bu miktar güvenli sınır olan $max satırı aşıyor.';
  }

  @override
  String get csv_import_format => 'Biçim';

  @override
  String get csv_import_encoding => 'Kodlama';

  @override
  String get csv_import_delimiter => 'Ayırıcı';

  @override
  String get csv_import_date_format => 'Tarih biçimi';

  @override
  String get csv_import_format_autodetect => 'Otomatik algıla';

  @override
  String get csv_import_format_buddy => 'Buddy dışa aktarımı';

  @override
  String get csv_import_format_other => 'Diğer CSV dosyası';

  @override
  String get csv_import_format_generic => 'Diğer CSV dosyası';

  @override
  String get csv_import_delimiter_comma => 'Virgül (,)';

  @override
  String get csv_import_delimiter_semicolon => 'Noktalı virgül (;)';

  @override
  String get csv_import_delimiter_tab => 'Sekme';

  @override
  String get csv_import_delimiter_pipe => 'Dikey çizgi (|)';

  @override
  String get csv_import_date_auto => 'Otomatik';

  @override
  String get csv_import_date_day_first => 'GG/AA/YYYY';

  @override
  String get csv_import_date_month_first => 'AA/GG/YYYY';

  @override
  String get csv_import_encoding_utf8 => 'UTF-8';

  @override
  String get csv_import_encoding_windows1256 => 'Windows-1256 (Arapça)';

  @override
  String get csv_import_encoding_windows1252 => 'Windows-1252 (Batı)';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hazır',
      one: '1 hazır',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yinelenen',
      one: '1 yinelenen',
    );
    return '$_temp0';
  }

  @override
  String csv_import_errors_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hata',
      one: '1 hata',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transfer atlandı',
      one: '1 transfer atlandı',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return 'Atlanan yinelenenler ($count)';
  }

  @override
  String get csv_import_duplicates_toggle => 'Yinelenenleri yine de içe aktar';

  @override
  String csv_import_transfers_title(int count) {
    return 'Atlanan transferler ($count)';
  }

  @override
  String get csv_import_transfers_toggle => 'Transferleri yine de içe aktar';

  @override
  String csv_import_errors_title(int count) {
    return 'Hatalı satırlar ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return 'Önizleme ($total satırdan ilk $shown satır)';
  }

  @override
  String get csv_import_category_mapping_title => 'Kategori Eşleme';

  @override
  String get csv_import_category_mapping_button => 'Kategorileri Eşle';

  @override
  String get csv_import_category_mapping_subtitle =>
      'Kaynak kategorileri Buddy kategorileriyle eşleyin';

  @override
  String get csv_import_column_mapping_title => 'Sütun Eşleme';

  @override
  String get csv_import_change_columns_button => 'Sütunları değiştir';

  @override
  String get csv_import_column_col_date => 'Tarih';

  @override
  String get csv_import_column_col_time => 'Saat';

  @override
  String get csv_import_column_col_amount => 'Tutar';

  @override
  String get csv_import_column_col_income => 'Gelir tutarı';

  @override
  String get csv_import_column_col_expense => 'Gider tutarı';

  @override
  String get csv_import_column_col_type => 'Tür';

  @override
  String get csv_import_column_col_category => 'Kategori';

  @override
  String get csv_import_column_col_note => 'Not';

  @override
  String get csv_import_column_col_wallet => 'Cüzdan / Hesap (yoksayılır)';

  @override
  String get csv_import_column_col_currency => 'Para Birimi (yoksayılır)';

  @override
  String get csv_import_column_col_ignore => 'Yoksay';

  @override
  String get csv_import_column_apply => 'Sütun eşlemesini uygula';

  @override
  String get csv_import_column_required_error =>
      'Lütfen Tarih ve Tutar (veya ayrı Gelir/Gider) sütunlarını seçin';

  @override
  String csv_import_writes_count(int count) {
    return 'Yapılacak yazma işlemleri: $count';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count İşlemi İçe Aktar',
      one: '1 İşlemi İçe Aktar',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_preview_mode_notice =>
      'İçe aktarma önizleme modu (Aşama B2). Hiçbir veri yazılmadı.';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return 'Bu dosya $count cüzdan/hesap içeriyor. Tüm işlemler tek Buddy hesabınıza aktarılacaktır.';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return 'Bu dosya $count para birimi içeriyor. Tüm işlemler geçerli para biriminizle içe aktarılacaktır.';
  }

  @override
  String csv_import_row_number(int number) {
    return 'Satır $number';
  }

  @override
  String get csv_import_cat_mapping_expense_section => 'Gider Kategorileri';

  @override
  String get csv_import_cat_mapping_income_section => 'Gelir Kategorileri';

  @override
  String csv_import_cat_create_new(String name) {
    return 'Yeni \"$name\" oluştur';
  }

  @override
  String get csv_import_cat_status_exact => 'Tam Eşleşme';

  @override
  String get csv_import_cat_status_alias => 'Eşleşti';

  @override
  String get csv_import_cat_status_unmatched => 'Eşleşmedi';

  @override
  String get settings_undo_import => 'İçe Aktarmayı Geri Al';

  @override
  String get settings_undo_import_subtitle =>
      'Son CSV içe aktarmalarını geri alın ve aktarılan işlemleri kaldırın';

  @override
  String get csv_import_progress_title => 'İşlemler İçe Aktarılıyor';

  @override
  String csv_import_progress_status(int completed, int total) {
    return '$total işlemden $completed tanesi içe aktarılıyor...';
  }

  @override
  String get csv_import_progress_offline =>
      'Bu cihaza kaydedildi, çevrimiçi olunduğunda senkronize edilecek';

  @override
  String get csv_import_cancel_button => 'İptal';

  @override
  String get csv_import_cancel_confirm_title => 'İçe Aktarma İptal Edilsin mi?';

  @override
  String get csv_import_cancel_confirm_message =>
      'İçe aktarmayı durdurmak istediğinizden emin misiniz? Önceden kaydedilmiş tüm işlemler hesabınızda kalacak ve geri alınabilecektir.';

  @override
  String get csv_import_cancel_confirm_yes => 'İçe Aktarmayı İptal Et';

  @override
  String get csv_import_cancel_confirm_no => 'İçe Aktarmaya Devam Et';

  @override
  String get csv_import_success_title => 'İçe Aktarma Tamamlandı';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count işlem',
      one: '1 işlem',
    );
    return 'Başarıyla içe aktarıldı: $_temp0';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count işlem yerel olarak kaydedildi. Çevrimiçi olunduğunda senkronize edilecek.',
      one:
          '1 işlem yerel olarak kaydedildi. Çevrimiçi olunduğunda senkronize edilecek.',
    );
    return '$_temp0';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'İçe aktarma iptal edildi. $count işlem kaydedildi.',
      one: 'İçe aktarma iptal edildi. 1 işlem kaydedildi.',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_undo_action => 'Geri Al';

  @override
  String get csv_import_undo_title => 'İçe Aktarmayı Geri Al';

  @override
  String get csv_import_undo_confirm_title =>
      'İçe Aktarılan İşlemler Silinsin mi?';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return '$date tarihinde içe aktarılan $count işlemi silmek istediğinizden emin misiniz? Bunlar üzerinde yapılan tüm düzenlemeler de kalıcı olarak silinecektir.';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return 'Bu içe aktarma sırasında oluşturulan kullanılmayan kategorileri de sil ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'İçe aktarılan $count işlem başarıyla silindi',
      one: 'İçe aktarılan 1 işlem başarıyla silindi',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_undo_already_undone =>
      'Bu içe aktarma grubu zaten geri alındı';

  @override
  String get csv_import_no_batches_to_undo =>
      'Geri alınabilecek yakın tarihli içe aktarma yok';

  @override
  String get csv_import_select_batch_to_undo =>
      'Geri Alınacak İçe Aktarmayı Seçin';

  @override
  String get csv_import_quota_warning =>
      'Büyük içe aktarmalar önemli miktarda günlük Firebase kotası tüketebilir';

  @override
  String get common_skip => 'Atla';

  @override
  String get common_continue => 'Devam Et';

  @override
  String get common_now => 'şimdi';

  @override
  String get common_just_now => 'Az önce';

  @override
  String get common_not_now => 'Şimdi Değil';

  @override
  String get auth_already_have_account => 'Zaten bir hesabınız var mı?  ';

  @override
  String get auth_sign_in => 'Giriş yap';

  @override
  String get onboarding_step0_headline => 'Dilinizi seçin';

  @override
  String get onboarding_step0_body =>
      'Bunu Ayarlar\'dan istediğiniz zaman değiştirebilirsiniz.';

  @override
  String get onboarding_step1_headline =>
      'Nerede yaşıyorsunuz?\nPara biriminizi seçin.';

  @override
  String get onboarding_step1_body =>
      'Otomatik takip ve para simgeleri ülkenize özel olarak ayarlanacaktır.';

  @override
  String get onboarding_step2_headline =>
      'Harcamalarınız\nkendi kendini kaydeder.';

  @override
  String get onboarding_step2_body =>
      'Her zamanki gibi herhangi bir banka veya cüzdanla ödeme yapın. Buddy ödeme bildirimini yakalar ve sizin için kaydeder.';

  @override
  String get onboarding_step3_headline => 'OTP şifrelerinizi\nasla okumayız.';

  @override
  String get onboarding_step3_body =>
      'Bildirimler telefonunuzda filtrelenir. Banka OTP\'leri ve kişisel sohbetler yoksayılır.';

  @override
  String onboarding_step4_headline(String symbol) {
    return 'Tüm profesyonel araçlar.\nSonsuza dek ${symbol}0.';
  }

  @override
  String get onboarding_step4_body =>
      'Isı haritaları, kategori analizleri ve arkadaş borç takibi ilk günden itibaren açık.';

  @override
  String get onboarding_step4_cta => 'Ücretsiz takibe başla';

  @override
  String get onboarding_footer_free_forever =>
      'Sonsuza dek ücretsiz. Reklamsız. Gizlilik odaklı.';

  @override
  String get onboarding_permission_title => 'Bildirim erişimine izin verin';

  @override
  String get onboarding_permission_body =>
      'Buddy, harcamaları sizin için kaydetmek amacıyla telefonunuzdaki banka ve UPI ödeme bildirimlerini okur. OTP\'ler ve kişisel sohbetler yoksayılır ve bunu Ayarlar\'dan istediğiniz zaman kapatabilirsiniz.';

  @override
  String get onboarding_permission_allow => 'İzin ver ve devam et';

  @override
  String get onboarding_stage_bank_alert => 'Banka bildirimi';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return '$channel ile $merchant adlı iş yerine $amount ödendi';
  }

  @override
  String get onboarding_categorized_and_logged =>
      'Kategorize edildi ve kaydedildi';

  @override
  String get onboarding_reading_alert => 'Bildirim okunuyor…';

  @override
  String get onboarding_filter_active_title => 'Cihaz içi filtre etkin';

  @override
  String get onboarding_filter_active_subtitle =>
      'Yalnızca ödeme bildirimleri kullanılır. Başka hiçbir şey kullanılmaz.';

  @override
  String get onboarding_sample_otp_title => 'Giriş OTP şifreniz: 482910';

  @override
  String get onboarding_sample_otp_sub => 'OTP ve şifre SMS\'i';

  @override
  String get onboarding_badge_ignored => 'YOKSAYILDI';

  @override
  String get onboarding_sample_chat_title =>
      'Selam, öğle yemeğinde buluşuyor muyuz?';

  @override
  String get onboarding_sample_chat_sub => 'Kişisel sohbet';

  @override
  String get onboarding_sample_bank_sub => 'Doğrulanmış banka işlem bildirimi';

  @override
  String get onboarding_badge_logged => 'KAYDEDİLDİ';

  @override
  String get onboarding_tab_heatmaps => 'Isı Haritaları';

  @override
  String get onboarding_tab_borrow_lend => 'Borç Alma & Verme';

  @override
  String get onboarding_tab_categories => 'Kategoriler';

  @override
  String onboarding_heatmap_title(String month) {
    return '$month harcama ısı haritası';
  }

  @override
  String get onboarding_heatmap_daily_avg => 'Günlük ort.';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return 'Zirve ($monthShort 5)';
  }

  @override
  String get onboarding_debt_tracker_title => 'Borç Alma & Verme Takipçisi';

  @override
  String get onboarding_sample_debt_sub => 'Verilen Borç • Akşam yemeği hesabı';

  @override
  String get onboarding_sample_debt_due => '3 gün kaldı';

  @override
  String get onboarding_sample_debt_settle => 'Tek Dokunuşla Kapat';

  @override
  String get onboarding_top_categories_title => 'En Çok Harcanan Kategoriler';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return 'Toplam $symbol$amount';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return 'Toplamın %$pct\'si • $count işlem';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return 'Sonsuza dek ${symbol}0';
  }

  @override
  String get onboarding_no_subscriptions => 'Abonelik yok. Reklam yok.';

  @override
  String get onboarding_pro_unlocked =>
      'Tüm profesyonel özellikler ilk günden itibaren açık.';

  @override
  String get onboarding_country_title =>
      'Nerede yaşıyorsunuz?\nPara biriminizi seçin.';

  @override
  String get onboarding_country_search_hint =>
      '195+ ülke veya para birimi arayın...';

  @override
  String get onboarding_country_no_match => 'Eşleşen ülke bulunamadı';

  @override
  String get onboarding_country_no_match_hint =>
      'Yukarıdaki etiketlerde \"Diğer\" seçeneğine dokunun veya yazımı kontrol edin';

  @override
  String onboarding_country_private_badge(String symbol) {
    return '%100 Gizli • Banka Girişi Yok • Sonsuza Dek ${symbol}0';
  }

  @override
  String get onboarding_pride_title_in =>
      'Hindistan İçin Özel Olarak Ayarlandı 🇮🇳';

  @override
  String get onboarding_pride_title_ae => 'BAE İçin Optimize Edildi 🇦🇪';

  @override
  String get onboarding_pride_title_us =>
      'Amerika Birleşik Devletleri İçin Geliştirildi 🇺🇸';

  @override
  String get onboarding_pride_title_gb =>
      'Birleşik Krallık İçin Ayarlandı 🇬🇧';

  @override
  String get onboarding_pride_title_sa =>
      'Suudi Arabistan İçin Özel Olarak Geliştirildi 🇸🇦';

  @override
  String get onboarding_pride_title_ca => 'Kanada İçin Ayarlandı 🇨🇦';

  @override
  String get onboarding_pride_title_au =>
      'Avustralya İçin Optimize Edildi 🇦🇺';

  @override
  String get onboarding_pride_title_sg => 'Singapur İçin Ayarlandı 🇸🇬';

  @override
  String get onboarding_pride_title_pk => 'Pakistan İçin Ayarlandı 🇵🇰';

  @override
  String get onboarding_pride_title_bd => 'Bangladeş İçin Ayarlandı 🇧🇩';

  @override
  String get onboarding_pride_title_ng => 'Nijerya İçin Ayarlandı 🇳🇬';

  @override
  String get onboarding_pride_title_ke => 'Kenya İçin Ayarlandı 🇰🇪';

  @override
  String get onboarding_pride_title_de => 'Almanya İçin Optimize Edildi 🇩🇪';

  @override
  String get onboarding_pride_title_fr => 'Fransa İçin Optimize Edildi 🇫🇷';

  @override
  String get onboarding_pride_title_jp => 'Japonya İçin Ayarlandı 🇯🇵';

  @override
  String get onboarding_pride_title_br => 'Brezilya İçin Ayarlandı 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return '$name $flag için ayarlandı';
  }

  @override
  String get onboarding_pride_sub_in =>
      'UPI ve 40\'tan fazla Hint bankasını ₹ (INR) cinsinden otomatik algılar';

  @override
  String get onboarding_pride_sub_ae =>
      'ENBD, ADCB, FAB ve kartları AED cinsinden otomatik algılar';

  @override
  String get onboarding_pride_sub_us =>
      'Chase, BoA, Amex ve Apple Pay\'i \$ cinsinden otomatik algılar';

  @override
  String get onboarding_pride_sub_gb =>
      'Monzo, Barclays, Revolut ve kartları £ cinsinden otomatik algılar';

  @override
  String get onboarding_pride_sub_sa =>
      'Al Rajhi, SNB, Riyad ve mada\'yı SAR cinsinden otomatik algılar';

  @override
  String get onboarding_pride_sub_ca =>
      'RBC, TD, Scotiabank ve Interac\'i CA\$ cinsinden otomatik algılar';

  @override
  String get onboarding_pride_sub_au =>
      'CommBank, ANZ, NAB ve kartları A\$ cinsinden otomatik algılar';

  @override
  String get onboarding_pride_sub_sg =>
      'DBS, OCBC, UOB ve PayNow\'ı S\$ cinsinden otomatik algılar';

  @override
  String get onboarding_pride_sub_pk =>
      'HBL, Meezan, Raast ve JazzCash\'i Rs cinsinden otomatik algılar';

  @override
  String get onboarding_pride_sub_bd =>
      'bKash, Nagad ve yerel bankaları ৳ cinsinden otomatik algılar';

  @override
  String get onboarding_pride_sub_ng =>
      'GTBank, Access, Zenith ve transferleri ₦ cinsinden otomatik algılar';

  @override
  String get onboarding_pride_sub_ke =>
      'M-PESA ve Kenya banka bildirimlerini KSh cinsinden otomatik algılar';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return '$symbol ($code) cinsinden %100 cihaz üzerinde gizli takip';
  }

  @override
  String get category_food_and_dining => 'Yiyecek & İçecek';

  @override
  String get category_groceries => 'Market';

  @override
  String get category_transport => 'Ulaşım';

  @override
  String get category_fuel => 'Yakıt';

  @override
  String get category_gym_and_fitness => 'Spor & Fitness';

  @override
  String get category_medical => 'Sağlık';

  @override
  String get category_education => 'Eğitim';

  @override
  String get category_rent => 'Kira';

  @override
  String get category_bills_and_utilities => 'Faturalar & Hizmetler';

  @override
  String get category_recharge => 'Mobil Yükleme';

  @override
  String get category_coffee => 'Kahve';

  @override
  String get category_travel => 'Seyahat';

  @override
  String get category_party => 'Eğlence';

  @override
  String get category_gifts_and_charity => 'Hediyeler & Bağış';

  @override
  String get category_subscriptions => 'Abonelikler';

  @override
  String get category_local_food => 'Yerel Yemekler';

  @override
  String get category_wifi => 'Wi-Fi';

  @override
  String get category_lending => 'Borç Verme';

  @override
  String get category_salary => 'Maaş';

  @override
  String get category_freelance => 'Serbest Çalışma';

  @override
  String get category_business => 'İş';

  @override
  String get category_investment => 'Yatırım';

  @override
  String get category_interest => 'Faiz';

  @override
  String get category_refund => 'İade';

  @override
  String get category_gift => 'Hediye';

  @override
  String get category_cashback => 'Nakit İade';

  @override
  String get category_rental_income => 'Kira Geliri';

  @override
  String get category_borrowing => 'Borç Alma';

  @override
  String get category_other => 'Diğer';

  @override
  String get type_income => 'Gelir';

  @override
  String get type_expense => 'Gider';

  @override
  String onboarding_step_indicator(int current, int total) {
    return 'Adım $current / $total';
  }

  @override
  String get auth_sign_in_button => 'Giriş Yap';

  @override
  String get auth_create_account => 'Hesap Oluştur';

  @override
  String get auth_no_internet =>
      'İnternet bağlantısı yok. Lütfen ağınızı kontrol edin.';

  @override
  String get auth_login_success => 'Başarıyla giriş yapıldı!';

  @override
  String get auth_google_success => 'Google ile başarıyla giriş yapıldı!';

  @override
  String get auth_sign_in_cancelled => 'Giriş iptal edildi';

  @override
  String get auth_guest_success => 'Misafir olarak devam ediliyor';

  @override
  String get auth_enter_email_first =>
      'Önce yukarıdaki kutuya e-posta adresinizi girin';

  @override
  String get auth_password_reset_sent =>
      'Şifre sıfırlama bağlantısı gönderildi! Gelen kutunuzu kontrol edin.';

  @override
  String get auth_welcome_back => 'Tekrar hoş geldiniz';

  @override
  String get auth_sign_in_subtitle => 'Buddy hesabınıza giriş yapın';

  @override
  String get auth_label_email_address => 'E-POSTA ADRESİ';

  @override
  String get auth_hint_email => 'E-postanızı girin ';

  @override
  String get auth_error_enter_email => 'Lütfen e-postanızı girin';

  @override
  String get auth_error_valid_email => 'Geçerli bir e-posta adresi girin';

  @override
  String get auth_label_password => 'ŞİFRE';

  @override
  String get auth_hint_password => 'Şifrenizi girin';

  @override
  String get auth_error_enter_password => 'Lütfen şifrenizi girin';

  @override
  String get auth_error_password_min_length =>
      'Şifre en az 6 karakter olmalıdır';

  @override
  String get auth_forgot_password => 'Şifrenizi mi unuttunuz?';

  @override
  String get auth_signing_in => 'Giriş yapılıyor...';

  @override
  String get auth_or_continue_with => 'VEYA ŞUNUNLA DEVAM EDİN';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => 'Misafir';

  @override
  String get auth_dont_have_account => 'Hesabınız yok mu? ';

  @override
  String get auth_signup_success => 'Hesap başarıyla oluşturuldu!';

  @override
  String get auth_signup_subtitle =>
      'Paranızı zahmetsizce takip etmeye başlayın';

  @override
  String get auth_label_full_name => 'AD SOYAD';

  @override
  String get auth_hint_full_name => 'Adınızı ve soyadınızı girin';

  @override
  String get auth_error_enter_name => 'Lütfen adınızı girin';

  @override
  String get auth_error_name_min_length => 'Ad en az 2 karakter olmalıdır';

  @override
  String get auth_hint_email_example => 'ad@example.com';

  @override
  String get auth_hint_password_min => 'En az 6 karakter';

  @override
  String get auth_error_enter_password_signup => 'Lütfen bir şifre girin';

  @override
  String get auth_label_confirm_password => 'ŞİFREYİ ONAYLA';

  @override
  String get auth_hint_confirm_password => 'Şifrenizi tekrar girin';

  @override
  String get auth_error_confirm_password => 'Lütfen şifrenizi onaylayın';

  @override
  String get auth_error_passwords_do_not_match => 'Şifreler eşleşmiyor';

  @override
  String get auth_creating_account => 'Hesap Oluşturuluyor...';

  @override
  String get common_or => 'VEYA';

  @override
  String get auth_continue_with_google => 'Google ile Devam Et';

  @override
  String get auth_already_have_account_prompt => 'Zaten bir hesabınız var mı? ';

  @override
  String get auth_explore_as_guest => 'Giriş yapmadan Misafir olarak keşfedin';

  @override
  String get auth_password_weak => 'Zayıf (8+ karakter ve rakam kullanın)';

  @override
  String get auth_password_good => 'İyi şifre';

  @override
  String get auth_password_strong => 'Güçlü şifre';

  @override
  String get auth_password_min_chars => 'En az 6 karakter';

  @override
  String get auth_trust_encryption =>
      '256-bit AES şifreleme  •  Önce çevrimdışı  •  Gizli';

  @override
  String get auth_trust_consent =>
      'Finansal verileriniz izniniz olmadan cihazınızdan asla ayrılmaz.';

  @override
  String get date_today => 'Bugün';

  @override
  String get date_yesterday => 'Dün';

  @override
  String get home_greeting_morning => 'Günaydın,';

  @override
  String get home_greeting_afternoon => 'Tünaydın,';

  @override
  String get home_greeting_evening => 'İyi akşamlar,';

  @override
  String get home_balance_label => 'Bakiye';

  @override
  String get home_monthly_income_label => 'Aylık Gelir';

  @override
  String get home_monthly_expenses_label => 'Aylık Giderler';

  @override
  String get home_tab_balance => 'Bakiye';

  @override
  String get home_tab_income => 'Gelir';

  @override
  String get home_tab_expense => 'Gider';

  @override
  String get home_badge_net_available => 'Net Kullanılabilir';

  @override
  String get home_badge_deficit => 'Bu ay açık';

  @override
  String get home_badge_received => 'Bu ay toplam alınan';

  @override
  String get home_badge_spent => 'Bu ay toplam harcanan';

  @override
  String get home_badge_debts_excluded => 'Borçlar Hariç';

  @override
  String get home_header_recent_income => 'Son Gelirler';

  @override
  String get home_header_recent_expenses => 'Son Giderler';

  @override
  String get home_header_recent_transactions => 'Son İşlemler';

  @override
  String get home_header_history => 'Geçmiş';

  @override
  String get home_empty_income_title => 'Gelir işlemi yok';

  @override
  String get home_empty_expenses_title => 'Gider işlemi yok';

  @override
  String get home_empty_transactions_title => 'Henüz işlem yok';

  @override
  String get home_empty_income_sub => 'Bir gelir işlemi eklemek için dokunun';

  @override
  String get home_empty_expenses_sub => 'Bir gider işlemi eklemek için dokunun';

  @override
  String get home_empty_transactions_sub =>
      'Başlamak için ilk işleminizi kaydedin';

  @override
  String get home_cta_view_all_income => 'Geçmişte tüm gelirleri gör';

  @override
  String get home_cta_view_all_expenses => 'Geçmişte tüm giderleri gör';

  @override
  String get home_cta_view_all_transactions => 'Geçmişte tüm işlemleri gör';

  @override
  String get home_prompt_active_snackbar =>
      'Otomatik takip aktif! Banka ve UPI SMS\'leri otomatik olarak kaydedilecektir.';

  @override
  String get home_prompt_title => 'Harcamalarınızı otomatik olarak takip edin';

  @override
  String get home_prompt_desc =>
      'Buddy, banka ve UPI bildirimlerini güvenli bir şekilde okuyarak harcamalarınızı otomatik olarak takip edebilir, böylece bunları asla manuel olarak kaydetmek zorunda kalmazsınız.';

  @override
  String get home_prompt_f1_title => 'Anında & Zahmetsiz';

  @override
  String get home_prompt_f1_desc =>
      'GPay, PhonePe, Paytm ve SMS\'lerden harcamaları otomatik kaydeder';

  @override
  String get home_prompt_f2_title => '%100 Gizli & Cihaz Üzerinde';

  @override
  String get home_prompt_f2_desc =>
      'Bildirimler yerel olarak okunur. Hiçbir SMS verisi cihazınızdan asla ayrılmaz';

  @override
  String get home_prompt_f3_title => 'İstediğiniz Zaman Tam Kontrol';

  @override
  String get home_prompt_f3_desc =>
      'Ayarlar\'dan istediğiniz zaman duraklatın veya kapatın';

  @override
  String get home_prompt_enable_snackbar =>
      'Otomatik takibi başlatmak için Bildirim Erişimi ayarlarında \"Buddy\"yi etkinleştirin!';

  @override
  String get home_prompt_btn_turn_on => 'Otomatik Takibi Aç';

  @override
  String get home_prompt_btn_maybe_later => 'Belki Daha Sonra';

  @override
  String get txn_edit_title => 'İşlemi Düzenle';

  @override
  String get txn_new_title => 'Yeni İşlem';

  @override
  String get txn_record_expense_subtitle => 'Yaptığınız bir gideri kaydedin';

  @override
  String get txn_record_income_subtitle => 'Aldığınız bir geliri kaydedin';

  @override
  String get txn_amount_label => 'Tutar';

  @override
  String get txn_category_label => 'Kategori';

  @override
  String get txn_note_optional_label => 'Not (isteğe bağlı)';

  @override
  String get txn_date_label => 'Tarih';

  @override
  String get txn_note_hint => 'örn. Arkadaşlar ile öğle yemeği, Market...';

  @override
  String txn_view_all_categories(int count) {
    return 'Tümünü Gör ($count)';
  }

  @override
  String txn_more_count(int count) {
    return 'Daha Fazla ($count)';
  }

  @override
  String get txn_category_selected => 'Seçildi';

  @override
  String get txn_more_categories => 'Daha Fazla Kategori';

  @override
  String txn_more_options_count(int count) {
    return '+$count seçenek daha';
  }

  @override
  String get txn_view_all_category_options => 'Tüm kategori seçeneklerini gör';

  @override
  String get txn_expense_categories_title => 'Gider Kategorileri';

  @override
  String get txn_income_categories_title => 'Gelir Kategorileri';

  @override
  String txn_categories_available(int count) {
    return '$count kategori mevcut';
  }

  @override
  String get txn_search_categories_hint => 'Kategorilerde ara...';

  @override
  String get txn_no_categories_found => 'Kategori bulunamadı';

  @override
  String get txn_delete_category_title => 'Kategori Silinsin mi?';

  @override
  String txn_delete_category_confirm(String name) {
    return '\"$name\" kategorisini silmek istediğinizden emin misiniz?\n\nBu kategoriye ait mevcut işlemler bozulmadan kalacak, ancak bu kategori listenizden kaldırılacaktır.';
  }

  @override
  String txn_category_deleted(String name) {
    return '\"$name\" kategorisi silindi';
  }

  @override
  String txn_delete_category_error(String error) {
    return 'Kategori silinemedi: $error';
  }

  @override
  String get txn_update_expense => 'Gideri Güncelle';

  @override
  String get txn_update_income => 'Geliri Güncelle';

  @override
  String get txn_save_expense => 'Gideri Kaydet';

  @override
  String get txn_save_income => 'Geliri Kaydet';

  @override
  String get txn_error_enter_amount => 'Lütfen bir tutar girin';

  @override
  String get txn_error_valid_amount => 'Lütfen geçerli bir tutar girin';

  @override
  String get txn_error_select_category => 'Lütfen bir kategori seçin';

  @override
  String get txn_updated_online => 'İşlem güncellendi!';

  @override
  String get txn_updated_offline =>
      'İşlem yerel olarak güncellendi! (Çevrimiçi olunduğunda senkronize edilecek)';

  @override
  String get txn_saved_online => 'İşlem kaydedildi!';

  @override
  String get txn_saved_offline =>
      'İşlem yerel olarak kaydedildi! (Çevrimiçi olunduğunda senkronize edilecek)';

  @override
  String get txn_save_failed =>
      'Kaydetme başarısız oldu. Lütfen tekrar deneyin.';

  @override
  String get cat_create_title => 'Kategori Oluştur';

  @override
  String get cat_add_custom_expense => 'Özel bir gider kategorisi ekleyin';

  @override
  String get cat_add_custom_income => 'Özel bir gelir kategorisi ekleyin';

  @override
  String get cat_preview_default => 'Kategori Önizlemesi';

  @override
  String get cat_expense_custom_subtitle => 'Gider • Özel Kategori';

  @override
  String get cat_income_custom_subtitle => 'Gelir • Özel Kategori';

  @override
  String get cat_preview_badge => 'ÖNİZLEME';

  @override
  String get cat_name_label => 'Kategori Adı';

  @override
  String get cat_name_hint => 'örn. Starbucks, Kitaplar, Spor Salonu';

  @override
  String get cat_color_label => 'Kategori Rengi';

  @override
  String get cat_choose_icon_label => 'Simge Seç';

  @override
  String get cat_save_button => 'Kategoriyi Kaydet';

  @override
  String cat_added_success(String name) {
    return '\"$name\" kategorisi eklendi';
  }

  @override
  String get detail_appbar_title => 'İşlem Ayrıntıları';

  @override
  String get detail_subtitle_income => 'Gelir • Buddy\'de Kaydedildi';

  @override
  String get detail_subtitle_expense => 'Gider • Buddy\'de Kaydedildi';

  @override
  String get detail_badge_auto => 'Otomatik';

  @override
  String get detail_total_income_received => 'Alınan Toplam Gelir';

  @override
  String get detail_total_amount_spent => 'Harcanan Toplam Tutar';

  @override
  String get detail_recorded_in_buddy => 'Buddy\'de Kaydedildi';

  @override
  String get detail_meta_time_label => 'Saat';

  @override
  String get detail_meta_time_subvalue => 'Kayıt zamanı';

  @override
  String get detail_meta_category_subvalue => 'Sınıflandırma';

  @override
  String get detail_meta_id_label => 'İşlem Kimliği';

  @override
  String get detail_meta_id_subvalue => 'Sistem Referansı';

  @override
  String get detail_entry_source_header => 'GİRİŞ KAYNAĞI';

  @override
  String get detail_source_manual_name => 'Manuel Giriş';

  @override
  String get detail_source_manual_sub => 'Buddy\'de manuel olarak oluşturuldu';

  @override
  String get detail_source_manual_badge => 'Manuel';

  @override
  String get detail_source_bank_sms => 'Banka SMS\'i';

  @override
  String get detail_source_smart_auto => 'Akıllı Otomatik Algılama';

  @override
  String get detail_source_auto_payment => 'Otomatik algılanan ödeme';

  @override
  String get detail_source_auto_bank_alert =>
      'Otomatik algılanan banka uyarısı';

  @override
  String get detail_source_smart_sms => 'Akıllı SMS Algılama';

  @override
  String get detail_source_auto_sms => 'SMS ile otomatik algılandı';

  @override
  String get detail_source_auto_generic => 'Otomatik algılandı';

  @override
  String get detail_source_auto_app => 'Otomatik algılanan uygulama';

  @override
  String get detail_source_auto_card => 'Otomatik algılanan kart/ödeme';

  @override
  String get detail_notes_and_remarks => 'NOTLAR & AÇIKLAMALAR';

  @override
  String get detail_open_receipt => 'Makbuzu Aç';

  @override
  String get detail_sheet_title => 'Makbuz & Dışa Aktarma';

  @override
  String get detail_sheet_subtitle => 'Dijital PDF Ekstresi hazır';

  @override
  String get detail_action_open_title => 'Belgeyi Aç';

  @override
  String get detail_action_open_sub =>
      'Yüksek çözünürlüklü makbuzu cihazınızda görüntüleyin';

  @override
  String get detail_action_share_title => 'PDF Makbuzunu Paylaş';

  @override
  String get detail_action_share_sub =>
      'WhatsApp, E-posta, Telegram veya AirDrop ile gönderin';

  @override
  String get detail_action_print_title => 'Makbuzu Yazdır';

  @override
  String get detail_action_print_sub => 'Bağlı kablosuz yazıcıya gönderin';

  @override
  String get detail_delete_title => 'İşlem silinsin mi?';

  @override
  String get detail_delete_confirm =>
      'Bu işlemi silmek istediğinizden emin misiniz? Bu işlem geri alınamaz.';

  @override
  String detail_pdf_error(String error) {
    return 'PDF oluşturulurken hata oluştu: $error';
  }

  @override
  String get filtered_title_all => 'Tüm İşlemler';

  @override
  String get filtered_title_income => 'Gelir İşlemleri';

  @override
  String get filtered_title_expense => 'Gider İşlemleri';

  @override
  String get filtered_toggle_today => 'Bugün';

  @override
  String get filtered_toggle_this_month => 'Bu Ay';

  @override
  String get filtered_total_label => 'Toplam';

  @override
  String get filtered_empty_all => 'İşlem yok';

  @override
  String get filtered_empty_income => 'Gelir işlemi yok';

  @override
  String get filtered_empty_expense => 'Gider işlemi yok';

  @override
  String filtered_empty_for_date(String date) {
    return '$date için';
  }

  @override
  String get stats_appbar_title => 'İstatistikler';

  @override
  String get stats_pdf_no_txns => 'Bu dönem için işlem bulunamadı';

  @override
  String get stats_report_daily => 'Günlük Rapor';

  @override
  String get stats_report_weekly => 'Haftalık Rapor';

  @override
  String get stats_report_monthly => 'Aylık Rapor';

  @override
  String get stats_report_yearly => 'Yıllık Rapor';

  @override
  String get stats_report_ready => 'Rapor hazır';

  @override
  String get stats_pdf_open => 'PDF\'i Aç';

  @override
  String get stats_pdf_share => 'PDF\'i Paylaş';

  @override
  String get stats_pdf_print => 'PDF\'i Yazdır';

  @override
  String get stats_picker_select_day => 'Gün seçin';

  @override
  String get stats_picker_select_week => 'Hafta seçin';

  @override
  String get stats_picker_select_month => 'Ay seçin';

  @override
  String get stats_picker_select_year => 'Yıl seçin';

  @override
  String get stats_this_week => 'Bu hafta';

  @override
  String get stats_last_week => 'Geçen hafta';

  @override
  String get stats_period_day => 'Gün';

  @override
  String get stats_period_week => 'Hafta';

  @override
  String get stats_period_month => 'Ay';

  @override
  String get stats_period_year => 'Yıl';

  @override
  String get stats_mode_chart => 'Grafik';

  @override
  String get stats_mode_calendar => 'Takvim';

  @override
  String get stats_total_spent => 'Toplam harcanan';

  @override
  String get stats_total_earned => 'Toplam kazanılan';

  @override
  String stats_pct_of_total(String pct) {
    return 'Toplamın %$pct\'si';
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
      other: '$countString kategori',
      one: '1 kategori',
    );
    return '$_temp0';
  }

  @override
  String get stats_compare_yesterday => 'düne göre';

  @override
  String get stats_compare_last_week => 'geçen haftaya göre';

  @override
  String get stats_compare_last_month => 'geçen aya göre';

  @override
  String get stats_compare_last_year => 'geçen yıla göre';

  @override
  String stats_reset_filter(String name) {
    return 'Sıfırla: $name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '$period dönemine kıyasla %$pct';
  }

  @override
  String get stats_tap_slice_to_filter => 'Filtrelemek için bir dilime dokunun';

  @override
  String get stats_no_txns_today => 'Bugün için kayıtlı işlem yok';

  @override
  String stats_nothing_recorded(String range) {
    return '$range için hiçbir kayıt yok';
  }

  @override
  String get stats_category_breakdown => 'Kategori Dağılımı';

  @override
  String get stats_reset => 'Sıfırla';

  @override
  String get stats_peak_none => 'Yok';

  @override
  String get stats_avg_txn => 'Ort. / İşlem';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bugün $countString işlem',
      one: 'Bugün 1 işlem',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => 'Aylık Ort.';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString aktif ay',
      one: '1 aktif ay',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => 'Günlük Ort.';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString aktif gün',
      one: '1 aktif gün',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => 'En Yüksek Harcama';

  @override
  String get stats_peak_income => 'En Yüksek Gelir';

  @override
  String stats_peak_label(String label) {
    return 'Zirve · $label';
  }

  @override
  String get stats_no_activity => 'Aktivite yok';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString işlem',
      one: '1 işlem',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => 'Burada gider yok';

  @override
  String get stats_empty_title_income => 'Burada gelir yok';

  @override
  String get stats_empty_sub =>
      'Başka bir döneme bakmak için yukarıdaki okları kullanın.';

  @override
  String get stats_no_txns_found => 'İşlem bulunamadı.';

  @override
  String get debt_snack_separate_on =>
      'Ayrı Mod AÇIK: Borçlar ana cüzdan bakiyenizi etkilemez';

  @override
  String get debt_snack_separate_off =>
      'Birleşik Mod: Borçlar ana cüzdan bakiyenize eklenir';

  @override
  String get debt_title => 'Borç Alma & Verme';

  @override
  String get debt_subtitle =>
      'Arkadaş borçlarını, alacakları ve ödemeleri takip edin';

  @override
  String get debt_separate_toggle => 'Ayrı';

  @override
  String get debt_hero_net_balance => 'Net Bakiye';

  @override
  String get debt_hero_to_receive_lent => 'Alınacak (Verilen Borç)';

  @override
  String get debt_hero_to_pay_borrowed => 'Ödenecek (Alınan Borç)';

  @override
  String get debt_hero_all_settled => 'Hepsi Kapatıldı';

  @override
  String get debt_hero_you_are_owed_net => 'Net alacağınız var';

  @override
  String get debt_hero_you_owe_net => 'Net borcunuz var';

  @override
  String get debt_hero_no_pending_dues => 'Bekleyen Borç Yok';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alınacak $countString Bekleyen',
      one: 'Alınacak 1 Bekleyen',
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
      other: 'Ödenecek $countString Bekleyen',
      one: 'Ödenecek 1 Bekleyen',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => 'Alınacak';

  @override
  String get debt_tab_to_pay => 'Ödenecek';

  @override
  String get debt_sync_dialog_title => 'Borçlar Ayrı Tutulsun mu?';

  @override
  String get debt_sync_dialog_subtitle =>
      'Kişisel borç alma ve verme paralarının ana cüzdan bakiyenizi değiştirip değiştirmeyeceğini seçin.';

  @override
  String get debt_sync_keep_separate => 'Ayrı Tut';

  @override
  String get debt_sync_on_desc => 'AÇIK: Borçlar yalnızca bu sekmede kalır';

  @override
  String get debt_sync_off_desc =>
      'KAPALI (Varsayılan): Borçlar cüzdan bakiyenizle birleştirilir';

  @override
  String get debt_sync_bullet1_title => 'KAPALI İken (Varsayılan — Birleşik)';

  @override
  String get debt_sync_bullet1_desc =>
      'Arkadaşlarınızın size borçlu olduğu para toplam bakiyenize eklenir. Başkalarına borçlu olduğunuz para düşülür. Her ikisi de Ana Sayfa ve İstatistikler\'e yansır.';

  @override
  String get debt_sync_bullet2_title => 'AÇIK İken (Ayrı)';

  @override
  String get debt_sync_bullet2_desc =>
      'Borç Alma & Verme yalnızca bu sekmede kalır. Ana cüzdan bakiyeniz ve istatistikleriniz arkadaş borçlarınızı tamamen yok sayar.';

  @override
  String get debt_sync_bullet3_title => 'Hesabınıza Kaydedildi';

  @override
  String get debt_sync_bullet3_desc =>
      'Seçiminiz, uygulama yeniden başlatıldığında ve yeniden yüklendiğinde otomatik olarak hatırlanır.';

  @override
  String get debt_sync_got_it => 'Anladım';

  @override
  String get debt_status_all => 'Tümü';

  @override
  String get debt_status_pending => 'Bekleyen';

  @override
  String get debt_status_settled => 'Kapatıldı';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return 'Zamanında ödendi ($date)';
  }

  @override
  String get debt_status_paid_on_time => 'Zamanında ödendi';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return '$days gün geç ödendi ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return '$days gün geç ödendi';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return '$date tarihinde kapatıldı';
  }

  @override
  String get debt_status_settled_alone => 'Kapatıldı';

  @override
  String get debt_status_due_today => 'Vadesi Bugün!';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün gecikti',
      one: '1 gün gecikti',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => 'Yarın ödenecek';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün kaldı',
      one: '1 gün kaldı',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => 'Arkadaş (Verilen Borç)';

  @override
  String get debt_fallback_friend_borrowed => 'Arkadaş (Alınan Borç)';

  @override
  String debt_given_on_date(String date) {
    return '$date tarihinde verildi';
  }

  @override
  String debt_taken_on_date(String date) {
    return '$date tarihinde alındı';
  }

  @override
  String get debt_repayment_progress => 'Geri Ödeme Durumu';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '%$percent • $total tutarından $paid ödendi';
  }

  @override
  String debt_repay_date(String date) {
    return 'Geri Ödeme: $date';
  }

  @override
  String get debt_action_remind => 'Hatırlat';

  @override
  String get debt_action_settle => 'Kapat';

  @override
  String get debt_action_repay => 'Geri Öde';

  @override
  String get debt_action_reopen => 'Yeniden Aç';

  @override
  String get debt_empty_filtered_title => 'Eşleşen kayıt yok';

  @override
  String get debt_empty_title => 'Henüz borç alma veya verme kaydı yok';

  @override
  String get debt_empty_filtered_subtitle =>
      'Yukarıdan farklı bir filtre seçmeyi deneyin';

  @override
  String get debt_empty_subtitle =>
      'Arkadaşlarınıza borç verin veya borçlarınızı takip edin.\nOtomatik gider ve gelir takibi dahil!';

  @override
  String get debt_empty_show_all => 'Tüm Kayıtları Göster';

  @override
  String get debt_empty_add_first => 'İlk Kaydı Ekle';

  @override
  String get debt_tab_lent => 'Verilen Borç';

  @override
  String get debt_tab_borrowed => 'Alınan Borç';

  @override
  String get debt_sheet_edit_title => 'Borç Kaydını Düzenle';

  @override
  String get debt_sheet_new_lent_title => 'Yeni Verilen Borç Kaydı';

  @override
  String get debt_sheet_new_borrow_title => 'Yeni Alınan Borç Kaydı';

  @override
  String get debt_sheet_lent_sub =>
      'Daha sonra geri almak üzere verdiğiniz parayı kaydedin';

  @override
  String get debt_sheet_borrow_sub =>
      'Daha sonra geri ödemek üzere aldığınız borcu kaydedin';

  @override
  String get debt_contact_select_title => 'Geçmiş Kişiyi Seçin';

  @override
  String get debt_contact_search_hint => 'Kişi adı arayın...';

  @override
  String get debt_contact_empty => 'Kişi bulunamadı';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count borç kaydı',
      one: '1 borç kaydı',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => 'Geri Ödeme Tarihi';

  @override
  String get debt_date_lent => 'Verilme Tarihi';

  @override
  String get debt_date_borrowed => 'Alınma Tarihi';

  @override
  String get debt_error_enter_valid_amount => 'Lütfen geçerli bir tutar girin';

  @override
  String get debt_error_enter_contact => 'Lütfen kişi adı girin';

  @override
  String get debt_snack_updated_offline =>
      'Kayıt yerel olarak güncellendi! (Çevrimiçi olunduğunda senkronize edilecek)';

  @override
  String get debt_snack_saved_offline =>
      'Kayıt yerel olarak kaydedildi! (Çevrimiçi olunduğunda senkronize edilecek)';

  @override
  String get debt_snack_updated => 'Kayıt güncellendi!';

  @override
  String get debt_snack_lent_saved => 'Verilen borç kaydı kaydedildi!';

  @override
  String get debt_snack_borrow_saved => 'Alınan borç kaydı kaydedildi!';

  @override
  String debt_snack_save_failed(String error) {
    return 'Kaydetme başarısız oldu: $error';
  }

  @override
  String get debt_error_enter_amount => 'Tutar girin';

  @override
  String get debt_error_enter_valid_number => 'Geçerli bir sayı girin';

  @override
  String get debt_amount_label => 'Tutar';

  @override
  String get debt_contact_hint_lent => 'Arkadaş veya kişi adı';

  @override
  String get debt_contact_hint_borrow => 'Borç veren veya kişi adı';

  @override
  String get debt_error_contact_required => 'Kişi adı gereklidir';

  @override
  String get debt_contact_recent_label => 'Son:';

  @override
  String get debt_contact_suggestions_label => 'Öneriler:';

  @override
  String debt_contact_more_count(int count) {
    return '+$count daha';
  }

  @override
  String get debt_timeline_title => 'Geri Ödeme Zaman Çizelgesi';

  @override
  String get debt_timeline_overdue => 'Gecikmiş';

  @override
  String debt_timeline_days_remaining(int days) {
    return '$days gün kaldı';
  }

  @override
  String debt_timeline_in_days(int days) {
    return '$days gün içinde';
  }

  @override
  String get debt_quick_3_days => '+3 Gün';

  @override
  String get debt_quick_1_week => '+1 Hafta';

  @override
  String get debt_quick_2_weeks => '+2 Hafta';

  @override
  String get debt_quick_1_month => '+1 Ay';

  @override
  String get debt_urgency_flexible => 'Esnek';

  @override
  String get debt_urgency_normal => 'Normal';

  @override
  String get debt_urgency_strict => 'Katı';

  @override
  String get debt_note_hint => 'Not veya neden (isteğe bağlı)';

  @override
  String get debt_remind_switch_label => 'Geri ödeme gününde hatırlat';

  @override
  String get debt_btn_update => 'Kaydı Güncelle';

  @override
  String get debt_btn_save_lent => 'Verilen Borç Kaydını Kaydet';

  @override
  String get debt_btn_save_borrow => 'Alınan Borç Kaydını Kaydet';

  @override
  String debt_reminder_subject(String amount) {
    return 'Dostane Geri Ödeme Hatırlatıcısı ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return 'Merhaba $name,\n\nUmarım iyisindir! $date tarihinde alınan $amount tutarındaki borçla ilgili dostane bir hatırlatma yapmak istedim.\nKonuştuğumuz gibi, beklenen geri ödeme tarihi $dueDate idi.\n\nTransfer için uygun olduğunda lütfen bana haber ver. Teşekkürler!';
  }

  @override
  String debt_snack_share_failed(String error) {
    return 'Paylaşım açılamadı: $error';
  }

  @override
  String get debt_settle_title_lent => 'Verilen Borcu Kapat';

  @override
  String get debt_settle_title_borrow => 'Geri Ödemeyi Kaydet';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • Kalan: $remaining';
  }

  @override
  String get debt_settle_prompt_lent => 'Ne kadar geri ödeme yaptılar?';

  @override
  String get debt_settle_prompt_borrow => 'Ne kadar geri ödüyorsunuz?';

  @override
  String get debt_settle_full_chip => 'Tamamı';

  @override
  String get debt_settle_note_hint =>
      'Not (isteğe bağlı, örn. Havale, Nakit, Kısım 1)';

  @override
  String get debt_settle_label_settling => 'Kapatılan';

  @override
  String get debt_settle_label_fully_settled => '✅ Tamamen Kapatıldı';

  @override
  String get debt_settle_label_remaining => 'Kalan';

  @override
  String get debt_settle_value_done => 'Bitti!';

  @override
  String get debt_settle_record_as_income =>
      'Takipçinizde Gelir olarak kaydedin';

  @override
  String get debt_settle_record_as_expense =>
      'Takipçinizde Gider olarak kaydedin';

  @override
  String get debt_snack_fully_settled => 'Tamamen kapatıldı!';

  @override
  String debt_snack_partial_payment(String amount) {
    return '$amount tutarında kısmi ödeme kaydedildi.';
  }

  @override
  String get debt_btn_confirm_full_settlement => 'Tam Hesap Kapatmayı Onayla';

  @override
  String get debt_btn_confirm_full_repayment => 'Tam Geri Ödemeyi Onayla';

  @override
  String get debt_btn_record_partial_settlement => 'Kısmi Kapatmayı Kaydet';

  @override
  String get debt_btn_record_partial_repayment => 'Kısmi Geri Ödemeyi Kaydet';

  @override
  String get debt_snack_reopened => 'Kayıt bekleyen borç olarak yeniden açıldı';

  @override
  String get debt_detail_title => 'Borç Kaydı Ayrıntıları';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • Verilen Borç';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • Alınan Borç';
  }

  @override
  String get debt_detail_direction_lent => 'Borç Verdiniz (Alınacak)';

  @override
  String get debt_detail_direction_borrowed => 'Borç Aldınız (Ödenecek)';

  @override
  String get debt_detail_amount_fully_settled => 'Tamamen Kapatıldı';

  @override
  String get debt_detail_amount_remaining => 'Kalan Bakiye';

  @override
  String get debt_detail_amount_to_receive => 'Alınacak Tutar';

  @override
  String get debt_detail_amount_to_repay => 'Ödenecek Tutar';

  @override
  String debt_detail_of_original(String amount) {
    return '/ $amount';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return 'Ödenen: $amount (%$percent)';
  }

  @override
  String get debt_detail_100_repaid => '%100 Ödendi';

  @override
  String debt_detail_left_amount(String amount) {
    return 'Kalan: $amount';
  }

  @override
  String get debt_detail_meta_initiated => 'Başlangıç Tarihi';

  @override
  String debt_detail_repaid_on(String date) {
    return '$date tarihinde ödendi';
  }

  @override
  String get debt_detail_settled => 'Kapatıldı';

  @override
  String get debt_detail_due_today => 'Vadesi bugün';

  @override
  String debt_detail_days_overdue(num days) {
    return '$days gün gecikti';
  }

  @override
  String debt_detail_in_days(num days) {
    return '$days gün içinde';
  }

  @override
  String get debt_detail_notif_active =>
      'Vade tarihi anlık bildirim hatırlatıcısı etkin';

  @override
  String get debt_detail_note_label => 'Not';

  @override
  String debt_detail_history_title(int count) {
    return 'Ödeme Geçmişi ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return 'Toplam: +$amount';
  }

  @override
  String get debt_settlement_note_full => 'Tam ödeme';

  @override
  String get debt_settlement_note_partial => 'Kısmi ödeme';

  @override
  String get debt_btn_record_settlement => 'Hesap Kapatmayı Kaydet';

  @override
  String get debt_btn_record_repayment => 'Geri Ödemeyi Kaydet';

  @override
  String get debt_btn_send_whatsapp => 'WhatsApp Hatırlatıcısı Gönder';

  @override
  String get debt_btn_reopen => 'Bekleyen Borç Olarak Yeniden Aç';

  @override
  String get debt_status_due_today_caps => 'Vadesi Bugün';

  @override
  String debt_status_overdue_days_abs(num days) {
    return '$days gün gecikti';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return 'Bekliyor • $days gün içinde ödenecek';
  }

  @override
  String get debt_delete_dialog_title => 'Kayıt Silinsin mi?';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return '$name için olan bu borç kaydını ($amount) silmek istediğinizden emin misiniz?';
  }

  @override
  String get debt_delete_linked_txn => 'İlişkili Gider/Gelir işlemini de sil';

  @override
  String get debt_snack_deleted => 'Kayıt silindi';

  @override
  String get offline_banner_offline =>
      'Çevrimdışısınız • Yerel olarak çalışılıyor';

  @override
  String get offline_banner_online =>
      'Yeniden çevrimiçi • Değişiklikler senkronize ediliyor';

  @override
  String get offline_banner_check => 'Kontrol Et';

  @override
  String get currency_picker_title_existing =>
      'Ülkenizi ve Para Biriminizi Seçin';

  @override
  String get currency_picker_title_normal => 'Ülke ve Para Birimi';

  @override
  String get currency_picker_note_existing =>
      'Buddy artık 195\'ten fazla ülkeyi destekliyor! Para simgelerinin ve otomatik takibin yerel para biriminizle eşleşmesi için lütfen ülkenizi seçin. Mevcut işlem tutarlarınız değişmeden kalır.';

  @override
  String get currency_picker_note_normal =>
      'Para birimini değiştirmek yalnızca görüntülenen simgeyi ve otomatik takip kurallarını günceller. Mevcut işlem tutarlarınız dönüştürülmez.';

  @override
  String get currency_picker_search_hint => 'Ülke veya para birimi arayın...';

  @override
  String get currency_picker_select_country => 'Bir ülke seçin';

  @override
  String currency_picker_save(String flag, String code) {
    return 'Kaydet — $flag $code';
  }

  @override
  String get guest_modal_saved_google =>
      'Hesap Google ile kaydedildi! Veriler korundu.';

  @override
  String get guest_modal_merged_success =>
      'Başarıyla birleştirildi! Tüm misafir verileri kaydedildi.';

  @override
  String get guest_modal_linked_google =>
      'Hesap Google ile bağlandı! Veriler korundu.';

  @override
  String get guest_modal_merged_guest_added =>
      'Başarıyla birleştirildi! Misafir verileri hesaba eklendi.';

  @override
  String get guest_modal_created_success =>
      'Hesap oluşturuldu! Tüm verileriniz kaydedildi.';

  @override
  String get guest_modal_signed_in_merged =>
      'Giriş yapıldı! Misafir işlemleri hesaba birleştirildi.';

  @override
  String get guest_modal_existing_title => 'Mevcut Hesap Bulundu';

  @override
  String guest_modal_existing_msg(String email) {
    return '$email adresine sahip bir hesap zaten var. Tüm misafir işlemlerinizi bu hesaba birleştirmek ister misiniz?';
  }

  @override
  String get guest_modal_btn_merge => 'Verileri Birleştir';

  @override
  String get guest_modal_account_exists_title => 'Hesap Zaten Mevcut';

  @override
  String guest_modal_account_exists_msg(String email) {
    return '$email için zaten kayıtlı bir hesap var. Giriş Yap ekranına geçip misafir verilerinizi birleştirmek ister misiniz?';
  }

  @override
  String get guest_modal_btn_signin_merge => 'Giriş Yap ve Birleştir';

  @override
  String get guest_modal_header_save => 'Hesabınızı Kaydedin';

  @override
  String get guest_modal_sub_preserve =>
      'Tüm işlemlerinizi kalıcı olarak koruyun';

  @override
  String get guest_modal_sub_merge =>
      'Misafir verilerinizi mevcut hesabınızla birleştirin';

  @override
  String get guest_modal_google_save => 'Google ile Kaydet';

  @override
  String get guest_modal_google_signin => 'Google ile Giriş Yap ve Birleştir';

  @override
  String get guest_modal_divider_save => 'veya e-posta ile kaydet';

  @override
  String get guest_modal_divider_signin => 'veya e-posta ile giriş yap';

  @override
  String get guest_modal_btn_save_account => 'Hesabı Kaydet';

  @override
  String get guest_modal_btn_signin_merge_data =>
      'Giriş Yap ve Verileri Birleştir';

  @override
  String get guest_modal_loading_saving => 'Hesap kaydediliyor...';

  @override
  String get guest_modal_loading_merging => 'Veriler birleştiriliyor...';

  @override
  String get guest_modal_hint_password_create =>
      'Bir şifre oluşturun (en az 6 karakter)';

  @override
  String get guest_modal_hint_password_enter => 'Hesap şifrenizi girin';

  @override
  String get profile_action_loading => 'Lütfen bekleyin...';

  @override
  String get profile_action_loading_moment => 'Lütfen biraz bekleyin...';

  @override
  String get profile_member_recent => 'Yeni';

  @override
  String get profile_section_appearance => 'Görünüm';

  @override
  String get profile_section_help => 'Yardım & destek';

  @override
  String get profile_rate_playstore => 'Play Store\'da bizi değerlendirin';

  @override
  String get profile_rate_playstore_sub =>
      'Buddy\'yi seviyorsanız lütfen bir yorum bırakın';

  @override
  String get profile_report_bug => 'Hata bildir';

  @override
  String get profile_request_feature => 'Özellik isteğinde bulun';

  @override
  String get profile_buy_chai => 'Bana bir çay ısmarla';

  @override
  String get profile_privacy_policy => 'Gizlilik politikası';

  @override
  String get profile_terms => 'Hizmet şartları';

  @override
  String get profile_section_account => 'Hesap';

  @override
  String get profile_signin_save => 'Giriş Yap / Hesabı Kaydet';

  @override
  String get profile_signin_save_sub =>
      'Tüm misafir verilerinizi kalıcı olarak koruyun';

  @override
  String get profile_logout => 'Çıkış yap';

  @override
  String get profile_delete_account => 'Hesabı sil';

  @override
  String get profile_delete_account_sub =>
      'Verilerinizi kalıcı olarak kaldırır';

  @override
  String get profile_guest_banner_title => 'Misafir Verilerinizi Kaydedin';

  @override
  String get profile_guest_banner_sub =>
      'Kalıcı olarak eşitlemek için giriş yapın veya bir hesap oluşturun.';

  @override
  String get profile_guest_user => 'Misafir Kullanıcı';

  @override
  String get profile_add_name => 'Adınızı ekleyin';

  @override
  String get profile_guest_signin_badge => 'Giriş Yap';

  @override
  String get profile_guest_tap_save =>
      'İşlemlerinizi kaydetmek için giriş yapın';

  @override
  String profile_member_since(String date) {
    return '$date tarihinden beri üye';
  }

  @override
  String get profile_balance_this_month => 'Bu ayki bakiye';

  @override
  String get profile_income_chip => 'Gelir';

  @override
  String get profile_expenses_chip => 'Giderler';

  @override
  String get profile_stat_top_category => 'En çok harcanan kategori';

  @override
  String get profile_stat_saved => 'Birikim';

  @override
  String get profile_stat_transactions => 'İşlemler';

  @override
  String get profile_theme_system => 'Sistem';

  @override
  String get profile_theme_light => 'Açık';

  @override
  String get profile_theme_dark => 'Koyu';

  @override
  String get profile_name_updated => 'Ad güncellendi';

  @override
  String get profile_edit_name_title => 'Adı Düzenle';

  @override
  String get profile_edit_name_sub =>
      'Profilinizde ve raporlarınızda görüntülenmesini istediğiniz adı girin.';

  @override
  String get profile_edit_name_hint => 'Adınız';

  @override
  String get profile_btn_cancel => 'İptal';

  @override
  String get profile_btn_save => 'Kaydet';

  @override
  String get profile_logout_guest_title => 'Misafir olarak çıkış yapılsın mı?';

  @override
  String get profile_logout_guest_msg =>
      'Tüm işlemleriniz, kategorileriniz ve borçlarınız kalıcı olarak silinecektir.\n\nTüm verilerinizi güvende tutmak için önce hesabınızı kaydedin!';

  @override
  String get profile_logout_guest_btn_delete => 'Çıkış yap & sil';

  @override
  String get profile_logout_guest_btn_save => 'Önce Hesabı Kaydet';

  @override
  String get profile_logout_title => 'Çıkış yapılsın mı?';

  @override
  String get profile_logout_msg =>
      'Verilerinize erişmek için tekrar giriş yapmanız gerekecektir.';

  @override
  String get profile_action_clearing_guest =>
      'Misafir verileri temizleniyor...';

  @override
  String get profile_action_logging_out => 'Çıkış yapılıyor...';

  @override
  String get profile_delete_title => 'Hesap silinsin mi?';

  @override
  String get profile_delete_msg =>
      'Bu işlem hesabınızı ve tüm verilerinizi kalıcı olarak siler. Bu işlem geri alınamaz.';

  @override
  String get profile_delete_btn_confirm => 'Sil';

  @override
  String get profile_delete_cannot_undo => 'Bu işlem geri alınamaz.';

  @override
  String get profile_action_deleting_account => 'Hesap siliniyor...';

  @override
  String get profile_delete_success => 'Hesap başarıyla silindi';

  @override
  String get profile_verify_title => 'Doğrulama Gerekli';

  @override
  String get profile_verify_msg =>
      'Google, hesabınızı silmek için kimlik doğrulaması gerektirir. Şimdi Google ile doğrulamak ister misiniz?';

  @override
  String get profile_verify_btn_confirm => 'Doğrula & Sil';

  @override
  String get profile_verify_cancelled => 'Hesap silme işlemi iptal edildi.';

  @override
  String get profile_action_verifying_google => 'Kimlik doğrulanıyor...';

  @override
  String get profile_verify_google_cancelled =>
      'Google doğrulaması iptal edildi. Hesap silinmedi.';

  @override
  String get profile_action_verifying_pwd => 'Şifre doğrulanıyor...';

  @override
  String get profile_verify_pwd_incorrect => 'Hatalı şifre. Hesap silinmedi.';

  @override
  String get profile_final_confirm_title => 'Son Onay';

  @override
  String get profile_final_confirm_prefix =>
      'Hesabınızı ve tüm verilerinizi kalıcı olarak silmek için lütfen aşağıya ';

  @override
  String get profile_final_confirm_keyword => 'SİL';

  @override
  String get profile_final_confirm_suffix => ' yazın.';

  @override
  String get profile_final_confirm_btn => 'Her Şeyi Sil';

  @override
  String get profile_pwd_confirm_title => 'Şifreyi Onayla';

  @override
  String get profile_pwd_confirm_msg =>
      'Kalıcı silme işlemini yetkilendirmek için lütfen hesap şifrenizi girin.';

  @override
  String get profile_pwd_confirm_hint => 'Şifreniz';

  @override
  String get profile_pwd_confirm_btn => 'Hesabı Sil';

  @override
  String profile_snack_error(String error) {
    return 'Hata: $error';
  }

  @override
  String get feedback_err_play_store => 'Google Play Store açılamadı';

  @override
  String feedback_info_email_copied(String email) {
    return 'E-posta uygulaması bulunamadı. Geliştirici e-postası ($email) panoya kopyalandı!';
  }

  @override
  String support_snack_copied(String url) {
    return 'Destek bağlantısı panoya kopyalandı: $url';
  }

  @override
  String get support_prompt_title => 'Buddy hoşunuza gidiyor mu? ☕';

  @override
  String get support_prompt_msg =>
      'Buddy ile harcamalarınızı bir aydan uzun süredir takip ediyorsunuz! 💛\n\nBuddy tamamen ücretsiz ve reklamsızdır. Finansal hayatınızı kolaylaştırdıysa, uygulamanın büyümesine yardımcı olmak için geliştiriciye bir çay ısmarlamayı düşünebilirsiniz!';

  @override
  String get support_prompt_btn_chai => 'Bana Bir Çay Ismarla ☕';

  @override
  String get support_prompt_btn_rate =>
      'Uygulamayı Değerlendir / Geri Bildirim Gönder';

  @override
  String get support_prompt_btn_later => 'Belki daha sonra';

  @override
  String legal_err_cannot_open(String label) {
    return '$label açılamadı';
  }

  @override
  String legal_err_opening(String label, String error) {
    return '$label açılırken hata oluştu: $error';
  }

  @override
  String get nav_home => 'Ana Sayfa';

  @override
  String get nav_stats => 'İstatistikler';

  @override
  String get nav_debts => 'Borçlar';

  @override
  String get nav_profile => 'Profil';

  @override
  String csv_import_err_prefix(String error) {
    return 'İçe aktarma hatası: $error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return 'İçe aktarma başarısız oldu: $message';
  }

  @override
  String get csv_import_btn_keep_saved => 'Kaydedilenleri koru';

  @override
  String get csv_import_btn_undo_now => 'Şimdi geri al';

  @override
  String csv_import_undo_failed(String error) {
    return 'Geri alma başarısız oldu: $error';
  }

  @override
  String get csv_import_no_categories_type => 'Bu tür için kategori bulunamadı';

  @override
  String get settings_btn_enable => 'Etkinleştir';

  @override
  String get notif_action_yes => '✅ Evet, Ekle';

  @override
  String get notif_action_no => '❌ Hayır, Yoksay';

  @override
  String notif_duplicate_big_text(int count) {
    return 'Son 24 saat içinde $count benzer işlem bulundu.\n\nBu işlemi eklemek için \"Evet\", yoksaymak için \"Hayır\" seçeneğine dokunun.';
  }

  @override
  String get notif_duplicate_big_title => '⚠️ Olası Yinelenen';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ Yinelenen İşlem?';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) - $count benzer bulundu';
  }

  @override
  String get notif_added_big_text =>
      'İşleminiz gider takipçinize otomatik olarak eklendi.';

  @override
  String get notif_added_title => '✅ İşlem Eklendi';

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
    return '📅 Yaklaşan: $person $amount borçlu';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 Yaklaşan: $person adlı kişiye $amount borcunuz var';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return '$person adlı kişinin 2 gün içinde $amount geri ödemesi planlanıyor. Bir hatırlatıcı göndermek isteyebilirsiniz!';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return '$person adlı kişiye $amount tutarındaki geri ödemenizin vadesi 2 gün içinde doluyor. Önceden plan yapın!';
  }

  @override
  String get notif_debt_advance_summary => '2 gün içinde ödenecek';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 Geri Ödeme Vadesi Bugün: $person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 Geri Ödeme Vadesi Bugün: $person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return '$person adlı kişinin bugün $amount geri ödemesi planlanıyor. Ayrıntıları kontrol etmek için dokunun!';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return 'Bugün $person adlı kişiye $amount tutarındaki geri ödeme tarihiniz.';
  }

  @override
  String get notif_debt_due_summary_lend => 'Borçlunun Geri Ödeme Vadesi';

  @override
  String get notif_debt_due_summary_borrow => 'Alacaklının Geri Ödeme Vadesi';

  @override
  String csv_export_err_prefix(String error) {
    return 'Dışa aktarma hatası: $error';
  }

  @override
  String get settings_snack_enable_buddy =>
      'Bildirim erişim ayarlarında \"Buddy\"yi etkinleştirin, ardından geri dönün';

  @override
  String get pdf_receipt_income => 'GELİR MAKBUZU';

  @override
  String get pdf_receipt_expense => 'GİDER MAKBUZU';

  @override
  String pdf_receipt_number(String shortId) {
    return 'MAKBUZ #$shortId';
  }

  @override
  String get pdf_receipt_total_income => 'ALINAN TOPLAM GELİR';

  @override
  String get pdf_receipt_total_expense => 'ÖDENEN TOPLAM TUTAR';

  @override
  String get pdf_receipt_verified =>
      '[TAMAM] Buddy\'de Doğrulandı ve Kaydedildi';

  @override
  String get pdf_receipt_specs => 'İŞLEM AYRINTILARI';

  @override
  String get pdf_col_category => 'Kategori';

  @override
  String get pdf_col_type => 'İşlem Türü';

  @override
  String get pdf_col_date => 'Kayıt Tarihi';

  @override
  String get pdf_col_time => 'Kayıt Saati';

  @override
  String get pdf_col_entry_method => 'Giriş Yöntemi';

  @override
  String get pdf_col_reference => 'Dahili Referans';

  @override
  String get pdf_notes_remarks => 'NOTLAR & AÇIKLAMALAR';

  @override
  String get pdf_kpi_total_income => 'TOPLAM GELİR';

  @override
  String get pdf_kpi_total_expense => 'TOPLAM GİDER';

  @override
  String get pdf_kpi_net_balance => 'NET BAKİYE';

  @override
  String get pdf_kpi_savings_rate => 'TASARRUF ORANI';

  @override
  String pdf_itemized_log(int count) {
    return 'AYRINTILI İŞLEM KAYITLARI ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return 'Sayfa $page / $total';
  }

  @override
  String get lang_picker_footer_note => 'Bazı çeviriler makine desteklidir.';

  @override
  String get nav_home_short => 'Ana Sayfa';

  @override
  String get nav_stats_short => 'İstatistikler';

  @override
  String get nav_debts_short => 'Borçlar';

  @override
  String get nav_profile_short => 'Profil';

  @override
  String get home_tab_balance_short => 'Bakiye';

  @override
  String get home_tab_income_short => 'Gelir';

  @override
  String get home_tab_expense_short => 'Gider';

  @override
  String get type_income_short => 'Gelir';

  @override
  String get type_expense_short => 'Gider';

  @override
  String get debt_tab_to_receive_short => 'Alınacak';

  @override
  String get debt_tab_to_pay_short => 'Ödenecek';

  @override
  String get debt_tab_lent_short => 'Verilen Borç';

  @override
  String get debt_tab_borrowed_short => 'Alınan Borç';

  @override
  String get debt_status_all_short => 'Tümü';

  @override
  String get debt_status_pending_short => 'Bekleyen';

  @override
  String get debt_status_settled_short => 'Kapatıldı';

  @override
  String get debt_urgency_flexible_short => 'Esnek';

  @override
  String get debt_urgency_normal_short => 'Normal';

  @override
  String get debt_urgency_strict_short => 'Katı';

  @override
  String get common_save_short => 'Kaydet';

  @override
  String get common_cancel_short => 'İptal';

  @override
  String get common_done_short => 'Bitti';

  @override
  String get txn_save_expense_short => 'Gideri Kaydet';

  @override
  String get txn_save_income_short => 'Geliri Kaydet';

  @override
  String get cat_save_button_short => 'Kategoriyi Kaydet';

  @override
  String get debt_btn_save_lent_short => 'Verilen Borç Kaydını Kaydet';

  @override
  String get debt_btn_save_borrow_short => 'Alınan Borç Kaydını Kaydet';

  @override
  String get debt_btn_record_settlement_short => 'Hesap Kapatmayı Kaydet';

  @override
  String get guest_modal_google_save_short => 'Google ile Kaydet';

  @override
  String get guest_modal_btn_save_account_short => 'Hesabı Kaydet';

  @override
  String get filtered_toggle_today_short => 'Bugün';

  @override
  String get filtered_toggle_this_month_short => 'Bu Ay';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return '$total satır okundu: $ready hazır, $duplicates yinelenen, $errors hata, $skipped atlandı';
  }

  @override
  String get csv_import_reconciliation_tap_hint =>
      'Atlanan satırları ve nedenlerini görmek için dokunun';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return 'Atlanan Satırlar ($count)';
  }

  @override
  String get csv_import_skipped_blank => 'Boş satır';

  @override
  String get csv_import_skipped_summary => 'Özet veya toplam satırı';

  @override
  String get csv_import_skipped_header => 'Yinelenen başlık satırı';

  @override
  String get csv_import_skipped_preamble => 'Hesap özeti başlık satırı';

  @override
  String get csv_import_skipped_transfer =>
      'Transfer (varsayılan olarak hariç)';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count satırda kategori yok ve Other olarak içe aktarılacak',
      one: '1 satırda kategori yok ve Other olarak içe aktarılacak',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button => 'Reddedilen satırları kaydet';

  @override
  String get csv_import_save_rejected_button_short => 'Reddedilenleri kaydet';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return '$count reddedilen satır İndirilenler\'e $fileName olarak kaydedildi';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return 'Bu $count satırı gider say';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return '$count satırı gider yap';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return 'Bu $count satırı gelir say';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return '$count satırı gelir yap';
  }

  @override
  String get csv_import_no_transactions_found => 'Bu dosyada işlem bulunamadı.';

  @override
  String get csv_import_unclosed_quote_banner =>
      'Kapatılmamış tırnak işareti algılandı. İçe aktarmadan önce hata listesini kontrol edin.';

  @override
  String get csv_import_intro_title => 'İşlemleri içe aktar';

  @override
  String get csv_import_intro_body =>
      'Her banka/uygulama CSV dosyası veya Buddy dışa aktarımı ile çalışır. Excel dosyalarını önce CSV olarak kaydedin.';

  @override
  String get csv_import_choose_file_btn => 'Dosya seç';

  @override
  String get csv_import_download_sample_btn => 'Örnek dosya indir';

  @override
  String csv_import_sample_saved(String fileName) {
    return 'Örnek dosya $fileName olarak kaydedildi';
  }

  @override
  String get csv_import_reading_file => 'Dosya okunuyor…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count işlem bulundu',
      one: '1 işlem bulundu',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => 'Hazır';

  @override
  String get csv_import_status_attention => 'İnceleme gerekli';

  @override
  String get csv_import_status_attention_short => 'İncele';

  @override
  String get csv_import_status_skipped => 'Atlandı';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return 'Algılanan: $delimiter, $dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => 'Virgülle ayrılmış';

  @override
  String get csv_import_delimiter_word_semicolon => 'Noktalı virgülle ayrılmış';

  @override
  String get csv_import_delimiter_word_tab => 'Sekmeyle ayrılmış';

  @override
  String get csv_import_delimiter_word_pipe => 'Dikey çizgiyle ayrılmış';

  @override
  String get csv_import_date_word_dmy => 'gün/ay/yıl';

  @override
  String get csv_import_date_word_mdy => 'ay/gün/yıl';

  @override
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  ) {
    return '$sample tarihi $currentDate olarak okunuyor. $alternateDate olarak değiştirilsin mi?';
  }

  @override
  String get csv_import_switch_btn => 'Değiştir';

  @override
  String get csv_import_keep_btn => 'Olduğu gibi tut';

  @override
  String get csv_import_encoding_tie_question =>
      'Düzgün görünen metin biçimini seçin:';

  @override
  String get csv_import_match_title => 'Sütunları eşleştir';

  @override
  String get csv_import_match_subtitle =>
      'Dosyanızdaki her sütunun ne içerdiğini belirtin.';

  @override
  String get csv_import_match_continue => 'Özete devam et';

  @override
  String csv_import_sample_values_label(String examples) {
    return 'Örnekler: $examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return 'Bu: $role';
  }

  @override
  String get csv_import_preview_top_title => 'İşlem önizlemesi';

  @override
  String get csv_import_see_all => 'Tümünü gör';

  @override
  String get csv_import_filter_all => 'Tümü';

  @override
  String get csv_import_zero_disabled_reason =>
      'İçe aktarılacak hazır işlem yok';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yeni kategori oluşturulacak',
      one: '1 yeni kategori oluşturulacak',
      zero: 'Tüm kategoriler eşleşti',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other => 'Eşleşmeyenleri \'Diğer\'e koy';

  @override
  String get csv_import_put_all_other_short => 'Tümü Diğer';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zaten Buddy\'de (atlandı)',
      one: '1 zaten Buddy\'de (atlandı)',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => 'İşlemleri gör';

  @override
  String get csv_import_overflow_not_right => 'Doğru okunmuyor mu?';

  @override
  String get csv_import_advanced_title => 'Gelişmiş seçenekler';

  @override
  String get csv_import_fix_everything => 'Yapabildiğim her şeyi düzelt';

  @override
  String get csv_import_fix_everything_short => 'Tümünü düzelt';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: '$fixed sorun düzeltildi',
      one: '1 sorun düzeltildi',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count satırın türü belirsiz',
      one: '1 satırın türü belirsiz',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc =>
      'Bunların gider, gelir veya atlanacak olup olmadığını seçin.';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gelir satırında negatif tutar var',
      one: '1 gelir satırında negatif tutar var',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc =>
      'Negatif gelir genellikle giderdir.';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count satırda geçersiz tarih var',
      one: '1 satırda geçersiz tarih var',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc =>
      'Tarih seçin, önceki geçerli tarihi kullanın veya atlayın.';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count satırda geçersiz veya 0 tutar',
      one: '1 satırda geçersiz veya 0 tutar',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc =>
      'Tutarlar tahmin edilemez. Düzenlemek için dokunun veya atlayın.';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count satırda fazla sütun var',
      one: '1 satırda fazla sütun var',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc =>
      'Notlardaki virgüller ekstra sütun oluşturabilir.';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count satırda kapanmamış tırnak var',
      one: '1 satırda kapanmamış tırnak var',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc =>
      'Kapanmamış tırnak birden çok satırı birleştirebilir.';

  @override
  String get csv_import_action_expense => 'Gider';

  @override
  String get csv_import_action_income => 'Gelir';

  @override
  String get csv_import_action_skip_these => 'Bunları atla';

  @override
  String get csv_import_action_treat_expense => 'Gider olarak işle';

  @override
  String get csv_import_action_pick_date => 'Tümü için tarih seç';

  @override
  String get csv_import_action_prev_date => 'Önceki geçerli tarihi kullan';

  @override
  String get csv_import_action_merge_note => 'Ek metni nota ekle';

  @override
  String get csv_import_action_skip_damaged => 'Bozuk kısmı atla';

  @override
  String get csv_import_action_cancel_file => 'İptal et ve dosyayı düzelt';

  @override
  String get csv_import_action_keep_skipped => 'Atlanmış bırak';

  @override
  String get csv_import_action_as_expense => 'Gider olarak aktar';

  @override
  String get csv_import_action_as_income => 'Gelir olarak aktar';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count küçük düzeltme',
      one: '1 küçük düzeltme',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count işlem dışı satır yoksayıldı',
      one: '1 işlem dışı satır yoksayıldı',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => 'Satırı düzenle';

  @override
  String get csv_import_edit_save_include => 'Kaydet ve ekle';

  @override
  String get csv_import_edit_amount_error => '0\'dan büyük bir tutar girin';

  @override
  String get csv_import_sample_rows_hint =>
      'Düzenlemek için bir satıra dokunun';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Son içe aktarma: $count işlem ($date)',
      one: 'Son içe aktarma: 1 işlem ($date)',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count değişiklik eşitleme bekliyor',
      one: '1 değişiklik eşitleme bekliyor',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count bekliyor';
  }

  @override
  String get auth_pending_sync_title => 'Eşitlenmemiş değişiklikler';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count değişiklik henüz eşitlenmedi. Çıkış yapmak bunları kaybetmenize yol açabilir.',
      one:
          '1 değişiklik henüz eşitlenmedi. Çıkış yapmak bu değişikliği kaybetmenize yol açabilir.',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => 'Bekle';

  @override
  String get auth_pending_sync_sign_out_anyway => 'Yine de çıkış yap';

  @override
  String get auth_pending_sync_delete_anyway => 'Yine de devam et';

  @override
  String get draft_restored_hint => 'Taslak geri yüklendi';

  @override
  String get draft_discard_btn => 'Sil';

  @override
  String import_interrupted_title(int saved, int total) {
    return 'İçe aktarma kesildi: $total satırdan $saved kaydedildi';
  }

  @override
  String get import_interrupted_continue => 'Devam et';

  @override
  String get import_interrupted_undo => 'Geri al';

  @override
  String get import_interrupted_keep => 'Kaydedilenleri tut';

  @override
  String get import_limit_disabled_msg =>
      'CSV içe aktarma geçici olarak kullanılamıyor. Lütfen daha sonra tekrar deneyin.';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return 'Başka bir içe aktarma için lütfen $seconds sn bekleyin.';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return 'Günlük içe aktarma sınırına ($used/$limit satır) ulaşıldı. Yarın için bekleyen olarak kaydedilsin mi?';
  }

  @override
  String get import_limit_over_cap_title => 'Büyük içe aktarmayı böl';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return 'Şu anda $total satırdan yalnızca $allowed kadarı içe aktarılabilir (bugün $used/$dailyCap). Şimdi $allowed içe aktarılıp kalan $remaining bekleyen olarak kaydedilsin mi?';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return 'Şimdi $count aktar';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return 'Bekleyen kaydet ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return 'Bugünkü hak: $limit içinden $remaining kaldı';
  }

  @override
  String settings_pending_import_title(int count) {
    return 'Bekleyen CSV içe aktarma ($count)';
  }

  @override
  String get settings_pending_import_subtitle =>
      'Kalan satırları sürdürmek veya silmek için dokunun';

  @override
  String get settings_pending_import_resume => 'İçe aktarmayı sürdür';

  @override
  String get settings_pending_import_discard => 'Sil';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return 'Tekrar dışa aktarmadan önce $seconds sn bekleyin.';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return '$deleted öğe kaldırıldı ($remaining silinemedi — tekrar denemek için Geri Al’a basın).';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return 'Bulut yazma sınırına ulaşıldı. $saved kaydedildi; kalan satırlar yerel olarak güvende.';
  }

  @override
  String get windowed_loading_older_transactions =>
      'Eski işlemler yükleniyor...';

  @override
  String get windowed_load_older_error => 'Eski işlemler yüklenemedi.';

  @override
  String get windowed_retry_btn => 'Yeniden dene';

  @override
  String get windowed_search_older_btn => 'Eski işlemlerde ara';

  @override
  String get windowed_search_older_desc =>
      'Son dönem öncesindeki işlemleri yükleyin.';

  @override
  String get windowed_full_export_warn_title =>
      'Tüm geçmiş dışa aktarılsın mı?';

  @override
  String get windowed_full_export_warn_body =>
      'Son dönem dışındaki eski işlemler bir kez yüklenip bu cihazda önbelleğe alınacaktır.';

  @override
  String get windowed_full_export_confirm_btn => 'Tümünü dışa aktar';
}
