// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => '保存';

  @override
  String get common_cancel => 'キャンセル';

  @override
  String get common_delete => '削除';

  @override
  String get common_edit => '編集';

  @override
  String get common_done => '完了';

  @override
  String get common_ok => 'OK';

  @override
  String get common_close => '閉じる';

  @override
  String get common_add => '追加';

  @override
  String get common_back => '戻る';

  @override
  String get common_loading => '読み込み中…';

  @override
  String get common_error => 'エラーが発生しました。もう一度お試しください。';

  @override
  String get common_retry => '再試行';

  @override
  String get common_confirm => '確認';

  @override
  String get lang_picker_title => '言語を選択';

  @override
  String get lang_picker_subtitle => '設定からいつでも変更できます。';

  @override
  String get lang_picker_continue => '続ける';

  @override
  String get settings_language => '言語';

  @override
  String get settings_language_subtitle => 'アプリの表示言語を選択';

  @override
  String get settings_title => '設定';

  @override
  String get settings_subtitle => 'Buddyを自分好みにカスタマイズ';

  @override
  String get settings_chip_autodetect => '自動検出';

  @override
  String get settings_chip_on => 'オン';

  @override
  String get settings_chip_off => 'オフ';

  @override
  String get settings_chip_theme => 'テーマ';

  @override
  String get settings_section_appearance => '外観';

  @override
  String get settings_section_currency_region => '通貨と地域';

  @override
  String get settings_country_currency_title => '国と通貨';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol （表示のみ — 金額は換算されません）';
  }

  @override
  String get settings_non_india_tip_active =>
      '自動記録を利用するには、銀行アプリで取引通知をオンにしてください。Buddyが自動的に検知します。';

  @override
  String get settings_non_india_tip_pending =>
      'お住まいの国への自動検知機能は順次展開中です。現在は手動で取引を追加してください。準備ができ次第有効になります。';

  @override
  String get settings_section_home_balance => 'ホームの残高';

  @override
  String get settings_home_balance_debts_title => '借入・貸付を含める';

  @override
  String get settings_home_balance_debts_sub_on => '借入・貸付を残高に反映します';

  @override
  String get settings_home_balance_debts_sub_off => '借入・貸付を個別に管理します';

  @override
  String get settings_section_smart_tracking => 'スマート自動記録';

  @override
  String get settings_smart_tracking_title => '銀行の通知を追跡';

  @override
  String get settings_smart_tracking_subtitle => '決済・入金取引を自動記録';

  @override
  String get settings_battery_optimization_title => 'バッテリー最適化を無効化';

  @override
  String get settings_battery_optimization_subtitle => 'バックグラウンドでの安定した検知を維持';

  @override
  String get settings_autostart_title => '自動起動アクセスを有効化';

  @override
  String get settings_autostart_subtitle => 'Vivo、Xiaomi、Oppo、Samsung端末で必要です';

  @override
  String get settings_snack_auto_detect_enabled => '自動検知を有効にしました！';

  @override
  String get settings_snack_auto_detect_disabled => '自動検知を無効にしました';

  @override
  String settings_snack_error_toggle(String error) {
    return 'エラー: $error';
  }

  @override
  String get settings_section_data => 'データ管理';

  @override
  String get settings_clear_today_title => '今日のデータを消去';

  @override
  String get settings_clear_today_subtitle => '本日記録されたデータのみを削除';

  @override
  String get settings_clear_today_dialog_title => '今日のデータを消去しますか？';

  @override
  String get settings_clear_today_dialog_msg =>
      '今日のすべての取引が削除されます。この操作は取り消せません。';

  @override
  String settings_snack_deleted_today(int count) {
    return '今日の取引を $count 件削除しました';
  }

  @override
  String get settings_clear_month_title => '今月のデータを消去';

  @override
  String get settings_clear_month_subtitle => '今月記録されたデータを削除';

  @override
  String get settings_clear_month_dialog_title => '今月のデータを消去しますか？';

  @override
  String get settings_clear_month_dialog_msg =>
      '今月のすべての取引が削除されます。この操作は取り消せません。';

  @override
  String settings_snack_deleted_month(int count) {
    return '今月の取引を $count 件削除しました';
  }

  @override
  String get settings_clear_all_title => 'すべてのデータを消去';

  @override
  String get settings_clear_all_subtitle => 'すべての取引記録を完全に消去';

  @override
  String get settings_clear_all_dialog_title => 'すべてのデータを消去しますか？';

  @override
  String get settings_clear_all_dialog_msg => 'すべての取引が完全に削除されます。この操作は取り消せません。';

  @override
  String get settings_snack_all_data_cleared => 'すべてのデータを消去しました';

  @override
  String settings_undo_import_failed(String error) {
    return '取り消しに失敗しました: $error';
  }

  @override
  String get settings_section_help_support => 'ヘルプとサポート';

  @override
  String get settings_rate_play_title => 'Google Playで評価';

  @override
  String get settings_rate_play_subtitle => 'Playストアでレビューと評価を共有';

  @override
  String get settings_report_bug_title => '不具合を報告';

  @override
  String get settings_report_bug_subtitle => '診断情報を開発者に直接メール送信';

  @override
  String get settings_request_feature_title => '新機能をリクエスト';

  @override
  String get settings_request_feature_subtitle => 'Buddyを改善するアイデアを共有';

  @override
  String get settings_buy_chai_title => '開発者にチャイをごちそうする ☕';

  @override
  String get settings_buy_chai_subtitle => 'Buddyの開発をサポート';

  @override
  String get settings_privacy_policy_title => 'プライバシーポリシー';

  @override
  String get settings_privacy_policy_subtitle => 'Buddyがデータと通知を保護する方法';

  @override
  String get settings_terms_title => '利用規約';

  @override
  String get settings_terms_subtitle => 'アプリケーション利用規約';

  @override
  String get settings_section_account => 'アカウント';

  @override
  String get settings_save_account_title => 'サインイン / アカウント保存';

  @override
  String get settings_save_account_subtitle => 'ゲストデータを永久に保存';

  @override
  String get settings_sign_out_title => 'サインアウト';

  @override
  String get settings_sign_out_subtitle => 'アカウントから安全にサインアウト';

  @override
  String get settings_delete_account_title => 'アカウントを削除';

  @override
  String get settings_delete_account_subtitle => 'アカウントとクラウドデータを完全削除';

  @override
  String get settings_action_msg_wait => 'お待ちください...';

  @override
  String get settings_action_msg_wait_moment => '少々お待ちください...';

  @override
  String get settings_logout_dialog_title => 'ログアウトしますか？';

  @override
  String get settings_logout_dialog_msg => 'データにアクセスするには再度サインインする必要があります。';

  @override
  String get settings_btn_logout => 'ログアウト';

  @override
  String get settings_action_msg_logging_out => 'ログアウト中...';

  @override
  String get settings_delete_account_dialog_title => 'アカウントを削除しますか？';

  @override
  String get settings_delete_account_dialog_msg =>
      'アカウントとすべてのデータ（取引、カテゴリ、借入・貸付、設定）が完全に削除されます。この操作は取り消せません。';

  @override
  String get settings_action_msg_deleting => 'アカウントを削除中...';

  @override
  String get settings_snack_account_deleted => 'アカウントを正常に削除しました';

  @override
  String get settings_reauth_dialog_title => '本人確認が必要です';

  @override
  String get settings_reauth_dialog_msg =>
      'アカウントを削除するにはGoogleによる本人確認が必要です。今すぐGoogleで確認しますか？';

  @override
  String get settings_btn_verify_delete => '確認して削除';

  @override
  String get settings_snack_deletion_cancelled => 'アカウント削除がキャンセルされました。';

  @override
  String get settings_action_msg_verifying_identity => '本人確認中...';

  @override
  String get settings_snack_google_cancelled =>
      'Google認証がキャンセルされました。アカウントは削除されていません。';

  @override
  String get settings_action_msg_verifying_password => 'パスワードを確認中...';

  @override
  String get settings_snack_incorrect_password =>
      'パスワードが正しくありません。アカウントは削除されませんでした。';

  @override
  String get settings_btn_cancel => 'キャンセル';

  @override
  String get settings_btn_delete => '削除';

  @override
  String get settings_btn_confirm => '確認';

  @override
  String get settings_type_delete_title => '最終確認';

  @override
  String get settings_type_delete_prefix => 'アカウントと全データを完全消去するには「';

  @override
  String get settings_type_delete_keyword => 'DELETE';

  @override
  String get settings_type_delete_suffix => '」と入力してください。';

  @override
  String get settings_type_delete_hint => 'DELETE';

  @override
  String get settings_btn_delete_forever => '永久に削除';

  @override
  String get settings_password_dialog_title => 'パスワードを再入力';

  @override
  String get settings_password_dialog_msg =>
      'セキュリティのため、アカウント削除を確認するパスワードを再入力してください。';

  @override
  String get settings_password_dialog_hint => 'パスワード';

  @override
  String settings_footer_version(String version) {
    return 'Buddy $version';
  }

  @override
  String get settings_footer_tagline => 'シンプルで快適な家計管理のために';

  @override
  String get settings_export_csv => 'CSVエクスポート';

  @override
  String get settings_export_csv_subtitle => '取引データをRFC-4180準拠のCSVファイルに出力';

  @override
  String get csv_export_title => 'CSVエクスポート';

  @override
  String get csv_export_range_all => '全期間';

  @override
  String get csv_export_range_this_month => '今月';

  @override
  String get csv_export_range_custom => '期間を指定';

  @override
  String get csv_export_select_range => '期間を選択';

  @override
  String get csv_export_empty => 'エクスポートする取引がありません';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の取引をエクスポートしました',
      one: '1件の取引をエクスポートしました',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject => 'Buddy 取引データのエクスポート';

  @override
  String csv_export_share_text(int count) {
    return 'Buddyから $count 件の取引データをエクスポートしました';
  }

  @override
  String get csv_export_saved_title => 'ダウンロードに保存完了';

  @override
  String csv_export_saved_message(String fileName) {
    return 'ダウンロードフォルダに $fileName として保存しました';
  }

  @override
  String get common_share => '共有';

  @override
  String get settings_import_csv => 'CSVファイルをインポート';

  @override
  String get settings_import_csv_subtitle => 'CSVファイルから取引データをインポート';

  @override
  String get csv_import_title => 'CSVインポート';

  @override
  String get csv_import_empty_file => '選択されたファイルは空です。';

  @override
  String get csv_excel_file_unsupported =>
      'これはExcelファイルです。ファイルを開いて「名前を付けて保存 > CSV」を選択し、そのCSVをインポートしてください。';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return 'ファイルに $count 行含まれており、安全な上限（$max 行）を超えています。';
  }

  @override
  String get csv_import_format => '形式';

  @override
  String get csv_import_encoding => '文字コード';

  @override
  String get csv_import_delimiter => '区切り文字';

  @override
  String get csv_import_date_format => '日付形式';

  @override
  String get csv_import_format_autodetect => '自動検出';

  @override
  String get csv_import_format_buddy => 'Buddyエクスポート';

  @override
  String get csv_import_format_other => 'その他のCSVファイル';

  @override
  String get csv_import_format_generic => 'その他のCSVファイル';

  @override
  String get csv_import_delimiter_comma => 'カンマ (,)';

  @override
  String get csv_import_delimiter_semicolon => 'セミコロン (;)';

  @override
  String get csv_import_delimiter_tab => 'タブ';

  @override
  String get csv_import_delimiter_pipe => 'パイプ (|)';

  @override
  String get csv_import_date_auto => '自動';

  @override
  String get csv_import_date_day_first => '日/月/年 (DD/MM/YYYY)';

  @override
  String get csv_import_date_month_first => '月/日/年 (MM/DD/YYYY)';

  @override
  String get csv_import_encoding_utf8 => 'UTF-8';

  @override
  String get csv_import_encoding_windows1256 => 'Windows-1256（アラビア語）';

  @override
  String get csv_import_encoding_windows1252 => 'Windows-1252（西欧）';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件 準備完了',
      one: '1件 準備完了',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件 重複',
      one: '1件 重複',
    );
    return '$_temp0';
  }

  @override
  String csv_import_errors_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件 エラー',
      one: '1件 エラー',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件 送金をスキップ',
      one: '1件 送金をスキップ',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return 'スキップされた重複 ($count)';
  }

  @override
  String get csv_import_duplicates_toggle => '重複もインポートする';

  @override
  String csv_import_transfers_title(int count) {
    return 'スキップされた送金 ($count)';
  }

  @override
  String get csv_import_transfers_toggle => '送金もインポートする';

  @override
  String csv_import_errors_title(int count) {
    return 'エラーのある行 ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return 'プレビュー（$total 行中 最初の $shown 行）';
  }

  @override
  String get csv_import_category_mapping_title => 'カテゴリの対応付け';

  @override
  String get csv_import_category_mapping_button => 'カテゴリを対応付け';

  @override
  String get csv_import_category_mapping_subtitle =>
      '元データのカテゴリをBuddyのカテゴリに関連付けます';

  @override
  String get csv_import_column_mapping_title => '列の対応付け';

  @override
  String get csv_import_change_columns_button => '列を変更';

  @override
  String get csv_import_column_col_date => '日付';

  @override
  String get csv_import_column_col_time => '時刻';

  @override
  String get csv_import_column_col_amount => '金額';

  @override
  String get csv_import_column_col_income => '収入金額';

  @override
  String get csv_import_column_col_expense => '支出金額';

  @override
  String get csv_import_column_col_type => '種別';

  @override
  String get csv_import_column_col_category => 'カテゴリ';

  @override
  String get csv_import_column_col_note => 'メモ';

  @override
  String get csv_import_column_col_wallet => 'ウォレット / 口座（無視）';

  @override
  String get csv_import_column_col_currency => '通貨（無視）';

  @override
  String get csv_import_column_col_ignore => '無視';

  @override
  String get csv_import_column_apply => '列の対応付けを適用';

  @override
  String get csv_import_column_required_error =>
      '「日付」と「金額」（または個別の収入/支出）の列を選択してください';

  @override
  String csv_import_writes_count(int count) {
    return '実行する書き込み数: $count';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の取引をインポート',
      one: '1件の取引をインポート',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_preview_mode_notice =>
      'インポートプレビューモード（ステージB2）。データはまだ書き込まれていません。';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return 'このファイルには $count 個の口座/ウォレットが含まれています。すべての取引は単一のBuddyアカウントにインポートされます。';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return 'このファイルには $count 種類の通貨が含まれています。すべての取引は現在の通貨としてインポートされます。';
  }

  @override
  String csv_import_row_number(int number) {
    return '$number 行目';
  }

  @override
  String get csv_import_cat_mapping_expense_section => '支出カテゴリ';

  @override
  String get csv_import_cat_mapping_income_section => '収入カテゴリ';

  @override
  String csv_import_cat_create_new(String name) {
    return '新規作成: 「$name」';
  }

  @override
  String get csv_import_cat_status_exact => '完全一致';

  @override
  String get csv_import_cat_status_alias => '一致';

  @override
  String get csv_import_cat_status_unmatched => '未分類';

  @override
  String get settings_undo_import => 'インポートの取り消し';

  @override
  String get settings_undo_import_subtitle => '最近のCSVインポートを元に戻し、インポートされた取引を削除';

  @override
  String get csv_import_progress_title => '取引をインポート中';

  @override
  String csv_import_progress_status(int completed, int total) {
    return '$total 件中 $completed 件の取引をインポート中...';
  }

  @override
  String get csv_import_progress_offline => 'この端末に保存されました。オンライン時に同期されます';

  @override
  String get csv_import_cancel_button => 'キャンセル';

  @override
  String get csv_import_cancel_confirm_title => 'インポートを中止しますか？';

  @override
  String get csv_import_cancel_confirm_message =>
      'インポート処理を停止してもよろしいですか？保存済みの取引はアカウントに残り、後から取り消すこともできます。';

  @override
  String get csv_import_cancel_confirm_yes => 'インポートを中止';

  @override
  String get csv_import_cancel_confirm_no => 'インポートを続行';

  @override
  String get csv_import_success_title => 'インポート完了';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の取引を正常にインポートしました',
      one: '1件の取引を正常にインポートしました',
    );
    return '$_temp0';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の取引をローカルに保存しました。オンライン復帰時に同期されます。',
      one: '1件の取引をローカルに保存しました。オンライン復帰時に同期されます。',
    );
    return '$_temp0';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'インポートがキャンセルされました。$count件の取引が保存されました。',
      one: 'インポートがキャンセルされました。1件の取引が保存されました。',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_undo_action => '元に戻す';

  @override
  String get csv_import_undo_title => 'インポートの取り消し';

  @override
  String get csv_import_undo_confirm_title => 'インポートした取引を削除しますか？';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return '$date にインポートされた $count 件の取引を削除してもよろしいですか？加えられた編集もすべて完全に削除されます。';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return 'このインポートで作成された未使用のカテゴリも削除 ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'インポートした$count件の取引を正常に削除しました',
      one: 'インポートした1件の取引を正常に削除しました',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_undo_already_undone => 'このインポートバッチは既に取り消されています';

  @override
  String get csv_import_no_batches_to_undo => '取り消し可能な最近のインポートはありません';

  @override
  String get csv_import_select_batch_to_undo => '取り消すインポートを選択';

  @override
  String get csv_import_quota_warning =>
      '大量のインポートはFirebaseの1日あたりのクォータを大幅に消費する可能性があります';

  @override
  String get common_skip => 'スキップ';

  @override
  String get common_continue => '続ける';

  @override
  String get common_now => '現在';

  @override
  String get common_just_now => 'たった今';

  @override
  String get common_not_now => '後で';

  @override
  String get auth_already_have_account => 'すでにアカウントをお持ちですか？  ';

  @override
  String get auth_sign_in => 'サインイン';

  @override
  String get onboarding_step0_headline => '言語を選択';

  @override
  String get onboarding_step0_body => '設定からいつでも変更できます。';

  @override
  String get onboarding_step1_headline => 'お住まいの地域はどちらですか？\n通貨を選択してください。';

  @override
  String get onboarding_step1_body => '自動記録と通貨記号はお住まいの国に合わせて最適化されます。';

  @override
  String get onboarding_step2_headline => '支出は自動で\n記録されます。';

  @override
  String get onboarding_step2_body =>
      '普段通り銀行やウォレットで支払うだけ。Buddyが決済通知を検知して自動で記録します。';

  @override
  String get onboarding_step3_headline => 'ワンタイムパスワードは\n一切読み取りません。';

  @override
  String get onboarding_step3_body =>
      '通知は端末内でフィルタリングされます。銀行の認証コードや個人のメッセージは無視されます。';

  @override
  String onboarding_step4_headline(String symbol) {
    return 'すべてのプロ機能を。\nいつでも ${symbol}0。';
  }

  @override
  String get onboarding_step4_body => 'ヒートマップ、カテゴリ分析、友人との貸し借り管理を初日からご利用いただけます。';

  @override
  String get onboarding_step4_cta => '無料で記録を始める';

  @override
  String get onboarding_footer_free_forever => '永久に完全無料。広告なし。安心のプライバシー設計。';

  @override
  String get onboarding_permission_title => '通知へのアクセスを許可';

  @override
  String get onboarding_permission_body =>
      'Buddyは端末内の銀行や決済の通知を読み取り、支出を自動記録します。OTPや個人チャットは無視され、設定からいつでもオフにできます。';

  @override
  String get onboarding_permission_allow => '許可して続ける';

  @override
  String get onboarding_stage_bank_alert => '銀行通知';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return '$channel 経由で $merchant に $amount 支払い';
  }

  @override
  String get onboarding_categorized_and_logged => '分類して記録しました';

  @override
  String get onboarding_reading_alert => '通知を読み取り中…';

  @override
  String get onboarding_filter_active_title => '端末内フィルターが有効';

  @override
  String get onboarding_filter_active_subtitle => '決済通知のみを使用します。それ以外は読み取りません。';

  @override
  String get onboarding_sample_otp_title => 'ログイン認証コード: 482910';

  @override
  String get onboarding_sample_otp_sub => 'OTPおよびパスワードSMS';

  @override
  String get onboarding_badge_ignored => '無視';

  @override
  String get onboarding_sample_chat_title => 'おーい、ランチ行く？';

  @override
  String get onboarding_sample_chat_sub => '個人チャット';

  @override
  String get onboarding_sample_bank_sub => '確認済み銀行取引通知';

  @override
  String get onboarding_badge_logged => '記録済み';

  @override
  String get onboarding_tab_heatmaps => 'ヒートマップ';

  @override
  String get onboarding_tab_borrow_lend => '借入・貸付';

  @override
  String get onboarding_tab_categories => 'カテゴリ';

  @override
  String onboarding_heatmap_title(String month) {
    return '$month 支出ヒートマップ';
  }

  @override
  String get onboarding_heatmap_daily_avg => '1日平均';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return '最大 ($monthShort 5日)';
  }

  @override
  String get onboarding_debt_tracker_title => '借入・貸付トラッカー';

  @override
  String get onboarding_sample_debt_sub => '貸付 • 飲み会の割り勘';

  @override
  String get onboarding_sample_debt_due => '期日まであと3日';

  @override
  String get onboarding_sample_debt_settle => '1タップで精算';

  @override
  String get onboarding_top_categories_title => '支出上位カテゴリ';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return '合計 $symbol$amount';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return '全体の $pct% • $count 件の取引';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return '永久に ${symbol}0';
  }

  @override
  String get onboarding_no_subscriptions => 'サブスクリプションなし。広告なし。';

  @override
  String get onboarding_pro_unlocked => '初日からすべてのプロ機能を解放。';

  @override
  String get onboarding_country_title => 'お住まいの地域はどちらですか？\n通貨を選択してください。';

  @override
  String get onboarding_country_search_hint => '195以上の国や通貨を検索...';

  @override
  String get onboarding_country_no_match => '一致する国が見つかりません';

  @override
  String get onboarding_country_no_match_hint => '上の「その他」をタップするか、スペルを確認してください';

  @override
  String onboarding_country_private_badge(String symbol) {
    return '100%プライベート • 銀行ログイン不要 • 永久に ${symbol}0';
  }

  @override
  String get onboarding_pride_title_in => 'インド向けに最適化 🇮🇳';

  @override
  String get onboarding_pride_title_ae => 'UAE向けに最適化 🇦🇪';

  @override
  String get onboarding_pride_title_us => 'アメリカ向けに設計 🇺🇸';

  @override
  String get onboarding_pride_title_gb => 'イギリス向けに最適化 🇬🇧';

  @override
  String get onboarding_pride_title_sa => 'サウジアラビア向けに最適化 🇸🇦';

  @override
  String get onboarding_pride_title_ca => 'カナダ向けに最適化 🇨🇦';

  @override
  String get onboarding_pride_title_au => 'オーストラリア向けに最適化 🇦🇺';

  @override
  String get onboarding_pride_title_sg => 'シンガポール向けに最適化 🇸🇬';

  @override
  String get onboarding_pride_title_pk => 'パキスタン向けに最適化 🇵🇰';

  @override
  String get onboarding_pride_title_bd => 'バングラデシュ向けに最適化 🇧🇩';

  @override
  String get onboarding_pride_title_ng => 'ナイジェリア向けに最適化 🇳🇬';

  @override
  String get onboarding_pride_title_ke => 'ケニア向けに最適化 🇰🇪';

  @override
  String get onboarding_pride_title_de => 'ドイツ向けに最適化 🇩🇪';

  @override
  String get onboarding_pride_title_fr => 'フランス向けに最適化 🇫🇷';

  @override
  String get onboarding_pride_title_jp => '日本向けに最適化 🇯🇵';

  @override
  String get onboarding_pride_title_br => 'ブラジル向けに最適化 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return '$name 向けに最適化 $flag';
  }

  @override
  String get onboarding_pride_sub_in => 'UPIおよび40以上のインドの銀行を ₹ (INR) で自動検出';

  @override
  String get onboarding_pride_sub_ae => 'ENBD、ADCB、FABおよび各種カードを AED で自動検出';

  @override
  String get onboarding_pride_sub_us => 'Chase、BoA、AmexおよびApple Payを \$ で自動検出';

  @override
  String get onboarding_pride_sub_gb => 'Monzo、Barclays、Revolutおよびカードを £ で自動検出';

  @override
  String get onboarding_pride_sub_sa => 'Al Rajhi、SNB、Riyadおよびmadaを SAR で自動検出';

  @override
  String get onboarding_pride_sub_ca =>
      'RBC、TD、ScotiabankおよびInteracを CA\$ で自動検出';

  @override
  String get onboarding_pride_sub_au => 'CommBank、ANZ、NABおよびカードを A\$ で自動検出';

  @override
  String get onboarding_pride_sub_sg => 'DBS、OCBC、UOBおよびPayNowを S\$ で自動検出';

  @override
  String get onboarding_pride_sub_pk => 'HBL、Meezan、RaastおよびJazzCashを Rs で自動検出';

  @override
  String get onboarding_pride_sub_bd => 'bKash、Nagadおよび現地の銀行を ৳ で自動検出';

  @override
  String get onboarding_pride_sub_ng => 'GTBank、Access、Zenithおよび送金を ₦ で自動検出';

  @override
  String get onboarding_pride_sub_ke => 'M-PESAおよびケニアの銀行通知を KSh で自動検出';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return '100%端末内プライベート記録（$symbol $code）';
  }

  @override
  String get category_food_and_dining => '食費・外食';

  @override
  String get category_groceries => '食料品・日用品';

  @override
  String get category_transport => '交通費';

  @override
  String get category_fuel => 'ガソリン・燃料';

  @override
  String get category_gym_and_fitness => 'ジム・フィットネス';

  @override
  String get category_medical => '医療・健康';

  @override
  String get category_education => '教育・教養';

  @override
  String get category_rent => '家賃';

  @override
  String get category_bills_and_utilities => '水道光熱費・公共料金';

  @override
  String get category_recharge => 'チャージ・通信料';

  @override
  String get category_coffee => 'カフェ・コーヒー';

  @override
  String get category_travel => '旅行・レジャー';

  @override
  String get category_party => '飲み会・パーティー';

  @override
  String get category_gifts_and_charity => 'プレゼント・寄付';

  @override
  String get category_subscriptions => 'サブスクリプション';

  @override
  String get category_local_food => '屋台・ご当地グルメ';

  @override
  String get category_wifi => 'Wi-Fi・ネット通信';

  @override
  String get category_lending => '貸付';

  @override
  String get category_salary => '給与';

  @override
  String get category_freelance => 'フリーランス';

  @override
  String get category_business => '事業・ビジネス';

  @override
  String get category_investment => '投資';

  @override
  String get category_interest => '利息';

  @override
  String get category_refund => '払戻・返金';

  @override
  String get category_gift => 'ギフト・お祝い';

  @override
  String get category_cashback => 'キャッシュバック';

  @override
  String get category_rental_income => '不動産・賃貸収入';

  @override
  String get category_borrowing => '借入';

  @override
  String get category_other => 'その他';

  @override
  String get type_income => '収入';

  @override
  String get type_expense => '支出';

  @override
  String onboarding_step_indicator(int current, int total) {
    return 'ステップ $current / $total';
  }

  @override
  String get auth_sign_in_button => 'サインイン';

  @override
  String get auth_create_account => 'アカウントを作成';

  @override
  String get auth_no_internet => 'インターネット接続がありません。ネットワークを確認してください。';

  @override
  String get auth_login_success => 'ログインしました！';

  @override
  String get auth_google_success => 'Googleでサインインしました！';

  @override
  String get auth_sign_in_cancelled => 'サインインがキャンセルされました';

  @override
  String get auth_guest_success => 'ゲストとして続行中';

  @override
  String get auth_enter_email_first => 'まず上の枠にメールアドレスを入力してください';

  @override
  String get auth_password_reset_sent => 'パスワード再設定リンクを送信しました！メールをご確認ください。';

  @override
  String get auth_welcome_back => 'おかえりなさい';

  @override
  String get auth_sign_in_subtitle => 'Buddyアカウントにサインイン';

  @override
  String get auth_label_email_address => 'メールアドレス';

  @override
  String get auth_hint_email => 'メールアドレスを入力';

  @override
  String get auth_error_enter_email => 'メールアドレスを入力してください';

  @override
  String get auth_error_valid_email => '有効なメールアドレスを入力してください';

  @override
  String get auth_label_password => 'パスワード';

  @override
  String get auth_hint_password => 'パスワードを入力';

  @override
  String get auth_error_enter_password => 'パスワードを入力してください';

  @override
  String get auth_error_password_min_length => 'パスワードは6文字以上で入力してください';

  @override
  String get auth_forgot_password => 'パスワードをお忘れですか？';

  @override
  String get auth_signing_in => 'サインイン中...';

  @override
  String get auth_or_continue_with => 'または次で続行';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => 'ゲスト';

  @override
  String get auth_dont_have_account => 'アカウントをお持ちでないですか？ ';

  @override
  String get auth_signup_success => 'アカウントを作成しました！';

  @override
  String get auth_signup_subtitle => '簡単にお金の管理を始めましょう';

  @override
  String get auth_label_full_name => '氏名';

  @override
  String get auth_hint_full_name => '氏名を入力';

  @override
  String get auth_error_enter_name => 'お名前を入力してください';

  @override
  String get auth_error_name_min_length => '名前は2文字以上で入力してください';

  @override
  String get auth_hint_email_example => 'name@example.com';

  @override
  String get auth_hint_password_min => '6文字以上';

  @override
  String get auth_error_enter_password_signup => 'パスワードを入力してください';

  @override
  String get auth_label_confirm_password => 'パスワードの確認';

  @override
  String get auth_hint_confirm_password => 'パスワードを再入力';

  @override
  String get auth_error_confirm_password => '確認用パスワードを入力してください';

  @override
  String get auth_error_passwords_do_not_match => 'パスワードが一致しません';

  @override
  String get auth_creating_account => 'アカウントを作成中...';

  @override
  String get common_or => 'または';

  @override
  String get auth_continue_with_google => 'Googleで続行';

  @override
  String get auth_already_have_account_prompt => 'すでにアカウントをお持ちですか？ ';

  @override
  String get auth_explore_as_guest => 'サインインせずにゲストとして試す';

  @override
  String get auth_password_weak => '弱い（8文字以上で数字を混在させてください）';

  @override
  String get auth_password_good => '良好なパスワード';

  @override
  String get auth_password_strong => '強力なパスワード';

  @override
  String get auth_password_min_chars => '最低6文字';

  @override
  String get auth_trust_encryption => '256ビットAES暗号化 • オフラインファースト • 完全なプライバシー';

  @override
  String get auth_trust_consent => '財務データが同意なしに端末から外部へ送信されることはありません。';

  @override
  String get date_today => '今日';

  @override
  String get date_yesterday => '昨日';

  @override
  String get home_greeting_morning => 'おはようございます、';

  @override
  String get home_greeting_afternoon => 'こんにちは、';

  @override
  String get home_greeting_evening => 'こんばんは、';

  @override
  String get home_balance_label => '残高';

  @override
  String get home_monthly_income_label => '今月の収入';

  @override
  String get home_monthly_expenses_label => '今月の支出';

  @override
  String get home_tab_balance => '残高';

  @override
  String get home_tab_income => '収入';

  @override
  String get home_tab_expense => '支出';

  @override
  String get home_badge_net_available => '利用可能残高';

  @override
  String get home_badge_deficit => '今月の赤字';

  @override
  String get home_badge_received => '今月の受取総額';

  @override
  String get home_badge_spent => '今月の支出総額';

  @override
  String get home_badge_debts_excluded => '借入・貸付を除く';

  @override
  String get home_header_recent_income => '最近の収入';

  @override
  String get home_header_recent_expenses => '最近の支出';

  @override
  String get home_header_recent_transactions => '最近の取引';

  @override
  String get home_header_history => '履歴';

  @override
  String get home_empty_income_title => '収入の取引はありません';

  @override
  String get home_empty_expenses_title => '支出の取引はありません';

  @override
  String get home_empty_transactions_title => '取引はまだありません';

  @override
  String get home_empty_income_sub => 'タップして収入取引を追加';

  @override
  String get home_empty_expenses_sub => 'タップして支出取引を追加';

  @override
  String get home_empty_transactions_sub => 'タップして最初の取引を追加';

  @override
  String get home_cta_view_all_income => '履歴ですべての収入を表示';

  @override
  String get home_cta_view_all_expenses => '履歴ですべての支出を表示';

  @override
  String get home_cta_view_all_transactions => '履歴ですべての取引を表示';

  @override
  String get home_prompt_active_snackbar =>
      '自動記録が有効です！銀行や決済のSMS/通知が自動的に記録されます。';

  @override
  String get home_prompt_title => '自動記録を有効にしますか？';

  @override
  String get home_prompt_desc =>
      'Buddyは銀行や決済サービスの通知を安全に読み取り、手動入力なしで支出を自動記録できます。';

  @override
  String get home_prompt_f1_title => '即時＆ハンズフリー';

  @override
  String get home_prompt_f1_desc => '各種決済アプリや銀行SMSからの支出を自動記録';

  @override
  String get home_prompt_f2_title => '100%プライベート・端末内処理';

  @override
  String get home_prompt_f2_desc => '通知は端末内でのみ処理されます。SMSデータが外部に送信されることはありません';

  @override
  String get home_prompt_f3_title => 'いつでも自由に変更可能';

  @override
  String get home_prompt_f3_desc => '設定からいつでも一時停止またはオフにできます';

  @override
  String get home_prompt_enable_snackbar =>
      '自動記録を開始するには、通知へのアクセス設定で「Buddy」を有効にしてください！';

  @override
  String get home_prompt_btn_turn_on => '自動記録を有効にする';

  @override
  String get home_prompt_btn_maybe_later => '後で';

  @override
  String get txn_edit_title => '取引を編集';

  @override
  String get txn_new_title => '新しい取引';

  @override
  String get txn_record_expense_subtitle => '支払った支出を記録';

  @override
  String get txn_record_income_subtitle => '受け取った収入を記録';

  @override
  String get txn_amount_label => '金額';

  @override
  String get txn_category_label => 'カテゴリ';

  @override
  String get txn_note_optional_label => 'メモ（任意）';

  @override
  String get txn_date_label => '日付';

  @override
  String get txn_note_hint => '例: 友達とランチ、食料品など...';

  @override
  String txn_view_all_categories(int count) {
    return 'すべて表示 ($count)';
  }

  @override
  String txn_more_count(int count) {
    return 'その他 ($count)';
  }

  @override
  String get txn_category_selected => '選択中';

  @override
  String get txn_more_categories => 'その他のカテゴリ';

  @override
  String txn_more_options_count(int count) {
    return '他 +$count 個の選択肢';
  }

  @override
  String get txn_view_all_category_options => 'すべてのカテゴリオプションを表示';

  @override
  String get txn_expense_categories_title => '支出カテゴリ';

  @override
  String get txn_income_categories_title => '収入カテゴリ';

  @override
  String txn_categories_available(int count) {
    return '$count 個のカテゴリが利用可能';
  }

  @override
  String get txn_search_categories_hint => 'カテゴリを検索...';

  @override
  String get txn_no_categories_found => 'カテゴリが見つかりません';

  @override
  String get txn_delete_category_title => 'カテゴリを削除しますか？';

  @override
  String txn_delete_category_confirm(String name) {
    return '「$name」を削除してもよろしいですか？\n\nこのカテゴリに属する既存の取引はそのまま残りますが、リストからは削除されます。';
  }

  @override
  String txn_category_deleted(String name) {
    return 'カテゴリ「$name」を削除しました';
  }

  @override
  String txn_delete_category_error(String error) {
    return 'カテゴリの削除に失敗しました: $error';
  }

  @override
  String get txn_update_expense => '支出を更新';

  @override
  String get txn_update_income => '収入を更新';

  @override
  String get txn_save_expense => '支出を保存';

  @override
  String get txn_save_income => '収入を保存';

  @override
  String get txn_error_enter_amount => '金額を入力してください';

  @override
  String get txn_error_valid_amount => '有効な金額を入力してください';

  @override
  String get txn_error_select_category => 'カテゴリを選択してください';

  @override
  String get txn_updated_online => '取引を更新しました！';

  @override
  String get txn_updated_offline => '取引をローカルで更新しました！（オンライン時に同期されます）';

  @override
  String get txn_saved_online => '取引を保存しました！';

  @override
  String get txn_saved_offline => '取引をローカルに保存しました！（オンライン時に同期されます）';

  @override
  String get txn_save_failed => '保存に失敗しました。もう一度お試しください。';

  @override
  String get cat_create_title => 'カテゴリを作成';

  @override
  String get cat_add_custom_expense => 'カスタム支出カテゴリを追加';

  @override
  String get cat_add_custom_income => 'カスタム収入カテゴリを追加';

  @override
  String get cat_preview_default => 'カテゴリプレビュー';

  @override
  String get cat_expense_custom_subtitle => '支出 • カスタムカテゴリ';

  @override
  String get cat_income_custom_subtitle => '収入 • カスタムカテゴリ';

  @override
  String get cat_preview_badge => 'プレビュー';

  @override
  String get cat_name_label => 'カテゴリ名';

  @override
  String get cat_name_hint => '例: スターバックス、書籍、ジム';

  @override
  String get cat_color_label => 'カテゴリカラー';

  @override
  String get cat_choose_icon_label => 'アイコンを選択';

  @override
  String get cat_save_button => 'カテゴリを保存';

  @override
  String cat_added_success(String name) {
    return 'カテゴリ「$name」を追加しました';
  }

  @override
  String get detail_appbar_title => '取引明細';

  @override
  String get detail_subtitle_income => '収入 • Buddyに記録済み';

  @override
  String get detail_subtitle_expense => '支出 • Buddyに記録済み';

  @override
  String get detail_badge_auto => '自動';

  @override
  String get detail_total_income_received => '受取収入合計';

  @override
  String get detail_total_amount_spent => '支出総額';

  @override
  String get detail_recorded_in_buddy => 'Buddyに記録完了';

  @override
  String get detail_meta_time_label => '時刻';

  @override
  String get detail_meta_time_subvalue => '記録日時';

  @override
  String get detail_meta_category_subvalue => '分類';

  @override
  String get detail_meta_id_label => '取引ID';

  @override
  String get detail_meta_id_subvalue => 'システム参照番号';

  @override
  String get detail_entry_source_header => '入力元';

  @override
  String get detail_source_manual_name => '手動入力';

  @override
  String get detail_source_manual_sub => 'Buddyで手動作成';

  @override
  String get detail_source_manual_badge => '手動';

  @override
  String get detail_source_bank_sms => '銀行SMS';

  @override
  String get detail_source_smart_auto => 'スマート自動検出';

  @override
  String get detail_source_auto_payment => '自動検出された支払い';

  @override
  String get detail_source_auto_bank_alert => '自動検出された銀行通知';

  @override
  String get detail_source_smart_sms => 'スマートSMS検出';

  @override
  String get detail_source_auto_sms => 'SMS経由で自動検出';

  @override
  String get detail_source_auto_generic => '自動検出';

  @override
  String get detail_source_auto_app => '自動検出されたアプリ';

  @override
  String get detail_source_auto_card => '自動検出されたカード/決済';

  @override
  String get detail_notes_and_remarks => '備考・メモ';

  @override
  String get detail_open_receipt => '領収書を開く';

  @override
  String get detail_sheet_title => '領収書とエクスポート';

  @override
  String get detail_sheet_subtitle => 'デジタルPDF明細書の準備完了';

  @override
  String get detail_action_open_title => 'ドキュメントを開く';

  @override
  String get detail_action_open_sub => '端末で高解像度の領収書を表示';

  @override
  String get detail_action_share_title => 'PDF領収書を共有';

  @override
  String get detail_action_share_sub => 'LINE、メール、Telegram、AirDropなどで送信';

  @override
  String get detail_action_print_title => '領収書を印刷';

  @override
  String get detail_action_print_sub => '接続されたワイヤレスプリンターへ送信';

  @override
  String get detail_delete_title => '取引を削除しますか？';

  @override
  String get detail_delete_confirm => 'この取引を削除してもよろしいですか？この操作は取り消せません。';

  @override
  String detail_pdf_error(String error) {
    return 'PDF生成エラー: $error';
  }

  @override
  String get filtered_title_all => 'すべての取引';

  @override
  String get filtered_title_income => '収入取引';

  @override
  String get filtered_title_expense => '支出取引';

  @override
  String get filtered_toggle_today => '今日';

  @override
  String get filtered_toggle_this_month => '今月';

  @override
  String get filtered_total_label => '合計';

  @override
  String get filtered_empty_all => '取引がありません';

  @override
  String get filtered_empty_income => '収入取引がありません';

  @override
  String get filtered_empty_expense => '支出取引がありません';

  @override
  String filtered_empty_for_date(String date) {
    return '$date の取引';
  }

  @override
  String get stats_appbar_title => '統計';

  @override
  String get stats_pdf_no_txns => 'この期間の取引は見つかりませんでした';

  @override
  String get stats_report_daily => '日次レポート';

  @override
  String get stats_report_weekly => '週次レポート';

  @override
  String get stats_report_monthly => '月次レポート';

  @override
  String get stats_report_yearly => '年次レポート';

  @override
  String get stats_report_ready => 'レポートの準備完了';

  @override
  String get stats_pdf_open => 'PDFを開く';

  @override
  String get stats_pdf_share => 'PDFを共有';

  @override
  String get stats_pdf_print => 'PDFを印刷';

  @override
  String get stats_picker_select_day => '日を選択';

  @override
  String get stats_picker_select_week => '週を選択';

  @override
  String get stats_picker_select_month => '月を選択';

  @override
  String get stats_picker_select_year => '年を選択';

  @override
  String get stats_this_week => '今週';

  @override
  String get stats_last_week => '先週';

  @override
  String get stats_period_day => '日';

  @override
  String get stats_period_week => '週';

  @override
  String get stats_period_month => '月';

  @override
  String get stats_period_year => '年';

  @override
  String get stats_mode_chart => 'チャート';

  @override
  String get stats_mode_calendar => 'カレンダー';

  @override
  String get stats_total_spent => '支出総額';

  @override
  String get stats_total_earned => '収入総額';

  @override
  String stats_pct_of_total(String pct) {
    return '全体の $pct%';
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
      other: '$countString カテゴリ',
      one: '1 カテゴリ',
    );
    return '$_temp0';
  }

  @override
  String get stats_compare_yesterday => '昨日';

  @override
  String get stats_compare_last_week => '先週';

  @override
  String get stats_compare_last_month => '先月';

  @override
  String get stats_compare_last_year => '昨年';

  @override
  String stats_reset_filter(String name) {
    return 'リセット: $name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '$period 比 $pct%';
  }

  @override
  String get stats_tap_slice_to_filter => 'グラフをタップして絞り込み';

  @override
  String get stats_no_txns_today => '本日の取引記録はありません';

  @override
  String stats_nothing_recorded(String range) {
    return '$range の記録はありません';
  }

  @override
  String get stats_category_breakdown => 'カテゴリ別内訳';

  @override
  String get stats_reset => 'リセット';

  @override
  String get stats_peak_none => 'なし';

  @override
  String get stats_avg_txn => '取引平均';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '本日 $countString件の取引',
      one: '本日 1件の取引',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => '月間平均';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '稼働 $countStringヶ月',
      one: '稼働 1ヶ月',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => '1日平均';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '稼働 $countString日',
      one: '稼働 1日',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => '最大支出';

  @override
  String get stats_peak_income => '最大収入';

  @override
  String stats_peak_label(String label) {
    return 'ピーク · $label';
  }

  @override
  String get stats_no_activity => '取引なし';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString件の取引',
      one: '1件の取引',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => '支出はありません';

  @override
  String get stats_empty_title_income => '収入はありません';

  @override
  String get stats_empty_sub => '上の矢印で別の期間を表示できます。';

  @override
  String get stats_no_txns_found => '取引が見つかりませんでした。';

  @override
  String get debt_snack_separate_on => '個別モードON: 借入・貸付はメインウォレット残高に影響しません';

  @override
  String get debt_snack_separate_off => '合算モード: 借入・貸付がメインウォレット残高に反映されます';

  @override
  String get debt_title => '借入・貸付';

  @override
  String get debt_subtitle => '友人との貸し借りや返済を追跡';

  @override
  String get debt_separate_toggle => '個別管理';

  @override
  String get debt_hero_net_balance => '差引残高';

  @override
  String get debt_hero_to_receive_lent => '受取待ち (貸付)';

  @override
  String get debt_hero_to_pay_borrowed => '支払待ち (借入)';

  @override
  String get debt_hero_all_settled => 'すべて精算済み';

  @override
  String get debt_hero_you_are_owed_net => '差引受取超過';

  @override
  String get debt_hero_you_owe_net => '差引支払超過';

  @override
  String get debt_hero_no_pending_dues => '未精算の借入・貸付はありません';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '受取待ち $countString件',
      one: '受取待ち 1件',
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
      other: '支払待ち $countString件',
      one: '支払待ち 1件',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => '受取待ち';

  @override
  String get debt_tab_to_pay => '支払待ち';

  @override
  String get debt_sync_dialog_title => '借入・貸付を個別に管理しますか？';

  @override
  String get debt_sync_dialog_subtitle =>
      '個人間の貸し借りをメインウォレット残高に反映させるかどうかを選択します。';

  @override
  String get debt_sync_keep_separate => '個別に管理';

  @override
  String get debt_sync_on_desc => 'ON: 貸し借りは本タブ内のみで管理されます';

  @override
  String get debt_sync_off_desc => 'OFF (デフォルト): 貸し借りがウォレット残高と合算されます';

  @override
  String get debt_sync_bullet1_title => 'OFF の場合 (デフォルト — 合算)';

  @override
  String get debt_sync_bullet1_desc =>
      '友人に貸したお金は総残高に加算され、借りたお金は差し引かれます。ホームと統計の両方に反映されます。';

  @override
  String get debt_sync_bullet2_title => 'ON の場合 (個別管理)';

  @override
  String get debt_sync_bullet2_desc =>
      '借入・貸付は本タブ内のみに留まります。メインウォレット残高や統計には一切影響しません。';

  @override
  String get debt_sync_bullet3_title => 'アカウントに保存';

  @override
  String get debt_sync_bullet3_desc => '設定はアプリの再起動や再インストール後も自動的に保持されます。';

  @override
  String get debt_sync_got_it => '了解';

  @override
  String get debt_status_all => 'すべて';

  @override
  String get debt_status_pending => '未精算';

  @override
  String get debt_status_settled => '精算済み';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return '期日通りに返済 ($date)';
  }

  @override
  String get debt_status_paid_on_time => '期日通りに返済';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return '$days日遅れで返済 ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return '$days日遅れで返済';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return '$date に精算済み';
  }

  @override
  String get debt_status_settled_alone => '精算済み';

  @override
  String get debt_status_due_today => '本日期日！';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日期限超過',
      one: '1日期限超過',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => '明日が期日';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '期日まであと$count日',
      one: '期日まであと1日',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => '友人 (貸付)';

  @override
  String get debt_fallback_friend_borrowed => '友人 (借入)';

  @override
  String debt_given_on_date(String date) {
    return '$date に貸出';
  }

  @override
  String debt_taken_on_date(String date) {
    return '$date に借入';
  }

  @override
  String get debt_repayment_progress => '返済の進捗';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '$percent% • 合計 $total 中 $paid 返済済み';
  }

  @override
  String debt_repay_date(String date) {
    return '返済期日: $date';
  }

  @override
  String get debt_action_remind => '通知';

  @override
  String get debt_action_settle => '精算';

  @override
  String get debt_action_repay => '返済';

  @override
  String get debt_action_reopen => '再開';

  @override
  String get debt_empty_filtered_title => '一致する記録がありません';

  @override
  String get debt_empty_title => '借入・貸付の記録はまだありません';

  @override
  String get debt_empty_filtered_subtitle => '上のフィルター条件を変更してみてください';

  @override
  String get debt_empty_subtitle => '友人への貸出や借入を記録。\n支出・収入への自動連携も標準搭載！';

  @override
  String get debt_empty_show_all => 'すべての記録を表示';

  @override
  String get debt_empty_add_first => '最初の記録を追加';

  @override
  String get debt_tab_lent => '貸付';

  @override
  String get debt_tab_borrowed => '借入';

  @override
  String get debt_sheet_edit_title => '貸借記録を編集';

  @override
  String get debt_sheet_new_lent_title => '新しい貸付記録';

  @override
  String get debt_sheet_new_borrow_title => '新しい借入記録';

  @override
  String get debt_sheet_lent_sub => '後で回収する貸したお金を記録';

  @override
  String get debt_sheet_borrow_sub => '後で返済する借りたお金を記録';

  @override
  String get debt_contact_select_title => '過去の連絡先を選択';

  @override
  String get debt_contact_search_hint => '連絡先名を検索...';

  @override
  String get debt_contact_empty => '連絡先が見つかりません';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '期限間近の記録 $count件',
      one: '期限間近の記録 1件',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => '返済予定日';

  @override
  String get debt_date_lent => '貸出日';

  @override
  String get debt_date_borrowed => '借入日';

  @override
  String get debt_error_enter_valid_amount => '有効な金額を入力してください';

  @override
  String get debt_error_enter_contact => '連絡先名を入力してください';

  @override
  String get debt_snack_updated_offline => '記録をローカルで更新しました！（オンライン時に同期されます）';

  @override
  String get debt_snack_saved_offline => '記録をローカルに保存しました！（オンライン時に同期されます）';

  @override
  String get debt_snack_updated => '記録を更新しました！';

  @override
  String get debt_snack_lent_saved => '貸付記録を保存しました！';

  @override
  String get debt_snack_borrow_saved => '借入記録を保存しました！';

  @override
  String debt_snack_save_failed(String error) {
    return '保存に失敗しました: $error';
  }

  @override
  String get debt_error_enter_amount => '金額を入力';

  @override
  String get debt_error_enter_valid_number => '有効な数値を入力';

  @override
  String get debt_amount_label => '金額';

  @override
  String get debt_contact_hint_lent => '友人や連絡先名';

  @override
  String get debt_contact_hint_borrow => '貸主や連絡先名';

  @override
  String get debt_error_contact_required => '連絡先名は必須です';

  @override
  String get debt_contact_recent_label => '最近:';

  @override
  String get debt_contact_suggestions_label => 'おすすめ:';

  @override
  String debt_contact_more_count(int count) {
    return '他 +$count 件';
  }

  @override
  String get debt_timeline_title => '返済タイムライン';

  @override
  String get debt_timeline_overdue => '期限超過';

  @override
  String debt_timeline_days_remaining(int days) {
    return '残り $days 日';
  }

  @override
  String debt_timeline_in_days(int days) {
    return '$days 日後';
  }

  @override
  String get debt_quick_3_days => '+3日';

  @override
  String get debt_quick_1_week => '+1週間';

  @override
  String get debt_quick_2_weeks => '+2週間';

  @override
  String get debt_quick_1_month => '+1ヶ月';

  @override
  String get debt_urgency_flexible => '柔軟';

  @override
  String get debt_urgency_normal => '標準';

  @override
  String get debt_urgency_strict => '厳格';

  @override
  String get debt_note_hint => 'メモや理由（任意）';

  @override
  String get debt_remind_switch_label => '返済期日に通知する';

  @override
  String get debt_btn_update => '記録を更新';

  @override
  String get debt_btn_save_lent => '貸付記録を保存';

  @override
  String get debt_btn_save_borrow => '借入記録を保存';

  @override
  String debt_reminder_subject(String amount) {
    return 'ご返済のお願い ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return '$name 様\n\nお世話になっております。$date に貸し出しいたしました $amount についてのリマインドです。\nご相談の返済期日は $dueDate となっております。\n\nお時間のある際にお手続きいただけますと幸いです。よろしくお願いいたします！';
  }

  @override
  String debt_snack_share_failed(String error) {
    return '共有画面を開けませんでした: $error';
  }

  @override
  String get debt_settle_title_lent => '貸付金額の精算';

  @override
  String get debt_settle_title_borrow => '返済を記録';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • 残り: $remaining';
  }

  @override
  String get debt_settle_prompt_lent => '返済された金額はいくらですか？';

  @override
  String get debt_settle_prompt_borrow => '返済する金額はいくらですか？';

  @override
  String get debt_settle_full_chip => '全額';

  @override
  String get debt_settle_note_hint => 'メモ（任意: 例 PayPay、現金、分割1回目など）';

  @override
  String get debt_settle_label_settling => '精算中';

  @override
  String get debt_settle_label_fully_settled => '✅ 全額精算済み';

  @override
  String get debt_settle_label_remaining => '残り';

  @override
  String get debt_settle_value_done => '完了！';

  @override
  String get debt_settle_record_as_income => '家計簿に「収入」として記録';

  @override
  String get debt_settle_record_as_expense => '家計簿に「支出」として記録';

  @override
  String get debt_snack_fully_settled => '全額精算完了！';

  @override
  String debt_snack_partial_payment(String amount) {
    return '$amount の一部支払いを記録しました。';
  }

  @override
  String get debt_btn_confirm_full_settlement => '全額精算を確定';

  @override
  String get debt_btn_confirm_full_repayment => '全額返済を確定';

  @override
  String get debt_btn_record_partial_settlement => '一部精算を記録';

  @override
  String get debt_btn_record_partial_repayment => '一部返済を記録';

  @override
  String get debt_snack_reopened => '未精算として再開しました';

  @override
  String get debt_detail_title => '貸借記録の詳細';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • 貸出金';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • 借入金';
  }

  @override
  String get debt_detail_direction_lent => '貸付 (受取待ち)';

  @override
  String get debt_detail_direction_borrowed => '借入 (支払待ち)';

  @override
  String get debt_detail_amount_fully_settled => '全額精算済み';

  @override
  String get debt_detail_amount_remaining => '残高';

  @override
  String get debt_detail_amount_to_receive => '受取待ち金額';

  @override
  String get debt_detail_amount_to_repay => '返済待ち金額';

  @override
  String debt_detail_of_original(String amount) {
    return '（元金 $amount）';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return '返済済み: $amount ($percent%)';
  }

  @override
  String get debt_detail_100_repaid => '100% 返済完了';

  @override
  String debt_detail_left_amount(String amount) {
    return '残り: $amount';
  }

  @override
  String get debt_detail_meta_initiated => '開始日';

  @override
  String debt_detail_repaid_on(String date) {
    return '$date に返済';
  }

  @override
  String get debt_detail_settled => '精算済み';

  @override
  String get debt_detail_due_today => '本日期日';

  @override
  String debt_detail_days_overdue(num days) {
    return '$days 日期限超過';
  }

  @override
  String debt_detail_in_days(num days) {
    return '$days 日後';
  }

  @override
  String get debt_detail_notif_active => '期日プッシュ通知リマインダーが有効です';

  @override
  String get debt_detail_note_label => 'メモ';

  @override
  String debt_detail_history_title(int count) {
    return '精算履歴 ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return '合計: +$amount';
  }

  @override
  String get debt_settlement_note_full => '全額精算';

  @override
  String get debt_settlement_note_partial => '一部支払い';

  @override
  String get debt_btn_record_settlement => '精算を記録';

  @override
  String get debt_btn_record_repayment => '返済を記録';

  @override
  String get debt_btn_send_whatsapp => 'WhatsAppでリマインダーを送信';

  @override
  String get debt_btn_reopen => '未精算に戻す';

  @override
  String get debt_status_due_today_caps => '本日期日';

  @override
  String debt_status_overdue_days_abs(num days) {
    return '$days日期限超過';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return '未精算 • 期日まで $days 日';
  }

  @override
  String get debt_delete_dialog_title => '記録を削除しますか？';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return '$name の貸借記録（$amount）を削除してもよろしいですか？';
  }

  @override
  String get debt_delete_linked_txn => '関連する支出/収入の取引も一緒に削除する';

  @override
  String get debt_snack_deleted => '記録を削除しました';

  @override
  String get offline_banner_offline => 'オフラインです • ローカルで動作中';

  @override
  String get offline_banner_online => 'オンラインに復帰しました • 変更を同期中';

  @override
  String get offline_banner_check => '確認';

  @override
  String get currency_picker_title_existing => '国と通貨を選択';

  @override
  String get currency_picker_title_normal => '国と通貨';

  @override
  String get currency_picker_note_existing =>
      'Buddyは195以上の国と地域に対応しています！通貨記号と自動記録がお住まいの地域の通貨と一致するように国を選択してください。既存の取引金額は変更されません。';

  @override
  String get currency_picker_note_normal =>
      '通貨を変更すると、表示記号と自動追跡ルールのみが更新されます。既存の取引金額は換算されません。';

  @override
  String get currency_picker_search_hint => '国または通貨を検索...';

  @override
  String get currency_picker_select_country => '国を選択';

  @override
  String currency_picker_save(String flag, String code) {
    return '保存 — $flag $code';
  }

  @override
  String get guest_modal_saved_google => 'Googleでアカウントを保存しました！データは保護されています。';

  @override
  String get guest_modal_merged_success => '統合が完了しました！すべてのゲストデータが保存されました。';

  @override
  String get guest_modal_linked_google => 'Googleとアカウントを連携しました！データは保護されています。';

  @override
  String get guest_modal_merged_guest_added =>
      '統合が完了しました！ゲストデータがアカウントに追加されました。';

  @override
  String get guest_modal_created_success => 'アカウントを作成しました！すべてのデータが保存されました。';

  @override
  String get guest_modal_signed_in_merged => 'サインインしました！ゲストの取引がアカウントに統合されました。';

  @override
  String get guest_modal_existing_title => '既存のアカウントが見つかりました';

  @override
  String guest_modal_existing_msg(String email) {
    return '$email のアカウントが既に存在します。すべてのゲスト取引をこのアカウントに統合しますか？';
  }

  @override
  String get guest_modal_btn_merge => 'データを統合';

  @override
  String get guest_modal_account_exists_title => 'アカウントが既に存在します';

  @override
  String guest_modal_account_exists_msg(String email) {
    return '$email のアカウントは既に登録されています。サインインに切り替えてゲストデータを統合しますか？';
  }

  @override
  String get guest_modal_btn_signin_merge => 'サインインして統合';

  @override
  String get guest_modal_header_save => 'アカウントを保存';

  @override
  String get guest_modal_sub_preserve => 'すべての取引を永久に保存します';

  @override
  String get guest_modal_sub_merge => 'ゲストデータを既存のアカウントに統合';

  @override
  String get guest_modal_google_save => 'Googleで保存';

  @override
  String get guest_modal_google_signin => 'Googleでサインイン＆統合';

  @override
  String get guest_modal_divider_save => 'またはメールアドレスで保存';

  @override
  String get guest_modal_divider_signin => 'またはメールアドレスでサインイン';

  @override
  String get guest_modal_btn_save_account => 'アカウントを保存';

  @override
  String get guest_modal_btn_signin_merge_data => 'サインインしてデータを統合';

  @override
  String get guest_modal_loading_saving => 'アカウントを保存中...';

  @override
  String get guest_modal_loading_merging => 'データを統合中...';

  @override
  String get guest_modal_hint_password_create => 'パスワードを作成（6文字以上）';

  @override
  String get guest_modal_hint_password_enter => 'アカウントのパスワードを入力';

  @override
  String get profile_action_loading => 'お待ちください...';

  @override
  String get profile_action_loading_moment => '少々お待ちください...';

  @override
  String get profile_member_recent => '最近';

  @override
  String get profile_section_appearance => '外観';

  @override
  String get profile_section_help => 'ヘルプとサポート';

  @override
  String get profile_rate_playstore => 'Playストアで評価する';

  @override
  String get profile_rate_playstore_sub => 'Buddyを気に入っていただけましたら、レビューをお願いします';

  @override
  String get profile_report_bug => '不具合を報告';

  @override
  String get profile_request_feature => '新機能をリクエスト';

  @override
  String get profile_buy_chai => '開発者にチャイをごちそうする';

  @override
  String get profile_privacy_policy => 'プライバシーポリシー';

  @override
  String get profile_terms => '利用規約';

  @override
  String get profile_section_account => 'アカウント';

  @override
  String get profile_signin_save => 'サインイン / アカウント保存';

  @override
  String get profile_signin_save_sub => 'ゲストデータを永久に保存';

  @override
  String get profile_logout => 'ログアウト';

  @override
  String get profile_delete_account => 'アカウントを削除';

  @override
  String get profile_delete_account_sub => 'データを完全に削除します';

  @override
  String get profile_guest_banner_title => 'ゲストデータを保存';

  @override
  String get profile_guest_banner_sub => 'サインインまたはアカウント作成して永久同期。';

  @override
  String get profile_guest_user => 'ゲストユーザー';

  @override
  String get profile_add_name => '名前を追加';

  @override
  String get profile_guest_signin_badge => 'サインイン';

  @override
  String get profile_guest_tap_save => 'タップしてサインインし、取引を保存';

  @override
  String profile_member_since(String date) {
    return '$date から利用中';
  }

  @override
  String get profile_balance_this_month => '今月の残高';

  @override
  String get profile_income_chip => '収入';

  @override
  String get profile_expenses_chip => '支出';

  @override
  String get profile_stat_top_category => '上位カテゴリ';

  @override
  String get profile_stat_saved => '貯蓄額';

  @override
  String get profile_stat_transactions => '取引数';

  @override
  String get profile_theme_system => 'システム準拠';

  @override
  String get profile_theme_light => 'ライト';

  @override
  String get profile_theme_dark => 'ダーク';

  @override
  String get profile_name_updated => '名前を更新しました';

  @override
  String get profile_edit_name_title => '名前を編集';

  @override
  String get profile_edit_name_sub => 'プロフィールやレポートに表示する名前を入力してください。';

  @override
  String get profile_edit_name_hint => 'お名前';

  @override
  String get profile_btn_cancel => 'キャンセル';

  @override
  String get profile_btn_save => '保存';

  @override
  String get profile_logout_guest_title => 'ゲストとしてログアウトしますか？';

  @override
  String get profile_logout_guest_msg =>
      'すべての取引、カテゴリ、借入・貸付が完全に削除されます。\n\nデータを安全に保管するため、まずアカウントを保存してください！';

  @override
  String get profile_logout_guest_btn_delete => 'ログアウトして削除';

  @override
  String get profile_logout_guest_btn_save => 'まずアカウントを保存';

  @override
  String get profile_logout_title => 'ログアウトしますか？';

  @override
  String get profile_logout_msg => 'データにアクセスするには、再度サインインする必要があります。';

  @override
  String get profile_action_clearing_guest => 'ゲストデータを消去中...';

  @override
  String get profile_action_logging_out => 'ログアウト中...';

  @override
  String get profile_delete_title => 'アカウントを削除しますか？';

  @override
  String get profile_delete_msg => 'アカウントとすべてのデータが完全に削除されます。この操作は取り消せません。';

  @override
  String get profile_delete_btn_confirm => '削除';

  @override
  String get profile_delete_cannot_undo => 'この操作は取り消せません。';

  @override
  String get profile_action_deleting_account => 'アカウントを削除中...';

  @override
  String get profile_delete_success => 'アカウントを正常に削除しました';

  @override
  String get profile_verify_title => '本人確認が必要です';

  @override
  String get profile_verify_msg =>
      'アカウントを削除するには、Googleによる本人確認が必要です。今すぐGoogleで確認しますか？';

  @override
  String get profile_verify_btn_confirm => '確認して削除';

  @override
  String get profile_verify_cancelled => 'アカウントの削除がキャンセルされました。';

  @override
  String get profile_action_verifying_google => '本人確認中...';

  @override
  String get profile_verify_google_cancelled =>
      'Google認証がキャンセルされました。アカウントは削除されていません。';

  @override
  String get profile_action_verifying_pwd => 'パスワードを確認中...';

  @override
  String get profile_verify_pwd_incorrect => 'パスワードが正しくありません。アカウントは削除されませんでした。';

  @override
  String get profile_final_confirm_title => '最終確認';

  @override
  String get profile_final_confirm_prefix => 'アカウントとすべてのデータを完全に消去するには、下に「';

  @override
  String get profile_final_confirm_keyword => 'DELETE';

  @override
  String get profile_final_confirm_suffix => '」と入力してください。';

  @override
  String get profile_final_confirm_btn => 'すべて削除';

  @override
  String get profile_pwd_confirm_title => 'パスワードの確認';

  @override
  String get profile_pwd_confirm_msg => '完全削除を承認するには、アカウントのパスワードを入力してください。';

  @override
  String get profile_pwd_confirm_hint => 'パスワード';

  @override
  String get profile_pwd_confirm_btn => 'アカウントを削除';

  @override
  String profile_snack_error(String error) {
    return 'エラー: $error';
  }

  @override
  String get feedback_err_play_store => 'Google Playストアを開けませんでした';

  @override
  String feedback_info_email_copied(String email) {
    return 'メールアプリが見つかりません。開発者のメールアドレス（$email）をクリップボードにコピーしました！';
  }

  @override
  String support_snack_copied(String url) {
    return 'サポートリンクをクリップボードにコピーしました: $url';
  }

  @override
  String get support_prompt_title => 'Buddyを気に入っていただけましたか？ ☕';

  @override
  String get support_prompt_msg =>
      'Buddyで支出管理を始めて1か月以上が経ちました！ 💛\n\nBuddyは完全無料で広告もありません。もしお金の管理が便利になったと感じていただけたら、アプリの開発継続のためチャイを1杯ごちそうしていただけると嬉しいです！';

  @override
  String get support_prompt_btn_chai => 'チャイをごちそうする ☕';

  @override
  String get support_prompt_btn_rate => 'アプリを評価 / フィードバック';

  @override
  String get support_prompt_btn_later => '後で';

  @override
  String legal_err_cannot_open(String label) {
    return '$label を開けませんでした';
  }

  @override
  String legal_err_opening(String label, String error) {
    return '$label の読み込みエラー: $error';
  }

  @override
  String get nav_home => 'ホーム';

  @override
  String get nav_stats => '統計';

  @override
  String get nav_debts => '借入・貸付';

  @override
  String get nav_profile => 'プロフィール';

  @override
  String csv_import_err_prefix(String error) {
    return 'インポートエラー: $error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return 'インポートに失敗しました: $message';
  }

  @override
  String get csv_import_btn_keep_saved => '保存したままにする';

  @override
  String get csv_import_btn_undo_now => '今すぐ取り消す';

  @override
  String csv_import_undo_failed(String error) {
    return '取り消しに失敗しました: $error';
  }

  @override
  String get csv_import_no_categories_type => 'この種別のカテゴリが見つかりません';

  @override
  String get settings_btn_enable => '有効にする';

  @override
  String get notif_action_yes => '✅ はい、追加';

  @override
  String get notif_action_no => '❌ いいえ、無視';

  @override
  String notif_duplicate_big_text(int count) {
    return '過去24時間に $count 件の類似した取引が見つかりました。\n\nこの取引を追加するには「はい」、無視するには「いいえ」をタップしてください。';
  }

  @override
  String get notif_duplicate_big_title => '⚠️ 重複の可能性';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ 重複した取引ですか？';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) - $count 件の類似取引';
  }

  @override
  String get notif_added_big_text => '取引が家計簿に自動追加されました。';

  @override
  String get notif_added_title => '✅ 取引を追加しました';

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
    return '📅 予定: $person への請求 $amount';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 予定: $person への返済 $amount';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return '$person は2日後に $amount を返済する予定です。リマインダーを送信してもよいでしょう！';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return '$person への $amount の返済期日まであと2日です。準備をしておきましょう！';
  }

  @override
  String get notif_debt_advance_summary => '期日まであと2日';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 本日期日: $person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 本日期日: $person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return '$person から $amount の返済期日は本日です。タップして詳細を確認！';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return '本日は $person への $amount の返済期日です。';
  }

  @override
  String get notif_debt_due_summary_lend => '貸付金の返済期日';

  @override
  String get notif_debt_due_summary_borrow => '借入金の返済期日';

  @override
  String csv_export_err_prefix(String error) {
    return 'エクスポートエラー: $error';
  }

  @override
  String get settings_snack_enable_buddy => '通知へのアクセス設定で「Buddy」を有効にしてからお戻りください';

  @override
  String get pdf_receipt_income => '収入領収書';

  @override
  String get pdf_receipt_expense => '支出領収書';

  @override
  String pdf_receipt_number(String shortId) {
    return '領収書番号 #$shortId';
  }

  @override
  String get pdf_receipt_total_income => '受取収入合計';

  @override
  String get pdf_receipt_total_expense => '支払金額合計';

  @override
  String get pdf_receipt_verified => '[OK] 認証済み・Buddyに記録完了';

  @override
  String get pdf_receipt_specs => '取引明細情報';

  @override
  String get pdf_col_category => 'カテゴリ';

  @override
  String get pdf_col_type => '取引種別';

  @override
  String get pdf_col_date => '記録日';

  @override
  String get pdf_col_time => '記録時刻';

  @override
  String get pdf_col_entry_method => '入力方法';

  @override
  String get pdf_col_reference => '内部参照番号';

  @override
  String get pdf_notes_remarks => '備考・メモ';

  @override
  String get pdf_kpi_total_income => '総収入';

  @override
  String get pdf_kpi_total_expense => '総支出';

  @override
  String get pdf_kpi_net_balance => '差引残高';

  @override
  String get pdf_kpi_savings_rate => '貯蓄率';

  @override
  String pdf_itemized_log(int count) {
    return '取引明細ログ ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return '$page / $total ページ';
  }

  @override
  String get lang_picker_footer_note => '一部の翻訳は機械翻訳を使用しています。';

  @override
  String get nav_home_short => 'ホーム';

  @override
  String get nav_stats_short => '統計';

  @override
  String get nav_debts_short => '借入・貸付';

  @override
  String get nav_profile_short => 'プロフィール';

  @override
  String get home_tab_balance_short => '残高';

  @override
  String get home_tab_income_short => '収入';

  @override
  String get home_tab_expense_short => '支出';

  @override
  String get type_income_short => '収入';

  @override
  String get type_expense_short => '支出';

  @override
  String get debt_tab_to_receive_short => '受取待ち';

  @override
  String get debt_tab_to_pay_short => '支払待ち';

  @override
  String get debt_tab_lent_short => '貸付';

  @override
  String get debt_tab_borrowed_short => '借入';

  @override
  String get debt_status_all_short => 'すべて';

  @override
  String get debt_status_pending_short => '未精算';

  @override
  String get debt_status_settled_short => '精算済み';

  @override
  String get debt_urgency_flexible_short => '柔軟';

  @override
  String get debt_urgency_normal_short => '標準';

  @override
  String get debt_urgency_strict_short => '厳格';

  @override
  String get common_save_short => '保存';

  @override
  String get common_cancel_short => 'キャンセル';

  @override
  String get common_done_short => '完了';

  @override
  String get txn_save_expense_short => '支出を保存';

  @override
  String get txn_save_income_short => '収入を保存';

  @override
  String get cat_save_button_short => 'カテゴリを保存';

  @override
  String get debt_btn_save_lent_short => '貸付記録を保存';

  @override
  String get debt_btn_save_borrow_short => '借入記録を保存';

  @override
  String get debt_btn_record_settlement_short => '精算を記録';

  @override
  String get guest_modal_google_save_short => 'Googleで保存';

  @override
  String get guest_modal_btn_save_account_short => 'アカウントを保存';

  @override
  String get filtered_toggle_today_short => '今日';

  @override
  String get filtered_toggle_this_month_short => '今月';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return '$total行を読み込み: $ready件準備完了、$duplicates件重複、$errors件エラー、$skipped件スキップ';
  }

  @override
  String get csv_import_reconciliation_tap_hint => 'タップしてスキップされた行と理由を表示';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return 'スキップされた行 ($count)';
  }

  @override
  String get csv_import_skipped_blank => '空行';

  @override
  String get csv_import_skipped_summary => '集計または合計行';

  @override
  String get csv_import_skipped_header => '重複したヘッダー行';

  @override
  String get csv_import_skipped_preamble => '明細ヘッダー行';

  @override
  String get csv_import_skipped_transfer => '振替 (既定で除外)';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count行にカテゴリがないため Other として取り込まれます',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button => 'エラー行を保存';

  @override
  String get csv_import_save_rejected_button_short => 'エラー行保存';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return '$count件のエラー行をダウンロードに $fileName として保存しました';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return 'これら$count行を支出として扱う';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return '$count件を支出にする';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return 'これら$count行を収入として扱う';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return '$count件を収入にする';
  }

  @override
  String get csv_import_no_transactions_found => 'このファイルに取引が見つかりません。';

  @override
  String get csv_import_unclosed_quote_banner =>
      '閉じられていない引用符が検出されました。取り込む前にエラー一覧を確認してください。';

  @override
  String get csv_import_intro_title => '取引をインポート';

  @override
  String get csv_import_intro_body =>
      '銀行やアプリのCSV、Buddyのエクスポートに対応しています。Excelファイルは先にCSV形式で保存してください。';

  @override
  String get csv_import_choose_file_btn => 'ファイルを選択';

  @override
  String get csv_import_download_sample_btn => 'サンプルファイルを保存';

  @override
  String csv_import_sample_saved(String fileName) {
    return 'サンプルを $fileName に保存しました';
  }

  @override
  String get csv_import_reading_file => 'ファイルを読み込み中…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の取引が見つかりました',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => '準備完了';

  @override
  String get csv_import_status_attention => '要確認';

  @override
  String get csv_import_status_attention_short => '確認';

  @override
  String get csv_import_status_skipped => 'スキップ';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return '検出: $delimiter、$dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => 'カンマ区切り';

  @override
  String get csv_import_delimiter_word_semicolon => 'セミコロン区切り';

  @override
  String get csv_import_delimiter_word_tab => 'タブ区切り';

  @override
  String get csv_import_delimiter_word_pipe => 'パイプ区切り';

  @override
  String get csv_import_date_word_dmy => '日/月/年';

  @override
  String get csv_import_date_word_mdy => '月/日/年';

  @override
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  ) {
    return '$sample は $currentDate として読み込まれました。$alternateDate に切り替えますか？';
  }

  @override
  String get csv_import_switch_btn => '切り替える';

  @override
  String get csv_import_keep_btn => 'そのままにする';

  @override
  String get csv_import_encoding_tie_question =>
      '文字コードが一致しました。正しく読めるものを選択してください：';

  @override
  String get csv_import_match_title => '列を割り当てる';

  @override
  String get csv_import_match_subtitle => 'ファイル内の各列の内容を選択してください。';

  @override
  String get csv_import_match_continue => 'サマリーへ進む';

  @override
  String csv_import_sample_values_label(String examples) {
    return '例: $examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return 'これは $role';
  }

  @override
  String get csv_import_preview_top_title => '取引プレビュー';

  @override
  String get csv_import_see_all => 'すべて表示';

  @override
  String get csv_import_filter_all => 'すべて';

  @override
  String get csv_import_zero_disabled_reason => 'インポート可能な取引がありません';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個の新しいカテゴリを作成します',
      zero: '全カテゴリ一致',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other => '未一致をすべて「その他」に';

  @override
  String get csv_import_put_all_other_short => 'すべてその他';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件は登録済みのためスキップ',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => '取引を見る';

  @override
  String get csv_import_overflow_not_right => 'うまく読めませんか？';

  @override
  String get csv_import_advanced_title => '詳細設定';

  @override
  String get csv_import_fix_everything => '可能な問題をすべて自動修正';

  @override
  String get csv_import_fix_everything_short => 'すべて修正';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: '$fixed件の問題を修正しました',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の行の種類が不明です',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc => '支出・収入・スキップから選択してください。';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の収入行がマイナス金額です',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc => 'マイナスの収入は通常、支出や返金処理です。';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の行の日付が無効または空です',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc => '日付を指定するか、前の行の日付をコピーまたはスキップします。';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の行の金額が無効または0です',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc =>
      '金額は自動推測できません。タップして編集するかスキップしてください。';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の行に余分な列があります',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc => 'メモ内のカンマが原因の場合が多いです。';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の行に閉じられていない引用符があります',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc => '引用符が閉じられていないと複数行が連結されます。';

  @override
  String get csv_import_action_expense => '支出';

  @override
  String get csv_import_action_income => '収入';

  @override
  String get csv_import_action_skip_these => 'スキップ';

  @override
  String get csv_import_action_treat_expense => '支出として扱う';

  @override
  String get csv_import_action_pick_date => 'すべてに日付を指定';

  @override
  String get csv_import_action_prev_date => '前の有効な日付を使う';

  @override
  String get csv_import_action_merge_note => '余分な文字をメモに結合';

  @override
  String get csv_import_action_skip_damaged => '破損部分をスキップ';

  @override
  String get csv_import_action_cancel_file => '中止してファイルを直す';

  @override
  String get csv_import_action_keep_skipped => 'スキップのまま';

  @override
  String get csv_import_action_as_expense => '支出として取り込む';

  @override
  String get csv_import_action_as_income => '収入として取り込む';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の小さな調整',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '取引以外の$count行を除外',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => '行を編集';

  @override
  String get csv_import_edit_save_include => '保存して含める';

  @override
  String get csv_import_edit_amount_error => '0より大きい金額を入力してください';

  @override
  String get csv_import_sample_rows_hint => '行をタップして編集できます';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '前回のインポート: $count件 ($date)',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の変更が同期待ち',
      one: '1件の変更が同期待ち',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count件同期待ち';
  }

  @override
  String get auth_pending_sync_title => '未同期の変更';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の変更がまだ同期されていません。ログアウトすると失われる可能性があります。',
      one: '1件の変更がまだ同期されていません。ログアウトすると失われる可能性があります。',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => '待つ';

  @override
  String get auth_pending_sync_sign_out_anyway => 'このままログアウト';

  @override
  String get auth_pending_sync_delete_anyway => 'このまま続行';

  @override
  String get draft_restored_hint => '下書きを復元しました';

  @override
  String get draft_discard_btn => '破棄';

  @override
  String import_interrupted_title(int saved, int total) {
    return 'インポートが中断されました: $total件中$saved件を保存済み';
  }

  @override
  String get import_interrupted_continue => '続行';

  @override
  String get import_interrupted_undo => '元に戻す';

  @override
  String get import_interrupted_keep => '保存済みのみ保持';

  @override
  String get import_limit_disabled_msg => 'CSVインポートは現在一時停止中です。しばらくしてからお試しください。';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return '次のインポートまであと$seconds秒お待ちください。';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return '本日のインポート上限（$used/$limit行）に達しました。明日用に保留として保存しますか？';
  }

  @override
  String get import_limit_over_cap_title => 'インポートを分割';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return '今インポートできるのは$total件中$allowed件です（本日 $used/$dailyCap 使用済み）。$allowed件を今すぐインポートし、残り$remaining件を保留にしますか？';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return '今すぐ$count件をインポート';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return '保留に保存 ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return '本日の残りインポート枠: $remaining / $limit';
  }

  @override
  String settings_pending_import_title(int count) {
    return '保留中のCSVインポート ($count)';
  }

  @override
  String get settings_pending_import_subtitle => 'タップして再開または破棄します';

  @override
  String get settings_pending_import_resume => 'インポートを再開';

  @override
  String get settings_pending_import_discard => '破棄';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return '再エクスポートまで$seconds秒お待ちください。';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return '$deleted件を削除しました（$remaining件は削除できませんでした — もう一度「元に戻す」を押して再試行）。';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return 'クラウド書き込み上限に達しました。$saved件を保存し、残りはローカルに安全に保持されています。';
  }

  @override
  String get windowed_loading_older_transactions => '過去の取引を読み込み中...';

  @override
  String get windowed_load_older_error => '過去の取引を読み込めませんでした。';

  @override
  String get windowed_retry_btn => '再試行';

  @override
  String get windowed_search_older_btn => '過去の取引を検索';

  @override
  String get windowed_search_older_desc => '最近の期間より前の取引を読み込みます。';

  @override
  String get windowed_full_export_warn_title => 'すべての履歴をエクスポートしますか？';

  @override
  String get windowed_full_export_warn_body =>
      '最近の期間外の過去の取引を一度読み込み、この端末にキャッシュします。';

  @override
  String get windowed_full_export_confirm_btn => 'すべてエクスポート';
}
