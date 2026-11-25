// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => 'Сохранить';

  @override
  String get common_cancel => 'Отмена';

  @override
  String get common_delete => 'Удалить';

  @override
  String get common_edit => 'Редактировать';

  @override
  String get common_done => 'Готово';

  @override
  String get common_ok => 'ОК';

  @override
  String get common_close => 'Закрыть';

  @override
  String get common_add => 'Добавить';

  @override
  String get common_back => 'Назад';

  @override
  String get common_loading => 'Загрузка…';

  @override
  String get common_error =>
      'Что-то пошло не так. Пожалуйста, попробуйте еще раз.';

  @override
  String get common_retry => 'Повторить';

  @override
  String get common_confirm => 'Подтвердить';

  @override
  String get lang_picker_title => 'Выберите язык';

  @override
  String get lang_picker_subtitle =>
      'Вы можете изменить его в любое время в Настройках.';

  @override
  String get lang_picker_continue => 'Продолжить';

  @override
  String get settings_language => 'Язык';

  @override
  String get settings_language_subtitle => 'Выберите язык интерфейса';

  @override
  String get settings_title => 'Настройки';

  @override
  String get settings_subtitle => 'Настройте Buddy под себя';

  @override
  String get settings_chip_autodetect => 'Автоопределение';

  @override
  String get settings_chip_on => 'Вкл';

  @override
  String get settings_chip_off => 'Выкл';

  @override
  String get settings_chip_theme => 'Тема';

  @override
  String get settings_section_appearance => 'Внешний вид';

  @override
  String get settings_section_currency_region => 'Валюта и регион';

  @override
  String get settings_country_currency_title => 'Страна и валюта';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol  (только отображение — суммы не конвертируются)';
  }

  @override
  String get settings_non_india_tip_active =>
      'Для автоотслеживания включите уведомления о транзакциях в банковском приложении. Buddy обнаружит их автоматически.';

  @override
  String get settings_non_india_tip_pending =>
      'Автоматическое определение постепенно запускается для вашей страны. Пока добавляйте транзакции вручную — функция активируется, как только будет готова.';

  @override
  String get settings_section_home_balance => 'Баланс на главном экране';

  @override
  String get settings_home_balance_debts_title => 'Учитывать долги и займы';

  @override
  String get settings_home_balance_debts_sub_on =>
      'Долги учитываются в общем балансе';

  @override
  String get settings_home_balance_debts_sub_off =>
      'Долги отслеживаются отдельно';

  @override
  String get settings_section_smart_tracking => 'Умное отслеживание';

  @override
  String get settings_smart_tracking_title => 'Отслеживать уведомления банка';

  @override
  String get settings_smart_tracking_subtitle =>
      'Автоматически записывать входящие транзакции';

  @override
  String get settings_battery_optimization_title =>
      'Отключить оптимизацию батареи';

  @override
  String get settings_battery_optimization_subtitle =>
      'Обеспечивает надежное распознавание в фоновом режиме';

  @override
  String get settings_autostart_title => 'Разрешить автозапуск';

  @override
  String get settings_autostart_subtitle =>
      'Требуется для телефонов Xiaomi, Samsung, Vivo и Oppo';

  @override
  String get settings_snack_auto_detect_enabled => 'Автоопределение включено!';

  @override
  String get settings_snack_auto_detect_disabled => 'Автоопределение отключено';

  @override
  String settings_snack_error_toggle(String error) {
    return 'Ошибка: $error';
  }

  @override
  String get settings_section_data => 'Данные';

  @override
  String get settings_clear_today_title => 'Очистить данные за сегодня';

  @override
  String get settings_clear_today_subtitle =>
      'Удалить только записи, сделанные сегодня';

  @override
  String get settings_clear_today_dialog_title => 'Очистить данные за сегодня?';

  @override
  String get settings_clear_today_dialog_msg =>
      'Это удалит все транзакции за сегодня. Действие нельзя отменить.';

  @override
  String settings_snack_deleted_today(int count) {
    return 'Удалено транзакций за сегодня: $count';
  }

  @override
  String get settings_clear_month_title => 'Очистить за этот месяц';

  @override
  String get settings_clear_month_subtitle =>
      'Удалить записи, сделанные в этом месяце';

  @override
  String get settings_clear_month_dialog_title =>
      'Очистить данные за этот месяц?';

  @override
  String get settings_clear_month_dialog_msg =>
      'Это удалит все транзакции за этот месяц. Действие нельзя отменить.';

  @override
  String settings_snack_deleted_month(int count) {
    return 'Удалено транзакций за этот месяц: $count';
  }

  @override
  String get settings_clear_all_title => 'Очистить все данные';

  @override
  String get settings_clear_all_subtitle =>
      'Безвозвратно стереть каждую транзакцию';

  @override
  String get settings_clear_all_dialog_title => 'Очистить все данные?';

  @override
  String get settings_clear_all_dialog_msg =>
      'Это БЕЗВОЗВРАТНО удалит ВСЕ транзакции. Действие нельзя отменить.';

  @override
  String get settings_snack_all_data_cleared => 'Все данные очищены';

  @override
  String settings_undo_import_failed(String error) {
    return 'Ошибка отмены: $error';
  }

  @override
  String get settings_section_help_support => 'Помощь и поддержка';

  @override
  String get settings_rate_play_title => 'Оценить в Google Play';

  @override
  String get settings_rate_play_subtitle =>
      'Оставьте отзыв и оценку в Play Store';

  @override
  String get settings_report_bug_title => 'Сообщить об ошибке';

  @override
  String get settings_report_bug_subtitle =>
      'Отправить отчет разработчику по email';

  @override
  String get settings_request_feature_title => 'Предложить функцию';

  @override
  String get settings_request_feature_subtitle =>
      'Поделитесь идеями по улучшению Buddy';

  @override
  String get settings_buy_chai_title => 'Угостить разработчика чаем ☕';

  @override
  String get settings_buy_chai_subtitle => 'Поддержите разработку Buddy';

  @override
  String get settings_privacy_policy_title => 'Политика конфиденциальности';

  @override
  String get settings_privacy_policy_subtitle =>
      'Как Buddy защищает ваши данные и уведомления';

  @override
  String get settings_terms_title => 'Условия использования';

  @override
  String get settings_terms_subtitle =>
      'Правила и условия использования приложения';

  @override
  String get settings_section_account => 'Аккаунт';

  @override
  String get settings_save_account_title => 'Войти / Сохранить аккаунт';

  @override
  String get settings_save_account_subtitle =>
      'Сохраните все свои гостевые данные навсегда';

  @override
  String get settings_sign_out_title => 'Выйти';

  @override
  String get settings_sign_out_subtitle => 'Безопасный выход из аккаунта';

  @override
  String get settings_delete_account_title => 'Удалить аккаунт';

  @override
  String get settings_delete_account_subtitle =>
      'Безвозвратно удалить аккаунт и данные из облака';

  @override
  String get settings_action_msg_wait => 'Пожалуйста, подождите...';

  @override
  String get settings_action_msg_wait_moment =>
      'Пожалуйста, подождите минуту...';

  @override
  String get settings_logout_dialog_title => 'Выйти?';

  @override
  String get settings_logout_dialog_msg =>
      'Вам потребуется войти снова, чтобы получить доступ к вашим данным.';

  @override
  String get settings_btn_logout => 'Выйти';

  @override
  String get settings_action_msg_logging_out => 'Выход...';

  @override
  String get settings_delete_account_dialog_title => 'Удалить аккаунт?';

  @override
  String get settings_delete_account_dialog_msg =>
      'Это безвозвратно удалит ваш аккаунт и ВСЕ ваши данные (транзакции, категории, долги, настройки). Это действие НЕЛЬЗЯ отменить.';

  @override
  String get settings_action_msg_deleting => 'Удаление аккаунта...';

  @override
  String get settings_snack_account_deleted => 'Аккаунт успешно удален';

  @override
  String get settings_reauth_dialog_title => 'Требуется подтверждение';

  @override
  String get settings_reauth_dialog_msg =>
      'Google требует подтверждения личности для удаления аккаунта. Подтвердить через Google сейчас?';

  @override
  String get settings_btn_verify_delete => 'Подтвердить и удалить';

  @override
  String get settings_snack_deletion_cancelled => 'Удаление аккаунта отменено.';

  @override
  String get settings_action_msg_verifying_identity =>
      'Подтверждение личности...';

  @override
  String get settings_snack_google_cancelled =>
      'Подтверждение Google отменено. Аккаунт не был удален.';

  @override
  String get settings_action_msg_verifying_password => 'Проверка пароля...';

  @override
  String get settings_snack_incorrect_password =>
      'Неверный пароль. Аккаунт не удален.';

  @override
  String get settings_btn_cancel => 'Отмена';

  @override
  String get settings_btn_delete => 'Удалить';

  @override
  String get settings_btn_confirm => 'Подтвердить';

  @override
  String get settings_type_delete_title => 'Окончательное подтверждение';

  @override
  String get settings_type_delete_prefix => 'Введите ';

  @override
  String get settings_type_delete_keyword => 'УДАЛИТЬ';

  @override
  String get settings_type_delete_suffix =>
      ' для безвозвратного удаления аккаунта и всех данных.';

  @override
  String get settings_type_delete_hint => 'УДАЛИТЬ';

  @override
  String get settings_btn_delete_forever => 'Удалить навсегда';

  @override
  String get settings_password_dialog_title => 'Введите пароль еще раз';

  @override
  String get settings_password_dialog_msg =>
      'В целях безопасности введите ваш пароль еще раз для подтверждения удаления аккаунта.';

  @override
  String get settings_password_dialog_hint => 'Пароль';

  @override
  String settings_footer_version(String version) {
    return 'Buddy $version';
  }

  @override
  String get settings_footer_tagline =>
      'Создано для простого управления личными финансами';

  @override
  String get settings_export_csv => 'Экспорт в CSV';

  @override
  String get settings_export_csv_subtitle =>
      'Экспортировать транзакции в файл CSV стандарта RFC-4180';

  @override
  String get csv_export_title => 'Экспорт в CSV';

  @override
  String get csv_export_range_all => 'За все время';

  @override
  String get csv_export_range_this_month => 'За этот месяц';

  @override
  String get csv_export_range_custom => 'Свой диапазон дат';

  @override
  String get csv_export_select_range => 'Выберите диапазон дат';

  @override
  String get csv_export_empty => 'Нет транзакций для экспорта';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Экспортировано $count транзакций',
      many: 'Экспортировано $count транзакций',
      few: 'Экспортировано $count транзакции',
      one: 'Экспортирована $count транзакция',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject => 'Экспорт транзакций Buddy';

  @override
  String csv_export_share_text(int count) {
    return 'Экспортировано транзакций из Buddy: $count';
  }

  @override
  String get csv_export_saved_title => 'Сохранено в «Загрузки»';

  @override
  String csv_export_saved_message(String fileName) {
    return 'Сохранено в «Загрузки» как $fileName';
  }

  @override
  String get common_share => 'Поделиться';

  @override
  String get settings_import_csv => 'Импорт из CSV';

  @override
  String get settings_import_csv_subtitle =>
      'Импортировать транзакции из любого банковского или трекер-файла CSV';

  @override
  String get csv_import_title => 'Импорт из CSV';

  @override
  String get csv_import_empty_file => 'Выбранный файл пуст.';

  @override
  String get csv_excel_file_unsupported =>
      'Это файл Excel. Откройте его и выберите «Сохранить как > CSV», затем импортируйте CSV.';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return 'Файл содержит $count строк, что превышает безопасный лимит в $max строк.';
  }

  @override
  String get csv_import_format => 'Формат';

  @override
  String get csv_import_encoding => 'Кодировка';

  @override
  String get csv_import_delimiter => 'Разделитель';

  @override
  String get csv_import_date_format => 'Формат даты';

  @override
  String get csv_import_format_autodetect => 'Автоопределение';

  @override
  String get csv_import_format_buddy => 'Экспорт Buddy';

  @override
  String get csv_import_format_other => 'Другой CSV-файл';

  @override
  String get csv_import_format_generic => 'Другой CSV-файл';

  @override
  String get csv_import_delimiter_comma => 'Запятая (,)';

  @override
  String get csv_import_delimiter_semicolon => 'Точка с запятой (;)';

  @override
  String get csv_import_delimiter_tab => 'Табуляция';

  @override
  String get csv_import_delimiter_pipe => 'Вертикальная черта (|)';

  @override
  String get csv_import_date_auto => 'Авто';

  @override
  String get csv_import_date_day_first => 'ДД/ММ/ГГГГ';

  @override
  String get csv_import_date_month_first => 'ММ/ДД/ГГГГ';

  @override
  String get csv_import_encoding_utf8 => 'UTF-8';

  @override
  String get csv_import_encoding_windows1256 => 'Windows-1256 (Арабская)';

  @override
  String get csv_import_encoding_windows1252 =>
      'Windows-1252 (Западноевропейская)';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count готово',
      many: '$count готово',
      few: '$count готовы',
      one: '$count готова',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дубликатов',
      many: '$count дубликатов',
      few: '$count дубликата',
      one: '$count дубликат',
    );
    return '$_temp0';
  }

  @override
  String csv_import_errors_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ошибок',
      many: '$count ошибок',
      few: '$count ошибки',
      one: '$count ошибка',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Пропущено $count переводов',
      many: 'Пропущено $count переводов',
      few: 'Пропущено $count перевода',
      one: 'Пропущен $count перевод',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return 'Пропущенные дубликаты ($count)';
  }

  @override
  String get csv_import_duplicates_toggle =>
      'Все равно импортировать дубликаты';

  @override
  String csv_import_transfers_title(int count) {
    return 'Пропущенные переводы ($count)';
  }

  @override
  String get csv_import_transfers_toggle => 'Все равно импортировать переводы';

  @override
  String csv_import_errors_title(int count) {
    return 'Строки с ошибками ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return 'Предпросмотр (первые $shown из $total строк)';
  }

  @override
  String get csv_import_category_mapping_title => 'Сопоставление категорий';

  @override
  String get csv_import_category_mapping_button => 'Сопоставить категории';

  @override
  String get csv_import_category_mapping_subtitle =>
      'Сопоставьте исходные категории с категориями Buddy';

  @override
  String get csv_import_column_mapping_title => 'Сопоставление столбцов';

  @override
  String get csv_import_change_columns_button => 'Изменить столбцы';

  @override
  String get csv_import_column_col_date => 'Дата';

  @override
  String get csv_import_column_col_time => 'Время';

  @override
  String get csv_import_column_col_amount => 'Сумма';

  @override
  String get csv_import_column_col_income => 'Сумма дохода';

  @override
  String get csv_import_column_col_expense => 'Сумма расхода';

  @override
  String get csv_import_column_col_type => 'Тип';

  @override
  String get csv_import_column_col_category => 'Категория';

  @override
  String get csv_import_column_col_note => 'Заметка';

  @override
  String get csv_import_column_col_wallet => 'Кошелек / Счет (игнорируется)';

  @override
  String get csv_import_column_col_currency => 'Валюта (игнорируется)';

  @override
  String get csv_import_column_col_ignore => 'Игнорировать';

  @override
  String get csv_import_column_apply => 'Применить сопоставление столбцов';

  @override
  String get csv_import_column_required_error =>
      'Пожалуйста, выберите столбцы Даты и Суммы (или раздельные Доход/Расход)';

  @override
  String csv_import_writes_count(int count) {
    return 'Операций записи: $count';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count транзакций',
      many: '$count транзакций',
      few: '$count транзакции',
      one: '$count транзакцию',
    );
    return 'Импортировать $_temp0';
  }

  @override
  String get csv_import_preview_mode_notice =>
      'Режим предпросмотра импорта (Этап B2). Данные еще не записаны.';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return 'Этот файл содержит кошельков/счетов: $count. Все транзакции будут импортированы в один ваш аккаунт Buddy.';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return 'Этот файл содержит валют: $count. Все транзакции будут импортированы в вашу текущую валюту.';
  }

  @override
  String csv_import_row_number(int number) {
    return 'Строка $number';
  }

  @override
  String get csv_import_cat_mapping_expense_section => 'Категории расходов';

  @override
  String get csv_import_cat_mapping_income_section => 'Категории доходов';

  @override
  String csv_import_cat_create_new(String name) {
    return 'Создать новую «$name»';
  }

  @override
  String get csv_import_cat_status_exact => 'Точное';

  @override
  String get csv_import_cat_status_alias => 'Сопоставлено';

  @override
  String get csv_import_cat_status_unmatched => 'Не сопоставлено';

  @override
  String get settings_undo_import => 'Отменить импорт';

  @override
  String get settings_undo_import_subtitle =>
      'Откатить недавние импорты CSV и удалить импортированные транзакции';

  @override
  String get csv_import_progress_title => 'Импорт транзакций';

  @override
  String csv_import_progress_status(int completed, int total) {
    return 'Импортировано $completed из $total транзакций...';
  }

  @override
  String get csv_import_progress_offline =>
      'Сохранено на устройстве, синхронизируется при подключении к сети';

  @override
  String get csv_import_cancel_button => 'Отмена';

  @override
  String get csv_import_cancel_confirm_title => 'Отменить импорт?';

  @override
  String get csv_import_cancel_confirm_message =>
      'Вы уверены, что хотите остановить импорт? Все уже сохраненные транзакции останутся в аккаунте и их можно будет отменить позже.';

  @override
  String get csv_import_cancel_confirm_yes => 'Отменить импорт';

  @override
  String get csv_import_cancel_confirm_no => 'Продолжить импорт';

  @override
  String get csv_import_success_title => 'Импорт завершен';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count транзакций',
      many: '$count транзакций',
      few: '$count транзакции',
      one: '$count транзакция',
    );
    return 'Успешно импортировано $_temp0';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count транзакций сохранено',
      many: '$count транзакций сохранено',
      few: '$count транзакции сохранены',
      one: '$count транзакция сохранена',
    );
    return '$_temp0 локально. Синхронизируется при подключении к сети.';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сохранено $count транзакций',
      many: 'Сохранено $count транзакций',
      few: 'Сохранено $count транзакции',
      one: 'Сохранена $count транзакция',
    );
    return 'Импорт отменен. $_temp0.';
  }

  @override
  String get csv_import_undo_action => 'Отменить';

  @override
  String get csv_import_undo_title => 'Отмена импорта';

  @override
  String get csv_import_undo_confirm_title =>
      'Удалить импортированные транзакции?';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return 'Вы уверены, что хотите удалить транзакций ($count), импортированных $date? Любые внесенные в них изменения также будут удалены.';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return 'Также удалить неиспользуемые категории, созданные во время этого импорта ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count импортированных транзакций',
      many: '$count импортированных транзакций',
      few: '$count импортированные транзакции',
      one: '$count импортированная транзакция',
    );
    return 'Успешно удалено $_temp0';
  }

  @override
  String get csv_import_undo_already_undone =>
      'Этот пакет импорта уже был отменен';

  @override
  String get csv_import_no_batches_to_undo =>
      'Нет недавних импортов для отмены';

  @override
  String get csv_import_select_batch_to_undo => 'Выберите импорт для отмены';

  @override
  String get csv_import_quota_warning =>
      'Большие объемы импорта могут израсходовать значительную часть ежедневной квоты Firebase';

  @override
  String get common_skip => 'Пропустить';

  @override
  String get common_continue => 'Продолжить';

  @override
  String get common_now => 'сейчас';

  @override
  String get common_just_now => 'Только что';

  @override
  String get common_not_now => 'Не сейчас';

  @override
  String get auth_already_have_account => 'Уже есть аккаунт?  ';

  @override
  String get auth_sign_in => 'Войти';

  @override
  String get onboarding_step0_headline => 'Выберите язык';

  @override
  String get onboarding_step0_body =>
      'Вы можете изменить его в любое время в Настройках.';

  @override
  String get onboarding_step1_headline =>
      'Где вы находитесь?\nВыберите вашу валюту.';

  @override
  String get onboarding_step1_body =>
      'Автоотслеживание и знаки валют будут настроены специально для вашей страны.';

  @override
  String get onboarding_step2_headline => 'Ваши расходы\nзаписываются сами.';

  @override
  String get onboarding_step2_body =>
      'Оплачивайте покупки через любой банк или кошелек как обычно. Buddy распознает уведомление об оплате и сохранит его для вас.';

  @override
  String get onboarding_step3_headline =>
      'Мы никогда не читаем\nваши пароли и коды из SMS.';

  @override
  String get onboarding_step3_body =>
      'Оповещения фильтруются прямо на вашем телефоне. Одноразовые коды и личные чаты полностью игнорируются.';

  @override
  String onboarding_step4_headline(String symbol) {
    return 'Все профессиональные функции.\n${symbol}0 навсегда.';
  }

  @override
  String get onboarding_step4_body =>
      'Тепловые карты, аналитика категорий и учет долгов друзей доступны с первого дня.';

  @override
  String get onboarding_step4_cta => 'Начать бесплатно';

  @override
  String get onboarding_footer_free_forever =>
      'Бесплатно навсегда. Без рекламы. Конфиденциально по дизайну.';

  @override
  String get onboarding_permission_title => 'Разрешить доступ к уведомлениям';

  @override
  String get onboarding_permission_body =>
      'Buddy читает банковские и платежные оповещения на вашем телефоне, чтобы записывать расходы за вас. Одноразовые коды (OTP) и личные сообщения игнорируются, и вы можете отключить доступ в любой момент в Настройках.';

  @override
  String get onboarding_permission_allow => 'Разрешить и продолжить';

  @override
  String get onboarding_stage_bank_alert => 'Банковское оповещение';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return 'Оплачено $amount в $merchant через $channel';
  }

  @override
  String get onboarding_categorized_and_logged => 'Категоризировано и записано';

  @override
  String get onboarding_reading_alert => 'Чтение оповещения…';

  @override
  String get onboarding_filter_active_title => 'Локальный фильтр активен';

  @override
  String get onboarding_filter_active_subtitle =>
      'Используются только оповещения о платежах. Ничего больше.';

  @override
  String get onboarding_sample_otp_title => 'Ваш код входа: 482910';

  @override
  String get onboarding_sample_otp_sub => 'SMS с одноразовым кодом';

  @override
  String get onboarding_badge_ignored => 'ПРОПУЩЕНО';

  @override
  String get onboarding_sample_chat_title => 'Привет, встретимся на обед?';

  @override
  String get onboarding_sample_chat_sub => 'Личный чат';

  @override
  String get onboarding_sample_bank_sub =>
      'Подтвержденное оповещение о банковской операции';

  @override
  String get onboarding_badge_logged => 'ЗАПИСАНО';

  @override
  String get onboarding_tab_heatmaps => 'Тепловые карты';

  @override
  String get onboarding_tab_borrow_lend => 'Долги и займы';

  @override
  String get onboarding_tab_categories => 'Категории';

  @override
  String onboarding_heatmap_title(String month) {
    return 'Тепловая карта расходов за $month';
  }

  @override
  String get onboarding_heatmap_daily_avg => 'В ср. за день';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return 'Пик ($monthShort 5)';
  }

  @override
  String get onboarding_debt_tracker_title => 'Учет долгов и займов';

  @override
  String get onboarding_sample_debt_sub =>
      'Дано в долг • Разделение счета за ужин';

  @override
  String get onboarding_sample_debt_due => 'Срок через 3 дня';

  @override
  String get onboarding_sample_debt_settle => 'Погасить в 1 касание';

  @override
  String get onboarding_top_categories_title => 'Главные категории расходов';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return 'Всего $symbol$amount';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return '$pct% от общего • $count транзакций';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return '${symbol}0 / навсегда';
  }

  @override
  String get onboarding_no_subscriptions => 'Без подписок. Без рекламы.';

  @override
  String get onboarding_pro_unlocked =>
      'Все премиум-функции доступны с первого дня.';

  @override
  String get onboarding_country_title =>
      'Где вы находитесь?\nВыберите вашу валюту.';

  @override
  String get onboarding_country_search_hint =>
      'Поиск по 195+ странам или валютам...';

  @override
  String get onboarding_country_no_match => 'Подходящая страна не найдена';

  @override
  String get onboarding_country_no_match_hint =>
      'Нажмите «Другое» в списке выше или проверьте написание';

  @override
  String onboarding_country_private_badge(String symbol) {
    return '100% конфиденциально • Без логина в банк • ${symbol}0 навсегда';
  }

  @override
  String get onboarding_pride_title_in =>
      'С гордостью оптимизировано для Индии 🇮🇳';

  @override
  String get onboarding_pride_title_ae => 'Оптимизировано для ОАЭ 🇦🇪';

  @override
  String get onboarding_pride_title_us => 'Создано для США 🇺🇸';

  @override
  String get onboarding_pride_title_gb => 'Настроено для Великобритании 🇬🇧';

  @override
  String get onboarding_pride_title_sa =>
      'С гордостью создано для Саудовской Аравии 🇸🇦';

  @override
  String get onboarding_pride_title_ca => 'Настроено для Канады 🇨🇦';

  @override
  String get onboarding_pride_title_au => 'Оптимизировано для Австралии 🇦🇺';

  @override
  String get onboarding_pride_title_sg => 'Настроено для Сингапура 🇸🇬';

  @override
  String get onboarding_pride_title_pk => 'Настроено для Пакистана 🇵🇰';

  @override
  String get onboarding_pride_title_bd => 'Настроено для Бангладеш 🇧🇩';

  @override
  String get onboarding_pride_title_ng => 'Настроено для Нигерии 🇳🇬';

  @override
  String get onboarding_pride_title_ke => 'Настроено для Кении 🇰🇪';

  @override
  String get onboarding_pride_title_de => 'Оптимизировано для Германии 🇩🇪';

  @override
  String get onboarding_pride_title_fr => 'Оптимизировано для Франции 🇫🇷';

  @override
  String get onboarding_pride_title_jp => 'Настроено для Японии 🇯🇵';

  @override
  String get onboarding_pride_title_br => 'Настроено для Бразилии 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return 'Настроено для $name $flag';
  }

  @override
  String get onboarding_pride_sub_in =>
      'Автоопределение UPI и 40+ индийских банков в ₹ (INR)';

  @override
  String get onboarding_pride_sub_ae =>
      'Автоопределение ENBD, ADCB, FAB и карт в AED';

  @override
  String get onboarding_pride_sub_us =>
      'Автоопределение Chase, BoA, Amex и Apple Pay в \$';

  @override
  String get onboarding_pride_sub_gb =>
      'Автоопределение Monzo, Barclays, Revolut и карт в £';

  @override
  String get onboarding_pride_sub_sa =>
      'Автоопределение Al Rajhi, SNB, Riyad и mada в SAR';

  @override
  String get onboarding_pride_sub_ca =>
      'Автоопределение RBC, TD, Scotiabank и Interac в CA\$';

  @override
  String get onboarding_pride_sub_au =>
      'Автоопределение CommBank, ANZ, NAB и карт в A\$';

  @override
  String get onboarding_pride_sub_sg =>
      'Автоопределение DBS, OCBC, UOB и PayNow в S\$';

  @override
  String get onboarding_pride_sub_pk =>
      'Автоопределение HBL, Meezan, Easypaisa и JazzCash в ₨';

  @override
  String get onboarding_pride_sub_bd =>
      'Автоопределение bKash, Nagad, City Bank в ৳ (BDT)';

  @override
  String get onboarding_pride_sub_ng =>
      'Автоопределение GTBank, Zenith, Access и OPay в ₦ (NGN)';

  @override
  String get onboarding_pride_sub_ke =>
      'Автоопределение M-Pesa, KCB, Equity Bank в KSh (KES)';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return '100% локальное конфиденциальное отслеживание в $symbol ($code)';
  }

  @override
  String get category_food_and_dining => 'Еда и рестораны';

  @override
  String get category_groceries => 'Продукты';

  @override
  String get category_transport => 'Транспорт';

  @override
  String get category_fuel => 'Топливо';

  @override
  String get category_gym_and_fitness => 'Спорт и фитнес';

  @override
  String get category_medical => 'Медицина';

  @override
  String get category_education => 'Образование';

  @override
  String get category_rent => 'Аренда';

  @override
  String get category_bills_and_utilities => 'Коммунальные услуги';

  @override
  String get category_recharge => 'Связь и интернет';

  @override
  String get category_coffee => 'Кофе';

  @override
  String get category_travel => 'Путешествия';

  @override
  String get category_party => 'Развлечения';

  @override
  String get category_gifts_and_charity => 'Подарки и благотворительность';

  @override
  String get category_subscriptions => 'Подписки';

  @override
  String get category_local_food => 'Местная еда';

  @override
  String get category_wifi => 'Wi-Fi';

  @override
  String get category_lending => 'Дача в долг';

  @override
  String get category_salary => 'Зарплата';

  @override
  String get category_freelance => 'Фриланс';

  @override
  String get category_business => 'Бизнес';

  @override
  String get category_investment => 'Инвестиции';

  @override
  String get category_interest => 'Проценты';

  @override
  String get category_refund => 'Возврат средств';

  @override
  String get category_gift => 'Подарок';

  @override
  String get category_cashback => 'Кэшбэк';

  @override
  String get category_rental_income => 'Доход от аренды';

  @override
  String get category_borrowing => 'Взятие в долг';

  @override
  String get category_other => 'Другое';

  @override
  String get type_income => 'Доход';

  @override
  String get type_expense => 'Расход';

  @override
  String onboarding_step_indicator(int current, int total) {
    return 'Шаг $current из $total';
  }

  @override
  String get auth_sign_in_button => 'Войти';

  @override
  String get auth_create_account => 'Создать аккаунт';

  @override
  String get auth_no_internet =>
      'Нет подключения к интернету. Проверьте соединение с сетью.';

  @override
  String get auth_login_success => 'Успешный вход!';

  @override
  String get auth_google_success => 'Успешный вход через Google!';

  @override
  String get auth_sign_in_cancelled => 'Вход отменен';

  @override
  String get auth_guest_success => 'Продолжение в качестве гостя';

  @override
  String get auth_enter_email_first => 'Сначала введите ваш email в поле выше';

  @override
  String get auth_password_reset_sent =>
      'Ссылка для сброса пароля отправлена! Проверьте входящие сообщения.';

  @override
  String get auth_welcome_back => 'С возвращением';

  @override
  String get auth_sign_in_subtitle => 'Войдите в свой аккаунт Buddy';

  @override
  String get auth_label_email_address => 'EMAIL';

  @override
  String get auth_hint_email => 'Введите ваш email';

  @override
  String get auth_error_enter_email => 'Пожалуйста, введите ваш email';

  @override
  String get auth_error_valid_email => 'Введите корректный адрес email';

  @override
  String get auth_label_password => 'ПАРОЛЬ';

  @override
  String get auth_hint_password => 'Введите ваш пароль';

  @override
  String get auth_error_enter_password => 'Пожалуйста, введите ваш пароль';

  @override
  String get auth_error_password_min_length =>
      'Пароль должен содержать не менее 6 символов';

  @override
  String get auth_forgot_password => 'Забыли пароль?';

  @override
  String get auth_signing_in => 'Вход...';

  @override
  String get auth_or_continue_with => 'ИЛИ ПРОДОЛЖИТЬ С';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => 'Гость';

  @override
  String get auth_dont_have_account => 'Нет аккаунта? ';

  @override
  String get auth_signup_success => 'Аккаунт успешно создан!';

  @override
  String get auth_signup_subtitle => 'Начните легко отслеживать свои финансы';

  @override
  String get auth_label_full_name => 'ПОЛНОЕ ИМЯ';

  @override
  String get auth_hint_full_name => 'Введите ваше полное имя';

  @override
  String get auth_error_enter_name => 'Пожалуйста, введите ваше имя';

  @override
  String get auth_error_name_min_length =>
      'Имя должно содержать не менее 2 символов';

  @override
  String get auth_hint_email_example => 'name@example.com';

  @override
  String get auth_hint_password_min => 'Не менее 6 символов';

  @override
  String get auth_error_enter_password_signup => 'Пожалуйста, введите пароль';

  @override
  String get auth_label_confirm_password => 'ПОДТВЕРДИТЕ ПАРОЛЬ';

  @override
  String get auth_hint_confirm_password => 'Введите пароль еще раз';

  @override
  String get auth_error_confirm_password =>
      'Пожалуйста, подтвердите ваш пароль';

  @override
  String get auth_error_passwords_do_not_match => 'Пароли не совпадают';

  @override
  String get auth_creating_account => 'Создание аккаунта...';

  @override
  String get common_or => 'ИЛИ';

  @override
  String get auth_continue_with_google => 'Продолжить с Google';

  @override
  String get auth_already_have_account_prompt => 'Уже есть аккаунт? ';

  @override
  String get auth_explore_as_guest => 'Попробовать как Гость без регистрации';

  @override
  String get auth_password_weak => 'Слабый (используйте 8+ символов и цифры)';

  @override
  String get auth_password_good => 'Хороший пароль';

  @override
  String get auth_password_strong => 'Надежный пароль';

  @override
  String get auth_password_min_chars => 'Минимум 6 символов';

  @override
  String get auth_trust_encryption =>
      '256-битное AES-шифрование  •  Офлайн-режим  •  Конфиденциально';

  @override
  String get auth_trust_consent =>
      'Ваши финансовые данные никогда не покидают ваше устройство без вашего согласия.';

  @override
  String get date_today => 'Сегодня';

  @override
  String get date_yesterday => 'Вчера';

  @override
  String get home_greeting_morning => 'Доброе утро,';

  @override
  String get home_greeting_afternoon => 'Добрый день,';

  @override
  String get home_greeting_evening => 'Добрый вечер,';

  @override
  String get home_balance_label => 'Баланс';

  @override
  String get home_monthly_income_label => 'Доходы за месяц';

  @override
  String get home_monthly_expenses_label => 'Расходы за месяц';

  @override
  String get home_tab_balance => 'Баланс';

  @override
  String get home_tab_income => 'Доходы';

  @override
  String get home_tab_expense => 'Расход';

  @override
  String get home_badge_net_available => 'Доступный остаток';

  @override
  String get home_badge_deficit => 'Дефицит за этот месяц';

  @override
  String get home_badge_received => 'Всего получено за этот месяц';

  @override
  String get home_badge_spent => 'Всего потрачено за этот месяц';

  @override
  String get home_badge_debts_excluded => 'Без учета долгов';

  @override
  String get home_header_recent_income => 'Недавние доходы';

  @override
  String get home_header_recent_expenses => 'Недавние расходы';

  @override
  String get home_header_recent_transactions => 'Недавние транзакции';

  @override
  String get home_header_history => 'История';

  @override
  String get home_empty_income_title => 'Нет доходов';

  @override
  String get home_empty_expenses_title => 'Нет расходов';

  @override
  String get home_empty_transactions_title => 'Пока нет транзакций';

  @override
  String get home_empty_income_sub => 'Нажмите, чтобы добавить доход';

  @override
  String get home_empty_expenses_sub => 'Нажмите, чтобы добавить расход';

  @override
  String get home_empty_transactions_sub =>
      'Нажмите, чтобы добавить первую транзакцию';

  @override
  String get home_cta_view_all_income => 'Посмотреть все доходы в Истории';

  @override
  String get home_cta_view_all_expenses => 'Посмотреть все расходы в Истории';

  @override
  String get home_cta_view_all_transactions =>
      'Посмотреть все транзакции в Истории';

  @override
  String get home_prompt_active_snackbar =>
      'Автоотслеживание активно! SMS от банков и платежей будут записываться автоматически.';

  @override
  String get home_prompt_title => 'Включить автоотслеживание?';

  @override
  String get home_prompt_desc =>
      'Buddy может автоматически отслеживать ваши расходы, безопасно считывая уведомления от банков и платежных систем, чтобы вам не приходилось вводить их вручную.';

  @override
  String get home_prompt_f1_title => 'Мгновенно и без лишних действий';

  @override
  String get home_prompt_f1_desc =>
      'Автоматически записывает расходы из банковских SMS и уведомлений';

  @override
  String get home_prompt_f2_title => '100% конфиденциально и на устройстве';

  @override
  String get home_prompt_f2_desc =>
      'Уведомления обрабатываются локально. Данные SMS никогда не покидают ваше устройство';

  @override
  String get home_prompt_f3_title => 'Полный контроль в любое время';

  @override
  String get home_prompt_f3_desc =>
      'Приостановите или выключите в любой момент в Настройках';

  @override
  String get home_prompt_enable_snackbar =>
      'Включите «Buddy» в настройках доступа к уведомлениям для запуска автоотслеживания!';

  @override
  String get home_prompt_btn_turn_on => 'Включить автоотслеживание';

  @override
  String get home_prompt_btn_maybe_later => 'Может быть позже';

  @override
  String get txn_edit_title => 'Редактировать транзакцию';

  @override
  String get txn_new_title => 'Новая транзакция';

  @override
  String get txn_record_expense_subtitle => 'Записать совершенный расход';

  @override
  String get txn_record_income_subtitle => 'Записать полученный доход';

  @override
  String get txn_amount_label => 'Сумма';

  @override
  String get txn_category_label => 'Категория';

  @override
  String get txn_note_optional_label => 'Заметка (необязательно)';

  @override
  String get txn_date_label => 'Дата';

  @override
  String get txn_note_hint => 'напр., Обед с друзьями, Продукты...';

  @override
  String txn_view_all_categories(int count) {
    return 'Все ($count)';
  }

  @override
  String txn_more_count(int count) {
    return 'Еще ($count)';
  }

  @override
  String get txn_category_selected => 'Выбрано';

  @override
  String get txn_more_categories => 'Другие категории';

  @override
  String txn_more_options_count(int count) {
    return '+$count других вариантов';
  }

  @override
  String get txn_view_all_category_options =>
      'Посмотреть все варианты категорий';

  @override
  String get txn_expense_categories_title => 'Категории расходов';

  @override
  String get txn_income_categories_title => 'Категории доходов';

  @override
  String txn_categories_available(int count) {
    return 'Доступно категорий: $count';
  }

  @override
  String get txn_search_categories_hint => 'Поиск категорий...';

  @override
  String get txn_no_categories_found => 'Категории не найдены';

  @override
  String get txn_delete_category_title => 'Удалить категорию?';

  @override
  String txn_delete_category_confirm(String name) {
    return 'Вы уверены, что хотите удалить «$name»?\n\nСуществующие транзакции с этой категорией останутся неизменными, но категория будет удалена из вашего списка.';
  }

  @override
  String txn_category_deleted(String name) {
    return 'Категория «$name» удалена';
  }

  @override
  String txn_delete_category_error(String error) {
    return 'Не удалось удалить категорию: $error';
  }

  @override
  String get txn_update_expense => 'Обновить расход';

  @override
  String get txn_update_income => 'Обновить доход';

  @override
  String get txn_save_expense => 'Сохранить расход';

  @override
  String get txn_save_income => 'Сохранить доход';

  @override
  String get txn_error_enter_amount => 'Пожалуйста, введите сумму';

  @override
  String get txn_error_valid_amount => 'Пожалуйста, введите корректную сумму';

  @override
  String get txn_error_select_category => 'Пожалуйста, выберите категорию';

  @override
  String get txn_updated_online => 'Транзакция обновлена!';

  @override
  String get txn_updated_offline =>
      'Транзакция обновлена локально! (Синхронизируется при подключении к сети)';

  @override
  String get txn_saved_online => 'Транзакция сохранена!';

  @override
  String get txn_saved_offline =>
      'Транзакция сохранена локально! (Синхронизируется при подключении к сети)';

  @override
  String get txn_save_failed =>
      'Не удалось сохранить. Пожалуйста, попробуйте еще раз.';

  @override
  String get cat_create_title => 'Создать категорию';

  @override
  String get cat_add_custom_expense => 'Добавить свою категорию расходов';

  @override
  String get cat_add_custom_income => 'Добавить свою категорию доходов';

  @override
  String get cat_preview_default => 'Предпросмотр категории';

  @override
  String get cat_expense_custom_subtitle => 'Расход • Своя категория';

  @override
  String get cat_income_custom_subtitle => 'Доход • Своя категория';

  @override
  String get cat_preview_badge => 'ПРЕДПРОСМОТР';

  @override
  String get cat_name_label => 'Название категории';

  @override
  String get cat_name_hint => 'напр., Кофейни, Книги, Спортзал';

  @override
  String get cat_color_label => 'Цвет категории';

  @override
  String get cat_choose_icon_label => 'Выберите иконку';

  @override
  String get cat_save_button => 'Сохранить категорию';

  @override
  String cat_added_success(String name) {
    return 'Категория «$name» добавлена';
  }

  @override
  String get detail_appbar_title => 'Детали транзакции';

  @override
  String get detail_subtitle_income => 'Доход • Записано в Buddy';

  @override
  String get detail_subtitle_expense => 'Расход • Записано в Buddy';

  @override
  String get detail_badge_auto => 'Авто';

  @override
  String get detail_total_income_received => 'Всего получено дохода';

  @override
  String get detail_total_amount_spent => 'Всего потрачено';

  @override
  String get detail_recorded_in_buddy => 'Записано в Buddy';

  @override
  String get detail_meta_time_label => 'Время';

  @override
  String get detail_meta_time_subvalue => 'Записано в';

  @override
  String get detail_meta_category_subvalue => 'Классификация';

  @override
  String get detail_meta_id_label => 'ID транзакции';

  @override
  String get detail_meta_id_subvalue => 'Системный номер';

  @override
  String get detail_entry_source_header => 'ИСТОЧНИК ЗАПИСИ';

  @override
  String get detail_source_manual_name => 'Вручную';

  @override
  String get detail_source_manual_sub => 'Создано вручную в Buddy';

  @override
  String get detail_source_manual_badge => 'Вручную';

  @override
  String get detail_source_bank_sms => 'SMS от банка';

  @override
  String get detail_source_smart_auto => 'Умное автоопределение';

  @override
  String get detail_source_auto_payment => 'Автоопределенный платеж';

  @override
  String get detail_source_auto_bank_alert =>
      'Автоопределенное оповещение банка';

  @override
  String get detail_source_smart_sms => 'Умное определение по SMS';

  @override
  String get detail_source_auto_sms => 'Автоопределено по SMS';

  @override
  String get detail_source_auto_generic => 'Автоопределено';

  @override
  String get detail_source_auto_app => 'Автоопределено из приложения';

  @override
  String get detail_source_auto_card => 'Автоопределено по карте/платежу';

  @override
  String get detail_notes_and_remarks => 'ЗАМЕТКИ И ПРИМЕЧАНИЯ';

  @override
  String get detail_open_receipt => 'Открыть квитанцию';

  @override
  String get detail_sheet_title => 'Квитанция и экспорт';

  @override
  String get detail_sheet_subtitle => 'Цифровая выписка в формате PDF готова';

  @override
  String get detail_action_open_title => 'Открыть документ';

  @override
  String get detail_action_open_sub =>
      'Просмотреть квитанцию высокого разрешения на устройстве';

  @override
  String get detail_action_share_title => 'Поделиться PDF-квитанцией';

  @override
  String get detail_action_share_sub =>
      'Отправить через Telegram, WhatsApp, Почту или AirDrop';

  @override
  String get detail_action_print_title => 'Печать квитанции';

  @override
  String get detail_action_print_sub => 'Отправить на беспроводной принтер';

  @override
  String get detail_delete_title => 'Удалить транзакцию?';

  @override
  String get detail_delete_confirm =>
      'Вы уверены, что хотите удалить эту транзакцию? Это действие нельзя отменить.';

  @override
  String detail_pdf_error(String error) {
    return 'Ошибка создания PDF: $error';
  }

  @override
  String get filtered_title_all => 'Все транзакции';

  @override
  String get filtered_title_income => 'Доходы';

  @override
  String get filtered_title_expense => 'Расходы';

  @override
  String get filtered_toggle_today => 'Сегодня';

  @override
  String get filtered_toggle_this_month => 'Этот месяц';

  @override
  String get filtered_total_label => 'Всего';

  @override
  String get filtered_empty_all => 'Нет транзакций';

  @override
  String get filtered_empty_income => 'Нет доходов';

  @override
  String get filtered_empty_expense => 'Нет расходов';

  @override
  String filtered_empty_for_date(String date) {
    return 'за $date';
  }

  @override
  String get stats_appbar_title => 'Статистика';

  @override
  String get stats_pdf_no_txns => 'Транзакции за этот период не найдены';

  @override
  String get stats_report_daily => 'Ежедневный отчет';

  @override
  String get stats_report_weekly => 'Еженедельный отчет';

  @override
  String get stats_report_monthly => 'Ежемесячный отчет';

  @override
  String get stats_report_yearly => 'Годовой отчет';

  @override
  String get stats_report_ready => 'Отчет готов';

  @override
  String get stats_pdf_open => 'Открыть PDF';

  @override
  String get stats_pdf_share => 'Поделиться PDF';

  @override
  String get stats_pdf_print => 'Печать PDF';

  @override
  String get stats_picker_select_day => 'Выберите день';

  @override
  String get stats_picker_select_week => 'Выберите неделю';

  @override
  String get stats_picker_select_month => 'Выберите месяц';

  @override
  String get stats_picker_select_year => 'Выберите год';

  @override
  String get stats_this_week => 'Эта неделя';

  @override
  String get stats_last_week => 'Прошлая неделя';

  @override
  String get stats_period_day => 'День';

  @override
  String get stats_period_week => 'Неделя';

  @override
  String get stats_period_month => 'Месяц';

  @override
  String get stats_period_year => 'Год';

  @override
  String get stats_mode_chart => 'График';

  @override
  String get stats_mode_calendar => 'Календарь';

  @override
  String get stats_total_spent => 'Всего потрачено';

  @override
  String get stats_total_earned => 'Всего получено';

  @override
  String stats_pct_of_total(String pct) {
    return '$pct% от общего';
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
      other: '$countString категорий',
      many: '$countString категорий',
      few: '$countString категории',
      one: '$countString категория',
    );
    return '$_temp0';
  }

  @override
  String get stats_compare_yesterday => 'со вчерашним днем';

  @override
  String get stats_compare_last_week => 'с прошлой неделей';

  @override
  String get stats_compare_last_month => 'с прошлым месяцем';

  @override
  String get stats_compare_last_year => 'с прошлым годом';

  @override
  String stats_reset_filter(String name) {
    return 'Сбросить: $name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '$pct% по сравнению с $period';
  }

  @override
  String get stats_tap_slice_to_filter => 'Нажмите на сектор для фильтрации';

  @override
  String get stats_no_txns_today => 'Сегодня нет записанных транзакций';

  @override
  String stats_nothing_recorded(String range) {
    return 'Ничего не записано за $range';
  }

  @override
  String get stats_category_breakdown => 'Распределение по категориям';

  @override
  String get stats_reset => 'Сбросить';

  @override
  String get stats_peak_none => 'Нет';

  @override
  String get stats_avg_txn => 'Ср. / транзакция';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString транзакций сегодня',
      many: '$countString транзакций сегодня',
      few: '$countString транзакции сегодня',
      one: '$countString транзакция сегодня',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => 'В среднем в месяц';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString активных месяцев',
      many: '$countString активных месяцев',
      few: '$countString активных месяца',
      one: '$countString активный месяц',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => 'В среднем в день';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString активных дней',
      many: '$countString активных дней',
      few: '$countString активных дня',
      one: '$countString активный день',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => 'Пиковый расход';

  @override
  String get stats_peak_income => 'Пиковый доход';

  @override
  String stats_peak_label(String label) {
    return 'Пик · $label';
  }

  @override
  String get stats_no_activity => 'Нет активности';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString транзакций',
      many: '$countString транзакций',
      few: '$countString транзакции',
      one: '$countString транзакция',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => 'Здесь пока нет расходов';

  @override
  String get stats_empty_title_income => 'Здесь пока нет доходов';

  @override
  String get stats_empty_sub =>
      'Используйте стрелки выше, чтобы выбрать другой период.';

  @override
  String get stats_no_txns_found => 'Транзакции не найдены.';

  @override
  String get debt_snack_separate_on =>
      'Раздельный режим ВКЛ: долги не влияют на баланс основного кошелька';

  @override
  String get debt_snack_separate_off =>
      'Объединенный режим: долги добавляются к балансу основного кошелька';

  @override
  String get debt_title => 'Долги и займы';

  @override
  String get debt_subtitle => 'Учет долгов друзей, займов и возвратов';

  @override
  String get debt_separate_toggle => 'Раздельно';

  @override
  String get debt_hero_net_balance => 'Чистый баланс';

  @override
  String get debt_hero_to_receive_lent => 'К получению (Дано)';

  @override
  String get debt_hero_to_pay_borrowed => 'К выплате (Взято)';

  @override
  String get debt_hero_all_settled => 'Все погашено';

  @override
  String get debt_hero_you_are_owed_net => 'Вам должны (чистый итог)';

  @override
  String get debt_hero_you_owe_net => 'Вы должны (чистый итог)';

  @override
  String get debt_hero_no_pending_dues => 'Нет открытых долгов';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ожидают получения',
      many: '$countString ожидают получения',
      few: '$countString ожидают получения',
      one: '$countString ожидает получения',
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
      other: '$countString к выплате',
      many: '$countString к выплате',
      few: '$countString к выплате',
      one: '$countString к выплате',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => 'К получению';

  @override
  String get debt_tab_to_pay => 'К выплате';

  @override
  String get debt_sync_dialog_title => 'Вести долги раздельно?';

  @override
  String get debt_sync_dialog_subtitle =>
      'Выберите, влияют ли личные долги и займы на баланс вашего основного кошелька.';

  @override
  String get debt_sync_keep_separate => 'Вести раздельно';

  @override
  String get debt_sync_on_desc =>
      'ВКЛ: Долги отображаются только на этой вкладке';

  @override
  String get debt_sync_off_desc =>
      'ВЫКЛ (по умолчанию): Долги объединяются с балансом кошелька';

  @override
  String get debt_sync_bullet1_title =>
      'Когда ВЫКЛ (по умолчанию — объединено)';

  @override
  String get debt_sync_bullet1_desc =>
      'Деньги, которые должны вам, прибавляются к общему балансу. Деньги, которые должны вы, вычитаются. Оба значения отражаются на Главной и в Статистике.';

  @override
  String get debt_sync_bullet2_title => 'Когда ВКЛ (раздельно)';

  @override
  String get debt_sync_bullet2_desc =>
      'Долги и займы остаются только на этой вкладке. Баланс основного кошелька и статистика полностью их игнорируют.';

  @override
  String get debt_sync_bullet3_title => 'Сохраняется в вашем аккаунте';

  @override
  String get debt_sync_bullet3_desc =>
      'Ваш выбор автоматически запоминается при перезапусках и переустановках приложения.';

  @override
  String get debt_sync_got_it => 'Понятно';

  @override
  String get debt_status_all => 'Все';

  @override
  String get debt_status_pending => 'Ожидает';

  @override
  String get debt_status_settled => 'Погашено';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return 'Оплачено вовремя ($date)';
  }

  @override
  String get debt_status_paid_on_time => 'Оплачено вовремя';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return 'Оплачено с опозданием на $days дн. ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return 'Оплачено с опозданием на $days дн.';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return 'Погашено $date';
  }

  @override
  String get debt_status_settled_alone => 'Погашено';

  @override
  String get debt_status_due_today => 'Срок сегодня!';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Просрочено на $count дней',
      many: 'Просрочено на $count дней',
      few: 'Просрочено на $count дня',
      one: 'Просрочено на $count день',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => 'Срок завтра';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Срок через $count дней',
      many: 'Срок через $count дней',
      few: 'Срок через $count дня',
      one: 'Срок через $count день',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => 'Друг (Дано)';

  @override
  String get debt_fallback_friend_borrowed => 'Друг (Взято)';

  @override
  String debt_given_on_date(String date) {
    return 'Дано $date';
  }

  @override
  String debt_taken_on_date(String date) {
    return 'Взято $date';
  }

  @override
  String get debt_repayment_progress => 'Прогресс возврата';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '$percent% • Оплачено $paid из $total';
  }

  @override
  String debt_repay_date(String date) {
    return 'Возврат: $date';
  }

  @override
  String get debt_action_remind => 'Напомнить';

  @override
  String get debt_action_settle => 'Погасить';

  @override
  String get debt_action_repay => 'Вернуть';

  @override
  String get debt_action_reopen => 'Открыть снова';

  @override
  String get debt_empty_filtered_title => 'Нет подходящих записей';

  @override
  String get debt_empty_title => 'Пока нет записей о долгах и займах';

  @override
  String get debt_empty_filtered_subtitle =>
      'Попробуйте выбрать другой фильтр выше';

  @override
  String get debt_empty_subtitle =>
      'Давайте деньги в долг друзьям или ведите учет своих займов.\nВстроенное автоматическое отслеживание расходов и доходов!';

  @override
  String get debt_empty_show_all => 'Показать все записи';

  @override
  String get debt_empty_add_first => 'Добавить первую запись';

  @override
  String get debt_tab_lent => 'Дано в долг';

  @override
  String get debt_tab_borrowed => 'Взято в долг';

  @override
  String get debt_sheet_edit_title => 'Редактировать запись долга';

  @override
  String get debt_sheet_new_lent_title => 'Новая запись: дано в долг';

  @override
  String get debt_sheet_new_borrow_title => 'Новая запись: взято в долг';

  @override
  String get debt_sheet_lent_sub =>
      'Записать сумму, которую вы дали, чтобы вернуть позже';

  @override
  String get debt_sheet_borrow_sub =>
      'Записать сумму, которую вы заняли, чтобы вернуть позже';

  @override
  String get debt_contact_select_title => 'Выбрать из прошлых контактов';

  @override
  String get debt_contact_search_hint => 'Поиск контакта по имени...';

  @override
  String get debt_contact_empty => 'Контакты не найдены';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записей к оплате',
      many: '$count записей к оплате',
      few: '$count записи к оплате',
      one: '$count запись к оплате',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => 'Дата возврата';

  @override
  String get debt_date_lent => 'Дата выдачи';

  @override
  String get debt_date_borrowed => 'Дата займа';

  @override
  String get debt_error_enter_valid_amount =>
      'Пожалуйста, введите корректную сумму';

  @override
  String get debt_error_enter_contact => 'Пожалуйста, введите имя контакта';

  @override
  String get debt_snack_updated_offline =>
      'Запись обновлена локально! (Синхронизируется при подключении к сети)';

  @override
  String get debt_snack_saved_offline =>
      'Запись сохранена локально! (Синхронизируется при подключении к сети)';

  @override
  String get debt_snack_updated => 'Запись обновлена!';

  @override
  String get debt_snack_lent_saved => 'Запись о выдаче долга сохранена!';

  @override
  String get debt_snack_borrow_saved => 'Запись о займе сохранена!';

  @override
  String debt_snack_save_failed(String error) {
    return 'Не удалось сохранить: $error';
  }

  @override
  String get debt_error_enter_amount => 'Введите сумму';

  @override
  String get debt_error_enter_valid_number => 'Введите корректное число';

  @override
  String get debt_amount_label => 'Сумма';

  @override
  String get debt_contact_hint_lent => 'Имя друга или контакта';

  @override
  String get debt_contact_hint_borrow => 'Имя кредитора или контакта';

  @override
  String get debt_error_contact_required => 'Имя контакта обязательно';

  @override
  String get debt_contact_recent_label => 'Недавние:';

  @override
  String get debt_contact_suggestions_label => 'Предложения:';

  @override
  String debt_contact_more_count(int count) {
    return '+$count еще';
  }

  @override
  String get debt_timeline_title => 'Сроки возврата';

  @override
  String get debt_timeline_overdue => 'Просрочено';

  @override
  String debt_timeline_days_remaining(int days) {
    return 'Осталось $days дн.';
  }

  @override
  String debt_timeline_in_days(int days) {
    return 'Через $days дн.';
  }

  @override
  String get debt_quick_3_days => '+3 дня';

  @override
  String get debt_quick_1_week => '+1 неделя';

  @override
  String get debt_quick_2_weeks => '+2 недели';

  @override
  String get debt_quick_1_month => '+1 месяц';

  @override
  String get debt_urgency_flexible => 'Гибкий';

  @override
  String get debt_urgency_normal => 'Обычный';

  @override
  String get debt_urgency_strict => 'Строгий';

  @override
  String get debt_note_hint => 'Заметка или причина (необязательно)';

  @override
  String get debt_remind_switch_label => 'Напомнить в день возврата';

  @override
  String get debt_btn_update => 'Обновить запись';

  @override
  String get debt_btn_save_lent => 'Сохранить запись о выдаче';

  @override
  String get debt_btn_save_borrow => 'Сохранить запись о займе';

  @override
  String debt_reminder_subject(String amount) {
    return 'Дружеское напоминание о возврате ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return 'Привет, $name!\n\nНадеюсь, у тебя все хорошо! Просто дружеское напоминание о $amount, взятых в долг $date.\nОжидаемая дата возврата была $dueDate.\n\nДай знать, когда будет удобно перевести. Спасибо!';
  }

  @override
  String debt_snack_share_failed(String error) {
    return 'Не удалось открыть окно отправки: $error';
  }

  @override
  String get debt_settle_title_lent => 'Погашение долга';

  @override
  String get debt_settle_title_borrow => 'Запись о возврате займа';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • Остаток: $remaining';
  }

  @override
  String get debt_settle_prompt_lent => 'Сколько вам вернули?';

  @override
  String get debt_settle_prompt_borrow => 'Сколько вы возвращаете?';

  @override
  String get debt_settle_full_chip => 'Полностью';

  @override
  String get debt_settle_note_hint =>
      'Заметка (необязательно, напр., Наличные, Перевод, Часть 1)';

  @override
  String get debt_settle_label_settling => 'Погашение';

  @override
  String get debt_settle_label_fully_settled => '✅ Полностью погашено';

  @override
  String get debt_settle_label_remaining => 'Остаток';

  @override
  String get debt_settle_value_done => 'Готово!';

  @override
  String get debt_settle_record_as_income => 'Записать как Доход в трекере';

  @override
  String get debt_settle_record_as_expense => 'Записать как Расход в трекере';

  @override
  String get debt_snack_fully_settled => 'Полностью погашено!';

  @override
  String debt_snack_partial_payment(String amount) {
    return 'Частичный платеж $amount записан.';
  }

  @override
  String get debt_btn_confirm_full_settlement => 'Подтвердить полное погашение';

  @override
  String get debt_btn_confirm_full_repayment => 'Подтвердить полный возврат';

  @override
  String get debt_btn_record_partial_settlement =>
      'Записать частичное погашение';

  @override
  String get debt_btn_record_partial_repayment => 'Записать частичный возврат';

  @override
  String get debt_snack_reopened => 'Запись снова открыта как ожидающая';

  @override
  String get debt_detail_title => 'Детали долга';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • Дано в долг';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • Взято в долг';
  }

  @override
  String get debt_detail_direction_lent => 'Вы дали (К получению)';

  @override
  String get debt_detail_direction_borrowed => 'Вы взяли (К выплате)';

  @override
  String get debt_detail_amount_fully_settled => 'Полностью погашено';

  @override
  String get debt_detail_amount_remaining => 'Оставшийся баланс';

  @override
  String get debt_detail_amount_to_receive => 'Сумма к получению';

  @override
  String get debt_detail_amount_to_repay => 'Сумма к выплате';

  @override
  String debt_detail_of_original(String amount) {
    return 'из $amount';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return 'Оплачено: $amount ($percent%)';
  }

  @override
  String get debt_detail_100_repaid => '100% возвращено';

  @override
  String debt_detail_left_amount(String amount) {
    return 'Осталось: $amount';
  }

  @override
  String get debt_detail_meta_initiated => 'Дата оформления';

  @override
  String debt_detail_repaid_on(String date) {
    return 'Возвращено $date';
  }

  @override
  String get debt_detail_settled => 'Погашено';

  @override
  String get debt_detail_due_today => 'Срок сегодня';

  @override
  String debt_detail_days_overdue(num days) {
    return 'Просрочено на $days дн.';
  }

  @override
  String debt_detail_in_days(num days) {
    return 'Через $days дн.';
  }

  @override
  String get debt_detail_notif_active =>
      'Push-напоминание о дате платежа активно';

  @override
  String get debt_detail_note_label => 'Заметка';

  @override
  String debt_detail_history_title(int count) {
    return 'История расчетов ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return 'Всего: +$amount';
  }

  @override
  String get debt_settlement_note_full => 'Полный расчет';

  @override
  String get debt_settlement_note_partial => 'Частичный платеж';

  @override
  String get debt_btn_record_settlement => 'Записать погашение';

  @override
  String get debt_btn_record_repayment => 'Записать возврат';

  @override
  String get debt_btn_send_whatsapp => 'Отправить напоминание в WhatsApp';

  @override
  String get debt_btn_reopen => 'Открыть снова как ожидающий';

  @override
  String get debt_status_due_today_caps => 'Срок сегодня';

  @override
  String debt_status_overdue_days_abs(num days) {
    return 'Просрочено на $days дн.';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return 'Ожидает • Срок через $days дн.';
  }

  @override
  String get debt_delete_dialog_title => 'Удалить запись?';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return 'Вы уверены, что хотите удалить эту запись о долге для $name ($amount)?';
  }

  @override
  String get debt_delete_linked_txn =>
      'Также удалить связанную транзакцию Расхода/Дохода';

  @override
  String get debt_snack_deleted => 'Запись удалена';

  @override
  String get offline_banner_offline => 'Вы офлайн • Работа локально';

  @override
  String get offline_banner_online => 'Снова в сети • Синхронизация изменений';

  @override
  String get offline_banner_check => 'Проверить';

  @override
  String get currency_picker_title_existing => 'Выберите страну и валюту';

  @override
  String get currency_picker_title_normal => 'Страна и валюта';

  @override
  String get currency_picker_note_existing =>
      'Buddy теперь поддерживает более 195 стран! Пожалуйста, выберите вашу страну, чтобы знаки валют и автоотслеживание соответствовали вашей местной валюте. Суммы существующих транзакций останутся неизменными.';

  @override
  String get currency_picker_note_normal =>
      'Изменение валюты влияет только на символ отображения и правила автоотслеживания. Суммы существующих транзакций не конвертируются.';

  @override
  String get currency_picker_search_hint =>
      'Поиск по стране, коду или знаку...';

  @override
  String get currency_picker_select_country => 'Выберите страну';

  @override
  String currency_picker_save(String flag, String code) {
    return 'Сохранить — $flag $code';
  }

  @override
  String get guest_modal_saved_google =>
      'Аккаунт сохранен через Google! Данные защищены.';

  @override
  String get guest_modal_merged_success =>
      'Успешно объединено! Все гостевые данные сохранены.';

  @override
  String get guest_modal_linked_google =>
      'Аккаунт привязан к Google! Данные сохранены.';

  @override
  String get guest_modal_merged_guest_added =>
      'Успешно объединено! Гостевые данные добавлены в аккаунт.';

  @override
  String get guest_modal_created_success =>
      'Аккаунт создан! Все ваши данные сохранены.';

  @override
  String get guest_modal_signed_in_merged =>
      'Вход выполнен! Гостевые транзакции объединены с аккаунтом.';

  @override
  String get guest_modal_existing_title => 'Найден существующий аккаунт';

  @override
  String guest_modal_existing_msg(String email) {
    return 'Аккаунт с адресом $email уже существует. Хотите объединить все гостевые транзакции с этим аккаунтом?';
  }

  @override
  String get guest_modal_btn_merge => 'Объединить данные';

  @override
  String get guest_modal_account_exists_title => 'Аккаунт уже существует';

  @override
  String guest_modal_account_exists_msg(String email) {
    return 'Аккаунт для $email уже зарегистрирован. Хотите перейти ко входу и объединить гостевые данные?';
  }

  @override
  String get guest_modal_btn_signin_merge => 'Войти и объединить';

  @override
  String get guest_modal_header_save => 'Сохраните ваш аккаунт';

  @override
  String get guest_modal_sub_preserve =>
      'Сохраните все свои транзакции навсегда';

  @override
  String get guest_modal_sub_merge =>
      'Объедините гостевые данные с существующим аккаунтом';

  @override
  String get guest_modal_google_save => 'Сохранить с Google';

  @override
  String get guest_modal_google_signin => 'Войти и объединить с Google';

  @override
  String get guest_modal_divider_save => 'или сохраните с помощью email';

  @override
  String get guest_modal_divider_signin => 'или войдите с помощью email';

  @override
  String get guest_modal_btn_save_account => 'Сохранить аккаунт';

  @override
  String get guest_modal_btn_signin_merge_data => 'Войти и объединить данные';

  @override
  String get guest_modal_loading_saving => 'Сохранение аккаунта...';

  @override
  String get guest_modal_loading_merging => 'Объединение данных...';

  @override
  String get guest_modal_hint_password_create =>
      'Создайте пароль (мин. 6 символов)';

  @override
  String get guest_modal_hint_password_enter => 'Введите пароль от аккаунта';

  @override
  String get profile_action_loading => 'Пожалуйста, подождите...';

  @override
  String get profile_action_loading_moment => 'Пожалуйста, подождите минуту...';

  @override
  String get profile_member_recent => 'Недавний';

  @override
  String get profile_section_appearance => 'Внешний вид';

  @override
  String get profile_section_help => 'Помощь и поддержка';

  @override
  String get profile_rate_playstore => 'Оцените нас в Play Store';

  @override
  String get profile_rate_playstore_sub =>
      'Если вам нравится Buddy, пожалуйста, оставьте отзыв';

  @override
  String get profile_report_bug => 'Сообщить об ошибке';

  @override
  String get profile_request_feature => 'Предложить функцию';

  @override
  String get profile_buy_chai => 'Угостить чаем';

  @override
  String get profile_privacy_policy => 'Политика конфиденциальности';

  @override
  String get profile_terms => 'Условия использования';

  @override
  String get profile_section_account => 'Аккаунт';

  @override
  String get profile_signin_save => 'Войти / Сохранить аккаунт';

  @override
  String get profile_signin_save_sub =>
      'Сохраните все свои гостевые данные навсегда';

  @override
  String get profile_logout => 'Выйти';

  @override
  String get profile_delete_account => 'Удалить аккаунт';

  @override
  String get profile_delete_account_sub => 'Безвозвратно удаляет ваши данные';

  @override
  String get profile_guest_banner_title => 'Сохраните ваши гостевые данные';

  @override
  String get profile_guest_banner_sub =>
      'Войдите или создайте аккаунт для постоянной синхронизации.';

  @override
  String get profile_guest_user => 'Гость';

  @override
  String get profile_add_name => 'Укажите ваше имя';

  @override
  String get profile_guest_signin_badge => 'Войти';

  @override
  String get profile_guest_tap_save =>
      'Нажмите, чтобы войти и сохранить транзакции';

  @override
  String profile_member_since(String date) {
    return 'Участник с $date';
  }

  @override
  String get profile_balance_this_month => 'Баланс за этот месяц';

  @override
  String get profile_income_chip => 'Доходы';

  @override
  String get profile_expenses_chip => 'Расходы';

  @override
  String get profile_stat_top_category => 'Главная категория';

  @override
  String get profile_stat_saved => 'Сэкономлено';

  @override
  String get profile_stat_transactions => 'Транзакции';

  @override
  String get profile_theme_system => 'Системная';

  @override
  String get profile_theme_light => 'Светлая';

  @override
  String get profile_theme_dark => 'Темная';

  @override
  String get profile_name_updated => 'Имя обновлено';

  @override
  String get profile_edit_name_title => 'Изменить имя';

  @override
  String get profile_edit_name_sub =>
      'Введите имя, которое будет отображаться в профиле и отчетах.';

  @override
  String get profile_edit_name_hint => 'Ваше имя';

  @override
  String get profile_btn_cancel => 'Отмена';

  @override
  String get profile_btn_save => 'Сохранить';

  @override
  String get profile_logout_guest_title => 'Выйти из гостевого режима?';

  @override
  String get profile_logout_guest_msg =>
      'Все ваши транзакции, категории и долги будут безвозвратно удалены.\n\nСначала сохраните аккаунт, чтобы сберечь все данные!';

  @override
  String get profile_logout_guest_btn_delete => 'Выйти и удалить';

  @override
  String get profile_logout_guest_btn_save => 'Сначала сохранить аккаунт';

  @override
  String get profile_logout_title => 'Выйти?';

  @override
  String get profile_logout_msg =>
      'Вам потребуется войти снова, чтобы получить доступ к вашим данным.';

  @override
  String get profile_action_clearing_guest => 'Очистка данных гостя...';

  @override
  String get profile_action_logging_out => 'Выход...';

  @override
  String get profile_delete_title => 'Удалить аккаунт?';

  @override
  String get profile_delete_msg =>
      'Это действие навсегда удалит ваш аккаунт и все ваши данные. Это нельзя отменить.';

  @override
  String get profile_delete_btn_confirm => 'Удалить';

  @override
  String get profile_delete_cannot_undo => 'Это действие нельзя отменить.';

  @override
  String get profile_action_deleting_account => 'Удаление аккаунта...';

  @override
  String get profile_delete_success => 'Аккаунт успешно удален';

  @override
  String get profile_verify_title => 'Требуется подтверждение';

  @override
  String get profile_verify_msg =>
      'Google требует подтверждения личности для удаления аккаунта. Подтвердить через Google сейчас?';

  @override
  String get profile_verify_btn_confirm => 'Подтвердить и удалить';

  @override
  String get profile_verify_cancelled => 'Удаление аккаунта отменено.';

  @override
  String get profile_action_verifying_google => 'Подтверждение личности...';

  @override
  String get profile_verify_google_cancelled =>
      'Подтверждение Google отменено. Аккаунт не был удален.';

  @override
  String get profile_action_verifying_pwd => 'Проверка пароля...';

  @override
  String get profile_verify_pwd_incorrect =>
      'Неверный пароль. Аккаунт не был удален.';

  @override
  String get profile_final_confirm_title => 'Окончательное подтверждение';

  @override
  String get profile_final_confirm_prefix => 'Пожалуйста, введите ';

  @override
  String get profile_final_confirm_keyword => 'УДАЛИТЬ';

  @override
  String get profile_final_confirm_suffix =>
      ' ниже, чтобы навсегда стереть аккаунт и все данные.';

  @override
  String get profile_final_confirm_btn => 'Удалить все';

  @override
  String get profile_pwd_confirm_title => 'Подтвердите пароль';

  @override
  String get profile_pwd_confirm_msg =>
      'Пожалуйста, введите пароль от аккаунта для подтверждения безвозвратного удаления.';

  @override
  String get profile_pwd_confirm_hint => 'Ваш пароль';

  @override
  String get profile_pwd_confirm_btn => 'Удалить аккаунт';

  @override
  String profile_snack_error(String error) {
    return 'Ошибка: $error';
  }

  @override
  String get feedback_err_play_store => 'Не удалось открыть Google Play Store';

  @override
  String feedback_info_email_copied(String email) {
    return 'Почтовое приложение не найдено. Email разработчика ($email) скопирован в буфер обмена!';
  }

  @override
  String support_snack_copied(String url) {
    return 'Ссылка для поддержки скопирована в буфер: $url';
  }

  @override
  String get support_prompt_title => 'Вам нравится Buddy?';

  @override
  String get support_prompt_msg =>
      'Вы ведете учет расходов в Buddy уже больше месяца! 💛\n\nBuddy абсолютно бесплатен и не содержит рекламы. Если он помог упорядочить ваши финансы, угостите разработчика чаем, чтобы поддержать развитие приложения!';

  @override
  String get support_prompt_btn_chai => 'Угостить чаем ☕';

  @override
  String get support_prompt_btn_rate => 'Оценить / Отзыв';

  @override
  String get support_prompt_btn_later => 'Может быть позже';

  @override
  String legal_err_cannot_open(String label) {
    return 'Не удалось открыть $label';
  }

  @override
  String legal_err_opening(String label, String error) {
    return 'Ошибка при открытии $label: $error';
  }

  @override
  String get nav_home => 'Главная';

  @override
  String get nav_stats => 'Статистика';

  @override
  String get nav_debts => 'Долги';

  @override
  String get nav_profile => 'Профиль';

  @override
  String csv_import_err_prefix(String error) {
    return 'Ошибка импорта: $error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return 'Сбой импорта: $message';
  }

  @override
  String get csv_import_btn_keep_saved => 'Оставить сохраненными';

  @override
  String get csv_import_btn_undo_now => 'Отменить сейчас';

  @override
  String csv_import_undo_failed(String error) {
    return 'Ошибка отмены: $error';
  }

  @override
  String get csv_import_no_categories_type =>
      'Категории для этого типа не найдены';

  @override
  String get settings_btn_enable => 'Включить';

  @override
  String get notif_action_yes => '✅ Да, добавить';

  @override
  String get notif_action_no => '❌ Нет, пропустить';

  @override
  String notif_duplicate_big_text(int count) {
    return 'Найдено $count похожих транзакций за последние 24 часа.\n\nНажмите «Да», чтобы добавить эту транзакцию, или «Нет», чтобы пропустить ее.';
  }

  @override
  String get notif_duplicate_big_title => '⚠️ Возможный дубликат';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ Повторяющаяся транзакция?';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) — найдено похожих: $count';
  }

  @override
  String get notif_added_big_text =>
      'Ваша транзакция была автоматически добавлена в трекер расходов.';

  @override
  String get notif_added_title => '✅ Транзакция добавлена';

  @override
  String notif_added_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String notif_added_body(String typeIcon, String amount, String category) {
    return '$typeIcon $amount — $category';
  }

  @override
  String notif_debt_advance_title_lend(String person, String amount) {
    return '📅 Напоминание: $person должен $amount';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 Напоминание: Вы должны $amount ($person)';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return '$person должен вернуть $amount через 2 дня. Возможно, стоит отправить напоминание!';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return 'Срок возврата $amount ($person) наступает через 2 дня. Запланируйте оплату!';
  }

  @override
  String get notif_debt_advance_summary => 'Срок через 2 дня';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 Срок возврата сегодня: $person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 Срок возврата сегодня: $person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return '$person должен вернуть $amount сегодня. Нажмите, чтобы посмотреть подробности!';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return 'Сегодня назначенный день возврата $amount ($person).';
  }

  @override
  String get notif_debt_due_summary_lend => 'Срок возврата долга';

  @override
  String get notif_debt_due_summary_borrow => 'Срок возврата займа';

  @override
  String csv_export_err_prefix(String error) {
    return 'Ошибка экспорта: $error';
  }

  @override
  String get settings_snack_enable_buddy =>
      'Включите «Buddy» в настройках доступа к уведомлениям и вернитесь назад';

  @override
  String get pdf_receipt_income => 'КВИТАНЦИЯ О ДОХОДЕ';

  @override
  String get pdf_receipt_expense => 'КВИТАНЦИЯ О РАСХОДЕ';

  @override
  String pdf_receipt_number(String shortId) {
    return 'КВИТАНЦИЯ №$shortId';
  }

  @override
  String get pdf_receipt_total_income => 'ИТОГО ПОЛУЧЕНО ДОХОДА';

  @override
  String get pdf_receipt_total_expense => 'ИТОГО ОПЛАЧЕНО';

  @override
  String get pdf_receipt_verified => '[OK] Подтверждено и записано в Buddy';

  @override
  String get pdf_receipt_specs => 'ДЕТАЛИ ТРАНЗАКЦИИ';

  @override
  String get pdf_col_category => 'Категория';

  @override
  String get pdf_col_type => 'Тип транзакции';

  @override
  String get pdf_col_date => 'Дата записи';

  @override
  String get pdf_col_time => 'Время записи';

  @override
  String get pdf_col_entry_method => 'Способ ввода';

  @override
  String get pdf_col_reference => 'Внутренний номер';

  @override
  String get pdf_notes_remarks => 'ЗАМЕТКИ И ПРИМЕЧАНИЯ';

  @override
  String get pdf_kpi_total_income => 'ОБЩИЙ ДОХОД';

  @override
  String get pdf_kpi_total_expense => 'ОБЩИЙ РАСХОД';

  @override
  String get pdf_kpi_net_balance => 'ЧИСТЫЙ БАЛАНС';

  @override
  String get pdf_kpi_savings_rate => 'НОРМА СБЕРЕЖЕНИЙ';

  @override
  String pdf_itemized_log(int count) {
    return 'СПИСОК ТРАНЗАКЦИЙ ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return 'Страница $page из $total';
  }

  @override
  String get lang_picker_footer_note =>
      'Некоторые переводы выполнены с помощью машинного перевода.';

  @override
  String get nav_home_short => 'Главная';

  @override
  String get nav_stats_short => 'Статистика';

  @override
  String get nav_debts_short => 'Долги';

  @override
  String get nav_profile_short => 'Профиль';

  @override
  String get home_tab_balance_short => 'Баланс';

  @override
  String get home_tab_income_short => 'Доход';

  @override
  String get home_tab_expense_short => 'Расход';

  @override
  String get type_income_short => 'Доход';

  @override
  String get type_expense_short => 'Расход';

  @override
  String get debt_tab_to_receive_short => 'Мне должны';

  @override
  String get debt_tab_to_pay_short => 'Я должен';

  @override
  String get debt_tab_lent_short => 'Дал';

  @override
  String get debt_tab_borrowed_short => 'Взял';

  @override
  String get debt_status_all_short => 'Все';

  @override
  String get debt_status_pending_short => 'Ожидает';

  @override
  String get debt_status_settled_short => 'Закрыто';

  @override
  String get debt_urgency_flexible_short => 'Гибко';

  @override
  String get debt_urgency_normal_short => 'Обычно';

  @override
  String get debt_urgency_strict_short => 'Строго';

  @override
  String get common_save_short => 'Сохранить';

  @override
  String get common_cancel_short => 'Отмена';

  @override
  String get common_done_short => 'Готово';

  @override
  String get txn_save_expense_short => 'Сохр. расход';

  @override
  String get txn_save_income_short => 'Сохр. доход';

  @override
  String get cat_save_button_short => 'Сохр. категорию';

  @override
  String get debt_btn_save_lent_short => 'Сохранить долг';

  @override
  String get debt_btn_save_borrow_short => 'Сохранить займ';

  @override
  String get debt_btn_record_settlement_short => 'Записать расчет';

  @override
  String get guest_modal_google_save_short => 'Через Google';

  @override
  String get guest_modal_btn_save_account_short => 'Сохр. аккаунт';

  @override
  String get filtered_toggle_today_short => 'Сегодня';

  @override
  String get filtered_toggle_this_month_short => 'Этот месяц';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return 'Прочитано строк: $total — готово: $ready, дубли: $duplicates, ошибки: $errors, пропущено: $skipped';
  }

  @override
  String get csv_import_reconciliation_tap_hint =>
      'Нажмите, чтобы увидеть пропущенные строки и причины';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return 'Пропущенные строки ($count)';
  }

  @override
  String get csv_import_skipped_blank => 'Пустая строка';

  @override
  String get csv_import_skipped_summary => 'Итоговая строка';

  @override
  String get csv_import_skipped_header => 'Повторный заголовок';

  @override
  String get csv_import_skipped_preamble => 'Строка заголовка выписки';

  @override
  String get csv_import_skipped_transfer => 'Перевод (исключен по умолчанию)';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count строк без категории будут импортированы как Other',
      one: '1 строка без категории будет импортирована как Other',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button => 'Сохранить отклоненные строки';

  @override
  String get csv_import_save_rejected_button_short => 'Сохранить ошибки';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return 'Сохранено $count отклоненных строк в Загрузки: $fileName';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return 'Считать эти $count строк расходом';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return '$count как расход';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return 'Считать эти $count строк доходом';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return '$count как доход';
  }

  @override
  String get csv_import_no_transactions_found =>
      'В этом файле не найдено транзакций.';

  @override
  String get csv_import_unclosed_quote_banner =>
      'Обнаружена незакрытая кавычка. Проверьте список ошибок перед импортом.';

  @override
  String get csv_import_intro_title => 'Импорт операций';

  @override
  String get csv_import_intro_body =>
      'Подходит любой CSV из банка/приложения или экспорт Buddy. В Excel сначала выберите «Сохранить как > CSV».';

  @override
  String get csv_import_choose_file_btn => 'Выбрать файл';

  @override
  String get csv_import_download_sample_btn => 'Скачать образец файла';

  @override
  String csv_import_sample_saved(String fileName) {
    return 'Образец сохранён как $fileName';
  }

  @override
  String get csv_import_reading_file => 'Чтение файла…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Найдено $count операций',
      many: 'Найдено $count операций',
      few: 'Найдено $count операции',
      one: 'Найдена 1 операция',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => 'Готово';

  @override
  String get csv_import_status_attention => 'Нужно проверить';

  @override
  String get csv_import_status_attention_short => 'Проверить';

  @override
  String get csv_import_status_skipped => 'Пропущено';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return 'Определено: $delimiter, $dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => 'Разделитель — запятая';

  @override
  String get csv_import_delimiter_word_semicolon =>
      'Разделитель — точка с запятой';

  @override
  String get csv_import_delimiter_word_tab => 'Разделитель — табуляция';

  @override
  String get csv_import_delimiter_word_pipe =>
      'Разделитель — вертикальная черта';

  @override
  String get csv_import_date_word_dmy => 'день/месяц/год';

  @override
  String get csv_import_date_word_mdy => 'месяц/день/год';

  @override
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  ) {
    return '$sample читается как $currentDate. Переключить на $alternateDate?';
  }

  @override
  String get csv_import_switch_btn => 'Переключить';

  @override
  String get csv_import_keep_btn => 'Оставить как есть';

  @override
  String get csv_import_encoding_tie_question =>
      'Выберите читаемый вариант текста:';

  @override
  String get csv_import_match_title => 'Сопоставьте столбцы';

  @override
  String get csv_import_match_subtitle =>
      'Укажите, что находится в каждом столбце.';

  @override
  String get csv_import_match_continue => 'Перейти к сводке';

  @override
  String csv_import_sample_values_label(String examples) {
    return 'Примеры: $examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return 'Это $role';
  }

  @override
  String get csv_import_preview_top_title => 'Предпросмотр операций';

  @override
  String get csv_import_see_all => 'Показать все';

  @override
  String get csv_import_filter_all => 'Все';

  @override
  String get csv_import_zero_disabled_reason =>
      'Нет операций готовых к импорту';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Будет создано $count категорий',
      many: 'Будет создано $count новых категорий',
      few: 'Будет создано $count новые категории',
      one: 'Будет создана 1 новая категория',
      zero: 'Все категории найдены',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other => 'Поместить все новые в «Другое»';

  @override
  String get csv_import_put_all_other_short => 'Все в Другое';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count уже в Buddy (пропущено)',
      many: '$count уже в Buddy (пропущено)',
      few: '$count уже в Buddy (пропущены)',
      one: '1 уже в Buddy (пропущена)',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => 'Открыть операции';

  @override
  String get csv_import_overflow_not_right => 'Читается неправильно?';

  @override
  String get csv_import_advanced_title => 'Дополнительные настройки';

  @override
  String get csv_import_fix_everything => 'Исправить всё возможное';

  @override
  String get csv_import_fix_everything_short => 'Исправить всё';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: 'Исправлено $fixed проблем',
      many: 'Исправлено $fixed проблем',
      few: 'Исправлено $fixed проблемы',
      one: 'Исправлена 1 проблема',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Неясен тип ($count)',
      many: 'В $count строках неясен тип',
      few: 'В $count строках неясен тип',
      one: 'В 1 строке неясен тип',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc =>
      'Укажите: расход, доход или пропустить.';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отрицательный доход ($count)',
      many: 'В $count доходах отрицательная сумма',
      few: 'В $count доходах отрицательная сумма',
      one: 'В 1 доходе отрицательная сумма',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc =>
      'Отрицательный доход обычно является расходом.';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Неверная дата ($count)',
      many: 'В $count строках неверная дата',
      few: 'В $count строках неверная дата',
      one: 'В 1 строке неверная дата',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc =>
      'Выберите дату, возьмите дату предыдущей строки или пропустите.';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Неверная сумма ($count)',
      many: 'В $count строках неверная сумма',
      few: 'В $count строках неверная сумма',
      one: 'В 1 строке неверная или нулевая сумма',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc =>
      'Сумму нельзя угадать. Нажмите на строку для правки или пропустите.';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Лишние столбцы ($count)',
      many: 'В $count строках лишние столбцы',
      few: 'В $count строках лишние столбцы',
      one: 'В 1 строке лишние столбцы',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc =>
      'Обычно вызвано запятыми внутри заметок.';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Незакрытая кавычка ($count)',
      many: 'В $count строках незакрытые кавычки',
      few: 'В $count строках незакрытые кавычки',
      one: 'В 1 строке незакрытая кавычка',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc =>
      'Незакрытая кавычка склеивает несколько строк в одну.';

  @override
  String get csv_import_action_expense => 'Расход';

  @override
  String get csv_import_action_income => 'Доход';

  @override
  String get csv_import_action_skip_these => 'Пропустить';

  @override
  String get csv_import_action_treat_expense => 'Считать расходом';

  @override
  String get csv_import_action_pick_date => 'Выбрать дату для всех';

  @override
  String get csv_import_action_prev_date => 'Взять предыдущую дату';

  @override
  String get csv_import_action_merge_note => 'Добавить в заметку';

  @override
  String get csv_import_action_skip_damaged => 'Пропустить повреждённую часть';

  @override
  String get csv_import_action_cancel_file => 'Отменить и исправить файл';

  @override
  String get csv_import_action_keep_skipped => 'Оставить пропущенными';

  @override
  String get csv_import_action_as_expense => 'Импортировать как расход';

  @override
  String get csv_import_action_as_income => 'Импортировать как доход';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count уточнений',
      many: '$count небольших уточнений',
      few: '$count небольших уточнения',
      one: '1 небольшое уточнение',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count строк пропущено',
      many: '$count служебных строк пропущено',
      few: '$count служебные строки пропущены',
      one: '1 служебная строка пропущена',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => 'Редактировать строку';

  @override
  String get csv_import_edit_save_include => 'Сохранить и включить';

  @override
  String get csv_import_edit_amount_error => 'Введите сумму больше 0';

  @override
  String get csv_import_sample_rows_hint => 'Нажмите на строку для изменения';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Последний импорт: $count операций ($date)',
      many: 'Последний импорт: $count операций ($date)',
      few: 'Последний импорт: $count операции ($date)',
      one: 'Последний импорт: 1 операция ($date)',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count изменений ожидают синхронизации',
      one: '1 изменение ожидает синхронизации',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count в очереди';
  }

  @override
  String get auth_pending_sync_title => 'Несинхронизированные изменения';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count изменений еще не синхронизированы. Выход может привести к их потере.',
      one:
          '1 изменение еще не синхронизировано. Выход может привести к его потере.',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => 'Подождать';

  @override
  String get auth_pending_sync_sign_out_anyway => 'Все равно выйти';

  @override
  String get auth_pending_sync_delete_anyway => 'Продолжить все равно';

  @override
  String get draft_restored_hint => 'Черновик восстановлен';

  @override
  String get draft_discard_btn => 'Сбросить';

  @override
  String import_interrupted_title(int saved, int total) {
    return 'Импорт прерван: сохранено $saved из $total';
  }

  @override
  String get import_interrupted_continue => 'Продолжить';

  @override
  String get import_interrupted_undo => 'Отменить';

  @override
  String get import_interrupted_keep => 'Оставить сохраненное';

  @override
  String get import_limit_disabled_msg =>
      'Импорт CSV временно недоступен. Попробуйте позже.';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return 'Подождите $seconds сек. перед следующим импортом.';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return 'Достигнут дневной лимит ($used/$limit строк). Сохранить строки как отложенный импорт на завтра?';
  }

  @override
  String get import_limit_over_cap_title => 'Разделить крупный импорт';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return 'Сейчас можно импортировать $allowed из $total строк (сегодня $used/$dailyCap). Импортировать $allowed сейчас и отложить $remaining?';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return 'Импортировать $count';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return 'Отложить ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return 'Лимит на сегодня: осталось $remaining из $limit';
  }

  @override
  String settings_pending_import_title(int count) {
    return 'Отложенный импорт CSV ($count)';
  }

  @override
  String get settings_pending_import_subtitle =>
      'Нажмите, чтобы продолжить или удалить оставшиеся строки';

  @override
  String get settings_pending_import_resume => 'Возобновить импорт';

  @override
  String get settings_pending_import_discard => 'Удалить';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return 'Подождите $seconds сек. перед повторным экспортом.';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return 'Удалено $deleted записей ($remaining не удалось удалить — нажмите Отменить снова для повтора).';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return 'Достигнут лимит записи в облако. Сохранено $saved; остальные строки надежно сохранены локально.';
  }

  @override
  String get windowed_loading_older_transactions =>
      'Загрузка более старых операций...';

  @override
  String get windowed_load_older_error =>
      'Не удалось загрузить старые операции.';

  @override
  String get windowed_retry_btn => 'Повторить';

  @override
  String get windowed_search_older_btn => 'Найти старые операции';

  @override
  String get windowed_search_older_desc =>
      'Загрузить операции за период до недавнего окна.';

  @override
  String get windowed_full_export_warn_title => 'Экспортировать всю историю?';

  @override
  String get windowed_full_export_warn_body =>
      'Операции старше недавнего периода будут загружены один раз и сохранены в кеш устройства.';

  @override
  String get windowed_full_export_confirm_btn => 'Экспортировать все';
}
