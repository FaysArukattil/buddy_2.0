// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => '保存';

  @override
  String get common_cancel => '取消';

  @override
  String get common_delete => '删除';

  @override
  String get common_edit => '编辑';

  @override
  String get common_done => '完成';

  @override
  String get common_ok => '确定';

  @override
  String get common_close => '关闭';

  @override
  String get common_add => '添加';

  @override
  String get common_back => '返回';

  @override
  String get common_loading => '加载中…';

  @override
  String get common_error => '出了点问题，请重试。';

  @override
  String get common_retry => '重试';

  @override
  String get common_confirm => '确认';

  @override
  String get lang_picker_title => '选择语言';

  @override
  String get lang_picker_subtitle => '您可以随时在“设置”中更改。';

  @override
  String get lang_picker_continue => '继续';

  @override
  String get settings_language => '语言';

  @override
  String get settings_language_subtitle => '选择应用显示语言';

  @override
  String get settings_title => '设置';

  @override
  String get settings_subtitle => '个性化配置 Buddy';

  @override
  String get settings_chip_autodetect => '自动识别';

  @override
  String get settings_chip_on => '开启';

  @override
  String get settings_chip_off => '关闭';

  @override
  String get settings_chip_theme => '主题';

  @override
  String get settings_section_appearance => '外观';

  @override
  String get settings_section_currency_region => '货币与地区';

  @override
  String get settings_country_currency_title => '国家/地区与货币';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol （仅显示 — 金额不会被转换）';
  }

  @override
  String get settings_non_india_tip_active =>
      '如需自动记账，请在银行应用中开启交易通知。Buddy 将自动识别。';

  @override
  String get settings_non_india_tip_pending =>
      '自动识别功能正在逐步面向您所在的国家/地区推出。目前请手动添加交易 — 准备就绪后将自动激活。';

  @override
  String get settings_section_home_balance => '首页结余';

  @override
  String get settings_home_balance_debts_title => '包含借入与借出';

  @override
  String get settings_home_balance_debts_sub_on => '借贷金额计入您的总结余';

  @override
  String get settings_home_balance_debts_sub_off => '借贷金额单独跟踪';

  @override
  String get settings_section_smart_tracking => '智能记账';

  @override
  String get settings_smart_tracking_title => '监听银行通知';

  @override
  String get settings_smart_tracking_subtitle => '自动记录到账与支出交易';

  @override
  String get settings_battery_optimization_title => '忽略电池优化';

  @override
  String get settings_battery_optimization_subtitle => '保持后台运行以确保护航识别';

  @override
  String get settings_autostart_title => '允许自启动权限';

  @override
  String get settings_autostart_subtitle => 'vivo、小米、OPPO 和三星等设备需要此设置';

  @override
  String get settings_snack_auto_detect_enabled => '自动记账已开启！';

  @override
  String get settings_snack_auto_detect_disabled => '自动记账已关闭';

  @override
  String settings_snack_error_toggle(String error) {
    return '错误：$error';
  }

  @override
  String get settings_section_data => '数据管理';

  @override
  String get settings_clear_today_title => '清除今日数据';

  @override
  String get settings_clear_today_subtitle => '仅删除今天记录的交易';

  @override
  String get settings_clear_today_dialog_title => '清除今日数据？';

  @override
  String get settings_clear_today_dialog_msg => '这将删除今天的所有交易记录。此操作无法撤销。';

  @override
  String settings_snack_deleted_today(int count) {
    return '已删除今天的 $count 笔交易';
  }

  @override
  String get settings_clear_month_title => '清除本月数据';

  @override
  String get settings_clear_month_subtitle => '删除本月记录的所有交易';

  @override
  String get settings_clear_month_dialog_title => '清除本月数据？';

  @override
  String get settings_clear_month_dialog_msg => '这将删除本月的所有交易记录。此操作无法撤销。';

  @override
  String settings_snack_deleted_month(int count) {
    return '已删除本月的 $count 笔交易';
  }

  @override
  String get settings_clear_all_title => '清除所有数据';

  @override
  String get settings_clear_all_subtitle => '永久抹除所有交易记录';

  @override
  String get settings_clear_all_dialog_title => '清除所有数据？';

  @override
  String get settings_clear_all_dialog_msg => '这将永久删除所有交易记录。此操作无法撤销。';

  @override
  String get settings_snack_all_data_cleared => '所有数据已清除';

  @override
  String settings_undo_import_failed(String error) {
    return '撤销失败：$error';
  }

  @override
  String get settings_section_help_support => '帮助与支持';

  @override
  String get settings_rate_play_title => '在 Google Play 评分';

  @override
  String get settings_rate_play_subtitle => '在 Play 商店留下您的评价与打分';

  @override
  String get settings_report_bug_title => '报告错误';

  @override
  String get settings_report_bug_subtitle => '直接向开发者发送诊断反馈';

  @override
  String get settings_request_feature_title => '功能建议';

  @override
  String get settings_request_feature_subtitle => '分享您的想法，让 Buddy 变得更好';

  @override
  String get settings_buy_chai_title => '请开发者喝杯茶 ☕';

  @override
  String get settings_buy_chai_subtitle => '支持 Buddy 的持续开发';

  @override
  String get settings_privacy_policy_title => '隐私政策';

  @override
  String get settings_privacy_policy_subtitle => '了解 Buddy 如何保护您的数据和通知';

  @override
  String get settings_terms_title => '服务条款';

  @override
  String get settings_terms_subtitle => '应用使用条款与条件';

  @override
  String get settings_section_account => '账户';

  @override
  String get settings_save_account_title => '登录 / 保存账户';

  @override
  String get settings_save_account_subtitle => '永久保留您的所有访客数据';

  @override
  String get settings_sign_out_title => '退出登录';

  @override
  String get settings_sign_out_subtitle => '安全退出您的账户';

  @override
  String get settings_delete_account_title => '注销账户';

  @override
  String get settings_delete_account_subtitle => '永久删除账户和云端数据';

  @override
  String get settings_action_msg_wait => '请稍候...';

  @override
  String get settings_action_msg_wait_moment => '请稍候片刻...';

  @override
  String get settings_logout_dialog_title => '退出登录？';

  @override
  String get settings_logout_dialog_msg => '您需要重新登录才能访问数据。';

  @override
  String get settings_btn_logout => '退出登录';

  @override
  String get settings_action_msg_logging_out => '正在退出登录...';

  @override
  String get settings_delete_account_dialog_title => '注销账户？';

  @override
  String get settings_delete_account_dialog_msg =>
      '这将永久删除您的账户及其所有数据（交易、分类、借贷、设置）。此操作无法撤销。';

  @override
  String get settings_action_msg_deleting => '正在注销账户...';

  @override
  String get settings_snack_account_deleted => '账户已成功注销';

  @override
  String get settings_reauth_dialog_title => '需要身份验证';

  @override
  String get settings_reauth_dialog_msg =>
      'Google 要求进行身份验证以注销账户。您想现在使用 Google 进行验证吗？';

  @override
  String get settings_btn_verify_delete => '验证并注销';

  @override
  String get settings_snack_deletion_cancelled => '账户注销已取消。';

  @override
  String get settings_action_msg_verifying_identity => '正在验证身份...';

  @override
  String get settings_snack_google_cancelled => 'Google 验证已取消。账户未删除。';

  @override
  String get settings_action_msg_verifying_password => '正在验证密码...';

  @override
  String get settings_snack_incorrect_password => '密码错误。账户未删除。';

  @override
  String get settings_btn_cancel => '取消';

  @override
  String get settings_btn_delete => '删除';

  @override
  String get settings_btn_confirm => '确认';

  @override
  String get settings_type_delete_title => '最终确认';

  @override
  String get settings_type_delete_prefix => '输入 ';

  @override
  String get settings_type_delete_keyword => 'DELETE';

  @override
  String get settings_type_delete_suffix => ' 以永久注销您的账户和所有数据。';

  @override
  String get settings_type_delete_hint => 'DELETE';

  @override
  String get settings_btn_delete_forever => '永久删除';

  @override
  String get settings_password_dialog_title => '重新输入密码';

  @override
  String get settings_password_dialog_msg => '出于安全考虑，请重新输入密码以确认注销账户。';

  @override
  String get settings_password_dialog_hint => '密码';

  @override
  String settings_footer_version(String version) {
    return 'Buddy $version';
  }

  @override
  String get settings_footer_tagline => '专为轻松个人记账而打造';

  @override
  String get settings_export_csv => '导出 CSV';

  @override
  String get settings_export_csv_subtitle => '将交易导出为 RFC-4180 标准 CSV 文件';

  @override
  String get csv_export_title => '导出 CSV';

  @override
  String get csv_export_range_all => '全部时间';

  @override
  String get csv_export_range_this_month => '本月';

  @override
  String get csv_export_range_custom => '自定义日期范围';

  @override
  String get csv_export_select_range => '选择日期范围';

  @override
  String get csv_export_empty => '未找到可导出的交易';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已导出 $count 笔交易',
      one: '已导出 1 笔交易',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject => 'Buddy 交易记录导出';

  @override
  String csv_export_share_text(int count) {
    return '从 Buddy 导出了 $count 笔交易';
  }

  @override
  String get csv_export_saved_title => '已保存至下载目录';

  @override
  String csv_export_saved_message(String fileName) {
    return '已作为 $fileName 保存至下载目录';
  }

  @override
  String get common_share => '分享';

  @override
  String get settings_import_csv => '导入 CSV 文件';

  @override
  String get settings_import_csv_subtitle => '从 CSV 文件导入交易记录';

  @override
  String get csv_import_title => '导入 CSV';

  @override
  String get csv_import_empty_file => '所选文件为空。';

  @override
  String get csv_excel_file_unsupported =>
      '这是 Excel 文件。请在表格软件中将其“另存为 CSV”，然后再进行导入。';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return '文件包含 $count 行，超过了 $max 行的安全上限。';
  }

  @override
  String get csv_import_format => '格式';

  @override
  String get csv_import_encoding => '编码';

  @override
  String get csv_import_delimiter => '分隔符';

  @override
  String get csv_import_date_format => '日期格式';

  @override
  String get csv_import_format_autodetect => '自动识别';

  @override
  String get csv_import_format_buddy => 'Buddy 导出文件';

  @override
  String get csv_import_format_other => '其他 CSV 文件';

  @override
  String get csv_import_format_generic => '其他 CSV 文件';

  @override
  String get csv_import_delimiter_comma => '逗号 (,)';

  @override
  String get csv_import_delimiter_semicolon => '分号 (;)';

  @override
  String get csv_import_delimiter_tab => '制表符 (Tab)';

  @override
  String get csv_import_delimiter_pipe => '竖线 (|)';

  @override
  String get csv_import_date_auto => '自动';

  @override
  String get csv_import_date_day_first => '日/月/年 (DD/MM/YYYY)';

  @override
  String get csv_import_date_month_first => '月/日/年 (MM/DD/YYYY)';

  @override
  String get csv_import_encoding_utf8 => 'UTF-8';

  @override
  String get csv_import_encoding_windows1256 => 'Windows-1256 (阿拉伯语)';

  @override
  String get csv_import_encoding_windows1252 => 'Windows-1252 (西欧)';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条就绪',
      one: '1 条就绪',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条重复',
      one: '1 条重复',
    );
    return '$_temp0';
  }

  @override
  String csv_import_errors_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个错误',
      one: '1 个错误',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已跳过 $count 笔转账',
      one: '已跳过 1 笔转账',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return '跳过的重复记录 ($count)';
  }

  @override
  String get csv_import_duplicates_toggle => '仍旧导入重复项';

  @override
  String csv_import_transfers_title(int count) {
    return '跳过的转账记录 ($count)';
  }

  @override
  String get csv_import_transfers_toggle => '仍旧导入转账项';

  @override
  String csv_import_errors_title(int count) {
    return '包含错误的行 ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return '预览（显示共 $total 行中的前 $shown 行）';
  }

  @override
  String get csv_import_category_mapping_title => '分类映射';

  @override
  String get csv_import_category_mapping_button => '映射分类';

  @override
  String get csv_import_category_mapping_subtitle => '将源分类映射到 Buddy 分类';

  @override
  String get csv_import_column_mapping_title => '列映射';

  @override
  String get csv_import_change_columns_button => '更改对应列';

  @override
  String get csv_import_column_col_date => '日期';

  @override
  String get csv_import_column_col_time => '时间';

  @override
  String get csv_import_column_col_amount => '金额';

  @override
  String get csv_import_column_col_income => '收入金额';

  @override
  String get csv_import_column_col_expense => '支出金额';

  @override
  String get csv_import_column_col_type => '类型';

  @override
  String get csv_import_column_col_category => '分类';

  @override
  String get csv_import_column_col_note => '备注';

  @override
  String get csv_import_column_col_wallet => '钱包 / 账户（忽略）';

  @override
  String get csv_import_column_col_currency => '货币（忽略）';

  @override
  String get csv_import_column_col_ignore => '忽略';

  @override
  String get csv_import_column_apply => '应用列映射';

  @override
  String get csv_import_column_required_error => '请选择日期和金额列（或单独的收入/支出列）';

  @override
  String csv_import_writes_count(int count) {
    return '待写入笔数：$count';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 笔交易',
      one: '1 笔交易',
    );
    return '导入 $_temp0';
  }

  @override
  String get csv_import_preview_mode_notice => '导入预览模式（阶段 B2）。尚未写入任何数据。';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return '此文件包含 $count 个钱包/账户。所有交易都将合并导入到您的单一 Buddy 账户中。';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return '此文件包含 $count 种货币。所有交易都将按您当前的货币导入。';
  }

  @override
  String csv_import_row_number(int number) {
    return '第 $number 行';
  }

  @override
  String get csv_import_cat_mapping_expense_section => '支出分类';

  @override
  String get csv_import_cat_mapping_income_section => '收入分类';

  @override
  String csv_import_cat_create_new(String name) {
    return '创建新分类“$name”';
  }

  @override
  String get csv_import_cat_status_exact => '精确匹配';

  @override
  String get csv_import_cat_status_alias => '已匹配';

  @override
  String get csv_import_cat_status_unmatched => '未匹配';

  @override
  String get settings_undo_import => '撤销导入';

  @override
  String get settings_undo_import_subtitle => '回滚最近的 CSV 导入并移除导入的交易';

  @override
  String get csv_import_progress_title => '正在导入交易';

  @override
  String csv_import_progress_status(int completed, int total) {
    return '正在导入共 $total 笔交易中的第 $completed 笔...';
  }

  @override
  String get csv_import_progress_offline => '已保存在此设备上，将在恢复网络时同步';

  @override
  String get csv_import_cancel_button => '取消';

  @override
  String get csv_import_cancel_confirm_title => '取消导入？';

  @override
  String get csv_import_cancel_confirm_message =>
      '确定要停止导入吗？已保存的交易将保留在账户中，您也可以稍后撤销。';

  @override
  String get csv_import_cancel_confirm_yes => '取消导入';

  @override
  String get csv_import_cancel_confirm_no => '继续导入';

  @override
  String get csv_import_success_title => '导入完成';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 笔交易',
      one: '1 笔交易',
    );
    return '已成功导入 $_temp0';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已在本地保存 $count 笔交易。将在恢复网络时同步。',
      one: '已在本地保存 1 笔交易。将在恢复网络时同步。',
    );
    return '$_temp0';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已保存 $count 笔交易。',
      one: '已保存 1 笔交易。',
    );
    return '导入已取消。$_temp0';
  }

  @override
  String get csv_import_undo_action => '撤销';

  @override
  String get csv_import_undo_title => '撤销导入';

  @override
  String get csv_import_undo_confirm_title => '删除导入的交易？';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return '确定要删除在 $date 导入的 $count 笔交易吗？对它们所做的任何修改也将被永久删除。';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return '同时删除在此次导入中创建的未使用的分类 ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 笔导入的交易',
      one: '1 笔导入的交易',
    );
    return '已成功删除 $_temp0';
  }

  @override
  String get csv_import_undo_already_undone => '该批次导入已被撤销';

  @override
  String get csv_import_no_batches_to_undo => '近期没有可撤销的导入记录';

  @override
  String get csv_import_select_batch_to_undo => '选择要撤销的导入批次';

  @override
  String get csv_import_quota_warning => '大批量导入可能会消耗较多每日 Firebase 配额';

  @override
  String get common_skip => '跳过';

  @override
  String get common_continue => '继续';

  @override
  String get common_now => '刚刚';

  @override
  String get common_just_now => '刚刚';

  @override
  String get common_not_now => '暂不';

  @override
  String get auth_already_have_account => '已有账户？  ';

  @override
  String get auth_sign_in => '登录';

  @override
  String get onboarding_step0_headline => '选择语言';

  @override
  String get onboarding_step0_body => '您可以随时在“设置”中更改。';

  @override
  String get onboarding_step1_headline => '您身在何处？\n选择您的货币。';

  @override
  String get onboarding_step1_body => '自动记账和货币符号将专为您的国家/地区进行优化适配。';

  @override
  String get onboarding_step2_headline => '开销花费，\n自动记录。';

  @override
  String get onboarding_step2_body => '照常使用任何银行卡或电子钱包支付。Buddy 自动识别支付提醒并为您记账。';

  @override
  String get onboarding_step3_headline => '绝不读取\n您的验证码。';

  @override
  String get onboarding_step3_body => '通知仅在手机本地智能过滤。银行验证码和私人聊天内容一律忽略。';

  @override
  String onboarding_step4_headline(String symbol) {
    return '全套专业功能，\n永久 ${symbol}0。';
  }

  @override
  String get onboarding_step4_body => '热力图、分类深度分析以及好友借贷记账从第一天起全部开放。';

  @override
  String get onboarding_step4_cta => '开始免费记账';

  @override
  String get onboarding_footer_free_forever => '永久免费 • 无广告 • 隐私优先';

  @override
  String get onboarding_permission_title => '允许通知使用权';

  @override
  String get onboarding_permission_body =>
      'Buddy 读取手机上的银行和支付通知以自动为您记录开销。验证码和私人聊天会被忽略，您可以随时在“设置”中将其关闭。';

  @override
  String get onboarding_permission_allow => '允许并继续';

  @override
  String get onboarding_stage_bank_alert => '银行通知';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return '通过 $channel 向 $merchant 支付了 $amount';
  }

  @override
  String get onboarding_categorized_and_logged => '已自动分类并记录';

  @override
  String get onboarding_reading_alert => '正在识别通知…';

  @override
  String get onboarding_filter_active_title => '本地隐私过滤已启用';

  @override
  String get onboarding_filter_active_subtitle => '仅使用支付通知，绝不触碰其他任何内容。';

  @override
  String get onboarding_sample_otp_title => '您的登录验证码是 482910';

  @override
  String get onboarding_sample_otp_sub => '验证码与密码短信';

  @override
  String get onboarding_badge_ignored => '已忽略';

  @override
  String get onboarding_sample_chat_title => '嗨，中午一起吃饭吗？';

  @override
  String get onboarding_sample_chat_sub => '私人聊天';

  @override
  String get onboarding_sample_bank_sub => '已核验的银行交易通知';

  @override
  String get onboarding_badge_logged => '已记录';

  @override
  String get onboarding_tab_heatmaps => '热力图';

  @override
  String get onboarding_tab_borrow_lend => '借贷记账';

  @override
  String get onboarding_tab_categories => '分类';

  @override
  String onboarding_heatmap_title(String month) {
    return '$month 支出热力图';
  }

  @override
  String get onboarding_heatmap_daily_avg => '日均';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return '峰值 ($monthShort 5日)';
  }

  @override
  String get onboarding_debt_tracker_title => '借贷记账管理';

  @override
  String get onboarding_sample_debt_sub => '借出 • 聚餐账单AA分摊';

  @override
  String get onboarding_sample_debt_due => '3 天后到期';

  @override
  String get onboarding_sample_debt_settle => '一键结清';

  @override
  String get onboarding_top_categories_title => '主要支出分类';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return '共计 $symbol$amount';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return '占总计 $pct% • $count 笔交易';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return '永久 ${symbol}0';
  }

  @override
  String get onboarding_no_subscriptions => '无订阅 • 无广告';

  @override
  String get onboarding_pro_unlocked => '所有专业功能从第一天起免费解锁。';

  @override
  String get onboarding_country_title => '您身在何处？\n选择您的货币。';

  @override
  String get onboarding_country_search_hint => '搜索 195+ 个国家/地区或货币...';

  @override
  String get onboarding_country_no_match => '未找到匹配的国家/地区';

  @override
  String get onboarding_country_no_match_hint => '点击上方标签中的“其他”或检查拼写';

  @override
  String onboarding_country_private_badge(String symbol) {
    return '100% 隐私 • 无需银行登录 • 永久 ${symbol}0';
  }

  @override
  String get onboarding_pride_title_in => '专为印度深度优化 🇮🇳';

  @override
  String get onboarding_pride_title_ae => '专为阿联酋深度优化 🇦🇪';

  @override
  String get onboarding_pride_title_us => '专为美国量身打造 🇺🇸';

  @override
  String get onboarding_pride_title_gb => '专为英国深度优化 🇬🇧';

  @override
  String get onboarding_pride_title_sa => '专为沙特阿拉伯打造 🇸🇦';

  @override
  String get onboarding_pride_title_ca => '专为加拿大深度优化 🇨🇦';

  @override
  String get onboarding_pride_title_au => '专为澳大利亚深度优化 🇦🇺';

  @override
  String get onboarding_pride_title_sg => '专为新加坡深度优化 🇸🇬';

  @override
  String get onboarding_pride_title_pk => '专为巴基斯坦深度优化 🇵🇰';

  @override
  String get onboarding_pride_title_bd => '专为孟加拉国深度优化 🇧🇩';

  @override
  String get onboarding_pride_title_ng => '专为尼日利亚深度优化 🇳🇬';

  @override
  String get onboarding_pride_title_ke => '专为肯尼亚深度优化 🇰🇪';

  @override
  String get onboarding_pride_title_de => '专为德国深度优化 🇩🇪';

  @override
  String get onboarding_pride_title_fr => '专为法国深度优化 🇫🇷';

  @override
  String get onboarding_pride_title_jp => '专为日本深度优化 🇯🇵';

  @override
  String get onboarding_pride_title_br => '专为巴西深度优化 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return '专为 $name 深度优化 $flag';
  }

  @override
  String get onboarding_pride_sub_in => '自动识别 UPI 及 40+ 家印度银行 ₹ (INR)';

  @override
  String get onboarding_pride_sub_ae => '自动识别 ENBD、ADCB、FAB 及银行卡 AED';

  @override
  String get onboarding_pride_sub_us => '自动识别 Chase、BoA、Amex 及 Apple Pay \$';

  @override
  String get onboarding_pride_sub_gb => '自动识别 Monzo、Barclays、Revolut 及银行卡 £';

  @override
  String get onboarding_pride_sub_sa => '自动识别 Al Rajhi、SNB、Riyad 及 mada SAR';

  @override
  String get onboarding_pride_sub_ca => '自动识别 RBC、TD、Scotiabank 及 Interac CA\$';

  @override
  String get onboarding_pride_sub_au => '自动识别 CommBank、ANZ、NAB 及银行卡 A\$';

  @override
  String get onboarding_pride_sub_sg => '自动识别 DBS、OCBC、UOB 及 PayNow S\$';

  @override
  String get onboarding_pride_sub_pk => '自动识别 HBL、Meezan、Raast 及 JazzCash Rs';

  @override
  String get onboarding_pride_sub_bd => '自动识别 bKash、Nagad 及当地银行 ৳';

  @override
  String get onboarding_pride_sub_ng => '自动识别 GTBank、Access、Zenith 及转账 ₦';

  @override
  String get onboarding_pride_sub_ke => '自动识别 M-PESA 及肯尼亚银行通知 KSh';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return '100% 设备本地隐私记账，以 $symbol ($code) 计价';
  }

  @override
  String get category_food_and_dining => '餐饮美食';

  @override
  String get category_groceries => '日用百货';

  @override
  String get category_transport => '交通出行';

  @override
  String get category_fuel => '加油汽车';

  @override
  String get category_gym_and_fitness => '运动健身';

  @override
  String get category_medical => '医疗健康';

  @override
  String get category_education => '教育培训';

  @override
  String get category_rent => '房屋租金';

  @override
  String get category_bills_and_utilities => '水电煤账单';

  @override
  String get category_recharge => '话费充值';

  @override
  String get category_coffee => '咖啡饮品';

  @override
  String get category_travel => '旅游度假';

  @override
  String get category_party => '休闲聚会';

  @override
  String get category_gifts_and_charity => '人情礼金与公益';

  @override
  String get category_subscriptions => '订阅服务';

  @override
  String get category_local_food => '特色小吃';

  @override
  String get category_wifi => '宽带网络';

  @override
  String get category_lending => '出借款项';

  @override
  String get category_salary => '薪酬收入';

  @override
  String get category_freelance => '自由职业';

  @override
  String get category_business => '经营所得';

  @override
  String get category_investment => '投资理财';

  @override
  String get category_interest => '利息收益';

  @override
  String get category_refund => '退款';

  @override
  String get category_gift => '礼金红包';

  @override
  String get category_cashback => '消费返现';

  @override
  String get category_rental_income => '租金收入';

  @override
  String get category_borrowing => '借入款项';

  @override
  String get category_other => '其他';

  @override
  String get type_income => '收入';

  @override
  String get type_expense => '支出';

  @override
  String onboarding_step_indicator(int current, int total) {
    return '第 $current 步，共 $total 步';
  }

  @override
  String get auth_sign_in_button => '登录';

  @override
  String get auth_create_account => '创建账户';

  @override
  String get auth_no_internet => '无网络连接。请检查您的网络设置。';

  @override
  String get auth_login_success => '登录成功！';

  @override
  String get auth_google_success => '通过 Google 登录成功！';

  @override
  String get auth_sign_in_cancelled => '登录已取消';

  @override
  String get auth_guest_success => '正在以访客身份继续';

  @override
  String get auth_enter_email_first => '请先在上方输入框中输入您的邮箱地址';

  @override
  String get auth_password_reset_sent => '密码重置链接已发送！请查收您的邮箱。';

  @override
  String get auth_welcome_back => '欢迎回来';

  @override
  String get auth_sign_in_subtitle => '登录您的 Buddy 账户';

  @override
  String get auth_label_email_address => '邮箱地址';

  @override
  String get auth_hint_email => '输入您的邮箱';

  @override
  String get auth_error_enter_email => '请输入邮箱';

  @override
  String get auth_error_valid_email => '请输入有效的邮箱地址';

  @override
  String get auth_label_password => '密码';

  @override
  String get auth_hint_password => '输入您的密码';

  @override
  String get auth_error_enter_password => '请输入密码';

  @override
  String get auth_error_password_min_length => '密码长度至少为 6 位';

  @override
  String get auth_forgot_password => '忘记密码？';

  @override
  String get auth_signing_in => '正在登录...';

  @override
  String get auth_or_continue_with => '或通过以下方式继续';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => '访客';

  @override
  String get auth_dont_have_account => '还没有账户？ ';

  @override
  String get auth_signup_success => '账户创建成功！';

  @override
  String get auth_signup_subtitle => '轻松开启您的财富管理之旅';

  @override
  String get auth_label_full_name => '姓名';

  @override
  String get auth_hint_full_name => '输入您的姓名';

  @override
  String get auth_error_enter_name => '请输入您的姓名';

  @override
  String get auth_error_name_min_length => '姓名长度至少为 2 个字符';

  @override
  String get auth_hint_email_example => 'name@example.com';

  @override
  String get auth_hint_password_min => '至少 6 位字符';

  @override
  String get auth_error_enter_password_signup => '请输入密码';

  @override
  String get auth_label_confirm_password => '确认密码';

  @override
  String get auth_hint_confirm_password => '再次输入您的密码';

  @override
  String get auth_error_confirm_password => '请确认您的密码';

  @override
  String get auth_error_passwords_do_not_match => '两次输入的密码不一致';

  @override
  String get auth_creating_account => '正在创建账户...';

  @override
  String get common_or => '或';

  @override
  String get auth_continue_with_google => '通过 Google 继续';

  @override
  String get auth_already_have_account_prompt => '已有账户？ ';

  @override
  String get auth_explore_as_guest => '以访客身份体验，暂不登录';

  @override
  String get auth_password_weak => '较弱（建议 8 位以上并包含数字）';

  @override
  String get auth_password_good => '密码强度良好';

  @override
  String get auth_password_strong => '强密码';

  @override
  String get auth_password_min_chars => '至少 6 位字符';

  @override
  String get auth_trust_encryption => '256 位 AES 加密  •  离线优先  •  严格隐私';

  @override
  String get auth_trust_consent => '未经您的许可，财务数据绝不会离开您的设备。';

  @override
  String get date_today => '今天';

  @override
  String get date_yesterday => '昨天';

  @override
  String get home_greeting_morning => '早上好，';

  @override
  String get home_greeting_afternoon => '下午好，';

  @override
  String get home_greeting_evening => '晚上好，';

  @override
  String get home_balance_label => '结余';

  @override
  String get home_monthly_income_label => '本月收入';

  @override
  String get home_monthly_expenses_label => '本月支出';

  @override
  String get home_tab_balance => '结余';

  @override
  String get home_tab_income => '收入';

  @override
  String get home_tab_expense => '支出';

  @override
  String get home_badge_net_available => '净可用额';

  @override
  String get home_badge_deficit => '本月赤字';

  @override
  String get home_badge_received => '本月总到账';

  @override
  String get home_badge_spent => '本月总支出';

  @override
  String get home_badge_debts_excluded => '不含借贷';

  @override
  String get home_header_recent_income => '近期收入';

  @override
  String get home_header_recent_expenses => '近期支出';

  @override
  String get home_header_recent_transactions => '近期交易';

  @override
  String get home_header_history => '历史记录';

  @override
  String get home_empty_income_title => '暂无收入交易';

  @override
  String get home_empty_expenses_title => '暂无支出交易';

  @override
  String get home_empty_transactions_title => '暂无交易记录';

  @override
  String get home_empty_income_sub => '点击添加一笔收入交易';

  @override
  String get home_empty_expenses_sub => '点击添加一笔支出交易';

  @override
  String get home_empty_transactions_sub => '点击添加您的第一笔交易';

  @override
  String get home_cta_view_all_income => '在历史记录中查看全部收入';

  @override
  String get home_cta_view_all_expenses => '在历史记录中查看全部支出';

  @override
  String get home_cta_view_all_transactions => '在历史记录中查看全部交易';

  @override
  String get home_prompt_active_snackbar => '自动记账已启用！银行及支付短信将自动记录。';

  @override
  String get home_prompt_title => '开启自动记账？';

  @override
  String get home_prompt_desc => 'Buddy 可通过安全读取银行与支付通知自动记录您的开支，无需手动逐笔录入。';

  @override
  String get home_prompt_f1_title => '即时免打扰';

  @override
  String get home_prompt_f1_desc => '自动记录来自常用支付与银行短信的支出';

  @override
  String get home_prompt_f2_title => '100% 隐私，仅本地处理';

  @override
  String get home_prompt_f2_desc => '通知仅在手机本地解析，任何短信数据均不会离开您的设备';

  @override
  String get home_prompt_f3_title => '随时掌控';

  @override
  String get home_prompt_f3_desc => '可随时在“设置”中暂停或关闭';

  @override
  String get home_prompt_enable_snackbar => '请在通知使用权设置中启用“Buddy”以开启自动记账！';

  @override
  String get home_prompt_btn_turn_on => '开启自动记账';

  @override
  String get home_prompt_btn_maybe_later => '以后再说';

  @override
  String get txn_edit_title => '编辑交易';

  @override
  String get txn_new_title => '新交易';

  @override
  String get txn_record_expense_subtitle => '记录一笔支出';

  @override
  String get txn_record_income_subtitle => '记录一笔收入';

  @override
  String get txn_amount_label => '金额';

  @override
  String get txn_category_label => '分类';

  @override
  String get txn_note_optional_label => '备注（选填）';

  @override
  String get txn_date_label => '日期';

  @override
  String get txn_note_hint => '例如：与朋友聚餐、买菜...';

  @override
  String txn_view_all_categories(int count) {
    return '查看全部 ($count)';
  }

  @override
  String txn_more_count(int count) {
    return '更多 ($count)';
  }

  @override
  String get txn_category_selected => '已选';

  @override
  String get txn_more_categories => '更多分类';

  @override
  String txn_more_options_count(int count) {
    return '+$count 个更多选项';
  }

  @override
  String get txn_view_all_category_options => '查看所有分类选项';

  @override
  String get txn_expense_categories_title => '支出分类';

  @override
  String get txn_income_categories_title => '收入分类';

  @override
  String txn_categories_available(int count) {
    return '共有 $count 个可用分类';
  }

  @override
  String get txn_search_categories_hint => '搜索分类...';

  @override
  String get txn_no_categories_found => '未找到分类';

  @override
  String get txn_delete_category_title => '删除分类？';

  @override
  String txn_delete_category_confirm(String name) {
    return '确定要删除“$name”吗？\n\n使用该分类的现有交易将保留，但该分类会从列表中移除。';
  }

  @override
  String txn_category_deleted(String name) {
    return '分类“$name”已删除';
  }

  @override
  String txn_delete_category_error(String error) {
    return '删除分类失败：$error';
  }

  @override
  String get txn_update_expense => '更新支出';

  @override
  String get txn_update_income => '更新收入';

  @override
  String get txn_save_expense => '保存支出';

  @override
  String get txn_save_income => '保存收入';

  @override
  String get txn_error_enter_amount => '请输入金额';

  @override
  String get txn_error_valid_amount => '请输入有效金额';

  @override
  String get txn_error_select_category => '请选择分类';

  @override
  String get txn_updated_online => '交易已更新！';

  @override
  String get txn_updated_offline => '交易已在本地更新！（恢复网络时同步）';

  @override
  String get txn_saved_online => '交易已保存！';

  @override
  String get txn_saved_offline => '交易已在本地保存！（恢复网络时同步）';

  @override
  String get txn_save_failed => '保存失败，请重试。';

  @override
  String get cat_create_title => '创建分类';

  @override
  String get cat_add_custom_expense => '添加自定义支出分类';

  @override
  String get cat_add_custom_income => '添加自定义收入分类';

  @override
  String get cat_preview_default => '分类预览';

  @override
  String get cat_expense_custom_subtitle => '支出 • 自定义分类';

  @override
  String get cat_income_custom_subtitle => '收入 • 自定义分类';

  @override
  String get cat_preview_badge => '预览';

  @override
  String get cat_name_label => '分类名称';

  @override
  String get cat_name_hint => '例如：星巴克、书籍、健身';

  @override
  String get cat_color_label => '分类颜色';

  @override
  String get cat_choose_icon_label => '选择图标';

  @override
  String get cat_save_button => '保存分类';

  @override
  String cat_added_success(String name) {
    return '分类“$name”已添加';
  }

  @override
  String get detail_appbar_title => '交易详情';

  @override
  String get detail_subtitle_income => '收入 • 记录于 Buddy';

  @override
  String get detail_subtitle_expense => '支出 • 记录于 Buddy';

  @override
  String get detail_badge_auto => '自动';

  @override
  String get detail_total_income_received => '到账总额';

  @override
  String get detail_total_amount_spent => '支出总额';

  @override
  String get detail_recorded_in_buddy => '记录于 Buddy';

  @override
  String get detail_meta_time_label => '时间';

  @override
  String get detail_meta_time_subvalue => '记录时间';

  @override
  String get detail_meta_category_subvalue => '分类';

  @override
  String get detail_meta_id_label => '交易编号';

  @override
  String get detail_meta_id_subvalue => '系统参考号';

  @override
  String get detail_entry_source_header => '录入来源';

  @override
  String get detail_source_manual_name => '手动记账';

  @override
  String get detail_source_manual_sub => '在 Buddy 中手动创建';

  @override
  String get detail_source_manual_badge => '手动';

  @override
  String get detail_source_bank_sms => '银行短信';

  @override
  String get detail_source_smart_auto => '智能自动识别';

  @override
  String get detail_source_auto_payment => '自动识别支付';

  @override
  String get detail_source_auto_bank_alert => '自动识别银行提醒';

  @override
  String get detail_source_smart_sms => '智能短信识别';

  @override
  String get detail_source_auto_sms => '通过短信自动识别';

  @override
  String get detail_source_auto_generic => '自动识别';

  @override
  String get detail_source_auto_app => '自动识别应用';

  @override
  String get detail_source_auto_card => '自动识别卡片/支付';

  @override
  String get detail_notes_and_remarks => '备注与说明';

  @override
  String get detail_open_receipt => '打开收据';

  @override
  String get detail_sheet_title => '收据与导出';

  @override
  String get detail_sheet_subtitle => '电子 PDF 对账单已就绪';

  @override
  String get detail_action_open_title => '打开文件';

  @override
  String get detail_action_open_sub => '在设备上查看高清收据';

  @override
  String get detail_action_share_title => '分享 PDF 收据';

  @override
  String get detail_action_share_sub => '通过微信、邮件、Telegram 或隔空投送发送';

  @override
  String get detail_action_print_title => '打印收据';

  @override
  String get detail_action_print_sub => '发送至已连接的无线打印机';

  @override
  String get detail_delete_title => '删除交易？';

  @override
  String get detail_delete_confirm => '确定要删除此交易吗？此操作无法撤销。';

  @override
  String detail_pdf_error(String error) {
    return '生成 PDF 出错：$error';
  }

  @override
  String get filtered_title_all => '全部交易';

  @override
  String get filtered_title_income => '收入交易';

  @override
  String get filtered_title_expense => '支出交易';

  @override
  String get filtered_toggle_today => '今天';

  @override
  String get filtered_toggle_this_month => '本月';

  @override
  String get filtered_total_label => '合计';

  @override
  String get filtered_empty_all => '暂无交易';

  @override
  String get filtered_empty_income => '暂无收入交易';

  @override
  String get filtered_empty_expense => '暂无支出交易';

  @override
  String filtered_empty_for_date(String date) {
    return '（$date）';
  }

  @override
  String get stats_appbar_title => '统计';

  @override
  String get stats_pdf_no_txns => '该周期内未找到交易记录';

  @override
  String get stats_report_daily => '日报';

  @override
  String get stats_report_weekly => '周报';

  @override
  String get stats_report_monthly => '月报';

  @override
  String get stats_report_yearly => '年报';

  @override
  String get stats_report_ready => '报告已就绪';

  @override
  String get stats_pdf_open => '打开 PDF';

  @override
  String get stats_pdf_share => '分享 PDF';

  @override
  String get stats_pdf_print => '打印 PDF';

  @override
  String get stats_picker_select_day => '选择日期';

  @override
  String get stats_picker_select_week => '选择周';

  @override
  String get stats_picker_select_month => '选择月份';

  @override
  String get stats_picker_select_year => '选择年份';

  @override
  String get stats_this_week => '本周';

  @override
  String get stats_last_week => '上周';

  @override
  String get stats_period_day => '日';

  @override
  String get stats_period_week => '周';

  @override
  String get stats_period_month => '月';

  @override
  String get stats_period_year => '年';

  @override
  String get stats_mode_chart => '图表';

  @override
  String get stats_mode_calendar => '日历';

  @override
  String get stats_total_spent => '总支出';

  @override
  String get stats_total_earned => '总收入';

  @override
  String stats_pct_of_total(String pct) {
    return '占总计 $pct%';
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
      other: '$countString 个分类',
      one: '1 个分类',
    );
    return '$_temp0';
  }

  @override
  String get stats_compare_yesterday => '较昨天';

  @override
  String get stats_compare_last_week => '较上周';

  @override
  String get stats_compare_last_month => '较上月';

  @override
  String get stats_compare_last_year => '较去年';

  @override
  String stats_reset_filter(String name) {
    return '重置：$name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '较 $period $pct%';
  }

  @override
  String get stats_tap_slice_to_filter => '点击扇区进行筛选';

  @override
  String get stats_no_txns_today => '今日暂无交易记录';

  @override
  String stats_nothing_recorded(String range) {
    return '$range 暂无记录';
  }

  @override
  String get stats_category_breakdown => '分类明细';

  @override
  String get stats_reset => '重置';

  @override
  String get stats_peak_none => '无';

  @override
  String get stats_avg_txn => '笔均交易';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '今日 $countString 笔交易',
      one: '今日 1 笔交易',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => '月均';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString 个活跃月份',
      one: '1 个活跃月份',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => '日均';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString 个活跃天数',
      one: '1 个活跃天数',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => '支出峰值';

  @override
  String get stats_peak_income => '收入峰值';

  @override
  String stats_peak_label(String label) {
    return '峰值 · $label';
  }

  @override
  String get stats_no_activity => '无记录';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString 笔交易',
      one: '1 笔交易',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => '暂无支出记录';

  @override
  String get stats_empty_title_income => '暂无收入记录';

  @override
  String get stats_empty_sub => '使用上方箭头查看其他时间段。';

  @override
  String get stats_no_txns_found => '未找到交易记录。';

  @override
  String get debt_snack_separate_on => '独立模式已开启：借贷待办不影响您的主钱包结余';

  @override
  String get debt_snack_separate_off => '合并模式已开启：借贷待办已计入您的主钱包结余';

  @override
  String get debt_title => '借贷管理';

  @override
  String get debt_subtitle => '跟踪好友借款、还款与待办结余';

  @override
  String get debt_separate_toggle => '独立模式';

  @override
  String get debt_hero_net_balance => '净借贷结余';

  @override
  String get debt_hero_to_receive_lent => '待收款 (出借)';

  @override
  String get debt_hero_to_pay_borrowed => '待还款 (借入)';

  @override
  String get debt_hero_all_settled => '全部结清';

  @override
  String get debt_hero_you_are_owed_net => '净待收款';

  @override
  String get debt_hero_you_owe_net => '净待还款';

  @override
  String get debt_hero_no_pending_dues => '暂无待办借贷';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString 笔待收',
      one: '1 笔待收',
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
      other: '$countString 笔待还',
      one: '1 笔待还',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => '待收款';

  @override
  String get debt_tab_to_pay => '待还款';

  @override
  String get debt_sync_dialog_title => '是否保持借贷独立？';

  @override
  String get debt_sync_dialog_subtitle => '选择个人借入与借出资金是否计入您的主钱包结余。';

  @override
  String get debt_sync_keep_separate => '保持独立';

  @override
  String get debt_sync_on_desc => '开启：借贷金额仅在此页面显示';

  @override
  String get debt_sync_off_desc => '关闭（默认）：借贷金额与主钱包结余合并计算';

  @override
  String get debt_sync_bullet1_title => '关闭时（默认 — 合并计算）';

  @override
  String get debt_sync_bullet1_desc =>
      '朋友欠您的款项计入总结余，您欠他人的款项从中扣除，两者均会体现在首页和统计中。';

  @override
  String get debt_sync_bullet2_title => '开启时（保持独立）';

  @override
  String get debt_sync_bullet2_desc => '借贷记录仅保留在此页面，主钱包结余和统计数据将完全忽略朋友借贷。';

  @override
  String get debt_sync_bullet3_title => '已保存至您的账户';

  @override
  String get debt_sync_bullet3_desc => '您的选择会在应用重启和重新安装后自动保留。';

  @override
  String get debt_sync_got_it => '知道了';

  @override
  String get debt_status_all => '全部';

  @override
  String get debt_status_pending => '待结清';

  @override
  String get debt_status_settled => '已结清';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return '准时结清 ($date)';
  }

  @override
  String get debt_status_paid_on_time => '准时结清';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return '逾期 $days 天结清 ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return '逾期 $days 天结清';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return '结清于 $date';
  }

  @override
  String get debt_status_settled_alone => '已结清';

  @override
  String get debt_status_due_today => '今日到期！';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已逾期 $count 天',
      one: '已逾期 1 天',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => '明天到期';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天后到期',
      one: '1 天后到期',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => '好友（借出）';

  @override
  String get debt_fallback_friend_borrowed => '好友（借入）';

  @override
  String debt_given_on_date(String date) {
    return '出借于 $date';
  }

  @override
  String debt_taken_on_date(String date) {
    return '借入于 $date';
  }

  @override
  String get debt_repayment_progress => '还款进度';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '$percent% • 已还 $paid / 共 $total';
  }

  @override
  String debt_repay_date(String date) {
    return '还款日：$date';
  }

  @override
  String get debt_action_remind => '提醒';

  @override
  String get debt_action_settle => '结清';

  @override
  String get debt_action_repay => '还款';

  @override
  String get debt_action_reopen => '重新开启';

  @override
  String get debt_empty_filtered_title => '无匹配记录';

  @override
  String get debt_empty_title => '暂无借贷记录';

  @override
  String get debt_empty_filtered_subtitle => '尝试更改上方的筛选条件';

  @override
  String get debt_empty_subtitle => '借钱给朋友或记录自己的欠款，内置自动收支跟踪！';

  @override
  String get debt_empty_show_all => '显示全部记录';

  @override
  String get debt_empty_add_first => '添加第一笔记录';

  @override
  String get debt_tab_lent => '借出';

  @override
  String get debt_tab_borrowed => '借入';

  @override
  String get debt_sheet_edit_title => '编辑借贷记录';

  @override
  String get debt_sheet_new_lent_title => '新建借出记录';

  @override
  String get debt_sheet_new_borrow_title => '新建借入记录';

  @override
  String get debt_sheet_lent_sub => '记录您借出的待收回款项';

  @override
  String get debt_sheet_borrow_sub => '记录您借入的待还清资金';

  @override
  String get debt_contact_select_title => '选择联系人';

  @override
  String get debt_contact_search_hint => '搜索联系人姓名...';

  @override
  String get debt_contact_empty => '未找到联系人';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条待处理记录',
      one: '1 条待处理记录',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => '还款日期';

  @override
  String get debt_date_lent => '借出日期';

  @override
  String get debt_date_borrowed => '借入日期';

  @override
  String get debt_error_enter_valid_amount => '请输入有效金额';

  @override
  String get debt_error_enter_contact => '请输入联系人姓名';

  @override
  String get debt_snack_updated_offline => '记录已在本地更新！（恢复网络时同步）';

  @override
  String get debt_snack_saved_offline => '记录已在本地保存！（恢复网络时同步）';

  @override
  String get debt_snack_updated => '记录已更新！';

  @override
  String get debt_snack_lent_saved => '借出记录已保存！';

  @override
  String get debt_snack_borrow_saved => '借入记录已保存！';

  @override
  String debt_snack_save_failed(String error) {
    return '保存失败：$error';
  }

  @override
  String get debt_error_enter_amount => '输入金额';

  @override
  String get debt_error_enter_valid_number => '输入有效数字';

  @override
  String get debt_amount_label => '金额';

  @override
  String get debt_contact_hint_lent => '朋友或联系人姓名';

  @override
  String get debt_contact_hint_borrow => '出借人或联系人姓名';

  @override
  String get debt_error_contact_required => '联系人姓名为必填项';

  @override
  String get debt_contact_recent_label => '最近：';

  @override
  String get debt_contact_suggestions_label => '建议：';

  @override
  String debt_contact_more_count(int count) {
    return '+$count 更多';
  }

  @override
  String get debt_timeline_title => '还款时间线';

  @override
  String get debt_timeline_overdue => '已逾期';

  @override
  String debt_timeline_days_remaining(int days) {
    return '还剩 $days 天';
  }

  @override
  String debt_timeline_in_days(int days) {
    return '$days 天内';
  }

  @override
  String get debt_quick_3_days => '+3 天';

  @override
  String get debt_quick_1_week => '+1 周';

  @override
  String get debt_quick_2_weeks => '+2 周';

  @override
  String get debt_quick_1_month => '+1 个月';

  @override
  String get debt_urgency_flexible => '宽松';

  @override
  String get debt_urgency_normal => '正常';

  @override
  String get debt_urgency_strict => '严格';

  @override
  String get debt_note_hint => '备注或事由（选填）';

  @override
  String get debt_remind_switch_label => '在还款日发送提醒';

  @override
  String get debt_btn_update => '更新记录';

  @override
  String get debt_btn_save_lent => '保存借出记录';

  @override
  String get debt_btn_save_borrow => '保存借入记录';

  @override
  String debt_reminder_subject(String amount) {
    return '友好还款提醒 ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return '你好 $name，\n\n近来可好！这是一条关于在 $date 借出的 $amount 的温馨提醒。\n按照我们之前的约定，预计还款日期为 $dueDate。\n\n方便时请转账，多谢啦！';
  }

  @override
  String debt_snack_share_failed(String error) {
    return '打开分享失败：$error';
  }

  @override
  String get debt_settle_title_lent => '结清借出金额';

  @override
  String get debt_settle_title_borrow => '记录还款';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • 剩余：$remaining';
  }

  @override
  String get debt_settle_prompt_lent => '对方偿还了多少金额？';

  @override
  String get debt_settle_prompt_borrow => '您本次还款多少？';

  @override
  String get debt_settle_full_chip => '全部结清';

  @override
  String get debt_settle_note_hint => '备注（选填，如：微信支付、现金、第一期）';

  @override
  String get debt_settle_label_settling => '正在结清';

  @override
  String get debt_settle_label_fully_settled => '✅ 已全部结清';

  @override
  String get debt_settle_label_remaining => '剩余金额';

  @override
  String get debt_settle_value_done => '完成！';

  @override
  String get debt_settle_record_as_income => '在记账本中记为收入';

  @override
  String get debt_settle_record_as_expense => '在记账本中记为支出';

  @override
  String get debt_snack_fully_settled => '已全部结清！';

  @override
  String debt_snack_partial_payment(String amount) {
    return '已记录部分还款 $amount。';
  }

  @override
  String get debt_btn_confirm_full_settlement => '确认全部结清';

  @override
  String get debt_btn_confirm_full_repayment => '确认全额还款';

  @override
  String get debt_btn_record_partial_settlement => '记录部分结清';

  @override
  String get debt_btn_record_partial_repayment => '记录部分还款';

  @override
  String get debt_snack_reopened => '记录已重新开启为待结清';

  @override
  String get debt_detail_title => '借贷记录详情';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • 借出款项';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • 借入款项';
  }

  @override
  String get debt_detail_direction_lent => '您借出 (待收)';

  @override
  String get debt_detail_direction_borrowed => '您借入 (待还)';

  @override
  String get debt_detail_amount_fully_settled => '已全部结清';

  @override
  String get debt_detail_amount_remaining => '剩余金额';

  @override
  String get debt_detail_amount_to_receive => '待收款金额';

  @override
  String get debt_detail_amount_to_repay => '待还款金额';

  @override
  String debt_detail_of_original(String amount) {
    return '原始金额 $amount';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return '已还：$amount ($percent%)';
  }

  @override
  String get debt_detail_100_repaid => '100% 已还清';

  @override
  String debt_detail_left_amount(String amount) {
    return '剩余：$amount';
  }

  @override
  String get debt_detail_meta_initiated => '发起日期';

  @override
  String debt_detail_repaid_on(String date) {
    return '还款于 $date';
  }

  @override
  String get debt_detail_settled => '已结清';

  @override
  String get debt_detail_due_today => '今日到期';

  @override
  String debt_detail_days_overdue(num days) {
    return '逾期 $days 天';
  }

  @override
  String debt_detail_in_days(num days) {
    return '$days 天内';
  }

  @override
  String get debt_detail_notif_active => '到期日推送通知提醒已激活';

  @override
  String get debt_detail_note_label => '备注';

  @override
  String debt_detail_history_title(int count) {
    return '结清历史 ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return '合计：+$amount';
  }

  @override
  String get debt_settlement_note_full => '全部结清';

  @override
  String get debt_settlement_note_partial => '部分还款';

  @override
  String get debt_btn_record_settlement => '记录结清';

  @override
  String get debt_btn_record_repayment => '记录还款';

  @override
  String get debt_btn_send_whatsapp => '发送消息提醒';

  @override
  String get debt_btn_reopen => '重新开启为待办借贷';

  @override
  String get debt_status_due_today_caps => '今日到期';

  @override
  String debt_status_overdue_days_abs(num days) {
    return '逾期 $days 天';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return '待结清 • $days 天后到期';
  }

  @override
  String get debt_delete_dialog_title => '删除记录？';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return '确定要删除 $name 的这笔借贷记录 ($amount) 吗？';
  }

  @override
  String get debt_delete_linked_txn => '同时删除关联的支出/收入交易';

  @override
  String get debt_snack_deleted => '记录已删除';

  @override
  String get offline_banner_offline => '处于离线状态 • 正在本地运行';

  @override
  String get offline_banner_online => '已恢复网络 • 正在同步更改';

  @override
  String get offline_banner_check => '检查';

  @override
  String get currency_picker_title_existing => '选择您的国家/地区与货币';

  @override
  String get currency_picker_title_normal => '国家/地区与货币';

  @override
  String get currency_picker_note_existing =>
      'Buddy 现已支持 195+ 个国家和地区！请选择您的国家/地区，以便货币符号和自动记账适配当地货币。现有交易金额保持不变。';

  @override
  String get currency_picker_note_normal =>
      '更改货币仅会更新显示的货币符号和自动记账规则。您现有的交易金额不会被换算。';

  @override
  String get currency_picker_search_hint => '搜索国家/地区或货币...';

  @override
  String get currency_picker_select_country => '选择国家/地区';

  @override
  String currency_picker_save(String flag, String code) {
    return '保存 — $flag $code';
  }

  @override
  String get guest_modal_saved_google => '账户已通过 Google 保存！数据已保留。';

  @override
  String get guest_modal_merged_success => '合并成功！所有访客数据已保存。';

  @override
  String get guest_modal_linked_google => '账户已与 Google 关联！数据已保留。';

  @override
  String get guest_modal_merged_guest_added => '合并成功！访客数据已添加到账户。';

  @override
  String get guest_modal_created_success => '账户已创建！您的所有数据均已保存。';

  @override
  String get guest_modal_signed_in_merged => '登录成功！访客交易已合并至账户。';

  @override
  String get guest_modal_existing_title => '发现已有账户';

  @override
  String guest_modal_existing_msg(String email) {
    return '账户 $email 已存在。您想将所有访客交易合并到此账户中吗？';
  }

  @override
  String get guest_modal_btn_merge => '合并数据';

  @override
  String get guest_modal_account_exists_title => '账户已存在';

  @override
  String guest_modal_account_exists_msg(String email) {
    return '账户 $email 已注册。您想切换到登录并合并访客数据吗？';
  }

  @override
  String get guest_modal_btn_signin_merge => '登录并合并';

  @override
  String get guest_modal_header_save => '保存您的账户';

  @override
  String get guest_modal_sub_preserve => '永久保留您的所有交易记录';

  @override
  String get guest_modal_sub_merge => '将您的访客数据合并到已有账户';

  @override
  String get guest_modal_google_save => '通过 Google 保存';

  @override
  String get guest_modal_google_signin => '通过 Google 登录并合并';

  @override
  String get guest_modal_divider_save => '或通过邮箱保存';

  @override
  String get guest_modal_divider_signin => '或通过邮箱登录';

  @override
  String get guest_modal_btn_save_account => '保存账户';

  @override
  String get guest_modal_btn_signin_merge_data => '登录并合并数据';

  @override
  String get guest_modal_loading_saving => '正在保存账户...';

  @override
  String get guest_modal_loading_merging => '正在合并数据...';

  @override
  String get guest_modal_hint_password_create => '创建密码（至少 6 位字符）';

  @override
  String get guest_modal_hint_password_enter => '输入您的账户密码';

  @override
  String get profile_action_loading => '请稍候...';

  @override
  String get profile_action_loading_moment => '请稍候片刻...';

  @override
  String get profile_member_recent => '近期';

  @override
  String get profile_section_appearance => '外观';

  @override
  String get profile_section_help => '帮助与支持';

  @override
  String get profile_rate_playstore => '在 Play 商店为我们评分';

  @override
  String get profile_rate_playstore_sub => '如果您喜欢 Buddy，请留下好评支持我们';

  @override
  String get profile_report_bug => '报告问题';

  @override
  String get profile_request_feature => '提出新功能建议';

  @override
  String get profile_buy_chai => '请我喝杯茶';

  @override
  String get profile_privacy_policy => '隐私政策';

  @override
  String get profile_terms => '服务条款';

  @override
  String get profile_section_account => '账户';

  @override
  String get profile_signin_save => '登录 / 保存账户';

  @override
  String get profile_signin_save_sub => '永久保留所有访客数据';

  @override
  String get profile_logout => '退出登录';

  @override
  String get profile_delete_account => '注销账户';

  @override
  String get profile_delete_account_sub => '永久删除您的数据';

  @override
  String get profile_guest_banner_title => '保存您的访客数据';

  @override
  String get profile_guest_banner_sub => '登录或创建账户以永久同步数据。';

  @override
  String get profile_guest_user => '访客用户';

  @override
  String get profile_add_name => '添加您的姓名';

  @override
  String get profile_guest_signin_badge => '登录';

  @override
  String get profile_guest_tap_save => '点击以登录并保存您的交易记录';

  @override
  String profile_member_since(String date) {
    return '加入时间：$date';
  }

  @override
  String get profile_balance_this_month => '本月结余';

  @override
  String get profile_income_chip => '收入';

  @override
  String get profile_expenses_chip => '支出';

  @override
  String get profile_stat_top_category => '主要支出分类';

  @override
  String get profile_stat_saved => '已结余';

  @override
  String get profile_stat_transactions => '交易笔数';

  @override
  String get profile_theme_system => '跟随系统';

  @override
  String get profile_theme_light => '浅色模式';

  @override
  String get profile_theme_dark => '深色模式';

  @override
  String get profile_name_updated => '姓名已更新';

  @override
  String get profile_edit_name_title => '修改姓名';

  @override
  String get profile_edit_name_sub => '输入要在个人主页和报告中显示的姓名。';

  @override
  String get profile_edit_name_hint => '您的姓名';

  @override
  String get profile_btn_cancel => '取消';

  @override
  String get profile_btn_save => '保存';

  @override
  String get profile_logout_guest_title => '以访客身份退出？';

  @override
  String get profile_logout_guest_msg =>
      '您的所有交易、分类和借贷记录都将被永久删除。\n\n请先保存账户以确保所有数据安全！';

  @override
  String get profile_logout_guest_btn_delete => '退出并删除';

  @override
  String get profile_logout_guest_btn_save => '先保存账户';

  @override
  String get profile_logout_title => '退出登录？';

  @override
  String get profile_logout_msg => '您需要重新登录才能访问您的数据。';

  @override
  String get profile_action_clearing_guest => '正在清除访客数据...';

  @override
  String get profile_action_logging_out => '正在退出登录...';

  @override
  String get profile_delete_title => '注销账户？';

  @override
  String get profile_delete_msg => '这将永久删除您的账户及其所有数据。此操作无法撤销。';

  @override
  String get profile_delete_btn_confirm => '删除';

  @override
  String get profile_delete_cannot_undo => '此操作无法撤销。';

  @override
  String get profile_action_deleting_account => '正在注销账户...';

  @override
  String get profile_delete_success => '账户已成功注销';

  @override
  String get profile_verify_title => '需要身份验证';

  @override
  String get profile_verify_msg => 'Google 要求进行身份验证以注销账户。您想现在使用 Google 进行验证吗？';

  @override
  String get profile_verify_btn_confirm => '验证并删除';

  @override
  String get profile_verify_cancelled => '账户注销已取消。';

  @override
  String get profile_action_verifying_google => '正在验证身份...';

  @override
  String get profile_verify_google_cancelled => 'Google 验证已取消。账户未删除。';

  @override
  String get profile_action_verifying_pwd => '正在验证密码...';

  @override
  String get profile_verify_pwd_incorrect => '密码错误。账户未删除。';

  @override
  String get profile_final_confirm_title => '最终确认';

  @override
  String get profile_final_confirm_prefix => '请在下方输入 ';

  @override
  String get profile_final_confirm_keyword => 'DELETE';

  @override
  String get profile_final_confirm_suffix => ' 以永久抹除您的账户和全部数据。';

  @override
  String get profile_final_confirm_btn => '删除全部数据';

  @override
  String get profile_pwd_confirm_title => '确认密码';

  @override
  String get profile_pwd_confirm_msg => '请输入您的账户密码以授权永久注销。';

  @override
  String get profile_pwd_confirm_hint => '您的密码';

  @override
  String get profile_pwd_confirm_btn => '注销账户';

  @override
  String profile_snack_error(String error) {
    return '错误：$error';
  }

  @override
  String get feedback_err_play_store => '无法打开 Google Play 商店';

  @override
  String feedback_info_email_copied(String email) {
    return '未找到邮件应用。开发者邮箱 ($email) 已复制到剪贴板！';
  }

  @override
  String support_snack_copied(String url) {
    return '支持链接已复制到剪贴板：$url';
  }

  @override
  String get support_prompt_title => '喜欢 Buddy 吗？☕';

  @override
  String get support_prompt_msg =>
      '您使用 Buddy 记账已经超过一个月了！💛\n\nBuddy 完全免费且无广告。如果它让您的财务生活变得更轻松，不妨请开发者喝杯茶，支持应用不断成长！';

  @override
  String get support_prompt_btn_chai => '请喝杯茶 ☕';

  @override
  String get support_prompt_btn_rate => '给应用评分 / 发送反馈';

  @override
  String get support_prompt_btn_later => '以后再说';

  @override
  String legal_err_cannot_open(String label) {
    return '无法打开 $label';
  }

  @override
  String legal_err_opening(String label, String error) {
    return '打开 $label 失败：$error';
  }

  @override
  String get nav_home => '首页';

  @override
  String get nav_stats => '统计';

  @override
  String get nav_debts => '借贷';

  @override
  String get nav_profile => '我的';

  @override
  String csv_import_err_prefix(String error) {
    return '导入出错：$error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return '导入失败：$message';
  }

  @override
  String get csv_import_btn_keep_saved => '保留已保存内容';

  @override
  String get csv_import_btn_undo_now => '立即撤销';

  @override
  String csv_import_undo_failed(String error) {
    return '撤销失败：$error';
  }

  @override
  String get csv_import_no_categories_type => '未找到此类型的分类';

  @override
  String get settings_btn_enable => '开启';

  @override
  String get notif_action_yes => '✅ 是，添加';

  @override
  String get notif_action_no => '❌ 否，忽略';

  @override
  String notif_duplicate_big_text(int count) {
    return '在过去 24 小时内发现 $count 笔相似交易。\n\n点击“是”添加此交易，或点击“否”忽略。';
  }

  @override
  String get notif_duplicate_big_title => '⚠️ 可能重复';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type：$amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ 重复交易？';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) - 发现 $count 笔相似交易';
  }

  @override
  String get notif_added_big_text => '您的交易已自动添加到记账本中。';

  @override
  String get notif_added_title => '✅ 已添加交易';

  @override
  String notif_added_summary(String type, String amount) {
    return '$type：$amount';
  }

  @override
  String notif_added_body(String typeIcon, String amount, String category) {
    return '$typeIcon $amount - $category';
  }

  @override
  String notif_debt_advance_title_lend(String person, String amount) {
    return '📅 即将到期：$person 欠您 $amount';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 即将到期：您欠 $person $amount';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return '$person 计划在 2 天后还款 $amount。您可以发送提醒！';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return '您应在 2 天后向 $person 还款 $amount。请做好准备！';
  }

  @override
  String get notif_debt_advance_summary => '2 天后到期';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 今日到期还款：$person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 今日到期还款：$person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return '$person 计划今天还款 $amount。点击查看详情！';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return '今天是您向 $person 还款 $amount 的约定日期。';
  }

  @override
  String get notif_debt_due_summary_lend => '借入人今日应还款';

  @override
  String get notif_debt_due_summary_borrow => '出借人今日待还款';

  @override
  String csv_export_err_prefix(String error) {
    return '导出出错：$error';
  }

  @override
  String get settings_snack_enable_buddy => '请在通知使用权设置中启用“Buddy”，然后返回';

  @override
  String get pdf_receipt_income => '收入收据';

  @override
  String get pdf_receipt_expense => '支出收据';

  @override
  String pdf_receipt_number(String shortId) {
    return '收据编号 #$shortId';
  }

  @override
  String get pdf_receipt_total_income => '入账总金额';

  @override
  String get pdf_receipt_total_expense => '支出总金额';

  @override
  String get pdf_receipt_verified => '[OK] 已通过 Buddy 核验并记录';

  @override
  String get pdf_receipt_specs => '交易明细规范';

  @override
  String get pdf_col_category => '分类';

  @override
  String get pdf_col_type => '交易类型';

  @override
  String get pdf_col_date => '记录日期';

  @override
  String get pdf_col_time => '记录时间';

  @override
  String get pdf_col_entry_method => '录入方式';

  @override
  String get pdf_col_reference => '内部编号';

  @override
  String get pdf_notes_remarks => '备注与说明';

  @override
  String get pdf_kpi_total_income => '总收入';

  @override
  String get pdf_kpi_total_expense => '总支出';

  @override
  String get pdf_kpi_net_balance => '净结余';

  @override
  String get pdf_kpi_savings_rate => '储蓄率';

  @override
  String pdf_itemized_log(int count) {
    return '逐笔交易记录明细 ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return '第 $page 页，共 $total 页';
  }

  @override
  String get lang_picker_footer_note => '部分翻译由机器辅助生成。';

  @override
  String get nav_home_short => '首页';

  @override
  String get nav_stats_short => '统计';

  @override
  String get nav_debts_short => '借贷';

  @override
  String get nav_profile_short => '我的';

  @override
  String get home_tab_balance_short => '结余';

  @override
  String get home_tab_income_short => '收入';

  @override
  String get home_tab_expense_short => '支出';

  @override
  String get type_income_short => '收入';

  @override
  String get type_expense_short => '支出';

  @override
  String get debt_tab_to_receive_short => '待收款';

  @override
  String get debt_tab_to_pay_short => '待还款';

  @override
  String get debt_tab_lent_short => '借出';

  @override
  String get debt_tab_borrowed_short => '借入';

  @override
  String get debt_status_all_short => '全部';

  @override
  String get debt_status_pending_short => '待结清';

  @override
  String get debt_status_settled_short => '已结清';

  @override
  String get debt_urgency_flexible_short => '宽松';

  @override
  String get debt_urgency_normal_short => '正常';

  @override
  String get debt_urgency_strict_short => '严格';

  @override
  String get common_save_short => '保存';

  @override
  String get common_cancel_short => '取消';

  @override
  String get common_done_short => '完成';

  @override
  String get txn_save_expense_short => '保存支出';

  @override
  String get txn_save_income_short => '保存收入';

  @override
  String get cat_save_button_short => '保存分类';

  @override
  String get debt_btn_save_lent_short => '保存借出记录';

  @override
  String get debt_btn_save_borrow_short => '保存借入记录';

  @override
  String get debt_btn_record_settlement_short => '记录结清';

  @override
  String get guest_modal_google_save_short => '通过 Google 保存';

  @override
  String get guest_modal_btn_save_account_short => '保存账户';

  @override
  String get filtered_toggle_today_short => '今天';

  @override
  String get filtered_toggle_this_month_short => '本月';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return '已读取 $total 行：$ready 条就绪，$duplicates 条重复，$errors 条错误，$skipped 条已跳过';
  }

  @override
  String get csv_import_reconciliation_tap_hint => '点击查看已跳过的行及原因';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return '已跳过的行 ($count)';
  }

  @override
  String get csv_import_skipped_blank => '空行';

  @override
  String get csv_import_skipped_summary => '汇总或总计行';

  @override
  String get csv_import_skipped_header => '重复的表头行';

  @override
  String get csv_import_skipped_preamble => '账单表头前置行';

  @override
  String get csv_import_skipped_transfer => '转账（默认排除）';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 行没有分类，将作为 Other 导入',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button => '保存失败行';

  @override
  String get csv_import_save_rejected_button_short => '保存失败行';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return '已将 $count 条失败行保存至下载目录：$fileName';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return '将这 $count 行视为支出';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return '$count 行设为支出';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return '将这 $count 行视为收入';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return '$count 行设为收入';
  }

  @override
  String get csv_import_no_transactions_found => '此文件中未找到任何交易记录。';

  @override
  String get csv_import_unclosed_quote_banner => '检测到可能未闭合的引号。导入前请检查错误列表。';

  @override
  String get csv_import_intro_title => '导入交易记录';

  @override
  String get csv_import_intro_body =>
      '支持任何银行或应用的 CSV 文件以及 Buddy 导出文件。Excel 表格请先“另存为 > CSV”。';

  @override
  String get csv_import_choose_file_btn => '选择文件';

  @override
  String get csv_import_download_sample_btn => '下载示例文件';

  @override
  String csv_import_sample_saved(String fileName) {
    return '示例文件已保存为 $fileName';
  }

  @override
  String get csv_import_reading_file => '正在读取文件…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '共发现 $count 条交易',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => '就绪';

  @override
  String get csv_import_status_attention => '需要处理';

  @override
  String get csv_import_status_attention_short => '需处理';

  @override
  String get csv_import_status_skipped => '已跳过';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return '已识别：$delimiter，$dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => '逗号分隔';

  @override
  String get csv_import_delimiter_word_semicolon => '分号分隔';

  @override
  String get csv_import_delimiter_word_tab => '制表符分隔';

  @override
  String get csv_import_delimiter_word_pipe => '竖线分隔';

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
    return '$sample 当前按 $currentDate 解析。要切换为 $alternateDate 吗？';
  }

  @override
  String get csv_import_switch_btn => '切换';

  @override
  String get csv_import_keep_btn => '保持原样';

  @override
  String get csv_import_encoding_tie_question => '请选择显示清晰的文本编码：';

  @override
  String get csv_import_match_title => '匹配列内容';

  @override
  String get csv_import_match_subtitle => '请告诉 Buddy 文件中每一列对应的内容。';

  @override
  String get csv_import_match_continue => '继续查看摘要';

  @override
  String csv_import_sample_values_label(String examples) {
    return '示例：$examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return '这是 $role';
  }

  @override
  String get csv_import_preview_top_title => '交易预览';

  @override
  String get csv_import_see_all => '查看全部';

  @override
  String get csv_import_filter_all => '全部';

  @override
  String get csv_import_zero_disabled_reason => '没有可导入的就绪交易';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '将创建 $count 个新分类',
      zero: '全部分类已匹配',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other => '将未匹配分类全部归入“其他”';

  @override
  String get csv_import_put_all_other_short => '全归入其他';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条已在 Buddy 中（已跳过）',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => '查看交易';

  @override
  String get csv_import_overflow_not_right => '读取有误？';

  @override
  String get csv_import_advanced_title => '高级选项';

  @override
  String get csv_import_fix_everything => '一键修复全部可修问题';

  @override
  String get csv_import_fix_everything_short => '全部修复';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: '已修复 $fixed 个问题',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 行交易类型不明',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc => '请选择将它们设为支出、收入或跳过。';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 行收入金额为负数',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc => '负收入通常代表支出或退款扣款。';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 行日期缺失或无效',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc => '为所有行选一个日期、沿用上一行日期或跳过。';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 行金额无效或为 0',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc => '无法安全猜测金额。请点按该行编辑或跳过。';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 行包含多余列',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc => '通常由备注中未加引号的逗号导致。';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 行存在未闭合引号',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc => '未闭合引号会把多行数据吞并成一行。';

  @override
  String get csv_import_action_expense => '支出';

  @override
  String get csv_import_action_income => '收入';

  @override
  String get csv_import_action_skip_these => '跳过这些';

  @override
  String get csv_import_action_treat_expense => '按支出处理';

  @override
  String get csv_import_action_pick_date => '统一指定日期';

  @override
  String get csv_import_action_prev_date => '使用上一有效行日期';

  @override
  String get csv_import_action_merge_note => '将多余内容合并到备注';

  @override
  String get csv_import_action_skip_damaged => '跳过损坏部分';

  @override
  String get csv_import_action_cancel_file => '取消并修改文件';

  @override
  String get csv_import_action_keep_skipped => '保持跳过';

  @override
  String get csv_import_action_as_expense => '作为支出导入';

  @override
  String get csv_import_action_as_income => '作为收入导入';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 处微调',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已忽略 $count 条非交易行',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => '编辑行';

  @override
  String get csv_import_edit_save_include => '保存并包含';

  @override
  String get csv_import_edit_amount_error => '请输入大于 0 的金额';

  @override
  String get csv_import_sample_rows_hint => '点击任意行即可编辑';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '上次导入：$count 笔 ($date)',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 项更改等待同步',
      one: '1 项更改等待同步',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count 待同步';
  }

  @override
  String get auth_pending_sync_title => '未同步的更改';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 项更改尚未同步。退出登录可能会丢失这些更改。',
      one: '有 1 项更改尚未同步。退出登录可能会丢失该更改。',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => '等待';

  @override
  String get auth_pending_sync_sign_out_anyway => '仍然退出';

  @override
  String get auth_pending_sync_delete_anyway => '仍然继续';

  @override
  String get draft_restored_hint => '已恢复草稿';

  @override
  String get draft_discard_btn => '丢弃';

  @override
  String import_interrupted_title(int saved, int total) {
    return '导入已中断：已保存 $saved/$total 条';
  }

  @override
  String get import_interrupted_continue => '继续';

  @override
  String get import_interrupted_undo => '撤销';

  @override
  String get import_interrupted_keep => '保留已保存内容';

  @override
  String get import_limit_disabled_msg => 'CSV 导入暂时不可用，请稍后再试。';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return '请等待 $seconds 秒后再开始下一次导入。';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return '今日导入上限（$used/$limit 行）已满。是否保存为待导入以供明天继续？';
  }

  @override
  String get import_limit_over_cap_title => '拆分大型导入';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return '当前最多只能导入 $total 条中的 $allowed 条（今日已用 $used/$dailyCap）。是否立即导入 $allowed 条并将剩余 $remaining 条保存为待处理？';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return '立即导入 $count 条';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return '存为待处理 ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return '今日剩余导入额度：$remaining/$limit';
  }

  @override
  String settings_pending_import_title(int count) {
    return '待处理的 CSV 导入 ($count)';
  }

  @override
  String get settings_pending_import_subtitle => '点击继续导入或丢弃剩余行';

  @override
  String get settings_pending_import_resume => '继续导入';

  @override
  String get settings_pending_import_discard => '丢弃';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return '请等待 $seconds 秒后再重新导出。';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return '已移除 $deleted 项（另有 $remaining 项未能删除 — 再次点击撤销即可重试）。';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return '已达到云端写入上限。已保存 $saved 条；其余行已安全保存在本地，不会丢失。';
  }

  @override
  String get windowed_loading_older_transactions => '正在加载较早的交易...';

  @override
  String get windowed_load_older_error => '无法加载较早的交易。';

  @override
  String get windowed_retry_btn => '重试';

  @override
  String get windowed_search_older_btn => '搜索较早的交易';

  @override
  String get windowed_search_older_desc => '加载最近时间范围之前的交易记录。';

  @override
  String get windowed_full_export_warn_title => '导出完整历史记录？';

  @override
  String get windowed_full_export_warn_body => '最近时间范围之外的较早交易将加载一次并缓存在此设备上。';

  @override
  String get windowed_full_export_confirm_btn => '全部导出';
}
