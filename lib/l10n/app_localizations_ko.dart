// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => '저장';

  @override
  String get common_cancel => '취소';

  @override
  String get common_delete => '삭제';

  @override
  String get common_edit => '수정';

  @override
  String get common_done => '완료';

  @override
  String get common_ok => '확인';

  @override
  String get common_close => '닫기';

  @override
  String get common_add => '추가';

  @override
  String get common_back => '뒤로';

  @override
  String get common_loading => '로딩 중…';

  @override
  String get common_error => '문제가 발생했습니다. 다시 시도해 주세요.';

  @override
  String get common_retry => '다시 시도';

  @override
  String get common_confirm => '확인';

  @override
  String get lang_picker_title => '언어 선택';

  @override
  String get lang_picker_subtitle => '설정에서 언제든지 변경할 수 있습니다.';

  @override
  String get lang_picker_continue => '계속하기';

  @override
  String get settings_language => '언어';

  @override
  String get settings_language_subtitle => '앱 표시 언어 선택';

  @override
  String get settings_title => '설정';

  @override
  String get settings_subtitle => '나에게 맞는 Buddy 맞춤 설정';

  @override
  String get settings_chip_autodetect => '자동 감지';

  @override
  String get settings_chip_on => '켬';

  @override
  String get settings_chip_off => '끔';

  @override
  String get settings_chip_theme => '테마';

  @override
  String get settings_section_appearance => '화면 표시';

  @override
  String get settings_section_currency_region => '통화 및 지역';

  @override
  String get settings_country_currency_title => '국가 및 통화';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol  (표시 전용 — 기존 금액은 환전되지 않음)';
  }

  @override
  String get settings_non_india_tip_active =>
      '자동 추적을 사용하려면 은행 앱에서 거래 알림을 켜세요. Buddy가 자동으로 감지합니다.';

  @override
  String get settings_non_india_tip_pending =>
      '해당 국가에 대한 자동 감지 기능이 점진적으로 출시되고 있습니다. 현재는 직접 거래를 추가해 주세요 — 준비되면 자동으로 활성화됩니다.';

  @override
  String get settings_section_home_balance => '홈 잔액';

  @override
  String get settings_home_balance_debts_title => '빌림 & 빌려줌 포함';

  @override
  String get settings_home_balance_debts_sub_on => '부채가 잔액 계산에 반영됩니다';

  @override
  String get settings_home_balance_debts_sub_off => '부채를 별도로 관리합니다';

  @override
  String get settings_section_smart_tracking => '스마트 추적';

  @override
  String get settings_smart_tracking_title => '은행 알림 추적';

  @override
  String get settings_smart_tracking_subtitle => '수신 거래 내역 자동 기록';

  @override
  String get settings_battery_optimization_title => '배터리 최적화 예외 설정';

  @override
  String get settings_battery_optimization_subtitle => '백그라운드에서 안정적인 감지를 유지합니다';

  @override
  String get settings_autostart_title => '자동 시작 권한 허용';

  @override
  String get settings_autostart_subtitle =>
      'Vivo, Xiaomi, Oppo 및 Samsung 기기에서 필요';

  @override
  String get settings_snack_auto_detect_enabled => '자동 감지 활성화됨!';

  @override
  String get settings_snack_auto_detect_disabled => '자동 감지 비활성화됨';

  @override
  String settings_snack_error_toggle(String error) {
    return '오류: $error';
  }

  @override
  String get settings_section_data => '데이터';

  @override
  String get settings_clear_today_title => '오늘 데이터 삭제';

  @override
  String get settings_clear_today_subtitle => '오늘 기록된 내역만 삭제';

  @override
  String get settings_clear_today_dialog_title => '오늘 데이터를 삭제하시겠습니까?';

  @override
  String get settings_clear_today_dialog_msg =>
      '오늘의 모든 거래가 삭제됩니다. 이 작업은 실행 취소할 수 없습니다.';

  @override
  String settings_snack_deleted_today(int count) {
    return '오늘 기록된 거래 $count건 삭제됨';
  }

  @override
  String get settings_clear_month_title => '이번 달 데이터 삭제';

  @override
  String get settings_clear_month_subtitle => '이번 달에 기록된 내역 삭제';

  @override
  String get settings_clear_month_dialog_title => '이번 달 데이터를 삭제하시겠습니까?';

  @override
  String get settings_clear_month_dialog_msg =>
      '이번 달의 모든 거래가 삭제됩니다. 이 작업은 실행 취소할 수 없습니다.';

  @override
  String settings_snack_deleted_month(int count) {
    return '이번 달 거래 $count건 삭제됨';
  }

  @override
  String get settings_clear_all_title => '모든 데이터 삭제';

  @override
  String get settings_clear_all_subtitle => '모든 거래 내역을 영구적으로 삭제';

  @override
  String get settings_clear_all_dialog_title => '모든 데이터를 삭제하시겠습니까?';

  @override
  String get settings_clear_all_dialog_msg =>
      '모든 거래가 영구적으로 삭제됩니다. 이 작업은 실행 취소할 수 없습니다.';

  @override
  String get settings_snack_all_data_cleared => '모든 데이터가 삭제되었습니다';

  @override
  String settings_undo_import_failed(String error) {
    return '실행 취소 실패: $error';
  }

  @override
  String get settings_section_help_support => '도움말 및 지원';

  @override
  String get settings_rate_play_title => 'Google Play에서 평가하기';

  @override
  String get settings_rate_play_subtitle => 'Play 스토어에 리뷰 및 별점 남기기';

  @override
  String get settings_report_bug_title => '버그 신고';

  @override
  String get settings_report_bug_subtitle => '개발자에게 진단 내용 직접 이메일 전송';

  @override
  String get settings_request_feature_title => '기능 제안';

  @override
  String get settings_request_feature_subtitle => 'Buddy 개선을 위한 아이디어 공유';

  @override
  String get settings_buy_chai_title => '개발자에게 차 한 잔 선물하기 ☕';

  @override
  String get settings_buy_chai_subtitle => 'Buddy 개발 후원하기';

  @override
  String get settings_privacy_policy_title => '개인정보 처리방침';

  @override
  String get settings_privacy_policy_subtitle => 'Buddy가 데이터 및 알림을 보호하는 방법';

  @override
  String get settings_terms_title => '서비스 이용약관';

  @override
  String get settings_terms_subtitle => '애플리케이션 이용약관';

  @override
  String get settings_section_account => '계정';

  @override
  String get settings_save_account_title => '로그인 / 계정 저장';

  @override
  String get settings_save_account_subtitle => '모든 게스트 데이터를 영구적으로 보관하세요';

  @override
  String get settings_sign_out_title => '로그아웃';

  @override
  String get settings_sign_out_subtitle => '계정에서 안전하게 로그아웃';

  @override
  String get settings_delete_account_title => '계정 삭제';

  @override
  String get settings_delete_account_subtitle => '계정 및 클라우드 데이터를 영구 삭제';

  @override
  String get settings_action_msg_wait => '잠시만 기다려 주세요...';

  @override
  String get settings_action_msg_wait_moment => '잠시만 기다려 주세요...';

  @override
  String get settings_logout_dialog_title => '로그아웃하시겠습니까?';

  @override
  String get settings_logout_dialog_msg => '데이터에 접근하려면 다시 로그인해야 합니다.';

  @override
  String get settings_btn_logout => '로그아웃';

  @override
  String get settings_action_msg_logging_out => '로그아웃 중...';

  @override
  String get settings_delete_account_dialog_title => '계정을 삭제하시겠습니까?';

  @override
  String get settings_delete_account_dialog_msg =>
      '계정과 모든 데이터(거래, 카테고리, 부채, 설정)가 영구적으로 삭제됩니다. 이 작업은 실행 취소할 수 없습니다.';

  @override
  String get settings_action_msg_deleting => '계정 삭제 중...';

  @override
  String get settings_snack_account_deleted => '계정이 성공적으로 삭제되었습니다';

  @override
  String get settings_reauth_dialog_title => '본인 인증 필요';

  @override
  String get settings_reauth_dialog_msg =>
      '계정을 삭제하려면 Google 본인 인증이 필요합니다. 지금 Google로 인증하시겠습니까?';

  @override
  String get settings_btn_verify_delete => '인증 및 삭제';

  @override
  String get settings_snack_deletion_cancelled => '계정 삭제가 취소되었습니다.';

  @override
  String get settings_action_msg_verifying_identity => '신원 확인 중...';

  @override
  String get settings_snack_google_cancelled =>
      'Google 인증이 취소되었습니다. 계정이 삭제되지 않았습니다.';

  @override
  String get settings_action_msg_verifying_password => '비밀번호 확인 중...';

  @override
  String get settings_snack_incorrect_password =>
      '비밀번호가 올바르지 않습니다. 계정이 삭제되지 않았습니다.';

  @override
  String get settings_btn_cancel => '취소';

  @override
  String get settings_btn_delete => '삭제';

  @override
  String get settings_btn_confirm => '확인';

  @override
  String get settings_type_delete_title => '최종 확인';

  @override
  String get settings_type_delete_prefix => '계정과 모든 데이터를 영구적으로 삭제하려면 ';

  @override
  String get settings_type_delete_keyword => 'DELETE';

  @override
  String get settings_type_delete_suffix => ' 를 입력하세요.';

  @override
  String get settings_type_delete_hint => 'DELETE';

  @override
  String get settings_btn_delete_forever => '영구 삭제';

  @override
  String get settings_password_dialog_title => '비밀번호 재입력';

  @override
  String get settings_password_dialog_msg =>
      '보안을 위해 계정 삭제를 확인하는 비밀번호를 다시 입력해 주세요.';

  @override
  String get settings_password_dialog_hint => '비밀번호';

  @override
  String settings_footer_version(String version) {
    return 'Buddy $version';
  }

  @override
  String get settings_footer_tagline => '손쉬운 개인 금융 관리를 위해 만들어졌습니다';

  @override
  String get settings_export_csv => 'CSV 내보내기';

  @override
  String get settings_export_csv_subtitle => 'RFC-4180 CSV 파일로 거래 내역 내보내기';

  @override
  String get csv_export_title => 'CSV 내보내기';

  @override
  String get csv_export_range_all => '전체 기간';

  @override
  String get csv_export_range_this_month => '이번 달';

  @override
  String get csv_export_range_custom => '직접 기간 선택';

  @override
  String get csv_export_select_range => '날짜 범위 선택';

  @override
  String get csv_export_empty => '내보낼 거래 내역이 없습니다';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '거래 $count개 내보냄',
      one: '거래 1개 내보냄',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject => 'Buddy 거래 내역 내보내기';

  @override
  String csv_export_share_text(int count) {
    return 'Buddy에서 거래 $count건을 내보냈습니다';
  }

  @override
  String get csv_export_saved_title => '다운로드 폴더에 저장됨';

  @override
  String csv_export_saved_message(String fileName) {
    return '다운로드 폴더에 $fileName(으)로 저장되었습니다';
  }

  @override
  String get common_share => '공유';

  @override
  String get settings_import_csv => 'CSV 파일 가져오기';

  @override
  String get settings_import_csv_subtitle => 'CSV 파일에서 거래 내역 가져오기';

  @override
  String get csv_import_title => 'CSV 가져오기';

  @override
  String get csv_import_empty_file => '선택한 파일이 비어 있습니다.';

  @override
  String get csv_excel_file_unsupported =>
      'Excel 파일입니다. 파일을 열고 다른 이름으로 저장 > CSV를 선택한 후 해당 CSV 파일을 가져오세요.';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return '파일에 $count개의 행이 포함되어 있어 안전 한도인 $max행을 초과합니다.';
  }

  @override
  String get csv_import_format => '형식';

  @override
  String get csv_import_encoding => '인코딩';

  @override
  String get csv_import_delimiter => '구분 기호';

  @override
  String get csv_import_date_format => '날짜 형식';

  @override
  String get csv_import_format_autodetect => '자동 감지';

  @override
  String get csv_import_format_buddy => 'Buddy 내보내기 파일';

  @override
  String get csv_import_format_other => '기타 CSV 파일';

  @override
  String get csv_import_format_generic => '기타 CSV 파일';

  @override
  String get csv_import_delimiter_comma => '쉼표 (,)';

  @override
  String get csv_import_delimiter_semicolon => '세미콜론 (;)';

  @override
  String get csv_import_delimiter_tab => '탭';

  @override
  String get csv_import_delimiter_pipe => '파이프 (|)';

  @override
  String get csv_import_date_auto => '자동';

  @override
  String get csv_import_date_day_first => '일/월/년 (DD/MM/YYYY)';

  @override
  String get csv_import_date_month_first => '월/일/년 (MM/DD/YYYY)';

  @override
  String get csv_import_encoding_utf8 => 'UTF-8';

  @override
  String get csv_import_encoding_windows1256 => 'Windows-1256 (아랍어)';

  @override
  String get csv_import_encoding_windows1252 => 'Windows-1252 (서유럽)';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 준비됨',
      one: '1개 준비됨',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '중복 $count개',
      one: '중복 1개',
    );
    return '$_temp0';
  }

  @override
  String csv_import_errors_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '오류 $count개',
      one: '오류 1개',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이체 $count건 건너뜀',
      one: '이체 1건 건너뜀',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return '건너뛴 중복 항목 ($count)';
  }

  @override
  String get csv_import_duplicates_toggle => '중복 항목도 가져오기';

  @override
  String csv_import_transfers_title(int count) {
    return '건너뛴 이체 항목 ($count)';
  }

  @override
  String get csv_import_transfers_toggle => '이체 항목도 가져오기';

  @override
  String csv_import_errors_title(int count) {
    return '오류가 있는 행 ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return '미리보기 (총 $total행 중 처음 $shown행)';
  }

  @override
  String get csv_import_category_mapping_title => '카테고리 매핑';

  @override
  String get csv_import_category_mapping_button => '카테고리 매핑';

  @override
  String get csv_import_category_mapping_subtitle =>
      '원본 카테고리를 Buddy 카테고리에 매핑하세요';

  @override
  String get csv_import_column_mapping_title => '열 매핑';

  @override
  String get csv_import_change_columns_button => '열 변경';

  @override
  String get csv_import_column_col_date => '날짜';

  @override
  String get csv_import_column_col_time => '시간';

  @override
  String get csv_import_column_col_amount => '금액';

  @override
  String get csv_import_column_col_income => '수입 금액';

  @override
  String get csv_import_column_col_expense => '지출 금액';

  @override
  String get csv_import_column_col_type => '유형';

  @override
  String get csv_import_column_col_category => '카테고리';

  @override
  String get csv_import_column_col_note => '메모';

  @override
  String get csv_import_column_col_wallet => '지갑 / 계좌 (무시됨)';

  @override
  String get csv_import_column_col_currency => '통화 (무시됨)';

  @override
  String get csv_import_column_col_ignore => '무시';

  @override
  String get csv_import_column_apply => '열 매핑 적용';

  @override
  String get csv_import_column_required_error =>
      '날짜 및 금액(또는 개별 수입/지출) 열을 선택해 주세요';

  @override
  String csv_import_writes_count(int count) {
    return '기록할 데이터: $count건';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '거래 $count개 가져오기',
      one: '거래 1개 가져오기',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_preview_mode_notice =>
      '가져오기 미리보기 모드입니다. 데이터가 아직 기록되지 않았습니다.';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return '이 파일에는 $count개의 지갑/계좌가 포함되어 있습니다. 모든 거래는 단일 Buddy 계정으로 통합되어 가져옵니다.';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return '이 파일에는 $count개의 통화가 포함되어 있습니다. 모든 거래는 현재 설정된 통화로 가져옵니다.';
  }

  @override
  String csv_import_row_number(int number) {
    return '$number행';
  }

  @override
  String get csv_import_cat_mapping_expense_section => '지출 카테고리';

  @override
  String get csv_import_cat_mapping_income_section => '수입 카테고리';

  @override
  String csv_import_cat_create_new(String name) {
    return '새 \"$name\" 만들기';
  }

  @override
  String get csv_import_cat_status_exact => '일치';

  @override
  String get csv_import_cat_status_alias => '매칭됨';

  @override
  String get csv_import_cat_status_unmatched => '미매칭';

  @override
  String get settings_undo_import => '가져오기 취소';

  @override
  String get settings_undo_import_subtitle => '최근 CSV 가져오기를 되돌리고 가져온 거래 제거';

  @override
  String get csv_import_progress_title => '거래 가져오는 중';

  @override
  String csv_import_progress_status(int completed, int total) {
    return '총 $total건 중 $completed건 가져오는 중...';
  }

  @override
  String get csv_import_progress_offline => '이 기기에 저장되었으며 온라인 상태가 되면 동기화됩니다';

  @override
  String get csv_import_cancel_button => '취소';

  @override
  String get csv_import_cancel_confirm_title => '가져오기를 취소하시겠습니까?';

  @override
  String get csv_import_cancel_confirm_message =>
      '가져오기를 중단하시겠습니까? 이미 저장된 거래는 계정에 유지되며 나중에 취소할 수 있습니다.';

  @override
  String get csv_import_cancel_confirm_yes => '가져오기 취소';

  @override
  String get csv_import_cancel_confirm_no => '계속 가져오기';

  @override
  String get csv_import_success_title => '가져오기 완료';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '거래 $count개를 성공적으로 가져왔습니다',
      one: '거래 1개를 성공적으로 가져왔습니다',
    );
    return '$_temp0';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '거래 $count개가 로컬에 저장되었습니다. 온라인 상태가 되면 동기화됩니다.',
      one: '거래 1개가 로컬에 저장되었습니다. 온라인 상태가 되면 동기화됩니다.',
    );
    return '$_temp0';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '가져오기가 취소되었습니다. 거래 $count개가 저장되었습니다.',
      one: '가져오기가 취소되었습니다. 거래 1개가 저장되었습니다.',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_undo_action => '실행 취소';

  @override
  String get csv_import_undo_title => '가져오기 취소';

  @override
  String get csv_import_undo_confirm_title => '가져온 거래를 삭제하시겠습니까?';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return '$date에 가져온 거래 $count건을 삭제하시겠습니까? 해당 거래에 적용된 모든 수정사항도 영구적으로 삭제됩니다.';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return '이 가져오기 중에 생성된 사용되지 않는 카테고리도 함께 삭제 ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '가져온 거래 $count개를 성공적으로 삭제했습니다',
      one: '가져온 거래 1개를 성공적으로 삭제했습니다',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_undo_already_undone => '이 가져오기 일괄 처리는 이미 취소되었습니다';

  @override
  String get csv_import_no_batches_to_undo => '취소할 수 있는 최근 가져오기 내역이 없습니다';

  @override
  String get csv_import_select_batch_to_undo => '취소할 가져오기 일괄 처리 선택';

  @override
  String get csv_import_quota_warning =>
      '대량의 데이터 가져오기는 일일 Firebase 사용량을 크게 소모할 수 있습니다';

  @override
  String get common_skip => '건너뛰기';

  @override
  String get common_continue => '계속';

  @override
  String get common_now => '방금';

  @override
  String get common_just_now => '방금 전';

  @override
  String get common_not_now => '나중에';

  @override
  String get auth_already_have_account => '이미 계정이 있으신가요?  ';

  @override
  String get auth_sign_in => '로그인';

  @override
  String get onboarding_step0_headline => '언어를 선택하세요';

  @override
  String get onboarding_step0_body => '설정에서 언제든지 변경할 수 있습니다.';

  @override
  String get onboarding_step1_headline => '어느 국가에 거주하시나요?\n통화를 선택하세요.';

  @override
  String get onboarding_step1_body => '거주 국가에 맞춰 자동 추적 및 통화 기호가 맞춤 설정됩니다.';

  @override
  String get onboarding_step2_headline => '지출이\n자동으로 기록됩니다.';

  @override
  String get onboarding_step2_body =>
      '평소처럼 원하는 은행이나 간편결제로 결제하세요. Buddy가 결제 알림을 감지하여 자동으로 기록합니다.';

  @override
  String get onboarding_step3_headline => '인증번호(OTP)는\n절대 읽지 않습니다.';

  @override
  String get onboarding_step3_body =>
      '알림은 휴대폰 내에서 필터링됩니다. 은행 인증번호나 개인 대화는 완전히 무시됩니다.';

  @override
  String onboarding_step4_headline(String symbol) {
    return '모든 프리미엄 기능,\n평생 ${symbol}0.';
  }

  @override
  String get onboarding_step4_body =>
      '히트맵, 카테고리 심층 분석, 친구와의 차용/정산 관리가 첫날부터 모두 무료로 제공됩니다.';

  @override
  String get onboarding_step4_cta => '무료로 지출 관리 시작하기';

  @override
  String get onboarding_footer_free_forever => '평생 무료. 무광고. 철저한 개인정보 보호.';

  @override
  String get onboarding_permission_title => '알림 접근 권한 허용';

  @override
  String get onboarding_permission_body =>
      'Buddy는 휴대폰의 은행 및 결제 알림을 읽어 지출을 자동으로 기록합니다. 인증번호와 개인 메시지는 무시되며 설정에서 언제든지 끌 수 있습니다.';

  @override
  String get onboarding_permission_allow => '허용 및 계속하기';

  @override
  String get onboarding_stage_bank_alert => '은행 알림';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return '$channel(으)로 $merchant에 $amount 결제 완료';
  }

  @override
  String get onboarding_categorized_and_logged => '카테고리 분류 및 기록 완료';

  @override
  String get onboarding_reading_alert => '알림을 분석하는 중…';

  @override
  String get onboarding_filter_active_title => '기기 내 보안 필터 작동 중';

  @override
  String get onboarding_filter_active_subtitle =>
      '결제 알림만 안전하게 사용됩니다. 다른 데이터는 접근하지 않습니다.';

  @override
  String get onboarding_sample_otp_title => '로그인 인증번호: 482910';

  @override
  String get onboarding_sample_otp_sub => '인증번호 및 비밀번호 문자';

  @override
  String get onboarding_badge_ignored => '무시됨';

  @override
  String get onboarding_sample_chat_title => '오늘 점심 같이 먹을래?';

  @override
  String get onboarding_sample_chat_sub => '개인 대화 메시지';

  @override
  String get onboarding_sample_bank_sub => '인증된 은행 거래 알림';

  @override
  String get onboarding_badge_logged => '기록됨';

  @override
  String get onboarding_tab_heatmaps => '히트맵';

  @override
  String get onboarding_tab_borrow_lend => '빌림 & 빌려줌';

  @override
  String get onboarding_tab_categories => '카테고리';

  @override
  String onboarding_heatmap_title(String month) {
    return '$month 지출 히트맵';
  }

  @override
  String get onboarding_heatmap_daily_avg => '일 평균';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return '최고 지출 ($monthShort 5일)';
  }

  @override
  String get onboarding_debt_tracker_title => '빌림 & 빌려줌 관리';

  @override
  String get onboarding_sample_debt_sub => '빌려줌 • 저녁 식사 정산';

  @override
  String get onboarding_sample_debt_due => '3일 후 만기';

  @override
  String get onboarding_sample_debt_settle => '원탭 정산';

  @override
  String get onboarding_top_categories_title => '최다 지출 카테고리';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return '총 $symbol$amount';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return '전체의 $pct% • 거래 $count건';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return '평생 ${symbol}0';
  }

  @override
  String get onboarding_no_subscriptions => '구독료 없음. 광고 없음.';

  @override
  String get onboarding_pro_unlocked => '첫날부터 모든 프리미엄 기능 무료 잠금 해제.';

  @override
  String get onboarding_country_title => '어느 국가에 거주하시나요?\n통화를 선택하세요.';

  @override
  String get onboarding_country_search_hint => '195개 이상의 국가 또는 통화 검색...';

  @override
  String get onboarding_country_no_match => '일치하는 국가를 찾을 수 없습니다';

  @override
  String get onboarding_country_no_match_hint =>
      '위의 칩에서 \"기타\"를 탭하거나 철자를 확인하세요';

  @override
  String onboarding_country_private_badge(String symbol) {
    return '100% 비공개 • 은행 로그인 불필요 • 평생 ${symbol}0';
  }

  @override
  String get onboarding_pride_title_in => '인도 맞춤 지원 🇮🇳';

  @override
  String get onboarding_pride_title_ae => '아랍에미리트(UAE) 맞춤 지원 🇦🇪';

  @override
  String get onboarding_pride_title_us => '미국 맞춤 지원 🇺🇸';

  @override
  String get onboarding_pride_title_gb => '영국 맞춤 지원 🇬🇧';

  @override
  String get onboarding_pride_title_sa => '사우디아라비아 맞춤 지원 🇸🇦';

  @override
  String get onboarding_pride_title_ca => '캐나다 맞춤 지원 🇨🇦';

  @override
  String get onboarding_pride_title_au => '호주 맞춤 지원 🇦🇺';

  @override
  String get onboarding_pride_title_sg => '싱가포르 맞춤 지원 🇸🇬';

  @override
  String get onboarding_pride_title_pk => '파키스탄 맞춤 지원 🇵🇰';

  @override
  String get onboarding_pride_title_bd => '방글라데시 맞춤 지원 🇧🇩';

  @override
  String get onboarding_pride_title_ng => '나이지리아 맞춤 지원 🇳🇬';

  @override
  String get onboarding_pride_title_ke => '케냐 맞춤 지원 🇰🇪';

  @override
  String get onboarding_pride_title_de => '독일 맞춤 지원 🇩🇪';

  @override
  String get onboarding_pride_title_fr => '프랑스 맞춤 지원 🇫🇷';

  @override
  String get onboarding_pride_title_jp => '일본 맞춤 지원 🇯🇵';

  @override
  String get onboarding_pride_title_br => '브라질 맞춤 지원 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return '$name 맞춤 지원 $flag';
  }

  @override
  String get onboarding_pride_sub_in => 'UPI 및 40개 이상의 인도 은행 알림 자동 감지 (₹, INR)';

  @override
  String get onboarding_pride_sub_ae =>
      'ENBD, ADCB, FAB 및 카드 결제 알림 자동 감지 (AED)';

  @override
  String get onboarding_pride_sub_us =>
      'Chase, BoA, Amex 및 Apple Pay 자동 감지 (\$)';

  @override
  String get onboarding_pride_sub_gb =>
      'Monzo, Barclays, Revolut 및 카드 결제 자동 감지 (£)';

  @override
  String get onboarding_pride_sub_sa =>
      'Al Rajhi, SNB, Riyad 및 mada 자동 감지 (SAR)';

  @override
  String get onboarding_pride_sub_ca =>
      'RBC, TD, Scotiabank 및 Interac 자동 감지 (CA\$)';

  @override
  String get onboarding_pride_sub_au =>
      'CommBank, ANZ, NAB 및 카드 결제 자동 감지 (A\$)';

  @override
  String get onboarding_pride_sub_sg => 'DBS, OCBC, UOB 및 PayNow 자동 감지 (S\$)';

  @override
  String get onboarding_pride_sub_pk =>
      'HBL, Meezan, Raast 및 JazzCash 자동 감지 (Rs)';

  @override
  String get onboarding_pride_sub_bd => 'bKash, Nagad 및 현지 은행 알림 자동 감지 (৳)';

  @override
  String get onboarding_pride_sub_ng =>
      'GTBank, Access, Zenith 및 계좌 이체 자동 감지 (₦)';

  @override
  String get onboarding_pride_sub_ke => 'M-PESA 및 케냐 현지 은행 알림 자동 감지 (KSh)';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return '$symbol ($code) 통화로 100% 안전한 온디바이스 비공개 추적';
  }

  @override
  String get category_food_and_dining => '식비 및 외식';

  @override
  String get category_groceries => '식료품';

  @override
  String get category_transport => '교통';

  @override
  String get category_fuel => '주유';

  @override
  String get category_gym_and_fitness => '운동 및 피트니스';

  @override
  String get category_medical => '의료 및 건강';

  @override
  String get category_education => '교육';

  @override
  String get category_rent => '월세';

  @override
  String get category_bills_and_utilities => '공과금 및 요금';

  @override
  String get category_recharge => '통신 요금 충전';

  @override
  String get category_coffee => '커피 및 음료';

  @override
  String get category_travel => '여행';

  @override
  String get category_party => '모임 및 파티';

  @override
  String get category_gifts_and_charity => '선물 및 기부';

  @override
  String get category_subscriptions => '정기 구독';

  @override
  String get category_local_food => '로컬 푸드';

  @override
  String get category_wifi => '인터넷 및 Wi-Fi';

  @override
  String get category_lending => '빌려줌';

  @override
  String get category_salary => '급여';

  @override
  String get category_freelance => '프리랜서';

  @override
  String get category_business => '사업 수입';

  @override
  String get category_investment => '투자';

  @override
  String get category_interest => '이자';

  @override
  String get category_refund => '환불';

  @override
  String get category_gift => '선물';

  @override
  String get category_cashback => '캐시백';

  @override
  String get category_rental_income => '임대 수입';

  @override
  String get category_borrowing => '빌림';

  @override
  String get category_other => '기타';

  @override
  String get type_income => '수입';

  @override
  String get type_expense => '지출';

  @override
  String onboarding_step_indicator(int current, int total) {
    return '$total단계 중 $current단계';
  }

  @override
  String get auth_sign_in_button => '로그인';

  @override
  String get auth_create_account => '계정 만들기';

  @override
  String get auth_no_internet => '인터넷에 연결되지 않았습니다. 네트워크 상태를 확인해 주세요.';

  @override
  String get auth_login_success => '로그인에 성공했습니다!';

  @override
  String get auth_google_success => 'Google 계정으로 로그인되었습니다!';

  @override
  String get auth_sign_in_cancelled => '로그인이 취소되었습니다';

  @override
  String get auth_guest_success => '게스트 모드로 계속합니다';

  @override
  String get auth_enter_email_first => '위의 입력란에 이메일 주소를 먼저 입력해 주세요';

  @override
  String get auth_password_reset_sent =>
      '비밀번호 재설정 링크가 전송되었습니다! 받은편지함을 확인해 주세요.';

  @override
  String get auth_welcome_back => '다시 오신 것을 환영합니다';

  @override
  String get auth_sign_in_subtitle => 'Buddy 계정으로 로그인하세요';

  @override
  String get auth_label_email_address => '이메일 주소';

  @override
  String get auth_hint_email => '이메일을 입력하세요';

  @override
  String get auth_error_enter_email => '이메일을 입력해 주세요';

  @override
  String get auth_error_valid_email => '유효한 이메일 주소를 입력해 주세요';

  @override
  String get auth_label_password => '비밀번호';

  @override
  String get auth_hint_password => '비밀번호를 입력하세요';

  @override
  String get auth_error_enter_password => '비밀번호를 입력해 주세요';

  @override
  String get auth_error_password_min_length => '비밀번호는 최소 6자 이상이어야 합니다';

  @override
  String get auth_forgot_password => '비밀번호를 잊으셨나요?';

  @override
  String get auth_signing_in => '로그인 중...';

  @override
  String get auth_or_continue_with => '또는 다음으로 계속하기';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => '게스트';

  @override
  String get auth_dont_have_account => '계정이 없으신가요? ';

  @override
  String get auth_signup_success => '계정이 성공적으로 생성되었습니다!';

  @override
  String get auth_signup_subtitle => '손쉽게 자산 관리를 시작해 보세요';

  @override
  String get auth_label_full_name => '이름';

  @override
  String get auth_hint_full_name => '이름을 입력하세요';

  @override
  String get auth_error_enter_name => '이름을 입력해 주세요';

  @override
  String get auth_error_name_min_length => '이름은 최소 2자 이상이어야 합니다';

  @override
  String get auth_hint_email_example => 'name@example.com';

  @override
  String get auth_hint_password_min => '최소 6자 이상';

  @override
  String get auth_error_enter_password_signup => '비밀번호를 입력해 주세요';

  @override
  String get auth_label_confirm_password => '비밀번호 확인';

  @override
  String get auth_hint_confirm_password => '비밀번호를 다시 입력하세요';

  @override
  String get auth_error_confirm_password => '비밀번호 확인을 입력해 주세요';

  @override
  String get auth_error_passwords_do_not_match => '비밀번호가 일치하지 않습니다';

  @override
  String get auth_creating_account => '계정 생성 중...';

  @override
  String get common_or => '또는';

  @override
  String get auth_continue_with_google => 'Google로 계속하기';

  @override
  String get auth_already_have_account_prompt => '이미 계정이 있으신가요? ';

  @override
  String get auth_explore_as_guest => '로그인 없이 게스트로 둘러보기';

  @override
  String get auth_password_weak => '보안 취약 (8자 이상, 숫자 조합 권장)';

  @override
  String get auth_password_good => '적절한 비밀번호';

  @override
  String get auth_password_strong => '안전한 비밀번호';

  @override
  String get auth_password_min_chars => '최소 6자 이상';

  @override
  String get auth_trust_encryption =>
      '256비트 AES 암호화  •  오프라인 우선  •  철저한 개인정보 보호';

  @override
  String get auth_trust_consent => '사용자의 동의 없이 금융 데이터가 기기 외부로 전송되지 않습니다.';

  @override
  String get date_today => '오늘';

  @override
  String get date_yesterday => '어제';

  @override
  String get home_greeting_morning => '좋은 아침입니다,';

  @override
  String get home_greeting_afternoon => '즐거운 오후입니다,';

  @override
  String get home_greeting_evening => '편안한 저녁입니다,';

  @override
  String get home_balance_label => '잔액';

  @override
  String get home_monthly_income_label => '월간 수입';

  @override
  String get home_monthly_expenses_label => '월간 지출';

  @override
  String get home_tab_balance => '잔액';

  @override
  String get home_tab_income => '수입';

  @override
  String get home_tab_expense => '지출';

  @override
  String get home_badge_net_available => '순 사용 가능액';

  @override
  String get home_badge_deficit => '이번 달 적자';

  @override
  String get home_badge_received => '이번 달 총 수입';

  @override
  String get home_badge_spent => '이번 달 총 지출';

  @override
  String get home_badge_debts_excluded => '부채 제외됨';

  @override
  String get home_header_recent_income => '최근 수입';

  @override
  String get home_header_recent_expenses => '최근 지출';

  @override
  String get home_header_recent_transactions => '최근 거래';

  @override
  String get home_header_history => '내역';

  @override
  String get home_empty_income_title => '수입 내역이 없습니다';

  @override
  String get home_empty_expenses_title => '지출 내역이 없습니다';

  @override
  String get home_empty_transactions_title => '아직 거래 내역이 없습니다';

  @override
  String get home_empty_income_sub => '탭하여 수입 거래를 추가하세요';

  @override
  String get home_empty_expenses_sub => '탭하여 지출 거래를 추가하세요';

  @override
  String get home_empty_transactions_sub => '탭하여 첫 거래를 추가해 보세요';

  @override
  String get home_cta_view_all_income => '내역에서 모든 수입 보기';

  @override
  String get home_cta_view_all_expenses => '내역에서 모든 지출 보기';

  @override
  String get home_cta_view_all_transactions => '내역에서 모든 거래 보기';

  @override
  String get home_prompt_active_snackbar =>
      '자동 추적이 활성화되었습니다! 은행 및 결제 알림이 자동으로 기록됩니다.';

  @override
  String get home_prompt_title => '자동 추적을 켤까요?';

  @override
  String get home_prompt_desc =>
      'Buddy는 은행 및 결제 알림을 안전하게 읽어 거래를 자동으로 기록하므로 직접 입력할 필요가 없습니다.';

  @override
  String get home_prompt_f1_title => '빠르고 편리한 자동 입력';

  @override
  String get home_prompt_f1_desc =>
      'GPay, PhonePe, Paytm 및 SMS 등의 알림에서 지출을 자동 기록합니다';

  @override
  String get home_prompt_f2_title => '100% 비공개 및 기기 내 처리';

  @override
  String get home_prompt_f2_desc =>
      '알림은 기기 내에서 로컬로 읽히며, 문자 데이터가 기기 외부로 유출되지 않습니다';

  @override
  String get home_prompt_f3_title => '언제든 자유로운 관리';

  @override
  String get home_prompt_f3_desc => '설정에서 언제든지 일시 중지하거나 끌 수 있습니다';

  @override
  String get home_prompt_enable_snackbar =>
      '자동 추적을 시작하려면 알림 접근 권한 설정에서 \"Buddy\"를 허용해 주세요!';

  @override
  String get home_prompt_btn_turn_on => '자동 추적 켜기';

  @override
  String get home_prompt_btn_maybe_later => '나중에 하기';

  @override
  String get txn_edit_title => '거래 수정';

  @override
  String get txn_new_title => '새 거래';

  @override
  String get txn_record_expense_subtitle => '지출한 내역을 기록하세요';

  @override
  String get txn_record_income_subtitle => '받은 수입을 기록하세요';

  @override
  String get txn_amount_label => '금액';

  @override
  String get txn_category_label => '카테고리';

  @override
  String get txn_note_optional_label => '메모 (선택사항)';

  @override
  String get txn_date_label => '날짜';

  @override
  String get txn_note_hint => '예: 친구와 점심, 장보기...';

  @override
  String txn_view_all_categories(int count) {
    return '전체 보기 ($count)';
  }

  @override
  String txn_more_count(int count) {
    return '더보기 ($count)';
  }

  @override
  String get txn_category_selected => '선택됨';

  @override
  String get txn_more_categories => '카테고리 더보기';

  @override
  String txn_more_options_count(int count) {
    return '+$count개 옵션 더보기';
  }

  @override
  String get txn_view_all_category_options => '모든 카테고리 옵션 보기';

  @override
  String get txn_expense_categories_title => '지출 카테고리';

  @override
  String get txn_income_categories_title => '수입 카테고리';

  @override
  String txn_categories_available(int count) {
    return '$count개 카테고리 이용 가능';
  }

  @override
  String get txn_search_categories_hint => '카테고리 검색...';

  @override
  String get txn_no_categories_found => '카테고리를 찾을 수 없습니다';

  @override
  String get txn_delete_category_title => '카테고리를 삭제하시겠습니까?';

  @override
  String txn_delete_category_confirm(String name) {
    return '\"$name\" 카테고리를 삭제하시겠습니까?\n\n이 카테고리로 기록된 기존 거래는 유지되지만, 목록에서는 카테고리가 제거됩니다.';
  }

  @override
  String txn_category_deleted(String name) {
    return '\"$name\" 카테고리가 삭제되었습니다';
  }

  @override
  String txn_delete_category_error(String error) {
    return '카테고리 삭제 실패: $error';
  }

  @override
  String get txn_update_expense => '지출 수정';

  @override
  String get txn_update_income => '수입 수정';

  @override
  String get txn_save_expense => '지출 저장';

  @override
  String get txn_save_income => '수입 저장';

  @override
  String get txn_error_enter_amount => '금액을 입력해 주세요';

  @override
  String get txn_error_valid_amount => '올바른 금액을 입력해 주세요';

  @override
  String get txn_error_select_category => '카테고리를 선택해 주세요';

  @override
  String get txn_updated_online => '거래가 수정되었습니다!';

  @override
  String get txn_updated_offline => '거래가 로컬에 수정되었습니다! (온라인 상태 시 동기화)';

  @override
  String get txn_saved_online => '거래가 저장되었습니다!';

  @override
  String get txn_saved_offline => '거래가 로컬에 저장되었습니다! (온라인 상태 시 동기화)';

  @override
  String get txn_save_failed => '저장에 실패했습니다. 다시 시도해 주세요.';

  @override
  String get cat_create_title => '카테고리 만들기';

  @override
  String get cat_add_custom_expense => '사용자 정의 지출 카테고리 추가';

  @override
  String get cat_add_custom_income => '사용자 정의 수입 카테고리 추가';

  @override
  String get cat_preview_default => '카테고리 미리보기';

  @override
  String get cat_expense_custom_subtitle => '지출 • 사용자 정의 카테고리';

  @override
  String get cat_income_custom_subtitle => '수입 • 사용자 정의 카테고리';

  @override
  String get cat_preview_badge => '미리보기';

  @override
  String get cat_name_label => '카테고리 이름';

  @override
  String get cat_name_hint => '예: 스타벅스, 도서, 헬스장';

  @override
  String get cat_color_label => '카테고리 색상';

  @override
  String get cat_choose_icon_label => '아이콘 선택';

  @override
  String get cat_save_button => '카테고리 저장';

  @override
  String cat_added_success(String name) {
    return '카테고리 \"$name\" 추가됨';
  }

  @override
  String get detail_appbar_title => '거래 상세정보';

  @override
  String get detail_subtitle_income => '수입 • Buddy에 기록됨';

  @override
  String get detail_subtitle_expense => '지출 • Buddy에 기록됨';

  @override
  String get detail_badge_auto => '자동';

  @override
  String get detail_total_income_received => '총 수입 수령액';

  @override
  String get detail_total_amount_spent => '총 지출 금액';

  @override
  String get detail_recorded_in_buddy => 'Buddy에 기록됨';

  @override
  String get detail_meta_time_label => '시간';

  @override
  String get detail_meta_time_subvalue => '기록 시간';

  @override
  String get detail_meta_category_subvalue => '분류';

  @override
  String get detail_meta_id_label => '거래 ID';

  @override
  String get detail_meta_id_subvalue => '시스템 참조번호';

  @override
  String get detail_entry_source_header => '입력 출처';

  @override
  String get detail_source_manual_name => '직접 입력';

  @override
  String get detail_source_manual_sub => 'Buddy에서 직접 생성됨';

  @override
  String get detail_source_manual_badge => '수동';

  @override
  String get detail_source_bank_sms => '은행 SMS';

  @override
  String get detail_source_smart_auto => '스마트 자동 감지';

  @override
  String get detail_source_auto_payment => '자동 감지된 결제';

  @override
  String get detail_source_auto_bank_alert => '자동 감지된 은행 알림';

  @override
  String get detail_source_smart_sms => '스마트 SMS 감지';

  @override
  String get detail_source_auto_sms => 'SMS를 통해 자동 감지됨';

  @override
  String get detail_source_auto_generic => '자동 감지됨';

  @override
  String get detail_source_auto_app => '자동 감지된 앱';

  @override
  String get detail_source_auto_card => '자동 감지된 카드/결제';

  @override
  String get detail_notes_and_remarks => '메모 및 비고';

  @override
  String get detail_open_receipt => '영수증 열기';

  @override
  String get detail_sheet_title => '영수증 및 내보내기';

  @override
  String get detail_sheet_subtitle => '디지털 PDF 명세서 준비 완료';

  @override
  String get detail_action_open_title => '문서 열기';

  @override
  String get detail_action_open_sub => '기기에서 고해상도 영수증 보기';

  @override
  String get detail_action_share_title => 'PDF 영수증 공유';

  @override
  String get detail_action_share_sub =>
      'WhatsApp, 메일, Telegram 또는 AirDrop으로 전송';

  @override
  String get detail_action_print_title => '영수증 인쇄';

  @override
  String get detail_action_print_sub => '연결된 무선 프린터로 전송';

  @override
  String get detail_delete_title => '거래를 삭제하시겠습니까?';

  @override
  String get detail_delete_confirm => '이 거래를 삭제하시겠습니까? 이 작업은 실행 취소할 수 없습니다.';

  @override
  String detail_pdf_error(String error) {
    return 'PDF 생성 오류: $error';
  }

  @override
  String get filtered_title_all => '모든 거래';

  @override
  String get filtered_title_income => '수입 거래';

  @override
  String get filtered_title_expense => '지출 거래';

  @override
  String get filtered_toggle_today => '오늘';

  @override
  String get filtered_toggle_this_month => '이번 달';

  @override
  String get filtered_total_label => '합계';

  @override
  String get filtered_empty_all => '거래 내역 없음';

  @override
  String get filtered_empty_income => '수입 내역 없음';

  @override
  String get filtered_empty_expense => '지출 내역 없음';

  @override
  String filtered_empty_for_date(String date) {
    return '$date 내역';
  }

  @override
  String get stats_appbar_title => '통계';

  @override
  String get stats_pdf_no_txns => '이 기간의 거래 내역을 찾을 수 없습니다';

  @override
  String get stats_report_daily => '일간 보고서';

  @override
  String get stats_report_weekly => '주간 보고서';

  @override
  String get stats_report_monthly => '월간 보고서';

  @override
  String get stats_report_yearly => '연간 보고서';

  @override
  String get stats_report_ready => '보고서 준비 완료';

  @override
  String get stats_pdf_open => 'PDF 열기';

  @override
  String get stats_pdf_share => 'PDF 공유';

  @override
  String get stats_pdf_print => 'PDF 인쇄';

  @override
  String get stats_picker_select_day => '일 선택';

  @override
  String get stats_picker_select_week => '주 선택';

  @override
  String get stats_picker_select_month => '월 선택';

  @override
  String get stats_picker_select_year => '연도 선택';

  @override
  String get stats_this_week => '이번 주';

  @override
  String get stats_last_week => '지난 주';

  @override
  String get stats_period_day => '일';

  @override
  String get stats_period_week => '주';

  @override
  String get stats_period_month => '월';

  @override
  String get stats_period_year => '년';

  @override
  String get stats_mode_chart => '차트';

  @override
  String get stats_mode_calendar => '캘린더';

  @override
  String get stats_total_spent => '총 지출';

  @override
  String get stats_total_earned => '총 수입';

  @override
  String stats_pct_of_total(String pct) {
    return '전체의 $pct%';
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
      other: '카테고리 $countString개',
      one: '카테고리 1개',
    );
    return '$_temp0';
  }

  @override
  String get stats_compare_yesterday => '어제';

  @override
  String get stats_compare_last_week => '지난 주';

  @override
  String get stats_compare_last_month => '지난 달';

  @override
  String get stats_compare_last_year => '지난 해';

  @override
  String stats_reset_filter(String name) {
    return '초기화: $name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '$period 대비 $pct%';
  }

  @override
  String get stats_tap_slice_to_filter => '조각을 탭하여 필터링';

  @override
  String get stats_no_txns_today => '오늘 기록된 거래가 없습니다';

  @override
  String stats_nothing_recorded(String range) {
    return '$range 기간에 기록된 내역이 없습니다';
  }

  @override
  String get stats_category_breakdown => '카테고리별 분석';

  @override
  String get stats_reset => '초기화';

  @override
  String get stats_peak_none => '없음';

  @override
  String get stats_avg_txn => '건당 평균';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '오늘 거래 $countString건',
      one: '오늘 거래 1건',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => '월 평균';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '활동 $countString개월',
      one: '활동 1개월',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => '일 평균';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '활동 $countString일',
      one: '활동 1일',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => '최고 지출';

  @override
  String get stats_peak_income => '최고 수입';

  @override
  String stats_peak_label(String label) {
    return '최고 · $label';
  }

  @override
  String get stats_no_activity => '활동 없음';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '거래 $countString건',
      one: '거래 1건',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => '지출 내역이 없습니다';

  @override
  String get stats_empty_title_income => '수입 내역이 없습니다';

  @override
  String get stats_empty_sub => '위의 화살표를 사용하여 다른 기간을 확인하세요.';

  @override
  String get stats_no_txns_found => '거래 내역을 찾을 수 없습니다.';

  @override
  String get debt_snack_separate_on => '분리 모드 켬: 부채가 메인 지갑 잔액에 영향을 주지 않습니다';

  @override
  String get debt_snack_separate_off => '통합 모드: 부채가 메인 지갑 잔액에 합산됩니다';

  @override
  String get debt_title => '빌림 & 빌려줌';

  @override
  String get debt_subtitle => '지인 간 빌린 돈, 빌려준 돈 및 상환 내역 관리';

  @override
  String get debt_separate_toggle => '분리';

  @override
  String get debt_hero_net_balance => '순 잔액';

  @override
  String get debt_hero_to_receive_lent => '받을 금액 (빌려줌)';

  @override
  String get debt_hero_to_pay_borrowed => '보낼 금액 (빌림)';

  @override
  String get debt_hero_all_settled => '모두 정산됨';

  @override
  String get debt_hero_you_are_owed_net => '순 받을 금액';

  @override
  String get debt_hero_you_owe_net => '순 보낼 금액';

  @override
  String get debt_hero_no_pending_dues => '미정산 내역 없음';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '받을 금액 $countString건 대기 중',
      one: '받을 금액 1건 대기 중',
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
      other: '보낼 금액 $countString건 대기 중',
      one: '보낼 금액 1건 대기 중',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => '받을 금액';

  @override
  String get debt_tab_to_pay => '보낼 금액';

  @override
  String get debt_sync_dialog_title => '부채 내역을 별도로 관리할까요?';

  @override
  String get debt_sync_dialog_subtitle =>
      '개인 간 빌리고 빌려준 돈을 메인 지갑 잔액에 반영할지 선택하세요.';

  @override
  String get debt_sync_keep_separate => '별도 관리';

  @override
  String get debt_sync_on_desc => '켬: 부채 내역이 이 탭에서만 유지됩니다';

  @override
  String get debt_sync_off_desc => '끔 (기본값): 부채가 지갑 잔액에 합산됩니다';

  @override
  String get debt_sync_bullet1_title => '끔 상태일 때 (기본값 — 통합)';

  @override
  String get debt_sync_bullet1_desc =>
      '받을 돈은 총 잔액에 더해지고, 줄 돈은 차감됩니다. 두 내역 모두 홈 및 통계에 반영됩니다.';

  @override
  String get debt_sync_bullet2_title => '켬 상태일 때 (분리)';

  @override
  String get debt_sync_bullet2_desc =>
      '빌림 & 빌려줌 내역이 이 탭에서만 유지됩니다. 메인 지갑 잔액 및 통계에서는 완전히 제외됩니다.';

  @override
  String get debt_sync_bullet3_title => '계정에 저장됨';

  @override
  String get debt_sync_bullet3_desc => '선택한 설정은 앱을 재시작하거나 다시 설치해도 자동으로 유지됩니다.';

  @override
  String get debt_sync_got_it => '확인했습니다';

  @override
  String get debt_status_all => '전체';

  @override
  String get debt_status_pending => '대기 중';

  @override
  String get debt_status_settled => '정산 완료';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return '기한 내 상환됨 ($date)';
  }

  @override
  String get debt_status_paid_on_time => '기한 내 상환됨';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return '$days일 늦게 상환됨 ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return '$days일 늦게 상환됨';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return '$date에 정산 완료';
  }

  @override
  String get debt_status_settled_alone => '정산 완료';

  @override
  String get debt_status_due_today => '오늘 만기!';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 연체됨',
      one: '1일 연체됨',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => '내일 만기';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 후 만기',
      one: '1일 후 만기',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => '친구 (빌려줌)';

  @override
  String get debt_fallback_friend_borrowed => '친구 (빌림)';

  @override
  String debt_given_on_date(String date) {
    return '$date에 빌려줌';
  }

  @override
  String debt_taken_on_date(String date) {
    return '$date에 빌림';
  }

  @override
  String get debt_repayment_progress => '상환 진행 상황';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '$percent% • 총 $total 중 $paid 상환 완료';
  }

  @override
  String debt_repay_date(String date) {
    return '상환일: $date';
  }

  @override
  String get debt_action_remind => '알림 보내기';

  @override
  String get debt_action_settle => '정산하기';

  @override
  String get debt_action_repay => '상환하기';

  @override
  String get debt_action_reopen => '다시 열기';

  @override
  String get debt_empty_filtered_title => '일치하는 내역이 없습니다';

  @override
  String get debt_empty_title => '아직 빌림 또는 빌려줌 내역이 없습니다';

  @override
  String get debt_empty_filtered_subtitle => '위에서 다른 필터를 선택해 보세요';

  @override
  String get debt_empty_subtitle =>
      '친구에게 돈을 빌려주거나 갚아야 할 돈을 기록하세요.\n지출 및 수입 자동 추적 기능이 내장되어 있습니다!';

  @override
  String get debt_empty_show_all => '모든 내역 보기';

  @override
  String get debt_empty_add_first => '첫 내역 추가하기';

  @override
  String get debt_tab_lent => '빌려줌';

  @override
  String get debt_tab_borrowed => '빌림';

  @override
  String get debt_sheet_edit_title => '부채 내역 수정';

  @override
  String get debt_sheet_new_lent_title => '새 빌려줌 기록';

  @override
  String get debt_sheet_new_borrow_title => '새 빌림 기록';

  @override
  String get debt_sheet_lent_sub => '나중에 돌려받을 돈을 기록하세요';

  @override
  String get debt_sheet_borrow_sub => '나중에 갚을 돈을 기록하세요';

  @override
  String get debt_contact_select_title => '이전 연락처 선택';

  @override
  String get debt_contact_search_hint => '연락처 이름 검색...';

  @override
  String get debt_contact_empty => '연락처를 찾을 수 없습니다';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '정산 내역 $count건',
      one: '정산 내역 1건',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => '상환 예정일';

  @override
  String get debt_date_lent => '빌려준 날짜';

  @override
  String get debt_date_borrowed => '빌린 날짜';

  @override
  String get debt_error_enter_valid_amount => '올바른 금액을 입력해 주세요';

  @override
  String get debt_error_enter_contact => '연락처 이름을 입력해 주세요';

  @override
  String get debt_snack_updated_offline => '내역이 로컬에 수정되었습니다! (온라인 상태 시 동기화)';

  @override
  String get debt_snack_saved_offline => '내역이 로컬에 저장되었습니다! (온라인 상태 시 동기화)';

  @override
  String get debt_snack_updated => '내역이 수정되었습니다!';

  @override
  String get debt_snack_lent_saved => '빌려줌 내역이 저장되었습니다!';

  @override
  String get debt_snack_borrow_saved => '빌림 내역이 저장되었습니다!';

  @override
  String debt_snack_save_failed(String error) {
    return '저장 실패: $error';
  }

  @override
  String get debt_error_enter_amount => '금액을 입력하세요';

  @override
  String get debt_error_enter_valid_number => '유효한 숫자를 입력하세요';

  @override
  String get debt_amount_label => '금액';

  @override
  String get debt_contact_hint_lent => '친구 또는 연락처 이름';

  @override
  String get debt_contact_hint_borrow => '빌려준 사람 또는 연락처 이름';

  @override
  String get debt_error_contact_required => '연락처 이름은 필수입니다';

  @override
  String get debt_contact_recent_label => '최근:';

  @override
  String get debt_contact_suggestions_label => '추천:';

  @override
  String debt_contact_more_count(int count) {
    return '+$count개 더보기';
  }

  @override
  String get debt_timeline_title => '상환 일정';

  @override
  String get debt_timeline_overdue => '기한 지남';

  @override
  String debt_timeline_days_remaining(int days) {
    return '$days일 남음';
  }

  @override
  String debt_timeline_in_days(int days) {
    return '$days일 후';
  }

  @override
  String get debt_quick_3_days => '+3일';

  @override
  String get debt_quick_1_week => '+1주';

  @override
  String get debt_quick_2_weeks => '+2주';

  @override
  String get debt_quick_1_month => '+1개월';

  @override
  String get debt_urgency_flexible => '여유있게';

  @override
  String get debt_urgency_normal => '보통';

  @override
  String get debt_urgency_strict => '엄격하게';

  @override
  String get debt_note_hint => '메모 또는 사유 (선택사항)';

  @override
  String get debt_remind_switch_label => '상환 예정일에 알림 받기';

  @override
  String get debt_btn_update => '내역 수정';

  @override
  String get debt_btn_save_lent => '빌려줌 내역 저장';

  @override
  String get debt_btn_save_borrow => '빌림 내역 저장';

  @override
  String debt_reminder_subject(String amount) {
    return '상환 안내 리마인더 ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return '안녕하세요 $name 님,\n\n잘 지내고 계시죠? 지난 $date에 이야기 나누었던 $amount 정산 건으로 연락드립니다.\n예정된 상환일은 $dueDate입니다.\n\n편하실 때 확인 부탁드립니다. 감사합니다!';
  }

  @override
  String debt_snack_share_failed(String error) {
    return '공유 화면 열기 실패: $error';
  }

  @override
  String get debt_settle_title_lent => '빌려준 금액 정산';

  @override
  String get debt_settle_title_borrow => '상환 기록';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • 남은 금액: $remaining';
  }

  @override
  String get debt_settle_prompt_lent => '상대방이 얼마를 상환했나요?';

  @override
  String get debt_settle_prompt_borrow => '얼마를 상환하시겠습니까?';

  @override
  String get debt_settle_full_chip => '전액';

  @override
  String get debt_settle_note_hint => '메모 (선택사항, 예: 계좌이체, 현금, 1차 상환)';

  @override
  String get debt_settle_label_settling => '정산 금액';

  @override
  String get debt_settle_label_fully_settled => '✅ 전액 정산 완료';

  @override
  String get debt_settle_label_remaining => '남은 금액';

  @override
  String get debt_settle_value_done => '완료!';

  @override
  String get debt_settle_record_as_income => '지출 장부에 수입으로 기록';

  @override
  String get debt_settle_record_as_expense => '지출 장부에 지출로 기록';

  @override
  String get debt_snack_fully_settled => '전액 정산되었습니다!';

  @override
  String debt_snack_partial_payment(String amount) {
    return '$amount 일부 상환이 기록되었습니다.';
  }

  @override
  String get debt_btn_confirm_full_settlement => '전액 정산 확정';

  @override
  String get debt_btn_confirm_full_repayment => '전액 상환 확정';

  @override
  String get debt_btn_record_partial_settlement => '일부 정산 기록';

  @override
  String get debt_btn_record_partial_repayment => '일부 상환 기록';

  @override
  String get debt_snack_reopened => '대기 상태로 다시 열렸습니다';

  @override
  String get debt_detail_title => '부채 내역 상세';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • 빌려준 돈';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • 빌린 돈';
  }

  @override
  String get debt_detail_direction_lent => '빌려준 돈 (받을 금액)';

  @override
  String get debt_detail_direction_borrowed => '빌린 돈 (보낼 금액)';

  @override
  String get debt_detail_amount_fully_settled => '전액 정산 완료';

  @override
  String get debt_detail_amount_remaining => '남은 잔액';

  @override
  String get debt_detail_amount_to_receive => '받을 금액';

  @override
  String get debt_detail_amount_to_repay => '상환할 금액';

  @override
  String debt_detail_of_original(String amount) {
    return '/ 총 $amount';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return '상환액: $amount ($percent%)';
  }

  @override
  String get debt_detail_100_repaid => '100% 상환 완료';

  @override
  String debt_detail_left_amount(String amount) {
    return '남은 금액: $amount';
  }

  @override
  String get debt_detail_meta_initiated => '시작 날짜';

  @override
  String debt_detail_repaid_on(String date) {
    return '상환 완료: $date';
  }

  @override
  String get debt_detail_settled => '정산 완료';

  @override
  String get debt_detail_due_today => '오늘 만기';

  @override
  String debt_detail_days_overdue(num days) {
    return '$days일 연체됨';
  }

  @override
  String debt_detail_in_days(num days) {
    return '$days일 후';
  }

  @override
  String get debt_detail_notif_active => '만기일 푸시 알림 리마인더가 켜져 있습니다';

  @override
  String get debt_detail_note_label => '메모';

  @override
  String debt_detail_history_title(int count) {
    return '정산 내역 ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return '총계: +$amount';
  }

  @override
  String get debt_settlement_note_full => '전액 정산';

  @override
  String get debt_settlement_note_partial => '일부 상환';

  @override
  String get debt_btn_record_settlement => '정산 기록';

  @override
  String get debt_btn_record_repayment => '상환 기록';

  @override
  String get debt_btn_send_whatsapp => 'WhatsApp 리마인더 보내기';

  @override
  String get debt_btn_reopen => '미정산 상태로 다시 열기';

  @override
  String get debt_status_due_today_caps => '오늘 만기';

  @override
  String debt_status_overdue_days_abs(num days) {
    return '$days일 연체됨';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return '대기 중 • $days일 후 만기';
  }

  @override
  String get debt_delete_dialog_title => '내역을 삭제하시겠습니까?';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return '$name 님의 부채 기록($amount)을 삭제하시겠습니까?';
  }

  @override
  String get debt_delete_linked_txn => '연결된 지출/수입 거래도 함께 삭제';

  @override
  String get debt_snack_deleted => '기록이 삭제되었습니다';

  @override
  String get offline_banner_offline => '오프라인 상태입니다 • 로컬에서 작동 중';

  @override
  String get offline_banner_online => '온라인 상태로 복귀됨 • 변경사항 동기화 중';

  @override
  String get offline_banner_check => '확인';

  @override
  String get currency_picker_title_existing => '국가 및 통화 선택';

  @override
  String get currency_picker_title_normal => '국가 및 통화';

  @override
  String get currency_picker_note_existing =>
      '이제 Buddy는 195개 이상의 모든 국가를 지원합니다! 통화 기호 및 자동 추적이 현지 통화와 일치하도록 거주 국가를 선택하세요. 기존 거래 금액은 변경되지 않습니다.';

  @override
  String get currency_picker_note_normal =>
      '통화를 변경하면 표시 기호와 자동 추적 규칙만 업데이트됩니다. 기존 거래 금액은 환전되지 않습니다.';

  @override
  String get currency_picker_search_hint => '국가 또는 통화 검색...';

  @override
  String get currency_picker_select_country => '국가 선택';

  @override
  String currency_picker_save(String flag, String code) {
    return '저장 — $flag $code';
  }

  @override
  String get guest_modal_saved_google => 'Google 계정으로 저장되었습니다! 데이터가 유지됩니다.';

  @override
  String get guest_modal_merged_success =>
      '성공적으로 통합되었습니다! 모든 게스트 데이터가 저장되었습니다.';

  @override
  String get guest_modal_linked_google => 'Google 계정과 연동되었습니다! 데이터가 유지됩니다.';

  @override
  String get guest_modal_merged_guest_added =>
      '성공적으로 통합되었습니다! 게스트 데이터가 계정에 추가되었습니다.';

  @override
  String get guest_modal_created_success =>
      '계정이 생성되었습니다! 모든 데이터가 안전하게 저장되었습니다.';

  @override
  String get guest_modal_signed_in_merged => '로그인 완료! 게스트 거래 내역이 계정으로 통합되었습니다.';

  @override
  String get guest_modal_existing_title => '기존 계정 발견';

  @override
  String guest_modal_existing_msg(String email) {
    return '$email 계정이 이미 존재합니다. 모든 게스트 거래 내역을 이 계정으로 통합하시겠습니까?';
  }

  @override
  String get guest_modal_btn_merge => '데이터 통합';

  @override
  String get guest_modal_account_exists_title => '계정이 이미 존재함';

  @override
  String guest_modal_account_exists_msg(String email) {
    return '$email 계정이 이미 등록되어 있습니다. 로그인으로 전환하여 게스트 데이터를 통합하시겠습니까?';
  }

  @override
  String get guest_modal_btn_signin_merge => '로그인 및 데이터 통합';

  @override
  String get guest_modal_header_save => '계정 저장';

  @override
  String get guest_modal_sub_preserve => '모든 거래 내역을 영구적으로 보관하세요';

  @override
  String get guest_modal_sub_merge => '게스트 데이터를 기존 계정에 통합하세요';

  @override
  String get guest_modal_google_save => 'Google로 계정 저장';

  @override
  String get guest_modal_google_signin => 'Google로 로그인 및 데이터 통합';

  @override
  String get guest_modal_divider_save => '또는 이메일로 저장';

  @override
  String get guest_modal_divider_signin => '또는 이메일로 로그인';

  @override
  String get guest_modal_btn_save_account => '계정 저장';

  @override
  String get guest_modal_btn_signin_merge_data => '로그인 및 데이터 통합';

  @override
  String get guest_modal_loading_saving => '계정 저장 중...';

  @override
  String get guest_modal_loading_merging => '데이터 통합 중...';

  @override
  String get guest_modal_hint_password_create => '비밀번호 생성 (최소 6자)';

  @override
  String get guest_modal_hint_password_enter => '계정 비밀번호 입력';

  @override
  String get profile_action_loading => '잠시만 기다려 주세요...';

  @override
  String get profile_action_loading_moment => '잠시만 기다려 주세요...';

  @override
  String get profile_member_recent => '최근';

  @override
  String get profile_section_appearance => '화면 표시';

  @override
  String get profile_section_help => '도움말 및 지원';

  @override
  String get profile_rate_playstore => 'Play 스토어에서 평가하기';

  @override
  String get profile_rate_playstore_sub => 'Buddy가 마음에 드셨다면 리뷰를 남겨주세요';

  @override
  String get profile_report_bug => '버그 신고';

  @override
  String get profile_request_feature => '기능 제안';

  @override
  String get profile_buy_chai => '개발자에게 차 한 잔 선물하기';

  @override
  String get profile_privacy_policy => '개인정보 처리방침';

  @override
  String get profile_terms => '서비스 이용약관';

  @override
  String get profile_section_account => '계정';

  @override
  String get profile_signin_save => '로그인 / 계정 저장';

  @override
  String get profile_signin_save_sub => '모든 게스트 데이터를 영구적으로 보관하세요';

  @override
  String get profile_logout => '로그아웃';

  @override
  String get profile_delete_account => '계정 삭제';

  @override
  String get profile_delete_account_sub => '계정의 데이터를 영구적으로 삭제합니다';

  @override
  String get profile_guest_banner_title => '게스트 데이터 저장';

  @override
  String get profile_guest_banner_sub => '로그인하거나 계정을 만들어 데이터를 영구적으로 동기화하세요.';

  @override
  String get profile_guest_user => '게스트 사용자';

  @override
  String get profile_add_name => '이름 추가';

  @override
  String get profile_guest_signin_badge => '로그인';

  @override
  String get profile_guest_tap_save => '탭하여 로그인하고 거래 내역을 저장하세요';

  @override
  String profile_member_since(String date) {
    return '가입일: $date';
  }

  @override
  String get profile_balance_this_month => '이번 달 잔액';

  @override
  String get profile_income_chip => '수입';

  @override
  String get profile_expenses_chip => '지출';

  @override
  String get profile_stat_top_category => '최다 지출 카테고리';

  @override
  String get profile_stat_saved => '절약 금액';

  @override
  String get profile_stat_transactions => '거래 건수';

  @override
  String get profile_theme_system => '시스템 기본값';

  @override
  String get profile_theme_light => '라이트 모드';

  @override
  String get profile_theme_dark => '다크 모드';

  @override
  String get profile_name_updated => '이름이 업데이트되었습니다';

  @override
  String get profile_edit_name_title => '이름 수정';

  @override
  String get profile_edit_name_sub => '프로필 및 보고서에 표시할 이름을 입력하세요.';

  @override
  String get profile_edit_name_hint => '이름';

  @override
  String get profile_btn_cancel => '취소';

  @override
  String get profile_btn_save => '저장';

  @override
  String get profile_logout_guest_title => '게스트 모드에서 로그아웃하시겠습니까?';

  @override
  String get profile_logout_guest_msg =>
      '모든 거래, 카테고리 및 부채 내역이 영구적으로 삭제됩니다.\n\n데이터를 안전하게 보관하려면 먼저 계정을 저장하세요!';

  @override
  String get profile_logout_guest_btn_delete => '로그아웃 및 삭제';

  @override
  String get profile_logout_guest_btn_save => '먼저 계정 저장';

  @override
  String get profile_logout_title => '로그아웃하시겠습니까?';

  @override
  String get profile_logout_msg => '데이터에 접근하려면 다시 로그인해야 합니다.';

  @override
  String get profile_action_clearing_guest => '게스트 데이터 삭제 중...';

  @override
  String get profile_action_logging_out => '로그아웃 중...';

  @override
  String get profile_delete_title => '계정을 삭제하시겠습니까?';

  @override
  String get profile_delete_msg =>
      '계정과 모든 데이터가 영구적으로 삭제됩니다. 이 작업은 실행 취소할 수 없습니다.';

  @override
  String get profile_delete_btn_confirm => '삭제';

  @override
  String get profile_delete_cannot_undo => '이 작업은 실행 취소할 수 없습니다.';

  @override
  String get profile_action_deleting_account => '계정 삭제 중...';

  @override
  String get profile_delete_success => '계정이 성공적으로 삭제되었습니다';

  @override
  String get profile_verify_title => '본인 인증 필요';

  @override
  String get profile_verify_msg =>
      '계정을 삭제하려면 Google 본인 인증이 필요합니다. 지금 Google로 인증하시겠습니까?';

  @override
  String get profile_verify_btn_confirm => '인증 및 삭제';

  @override
  String get profile_verify_cancelled => '계정 삭제가 취소되었습니다.';

  @override
  String get profile_action_verifying_google => '신원 확인 중...';

  @override
  String get profile_verify_google_cancelled =>
      'Google 인증이 취소되었습니다. 계정이 삭제되지 않았습니다.';

  @override
  String get profile_action_verifying_pwd => '비밀번호 확인 중...';

  @override
  String get profile_verify_pwd_incorrect => '비밀번호가 올바르지 않습니다. 계정이 삭제되지 않았습니다.';

  @override
  String get profile_final_confirm_title => '최종 확인';

  @override
  String get profile_final_confirm_prefix => '계정과 모든 데이터를 영구적으로 삭제하려면 아래에 ';

  @override
  String get profile_final_confirm_keyword => 'DELETE';

  @override
  String get profile_final_confirm_suffix => ' 를 입력하세요.';

  @override
  String get profile_final_confirm_btn => '모든 데이터 영구 삭제';

  @override
  String get profile_pwd_confirm_title => '비밀번호 확인';

  @override
  String get profile_pwd_confirm_msg => '영구 삭제를 승인하려면 계정 비밀번호를 입력해 주세요.';

  @override
  String get profile_pwd_confirm_hint => '비밀번호';

  @override
  String get profile_pwd_confirm_btn => '계정 삭제';

  @override
  String profile_snack_error(String error) {
    return '오류: $error';
  }

  @override
  String get feedback_err_play_store => 'Google Play 스토어를 열 수 없습니다';

  @override
  String feedback_info_email_copied(String email) {
    return '메일 앱을 찾을 수 없습니다. 개발자 이메일($email)이 클립보드에 복사되었습니다!';
  }

  @override
  String support_snack_copied(String url) {
    return '후원 링크가 클립보드에 복사되었습니다: $url';
  }

  @override
  String get support_prompt_title => 'Buddy가 마음에 드시나요? ☕';

  @override
  String get support_prompt_msg =>
      'Buddy와 함께 지출을 관리한 지 한 달이 넘었습니다! 💛\n\nBuddy는 광고가 없으며 완전히 무료입니다. 앱이 재정 관리에 도움이 되었다면, 앱 개발을 지속할 수 있도록 개발자에게 차 한 잔을 선물해 주세요!';

  @override
  String get support_prompt_btn_chai => '개발자에게 차 선물하기 ☕';

  @override
  String get support_prompt_btn_rate => '앱 평가 / 피드백 보내기';

  @override
  String get support_prompt_btn_later => '나중에';

  @override
  String legal_err_cannot_open(String label) {
    return '$label을(를) 열 수 없습니다';
  }

  @override
  String legal_err_opening(String label, String error) {
    return '$label 열기 오류: $error';
  }

  @override
  String get nav_home => '홈';

  @override
  String get nav_stats => '통계';

  @override
  String get nav_debts => '부채';

  @override
  String get nav_profile => '프로필';

  @override
  String csv_import_err_prefix(String error) {
    return '가져오기 오류: $error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return '가져오기 실패: $message';
  }

  @override
  String get csv_import_btn_keep_saved => '저장된 상태 유지';

  @override
  String get csv_import_btn_undo_now => '지금 취소하기';

  @override
  String csv_import_undo_failed(String error) {
    return '취소 실패: $error';
  }

  @override
  String get csv_import_no_categories_type => '이 유형에 대한 카테고리를 찾을 수 없습니다';

  @override
  String get settings_btn_enable => '사용 설정';

  @override
  String get notif_action_yes => '✅ 예, 추가';

  @override
  String get notif_action_no => '❌ 아니요, 무시';

  @override
  String notif_duplicate_big_text(int count) {
    return '지난 24시간 동안 유사한 거래 $count건을 발견했습니다.\n\n이 거래를 추가하려면 \"예\"를, 무시하려면 \"아니요\"를 탭하세요.';
  }

  @override
  String get notif_duplicate_big_title => '⚠️ 중복 가능성 감지';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ 중복 거래인가요?';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) - 유사한 거래 $count건 발견';
  }

  @override
  String get notif_added_big_text => '거래가 지출 관리 장부에 자동으로 추가되었습니다.';

  @override
  String get notif_added_title => '✅ 거래 추가됨';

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
    return '📅 예정: $person 님에게 받을 금액 $amount';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 예정: $person 님에게 보낼 금액 $amount';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return '$person 님이 2일 후 $amount을(를) 상환할 예정입니다. 리마인더를 보내보세요!';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return '$person 님에게 보낼 $amount 상환일이 2일 남았습니다. 미리 준비하세요!';
  }

  @override
  String get notif_debt_advance_summary => '2일 후 만기';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 오늘 상환 예정: $person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 오늘 상환 예정: $person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return '$person 님이 오늘 $amount을(를) 상환할 예정입니다. 탭하여 세부정보를 확인하세요!';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return '오늘은 $person 님에게 $amount을(를) 상환하기로 예정된 날입니다.';
  }

  @override
  String get notif_debt_due_summary_lend => '빌려준 돈 상환일';

  @override
  String get notif_debt_due_summary_borrow => '빌린 돈 상환일';

  @override
  String csv_export_err_prefix(String error) {
    return '내보내기 오류: $error';
  }

  @override
  String get settings_snack_enable_buddy =>
      '알림 접근 권한 설정에서 \"Buddy\"를 허용한 후 다시 돌아오세요';

  @override
  String get pdf_receipt_income => '수입 영수증';

  @override
  String get pdf_receipt_expense => '지출 영수증';

  @override
  String pdf_receipt_number(String shortId) {
    return '영수증 #$shortId';
  }

  @override
  String get pdf_receipt_total_income => '총 수입 수령액';

  @override
  String get pdf_receipt_total_expense => '총 결제 금액';

  @override
  String get pdf_receipt_verified => '[확인] Buddy에 기록 및 인증됨';

  @override
  String get pdf_receipt_specs => '거래 상세 정보';

  @override
  String get pdf_col_category => '카테고리';

  @override
  String get pdf_col_type => '거래 유형';

  @override
  String get pdf_col_date => '기록 일자';

  @override
  String get pdf_col_time => '기록 시간';

  @override
  String get pdf_col_entry_method => '입력 방식';

  @override
  String get pdf_col_reference => '내부 참조번호';

  @override
  String get pdf_notes_remarks => '메모 및 비고';

  @override
  String get pdf_kpi_total_income => '총 수입';

  @override
  String get pdf_kpi_total_expense => '총 지출';

  @override
  String get pdf_kpi_net_balance => '순 잔액';

  @override
  String get pdf_kpi_savings_rate => '저축률';

  @override
  String pdf_itemized_log(int count) {
    return '상세 거래 내역 ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return '$page / $total 페이지';
  }

  @override
  String get lang_picker_footer_note => '일부 번역은 기계 번역의 도움을 받았습니다.';

  @override
  String get nav_home_short => '홈';

  @override
  String get nav_stats_short => '통계';

  @override
  String get nav_debts_short => '부채';

  @override
  String get nav_profile_short => '프로필';

  @override
  String get home_tab_balance_short => '잔액';

  @override
  String get home_tab_income_short => '수입';

  @override
  String get home_tab_expense_short => '지출';

  @override
  String get type_income_short => '수입';

  @override
  String get type_expense_short => '지출';

  @override
  String get debt_tab_to_receive_short => '받을 금액';

  @override
  String get debt_tab_to_pay_short => '보낼 금액';

  @override
  String get debt_tab_lent_short => '빌려줌';

  @override
  String get debt_tab_borrowed_short => '빌림';

  @override
  String get debt_status_all_short => '전체';

  @override
  String get debt_status_pending_short => '대기 중';

  @override
  String get debt_status_settled_short => '정산 완료';

  @override
  String get debt_urgency_flexible_short => '여유있게';

  @override
  String get debt_urgency_normal_short => '보통';

  @override
  String get debt_urgency_strict_short => '엄격하게';

  @override
  String get common_save_short => '저장';

  @override
  String get common_cancel_short => '취소';

  @override
  String get common_done_short => '완료';

  @override
  String get txn_save_expense_short => '지출 저장';

  @override
  String get txn_save_income_short => '수입 저장';

  @override
  String get cat_save_button_short => '카테고리 저장';

  @override
  String get debt_btn_save_lent_short => '빌려줌 내역 저장';

  @override
  String get debt_btn_save_borrow_short => '빌림 내역 저장';

  @override
  String get debt_btn_record_settlement_short => '정산 기록';

  @override
  String get guest_modal_google_save_short => 'Google로 계정 저장';

  @override
  String get guest_modal_btn_save_account_short => '계정 저장';

  @override
  String get filtered_toggle_today_short => '오늘';

  @override
  String get filtered_toggle_this_month_short => '이번 달';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return '$total행 읽음: $ready개 준비, $duplicates개 중복, $errors개 오류, $skipped개 건너뜀';
  }

  @override
  String get csv_import_reconciliation_tap_hint => '건너뛴 행과 사유를 보려면 탭하세요';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return '건너뛴 행 ($count)';
  }

  @override
  String get csv_import_skipped_blank => '빈 행';

  @override
  String get csv_import_skipped_summary => '요약 또는 합계 행';

  @override
  String get csv_import_skipped_header => '반복된 헤더 행';

  @override
  String get csv_import_skipped_preamble => '명세서 헤더 줄';

  @override
  String get csv_import_skipped_transfer => '이체 (기본 제외)';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 행에 카테고리가 없어 Other로 가져옵니다',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button => '거부된 행 저장';

  @override
  String get csv_import_save_rejected_button_short => '거부 행 저장';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return '$count개의 거부된 행을 다운로드에 $fileName(으)로 저장했습니다';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return '이 $count개 행을 지출로 처리';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return '$count개 지출로';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return '이 $count개 행을 수입으로 처리';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return '$count개 수입으로';
  }

  @override
  String get csv_import_no_transactions_found => '이 파일에서 거래를 찾을 수 없습니다.';

  @override
  String get csv_import_unclosed_quote_banner =>
      '닫히지 않은 따옴표가 감지되었습니다. 가져오기 전에 오류 목록을 확인하세요.';

  @override
  String get csv_import_intro_title => '거래 내역 가져오기';

  @override
  String get csv_import_intro_body =>
      '은행/앱 CSV 파일이나 Buddy 내보내기를 지원합니다. Excel 파일은 먼저 CSV로 저장해 주세요.';

  @override
  String get csv_import_choose_file_btn => '파일 선택';

  @override
  String get csv_import_download_sample_btn => '샘플 파일 다운로드';

  @override
  String csv_import_sample_saved(String fileName) {
    return '샘플 파일이 $fileName(으)로 저장되었습니다';
  }

  @override
  String get csv_import_reading_file => '파일 읽는 중…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count건의 거래 발견',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => '준비됨';

  @override
  String get csv_import_status_attention => '확인 필요';

  @override
  String get csv_import_status_attention_short => '확인';

  @override
  String get csv_import_status_skipped => '건너뜀';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return '감지됨: $delimiter, $dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => '쉼표 구분';

  @override
  String get csv_import_delimiter_word_semicolon => '세미콜론 구분';

  @override
  String get csv_import_delimiter_word_tab => '탭 구분';

  @override
  String get csv_import_delimiter_word_pipe => '파이프 구분';

  @override
  String get csv_import_date_word_dmy => '일/월/년';

  @override
  String get csv_import_date_word_mdy => '월/일/년';

  @override
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  ) {
    return '$sample이(가) $currentDate로 읽혔습니다. $alternateDate로 전환할까요?';
  }

  @override
  String get csv_import_switch_btn => '전환';

  @override
  String get csv_import_keep_btn => '유지';

  @override
  String get csv_import_encoding_tie_question => '바르게 보이는 텍스트 스타일을 선택하세요:';

  @override
  String get csv_import_match_title => '열 연결하기';

  @override
  String get csv_import_match_subtitle => '파일의 각 열에 어떤 값이 들어 있는지 선택해 주세요.';

  @override
  String get csv_import_match_continue => '요약으로 계속';

  @override
  String csv_import_sample_values_label(String examples) {
    return '샘플: $examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return '이 열은 $role';
  }

  @override
  String get csv_import_preview_top_title => '거래 미리보기';

  @override
  String get csv_import_see_all => '전체 보기';

  @override
  String get csv_import_filter_all => '전체';

  @override
  String get csv_import_zero_disabled_reason => '가져올 준비된 거래가 없습니다';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '새 카테고리 $count개가 생성됩니다',
      zero: '모든 카테고리 일치',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other => '미일치 모두 \'기타\'에 넣기';

  @override
  String get csv_import_put_all_other_short => '모두 기타로';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count건은 이미 Buddy에 있음 (건너뜀)',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => '거래 보기';

  @override
  String get csv_import_overflow_not_right => '잘못 읽혔나요?';

  @override
  String get csv_import_advanced_title => '고급 옵션';

  @override
  String get csv_import_fix_everything => '가능한 모든 항목 자동 수정';

  @override
  String get csv_import_fix_everything_short => '모두 수정';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: '$fixed건의 문제 수정됨',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 행의 유형을 알 수 없음',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc => '지출, 수입 또는 건너뛰기를 선택하세요.';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 수입 행에 음수 금액이 있음',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc => '음수 수입은 보통 지출이나 환불입니다.';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 행의 날짜가 없거나 잘못됨',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc =>
      '날짜를 직접 고르거나 이전 유효 날짜를 복사하거나 건너뛰세요.';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 행의 금액이 잘못되었거나 0임',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc =>
      '금액은 자동으로 추측할 수 없습니다. 눌러서 수정하거나 건너뛰세요.';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 행에 여분의 열이 있음',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc => '메모 안의 쉼표 때문일 수 있습니다.';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 행에 닫히지 않은 따옴표가 있음',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc =>
      '닫히지 않은 따옴표는 여러 줄을 한 줄로 합칩니다.';

  @override
  String get csv_import_action_expense => '지출';

  @override
  String get csv_import_action_income => '수입';

  @override
  String get csv_import_action_skip_these => '건너뛰기';

  @override
  String get csv_import_action_treat_expense => '지출로 처리';

  @override
  String get csv_import_action_pick_date => '모두 날짜 지정';

  @override
  String get csv_import_action_prev_date => '이전 유효 날짜 사용';

  @override
  String get csv_import_action_merge_note => '메모에 나머지 내용 합치기';

  @override
  String get csv_import_action_skip_damaged => '손상된 부분 건너뛰기';

  @override
  String get csv_import_action_cancel_file => '취소하고 파일 수정';

  @override
  String get csv_import_action_keep_skipped => '건너뛴 상태 유지';

  @override
  String get csv_import_action_as_expense => '지출로 가져오기';

  @override
  String get csv_import_action_as_income => '수입으로 가져오기';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '작은 조정 $count건',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '거래가 아닌 $count줄 제외됨',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => '행 편집';

  @override
  String get csv_import_edit_save_include => '저장 및 포함';

  @override
  String get csv_import_edit_amount_error => '0보다 큰 금액을 입력하세요';

  @override
  String get csv_import_sample_rows_hint => '수정하려면 행을 탭하세요';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '마지막 가져오기: $count건 ($date)',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '변경사항 $count건 동기화 대기 중',
      one: '변경사항 1건 동기화 대기 중',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count 동기화 중';
  }

  @override
  String get auth_pending_sync_title => '동기화되지 않은 변경사항';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '아직 동기화되지 않은 변경사항 $count건이 있습니다. 로그아웃하면 손실될 수 있습니다.',
      one: '아직 동기화되지 않은 변경사항 1건이 있습니다. 로그아웃하면 손실될 수 있습니다.',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => '대기';

  @override
  String get auth_pending_sync_sign_out_anyway => '그래도 로그아웃';

  @override
  String get auth_pending_sync_delete_anyway => '그래도 계속';

  @override
  String get draft_restored_hint => '임시 저장 복원됨';

  @override
  String get draft_discard_btn => '삭제';

  @override
  String import_interrupted_title(int saved, int total) {
    return '가져오기 중단됨: $total개 중 $saved개 저장됨';
  }

  @override
  String get import_interrupted_continue => '계속하기';

  @override
  String get import_interrupted_undo => '실행 취소';

  @override
  String get import_interrupted_keep => '저장된 항목만 유지';

  @override
  String get import_limit_disabled_msg =>
      'CSV 가져오기를 일시적으로 사용할 수 없습니다. 나중에 다시 시도해 주세요.';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return '다음 가져오기를 시작하기 전에 $seconds초 기다려 주세요.';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return '오늘의 가져오기 한도($used/$limit행)에 도달했습니다. 내일을 위해 보류 항목으로 저장할까요?';
  }

  @override
  String get import_limit_over_cap_title => '대량 가져오기 분할';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return '지금은 $total행 중 $allowed행만 가져올 수 있습니다(오늘 $used/$dailyCap 사용). $allowed행을 지금 가져오고 $remaining행은 보류할까요?';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return '지금 $count건 가져오기';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return '보류 저장 ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return '오늘 가져오기 가능 잔여량: $limit 중 $remaining';
  }

  @override
  String settings_pending_import_title(int count) {
    return '보류 중인 CSV 가져오기 ($count)';
  }

  @override
  String get settings_pending_import_subtitle => '남은 행을 이어서 가져오거나 삭제하려면 탭하세요';

  @override
  String get settings_pending_import_resume => '가져오기 재개';

  @override
  String get settings_pending_import_discard => '삭제';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return '다시 내보내기 전에 $seconds초 기다려 주세요.';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return '$deleted개 항목 제거됨 ($remaining개는 삭제 실패 — 다시 시도하려면 실행 취소를 한 번 더 탭하세요).';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return '클라우드 쓰기 한도에 도달했습니다. $saved건 저장되었으며 나머지 행은 로컬에 안전하게 보관됩니다.';
  }

  @override
  String get windowed_loading_older_transactions => '이전 거래 내역 불러오는 중...';

  @override
  String get windowed_load_older_error => '이전 거래 내역을 불러오지 못했습니다.';

  @override
  String get windowed_retry_btn => '다시 시도';

  @override
  String get windowed_search_older_btn => '이전 거래 검색';

  @override
  String get windowed_search_older_desc => '최근 기간 이전의 거래 내역을 불러옵니다.';

  @override
  String get windowed_full_export_warn_title => '전체 기록을 내보낼까요?';

  @override
  String get windowed_full_export_warn_body =>
      '최근 기간 이전의 거래 내역을 한 번 불러와 이 기기에 캐시합니다.';

  @override
  String get windowed_full_export_confirm_btn => '모두 내보내기';
}
