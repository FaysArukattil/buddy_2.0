// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => 'Lưu';

  @override
  String get common_cancel => 'Hủy';

  @override
  String get common_delete => 'Xóa';

  @override
  String get common_edit => 'Chỉnh sửa';

  @override
  String get common_done => 'Xong';

  @override
  String get common_ok => 'OK';

  @override
  String get common_close => 'Đóng';

  @override
  String get common_add => 'Thêm';

  @override
  String get common_back => 'Quay lại';

  @override
  String get common_loading => 'Đang tải…';

  @override
  String get common_error => 'Đã xảy ra lỗi. Vui lòng thử lại.';

  @override
  String get common_retry => 'Thử lại';

  @override
  String get common_confirm => 'Xác nhận';

  @override
  String get lang_picker_title => 'Chọn ngôn ngữ';

  @override
  String get lang_picker_subtitle =>
      'Bạn có thể thay đổi bất kỳ lúc nào trong phần Cài đặt.';

  @override
  String get lang_picker_continue => 'Tiếp tục';

  @override
  String get settings_language => 'Ngôn ngữ';

  @override
  String get settings_language_subtitle => 'Chọn ngôn ngữ hiển thị ứng dụng';

  @override
  String get settings_title => 'Cài đặt';

  @override
  String get settings_subtitle => 'Tùy chỉnh Buddy theo cách của bạn';

  @override
  String get settings_chip_autodetect => 'Tự động phát hiện';

  @override
  String get settings_chip_on => 'Bật';

  @override
  String get settings_chip_off => 'Tắt';

  @override
  String get settings_chip_theme => 'Giao diện';

  @override
  String get settings_section_appearance => 'Giao diện';

  @override
  String get settings_section_currency_region => 'Tiền tệ & khu vực';

  @override
  String get settings_country_currency_title => 'Quốc gia & tiền tệ';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol  (chỉ hiển thị — số tiền không được quy đổi)';
  }

  @override
  String get settings_non_india_tip_active =>
      'Để theo dõi tự động, hãy bật thông báo giao dịch trong ứng dụng ngân hàng của bạn. Buddy sẽ tự động phát hiện chúng.';

  @override
  String get settings_non_india_tip_pending =>
      'Tính năng tự động phát hiện đang được triển khai dần dần cho quốc gia của bạn. Hiện tại vui lòng thêm giao dịch thủ công — tính năng sẽ kích hoạt khi sẵn sàng.';

  @override
  String get settings_section_home_balance => 'Số dư trang chủ';

  @override
  String get settings_home_balance_debts_title => 'Bao gồm cho vay & đi vay';

  @override
  String get settings_home_balance_debts_sub_on =>
      'Các khoản nợ được tính vào số dư của bạn';

  @override
  String get settings_home_balance_debts_sub_off =>
      'Các khoản nợ được theo dõi riêng biệt';

  @override
  String get settings_section_smart_tracking => 'Theo dõi thông minh';

  @override
  String get settings_smart_tracking_title => 'Theo dõi thông báo ngân hàng';

  @override
  String get settings_smart_tracking_subtitle =>
      'Tự động ghi lại các giao dịch đến';

  @override
  String get settings_battery_optimization_title => 'Tắt tối ưu hóa pin';

  @override
  String get settings_battery_optimization_subtitle =>
      'Giúp việc phát hiện chạy ngầm ổn định hơn';

  @override
  String get settings_autostart_title => 'Bật quyền tự khởi chạy';

  @override
  String get settings_autostart_subtitle =>
      'Bắt buộc trên Vivo, Xiaomi, Oppo & Samsung';

  @override
  String get settings_snack_auto_detect_enabled => 'Đã bật tự động phát hiện!';

  @override
  String get settings_snack_auto_detect_disabled => 'Đã tắt tự động phát hiện';

  @override
  String settings_snack_error_toggle(String error) {
    return 'Lỗi: $error';
  }

  @override
  String get settings_section_data => 'Dữ liệu';

  @override
  String get settings_clear_today_title => 'Xóa dữ liệu hôm nay';

  @override
  String get settings_clear_today_subtitle =>
      'Chỉ xóa các bản ghi được ghi hôm nay';

  @override
  String get settings_clear_today_dialog_title => 'Xóa dữ liệu hôm nay?';

  @override
  String get settings_clear_today_dialog_msg =>
      'Thao tác này sẽ xóa tất cả giao dịch của ngày hôm nay. Không thể hoàn tác hành động này.';

  @override
  String settings_snack_deleted_today(int count) {
    return 'Đã xóa $count giao dịch hôm nay';
  }

  @override
  String get settings_clear_month_title => 'Xóa tháng này';

  @override
  String get settings_clear_month_subtitle =>
      'Xóa các bản ghi được ghi trong tháng này';

  @override
  String get settings_clear_month_dialog_title => 'Xóa dữ liệu tháng này?';

  @override
  String get settings_clear_month_dialog_msg =>
      'Thao tác này sẽ xóa tất cả giao dịch trong tháng này. Không thể hoàn tác hành động này.';

  @override
  String settings_snack_deleted_month(int count) {
    return 'Đã xóa $count giao dịch trong tháng này';
  }

  @override
  String get settings_clear_all_title => 'Xóa tất cả dữ liệu';

  @override
  String get settings_clear_all_subtitle => 'Xóa vĩnh viễn mọi giao dịch';

  @override
  String get settings_clear_all_dialog_title => 'Xóa tất cả dữ liệu?';

  @override
  String get settings_clear_all_dialog_msg =>
      'Thao tác này sẽ xóa VĨNH VIỄN tất cả các giao dịch. Không thể hoàn tác hành động này.';

  @override
  String get settings_snack_all_data_cleared => 'Đã xóa tất cả dữ liệu';

  @override
  String settings_undo_import_failed(String error) {
    return 'Hoàn tác thất bại: $error';
  }

  @override
  String get settings_section_help_support => 'Trợ giúp & hỗ trợ';

  @override
  String get settings_rate_play_title => 'Đánh giá trên Google Play';

  @override
  String get settings_rate_play_subtitle =>
      'Chia sẻ đánh giá & nhận xét trên Play Store';

  @override
  String get settings_report_bug_title => 'Báo cáo lỗi';

  @override
  String get settings_report_bug_subtitle =>
      'Gửi email chẩn đoán trực tiếp cho nhà phát triển';

  @override
  String get settings_request_feature_title => 'Yêu cầu tính năng';

  @override
  String get settings_request_feature_subtitle =>
      'Chia sẻ ý tưởng của bạn để cải thiện Buddy';

  @override
  String get settings_buy_chai_title => 'Mời nhà phát triển một ly trà ☕';

  @override
  String get settings_buy_chai_subtitle => 'Hỗ trợ sự phát triển của Buddy';

  @override
  String get settings_privacy_policy_title => 'Chính sách quyền riêng tư';

  @override
  String get settings_privacy_policy_subtitle =>
      'Cách Buddy bảo vệ dữ liệu & thông báo của bạn';

  @override
  String get settings_terms_title => 'Điều khoản dịch vụ';

  @override
  String get settings_terms_subtitle =>
      'Các điều khoản và điều kiện của ứng dụng';

  @override
  String get settings_section_account => 'Tài khoản';

  @override
  String get settings_save_account_title => 'Đăng nhập / Lưu tài khoản';

  @override
  String get settings_save_account_subtitle =>
      'Lưu giữ vĩnh viễn tất cả dữ liệu khách của bạn';

  @override
  String get settings_sign_out_title => 'Đăng xuất';

  @override
  String get settings_sign_out_subtitle =>
      'Đăng xuất an toàn khỏi tài khoản của bạn';

  @override
  String get settings_delete_account_title => 'Xóa tài khoản';

  @override
  String get settings_delete_account_subtitle =>
      'Xóa vĩnh viễn tài khoản & dữ liệu đám mây';

  @override
  String get settings_action_msg_wait => 'Vui lòng đợi...';

  @override
  String get settings_action_msg_wait_moment => 'Vui lòng đợi một lát...';

  @override
  String get settings_logout_dialog_title => 'Đăng xuất?';

  @override
  String get settings_logout_dialog_msg =>
      'Bạn sẽ cần đăng nhập lại để truy cập dữ liệu của mình.';

  @override
  String get settings_btn_logout => 'Đăng xuất';

  @override
  String get settings_action_msg_logging_out => 'Đang đăng xuất...';

  @override
  String get settings_delete_account_dialog_title => 'Xóa tài khoản?';

  @override
  String get settings_delete_account_dialog_msg =>
      'Thao tác này sẽ xóa vĩnh viễn tài khoản và TẤT CẢ dữ liệu của bạn (giao dịch, danh mục, nợ, cài đặt). Hành động này KHÔNG THỂ hoàn tác.';

  @override
  String get settings_action_msg_deleting => 'Đang xóa tài khoản...';

  @override
  String get settings_snack_account_deleted => 'Đã xóa tài khoản thành công';

  @override
  String get settings_reauth_dialog_title => 'Yêu cầu xác minh';

  @override
  String get settings_reauth_dialog_msg =>
      'Google yêu cầu xác minh danh tính để xóa tài khoản của bạn. Bạn có muốn xác minh bằng Google bây giờ không?';

  @override
  String get settings_btn_verify_delete => 'Xác minh & Xóa';

  @override
  String get settings_snack_deletion_cancelled => 'Đã hủy xóa tài khoản.';

  @override
  String get settings_action_msg_verifying_identity =>
      'Đang xác minh danh tính...';

  @override
  String get settings_snack_google_cancelled =>
      'Đã hủy xác minh Google. Tài khoản chưa bị xóa.';

  @override
  String get settings_action_msg_verifying_password =>
      'Đang xác minh mật khẩu...';

  @override
  String get settings_snack_incorrect_password =>
      'Mật khẩu không chính xác. Tài khoản chưa bị xóa.';

  @override
  String get settings_btn_cancel => 'Hủy';

  @override
  String get settings_btn_delete => 'Xóa';

  @override
  String get settings_btn_confirm => 'Xác nhận';

  @override
  String get settings_type_delete_title => 'Xác nhận lần cuối';

  @override
  String get settings_type_delete_prefix => 'Nhập ';

  @override
  String get settings_type_delete_keyword => 'XÓA';

  @override
  String get settings_type_delete_suffix =>
      ' để xóa vĩnh viễn tài khoản và tất cả dữ liệu của bạn.';

  @override
  String get settings_type_delete_hint => 'XÓA';

  @override
  String get settings_btn_delete_forever => 'Xóa vĩnh viễn';

  @override
  String get settings_password_dialog_title => 'Nhập lại mật khẩu';

  @override
  String get settings_password_dialog_msg =>
      'Vì lý do bảo mật, vui lòng nhập lại mật khẩu của bạn để xác nhận xóa tài khoản.';

  @override
  String get settings_password_dialog_hint => 'Mật khẩu';

  @override
  String settings_footer_version(String version) {
    return 'Buddy $version';
  }

  @override
  String get settings_footer_tagline =>
      'Được thiết kế để quản lý tài chính cá nhân dễ dàng';

  @override
  String get settings_export_csv => 'Xuất CSV';

  @override
  String get settings_export_csv_subtitle =>
      'Xuất giao dịch sang tệp CSV chuẩn RFC-4180';

  @override
  String get csv_export_title => 'Xuất CSV';

  @override
  String get csv_export_range_all => 'Tất cả thời gian';

  @override
  String get csv_export_range_this_month => 'Tháng này';

  @override
  String get csv_export_range_custom => 'Khoảng ngày tùy chỉnh';

  @override
  String get csv_export_select_range => 'Chọn khoảng ngày';

  @override
  String get csv_export_empty => 'Không tìm thấy giao dịch nào để xuất';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã xuất $count giao dịch',
      one: 'Đã xuất 1 giao dịch',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject => 'Xuất giao dịch Buddy';

  @override
  String csv_export_share_text(int count) {
    return 'Đã xuất $count giao dịch từ Buddy';
  }

  @override
  String get csv_export_saved_title => 'Đã lưu vào Tải xuống';

  @override
  String csv_export_saved_message(String fileName) {
    return 'Đã lưu vào Tải xuống dưới tên $fileName';
  }

  @override
  String get common_share => 'Chia sẻ';

  @override
  String get settings_import_csv => 'Nhập tệp CSV';

  @override
  String get settings_import_csv_subtitle => 'Nhập giao dịch từ tệp CSV';

  @override
  String get csv_import_title => 'Nhập CSV';

  @override
  String get csv_import_empty_file => 'Tệp đã chọn trống.';

  @override
  String get csv_excel_file_unsupported =>
      'Đây là tệp Excel. Vui lòng mở tệp và chọn Lưu dưới dạng > CSV, sau đó nhập tệp CSV.';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return 'Tệp chứa $count hàng, vượt quá giới hạn an toàn là $max hàng.';
  }

  @override
  String get csv_import_format => 'Định dạng';

  @override
  String get csv_import_encoding => 'Bảng mã';

  @override
  String get csv_import_delimiter => 'Dấu phân cách';

  @override
  String get csv_import_date_format => 'Định dạng ngày';

  @override
  String get csv_import_format_autodetect => 'Tự động phát hiện';

  @override
  String get csv_import_format_buddy => 'Tệp xuất của Buddy';

  @override
  String get csv_import_format_other => 'Tệp CSV khác';

  @override
  String get csv_import_format_generic => 'Tệp CSV khác';

  @override
  String get csv_import_delimiter_comma => 'Dấu phẩy (,)';

  @override
  String get csv_import_delimiter_semicolon => 'Dấu chấm phẩy (;)';

  @override
  String get csv_import_delimiter_tab => 'Tab';

  @override
  String get csv_import_delimiter_pipe => 'Dấu gạch đứng (|)';

  @override
  String get csv_import_date_auto => 'Tự động';

  @override
  String get csv_import_date_day_first => 'DD/MM/YYYY';

  @override
  String get csv_import_date_month_first => 'MM/DD/YYYY';

  @override
  String get csv_import_encoding_utf8 => 'UTF-8';

  @override
  String get csv_import_encoding_windows1256 => 'Windows-1256 (Tiếng Ả Rập)';

  @override
  String get csv_import_encoding_windows1252 => 'Windows-1252 (Phương Tây)';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sẵn sàng',
      one: '1 sẵn sàng',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trùng lặp',
      one: '1 trùng lặp',
    );
    return '$_temp0';
  }

  @override
  String csv_import_errors_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lỗi',
      one: '1 lỗi',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chuyển khoản đã bỏ qua',
      one: '1 chuyển khoản đã bỏ qua',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return 'Trùng lặp đã bỏ qua ($count)';
  }

  @override
  String get csv_import_duplicates_toggle => 'Vẫn nhập các mục trùng lặp';

  @override
  String csv_import_transfers_title(int count) {
    return 'Chuyển khoản đã bỏ qua ($count)';
  }

  @override
  String get csv_import_transfers_toggle => 'Vẫn nhập chuyển khoản';

  @override
  String csv_import_errors_title(int count) {
    return 'Hàng có lỗi ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return 'Xem trước (Hiển thị $shown trên tổng số $total hàng)';
  }

  @override
  String get csv_import_category_mapping_title => 'Ánh xạ danh mục';

  @override
  String get csv_import_category_mapping_button => 'Ánh xạ danh mục';

  @override
  String get csv_import_category_mapping_subtitle =>
      'Ánh xạ danh mục nguồn sang danh mục của Buddy';

  @override
  String get csv_import_column_mapping_title => 'Ánh xạ cột';

  @override
  String get csv_import_change_columns_button => 'Đổi cột';

  @override
  String get csv_import_column_col_date => 'Ngày';

  @override
  String get csv_import_column_col_time => 'Thời gian';

  @override
  String get csv_import_column_col_amount => 'Số tiền';

  @override
  String get csv_import_column_col_income => 'Số tiền thu nhập';

  @override
  String get csv_import_column_col_expense => 'Số tiền chi tiêu';

  @override
  String get csv_import_column_col_type => 'Loại';

  @override
  String get csv_import_column_col_category => 'Danh mục';

  @override
  String get csv_import_column_col_note => 'Ghi chú';

  @override
  String get csv_import_column_col_wallet => 'Ví / Tài khoản (bỏ qua)';

  @override
  String get csv_import_column_col_currency => 'Tiền tệ (bỏ qua)';

  @override
  String get csv_import_column_col_ignore => 'Bỏ qua';

  @override
  String get csv_import_column_apply => 'Áp dụng ánh xạ cột';

  @override
  String get csv_import_column_required_error =>
      'Vui lòng chọn các cột Ngày và Số tiền (hoặc riêng Thu nhập/Chi tiêu)';

  @override
  String csv_import_writes_count(int count) {
    return 'Số lượt ghi cần thực hiện: $count';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giao dịch',
      one: '1 giao dịch',
    );
    return 'Nhập $_temp0';
  }

  @override
  String get csv_import_preview_mode_notice =>
      'Chế độ xem trước khi nhập (Giai đoạn B2). Chưa có dữ liệu nào được ghi.';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return 'Tệp này chứa $count ví/tài khoản. Tất cả các giao dịch sẽ được nhập vào một tài khoản Buddy duy nhất của bạn.';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return 'Tệp này chứa $count loại tiền tệ. Tất cả các giao dịch sẽ được nhập theo loại tiền tệ hiện tại của bạn.';
  }

  @override
  String csv_import_row_number(int number) {
    return 'Hàng $number';
  }

  @override
  String get csv_import_cat_mapping_expense_section => 'Danh mục chi tiêu';

  @override
  String get csv_import_cat_mapping_income_section => 'Danh mục thu nhập';

  @override
  String csv_import_cat_create_new(String name) {
    return 'Tạo mới \"$name\"';
  }

  @override
  String get csv_import_cat_status_exact => 'Khớp chính xác';

  @override
  String get csv_import_cat_status_alias => 'Đã khớp';

  @override
  String get csv_import_cat_status_unmatched => 'Chưa khớp';

  @override
  String get settings_undo_import => 'Hoàn tác nhập';

  @override
  String get settings_undo_import_subtitle =>
      'Khôi phục lần nhập CSV gần đây và xóa các giao dịch đã nhập';

  @override
  String get csv_import_progress_title => 'Đang nhập giao dịch';

  @override
  String csv_import_progress_status(int completed, int total) {
    return 'Đang nhập $completed trên tổng số $total giao dịch...';
  }

  @override
  String get csv_import_progress_offline =>
      'Đã lưu trên thiết bị này, sẽ đồng bộ khi trực tuyến';

  @override
  String get csv_import_cancel_button => 'Hủy';

  @override
  String get csv_import_cancel_confirm_title => 'Hủy nhập?';

  @override
  String get csv_import_cancel_confirm_message =>
      'Bạn có chắc chắn muốn dừng nhập không? Bất kỳ giao dịch nào đã được lưu sẽ vẫn còn trong tài khoản của bạn và có thể hoàn tác.';

  @override
  String get csv_import_cancel_confirm_yes => 'Hủy nhập';

  @override
  String get csv_import_cancel_confirm_no => 'Tiếp tục nhập';

  @override
  String get csv_import_success_title => 'Nhập hoàn tất';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giao dịch',
      one: '1 giao dịch',
    );
    return 'Đã nhập thành công $_temp0';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giao dịch',
      one: '1 giao dịch',
    );
    return '$_temp0 đã lưu trên thiết bị. Sẽ đồng bộ khi trực tuyến.';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giao dịch đã',
      one: '1 giao dịch đã',
    );
    return 'Đã hủy nhập. $_temp0 được lưu.';
  }

  @override
  String get csv_import_undo_action => 'Hoàn tác';

  @override
  String get csv_import_undo_title => 'Hoàn tác nhập';

  @override
  String get csv_import_undo_confirm_title => 'Xóa các giao dịch đã nhập?';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return 'Bạn có chắc chắn muốn xóa $count giao dịch đã nhập vào ngày $date không? Bất kỳ chỉnh sửa nào đối với các giao dịch này cũng sẽ bị xóa vĩnh viễn.';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return 'Đồng thời xóa các danh mục chưa sử dụng được tạo trong lần nhập này ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giao dịch đã nhập',
      one: '1 giao dịch đã nhập',
    );
    return 'Đã xóa thành công $_temp0';
  }

  @override
  String get csv_import_undo_already_undone =>
      'Lô nhập này đã được hoàn tác trước đó';

  @override
  String get csv_import_no_batches_to_undo =>
      'Không có lần nhập gần đây nào để hoàn tác';

  @override
  String get csv_import_select_batch_to_undo => 'Chọn một lần nhập để hoàn tác';

  @override
  String get csv_import_quota_warning =>
      'Các lần nhập lớn có thể tiêu tốn hạn ngạch Firebase hàng ngày đáng kể';

  @override
  String get common_skip => 'Bỏ qua';

  @override
  String get common_continue => 'Tiếp tục';

  @override
  String get common_now => 'bây giờ';

  @override
  String get common_just_now => 'Vừa xong';

  @override
  String get common_not_now => 'Không phải bây giờ';

  @override
  String get auth_already_have_account => 'Đã có tài khoản?  ';

  @override
  String get auth_sign_in => 'Đăng nhập';

  @override
  String get onboarding_step0_headline => 'Chọn ngôn ngữ của bạn';

  @override
  String get onboarding_step0_body =>
      'Bạn có thể thay đổi bất kỳ lúc nào trong phần Cài đặt.';

  @override
  String get onboarding_step1_headline =>
      'Bạn đang sinh sống ở đâu?\nChọn loại tiền tệ của bạn.';

  @override
  String get onboarding_step1_body =>
      'Tự động theo dõi và ký hiệu tiền tệ sẽ được điều chỉnh riêng cho quốc gia của bạn.';

  @override
  String get onboarding_step2_headline =>
      'Chi tiêu của bạn\ntự động được ghi lại.';

  @override
  String get onboarding_step2_body =>
      'Thanh toán bằng bất kỳ ngân hàng hoặc ví nào như thường lệ. Buddy sẽ phát hiện cảnh báo thanh toán và ghi lại cho bạn.';

  @override
  String get onboarding_step3_headline =>
      'Chúng tôi không bao giờ đọc\nmã OTP của bạn.';

  @override
  String get onboarding_step3_body =>
      'Thông báo được lọc trực tiếp trên điện thoại của bạn. Mã OTP ngân hàng và tin nhắn cá nhân sẽ bị bỏ qua.';

  @override
  String onboarding_step4_headline(String symbol) {
    return 'Mọi công cụ chuyên nghiệp.\n${symbol}0 mãi mãi.';
  }

  @override
  String get onboarding_step4_body =>
      'Bản đồ nhiệt, thông tin chi tiết về danh mục và theo dõi nợ bạn bè được mở khóa ngay từ ngày đầu tiên.';

  @override
  String get onboarding_step4_cta => 'Bắt đầu theo dõi miễn phí';

  @override
  String get onboarding_footer_free_forever =>
      'Miễn phí mãi mãi. Không quảng cáo. Thiết kế bảo vệ quyền riêng tư.';

  @override
  String get onboarding_permission_title => 'Cho phép quyền truy cập thông báo';

  @override
  String get onboarding_permission_body =>
      'Buddy đọc cảnh báo thanh toán ngân hàng và UPI trên điện thoại để ghi chi tiêu cho bạn. OTP và tin nhắn cá nhân bị bỏ qua, và bạn có thể tắt tính năng này bất kỳ lúc nào trong Cài đặt.';

  @override
  String get onboarding_permission_allow => 'Cho phép & tiếp tục';

  @override
  String get onboarding_stage_bank_alert => 'Cảnh báo ngân hàng';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return 'Đã thanh toán $amount cho $merchant qua $channel';
  }

  @override
  String get onboarding_categorized_and_logged => 'Đã phân loại và ghi nhận';

  @override
  String get onboarding_reading_alert => 'Đang đọc cảnh báo…';

  @override
  String get onboarding_filter_active_title =>
      'Bộ lọc trên thiết bị đang hoạt động';

  @override
  String get onboarding_filter_active_subtitle =>
      'Chỉ sử dụng cảnh báo thanh toán. Không có gì khác.';

  @override
  String get onboarding_sample_otp_title =>
      'Mã OTP đăng nhập của bạn là 482910';

  @override
  String get onboarding_sample_otp_sub => 'Tin nhắn SMS chứa OTP và mật khẩu';

  @override
  String get onboarding_badge_ignored => 'ĐÃ BỎ QUA';

  @override
  String get onboarding_sample_chat_title =>
      'Này, trưa nay chúng ta gặp nhau ăn cơm chứ?';

  @override
  String get onboarding_sample_chat_sub => 'Tin nhắn cá nhân';

  @override
  String get onboarding_sample_bank_sub =>
      'Cảnh báo giao dịch ngân hàng đã xác minh';

  @override
  String get onboarding_badge_logged => 'ĐÃ GHI NHẬN';

  @override
  String get onboarding_tab_heatmaps => 'Bản đồ nhiệt';

  @override
  String get onboarding_tab_borrow_lend => 'Vay & Cho vay';

  @override
  String get onboarding_tab_categories => 'Danh mục';

  @override
  String onboarding_heatmap_title(String month) {
    return 'Bản đồ nhiệt chi tiêu tháng $month';
  }

  @override
  String get onboarding_heatmap_daily_avg => 'Trung bình ngày';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return 'Đỉnh điểm ($monthShort 5)';
  }

  @override
  String get onboarding_debt_tracker_title => 'Theo dõi Vay & Cho vay';

  @override
  String get onboarding_sample_debt_sub => 'Cho vay • Chia hóa đơn ăn tối';

  @override
  String get onboarding_sample_debt_due => 'Đến hạn sau 3 ngày';

  @override
  String get onboarding_sample_debt_settle => 'Thanh toán 1 chạm';

  @override
  String get onboarding_top_categories_title => 'Danh mục chi tiêu hàng đầu';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return 'Tổng cộng $symbol$amount';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return '$pct% tổng số • $count giao dịch';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return '${symbol}0 / mãi mãi';
  }

  @override
  String get onboarding_no_subscriptions =>
      'Không đăng ký định kỳ. Không quảng cáo.';

  @override
  String get onboarding_pro_unlocked =>
      'Mọi tính năng chuyên nghiệp được mở khóa ngay từ ngày đầu.';

  @override
  String get onboarding_country_title =>
      'Bạn đang sinh sống ở đâu?\nChọn loại tiền tệ của bạn.';

  @override
  String get onboarding_country_search_hint =>
      'Tìm kiếm hơn 195 quốc gia hoặc tiền tệ...';

  @override
  String get onboarding_country_no_match => 'Không tìm thấy quốc gia phù hợp';

  @override
  String get onboarding_country_no_match_hint =>
      'Chạm vào \"Khác\" ở các thẻ phía trên hoặc kiểm tra lại chính tả';

  @override
  String onboarding_country_private_badge(String symbol) {
    return '100% Riêng tư • Không cần đăng nhập ngân hàng • ${symbol}0 Mãi mãi';
  }

  @override
  String get onboarding_pride_title_in => 'Được tinh chỉnh cho Ấn Độ 🇮🇳';

  @override
  String get onboarding_pride_title_ae => 'Tối ưu hóa cho UAE 🇦🇪';

  @override
  String get onboarding_pride_title_us => 'Xây dựng cho Hoa Kỳ 🇺🇸';

  @override
  String get onboarding_pride_title_gb => 'Tinh chỉnh cho Vương quốc Anh 🇬🇧';

  @override
  String get onboarding_pride_title_sa => 'Được thiết kế cho Ả Rập Xê Út 🇸🇦';

  @override
  String get onboarding_pride_title_ca => 'Tinh chỉnh cho Canada 🇨🇦';

  @override
  String get onboarding_pride_title_au => 'Tối ưu hóa cho Úc 🇦🇺';

  @override
  String get onboarding_pride_title_sg => 'Tinh chỉnh cho Singapore 🇸🇬';

  @override
  String get onboarding_pride_title_pk => 'Tinh chỉnh cho Pakistan 🇵🇰';

  @override
  String get onboarding_pride_title_bd => 'Tinh chỉnh cho Bangladesh 🇧🇩';

  @override
  String get onboarding_pride_title_ng => 'Tinh chỉnh cho Nigeria 🇳🇬';

  @override
  String get onboarding_pride_title_ke => 'Tinh chỉnh cho Kenya 🇰🇪';

  @override
  String get onboarding_pride_title_de => 'Tối ưu hóa cho Đức 🇩🇪';

  @override
  String get onboarding_pride_title_fr => 'Tối ưu hóa cho Pháp 🇫🇷';

  @override
  String get onboarding_pride_title_jp => 'Tinh chỉnh cho Nhật Bản 🇯🇵';

  @override
  String get onboarding_pride_title_br => 'Tinh chỉnh cho Brazil 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return 'Tinh chỉnh cho $name $flag';
  }

  @override
  String get onboarding_pride_sub_in =>
      'Tự động phát hiện UPI & hơn 40 ngân hàng Ấn Độ theo ₹ (INR)';

  @override
  String get onboarding_pride_sub_ae =>
      'Tự động phát hiện ENBD, ADCB, FAB & thẻ theo AED';

  @override
  String get onboarding_pride_sub_us =>
      'Tự động phát hiện Chase, BoA, Amex & Apple Pay theo \$';

  @override
  String get onboarding_pride_sub_gb =>
      'Tự động phát hiện Monzo, Barclays, Revolut & thẻ theo £';

  @override
  String get onboarding_pride_sub_sa =>
      'Tự động phát hiện Al Rajhi, SNB, Riyad & mada theo SAR';

  @override
  String get onboarding_pride_sub_ca =>
      'Tự động phát hiện RBC, TD, Scotiabank & Interac theo CA\$';

  @override
  String get onboarding_pride_sub_au =>
      'Tự động phát hiện CommBank, ANZ, NAB & thẻ theo A\$';

  @override
  String get onboarding_pride_sub_sg =>
      'Tự động phát hiện DBS, OCBC, UOB & PayNow theo S\$';

  @override
  String get onboarding_pride_sub_pk =>
      'Tự động phát hiện HBL, Meezan, Raast & JazzCash theo Rs';

  @override
  String get onboarding_pride_sub_bd =>
      'Tự động phát hiện bKash, Nagad & ngân hàng địa phương theo ৳';

  @override
  String get onboarding_pride_sub_ng =>
      'Tự động phát hiện GTBank, Access, Zenith & chuyển khoản theo ₦';

  @override
  String get onboarding_pride_sub_ke =>
      'Tự động phát hiện M-PESA & cảnh báo ngân hàng Kenya theo KSh';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return 'Theo dõi riêng tư 100% trên thiết bị bằng $symbol ($code)';
  }

  @override
  String get category_food_and_dining => 'Ăn uống';

  @override
  String get category_groceries => 'Đi chợ & Tạp hóa';

  @override
  String get category_transport => 'Di chuyển';

  @override
  String get category_fuel => 'Xăng dầu';

  @override
  String get category_gym_and_fitness => 'Gym & Thể hình';

  @override
  String get category_medical => 'Y tế & Sức khỏe';

  @override
  String get category_education => 'Giáo dục';

  @override
  String get category_rent => 'Tiền thuê nhà';

  @override
  String get category_bills_and_utilities => 'Hóa đơn & Tiện ích';

  @override
  String get category_recharge => 'Nạp tiền điện thoại';

  @override
  String get category_coffee => 'Cà phê';

  @override
  String get category_travel => 'Du lịch';

  @override
  String get category_party => 'Tiệc tùng';

  @override
  String get category_gifts_and_charity => 'Quà tặng & Từ thiện';

  @override
  String get category_subscriptions => 'Gói đăng ký';

  @override
  String get category_local_food => 'Quán ăn địa phương';

  @override
  String get category_wifi => 'Wi-Fi & Internet';

  @override
  String get category_lending => 'Cho vay';

  @override
  String get category_salary => 'Lương';

  @override
  String get category_freelance => 'Làm việc tự do';

  @override
  String get category_business => 'Kinh doanh';

  @override
  String get category_investment => 'Đầu tư';

  @override
  String get category_interest => 'Tiền lãi';

  @override
  String get category_refund => 'Hoàn tiền';

  @override
  String get category_gift => 'Quà tặng';

  @override
  String get category_cashback => 'Tiền hoàn lại';

  @override
  String get category_rental_income => 'Thu nhập cho thuê';

  @override
  String get category_borrowing => 'Đi vay';

  @override
  String get category_other => 'Khác';

  @override
  String get type_income => 'Thu nhập';

  @override
  String get type_expense => 'Chi tiêu';

  @override
  String onboarding_step_indicator(int current, int total) {
    return 'Bước $current / $total';
  }

  @override
  String get auth_sign_in_button => 'Đăng nhập';

  @override
  String get auth_create_account => 'Tạo tài khoản';

  @override
  String get auth_no_internet =>
      'Không có kết nối Internet. Vui lòng kiểm tra mạng của bạn.';

  @override
  String get auth_login_success => 'Đăng nhập thành công!';

  @override
  String get auth_google_success => 'Đăng nhập bằng Google thành công!';

  @override
  String get auth_sign_in_cancelled => 'Đã hủy đăng nhập';

  @override
  String get auth_guest_success => 'Tiếp tục với tư cách khách';

  @override
  String get auth_enter_email_first =>
      'Trước tiên hãy nhập địa chỉ email của bạn vào ô phía trên';

  @override
  String get auth_password_reset_sent =>
      'Đã gửi liên kết đặt lại mật khẩu! Kiểm tra hộp thư đến của bạn.';

  @override
  String get auth_welcome_back => 'Chào mừng trở lại';

  @override
  String get auth_sign_in_subtitle => 'Đăng nhập vào tài khoản Buddy của bạn';

  @override
  String get auth_label_email_address => 'ĐỊA CHỈ EMAIL';

  @override
  String get auth_hint_email => 'Nhập email của bạn';

  @override
  String get auth_error_enter_email => 'Vui lòng nhập email của bạn';

  @override
  String get auth_error_valid_email => 'Nhập một địa chỉ email hợp lệ';

  @override
  String get auth_label_password => 'MẬT KHẨU';

  @override
  String get auth_hint_password => 'Nhập mật khẩu của bạn';

  @override
  String get auth_error_enter_password => 'Vui lòng nhập mật khẩu của bạn';

  @override
  String get auth_error_password_min_length =>
      'Mật khẩu phải có ít nhất 6 ký tự';

  @override
  String get auth_forgot_password => 'Quên mật khẩu?';

  @override
  String get auth_signing_in => 'Đang đăng nhập...';

  @override
  String get auth_or_continue_with => 'HOẶC TIẾP TỤC VỚI';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => 'Khách';

  @override
  String get auth_dont_have_account => 'Chưa có tài khoản? ';

  @override
  String get auth_signup_success => 'Đã tạo tài khoản thành công!';

  @override
  String get auth_signup_subtitle =>
      'Bắt đầu theo dõi tiền của bạn một cách dễ dàng';

  @override
  String get auth_label_full_name => 'HỌ VÀ TÊN';

  @override
  String get auth_hint_full_name => 'Nhập họ và tên của bạn';

  @override
  String get auth_error_enter_name => 'Vui lòng nhập tên của bạn';

  @override
  String get auth_error_name_min_length => 'Tên phải có ít nhất 2 ký tự';

  @override
  String get auth_hint_email_example => 'name@example.com';

  @override
  String get auth_hint_password_min => 'Ít nhất 6 ký tự';

  @override
  String get auth_error_enter_password_signup => 'Vui lòng nhập mật khẩu';

  @override
  String get auth_label_confirm_password => 'XÁC NHẬN MẬT KHẨU';

  @override
  String get auth_hint_confirm_password => 'Nhập lại mật khẩu của bạn';

  @override
  String get auth_error_confirm_password =>
      'Vui lòng xác nhận mật khẩu của bạn';

  @override
  String get auth_error_passwords_do_not_match => 'Mật khẩu không khớp';

  @override
  String get auth_creating_account => 'Đang tạo tài khoản...';

  @override
  String get common_or => 'HOẶC';

  @override
  String get auth_continue_with_google => 'Tiếp tục với Google';

  @override
  String get auth_already_have_account_prompt => 'Đã có tài khoản? ';

  @override
  String get auth_explore_as_guest =>
      'Trải nghiệm với tư cách khách mà không cần đăng nhập';

  @override
  String get auth_password_weak => 'Yếu (dùng 8+ ký tự & số)';

  @override
  String get auth_password_good => 'Mật khẩu tốt';

  @override
  String get auth_password_strong => 'Mật khẩu mạnh';

  @override
  String get auth_password_min_chars => 'Tối thiểu 6 ký tự';

  @override
  String get auth_trust_encryption =>
      'Mã hóa AES 256-bit  •  Ưu tiên ngoại tuyến  •  Riêng tư';

  @override
  String get auth_trust_consent =>
      'Dữ liệu tài chính của bạn không bao giờ rời khỏi thiết bị khi chưa có sự đồng ý của bạn.';

  @override
  String get date_today => 'Hôm nay';

  @override
  String get date_yesterday => 'Hôm qua';

  @override
  String get home_greeting_morning => 'Chào buổi sáng,';

  @override
  String get home_greeting_afternoon => 'Chào buổi chiều,';

  @override
  String get home_greeting_evening => 'Chào buổi tối,';

  @override
  String get home_balance_label => 'Số dư';

  @override
  String get home_monthly_income_label => 'Thu nhập tháng';

  @override
  String get home_monthly_expenses_label => 'Chi tiêu tháng';

  @override
  String get home_tab_balance => 'Số dư';

  @override
  String get home_tab_income => 'Thu nhập';

  @override
  String get home_tab_expense => 'Chi tiêu';

  @override
  String get home_badge_net_available => 'Khả dụng ròng';

  @override
  String get home_badge_deficit => 'Thâm hụt tháng này';

  @override
  String get home_badge_received => 'Tổng nhận tháng này';

  @override
  String get home_badge_spent => 'Tổng chi tháng này';

  @override
  String get home_badge_debts_excluded => 'Không bao gồm nợ';

  @override
  String get home_header_recent_income => 'Thu nhập gần đây';

  @override
  String get home_header_recent_expenses => 'Chi tiêu gần đây';

  @override
  String get home_header_recent_transactions => 'Giao dịch gần đây';

  @override
  String get home_header_history => 'Lịch sử';

  @override
  String get home_empty_income_title => 'Chưa có giao dịch thu nhập';

  @override
  String get home_empty_expenses_title => 'Chưa có giao dịch chi tiêu';

  @override
  String get home_empty_transactions_title => 'Chưa có giao dịch nào';

  @override
  String get home_empty_income_sub => 'Chạm để thêm giao dịch thu nhập';

  @override
  String get home_empty_expenses_sub => 'Chạm để thêm giao dịch chi tiêu';

  @override
  String get home_empty_transactions_sub =>
      'Chạm để thêm giao dịch đầu tiên của bạn';

  @override
  String get home_cta_view_all_income => 'Xem tất cả thu nhập trong Lịch sử';

  @override
  String get home_cta_view_all_expenses => 'Xem tất cả chi tiêu trong Lịch sử';

  @override
  String get home_cta_view_all_transactions =>
      'Xem tất cả giao dịch trong Lịch sử';

  @override
  String get home_prompt_active_snackbar =>
      'Tự động theo dõi đang hoạt động! SMS ngân hàng & UPI sẽ được tự động ghi lại.';

  @override
  String get home_prompt_title => 'Bật tự động theo dõi?';

  @override
  String get home_prompt_desc =>
      'Buddy có thể tự động theo dõi chi tiêu của bạn bằng cách đọc thông báo ngân hàng & UPI một cách an toàn để bạn không bao giờ phải ghi chép thủ công.';

  @override
  String get home_prompt_f1_title => 'Tức thì & Rảnh tay';

  @override
  String get home_prompt_f1_desc =>
      'Tự động ghi chi tiêu từ GPay, PhonePe, Paytm & SMS';

  @override
  String get home_prompt_f2_title => '100% Riêng tư & Trên thiết bị';

  @override
  String get home_prompt_f2_desc =>
      'Thông báo chỉ được đọc cục bộ. Không có dữ liệu SMS nào rời khỏi thiết bị của bạn';

  @override
  String get home_prompt_f3_title => 'Toàn quyền kiểm soát bất kỳ lúc nào';

  @override
  String get home_prompt_f3_desc =>
      'Tạm dừng hoặc tắt bất cứ khi nào bạn muốn trong Cài đặt';

  @override
  String get home_prompt_enable_snackbar =>
      'Bật \"Buddy\" trong cài đặt Quyền truy cập thông báo để bắt đầu tự động theo dõi!';

  @override
  String get home_prompt_btn_turn_on => 'Bật tự động theo dõi';

  @override
  String get home_prompt_btn_maybe_later => 'Có thể để sau';

  @override
  String get txn_edit_title => 'Chỉnh sửa giao dịch';

  @override
  String get txn_new_title => 'Giao dịch mới';

  @override
  String get txn_record_expense_subtitle => 'Ghi lại một khoản chi tiêu';

  @override
  String get txn_record_income_subtitle => 'Ghi lại thu nhập bạn đã nhận';

  @override
  String get txn_amount_label => 'Số tiền';

  @override
  String get txn_category_label => 'Danh mục';

  @override
  String get txn_note_optional_label => 'Ghi chú (không bắt buộc)';

  @override
  String get txn_date_label => 'Ngày';

  @override
  String get txn_note_hint => 'ví dụ: Ăn trưa với bạn bè, Đi chợ...';

  @override
  String txn_view_all_categories(int count) {
    return 'Xem tất cả ($count)';
  }

  @override
  String txn_more_count(int count) {
    return 'Thêm ($count)';
  }

  @override
  String get txn_category_selected => 'Đã chọn';

  @override
  String get txn_more_categories => 'Thêm danh mục';

  @override
  String txn_more_options_count(int count) {
    return '+$count tùy chọn khác';
  }

  @override
  String get txn_view_all_category_options => 'Xem tất cả tùy chọn danh mục';

  @override
  String get txn_expense_categories_title => 'Danh mục chi tiêu';

  @override
  String get txn_income_categories_title => 'Danh mục thu nhập';

  @override
  String txn_categories_available(int count) {
    return '$count danh mục khả dụng';
  }

  @override
  String get txn_search_categories_hint => 'Tìm kiếm danh mục...';

  @override
  String get txn_no_categories_found => 'Không tìm thấy danh mục';

  @override
  String get txn_delete_category_title => 'Xóa danh mục?';

  @override
  String txn_delete_category_confirm(String name) {
    return 'Bạn có chắc chắn muốn xóa \"$name\"?\n\nCác giao dịch hiện có thuộc danh mục này vẫn được giữ nguyên, nhưng danh mục này sẽ bị xóa khỏi danh sách của bạn.';
  }

  @override
  String txn_category_deleted(String name) {
    return 'Đã xóa danh mục \"$name\"';
  }

  @override
  String txn_delete_category_error(String error) {
    return 'Không thể xóa danh mục: $error';
  }

  @override
  String get txn_update_expense => 'Cập nhật chi tiêu';

  @override
  String get txn_update_income => 'Cập nhật thu nhập';

  @override
  String get txn_save_expense => 'Lưu chi tiêu';

  @override
  String get txn_save_income => 'Lưu thu nhập';

  @override
  String get txn_error_enter_amount => 'Vui lòng nhập số tiền';

  @override
  String get txn_error_valid_amount => 'Vui lòng nhập một số tiền hợp lệ';

  @override
  String get txn_error_select_category => 'Vui lòng chọn một danh mục';

  @override
  String get txn_updated_online => 'Đã cập nhật giao dịch!';

  @override
  String get txn_updated_offline =>
      'Đã cập nhật giao dịch cục bộ! (Sẽ đồng bộ khi trực tuyến)';

  @override
  String get txn_saved_online => 'Đã lưu giao dịch!';

  @override
  String get txn_saved_offline =>
      'Đã lưu giao dịch cục bộ! (Sẽ đồng bộ khi trực tuyến)';

  @override
  String get txn_save_failed => 'Không thể lưu. Vui lòng thử lại.';

  @override
  String get cat_create_title => 'Tạo danh mục';

  @override
  String get cat_add_custom_expense => 'Thêm danh mục chi tiêu tùy chỉnh';

  @override
  String get cat_add_custom_income => 'Thêm danh mục thu nhập tùy chỉnh';

  @override
  String get cat_preview_default => 'Xem trước danh mục';

  @override
  String get cat_expense_custom_subtitle => 'Chi tiêu • Danh mục tùy chỉnh';

  @override
  String get cat_income_custom_subtitle => 'Thu nhập • Danh mục tùy chỉnh';

  @override
  String get cat_preview_badge => 'XEM TRƯỚC';

  @override
  String get cat_name_label => 'Tên danh mục';

  @override
  String get cat_name_hint => 'ví dụ: Starbucks, Sách, Gym';

  @override
  String get cat_color_label => 'Màu sắc danh mục';

  @override
  String get cat_choose_icon_label => 'Chọn biểu tượng';

  @override
  String get cat_save_button => 'Lưu danh mục';

  @override
  String cat_added_success(String name) {
    return 'Đã thêm danh mục \"$name\"';
  }

  @override
  String get detail_appbar_title => 'Chi tiết giao dịch';

  @override
  String get detail_subtitle_income => 'Thu nhập • Ghi nhận trong Buddy';

  @override
  String get detail_subtitle_expense => 'Chi tiêu • Ghi nhận trong Buddy';

  @override
  String get detail_badge_auto => 'Tự động';

  @override
  String get detail_total_income_received => 'Tổng thu nhập đã nhận';

  @override
  String get detail_total_amount_spent => 'Tổng số tiền đã chi';

  @override
  String get detail_recorded_in_buddy => 'Được ghi nhận trong Buddy';

  @override
  String get detail_meta_time_label => 'Thời gian';

  @override
  String get detail_meta_time_subvalue => 'Ghi nhận lúc';

  @override
  String get detail_meta_category_subvalue => 'Phân loại';

  @override
  String get detail_meta_id_label => 'Mã giao dịch';

  @override
  String get detail_meta_id_subvalue => 'Mã tham chiếu hệ thống';

  @override
  String get detail_entry_source_header => 'NGUỒN NHẬP';

  @override
  String get detail_source_manual_name => 'Nhập thủ công';

  @override
  String get detail_source_manual_sub => 'Được tạo thủ công trong Buddy';

  @override
  String get detail_source_manual_badge => 'Thủ công';

  @override
  String get detail_source_bank_sms => 'SMS ngân hàng';

  @override
  String get detail_source_smart_auto => 'Tự động phát hiện thông minh';

  @override
  String get detail_source_auto_payment => 'Khoản thanh toán tự phát hiện';

  @override
  String get detail_source_auto_bank_alert => 'Cảnh báo ngân hàng tự phát hiện';

  @override
  String get detail_source_smart_sms => 'Tự phát hiện qua SMS thông minh';

  @override
  String get detail_source_auto_sms => 'Tự phát hiện qua SMS';

  @override
  String get detail_source_auto_generic => 'Tự động phát hiện';

  @override
  String get detail_source_auto_app => 'Ứng dụng tự phát hiện';

  @override
  String get detail_source_auto_card => 'Thẻ/thanh toán tự phát hiện';

  @override
  String get detail_notes_and_remarks => 'GHI CHÚ & NHẬN XÉT';

  @override
  String get detail_open_receipt => 'Mở biên lai';

  @override
  String get detail_sheet_title => 'Biên lai & Xuất';

  @override
  String get detail_sheet_subtitle => 'Sao kê PDF kỹ thuật số đã sẵn sàng';

  @override
  String get detail_action_open_title => 'Mở tài liệu';

  @override
  String get detail_action_open_sub =>
      'Xem biên lai độ phân giải cao trên thiết bị';

  @override
  String get detail_action_share_title => 'Chia sẻ biên lai PDF';

  @override
  String get detail_action_share_sub =>
      'Gửi qua WhatsApp, Email, Telegram hoặc AirDrop';

  @override
  String get detail_action_print_title => 'In biên lai';

  @override
  String get detail_action_print_sub => 'Gửi tới máy in không dây đã kết nối';

  @override
  String get detail_delete_title => 'Xóa giao dịch?';

  @override
  String get detail_delete_confirm =>
      'Bạn có chắc chắn muốn xóa giao dịch này không? Hành động này không thể hoàn tác.';

  @override
  String detail_pdf_error(String error) {
    return 'Lỗi khi tạo PDF: $error';
  }

  @override
  String get filtered_title_all => 'Tất cả giao dịch';

  @override
  String get filtered_title_income => 'Giao dịch thu nhập';

  @override
  String get filtered_title_expense => 'Giao dịch chi tiêu';

  @override
  String get filtered_toggle_today => 'Hôm nay';

  @override
  String get filtered_toggle_this_month => 'Tháng này';

  @override
  String get filtered_total_label => 'Tổng cộng';

  @override
  String get filtered_empty_all => 'Không có giao dịch nào';

  @override
  String get filtered_empty_income => 'Không có giao dịch thu nhập nào';

  @override
  String get filtered_empty_expense => 'Không có giao dịch chi tiêu nào';

  @override
  String filtered_empty_for_date(String date) {
    return 'cho ngày $date';
  }

  @override
  String get stats_appbar_title => 'Thống kê';

  @override
  String get stats_pdf_no_txns =>
      'Không tìm thấy giao dịch nào trong khoảng thời gian này';

  @override
  String get stats_report_daily => 'Báo cáo hàng ngày';

  @override
  String get stats_report_weekly => 'Báo cáo hàng tuần';

  @override
  String get stats_report_monthly => 'Báo cáo hàng tháng';

  @override
  String get stats_report_yearly => 'Báo cáo hàng năm';

  @override
  String get stats_report_ready => 'Báo cáo đã sẵn sàng';

  @override
  String get stats_pdf_open => 'Mở PDF';

  @override
  String get stats_pdf_share => 'Chia sẻ PDF';

  @override
  String get stats_pdf_print => 'In PDF';

  @override
  String get stats_picker_select_day => 'Chọn ngày';

  @override
  String get stats_picker_select_week => 'Chọn tuần';

  @override
  String get stats_picker_select_month => 'Chọn tháng';

  @override
  String get stats_picker_select_year => 'Chọn năm';

  @override
  String get stats_this_week => 'Tuần này';

  @override
  String get stats_last_week => 'Tuần trước';

  @override
  String get stats_period_day => 'Ngày';

  @override
  String get stats_period_week => 'Tuần';

  @override
  String get stats_period_month => 'Tháng';

  @override
  String get stats_period_year => 'Năm';

  @override
  String get stats_mode_chart => 'Biểu đồ';

  @override
  String get stats_mode_calendar => 'Lịch';

  @override
  String get stats_total_spent => 'Tổng chi tiêu';

  @override
  String get stats_total_earned => 'Tổng thu nhập';

  @override
  String stats_pct_of_total(String pct) {
    return '$pct% tổng số';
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
      other: '$countString danh mục',
      one: '1 danh mục',
    );
    return '$_temp0';
  }

  @override
  String get stats_compare_yesterday => 'hôm qua';

  @override
  String get stats_compare_last_week => 'tuần trước';

  @override
  String get stats_compare_last_month => 'tháng trước';

  @override
  String get stats_compare_last_year => 'năm ngoái';

  @override
  String stats_reset_filter(String name) {
    return 'Đặt lại: $name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '$pct% so với $period';
  }

  @override
  String get stats_tap_slice_to_filter => 'Chạm vào một phần biểu đồ để lọc';

  @override
  String get stats_no_txns_today =>
      'Không có giao dịch nào được ghi nhận hôm nay';

  @override
  String stats_nothing_recorded(String range) {
    return 'Không có gì được ghi nhận cho $range';
  }

  @override
  String get stats_category_breakdown => 'Phân tích theo danh mục';

  @override
  String get stats_reset => 'Đặt lại';

  @override
  String get stats_peak_none => 'Không có';

  @override
  String get stats_avg_txn => 'Trung bình / Giao dịch';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString giao dịch hôm nay',
      one: '1 giao dịch hôm nay',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => 'Trung bình tháng';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tháng hoạt động',
      one: '1 tháng hoạt động',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => 'Trung bình ngày';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ngày hoạt động',
      one: '1 ngày hoạt động',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => 'Chi tiêu cao nhất';

  @override
  String get stats_peak_income => 'Thu nhập cao nhất';

  @override
  String stats_peak_label(String label) {
    return 'Đỉnh điểm · $label';
  }

  @override
  String get stats_no_activity => 'Không có hoạt động';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString giao dịch',
      one: '1 giao dịch',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => 'Không có khoản chi nào ở đây';

  @override
  String get stats_empty_title_income => 'Không có khoản thu nào ở đây';

  @override
  String get stats_empty_sub =>
      'Sử dụng các mũi tên ở trên để xem khoảng thời gian khác.';

  @override
  String get stats_no_txns_found => 'Không tìm thấy giao dịch nào.';

  @override
  String get debt_snack_separate_on =>
      'Chế độ tách biệt BẬT: Các khoản nợ sẽ không ảnh hưởng đến số dư ví chính của bạn';

  @override
  String get debt_snack_separate_off =>
      'Chế độ kết hợp: Các khoản nợ được tính vào số dư ví chính của bạn';

  @override
  String get debt_title => 'Vay & Cho vay';

  @override
  String get debt_subtitle => 'Theo dõi nợ bạn bè, các khoản vay & thanh toán';

  @override
  String get debt_separate_toggle => 'Tách biệt';

  @override
  String get debt_hero_net_balance => 'Số dư ròng';

  @override
  String get debt_hero_to_receive_lent => 'Cần thu (Cho vay)';

  @override
  String get debt_hero_to_pay_borrowed => 'Cần trả (Đi vay)';

  @override
  String get debt_hero_all_settled => 'Đã thanh toán hết';

  @override
  String get debt_hero_you_are_owed_net => 'Số tiền bạn cần thu ròng';

  @override
  String get debt_hero_you_owe_net => 'Số tiền bạn nợ ròng';

  @override
  String get debt_hero_no_pending_dues => 'Không có khoản nợ chờ xử lý';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString khoản chờ nhận',
      one: '1 khoản chờ nhận',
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
      other: '$countString khoản chờ trả',
      one: '1 khoản chờ trả',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => 'Cần thu';

  @override
  String get debt_tab_to_pay => 'Cần trả';

  @override
  String get debt_sync_dialog_title => 'Giữ các khoản nợ tách biệt?';

  @override
  String get debt_sync_dialog_subtitle =>
      'Chọn xem tiền vay & cho vay cá nhân có làm thay đổi số dư ví chính của bạn hay không.';

  @override
  String get debt_sync_keep_separate => 'Giữ tách biệt';

  @override
  String get debt_sync_on_desc => 'BẬT: Các khoản nợ chỉ lưu trong tab này';

  @override
  String get debt_sync_off_desc =>
      'TẮT (Mặc định): Các khoản nợ được tính chung vào số dư ví của bạn';

  @override
  String get debt_sync_bullet1_title => 'Khi TẮT (Mặc định — Kết hợp)';

  @override
  String get debt_sync_bullet1_desc =>
      'Tiền bạn bè nợ bạn sẽ được cộng vào tổng số dư. Tiền bạn nợ người khác sẽ bị trừ đi. Cả hai đều hiển thị ở Trang chủ và Thống kê.';

  @override
  String get debt_sync_bullet2_title => 'Khi BẬT (Tách biệt)';

  @override
  String get debt_sync_bullet2_desc =>
      'Vay & Cho vay chỉ nằm trong tab này. Số dư ví chính và thống kê sẽ hoàn toàn bỏ qua các khoản nợ bạn bè.';

  @override
  String get debt_sync_bullet3_title => 'Đã lưu vào tài khoản của bạn';

  @override
  String get debt_sync_bullet3_desc =>
      'Lựa chọn của bạn sẽ tự động được ghi nhớ qua các lần khởi động lại và cài đặt lại ứng dụng.';

  @override
  String get debt_sync_got_it => 'Đã hiểu';

  @override
  String get debt_status_all => 'Tất cả';

  @override
  String get debt_status_pending => 'Đang chờ';

  @override
  String get debt_status_settled => 'Đã thanh toán';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return 'Đã trả đúng hạn ($date)';
  }

  @override
  String get debt_status_paid_on_time => 'Đã trả đúng hạn';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return 'Đã trả trễ $days ngày ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return 'Đã trả trễ $days ngày';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return 'Đã thanh toán vào $date';
  }

  @override
  String get debt_status_settled_alone => 'Đã thanh toán';

  @override
  String get debt_status_due_today => 'Đến hạn hôm nay!';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quá hạn $count ngày',
      one: 'Quá hạn 1 ngày',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => 'Đến hạn vào ngày mai';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đến hạn sau $count ngày',
      one: 'Đến hạn sau 1 ngày',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => 'Bạn bè (Cho vay)';

  @override
  String get debt_fallback_friend_borrowed => 'Bạn bè (Đi vay)';

  @override
  String debt_given_on_date(String date) {
    return 'Đã đưa vào $date';
  }

  @override
  String debt_taken_on_date(String date) {
    return 'Đã nhận vào $date';
  }

  @override
  String get debt_repayment_progress => 'Tiến độ trả nợ';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '$percent% • Đã trả $paid trên $total';
  }

  @override
  String debt_repay_date(String date) {
    return 'Hạn trả: $date';
  }

  @override
  String get debt_action_remind => 'Nhắc nhở';

  @override
  String get debt_action_settle => 'Thanh toán';

  @override
  String get debt_action_repay => 'Trả nợ';

  @override
  String get debt_action_reopen => 'Mở lại';

  @override
  String get debt_empty_filtered_title => 'Không có bản ghi phù hợp';

  @override
  String get debt_empty_title => 'Chưa có bản ghi vay hoặc cho vay nào';

  @override
  String get debt_empty_filtered_subtitle =>
      'Hãy thử chọn một bộ lọc khác ở trên';

  @override
  String get debt_empty_subtitle =>
      'Cho bạn bè vay tiền hoặc theo dõi những gì bạn đang nợ.\nTích hợp sẵn tính năng tự động theo dõi chi tiêu & thu nhập!';

  @override
  String get debt_empty_show_all => 'Hiển thị tất cả bản ghi';

  @override
  String get debt_empty_add_first => 'Thêm bản ghi đầu tiên';

  @override
  String get debt_tab_lent => 'Cho vay';

  @override
  String get debt_tab_borrowed => 'Đi vay';

  @override
  String get debt_sheet_edit_title => 'Chỉnh sửa bản ghi nợ';

  @override
  String get debt_sheet_new_lent_title => 'Bản ghi cho vay mới';

  @override
  String get debt_sheet_new_borrow_title => 'Bản ghi đi vay mới';

  @override
  String get debt_sheet_lent_sub => 'Ghi lại số tiền bạn đã đưa để thu lại sau';

  @override
  String get debt_sheet_borrow_sub => 'Ghi lại số tiền bạn đã vay để trả sau';

  @override
  String get debt_contact_select_title => 'Chọn liên hệ trước đây';

  @override
  String get debt_contact_search_hint => 'Tìm kiếm tên liên hệ...';

  @override
  String get debt_contact_empty => 'Không tìm thấy liên hệ';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count khoản đến hạn',
      one: '1 khoản đến hạn',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => 'Ngày trả nợ';

  @override
  String get debt_date_lent => 'Ngày cho vay';

  @override
  String get debt_date_borrowed => 'Ngày đi vay';

  @override
  String get debt_error_enter_valid_amount =>
      'Vui lòng nhập một số tiền hợp lệ';

  @override
  String get debt_error_enter_contact => 'Vui lòng nhập tên người liên hệ';

  @override
  String get debt_snack_updated_offline =>
      'Bản ghi đã được cập nhật cục bộ! (Sẽ đồng bộ khi trực tuyến)';

  @override
  String get debt_snack_saved_offline =>
      'Bản ghi đã được lưu cục bộ! (Sẽ đồng bộ khi trực tuyến)';

  @override
  String get debt_snack_updated => 'Đã cập nhật bản ghi!';

  @override
  String get debt_snack_lent_saved => 'Đã lưu bản ghi cho vay!';

  @override
  String get debt_snack_borrow_saved => 'Đã lưu bản ghi đi vay!';

  @override
  String debt_snack_save_failed(String error) {
    return 'Lưu thất bại: $error';
  }

  @override
  String get debt_error_enter_amount => 'Nhập số tiền';

  @override
  String get debt_error_enter_valid_number => 'Nhập số hợp lệ';

  @override
  String get debt_amount_label => 'Số tiền';

  @override
  String get debt_contact_hint_lent => 'Tên bạn bè hoặc người liên hệ';

  @override
  String get debt_contact_hint_borrow => 'Tên người cho vay hoặc liên hệ';

  @override
  String get debt_error_contact_required => 'Tên người liên hệ là bắt buộc';

  @override
  String get debt_contact_recent_label => 'Gần đây:';

  @override
  String get debt_contact_suggestions_label => 'Gợi ý:';

  @override
  String debt_contact_more_count(int count) {
    return '+$count liên hệ khác';
  }

  @override
  String get debt_timeline_title => 'Mốc thời gian trả nợ';

  @override
  String get debt_timeline_overdue => 'Quá hạn';

  @override
  String debt_timeline_days_remaining(int days) {
    return 'Còn $days ngày';
  }

  @override
  String debt_timeline_in_days(int days) {
    return 'Sau $days ngày';
  }

  @override
  String get debt_quick_3_days => '+3 Ngày';

  @override
  String get debt_quick_1_week => '+1 Tuần';

  @override
  String get debt_quick_2_weeks => '+2 Tuần';

  @override
  String get debt_quick_1_month => '+1 Tháng';

  @override
  String get debt_urgency_flexible => 'Linh hoạt';

  @override
  String get debt_urgency_normal => 'Bình thường';

  @override
  String get debt_urgency_strict => 'Nghiêm ngặt';

  @override
  String get debt_note_hint => 'Ghi chú hoặc lý do (không bắt buộc)';

  @override
  String get debt_remind_switch_label => 'Nhắc nhở vào ngày đến hạn';

  @override
  String get debt_btn_update => 'Cập nhật bản ghi';

  @override
  String get debt_btn_save_lent => 'Lưu bản ghi cho vay';

  @override
  String get debt_btn_save_borrow => 'Lưu bản ghi đi vay';

  @override
  String debt_reminder_subject(String amount) {
    return 'Lời nhắc trả tiền thân thiện ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return 'Chào $name,\n\nHy vọng bạn vẫn khỏe! Chỉ là lời nhắc thân thiện về khoản $amount đã mượn vào $date.\nNhư chúng ta đã trao đổi, ngày trả dự kiến là $dueDate.\n\nKhi nào thuận tiện chuyển khoản, bạn nhắn mình nhé. Cảm ơn bạn!';
  }

  @override
  String debt_snack_share_failed(String error) {
    return 'Không thể mở chia sẻ: $error';
  }

  @override
  String get debt_settle_title_lent => 'Thanh toán khoản cho vay';

  @override
  String get debt_settle_title_borrow => 'Ghi nhận trả nợ';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • Còn lại: $remaining';
  }

  @override
  String get debt_settle_prompt_lent => 'Họ đã trả lại bao nhiêu?';

  @override
  String get debt_settle_prompt_borrow => 'Bạn đang trả bao nhiêu?';

  @override
  String get debt_settle_full_chip => 'Toàn bộ';

  @override
  String get debt_settle_note_hint =>
      'Ghi chú (không bắt buộc, ví dụ: Chuyển khoản, Tiền mặt, Phần 1)';

  @override
  String get debt_settle_label_settling => 'Đang thanh toán';

  @override
  String get debt_settle_label_fully_settled => '✅ Đã thanh toán đầy đủ';

  @override
  String get debt_settle_label_remaining => 'Còn lại';

  @override
  String get debt_settle_value_done => 'Hoàn tất!';

  @override
  String get debt_settle_record_as_income =>
      'Ghi nhận là Thu nhập trong trình theo dõi của bạn';

  @override
  String get debt_settle_record_as_expense =>
      'Ghi nhận là Chi tiêu trong trình theo dõi của bạn';

  @override
  String get debt_snack_fully_settled => 'Đã thanh toán toàn bộ!';

  @override
  String debt_snack_partial_payment(String amount) {
    return 'Đã ghi nhận thanh toán một phần $amount.';
  }

  @override
  String get debt_btn_confirm_full_settlement => 'Xác nhận thanh toán toàn bộ';

  @override
  String get debt_btn_confirm_full_repayment => 'Xác nhận trả hết nợ';

  @override
  String get debt_btn_record_partial_settlement =>
      'Ghi nhận thanh toán một phần';

  @override
  String get debt_btn_record_partial_repayment => 'Ghi nhận trả nợ một phần';

  @override
  String get debt_snack_reopened =>
      'Bản ghi đã được mở lại ở trạng thái đang chờ';

  @override
  String get debt_detail_title => 'Chi tiết bản ghi nợ';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • Tiền cho vay';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • Tiền đi vay';
  }

  @override
  String get debt_detail_direction_lent => 'Bạn cho vay (Cần thu)';

  @override
  String get debt_detail_direction_borrowed => 'Bạn đi vay (Cần trả)';

  @override
  String get debt_detail_amount_fully_settled => 'Đã thanh toán hết';

  @override
  String get debt_detail_amount_remaining => 'Số dư còn lại';

  @override
  String get debt_detail_amount_to_receive => 'Số tiền cần thu';

  @override
  String get debt_detail_amount_to_repay => 'Số tiền cần trả';

  @override
  String debt_detail_of_original(String amount) {
    return 'trên tổng số $amount';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return 'Đã trả: $amount ($percent%)';
  }

  @override
  String get debt_detail_100_repaid => 'Đã trả 100%';

  @override
  String debt_detail_left_amount(String amount) {
    return 'Còn lại: $amount';
  }

  @override
  String get debt_detail_meta_initiated => 'Ngày bắt đầu';

  @override
  String debt_detail_repaid_on(String date) {
    return 'Đã trả ngày $date';
  }

  @override
  String get debt_detail_settled => 'Đã thanh toán';

  @override
  String get debt_detail_due_today => 'Đến hạn hôm nay';

  @override
  String debt_detail_days_overdue(num days) {
    return 'Quá hạn $days ngày';
  }

  @override
  String debt_detail_in_days(num days) {
    return 'Sau $days ngày';
  }

  @override
  String get debt_detail_notif_active =>
      'Thông báo nhắc nhở ngày đến hạn đang hoạt động';

  @override
  String get debt_detail_note_label => 'Ghi chú';

  @override
  String debt_detail_history_title(int count) {
    return 'Lịch sử thanh toán ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return 'Tổng cộng: +$amount';
  }

  @override
  String get debt_settlement_note_full => 'Thanh toán đầy đủ';

  @override
  String get debt_settlement_note_partial => 'Thanh toán một phần';

  @override
  String get debt_btn_record_settlement => 'Ghi nhận thanh toán';

  @override
  String get debt_btn_record_repayment => 'Ghi nhận trả nợ';

  @override
  String get debt_btn_send_whatsapp => 'Gửi lời nhắc qua WhatsApp';

  @override
  String get debt_btn_reopen => 'Mở lại dưới dạng nợ đang chờ';

  @override
  String get debt_status_due_today_caps => 'Đến Hạn Hôm Nay';

  @override
  String debt_status_overdue_days_abs(num days) {
    return 'Quá hạn $days ngày';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return 'Đang chờ • Đến hạn sau $days ngày';
  }

  @override
  String get debt_delete_dialog_title => 'Xóa bản ghi?';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return 'Bạn có chắc chắn muốn xóa bản ghi nợ này cho $name ($amount) không?';
  }

  @override
  String get debt_delete_linked_txn =>
      'Đồng thời xóa giao dịch Chi tiêu/Thu nhập liên quan';

  @override
  String get debt_snack_deleted => 'Đã xóa bản ghi';

  @override
  String get offline_banner_offline =>
      'Bạn đang ngoại tuyến • Hoạt động cục bộ';

  @override
  String get offline_banner_online =>
      'Đã trực tuyến trở lại • Đang đồng bộ hóa thay đổi';

  @override
  String get offline_banner_check => 'Kiểm tra';

  @override
  String get currency_picker_title_existing =>
      'Chọn Quốc gia & Tiền tệ của bạn';

  @override
  String get currency_picker_title_normal => 'Quốc gia & Tiền tệ';

  @override
  String get currency_picker_note_existing =>
      'Buddy hiện hỗ trợ hơn 195 quốc gia! Vui lòng chọn quốc gia của bạn để ký hiệu tiền tệ và tính năng tự động theo dõi khớp với nội tệ. Số tiền giao dịch hiện có sẽ không thay đổi.';

  @override
  String get currency_picker_note_normal =>
      'Thay đổi tiền tệ chỉ cập nhật ký hiệu hiển thị và quy tắc tự động theo dõi. Số tiền giao dịch hiện có của bạn sẽ không bị quy đổi.';

  @override
  String get currency_picker_search_hint => 'Tìm kiếm quốc gia hoặc tiền tệ...';

  @override
  String get currency_picker_select_country => 'Chọn một quốc gia';

  @override
  String currency_picker_save(String flag, String code) {
    return 'Lưu — $flag $code';
  }

  @override
  String get guest_modal_saved_google =>
      'Tài khoản đã được lưu với Google! Dữ liệu được bảo toàn.';

  @override
  String get guest_modal_merged_success =>
      'Đã hợp nhất thành công! Tất cả dữ liệu khách đã được lưu.';

  @override
  String get guest_modal_linked_google =>
      'Tài khoản đã được liên kết với Google! Dữ liệu được bảo toàn.';

  @override
  String get guest_modal_merged_guest_added =>
      'Đã hợp nhất thành công! Dữ liệu khách đã được thêm vào tài khoản.';

  @override
  String get guest_modal_created_success =>
      'Đã tạo tài khoản! Tất cả dữ liệu của bạn đã được lưu.';

  @override
  String get guest_modal_signed_in_merged =>
      'Đã đăng nhập! Các giao dịch khách đã được hợp nhất vào tài khoản.';

  @override
  String get guest_modal_existing_title => 'Đã tìm thấy tài khoản hiện có';

  @override
  String guest_modal_existing_msg(String email) {
    return 'Tài khoản với $email đã tồn tại. Bạn có muốn hợp nhất tất cả các giao dịch khách vào tài khoản này không?';
  }

  @override
  String get guest_modal_btn_merge => 'Hợp nhất dữ liệu';

  @override
  String get guest_modal_account_exists_title => 'Tài khoản đã tồn tại';

  @override
  String guest_modal_account_exists_msg(String email) {
    return 'Tài khoản cho $email đã được đăng ký. Bạn có muốn chuyển sang Đăng nhập và hợp nhất dữ liệu khách của mình không?';
  }

  @override
  String get guest_modal_btn_signin_merge => 'Đăng nhập & Hợp nhất';

  @override
  String get guest_modal_header_save => 'Lưu tài khoản của bạn';

  @override
  String get guest_modal_sub_preserve =>
      'Lưu giữ vĩnh viễn tất cả các giao dịch của bạn';

  @override
  String get guest_modal_sub_merge =>
      'Hợp nhất dữ liệu khách vào tài khoản hiện có';

  @override
  String get guest_modal_google_save => 'Lưu bằng Google';

  @override
  String get guest_modal_google_signin => 'Đăng nhập & Hợp nhất bằng Google';

  @override
  String get guest_modal_divider_save => 'hoặc lưu bằng email';

  @override
  String get guest_modal_divider_signin => 'hoặc đăng nhập bằng email';

  @override
  String get guest_modal_btn_save_account => 'Lưu tài khoản';

  @override
  String get guest_modal_btn_signin_merge_data =>
      'Đăng nhập & Hợp nhất dữ liệu';

  @override
  String get guest_modal_loading_saving => 'Đang lưu tài khoản...';

  @override
  String get guest_modal_loading_merging => 'Đang hợp nhất dữ liệu...';

  @override
  String get guest_modal_hint_password_create =>
      'Tạo mật khẩu (tối thiểu 6 ký tự)';

  @override
  String get guest_modal_hint_password_enter =>
      'Nhập mật khẩu tài khoản của bạn';

  @override
  String get profile_action_loading => 'Vui lòng đợi...';

  @override
  String get profile_action_loading_moment => 'Vui lòng đợi một lát...';

  @override
  String get profile_member_recent => 'Gần đây';

  @override
  String get profile_section_appearance => 'Giao diện';

  @override
  String get profile_section_help => 'Trợ giúp & hỗ trợ';

  @override
  String get profile_rate_playstore => 'Đánh giá trên Play Store';

  @override
  String get profile_rate_playstore_sub =>
      'Nếu bạn yêu thích Buddy, hãy để lại đánh giá nhé';

  @override
  String get profile_report_bug => 'Báo cáo lỗi';

  @override
  String get profile_request_feature => 'Yêu cầu tính năng';

  @override
  String get profile_buy_chai => 'Mời tôi một ly trà';

  @override
  String get profile_privacy_policy => 'Chính sách quyền riêng tư';

  @override
  String get profile_terms => 'Điều khoản dịch vụ';

  @override
  String get profile_section_account => 'Tài khoản';

  @override
  String get profile_signin_save => 'Đăng nhập / Lưu tài khoản';

  @override
  String get profile_signin_save_sub =>
      'Lưu giữ vĩnh viễn tất cả dữ liệu khách của bạn';

  @override
  String get profile_logout => 'Đăng xuất';

  @override
  String get profile_delete_account => 'Xóa tài khoản';

  @override
  String get profile_delete_account_sub => 'Xóa vĩnh viễn dữ liệu của bạn';

  @override
  String get profile_guest_banner_title => 'Lưu dữ liệu khách của bạn';

  @override
  String get profile_guest_banner_sub =>
      'Đăng nhập hoặc tạo tài khoản để đồng bộ hóa vĩnh viễn.';

  @override
  String get profile_guest_user => 'Người dùng khách';

  @override
  String get profile_add_name => 'Thêm tên của bạn';

  @override
  String get profile_guest_signin_badge => 'Đăng nhập';

  @override
  String get profile_guest_tap_save =>
      'Chạm để đăng nhập & lưu các giao dịch của bạn';

  @override
  String profile_member_since(String date) {
    return 'Thành viên từ $date';
  }

  @override
  String get profile_balance_this_month => 'Số dư tháng này';

  @override
  String get profile_income_chip => 'Thu nhập';

  @override
  String get profile_expenses_chip => 'Chi tiêu';

  @override
  String get profile_stat_top_category => 'Danh mục hàng đầu';

  @override
  String get profile_stat_saved => 'Tiết kiệm';

  @override
  String get profile_stat_transactions => 'Giao dịch';

  @override
  String get profile_theme_system => 'Hệ thống';

  @override
  String get profile_theme_light => 'Sáng';

  @override
  String get profile_theme_dark => 'Tối';

  @override
  String get profile_name_updated => 'Đã cập nhật tên';

  @override
  String get profile_edit_name_title => 'Chỉnh sửa tên';

  @override
  String get profile_edit_name_sub =>
      'Nhập tên bạn muốn hiển thị trên hồ sơ và các báo cáo.';

  @override
  String get profile_edit_name_hint => 'Tên của bạn';

  @override
  String get profile_btn_cancel => 'Hủy';

  @override
  String get profile_btn_save => 'Lưu';

  @override
  String get profile_logout_guest_title => 'Đăng xuất tài khoản khách?';

  @override
  String get profile_logout_guest_msg =>
      'Tất cả các giao dịch, danh mục và khoản nợ của bạn sẽ bị xóa vĩnh viễn.\n\nHãy lưu tài khoản trước để giữ an toàn cho dữ liệu của bạn!';

  @override
  String get profile_logout_guest_btn_delete => 'Đăng xuất & xóa';

  @override
  String get profile_logout_guest_btn_save => 'Lưu tài khoản trước';

  @override
  String get profile_logout_title => 'Đăng xuất?';

  @override
  String get profile_logout_msg =>
      'Bạn sẽ cần đăng nhập lại để truy cập dữ liệu của mình.';

  @override
  String get profile_action_clearing_guest => 'Đang xóa dữ liệu khách...';

  @override
  String get profile_action_logging_out => 'Đang đăng xuất...';

  @override
  String get profile_delete_title => 'Xóa tài khoản?';

  @override
  String get profile_delete_msg =>
      'Thao tác này sẽ xóa vĩnh viễn tài khoản và tất cả dữ liệu của bạn. Không thể hoàn tác hành động này.';

  @override
  String get profile_delete_btn_confirm => 'Xóa';

  @override
  String get profile_delete_cannot_undo => 'Không thể hoàn tác hành động này.';

  @override
  String get profile_action_deleting_account => 'Đang xóa tài khoản...';

  @override
  String get profile_delete_success => 'Đã xóa tài khoản thành công';

  @override
  String get profile_verify_title => 'Yêu cầu xác minh';

  @override
  String get profile_verify_msg =>
      'Google yêu cầu xác minh danh tính để xóa tài khoản của bạn. Bạn có muốn xác minh bằng Google bây giờ không?';

  @override
  String get profile_verify_btn_confirm => 'Xác minh & Xóa';

  @override
  String get profile_verify_cancelled => 'Đã hủy xóa tài khoản.';

  @override
  String get profile_action_verifying_google => 'Đang xác minh danh tính...';

  @override
  String get profile_verify_google_cancelled =>
      'Đã hủy xác minh Google. Tài khoản chưa bị xóa.';

  @override
  String get profile_action_verifying_pwd => 'Đang xác minh mật khẩu...';

  @override
  String get profile_verify_pwd_incorrect =>
      'Mật khẩu không chính xác. Tài khoản chưa bị xóa.';

  @override
  String get profile_final_confirm_title => 'Xác nhận lần cuối';

  @override
  String get profile_final_confirm_prefix => 'Vui lòng nhập ';

  @override
  String get profile_final_confirm_keyword => 'XÓA';

  @override
  String get profile_final_confirm_suffix =>
      ' vào bên dưới để xóa vĩnh viễn tài khoản và tất cả dữ liệu của bạn.';

  @override
  String get profile_final_confirm_btn => 'Xóa tất cả';

  @override
  String get profile_pwd_confirm_title => 'Xác nhận mật khẩu';

  @override
  String get profile_pwd_confirm_msg =>
      'Vui lòng nhập mật khẩu tài khoản của bạn để xác thực xóa vĩnh viễn.';

  @override
  String get profile_pwd_confirm_hint => 'Mật khẩu của bạn';

  @override
  String get profile_pwd_confirm_btn => 'Xóa tài khoản';

  @override
  String profile_snack_error(String error) {
    return 'Lỗi: $error';
  }

  @override
  String get feedback_err_play_store => 'Không thể mở Google Play Store';

  @override
  String feedback_info_email_copied(String email) {
    return 'Không tìm thấy ứng dụng email. Đã sao chép email nhà phát triển ($email) vào bộ nhớ tạm!';
  }

  @override
  String support_snack_copied(String url) {
    return 'Đã sao chép liên kết hỗ trợ vào bộ nhớ tạm: $url';
  }

  @override
  String get support_prompt_title => 'Bạn thích Buddy chứ? ☕';

  @override
  String get support_prompt_msg =>
      'Bạn đã theo dõi chi tiêu với Buddy hơn một tháng qua! 💛\n\nBuddy hoàn toàn miễn phí và không có quảng cáo. Nếu ứng dụng giúp việc quản lý tài chính của bạn dễ dàng hơn, hãy cân nhắc mời nhà phát triển một ly trà để giúp ứng dụng tiếp tục phát triển!';

  @override
  String get support_prompt_btn_chai => 'Mời tôi một ly trà ☕';

  @override
  String get support_prompt_btn_rate => 'Đánh giá ứng dụng / Gửi phản hồi';

  @override
  String get support_prompt_btn_later => 'Có thể để sau';

  @override
  String legal_err_cannot_open(String label) {
    return 'Không thể mở $label';
  }

  @override
  String legal_err_opening(String label, String error) {
    return 'Lỗi khi mở $label: $error';
  }

  @override
  String get nav_home => 'Trang chủ';

  @override
  String get nav_stats => 'Thống kê';

  @override
  String get nav_debts => 'Sổ nợ';

  @override
  String get nav_profile => 'Hồ sơ';

  @override
  String csv_import_err_prefix(String error) {
    return 'Lỗi nhập: $error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return 'Nhập thất bại: $message';
  }

  @override
  String get csv_import_btn_keep_saved => 'Giữ lại bản đã lưu';

  @override
  String get csv_import_btn_undo_now => 'Hoàn tác ngay';

  @override
  String csv_import_undo_failed(String error) {
    return 'Hoàn tác thất bại: $error';
  }

  @override
  String get csv_import_no_categories_type =>
      'Không tìm thấy danh mục nào cho loại này';

  @override
  String get settings_btn_enable => 'Bật';

  @override
  String get notif_action_yes => '✅ Có, thêm';

  @override
  String get notif_action_no => '❌ Không, bỏ qua';

  @override
  String notif_duplicate_big_text(int count) {
    return 'Tìm thấy $count giao dịch tương tự trong 24 giờ qua.\n\nChạm vào \"Có\" để thêm giao dịch này hoặc \"Không\" để bỏ qua.';
  }

  @override
  String get notif_duplicate_big_title => '⚠️ Có thể trùng lặp';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ Giao dịch trùng lặp?';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) - Tìm thấy $count giao dịch tương tự';
  }

  @override
  String get notif_added_big_text =>
      'Giao dịch của bạn đã được tự động thêm vào trình theo dõi chi tiêu.';

  @override
  String get notif_added_title => '✅ Đã thêm giao dịch';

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
    return '📅 Sắp tới: $person nợ $amount';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 Sắp tới: Bạn nợ $person $amount';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return '$person dự kiến sẽ trả $amount sau 2 ngày. Bạn có thể muốn gửi lời nhắc!';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return 'Khoản thanh toán $amount cho $person sẽ đến hạn sau 2 ngày. Hãy lên kế hoạch nhé!';
  }

  @override
  String get notif_debt_advance_summary => 'Đến hạn sau 2 ngày';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 Khoản phải thu đến hạn hôm nay: $person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 Khoản phải trả đến hạn hôm nay: $person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return '$person dự kiến sẽ trả $amount hôm nay. Chạm để xem chi tiết!';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return 'Hôm nay là ngày đến hạn trả $amount cho $person.';
  }

  @override
  String get notif_debt_due_summary_lend => 'Khoản vay của người mượn đến hạn';

  @override
  String get notif_debt_due_summary_borrow => 'Khoản nợ phải trả đến hạn';

  @override
  String csv_export_err_prefix(String error) {
    return 'Lỗi xuất: $error';
  }

  @override
  String get settings_snack_enable_buddy =>
      'Bật \"Buddy\" trong cài đặt quyền truy cập thông báo, sau đó quay lại';

  @override
  String get pdf_receipt_income => 'BIÊN LAI THU NHẬP';

  @override
  String get pdf_receipt_expense => 'BIÊN LAI CHI TIÊU';

  @override
  String pdf_receipt_number(String shortId) {
    return 'BIÊN LAI #$shortId';
  }

  @override
  String get pdf_receipt_total_income => 'TỔNG THU NHẬP ĐÃ NHẬN';

  @override
  String get pdf_receipt_total_expense => 'TỔNG SỐ TIỀN ĐÃ THANH TOÁN';

  @override
  String get pdf_receipt_verified => '[OK] Đã xác minh & ghi nhận trong Buddy';

  @override
  String get pdf_receipt_specs => 'CHI TIẾT GIAO DỊCH';

  @override
  String get pdf_col_category => 'Danh mục';

  @override
  String get pdf_col_type => 'Loại giao dịch';

  @override
  String get pdf_col_date => 'Ngày ghi nhận';

  @override
  String get pdf_col_time => 'Thời gian ghi nhận';

  @override
  String get pdf_col_entry_method => 'Phương thức nhập';

  @override
  String get pdf_col_reference => 'Mã tham chiếu nội bộ';

  @override
  String get pdf_notes_remarks => 'GHI CHÚ & NHẬN XÉT';

  @override
  String get pdf_kpi_total_income => 'TỔNG THU NHẬP';

  @override
  String get pdf_kpi_total_expense => 'TỔNG CHI TIÊU';

  @override
  String get pdf_kpi_net_balance => 'SỐ DƯ RÒNG';

  @override
  String get pdf_kpi_savings_rate => 'TỶ LỆ TIẾT KIỆM';

  @override
  String pdf_itemized_log(int count) {
    return 'NHẬT KÝ CHI TIẾT GIAO DỊCH ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return 'Trang $page / $total';
  }

  @override
  String get lang_picker_footer_note => 'Một số bản dịch được hỗ trợ bởi máy.';

  @override
  String get nav_home_short => 'Trang chủ';

  @override
  String get nav_stats_short => 'Thống kê';

  @override
  String get nav_debts_short => 'Sổ nợ';

  @override
  String get nav_profile_short => 'Hồ sơ';

  @override
  String get home_tab_balance_short => 'Số dư';

  @override
  String get home_tab_income_short => 'Thu nhập';

  @override
  String get home_tab_expense_short => 'Chi tiêu';

  @override
  String get type_income_short => 'Thu nhập';

  @override
  String get type_expense_short => 'Chi tiêu';

  @override
  String get debt_tab_to_receive_short => 'Cần thu';

  @override
  String get debt_tab_to_pay_short => 'Cần trả';

  @override
  String get debt_tab_lent_short => 'Cho vay';

  @override
  String get debt_tab_borrowed_short => 'Đi vay';

  @override
  String get debt_status_all_short => 'Tất cả';

  @override
  String get debt_status_pending_short => 'Đang chờ';

  @override
  String get debt_status_settled_short => 'Đã thanh toán';

  @override
  String get debt_urgency_flexible_short => 'Linh hoạt';

  @override
  String get debt_urgency_normal_short => 'Bình thường';

  @override
  String get debt_urgency_strict_short => 'Nghiêm ngặt';

  @override
  String get common_save_short => 'Lưu';

  @override
  String get common_cancel_short => 'Hủy';

  @override
  String get common_done_short => 'Xong';

  @override
  String get txn_save_expense_short => 'Lưu chi tiêu';

  @override
  String get txn_save_income_short => 'Lưu thu nhập';

  @override
  String get cat_save_button_short => 'Lưu danh mục';

  @override
  String get debt_btn_save_lent_short => 'Lưu bản ghi cho vay';

  @override
  String get debt_btn_save_borrow_short => 'Lưu bản ghi đi vay';

  @override
  String get debt_btn_record_settlement_short => 'Ghi nhận thanh toán';

  @override
  String get guest_modal_google_save_short => 'Lưu bằng Google';

  @override
  String get guest_modal_btn_save_account_short => 'Lưu tài khoản';

  @override
  String get filtered_toggle_today_short => 'Hôm nay';

  @override
  String get filtered_toggle_this_month_short => 'Tháng này';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return 'Đã đọc $total dòng: $ready sẵn sàng, $duplicates trùng lặp, $errors lỗi, $skipped bỏ qua';
  }

  @override
  String get csv_import_reconciliation_tap_hint =>
      'Chạm để xem các dòng bị bỏ qua và lý do';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return 'Các dòng bị bỏ qua ($count)';
  }

  @override
  String get csv_import_skipped_blank => 'Dòng trống';

  @override
  String get csv_import_skipped_summary => 'Dòng tổng kết';

  @override
  String get csv_import_skipped_header => 'Dòng tiêu đề lặp lại';

  @override
  String get csv_import_skipped_preamble => 'Dòng tiêu đề sao kê';

  @override
  String get csv_import_skipped_transfer => 'Chuyển khoản (loại trừ mặc định)';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dòng chưa có danh mục và sẽ nhập thành Other',
      one: '1 dòng chưa có danh mục và sẽ nhập thành Other',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button => 'Lưu các dòng bị từ chối';

  @override
  String get csv_import_save_rejected_button_short => 'Lưu dòng lỗi';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return 'Đã lưu $count dòng bị từ chối vào Tải xuống thành $fileName';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return 'Xem $count dòng này là chi tiêu';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return '$count là chi tiêu';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return 'Xem $count dòng này là thu nhập';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return '$count là thu nhập';
  }

  @override
  String get csv_import_no_transactions_found =>
      'Không tìm thấy giao dịch nào trong tệp này.';

  @override
  String get csv_import_unclosed_quote_banner =>
      'Phát hiện dấu ngoặc kép chưa đóng. Kiểm tra danh sách lỗi trước khi nhập.';

  @override
  String get csv_import_intro_title => 'Nhập giao dịch';

  @override
  String get csv_import_intro_body =>
      'Hỗ trợ mọi tệp CSV ngân hàng hoặc bản xuất Buddy. Với Excel, hãy chọn Lưu thành > CSV trước.';

  @override
  String get csv_import_choose_file_btn => 'Chọn tệp';

  @override
  String get csv_import_download_sample_btn => 'Tải tệp mẫu';

  @override
  String csv_import_sample_saved(String fileName) {
    return 'Đã lưu tệp mẫu thành $fileName';
  }

  @override
  String get csv_import_reading_file => 'Đang đọc tệp…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tìm thấy $count giao dịch',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => 'Sẵn sàng';

  @override
  String get csv_import_status_attention => 'Cần xem lại';

  @override
  String get csv_import_status_attention_short => 'Xem lại';

  @override
  String get csv_import_status_skipped => 'Đã bỏ qua';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return 'Đã phát hiện: $delimiter, $dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => 'Phân cách dấu phẩy';

  @override
  String get csv_import_delimiter_word_semicolon => 'Phân cách chấm phẩy';

  @override
  String get csv_import_delimiter_word_tab => 'Phân cách Tab';

  @override
  String get csv_import_delimiter_word_pipe => 'Phân cách gạch đứng';

  @override
  String get csv_import_date_word_dmy => 'ngày/tháng/năm';

  @override
  String get csv_import_date_word_mdy => 'tháng/ngày/năm';

  @override
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  ) {
    return '$sample đang được đọc là $currentDate. Đổi sang $alternateDate?';
  }

  @override
  String get csv_import_switch_btn => 'Đổi';

  @override
  String get csv_import_keep_btn => 'Giữ nguyên';

  @override
  String get csv_import_encoding_tie_question => 'Chọn kiểu văn bản đọc rõ:';

  @override
  String get csv_import_match_title => 'Ghép các cột';

  @override
  String get csv_import_match_subtitle =>
      'Cho Buddy biết nội dung từng cột trong tệp.';

  @override
  String get csv_import_match_continue => 'Tiếp tục xem tóm tắt';

  @override
  String csv_import_sample_values_label(String examples) {
    return 'Mẫu: $examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return 'Đây là $role';
  }

  @override
  String get csv_import_preview_top_title => 'Xem trước giao dịch';

  @override
  String get csv_import_see_all => 'Xem tất cả';

  @override
  String get csv_import_filter_all => 'Tất cả';

  @override
  String get csv_import_zero_disabled_reason =>
      'Không có giao dịch nào sẵn sàng nhập';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sẽ tạo $count danh mục mới',
      zero: 'Khớp toàn bộ danh mục',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other => 'Đưa danh mục lạ vào Khác';

  @override
  String get csv_import_put_all_other_short => 'Vào Khác';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count đã có trong Buddy (bỏ qua)',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => 'Xem giao dịch';

  @override
  String get csv_import_overflow_not_right => 'Đọc chưa đúng?';

  @override
  String get csv_import_advanced_title => 'Tùy chọn nâng cao';

  @override
  String get csv_import_fix_everything => 'Sửa tất cả các lỗi có thể';

  @override
  String get csv_import_fix_everything_short => 'Sửa tất cả';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: 'Đã sửa $fixed lỗi',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dòng chưa rõ loại',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc =>
      'Chọn chi tiêu, thu nhập hoặc bỏ qua.';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dòng thu nhập có số âm',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc =>
      'Thu nhập âm thường là khoản chi.';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dòng thiếu hoặc sai ngày',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc =>
      'Chọn ngày chung, lấy ngày dòng trước hoặc bỏ qua.';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dòng số tiền sai hoặc bằng 0',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc =>
      'Không thể tự đoán số tiền. Chạm để sửa hoặc bỏ qua.';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dòng bị dư cột',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc =>
      'Thường do dấu phẩy nằm trong ghi chú.';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dòng thiếu dấu ngoặc kép đóng',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc =>
      'Dấu ngoặc mở có thể gộp nhiều dòng lại.';

  @override
  String get csv_import_action_expense => 'Chi tiêu';

  @override
  String get csv_import_action_income => 'Thu nhập';

  @override
  String get csv_import_action_skip_these => 'Bỏ qua';

  @override
  String get csv_import_action_treat_expense => 'Xem như chi tiêu';

  @override
  String get csv_import_action_pick_date => 'Chọn 1 ngày cho tất cả';

  @override
  String get csv_import_action_prev_date => 'Dùng ngày hợp lệ trước đó';

  @override
  String get csv_import_action_merge_note => 'Gộp phần dư vào ghi chú';

  @override
  String get csv_import_action_skip_damaged => 'Bỏ qua phần lỗi';

  @override
  String get csv_import_action_cancel_file => 'Hủy & sửa tệp';

  @override
  String get csv_import_action_keep_skipped => 'Giữ bỏ qua';

  @override
  String get csv_import_action_as_expense => 'Nhập thành chi tiêu';

  @override
  String get csv_import_action_as_income => 'Nhập thành thu nhập';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count điều chỉnh nhỏ',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã bỏ qua $count dòng không phải giao dịch',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => 'Sửa dòng';

  @override
  String get csv_import_edit_save_include => 'Lưu & thêm';

  @override
  String get csv_import_edit_amount_error => 'Nhập số tiền lớn hơn 0';

  @override
  String get csv_import_sample_rows_hint => 'Chạm vào bất kỳ dòng nào để sửa';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lần nhập cuối: $count giao dịch ($date)',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thay đổi đang chờ đồng bộ',
      one: '1 thay đổi đang chờ đồng bộ',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count đang đồng bộ';
  }

  @override
  String get auth_pending_sync_title => 'Thay đổi chưa đồng bộ';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count thay đổi chưa được đồng bộ. Đăng xuất có thể làm mất các dữ liệu này.',
      one:
          '1 thay đổi chưa được đồng bộ. Đăng xuất có thể làm mất dữ liệu này.',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => 'Đợi';

  @override
  String get auth_pending_sync_sign_out_anyway => 'Vẫn đăng xuất';

  @override
  String get auth_pending_sync_delete_anyway => 'Vẫn tiếp tục';

  @override
  String get draft_restored_hint => 'Đã khôi phục bản nháp';

  @override
  String get draft_discard_btn => 'Bỏ qua';

  @override
  String import_interrupted_title(int saved, int total) {
    return 'Nhập bị gián đoạn: đã lưu $saved/$total';
  }

  @override
  String get import_interrupted_continue => 'Tiếp tục';

  @override
  String get import_interrupted_undo => 'Hoàn tác';

  @override
  String get import_interrupted_keep => 'Giữ phần đã lưu';

  @override
  String get import_limit_disabled_msg =>
      'Tính năng nhập CSV tạm thời không khả dụng. Vui lòng thử lại sau.';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return 'Vui lòng đợi $seconds giây trước khi nhập tiếp.';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return 'Đã đạt giới hạn hôm nay ($used/$limit dòng). Lưu thành bản nhập chờ cho ngày mai?';
  }

  @override
  String get import_limit_over_cap_title => 'Chia nhỏ tệp nhập';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return 'Hiện chỉ nhập được $allowed/$total dòng (hôm nay đã dùng $used/$dailyCap). Nhập $allowed ngay và lưu $remaining vào hàng chờ?';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return 'Nhập $count ngay';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return 'Lưu chờ ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return 'Hạn mức hôm nay: còn $remaining/$limit';
  }

  @override
  String settings_pending_import_title(int count) {
    return 'Bản nhập CSV đang chờ ($count)';
  }

  @override
  String get settings_pending_import_subtitle =>
      'Chạm để tiếp tục hoặc xóa các dòng còn lại';

  @override
  String get settings_pending_import_resume => 'Tiếp tục nhập';

  @override
  String get settings_pending_import_discard => 'Hủy bỏ';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return 'Vui lòng đợi $seconds giây trước khi xuất lại.';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return 'Đã xóa $deleted mục (không thể xóa $remaining mục — chạm Hoàn tác lần nữa để thử lại).';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return 'Đã đạt giới hạn ghi đám mây. Đã lưu $saved; các dòng còn lại vẫn an toàn trên máy.';
  }

  @override
  String get windowed_loading_older_transactions =>
      'Đang tải giao dịch cũ hơn...';

  @override
  String get windowed_load_older_error => 'Không thể tải các giao dịch cũ hơn.';

  @override
  String get windowed_retry_btn => 'Thử lại';

  @override
  String get windowed_search_older_btn => 'Tìm giao dịch cũ hơn';

  @override
  String get windowed_search_older_desc =>
      'Tải các giao dịch trước khoảng thời gian gần đây.';

  @override
  String get windowed_full_export_warn_title => 'Xuất toàn bộ lịch sử?';

  @override
  String get windowed_full_export_warn_body =>
      'Các giao dịch cũ ngoài khoảng thời gian gần đây sẽ được tải một lần và lưu vào bộ nhớ đệm trên thiết bị này.';

  @override
  String get windowed_full_export_confirm_btn => 'Xuất tất cả';
}
