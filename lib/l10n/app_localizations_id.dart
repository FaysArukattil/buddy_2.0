// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => 'Simpan';

  @override
  String get common_cancel => 'Batal';

  @override
  String get common_delete => 'Hapus';

  @override
  String get common_edit => 'Edit';

  @override
  String get common_done => 'Selesai';

  @override
  String get common_ok => 'OK';

  @override
  String get common_close => 'Tutup';

  @override
  String get common_add => 'Tambah';

  @override
  String get common_back => 'Kembali';

  @override
  String get common_loading => 'Memuat…';

  @override
  String get common_error => 'Terjadi kesalahan. Silakan coba lagi.';

  @override
  String get common_retry => 'Coba Lagi';

  @override
  String get common_confirm => 'Konfirmasi';

  @override
  String get lang_picker_title => 'Pilih bahasa';

  @override
  String get lang_picker_subtitle =>
      'Anda dapat mengubahnya kapan saja di Pengaturan.';

  @override
  String get lang_picker_continue => 'Lanjutkan';

  @override
  String get settings_language => 'Bahasa';

  @override
  String get settings_language_subtitle => 'Pilih bahasa tampilan aplikasi';

  @override
  String get settings_title => 'Pengaturan';

  @override
  String get settings_subtitle => 'Sesuaikan Buddy sesuai keinginan Anda';

  @override
  String get settings_chip_autodetect => 'Deteksi otomatis';

  @override
  String get settings_chip_on => 'Aktif';

  @override
  String get settings_chip_off => 'Mati';

  @override
  String get settings_chip_theme => 'Tema';

  @override
  String get settings_section_appearance => 'Tampilan';

  @override
  String get settings_section_currency_region => 'Mata uang & wilayah';

  @override
  String get settings_country_currency_title => 'Negara & mata uang';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol  (hanya tampilan — jumlah tidak dikonversi)';
  }

  @override
  String get settings_non_india_tip_active =>
      'Untuk pelacakan otomatis, aktifkan pemberitahuan transaksi di aplikasi bank Anda. Buddy akan mendeteksinya secara otomatis.';

  @override
  String get settings_non_india_tip_pending =>
      'Deteksi otomatis diluncurkan secara bertahap untuk negara Anda. Tambahkan transaksi secara manual untuk saat ini — fitur akan aktif ketika siap.';

  @override
  String get settings_section_home_balance => 'Saldo beranda';

  @override
  String get settings_home_balance_debts_title => 'Sertakan pinjam & pinjamkan';

  @override
  String get settings_home_balance_debts_sub_on =>
      'Utang-piutang diperhitungkan ke dalam saldo Anda';

  @override
  String get settings_home_balance_debts_sub_off =>
      'Utang-piutang dilacak secara terpisah';

  @override
  String get settings_section_smart_tracking => 'Pelacakan pintar';

  @override
  String get settings_smart_tracking_title => 'Lacak notifikasi bank';

  @override
  String get settings_smart_tracking_subtitle =>
      'Catat transaksi masuk secara otomatis';

  @override
  String get settings_battery_optimization_title =>
      'Nonaktifkan pengoptimalan baterai';

  @override
  String get settings_battery_optimization_subtitle =>
      'Menjaga deteksi tetap andal di latar belakang';

  @override
  String get settings_autostart_title => 'Aktifkan akses autostart';

  @override
  String get settings_autostart_subtitle =>
      'Diperlukan pada Vivo, Xiaomi, Oppo & Samsung';

  @override
  String get settings_snack_auto_detect_enabled =>
      'Deteksi otomatis diaktifkan!';

  @override
  String get settings_snack_auto_detect_disabled =>
      'Deteksi otomatis dinonaktifkan';

  @override
  String settings_snack_error_toggle(String error) {
    return 'Kesalahan: $error';
  }

  @override
  String get settings_section_data => 'Data';

  @override
  String get settings_clear_today_title => 'Hapus data hari ini';

  @override
  String get settings_clear_today_subtitle =>
      'Hapus catatan yang dicatat hari ini saja';

  @override
  String get settings_clear_today_dialog_title => 'Hapus Data Hari Ini?';

  @override
  String get settings_clear_today_dialog_msg =>
      'Ini akan menghapus semua transaksi dari hari ini. Tindakan ini tidak dapat dibatalkan.';

  @override
  String settings_snack_deleted_today(int count) {
    return 'Menghapus $count transaksi dari hari ini';
  }

  @override
  String get settings_clear_month_title => 'Hapus bulan ini';

  @override
  String get settings_clear_month_subtitle =>
      'Hapus catatan yang dicatat bulan ini';

  @override
  String get settings_clear_month_dialog_title => 'Hapus Data Bulan Ini?';

  @override
  String get settings_clear_month_dialog_msg =>
      'Ini akan menghapus semua transaksi dari bulan ini. Tindakan ini tidak dapat dibatalkan.';

  @override
  String settings_snack_deleted_month(int count) {
    return 'Menghapus $count transaksi dari bulan ini';
  }

  @override
  String get settings_clear_all_title => 'Hapus semua data';

  @override
  String get settings_clear_all_subtitle =>
      'Hapus seluruh transaksi secara permanen';

  @override
  String get settings_clear_all_dialog_title => 'Hapus Semua Data?';

  @override
  String get settings_clear_all_dialog_msg =>
      'Ini akan menghapus SEMUA transaksi secara permanen. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get settings_snack_all_data_cleared => 'Semua data dihapus';

  @override
  String settings_undo_import_failed(String error) {
    return 'Gagal membatalkan: $error';
  }

  @override
  String get settings_section_help_support => 'Bantuan & dukungan';

  @override
  String get settings_rate_play_title => 'Beri nilai di Google Play';

  @override
  String get settings_rate_play_subtitle =>
      'Bagikan ulasan & penilaian di Play Store';

  @override
  String get settings_report_bug_title => 'Laporkan bug';

  @override
  String get settings_report_bug_subtitle =>
      'Kirim diagnostik melalui email langsung ke pengembang';

  @override
  String get settings_request_feature_title => 'Minta fitur baru';

  @override
  String get settings_request_feature_subtitle =>
      'Bagikan ide Anda untuk menyempurnakan Buddy';

  @override
  String get settings_buy_chai_title => 'Traktir pengembang kopi ☕';

  @override
  String get settings_buy_chai_subtitle => 'Dukung pengembangan Buddy';

  @override
  String get settings_privacy_policy_title => 'Kebijakan privasi';

  @override
  String get settings_privacy_policy_subtitle =>
      'Bagaimana Buddy melindungi data & notifikasi Anda';

  @override
  String get settings_terms_title => 'Ketentuan layanan';

  @override
  String get settings_terms_subtitle => 'Syarat dan ketentuan aplikasi';

  @override
  String get settings_section_account => 'Akun';

  @override
  String get settings_save_account_title => 'Masuk / Simpan Akun';

  @override
  String get settings_save_account_subtitle =>
      'Simpan semua data tamu Anda secara permanen';

  @override
  String get settings_sign_out_title => 'Keluar';

  @override
  String get settings_sign_out_subtitle => 'Keluar dari akun Anda dengan aman';

  @override
  String get settings_delete_account_title => 'Hapus akun';

  @override
  String get settings_delete_account_subtitle =>
      'Hapus akun & data cloud secara permanen';

  @override
  String get settings_action_msg_wait => 'Harap tunggu...';

  @override
  String get settings_action_msg_wait_moment => 'Mohon tunggu sebentar...';

  @override
  String get settings_logout_dialog_title => 'Keluar?';

  @override
  String get settings_logout_dialog_msg =>
      'Anda harus masuk lagi untuk mengakses data Anda.';

  @override
  String get settings_btn_logout => 'Keluar';

  @override
  String get settings_action_msg_logging_out => 'Sedang keluar...';

  @override
  String get settings_delete_account_dialog_title => 'Hapus Akun?';

  @override
  String get settings_delete_account_dialog_msg =>
      'Ini akan menghapus akun Anda dan SEMUA data Anda (transaksi, kategori, utang-piutang, pengaturan) secara permanen. Tindakan ini TIDAK DAPAT dibatalkan.';

  @override
  String get settings_action_msg_deleting => 'Menghapus akun...';

  @override
  String get settings_snack_account_deleted => 'Akun berhasil dihapus';

  @override
  String get settings_reauth_dialog_title => 'Verifikasi Diperlukan';

  @override
  String get settings_reauth_dialog_msg =>
      'Google memerlukan verifikasi identitas untuk menghapus akun Anda. Apakah Anda ingin memverifikasi dengan Google sekarang?';

  @override
  String get settings_btn_verify_delete => 'Verifikasi & Hapus';

  @override
  String get settings_snack_deletion_cancelled =>
      'Penghapusan akun dibatalkan.';

  @override
  String get settings_action_msg_verifying_identity =>
      'Memverifikasi identitas...';

  @override
  String get settings_snack_google_cancelled =>
      'Verifikasi Google dibatalkan. Akun tidak dihapus.';

  @override
  String get settings_action_msg_verifying_password =>
      'Memverifikasi kata sandi...';

  @override
  String get settings_snack_incorrect_password =>
      'Kata sandi salah. Akun tidak dihapus.';

  @override
  String get settings_btn_cancel => 'Batal';

  @override
  String get settings_btn_delete => 'Hapus';

  @override
  String get settings_btn_confirm => 'Konfirmasi';

  @override
  String get settings_type_delete_title => 'Konfirmasi Terakhir';

  @override
  String get settings_type_delete_prefix => 'Ketik ';

  @override
  String get settings_type_delete_keyword => 'HAPUS';

  @override
  String get settings_type_delete_suffix =>
      ' untuk menghapus akun dan semua data Anda secara permanen.';

  @override
  String get settings_type_delete_hint => 'HAPUS';

  @override
  String get settings_btn_delete_forever => 'Hapus Selamanya';

  @override
  String get settings_password_dialog_title => 'Masukkan Ulang Kata Sandi';

  @override
  String get settings_password_dialog_msg =>
      'Demi keamanan, silakan masukkan ulang kata sandi Anda untuk mengonfirmasi penghapusan akun.';

  @override
  String get settings_password_dialog_hint => 'Kata Sandi';

  @override
  String settings_footer_version(String version) {
    return 'Buddy $version';
  }

  @override
  String get settings_footer_tagline =>
      'Dibuat untuk pengelolaan keuangan pribadi yang praktis';

  @override
  String get settings_export_csv => 'Ekspor CSV';

  @override
  String get settings_export_csv_subtitle =>
      'Ekspor transaksi ke file CSV RFC-4180';

  @override
  String get csv_export_title => 'Ekspor CSV';

  @override
  String get csv_export_range_all => 'Sepanjang waktu';

  @override
  String get csv_export_range_this_month => 'Bulan ini';

  @override
  String get csv_export_range_custom => 'Rentang tanggal khusus';

  @override
  String get csv_export_select_range => 'Pilih rentang tanggal';

  @override
  String get csv_export_empty =>
      'Tidak ada transaksi yang ditemukan untuk diekspor';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transaksi berhasil diekspor',
      one: '1 transaksi berhasil diekspor',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject => 'Ekspor Transaksi Buddy';

  @override
  String csv_export_share_text(int count) {
    return 'Mengekspor $count transaksi dari Buddy';
  }

  @override
  String get csv_export_saved_title => 'Disimpan ke Unduhan';

  @override
  String csv_export_saved_message(String fileName) {
    return 'Disimpan ke Unduhan sebagai $fileName';
  }

  @override
  String get common_share => 'Bagikan';

  @override
  String get settings_import_csv => 'Impor file CSV';

  @override
  String get settings_import_csv_subtitle => 'Impor transaksi dari file CSV';

  @override
  String get csv_import_title => 'Impor CSV';

  @override
  String get csv_import_empty_file => 'File yang dipilih kosong.';

  @override
  String get csv_excel_file_unsupported =>
      'Ini adalah file Excel. Buka file dan gunakan Simpan Sebagai > CSV, lalu impor file CSV tersebut.';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return 'File berisi $count baris, yang melebihi batas aman $max baris.';
  }

  @override
  String get csv_import_format => 'Format';

  @override
  String get csv_import_encoding => 'Pengkodean';

  @override
  String get csv_import_delimiter => 'Pemisah';

  @override
  String get csv_import_date_format => 'Format tanggal';

  @override
  String get csv_import_format_autodetect => 'Deteksi otomatis';

  @override
  String get csv_import_format_buddy => 'Ekspor Buddy';

  @override
  String get csv_import_format_other => 'File CSV lainnya';

  @override
  String get csv_import_format_generic => 'File CSV lainnya';

  @override
  String get csv_import_delimiter_comma => 'Koma (,)';

  @override
  String get csv_import_delimiter_semicolon => 'Titik koma (;)';

  @override
  String get csv_import_delimiter_tab => 'Tab';

  @override
  String get csv_import_delimiter_pipe => 'Garis vertikal (|)';

  @override
  String get csv_import_date_auto => 'Otomatis';

  @override
  String get csv_import_date_day_first => 'HH/BB/TTTT';

  @override
  String get csv_import_date_month_first => 'BB/HH/TTTT';

  @override
  String get csv_import_encoding_utf8 => 'UTF-8';

  @override
  String get csv_import_encoding_windows1256 => 'Windows-1256 (Arab)';

  @override
  String get csv_import_encoding_windows1252 => 'Windows-1252 (Barat)';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count siap',
      one: '1 siap',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count duplikat',
      one: '1 duplikat',
    );
    return '$_temp0';
  }

  @override
  String csv_import_errors_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kesalahan',
      one: '1 kesalahan',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transfer dilewati',
      one: '1 transfer dilewati',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return 'Duplikat dilewati ($count)';
  }

  @override
  String get csv_import_duplicates_toggle => 'Tetap impor duplikat';

  @override
  String csv_import_transfers_title(int count) {
    return 'Transfer dilewati ($count)';
  }

  @override
  String get csv_import_transfers_toggle => 'Tetap impor transfer';

  @override
  String csv_import_errors_title(int count) {
    return 'Baris dengan kesalahan ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return 'Pratinjau (Menampilkan $shown dari $total baris)';
  }

  @override
  String get csv_import_category_mapping_title => 'Pemetaan Kategori';

  @override
  String get csv_import_category_mapping_button => 'Petakan Kategori';

  @override
  String get csv_import_category_mapping_subtitle =>
      'Petakan kategori sumber ke kategori Buddy';

  @override
  String get csv_import_column_mapping_title => 'Pemetaan Kolom';

  @override
  String get csv_import_change_columns_button => 'Ubah kolom';

  @override
  String get csv_import_column_col_date => 'Tanggal';

  @override
  String get csv_import_column_col_time => 'Waktu';

  @override
  String get csv_import_column_col_amount => 'Jumlah';

  @override
  String get csv_import_column_col_income => 'Jumlah pemasukan';

  @override
  String get csv_import_column_col_expense => 'Jumlah pengeluaran';

  @override
  String get csv_import_column_col_type => 'Tipe';

  @override
  String get csv_import_column_col_category => 'Kategori';

  @override
  String get csv_import_column_col_note => 'Catatan';

  @override
  String get csv_import_column_col_wallet => 'Dompet / Rekening (diabaikan)';

  @override
  String get csv_import_column_col_currency => 'Mata uang (diabaikan)';

  @override
  String get csv_import_column_col_ignore => 'Abaikan';

  @override
  String get csv_import_column_apply => 'Terapkan pemetaan kolom';

  @override
  String get csv_import_column_required_error =>
      'Silakan pilih kolom Tanggal dan Jumlah (atau Pemasukan/Pengeluaran terpisah)';

  @override
  String csv_import_writes_count(int count) {
    return 'Operasi penulisan: $count';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transaksi',
      one: '1 transaksi',
    );
    return 'Impor $_temp0';
  }

  @override
  String get csv_import_preview_mode_notice =>
      'Mode pratinjau impor (Tahap B2). Belum ada data yang ditulis.';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return 'File ini berisi $count dompet/rekening. Semua transaksi akan diimpor ke dalam satu akun Buddy Anda.';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return 'File ini berisi $count mata uang. Semua transaksi akan diimpor ke dalam mata uang Anda saat ini.';
  }

  @override
  String csv_import_row_number(int number) {
    return 'Baris $number';
  }

  @override
  String get csv_import_cat_mapping_expense_section => 'Kategori Pengeluaran';

  @override
  String get csv_import_cat_mapping_income_section => 'Kategori Pemasukan';

  @override
  String csv_import_cat_create_new(String name) {
    return 'Buat baru \"$name\"';
  }

  @override
  String get csv_import_cat_status_exact => 'Tepat';

  @override
  String get csv_import_cat_status_alias => 'Cocok';

  @override
  String get csv_import_cat_status_unmatched => 'Tidak cocok';

  @override
  String get settings_undo_import => 'Batalkan Impor';

  @override
  String get settings_undo_import_subtitle =>
      'Kembalikan impor CSV baru-baru ini dan hapus transaksi yang diimpor';

  @override
  String get csv_import_progress_title => 'Mengimpor Transaksi';

  @override
  String csv_import_progress_status(int completed, int total) {
    return 'Mengimpor $completed dari $total transaksi...';
  }

  @override
  String get csv_import_progress_offline =>
      'Disimpan di perangkat ini, akan disinkronkan saat online';

  @override
  String get csv_import_cancel_button => 'Batal';

  @override
  String get csv_import_cancel_confirm_title => 'Batalkan Impor?';

  @override
  String get csv_import_cancel_confirm_message =>
      'Apakah Anda yakin ingin menghentikan impor? Transaksi yang sudah tersimpan akan tetap berada di akun Anda dan dapat dibatalkan nanti.';

  @override
  String get csv_import_cancel_confirm_yes => 'Batalkan Impor';

  @override
  String get csv_import_cancel_confirm_no => 'Lanjutkan Mengimpor';

  @override
  String get csv_import_success_title => 'Impor Selesai';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transaksi',
      one: '1 transaksi',
    );
    return 'Berhasil mengimpor $_temp0';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transaksi',
      one: '1 transaksi',
    );
    return '$_temp0 disimpan secara lokal. Akan disinkronkan saat online.';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transaksi',
      one: '1 transaksi',
    );
    return 'Impor dibatalkan. $_temp0 tersimpan.';
  }

  @override
  String get csv_import_undo_action => 'Batalkan';

  @override
  String get csv_import_undo_title => 'Batalkan Impor';

  @override
  String get csv_import_undo_confirm_title => 'Hapus Transaksi yang Diimpor?';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return 'Apakah Anda yakin ingin menghapus $count transaksi yang diimpor pada $date? Perubahan apa pun yang dilakukan pada transaksi tersebut juga akan dihapus secara permanen.';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return 'Hapus juga kategori tak terpakai yang dibuat selama impor ini ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transaksi yang diimpor',
      one: '1 transaksi yang diimpor',
    );
    return 'Berhasil menghapus $_temp0';
  }

  @override
  String get csv_import_undo_already_undone =>
      'Kelompok impor ini sudah dibatalkan sebelumnya';

  @override
  String get csv_import_no_batches_to_undo =>
      'Tidak ada impor terbaru yang tersedia untuk dibatalkan';

  @override
  String get csv_import_select_batch_to_undo =>
      'Pilih Impor yang Akan Dibatalkan';

  @override
  String get csv_import_quota_warning =>
      'Impor dalam jumlah besar dapat menghabiskan kuota harian Firebase yang signifikan';

  @override
  String get common_skip => 'Lewati';

  @override
  String get common_continue => 'Lanjutkan';

  @override
  String get common_now => 'sekarang';

  @override
  String get common_just_now => 'Baru saja';

  @override
  String get common_not_now => 'Nanti saja';

  @override
  String get auth_already_have_account => 'Sudah punya akun? ';

  @override
  String get auth_sign_in => 'Masuk';

  @override
  String get onboarding_step0_headline => 'Pilih bahasa Anda';

  @override
  String get onboarding_step0_body =>
      'Anda dapat mengubahnya kapan saja di Pengaturan.';

  @override
  String get onboarding_step1_headline =>
      'Di mana Anda tinggal?\nPilih mata uang Anda.';

  @override
  String get onboarding_step1_body =>
      'Pelacakan otomatis dan simbol uang akan disesuaikan secara khusus untuk negara Anda.';

  @override
  String get onboarding_step2_headline =>
      'Pengeluaran Anda\ntercatat otomatis.';

  @override
  String get onboarding_step2_body =>
      'Bayar dengan bank atau dompet apa pun seperti biasa. Buddy mendeteksi pemberitahuan pembayaran dan mencatatnya untuk Anda.';

  @override
  String get onboarding_step3_headline =>
      'Kami tidak pernah membaca\nOTP Anda.';

  @override
  String get onboarding_step3_body =>
      'Pemberitahuan difilter di ponsel Anda. OTP bank dan obrolan pribadi diabaikan.';

  @override
  String onboarding_step4_headline(String symbol) {
    return 'Semua fitur pro.\n${symbol}0 selamanya.';
  }

  @override
  String get onboarding_step4_body =>
      'Heatmap, wawasan kategori, dan pelacakan utang-piutang teman terbuka sejak hari pertama.';

  @override
  String get onboarding_step4_cta => 'Mulai melacak gratis';

  @override
  String get onboarding_footer_free_forever =>
      'Gratis selamanya. Tanpa iklan. Privat sejak awal.';

  @override
  String get onboarding_permission_title => 'Izinkan akses notifikasi';

  @override
  String get onboarding_permission_body =>
      'Buddy membaca notifikasi pembayaran bank dan UPI di ponsel Anda untuk mencatat pengeluaran. OTP dan obrolan pribadi diabaikan, dan Anda dapat mematikannya kapan saja di Pengaturan.';

  @override
  String get onboarding_permission_allow => 'Izinkan & lanjutkan';

  @override
  String get onboarding_stage_bank_alert => 'Pemberitahuan bank';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return 'Membayar $amount ke $merchant via $channel';
  }

  @override
  String get onboarding_categorized_and_logged => 'Dikategorikan dan dicatat';

  @override
  String get onboarding_reading_alert => 'Membaca pemberitahuan…';

  @override
  String get onboarding_filter_active_title => 'Filter di perangkat aktif';

  @override
  String get onboarding_filter_active_subtitle =>
      'Hanya pemberitahuan pembayaran yang digunakan. Tidak ada yang lain.';

  @override
  String get onboarding_sample_otp_title => 'OTP masuk Anda adalah 482910';

  @override
  String get onboarding_sample_otp_sub => 'SMS OTP dan kata sandi';

  @override
  String get onboarding_badge_ignored => 'DIABAIKAN';

  @override
  String get onboarding_sample_chat_title =>
      'Hai, apakah kita jadi bertemu untuk makan siang?';

  @override
  String get onboarding_sample_chat_sub => 'Obrolan pribadi';

  @override
  String get onboarding_sample_bank_sub =>
      'Pemberitahuan transaksi bank terverifikasi';

  @override
  String get onboarding_badge_logged => 'DICATAT';

  @override
  String get onboarding_tab_heatmaps => 'Heatmap';

  @override
  String get onboarding_tab_borrow_lend => 'Pinjam & Pinjamkan';

  @override
  String get onboarding_tab_categories => 'Kategori';

  @override
  String onboarding_heatmap_title(String month) {
    return 'Heatmap pengeluaran $month';
  }

  @override
  String get onboarding_heatmap_daily_avg => 'Rata-rata harian';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return 'Puncak ($monthShort 5)';
  }

  @override
  String get onboarding_debt_tracker_title => 'Pelacak Pinjam & Pinjamkan';

  @override
  String get onboarding_sample_debt_sub =>
      'Dipinjamkan • Bagi tagihan makan malam';

  @override
  String get onboarding_sample_debt_due => 'Jatuh tempo dalam 3 hari';

  @override
  String get onboarding_sample_debt_settle => '1-Ketuk Lunas';

  @override
  String get onboarding_top_categories_title => 'Kategori Pengeluaran Teratas';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return 'Total $symbol$amount';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return '$pct% dari total • $count transaksi';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return '${symbol}0 / selamanya';
  }

  @override
  String get onboarding_no_subscriptions => 'Tanpa langganan. Tanpa iklan.';

  @override
  String get onboarding_pro_unlocked =>
      'Setiap fitur pro terbuka sejak hari pertama.';

  @override
  String get onboarding_country_title =>
      'Di mana Anda tinggal?\nPilih mata uang Anda.';

  @override
  String get onboarding_country_search_hint =>
      'Cari 195+ negara atau mata uang...';

  @override
  String get onboarding_country_no_match => 'Negara yang cocok tidak ditemukan';

  @override
  String get onboarding_country_no_match_hint =>
      'Ketuk \"Lainnya\" pada pilihan di atas atau periksa ejaan';

  @override
  String onboarding_country_private_badge(String symbol) {
    return '100% Privat • Tanpa Login Bank • ${symbol}0 Selamanya';
  }

  @override
  String get onboarding_pride_title_in => 'Disetel Khusus untuk India 🇮🇳';

  @override
  String get onboarding_pride_title_ae => 'Dioptimalkan untuk UEA 🇦🇪';

  @override
  String get onboarding_pride_title_us => 'Dibuat untuk Amerika Serikat 🇺🇸';

  @override
  String get onboarding_pride_title_gb => 'Disetel untuk Inggris 🇬🇧';

  @override
  String get onboarding_pride_title_sa => 'Dibuat Khusus untuk Arab Saudi 🇸🇦';

  @override
  String get onboarding_pride_title_ca => 'Disetel untuk Kanada 🇨🇦';

  @override
  String get onboarding_pride_title_au => 'Dioptimalkan untuk Australia 🇦🇺';

  @override
  String get onboarding_pride_title_sg => 'Disetel untuk Singapura 🇸🇬';

  @override
  String get onboarding_pride_title_pk => 'Disetel untuk Pakistan 🇵🇰';

  @override
  String get onboarding_pride_title_bd => 'Disetel untuk Bangladesh 🇧🇩';

  @override
  String get onboarding_pride_title_ng => 'Disetel untuk Nigeria 🇳🇬';

  @override
  String get onboarding_pride_title_ke => 'Disetel untuk Kenya 🇰🇪';

  @override
  String get onboarding_pride_title_de => 'Dioptimalkan untuk Jerman 🇩🇪';

  @override
  String get onboarding_pride_title_fr => 'Dioptimalkan untuk Prancis 🇫🇷';

  @override
  String get onboarding_pride_title_jp => 'Disetel untuk Jepang 🇯🇵';

  @override
  String get onboarding_pride_title_br => 'Disetel untuk Brasil 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return 'Disetel untuk $name $flag';
  }

  @override
  String get onboarding_pride_sub_in =>
      'Mendeteksi otomatis UPI & 40+ bank India dalam ₹ (INR)';

  @override
  String get onboarding_pride_sub_ae =>
      'Mendeteksi otomatis ENBD, ADCB, FAB & kartu dalam AED';

  @override
  String get onboarding_pride_sub_us =>
      'Mendeteksi otomatis Chase, BoA, Amex & Apple Pay dalam \$';

  @override
  String get onboarding_pride_sub_gb =>
      'Mendeteksi otomatis Monzo, Barclays, Revolut & kartu dalam £';

  @override
  String get onboarding_pride_sub_sa =>
      'Mendeteksi otomatis Al Rajhi, SNB, Riyad & mada dalam SAR';

  @override
  String get onboarding_pride_sub_ca =>
      'Mendeteksi otomatis RBC, TD, Scotiabank & Interac dalam CA\$';

  @override
  String get onboarding_pride_sub_au =>
      'Mendeteksi otomatis CommBank, ANZ, NAB & kartu dalam A\$';

  @override
  String get onboarding_pride_sub_sg =>
      'Mendeteksi otomatis DBS, OCBC, UOB & PayNow dalam S\$';

  @override
  String get onboarding_pride_sub_pk =>
      'Mendeteksi otomatis HBL, Meezan, Raast & JazzCash dalam Rs';

  @override
  String get onboarding_pride_sub_bd =>
      'Mendeteksi otomatis bKash, Nagad & bank lokal dalam ৳';

  @override
  String get onboarding_pride_sub_ng =>
      'Mendeteksi otomatis GTBank, Access, Zenith & transfer dalam ₦';

  @override
  String get onboarding_pride_sub_ke =>
      'Mendeteksi otomatis M-PESA & pemberitahuan bank Kenya dalam KSh';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return '100% pelacakan privat di perangkat dalam $symbol ($code)';
  }

  @override
  String get category_food_and_dining => 'Makanan & Minuman';

  @override
  String get category_groceries => 'Bahan Makanan';

  @override
  String get category_transport => 'Transportasi';

  @override
  String get category_fuel => 'Bahan Bakar';

  @override
  String get category_gym_and_fitness => 'Gym & Kebugaran';

  @override
  String get category_medical => 'Medis';

  @override
  String get category_education => 'Pendidikan';

  @override
  String get category_rent => 'Sewa';

  @override
  String get category_bills_and_utilities => 'Tagihan & Utilitas';

  @override
  String get category_recharge => 'Pulsa';

  @override
  String get category_coffee => 'Kopi';

  @override
  String get category_travel => 'Perjalanan';

  @override
  String get category_party => 'Pesta';

  @override
  String get category_gifts_and_charity => 'Hadiah & Donasi';

  @override
  String get category_subscriptions => 'Langganan';

  @override
  String get category_local_food => 'Kuliner Lokal';

  @override
  String get category_wifi => 'WiFi';

  @override
  String get category_lending => 'Memberi Pinjaman';

  @override
  String get category_salary => 'Gaji';

  @override
  String get category_freelance => 'Freelance';

  @override
  String get category_business => 'Bisnis';

  @override
  String get category_investment => 'Investasi';

  @override
  String get category_interest => 'Bunga';

  @override
  String get category_refund => 'Pengembalian Dana';

  @override
  String get category_gift => 'Hadiah';

  @override
  String get category_cashback => 'Cashback';

  @override
  String get category_rental_income => 'Pendapatan Sewa';

  @override
  String get category_borrowing => 'Meminjam';

  @override
  String get category_other => 'Lainnya';

  @override
  String get type_income => 'Pemasukan';

  @override
  String get type_expense => 'Pengeluaran';

  @override
  String onboarding_step_indicator(int current, int total) {
    return 'Langkah $current dari $total';
  }

  @override
  String get auth_sign_in_button => 'Masuk';

  @override
  String get auth_create_account => 'Buat Akun';

  @override
  String get auth_no_internet =>
      'Tidak ada koneksi internet. Silakan periksa jaringan Anda.';

  @override
  String get auth_login_success => 'Berhasil masuk!';

  @override
  String get auth_google_success => 'Berhasil masuk dengan Google!';

  @override
  String get auth_sign_in_cancelled => 'Proses masuk dibatalkan';

  @override
  String get auth_guest_success => 'Melanjutkan sebagai tamu';

  @override
  String get auth_enter_email_first =>
      'Masukkan alamat email Anda di kotak atas terlebih dahulu';

  @override
  String get auth_password_reset_sent =>
      'Tautan reset kata sandi telah dikirim! Periksa kotak masuk Anda.';

  @override
  String get auth_welcome_back => 'Selamat datang kembali';

  @override
  String get auth_sign_in_subtitle => 'Masuk ke akun Buddy Anda';

  @override
  String get auth_label_email_address => 'ALAMAT EMAIL';

  @override
  String get auth_hint_email => 'Masukkan email Anda';

  @override
  String get auth_error_enter_email => 'Silakan masukkan email Anda';

  @override
  String get auth_error_valid_email => 'Masukkan alamat email yang valid';

  @override
  String get auth_label_password => 'KATA SANDI';

  @override
  String get auth_hint_password => 'Masukkan kata sandi Anda';

  @override
  String get auth_error_enter_password => 'Silakan masukkan kata sandi Anda';

  @override
  String get auth_error_password_min_length =>
      'Kata sandi minimal harus 6 karakter';

  @override
  String get auth_forgot_password => 'Lupa Kata Sandi?';

  @override
  String get auth_signing_in => 'Sedang masuk...';

  @override
  String get auth_or_continue_with => 'ATAU LANJUTKAN DENGAN';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => 'Tamu';

  @override
  String get auth_dont_have_account => 'Belum punya akun? ';

  @override
  String get auth_signup_success => 'Akun berhasil dibuat!';

  @override
  String get auth_signup_subtitle => 'Mulai lacak keuangan Anda tanpa repot';

  @override
  String get auth_label_full_name => 'NAMA LENGKAP';

  @override
  String get auth_hint_full_name => 'Masukkan nama lengkap Anda';

  @override
  String get auth_error_enter_name => 'Silakan masukkan nama Anda';

  @override
  String get auth_error_name_min_length => 'Nama minimal harus 2 karakter';

  @override
  String get auth_hint_email_example => 'nama@contoh.com';

  @override
  String get auth_hint_password_min => 'Minimal 6 karakter';

  @override
  String get auth_error_enter_password_signup => 'Silakan masukkan kata sandi';

  @override
  String get auth_label_confirm_password => 'KONFIRMASI KATA SANDI';

  @override
  String get auth_hint_confirm_password => 'Masukkan ulang kata sandi Anda';

  @override
  String get auth_error_confirm_password =>
      'Silakan konfirmasi kata sandi Anda';

  @override
  String get auth_error_passwords_do_not_match => 'Kata sandi tidak cocok';

  @override
  String get auth_creating_account => 'Membuat Akun...';

  @override
  String get common_or => 'ATAU';

  @override
  String get auth_continue_with_google => 'Lanjutkan dengan Google';

  @override
  String get auth_already_have_account_prompt => 'Sudah punya akun? ';

  @override
  String get auth_explore_as_guest => 'Jelajahi sebagai Tamu tanpa masuk';

  @override
  String get auth_password_weak => 'Lemah (gunakan 8+ karakter & angka)';

  @override
  String get auth_password_good => 'Kata sandi cukup baik';

  @override
  String get auth_password_strong => 'Kata sandi kuat';

  @override
  String get auth_password_min_chars => 'Minimal 6 karakter';

  @override
  String get auth_trust_encryption =>
      'Enkripsi AES 256-bit • Offline-first • Privat';

  @override
  String get auth_trust_consent =>
      'Data keuangan Anda tidak pernah keluar dari perangkat Anda tanpa persetujuan.';

  @override
  String get date_today => 'Hari Ini';

  @override
  String get date_yesterday => 'Kemarin';

  @override
  String get home_greeting_morning => 'Selamat pagi,';

  @override
  String get home_greeting_afternoon => 'Selamat siang,';

  @override
  String get home_greeting_evening => 'Selamat malam,';

  @override
  String get home_balance_label => 'Saldo';

  @override
  String get home_monthly_income_label => 'Pemasukan Bulanan';

  @override
  String get home_monthly_expenses_label => 'Pengeluaran Bulanan';

  @override
  String get home_tab_balance => 'Saldo';

  @override
  String get home_tab_income => 'Pemasukan';

  @override
  String get home_tab_expense => 'Pengeluaran';

  @override
  String get home_badge_net_available => 'Tersedia Bersih';

  @override
  String get home_badge_deficit => 'Defisit bulan ini';

  @override
  String get home_badge_received => 'Total Diterima bulan ini';

  @override
  String get home_badge_spent => 'Total Dikeluarkan bulan ini';

  @override
  String get home_badge_debts_excluded => 'Utang Piutang Dikecualikan';

  @override
  String get home_header_recent_income => 'Pemasukan Terkini';

  @override
  String get home_header_recent_expenses => 'Pengeluaran Terkini';

  @override
  String get home_header_recent_transactions => 'Transaksi Terkini';

  @override
  String get home_header_history => 'Riwayat';

  @override
  String get home_empty_income_title => 'Tidak ada transaksi pemasukan';

  @override
  String get home_empty_expenses_title => 'Tidak ada transaksi pengeluaran';

  @override
  String get home_empty_transactions_title => 'Belum ada transaksi';

  @override
  String get home_empty_income_sub =>
      'Ketuk untuk menambahkan transaksi pemasukan';

  @override
  String get home_empty_expenses_sub =>
      'Ketuk untuk menambahkan transaksi pengeluaran';

  @override
  String get home_empty_transactions_sub =>
      'Ketuk untuk menambahkan transaksi pertama Anda';

  @override
  String get home_cta_view_all_income => 'Lihat semua pemasukan di Riwayat';

  @override
  String get home_cta_view_all_expenses => 'Lihat semua pengeluaran di Riwayat';

  @override
  String get home_cta_view_all_transactions =>
      'Lihat semua transaksi di Riwayat';

  @override
  String get home_prompt_active_snackbar =>
      'Pelacakan otomatis aktif! SMS Bank & UPI akan dicatat otomatis.';

  @override
  String get home_prompt_title => 'Aktifkan Pelacakan Otomatis?';

  @override
  String get home_prompt_desc =>
      'Buddy dapat melacak pengeluaran Anda secara otomatis dengan membaca notifikasi bank & UPI secara aman sehingga Anda tidak perlu mencatatnya secara manual.';

  @override
  String get home_prompt_f1_title => 'Instan & Tanpa Repot';

  @override
  String get home_prompt_f1_desc =>
      'Mencatat pengeluaran otomatis dari GPay, PhonePe, Paytm & SMS';

  @override
  String get home_prompt_f2_title => '100% Privat & di Perangkat';

  @override
  String get home_prompt_f2_desc =>
      'Notifikasi dibaca secara lokal. Tidak ada data SMS yang keluar dari perangkat Anda';

  @override
  String get home_prompt_f3_title => 'Kendali Penuh Kapan Saja';

  @override
  String get home_prompt_f3_desc =>
      'Jeda atau matikan kapan pun Anda inginkan di Pengaturan';

  @override
  String get home_prompt_enable_snackbar =>
      'Aktifkan \"Buddy\" di pengaturan Akses Notifikasi untuk memulai pelacakan otomatis!';

  @override
  String get home_prompt_btn_turn_on => 'Aktifkan Pelacakan Otomatis';

  @override
  String get home_prompt_btn_maybe_later => 'Mungkin Nanti';

  @override
  String get txn_edit_title => 'Edit Transaksi';

  @override
  String get txn_new_title => 'Transaksi Baru';

  @override
  String get txn_record_expense_subtitle =>
      'Catat pengeluaran yang Anda lakukan';

  @override
  String get txn_record_income_subtitle => 'Catat pemasukan yang Anda terima';

  @override
  String get txn_amount_label => 'Jumlah';

  @override
  String get txn_category_label => 'Kategori';

  @override
  String get txn_note_optional_label => 'Catatan (opsional)';

  @override
  String get txn_date_label => 'Tanggal';

  @override
  String get txn_note_hint =>
      'cth., Makan siang bersama teman, Belanja dapur...';

  @override
  String txn_view_all_categories(int count) {
    return 'Lihat Semua ($count)';
  }

  @override
  String txn_more_count(int count) {
    return 'Lainnya ($count)';
  }

  @override
  String get txn_category_selected => 'Dipilih';

  @override
  String get txn_more_categories => 'Kategori Lainnya';

  @override
  String txn_more_options_count(int count) {
    return '+$count opsi lainnya';
  }

  @override
  String get txn_view_all_category_options => 'Lihat semua opsi kategori';

  @override
  String get txn_expense_categories_title => 'Kategori Pengeluaran';

  @override
  String get txn_income_categories_title => 'Kategori Pemasukan';

  @override
  String txn_categories_available(int count) {
    return '$count kategori tersedia';
  }

  @override
  String get txn_search_categories_hint => 'Cari kategori...';

  @override
  String get txn_no_categories_found => 'Kategori tidak ditemukan';

  @override
  String get txn_delete_category_title => 'Hapus Kategori?';

  @override
  String txn_delete_category_confirm(String name) {
    return 'Apakah Anda yakin ingin menghapus \"$name\"?\n\nTransaksi yang sudah ada dengan kategori ini akan tetap tersimpan, tetapi kategori ini akan dihapus dari daftar Anda.';
  }

  @override
  String txn_category_deleted(String name) {
    return 'Kategori \"$name\" dihapus';
  }

  @override
  String txn_delete_category_error(String error) {
    return 'Gagal menghapus kategori: $error';
  }

  @override
  String get txn_update_expense => 'Perbarui Pengeluaran';

  @override
  String get txn_update_income => 'Perbarui Pemasukan';

  @override
  String get txn_save_expense => 'Simpan Pengeluaran';

  @override
  String get txn_save_income => 'Simpan Pemasukan';

  @override
  String get txn_error_enter_amount => 'Silakan masukkan jumlah';

  @override
  String get txn_error_valid_amount => 'Silakan masukkan jumlah yang valid';

  @override
  String get txn_error_select_category => 'Silakan pilih kategori';

  @override
  String get txn_updated_online => 'Transaksi diperbarui!';

  @override
  String get txn_updated_offline =>
      'Transaksi diperbarui secara lokal! (Akan disinkronkan saat online)';

  @override
  String get txn_saved_online => 'Transaksi disimpan!';

  @override
  String get txn_saved_offline =>
      'Transaksi disimpan secara lokal! (Akan disinkronkan saat online)';

  @override
  String get txn_save_failed => 'Gagal menyimpan. Silakan coba lagi.';

  @override
  String get cat_create_title => 'Buat Kategori';

  @override
  String get cat_add_custom_expense => 'Tambah kategori pengeluaran kustom';

  @override
  String get cat_add_custom_income => 'Tambah kategori pemasukan kustom';

  @override
  String get cat_preview_default => 'Pratinjau Kategori';

  @override
  String get cat_expense_custom_subtitle => 'Pengeluaran • Kategori Kustom';

  @override
  String get cat_income_custom_subtitle => 'Pemasukan • Kategori Kustom';

  @override
  String get cat_preview_badge => 'PRATINJAU';

  @override
  String get cat_name_label => 'Nama Kategori';

  @override
  String get cat_name_hint => 'cth., Starbucks, Buku, Gym';

  @override
  String get cat_color_label => 'Warna Kategori';

  @override
  String get cat_choose_icon_label => 'Pilih Ikon';

  @override
  String get cat_save_button => 'Simpan Kategori';

  @override
  String cat_added_success(String name) {
    return 'Kategori \"$name\" ditambahkan';
  }

  @override
  String get detail_appbar_title => 'Detail Transaksi';

  @override
  String get detail_subtitle_income => 'Pemasukan • Dicatat di Buddy';

  @override
  String get detail_subtitle_expense => 'Pengeluaran • Dicatat di Buddy';

  @override
  String get detail_badge_auto => 'Otomatis';

  @override
  String get detail_total_income_received => 'Total Pemasukan Diterima';

  @override
  String get detail_total_amount_spent => 'Total Jumlah Dikeluarkan';

  @override
  String get detail_recorded_in_buddy => 'Dicatat di Buddy';

  @override
  String get detail_meta_time_label => 'Waktu';

  @override
  String get detail_meta_time_subvalue => 'Dicatat pada';

  @override
  String get detail_meta_category_subvalue => 'Klasifikasi';

  @override
  String get detail_meta_id_label => 'ID Transaksi';

  @override
  String get detail_meta_id_subvalue => 'Referensi Sistem';

  @override
  String get detail_entry_source_header => 'SUMBER INPUT';

  @override
  String get detail_source_manual_name => 'Input Manual';

  @override
  String get detail_source_manual_sub => 'Dibuat secara manual di Buddy';

  @override
  String get detail_source_manual_badge => 'Manual';

  @override
  String get detail_source_bank_sms => 'SMS Bank';

  @override
  String get detail_source_smart_auto => 'Deteksi Otomatis Pintar';

  @override
  String get detail_source_auto_payment => 'Pembayaran terdeteksi otomatis';

  @override
  String get detail_source_auto_bank_alert =>
      'Pemberitahuan bank terdeteksi otomatis';

  @override
  String get detail_source_smart_sms => 'Deteksi SMS Pintar';

  @override
  String get detail_source_auto_sms => 'Terdeteksi otomatis via SMS';

  @override
  String get detail_source_auto_generic => 'Terdeteksi otomatis';

  @override
  String get detail_source_auto_app => 'Aplikasi terdeteksi otomatis';

  @override
  String get detail_source_auto_card => 'Kartu/pembayaran terdeteksi otomatis';

  @override
  String get detail_notes_and_remarks => 'CATATAN & KETERANGAN';

  @override
  String get detail_open_receipt => 'Buka Tanda Terima';

  @override
  String get detail_sheet_title => 'Tanda Terima & Ekspor';

  @override
  String get detail_sheet_subtitle => 'Laporan PDF Digital siap';

  @override
  String get detail_action_open_title => 'Buka Dokumen';

  @override
  String get detail_action_open_sub =>
      'Lihat tanda terima resolusi tinggi di perangkat Anda';

  @override
  String get detail_action_share_title => 'Bagikan Tanda Terima PDF';

  @override
  String get detail_action_share_sub =>
      'Kirim via WhatsApp, Email, Telegram, atau AirDrop';

  @override
  String get detail_action_print_title => 'Cetak Tanda Terima';

  @override
  String get detail_action_print_sub =>
      'Kirim ke printer nirkabel yang terhubung';

  @override
  String get detail_delete_title => 'Hapus transaksi?';

  @override
  String get detail_delete_confirm =>
      'Apakah Anda yakin ingin menghapus transaksi ini? Tindakan ini tidak dapat dibatalkan.';

  @override
  String detail_pdf_error(String error) {
    return 'Gagal membuat PDF: $error';
  }

  @override
  String get filtered_title_all => 'Semua Transaksi';

  @override
  String get filtered_title_income => 'Transaksi Pemasukan';

  @override
  String get filtered_title_expense => 'Transaksi Pengeluaran';

  @override
  String get filtered_toggle_today => 'Hari Ini';

  @override
  String get filtered_toggle_this_month => 'Bulan Ini';

  @override
  String get filtered_total_label => 'Total';

  @override
  String get filtered_empty_all => 'Tidak ada transaksi';

  @override
  String get filtered_empty_income => 'Tidak ada transaksi pemasukan';

  @override
  String get filtered_empty_expense => 'Tidak ada transaksi pengeluaran';

  @override
  String filtered_empty_for_date(String date) {
    return 'untuk $date';
  }

  @override
  String get stats_appbar_title => 'Statistik';

  @override
  String get stats_pdf_no_txns =>
      'Tidak ada transaksi ditemukan untuk periode ini';

  @override
  String get stats_report_daily => 'Laporan Harian';

  @override
  String get stats_report_weekly => 'Laporan Mingguan';

  @override
  String get stats_report_monthly => 'Laporan Bulanan';

  @override
  String get stats_report_yearly => 'Laporan Tahunan';

  @override
  String get stats_report_ready => 'Laporan siap';

  @override
  String get stats_pdf_open => 'Buka PDF';

  @override
  String get stats_pdf_share => 'Bagikan PDF';

  @override
  String get stats_pdf_print => 'Cetak PDF';

  @override
  String get stats_picker_select_day => 'Pilih hari';

  @override
  String get stats_picker_select_week => 'Pilih minggu';

  @override
  String get stats_picker_select_month => 'Pilih bulan';

  @override
  String get stats_picker_select_year => 'Pilih tahun';

  @override
  String get stats_this_week => 'Minggu ini';

  @override
  String get stats_last_week => 'Minggu lalu';

  @override
  String get stats_period_day => 'Hari';

  @override
  String get stats_period_week => 'Minggu';

  @override
  String get stats_period_month => 'Bulan';

  @override
  String get stats_period_year => 'Tahun';

  @override
  String get stats_mode_chart => 'Grafik';

  @override
  String get stats_mode_calendar => 'Kalender';

  @override
  String get stats_total_spent => 'Total pengeluaran';

  @override
  String get stats_total_earned => 'Total pemasukan';

  @override
  String stats_pct_of_total(String pct) {
    return '$pct% dari total';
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
  String get stats_compare_yesterday => 'kemarin';

  @override
  String get stats_compare_last_week => 'minggu lalu';

  @override
  String get stats_compare_last_month => 'bulan lalu';

  @override
  String get stats_compare_last_year => 'tahun lalu';

  @override
  String stats_reset_filter(String name) {
    return 'Reset: $name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '$pct% vs $period';
  }

  @override
  String get stats_tap_slice_to_filter => 'Ketuk bagian grafik untuk memfilter';

  @override
  String get stats_no_txns_today =>
      'Tidak ada transaksi dicatat untuk hari ini';

  @override
  String stats_nothing_recorded(String range) {
    return 'Tidak ada yang dicatat untuk $range';
  }

  @override
  String get stats_category_breakdown => 'Rincian Kategori';

  @override
  String get stats_reset => 'Reset';

  @override
  String get stats_peak_none => 'Tidak ada';

  @override
  String get stats_avg_txn => 'Rata-rata / Trx';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString transaksi hari ini',
      one: '1 transaksi hari ini',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => 'Rata-rata Bulanan';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString bulan aktif',
      one: '1 bulan aktif',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => 'Rata-rata Harian';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hari aktif',
      one: '1 hari aktif',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => 'Pengeluaran Tertinggi';

  @override
  String get stats_peak_income => 'Pemasukan Tertinggi';

  @override
  String stats_peak_label(String label) {
    return 'Puncak · $label';
  }

  @override
  String get stats_no_activity => 'Tidak ada aktivitas';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString transaksi',
      one: '1 transaksi',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => 'Tidak ada pengeluaran di sini';

  @override
  String get stats_empty_title_income => 'Tidak ada pemasukan di sini';

  @override
  String get stats_empty_sub =>
      'Gunakan panah di atas untuk melihat periode lain.';

  @override
  String get stats_no_txns_found => 'Tidak ada transaksi yang ditemukan.';

  @override
  String get debt_snack_separate_on =>
      'Mode Terpisah AKTIF: Utang-piutang tidak memengaruhi saldo dompet utama Anda';

  @override
  String get debt_snack_separate_off =>
      'Mode Gabungan: Utang-piutang ditambahkan ke saldo dompet utama Anda';

  @override
  String get debt_title => 'Pinjam & Pinjamkan';

  @override
  String get debt_subtitle =>
      'Lacak utang, piutang, dan pelunasan bersama teman';

  @override
  String get debt_separate_toggle => 'Terpisah';

  @override
  String get debt_hero_net_balance => 'Saldo Bersih';

  @override
  String get debt_hero_to_receive_lent => 'Piutang (Dipinjamkan)';

  @override
  String get debt_hero_to_pay_borrowed => 'Utang (Dipinjam)';

  @override
  String get debt_hero_all_settled => 'Semua Lunas';

  @override
  String get debt_hero_you_are_owed_net => 'Total piutang bersih Anda';

  @override
  String get debt_hero_you_owe_net => 'Total utang bersih Anda';

  @override
  String get debt_hero_no_pending_dues => 'Tidak Ada Tagihan Tertunda';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Piutang Menunggu Diterima',
      one: '1 Piutang Menunggu Diterima',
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
      other: '$countString Utang Menunggu Dibayar',
      one: '1 Utang Menunggu Dibayar',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => 'Piutang';

  @override
  String get debt_tab_to_pay => 'Utang';

  @override
  String get debt_sync_dialog_title => 'Pisahkan Utang-Piutang?';

  @override
  String get debt_sync_dialog_subtitle =>
      'Pilih apakah uang pinjam & pinjamkan pribadi memengaruhi saldo dompet utama Anda.';

  @override
  String get debt_sync_keep_separate => 'Tetap Terpisah';

  @override
  String get debt_sync_on_desc => 'AKTIF: Utang-piutang hanya ada di tab ini';

  @override
  String get debt_sync_off_desc =>
      'MATI (Bawaan): Utang-piutang digabungkan dengan saldo dompet Anda';

  @override
  String get debt_sync_bullet1_title => 'Saat MATI (Bawaan — Gabungan)';

  @override
  String get debt_sync_bullet1_desc =>
      'Uang yang dipinjam teman ditambahkan ke total saldo Anda. Uang yang Anda pinjam dari orang lain dikurangkan. Keduanya terlihat di Beranda dan Statistik.';

  @override
  String get debt_sync_bullet2_title => 'Saat AKTIF (Terpisah)';

  @override
  String get debt_sync_bullet2_desc =>
      'Pinjam & Pinjamkan hanya berada di tab ini. Saldo dompet utama dan statistik Anda akan mengabaikan utang-piutang teman sepenuhnya.';

  @override
  String get debt_sync_bullet3_title => 'Tersimpan di Akun Anda';

  @override
  String get debt_sync_bullet3_desc =>
      'Pilihan Anda secara otomatis diingat saat aplikasi dibuka kembali atau diinstal ulang.';

  @override
  String get debt_sync_got_it => 'Mengerti';

  @override
  String get debt_status_all => 'Semua';

  @override
  String get debt_status_pending => 'Tertunda';

  @override
  String get debt_status_settled => 'Lunas';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return 'Dibayar tepat waktu ($date)';
  }

  @override
  String get debt_status_paid_on_time => 'Dibayar tepat waktu';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return 'Dibayar terlambat ${days}h ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return 'Dibayar terlambat ${days}h';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return 'Lunas pada $date';
  }

  @override
  String get debt_status_settled_alone => 'Lunas';

  @override
  String get debt_status_due_today => 'Jatuh Tempo Hari Ini!';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Terlambat $count hari',
      one: 'Terlambat 1 hari',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => 'Jatuh tempo besok';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jatuh tempo dalam $count hari',
      one: 'Jatuh tempo dalam 1 hari',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => 'Teman (Dipinjamkan)';

  @override
  String get debt_fallback_friend_borrowed => 'Teman (Dipinjam)';

  @override
  String debt_given_on_date(String date) {
    return 'Diberikan pada $date';
  }

  @override
  String debt_taken_on_date(String date) {
    return 'Diterima pada $date';
  }

  @override
  String get debt_repayment_progress => 'Progres Pelunasan';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '$percent% • Dibayar $paid dari $total';
  }

  @override
  String debt_repay_date(String date) {
    return 'Bayar: $date';
  }

  @override
  String get debt_action_remind => 'Ingatkan';

  @override
  String get debt_action_settle => 'Lunasi';

  @override
  String get debt_action_repay => 'Bayar';

  @override
  String get debt_action_reopen => 'Buka kembali';

  @override
  String get debt_empty_filtered_title => 'Tidak ada catatan yang cocok';

  @override
  String get debt_empty_title => 'Belum ada catatan pinjam atau pinjamkan';

  @override
  String get debt_empty_filtered_subtitle => 'Coba pilih filter lain di atas';

  @override
  String get debt_empty_subtitle =>
      'Pinjamkan uang ke teman atau lacak apa yang Anda pinjam.\nPelacakan pengeluaran & pemasukan otomatis sudah terpasang!';

  @override
  String get debt_empty_show_all => 'Tampilkan Semua Catatan';

  @override
  String get debt_empty_add_first => 'Tambah Catatan Pertama';

  @override
  String get debt_tab_lent => 'Dipinjamkan';

  @override
  String get debt_tab_borrowed => 'Dipinjam';

  @override
  String get debt_sheet_edit_title => 'Edit Catatan Utang-Piutang';

  @override
  String get debt_sheet_new_lent_title => 'Catatan Pinjaman Baru (Piutang)';

  @override
  String get debt_sheet_new_borrow_title => 'Catatan Utang Baru (Dipinjam)';

  @override
  String get debt_sheet_lent_sub =>
      'Catat uang yang Anda berikan untuk ditagih nanti';

  @override
  String get debt_sheet_borrow_sub =>
      'Catat uang yang Anda pinjam untuk dibayar nanti';

  @override
  String get debt_contact_select_title => 'Pilih Kontak Sebelumnya';

  @override
  String get debt_contact_search_hint => 'Cari nama kontak...';

  @override
  String get debt_contact_empty => 'Kontak tidak ditemukan';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count catatan jatuh tempo',
      one: '1 catatan jatuh tempo',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => 'Tanggal Pelunasan';

  @override
  String get debt_date_lent => 'Tanggal Meminjamkan';

  @override
  String get debt_date_borrowed => 'Tanggal Meminjam';

  @override
  String get debt_error_enter_valid_amount =>
      'Silakan masukkan jumlah yang valid';

  @override
  String get debt_error_enter_contact => 'Silakan masukkan nama kontak';

  @override
  String get debt_snack_updated_offline =>
      'Catatan diperbarui secara lokal! (Akan disinkronkan saat online)';

  @override
  String get debt_snack_saved_offline =>
      'Catatan disimpan secara lokal! (Akan disinkronkan saat online)';

  @override
  String get debt_snack_updated => 'Catatan diperbarui!';

  @override
  String get debt_snack_lent_saved => 'Catatan pinjaman (piutang) disimpan!';

  @override
  String get debt_snack_borrow_saved => 'Catatan utang disimpan!';

  @override
  String debt_snack_save_failed(String error) {
    return 'Gagal menyimpan: $error';
  }

  @override
  String get debt_error_enter_amount => 'Masukkan jumlah';

  @override
  String get debt_error_enter_valid_number => 'Masukkan angka yang valid';

  @override
  String get debt_amount_label => 'Jumlah';

  @override
  String get debt_contact_hint_lent => 'Nama teman atau kontak';

  @override
  String get debt_contact_hint_borrow => 'Nama pemberi pinjaman atau kontak';

  @override
  String get debt_error_contact_required => 'Nama kontak wajib diisi';

  @override
  String get debt_contact_recent_label => 'Terkini:';

  @override
  String get debt_contact_suggestions_label => 'Saran:';

  @override
  String debt_contact_more_count(int count) {
    return '+$count lagi';
  }

  @override
  String get debt_timeline_title => 'Jadwal Pelunasan';

  @override
  String get debt_timeline_overdue => 'Terlewat Jatuh Tempo';

  @override
  String debt_timeline_days_remaining(int days) {
    return 'sisa ${days}h';
  }

  @override
  String debt_timeline_in_days(int days) {
    return 'Dalam $days hari';
  }

  @override
  String get debt_quick_3_days => '+3 Hari';

  @override
  String get debt_quick_1_week => '+1 Minggu';

  @override
  String get debt_quick_2_weeks => '+2 Minggu';

  @override
  String get debt_quick_1_month => '+1 Bulan';

  @override
  String get debt_urgency_flexible => 'Fleksibel';

  @override
  String get debt_urgency_normal => 'Normal';

  @override
  String get debt_urgency_strict => 'Ketat';

  @override
  String get debt_note_hint => 'Catatan atau alasan (opsional)';

  @override
  String get debt_remind_switch_label => 'Ingatkan pada hari jatuh tempo';

  @override
  String get debt_btn_update => 'Perbarui Catatan';

  @override
  String get debt_btn_save_lent => 'Simpan Catatan Piutang';

  @override
  String get debt_btn_save_borrow => 'Simpan Catatan Utang';

  @override
  String debt_reminder_subject(String amount) {
    return 'Pengingat Pembayaran ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return 'Halo $name,\n\nSemoga harimu menyenangkan! Sekadar pengingat mengenai $amount yang dipinjam pada $date.\nSesuai kesepakatan, tanggal pembayaran adalah $dueDate.\n\nBeri tahu saya jika sudah siap untuk transfer. Terima kasih!';
  }

  @override
  String debt_snack_share_failed(String error) {
    return 'Gagal membagikan: $error';
  }

  @override
  String get debt_settle_title_lent => 'Pelunasan Jumlah Piutang';

  @override
  String get debt_settle_title_borrow => 'Catat Pembayaran Utang';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • Sisa: $remaining';
  }

  @override
  String get debt_settle_prompt_lent =>
      'Berapa banyak yang mereka bayarkan kembali?';

  @override
  String get debt_settle_prompt_borrow =>
      'Berapa banyak yang Anda bayarkan kembali?';

  @override
  String get debt_settle_full_chip => 'Penuh';

  @override
  String get debt_settle_note_hint =>
      'Catatan (opsional, cth. Transfer, Tunai, Bagian 1)';

  @override
  String get debt_settle_label_settling => 'Melunasi';

  @override
  String get debt_settle_label_fully_settled => '✅ Lunas Sepenuhnya';

  @override
  String get debt_settle_label_remaining => 'Sisa';

  @override
  String get debt_settle_value_done => 'Selesai!';

  @override
  String get debt_settle_record_as_income =>
      'Catat sebagai Pemasukan di pelacak Anda';

  @override
  String get debt_settle_record_as_expense =>
      'Catat sebagai Pengeluaran di pelacak Anda';

  @override
  String get debt_snack_fully_settled => 'Lunas sepenuhnya!';

  @override
  String debt_snack_partial_payment(String amount) {
    return 'Pembayaran sebagian sebesar $amount dicatat.';
  }

  @override
  String get debt_btn_confirm_full_settlement => 'Konfirmasi Pelunasan Penuh';

  @override
  String get debt_btn_confirm_full_repayment => 'Konfirmasi Pembayaran Penuh';

  @override
  String get debt_btn_record_partial_settlement => 'Catat Pelunasan Sebagian';

  @override
  String get debt_btn_record_partial_repayment => 'Catat Pembayaran Sebagian';

  @override
  String get debt_snack_reopened => 'Catatan dibuka kembali sebagai tertunda';

  @override
  String get debt_detail_title => 'Detail Catatan Utang-Piutang';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • Uang Dipinjamkan';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • Uang Dipinjam';
  }

  @override
  String get debt_detail_direction_lent => 'Anda Meminjamkan (Piutang)';

  @override
  String get debt_detail_direction_borrowed => 'Anda Meminjam (Utang)';

  @override
  String get debt_detail_amount_fully_settled => 'Lunas Sepenuhnya';

  @override
  String get debt_detail_amount_remaining => 'Sisa Saldo';

  @override
  String get debt_detail_amount_to_receive => 'Jumlah yang Akan Diterima';

  @override
  String get debt_detail_amount_to_repay => 'Jumlah yang Akan Dibayar';

  @override
  String debt_detail_of_original(String amount) {
    return 'dari $amount';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return 'Dibayar: $amount ($percent%)';
  }

  @override
  String get debt_detail_100_repaid => '100% Lunas';

  @override
  String debt_detail_left_amount(String amount) {
    return 'Sisa: $amount';
  }

  @override
  String get debt_detail_meta_initiated => 'Tanggal Dimulai';

  @override
  String debt_detail_repaid_on(String date) {
    return 'Dibayar pada $date';
  }

  @override
  String get debt_detail_settled => 'Lunas';

  @override
  String get debt_detail_due_today => 'Jatuh tempo hari ini';

  @override
  String debt_detail_days_overdue(num days) {
    return 'terlambat ${days}h';
  }

  @override
  String debt_detail_in_days(num days) {
    return 'Dalam $days hari';
  }

  @override
  String get debt_detail_notif_active =>
      'Pengingat notifikasi tanggal jatuh tempo aktif';

  @override
  String get debt_detail_note_label => 'Catatan';

  @override
  String debt_detail_history_title(int count) {
    return 'Riwayat Pelunasan ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return 'Total: +$amount';
  }

  @override
  String get debt_settlement_note_full => 'Pelunasan penuh';

  @override
  String get debt_settlement_note_partial => 'Pembayaran sebagian';

  @override
  String get debt_btn_record_settlement => 'Catat Pelunasan';

  @override
  String get debt_btn_record_repayment => 'Catat Pembayaran';

  @override
  String get debt_btn_send_whatsapp => 'Kirim Pengingat WhatsApp';

  @override
  String get debt_btn_reopen => 'Buka Kembali sebagai Tagihan Tertunda';

  @override
  String get debt_status_due_today_caps => 'Jatuh Tempo Hari Ini';

  @override
  String debt_status_overdue_days_abs(num days) {
    return 'Terlambat $days hari';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return 'Tertunda • Jatuh tempo dalam $days hari';
  }

  @override
  String get debt_delete_dialog_title => 'Hapus Catatan?';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return 'Apakah Anda yakin ingin menghapus catatan utang-piutang ini untuk $name ($amount)?';
  }

  @override
  String get debt_delete_linked_txn =>
      'Hapus juga transaksi Pengeluaran/Pemasukan terkait';

  @override
  String get debt_snack_deleted => 'Catatan dihapus';

  @override
  String get offline_banner_offline =>
      'Anda sedang offline • Bekerja secara lokal';

  @override
  String get offline_banner_online =>
      'Kembali online • Menyinkronkan perubahan';

  @override
  String get offline_banner_check => 'Periksa';

  @override
  String get currency_picker_title_existing => 'Pilih Negara & Mata Uang Anda';

  @override
  String get currency_picker_title_normal => 'Negara & Mata Uang';

  @override
  String get currency_picker_note_existing =>
      'Buddy kini mendukung 195+ negara! Silakan pilih negara Anda agar logo uang dan pelacakan otomatis sesuai dengan mata uang lokal Anda. Jumlah transaksi yang ada tetap tidak berubah.';

  @override
  String get currency_picker_note_normal =>
      'Mengubah mata uang hanya memperbarui simbol tampilan dan aturan pelacakan otomatis. Jumlah transaksi yang ada tidak dikonversi.';

  @override
  String get currency_picker_search_hint => 'Cari negara atau mata uang...';

  @override
  String get currency_picker_select_country => 'Pilih negara';

  @override
  String currency_picker_save(String flag, String code) {
    return 'Simpan — $flag $code';
  }

  @override
  String get guest_modal_saved_google =>
      'Akun disimpan dengan Google! Data tersimpan.';

  @override
  String get guest_modal_merged_success =>
      'Berhasil digabungkan! Semua data tamu tersimpan.';

  @override
  String get guest_modal_linked_google =>
      'Akun ditautkan dengan Google! Data tersimpan.';

  @override
  String get guest_modal_merged_guest_added =>
      'Berhasil digabungkan! Data tamu ditambahkan ke akun.';

  @override
  String get guest_modal_created_success =>
      'Akun dibuat! Semua data Anda tersimpan.';

  @override
  String get guest_modal_signed_in_merged =>
      'Berhasil masuk! Transaksi tamu digabungkan ke dalam akun.';

  @override
  String get guest_modal_existing_title => 'Akun yang Sudah Ada Ditemukan';

  @override
  String guest_modal_existing_msg(String email) {
    return 'Akun dengan $email sudah ada. Apakah Anda ingin menggabungkan semua transaksi tamu Anda ke akun ini?';
  }

  @override
  String get guest_modal_btn_merge => 'Gabungkan Data';

  @override
  String get guest_modal_account_exists_title => 'Akun Sudah Terdaftar';

  @override
  String guest_modal_account_exists_msg(String email) {
    return 'Akun untuk $email sudah terdaftar. Apakah Anda ingin beralih ke Masuk dan menggabungkan data tamu Anda?';
  }

  @override
  String get guest_modal_btn_signin_merge => 'Masuk & Gabungkan';

  @override
  String get guest_modal_header_save => 'Simpan Akun Anda';

  @override
  String get guest_modal_sub_preserve =>
      'Simpan semua transaksi Anda secara permanen';

  @override
  String get guest_modal_sub_merge =>
      'Gabungkan data tamu Anda ke akun yang sudah ada';

  @override
  String get guest_modal_google_save => 'Simpan dengan Google';

  @override
  String get guest_modal_google_signin => 'Masuk & Gabungkan dengan Google';

  @override
  String get guest_modal_divider_save => 'atau simpan dengan email';

  @override
  String get guest_modal_divider_signin => 'atau masuk dengan email';

  @override
  String get guest_modal_btn_save_account => 'Simpan Akun';

  @override
  String get guest_modal_btn_signin_merge_data => 'Masuk & Gabungkan Data';

  @override
  String get guest_modal_loading_saving => 'Menyimpan akun...';

  @override
  String get guest_modal_loading_merging => 'Menggabungkan data...';

  @override
  String get guest_modal_hint_password_create =>
      'Buat kata sandi (min. 6 karakter)';

  @override
  String get guest_modal_hint_password_enter => 'Masukkan kata sandi akun Anda';

  @override
  String get profile_action_loading => 'Harap tunggu...';

  @override
  String get profile_action_loading_moment => 'Mohon tunggu sebentar...';

  @override
  String get profile_member_recent => 'Terkini';

  @override
  String get profile_section_appearance => 'Tampilan';

  @override
  String get profile_section_help => 'Bantuan & dukungan';

  @override
  String get profile_rate_playstore => 'Beri nilai di Play Store';

  @override
  String get profile_rate_playstore_sub =>
      'Jika Anda menyukai Buddy, silakan berikan ulasan';

  @override
  String get profile_report_bug => 'Laporkan bug';

  @override
  String get profile_request_feature => 'Minta fitur baru';

  @override
  String get profile_buy_chai => 'Traktir saya kopi ☕';

  @override
  String get profile_privacy_policy => 'Kebijakan privasi';

  @override
  String get profile_terms => 'Ketentuan layanan';

  @override
  String get profile_section_account => 'Akun';

  @override
  String get profile_signin_save => 'Masuk / Simpan Akun';

  @override
  String get profile_signin_save_sub =>
      'Simpan semua data tamu Anda secara permanen';

  @override
  String get profile_logout => 'Keluar';

  @override
  String get profile_delete_account => 'Hapus akun';

  @override
  String get profile_delete_account_sub =>
      'Menghapus data Anda secara permanen';

  @override
  String get profile_guest_banner_title => 'Simpan Data Tamu Anda';

  @override
  String get profile_guest_banner_sub =>
      'Masuk atau buat akun untuk menyinkronkan secara permanen.';

  @override
  String get profile_guest_user => 'Pengguna Tamu';

  @override
  String get profile_add_name => 'Tambahkan nama Anda';

  @override
  String get profile_guest_signin_badge => 'Masuk';

  @override
  String get profile_guest_tap_save =>
      'Ketuk untuk masuk & simpan transaksi Anda';

  @override
  String profile_member_since(String date) {
    return 'Anggota sejak $date';
  }

  @override
  String get profile_balance_this_month => 'Saldo bulan ini';

  @override
  String get profile_income_chip => 'Pemasukan';

  @override
  String get profile_expenses_chip => 'Pengeluaran';

  @override
  String get profile_stat_top_category => 'Kategori teratas';

  @override
  String get profile_stat_saved => 'Disimpan';

  @override
  String get profile_stat_transactions => 'Transaksi';

  @override
  String get profile_theme_system => 'Sistem';

  @override
  String get profile_theme_light => 'Terang';

  @override
  String get profile_theme_dark => 'Gelap';

  @override
  String get profile_name_updated => 'Nama diperbarui';

  @override
  String get profile_edit_name_title => 'Edit Nama';

  @override
  String get profile_edit_name_sub =>
      'Masukkan nama yang ingin Anda tampilkan di profil dan laporan Anda.';

  @override
  String get profile_edit_name_hint => 'Nama Anda';

  @override
  String get profile_btn_cancel => 'Batal';

  @override
  String get profile_btn_save => 'Simpan';

  @override
  String get profile_logout_guest_title => 'Keluar sebagai tamu?';

  @override
  String get profile_logout_guest_msg =>
      'Semua transaksi, kategori, dan utang-piutang Anda akan dihapus secara permanen.\n\nSimpan akun Anda terlebih dahulu untuk menjaga semua data tetap aman!';

  @override
  String get profile_logout_guest_btn_delete => 'Keluar & hapus';

  @override
  String get profile_logout_guest_btn_save => 'Simpan Akun Dulu';

  @override
  String get profile_logout_title => 'Keluar?';

  @override
  String get profile_logout_msg =>
      'Anda harus masuk lagi untuk mengakses data Anda.';

  @override
  String get profile_action_clearing_guest => 'Menghapus data tamu...';

  @override
  String get profile_action_logging_out => 'Sedang keluar...';

  @override
  String get profile_delete_title => 'Hapus akun?';

  @override
  String get profile_delete_msg =>
      'Ini akan menghapus akun dan semua data Anda secara permanen. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get profile_delete_btn_confirm => 'Hapus';

  @override
  String get profile_delete_cannot_undo =>
      'Tindakan ini tidak dapat dibatalkan.';

  @override
  String get profile_action_deleting_account => 'Menghapus akun...';

  @override
  String get profile_delete_success => 'Akun berhasil dihapus';

  @override
  String get profile_verify_title => 'Verifikasi Diperlukan';

  @override
  String get profile_verify_msg =>
      'Google memerlukan verifikasi identitas untuk menghapus akun Anda. Apakah Anda ingin memverifikasi dengan Google sekarang?';

  @override
  String get profile_verify_btn_confirm => 'Verifikasi & Hapus';

  @override
  String get profile_verify_cancelled => 'Penghapusan akun dibatalkan.';

  @override
  String get profile_action_verifying_google => 'Memverifikasi identitas...';

  @override
  String get profile_verify_google_cancelled =>
      'Verifikasi Google dibatalkan. Akun tidak dihapus.';

  @override
  String get profile_action_verifying_pwd => 'Memverifikasi kata sandi...';

  @override
  String get profile_verify_pwd_incorrect =>
      'Kata sandi salah. Akun tidak dihapus.';

  @override
  String get profile_final_confirm_title => 'Konfirmasi Terakhir';

  @override
  String get profile_final_confirm_prefix => 'Silakan ketik ';

  @override
  String get profile_final_confirm_keyword => 'HAPUS';

  @override
  String get profile_final_confirm_suffix =>
      ' di bawah untuk menghapus akun dan semua data Anda secara permanen.';

  @override
  String get profile_final_confirm_btn => 'Hapus Semuanya';

  @override
  String get profile_pwd_confirm_title => 'Konfirmasi Kata Sandi';

  @override
  String get profile_pwd_confirm_msg =>
      'Silakan masukkan kata sandi akun Anda untuk mengizinkan penghapusan permanen.';

  @override
  String get profile_pwd_confirm_hint => 'Kata sandi Anda';

  @override
  String get profile_pwd_confirm_btn => 'Hapus Akun';

  @override
  String profile_snack_error(String error) {
    return 'Kesalahan: $error';
  }

  @override
  String get feedback_err_play_store => 'Tidak dapat membuka Google Play Store';

  @override
  String feedback_info_email_copied(String email) {
    return 'Aplikasi email tidak ditemukan. Email pengembang ($email) disalin ke papan klip!';
  }

  @override
  String support_snack_copied(String url) {
    return 'Tautan dukungan disalin ke papan klip: $url';
  }

  @override
  String get support_prompt_title => 'Menikmati Buddy?';

  @override
  String get support_prompt_msg =>
      'Anda telah melacak pengeluaran Anda dengan Buddy selama lebih dari sebulan! 💛\n\nBuddy sepenuhnya gratis dan tanpa iklan. Jika aplikasi ini mempermudah kehidupan finansial Anda, pertimbangkan untuk mentraktir pengembang secangkir kopi untuk mendukung perkembangan aplikasi ini!';

  @override
  String get support_prompt_btn_chai => 'Traktir Kopi Pengembang ☕';

  @override
  String get support_prompt_btn_rate => 'Beri Nilai Aplikasi / Kirim Masukan';

  @override
  String get support_prompt_btn_later => 'Mungkin nanti';

  @override
  String legal_err_cannot_open(String label) {
    return 'Tidak dapat membuka $label';
  }

  @override
  String legal_err_opening(String label, String error) {
    return 'Terjadi kesalahan saat membuka $label: $error';
  }

  @override
  String get nav_home => 'Beranda';

  @override
  String get nav_stats => 'Statistik';

  @override
  String get nav_debts => 'Utang Piutang';

  @override
  String get nav_profile => 'Profil';

  @override
  String csv_import_err_prefix(String error) {
    return 'Kesalahan impor: $error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return 'Impor gagal: $message';
  }

  @override
  String get csv_import_btn_keep_saved => 'Tetap simpan';

  @override
  String get csv_import_btn_undo_now => 'Batalkan sekarang';

  @override
  String csv_import_undo_failed(String error) {
    return 'Gagal membatalkan: $error';
  }

  @override
  String get csv_import_no_categories_type =>
      'Tidak ada kategori yang ditemukan untuk tipe ini';

  @override
  String get settings_btn_enable => 'Aktifkan';

  @override
  String get notif_action_yes => '✅ Ya, Tambahkan';

  @override
  String get notif_action_no => '❌ Tidak, Abaikan';

  @override
  String notif_duplicate_big_text(int count) {
    return 'Ditemukan $count transaksi serupa dalam 24 jam terakhir.\n\nKetuk \"Ya\" untuk menambahkan transaksi ini atau \"Tidak\" untuk mengabaikannya.';
  }

  @override
  String get notif_duplicate_big_title => '⚠️ Kemungkinan Duplikat';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ Transaksi Duplikat?';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) - Ditemukan $count serupa';
  }

  @override
  String get notif_added_big_text =>
      'Transaksi Anda telah ditambahkan secara otomatis ke pelacak pengeluaran Anda.';

  @override
  String get notif_added_title => '✅ Transaksi Ditambahkan';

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
    return '📅 Mendatang: $person berutang $amount';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 Mendatang: Anda berutang $amount kepada $person';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return '$person dijadwalkan membayar kembali $amount dalam 2 hari. Anda mungkin ingin mengirimkan pengingat!';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return 'Pembayaran kembali $amount kepada $person jatuh tempo dalam 2 hari. Rencanakan lebih awal!';
  }

  @override
  String get notif_debt_advance_summary => 'Jatuh tempo dalam 2 hari';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 Pelunasan Jatuh Tempo Hari Ini: $person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 Pelunasan Jatuh Tempo Hari Ini: $person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return '$person dijadwalkan membayar $amount hari ini. Ketuk untuk memeriksa detailnya!';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return 'Hari ini adalah tanggal jadwal pembayaran kembali $amount kepada $person.';
  }

  @override
  String get notif_debt_due_summary_lend => 'Pelunasan Peminjam Jatuh Tempo';

  @override
  String get notif_debt_due_summary_borrow =>
      'Pelunasan Pemberi Pinjaman Jatuh Tempo';

  @override
  String csv_export_err_prefix(String error) {
    return 'Kesalahan ekspor: $error';
  }

  @override
  String get settings_snack_enable_buddy =>
      'Aktifkan \"Buddy\" di pengaturan akses notifikasi, lalu kembali';

  @override
  String get pdf_receipt_income => 'TANDA TERIMA PEMASUKAN';

  @override
  String get pdf_receipt_expense => 'TANDA TERIMA PENGELUARAN';

  @override
  String pdf_receipt_number(String shortId) {
    return 'TANDA TERIMA #$shortId';
  }

  @override
  String get pdf_receipt_total_income => 'TOTAL PEMASUKAN DITERIMA';

  @override
  String get pdf_receipt_total_expense => 'TOTAL JUMLAH DIBAYAR';

  @override
  String get pdf_receipt_verified => '[OK] Terverifikasi & Dicatat di Buddy';

  @override
  String get pdf_receipt_specs => 'SPESIFIKASI TRANSAKSI';

  @override
  String get pdf_col_category => 'Kategori';

  @override
  String get pdf_col_type => 'Tipe Transaksi';

  @override
  String get pdf_col_date => 'Tanggal Dicatat';

  @override
  String get pdf_col_time => 'Waktu Dicatat';

  @override
  String get pdf_col_entry_method => 'Metode Input';

  @override
  String get pdf_col_reference => 'Referensi Internal';

  @override
  String get pdf_notes_remarks => 'CATATAN & KETERANGAN';

  @override
  String get pdf_kpi_total_income => 'TOTAL PEMASUKAN';

  @override
  String get pdf_kpi_total_expense => 'TOTAL PENGELUARAN';

  @override
  String get pdf_kpi_net_balance => 'SALDO BERSIH';

  @override
  String get pdf_kpi_savings_rate => 'TINGKAT TABUNGAN';

  @override
  String pdf_itemized_log(int count) {
    return 'LOG TRANSAKSI TERPERINCI ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return 'Halaman $page dari $total';
  }

  @override
  String get lang_picker_footer_note =>
      'Beberapa terjemahan dibantu oleh mesin.';

  @override
  String get nav_home_short => 'Beranda';

  @override
  String get nav_stats_short => 'Statistik';

  @override
  String get nav_debts_short => 'Utang Piutang';

  @override
  String get nav_profile_short => 'Profil';

  @override
  String get home_tab_balance_short => 'Saldo';

  @override
  String get home_tab_income_short => 'Pemasukan';

  @override
  String get home_tab_expense_short => 'Pengeluaran';

  @override
  String get type_income_short => 'Pemasukan';

  @override
  String get type_expense_short => 'Pengeluaran';

  @override
  String get debt_tab_to_receive_short => 'Piutang';

  @override
  String get debt_tab_to_pay_short => 'Utang';

  @override
  String get debt_tab_lent_short => 'Dipinjamkan';

  @override
  String get debt_tab_borrowed_short => 'Dipinjam';

  @override
  String get debt_status_all_short => 'Semua';

  @override
  String get debt_status_pending_short => 'Tertunda';

  @override
  String get debt_status_settled_short => 'Lunas';

  @override
  String get debt_urgency_flexible_short => 'Fleksibel';

  @override
  String get debt_urgency_normal_short => 'Normal';

  @override
  String get debt_urgency_strict_short => 'Ketat';

  @override
  String get common_save_short => 'Simpan';

  @override
  String get common_cancel_short => 'Batal';

  @override
  String get common_done_short => 'Selesai';

  @override
  String get txn_save_expense_short => 'Simpan Pengeluaran';

  @override
  String get txn_save_income_short => 'Simpan Pemasukan';

  @override
  String get cat_save_button_short => 'Simpan Kategori';

  @override
  String get debt_btn_save_lent_short => 'Simpan Catatan Piutang';

  @override
  String get debt_btn_save_borrow_short => 'Simpan Catatan Utang';

  @override
  String get debt_btn_record_settlement_short => 'Catat Pelunasan';

  @override
  String get guest_modal_google_save_short => 'Simpan dengan Google';

  @override
  String get guest_modal_btn_save_account_short => 'Simpan Akun';

  @override
  String get filtered_toggle_today_short => 'Hari Ini';

  @override
  String get filtered_toggle_this_month_short => 'Bulan Ini';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return '$total baris dibaca: $ready siap, $duplicates duplikat, $errors galat, $skipped dilewati';
  }

  @override
  String get csv_import_reconciliation_tap_hint =>
      'Ketuk untuk melihat baris yang dilewati dan alasannya';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return 'Baris Dilewati ($count)';
  }

  @override
  String get csv_import_skipped_blank => 'Baris kosong';

  @override
  String get csv_import_skipped_summary => 'Baris ringkasan atau total';

  @override
  String get csv_import_skipped_header => 'Baris tajuk berulang';

  @override
  String get csv_import_skipped_preamble => 'Baris tajuk laporan';

  @override
  String get csv_import_skipped_transfer =>
      'Transfer (dikecualikan secara default)';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count baris tidak memiliki kategori dan akan diimpor sebagai Other',
      one: '1 baris tidak memiliki kategori dan akan diimpor sebagai Other',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button => 'Simpan baris ditolak';

  @override
  String get csv_import_save_rejected_button_short => 'Simpan ditolak';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return '$count baris ditolak disimpan ke Unduhan sebagai $fileName';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return 'Anggap $count baris ini sebagai pengeluaran';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return '$count jadi pengeluaran';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return 'Anggap $count baris ini sebagai pemasukan';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return '$count jadi pemasukan';
  }

  @override
  String get csv_import_no_transactions_found =>
      'Tidak ada transaksi ditemukan dalam berkas ini.';

  @override
  String get csv_import_unclosed_quote_banner =>
      'Tanda kutip tidak tertutup terdeteksi. Periksa daftar galat sebelum mengimpor.';

  @override
  String get csv_import_intro_title => 'Impor transaksi';

  @override
  String get csv_import_intro_body =>
      'Bekerja dengan file CSV bank/aplikasi apa saja atau ekspor Buddy. Untuk Excel, Simpan Sebagai > CSV dulu.';

  @override
  String get csv_import_choose_file_btn => 'Pilih file';

  @override
  String get csv_import_download_sample_btn => 'Unduh file contoh';

  @override
  String csv_import_sample_saved(String fileName) {
    return 'File contoh disimpan sebagai $fileName';
  }

  @override
  String get csv_import_reading_file => 'Membaca file…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transaksi ditemukan',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => 'Siap';

  @override
  String get csv_import_status_attention => 'Perlu dicek';

  @override
  String get csv_import_status_attention_short => 'Cek';

  @override
  String get csv_import_status_skipped => 'Dilewati';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return 'Terdeteksi: $delimiter, $dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => 'Dipisah koma';

  @override
  String get csv_import_delimiter_word_semicolon => 'Dipisah titik koma';

  @override
  String get csv_import_delimiter_word_tab => 'Dipisah tab';

  @override
  String get csv_import_delimiter_word_pipe => 'Dipisah pipa';

  @override
  String get csv_import_date_word_dmy => 'hari/bulan/tahun';

  @override
  String get csv_import_date_word_mdy => 'bulan/hari/tahun';

  @override
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  ) {
    return '$sample terbaca sebagai $currentDate. Ubah ke $alternateDate?';
  }

  @override
  String get csv_import_switch_btn => 'Ubah';

  @override
  String get csv_import_keep_btn => 'Biarkan';

  @override
  String get csv_import_encoding_tie_question =>
      'Pilih gaya teks yang terbaca jelas:';

  @override
  String get csv_import_match_title => 'Cocokkan kolom';

  @override
  String get csv_import_match_subtitle =>
      'Beri tahu Buddy isi setiap kolom di file Anda.';

  @override
  String get csv_import_match_continue => 'Lanjut ke ringkasan';

  @override
  String csv_import_sample_values_label(String examples) {
    return 'Contoh: $examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return 'Ini adalah $role';
  }

  @override
  String get csv_import_preview_top_title => 'Pratinjau transaksi';

  @override
  String get csv_import_see_all => 'Lihat semua';

  @override
  String get csv_import_filter_all => 'Semua';

  @override
  String get csv_import_zero_disabled_reason =>
      'Tidak ada transaksi siap diimpor';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kategori baru akan dibuat',
      zero: 'Semua kategori cocok',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other =>
      'Masukkan semua yg tak cocok ke Lainnya';

  @override
  String get csv_import_put_all_other_short => 'Semua ke Lainnya';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sudah ada di Buddy (dilewati)',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => 'Lihat transaksi';

  @override
  String get csv_import_overflow_not_right => 'Pembacaan kurang tepat?';

  @override
  String get csv_import_advanced_title => 'Opsi lanjutan';

  @override
  String get csv_import_fix_everything => 'Perbaiki semua yang bisa';

  @override
  String get csv_import_fix_everything_short => 'Perbaiki semua';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: '$fixed masalah diperbaiki',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris bertipe tidak dikenal',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc =>
      'Pilih apakah baris ini pengeluaran, pemasukan, atau lewati.';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris pemasukan bernilai negatif',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc =>
      'Pemasukan negatif biasanya merupakan pengeluaran.';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris tanggal tidak valid',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc =>
      'Pilih tanggal, salin tanggal valid sebelumnya, atau lewati.';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris jumlah tidak valid atau 0',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc =>
      'Jumlah tidak bisa ditebak aman. Ketuk untuk edit atau lewati.';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris punya kolom berlebih',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc =>
      'Biasanya karena tanda koma di dalam catatan.';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris tanda kutip tak tertutup',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc =>
      'Tanda kutip terbuka dapat menggabungkan banyak baris.';

  @override
  String get csv_import_action_expense => 'Pengeluaran';

  @override
  String get csv_import_action_income => 'Pemasukan';

  @override
  String get csv_import_action_skip_these => 'Lewati ini';

  @override
  String get csv_import_action_treat_expense => 'Anggap pengeluaran';

  @override
  String get csv_import_action_pick_date => 'Pilih satu tanggal untuk semua';

  @override
  String get csv_import_action_prev_date => 'Pakai tanggal valid sebelumnya';

  @override
  String get csv_import_action_merge_note => 'Gabung teks ekstra ke catatan';

  @override
  String get csv_import_action_skip_damaged => 'Lewati bagian rusak';

  @override
  String get csv_import_action_cancel_file => 'Batalkan dan perbaiki file';

  @override
  String get csv_import_action_keep_skipped => 'Biarkan dilewati';

  @override
  String get csv_import_action_as_expense => 'Impor sbg pengeluaran';

  @override
  String get csv_import_action_as_income => 'Impor sbg pemasukan';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count penyesuaian kecil',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count baris non-transaksi diabaikan',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => 'Edit baris';

  @override
  String get csv_import_edit_save_include => 'Simpan & sertakan';

  @override
  String get csv_import_edit_amount_error => 'Masukkan jumlah lebih dari 0';

  @override
  String get csv_import_sample_rows_hint =>
      'Ketuk baris mana saja untuk mengedit';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impor terakhir: $count transaksi pd $date',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perubahan menunggu sinkronisasi',
      one: '1 perubahan menunggu sinkronisasi',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count menunda';
  }

  @override
  String get auth_pending_sync_title => 'Perubahan belum tersinkron';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count perubahan belum disinkronkan. Keluar dapat menghilangkannya.',
      one: '1 perubahan belum disinkronkan. Keluar dapat menghilangkannya.',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => 'Tunggu';

  @override
  String get auth_pending_sync_sign_out_anyway => 'Tetap keluar';

  @override
  String get auth_pending_sync_delete_anyway => 'Tetap lanjutkan';

  @override
  String get draft_restored_hint => 'Draf dipulihkan';

  @override
  String get draft_discard_btn => 'Buang';

  @override
  String import_interrupted_title(int saved, int total) {
    return 'Impor terhenti: $saved dari $total tersimpan';
  }

  @override
  String get import_interrupted_continue => 'Lanjutkan';

  @override
  String get import_interrupted_undo => 'Urungkan';

  @override
  String get import_interrupted_keep => 'Simpan yang sudah masuk';

  @override
  String get import_limit_disabled_msg =>
      'Impor CSV sementara tidak tersedia. Silakan coba lagi nanti.';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return 'Mohon tunggu ${seconds}d sebelum memulai impor lain.';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return 'Batas impor harian ($used/$limit baris) tercapai. Simpan sebagai impor tertunda untuk besok?';
  }

  @override
  String get import_limit_over_cap_title => 'Bagi impor besar';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return 'Hanya $allowed dari $total baris yang bisa diimpor sekarang ($used/$dailyCap terpakai hari ini). Impor $allowed sekarang dan simpan $remaining sebagai tertunda?';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return 'Impor $count sekarang';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return 'Simpan tertunda ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return 'Jatah impor hari ini: $remaining dari $limit tersisa';
  }

  @override
  String settings_pending_import_title(int count) {
    return 'Impor CSV tertunda ($count)';
  }

  @override
  String get settings_pending_import_subtitle =>
      'Ketuk untuk melanjutkan atau membuang sisa baris';

  @override
  String get settings_pending_import_resume => 'Lanjutkan impor';

  @override
  String get settings_pending_import_discard => 'Buang';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return 'Mohon tunggu ${seconds}d sebelum mengekspor lagi.';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return '$deleted item dihapus ($remaining gagal dihapus — ketuk Urungkan lagi untuk mencoba lagi).';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return 'Batas tulis cloud tercapai. $saved tersimpan; sisa baris aman tersimpan secara lokal.';
  }

  @override
  String get windowed_loading_older_transactions => 'Memuat transaksi lama...';

  @override
  String get windowed_load_older_error => 'Tidak dapat memuat transaksi lama.';

  @override
  String get windowed_retry_btn => 'Coba lagi';

  @override
  String get windowed_search_older_btn => 'Cari transaksi lama';

  @override
  String get windowed_search_older_desc =>
      'Muat transaksi sebelum periode terbaru Anda.';

  @override
  String get windowed_full_export_warn_title => 'Ekspor seluruh riwayat?';

  @override
  String get windowed_full_export_warn_body =>
      'Transaksi lama di luar periode terbaru akan dimuat sekali dan disimpan di cache perangkat ini.';

  @override
  String get windowed_full_export_confirm_btn => 'Ekspor semua';
}
