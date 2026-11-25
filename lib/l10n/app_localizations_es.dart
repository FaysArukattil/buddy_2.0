// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => 'Guardar';

  @override
  String get common_cancel => 'Cancelar';

  @override
  String get common_delete => 'Eliminar';

  @override
  String get common_edit => 'Editar';

  @override
  String get common_done => 'Listo';

  @override
  String get common_ok => 'Aceptar';

  @override
  String get common_close => 'Cerrar';

  @override
  String get common_add => 'Añadir';

  @override
  String get common_back => 'Atrás';

  @override
  String get common_loading => 'Cargando…';

  @override
  String get common_error => 'Algo salió mal. Por favor, inténtalo de nuevo.';

  @override
  String get common_retry => 'Reintentar';

  @override
  String get common_confirm => 'Confirmar';

  @override
  String get lang_picker_title => 'Elige el idioma';

  @override
  String get lang_picker_subtitle =>
      'Puedes cambiarlo en cualquier momento en Ajustes.';

  @override
  String get lang_picker_continue => 'Continuar';

  @override
  String get settings_language => 'Idioma';

  @override
  String get settings_language_subtitle =>
      'Selecciona el idioma de visualización de la app';

  @override
  String get settings_title => 'Ajustes';

  @override
  String get settings_subtitle => 'Adapta Buddy a tu medida';

  @override
  String get settings_chip_autodetect => 'Detección automática';

  @override
  String get settings_chip_on => 'Activado';

  @override
  String get settings_chip_off => 'Desactivado';

  @override
  String get settings_chip_theme => 'Tema';

  @override
  String get settings_section_appearance => 'Apariencia';

  @override
  String get settings_section_currency_region => 'Moneda y región';

  @override
  String get settings_country_currency_title => 'País y moneda';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol  (solo visualización — los montos no se convierten)';
  }

  @override
  String get settings_non_india_tip_active =>
      'Para el seguimiento automático, activa las alertas de transacciones en la app de tu banco. Buddy las detectará automáticamente.';

  @override
  String get settings_non_india_tip_pending =>
      'La detección automática se está implementando gradualmente en tu país. Añade transacciones manualmente por ahora; se activará cuando esté lista.';

  @override
  String get settings_section_home_balance => 'Balance en Inicio';

  @override
  String get settings_home_balance_debts_title => 'Incluir préstamos y deudas';

  @override
  String get settings_home_balance_debts_sub_on =>
      'Las deudas se tienen en cuenta en tu balance';

  @override
  String get settings_home_balance_debts_sub_off =>
      'Las deudas se gestionan por separado';

  @override
  String get settings_section_smart_tracking => 'Seguimiento inteligente';

  @override
  String get settings_smart_tracking_title => 'Seguir notificaciones bancarias';

  @override
  String get settings_smart_tracking_subtitle =>
      'Registra automáticamente las transacciones entrantes';

  @override
  String get settings_battery_optimization_title =>
      'Desactivar optimización de batería';

  @override
  String get settings_battery_optimization_subtitle =>
      'Mantiene la detección confiable en segundo plano';

  @override
  String get settings_autostart_title => 'Permitir inicio automático';

  @override
  String get settings_autostart_subtitle =>
      'Requerido en dispositivos Vivo, Xiaomi, Oppo y Samsung';

  @override
  String get settings_snack_auto_detect_enabled =>
      '¡Detección automática activada!';

  @override
  String get settings_snack_auto_detect_disabled =>
      'Detección automática desactivada';

  @override
  String settings_snack_error_toggle(String error) {
    return 'Error: $error';
  }

  @override
  String get settings_section_data => 'Datos';

  @override
  String get settings_clear_today_title => 'Borrar datos de hoy';

  @override
  String get settings_clear_today_subtitle =>
      'Elimina solo los registros de hoy';

  @override
  String get settings_clear_today_dialog_title => '¿Borrar los datos de hoy?';

  @override
  String get settings_clear_today_dialog_msg =>
      'Esto eliminará todas las transacciones de hoy. Esta acción no se puede deshacer.';

  @override
  String settings_snack_deleted_today(int count) {
    return 'Se eliminaron $count transacciones de hoy';
  }

  @override
  String get settings_clear_month_title => 'Borrar este mes';

  @override
  String get settings_clear_month_subtitle =>
      'Elimina los registros de este mes';

  @override
  String get settings_clear_month_dialog_title =>
      '¿Borrar los datos de este mes?';

  @override
  String get settings_clear_month_dialog_msg =>
      'Esto eliminará todas las transacciones de este mes. Esta acción no se puede deshacer.';

  @override
  String settings_snack_deleted_month(int count) {
    return 'Se eliminaron $count transacciones de este mes';
  }

  @override
  String get settings_clear_all_title => 'Borrar todos los datos';

  @override
  String get settings_clear_all_subtitle =>
      'Borra permanentemente todas las transacciones';

  @override
  String get settings_clear_all_dialog_title => '¿Borrar todos los datos?';

  @override
  String get settings_clear_all_dialog_msg =>
      'Esto eliminará TODAS las transacciones permanentemente. Esta acción no se puede deshacer.';

  @override
  String get settings_snack_all_data_cleared =>
      'Todos los datos han sido borrados';

  @override
  String settings_undo_import_failed(String error) {
    return 'Error al deshacer: $error';
  }

  @override
  String get settings_section_help_support => 'Ayuda y soporte';

  @override
  String get settings_rate_play_title => 'Calificar en Google Play';

  @override
  String get settings_rate_play_subtitle =>
      'Comparte una reseña y calificación en Play Store';

  @override
  String get settings_report_bug_title => 'Informar de un error';

  @override
  String get settings_report_bug_subtitle =>
      'Envía diagnósticos directamente al desarrollador por correo';

  @override
  String get settings_request_feature_title => 'Sugerir una función';

  @override
  String get settings_request_feature_subtitle =>
      'Comparte tus ideas para mejorar Buddy';

  @override
  String get settings_buy_chai_title => 'Invitar un café al desarrollador ☕';

  @override
  String get settings_buy_chai_subtitle => 'Apoya el desarrollo de Buddy';

  @override
  String get settings_privacy_policy_title => 'Política de privacidad';

  @override
  String get settings_privacy_policy_subtitle =>
      'Cómo protege Buddy tus datos y notificaciones';

  @override
  String get settings_terms_title => 'Términos del servicio';

  @override
  String get settings_terms_subtitle =>
      'Términos y condiciones de la aplicación';

  @override
  String get settings_section_account => 'Cuenta';

  @override
  String get settings_save_account_title => 'Iniciar sesión / Guardar cuenta';

  @override
  String get settings_save_account_subtitle =>
      'Conserva todos tus datos de invitado permanentemente';

  @override
  String get settings_sign_out_title => 'Cerrar sesión';

  @override
  String get settings_sign_out_subtitle =>
      'Cierra sesión de tu cuenta de forma segura';

  @override
  String get settings_delete_account_title => 'Eliminar cuenta';

  @override
  String get settings_delete_account_subtitle =>
      'Elimina permanentemente la cuenta y los datos en la nube';

  @override
  String get settings_action_msg_wait => 'Por favor, espera...';

  @override
  String get settings_action_msg_wait_moment => 'Espera un momento...';

  @override
  String get settings_logout_dialog_title => '¿Cerrar sesión?';

  @override
  String get settings_logout_dialog_msg =>
      'Deberás iniciar sesión de nuevo para acceder a tus datos.';

  @override
  String get settings_btn_logout => 'Cerrar sesión';

  @override
  String get settings_action_msg_logging_out => 'Cerrando sesión...';

  @override
  String get settings_delete_account_dialog_title => '¿Eliminar cuenta?';

  @override
  String get settings_delete_account_dialog_msg =>
      'Esto eliminará permanentemente tu cuenta y TODOS tus datos (transacciones, categorías, deudas, ajustes). Esta acción NO se puede deshacer.';

  @override
  String get settings_action_msg_deleting => 'Eliminando cuenta...';

  @override
  String get settings_snack_account_deleted => 'Cuenta eliminada con éxito';

  @override
  String get settings_reauth_dialog_title => 'Verificación requerida';

  @override
  String get settings_reauth_dialog_msg =>
      'Google requiere verificación de identidad para eliminar tu cuenta. ¿Deseas verificar con Google ahora?';

  @override
  String get settings_btn_verify_delete => 'Verificar y eliminar';

  @override
  String get settings_snack_deletion_cancelled =>
      'Eliminación de cuenta cancelada.';

  @override
  String get settings_action_msg_verifying_identity =>
      'Verificando identidad...';

  @override
  String get settings_snack_google_cancelled =>
      'Verificación con Google cancelada. La cuenta no fue eliminada.';

  @override
  String get settings_action_msg_verifying_password =>
      'Verificando contraseña...';

  @override
  String get settings_snack_incorrect_password =>
      'Contraseña incorrecta. La cuenta no fue eliminada.';

  @override
  String get settings_btn_cancel => 'Cancelar';

  @override
  String get settings_btn_delete => 'Eliminar';

  @override
  String get settings_btn_confirm => 'Confirmar';

  @override
  String get settings_type_delete_title => 'Confirmación final';

  @override
  String get settings_type_delete_prefix => 'Escribe ';

  @override
  String get settings_type_delete_keyword => 'ELIMINAR';

  @override
  String get settings_type_delete_suffix =>
      '  para borrar permanentemente tu cuenta y todos los datos.';

  @override
  String get settings_type_delete_hint => 'ELIMINAR';

  @override
  String get settings_btn_delete_forever => 'Eliminar para siempre';

  @override
  String get settings_password_dialog_title => 'Reingresa la contraseña';

  @override
  String get settings_password_dialog_msg =>
      'Por seguridad, vuelve a ingresar tu contraseña para confirmar la eliminación de la cuenta.';

  @override
  String get settings_password_dialog_hint => 'Contraseña';

  @override
  String settings_footer_version(String version) {
    return 'Buddy $version';
  }

  @override
  String get settings_footer_tagline =>
      'Diseñado para tus finanzas personales sin complicaciones';

  @override
  String get settings_export_csv => 'Exportar CSV';

  @override
  String get settings_export_csv_subtitle =>
      'Exporta transacciones a un archivo CSV RFC-4180';

  @override
  String get csv_export_title => 'Exportar CSV';

  @override
  String get csv_export_range_all => 'Todo el historial';

  @override
  String get csv_export_range_this_month => 'Este mes';

  @override
  String get csv_export_range_custom => 'Rango de fechas personalizado';

  @override
  String get csv_export_select_range => 'Seleccionar rango de fechas';

  @override
  String get csv_export_empty =>
      'No se encontraron transacciones para exportar';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se exportaron $count transacciones',
      one: 'Se exportó 1 transacción',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject =>
      'Exportación de transacciones de Buddy';

  @override
  String csv_export_share_text(int count) {
    return 'Se exportaron $count transacciones desde Buddy';
  }

  @override
  String get csv_export_saved_title => 'Guardado en Descargas';

  @override
  String csv_export_saved_message(String fileName) {
    return 'Guardado en Descargas como $fileName';
  }

  @override
  String get common_share => 'Compartir';

  @override
  String get settings_import_csv => 'Importar archivo CSV';

  @override
  String get settings_import_csv_subtitle =>
      'Importa transacciones desde un archivo CSV';

  @override
  String get csv_import_title => 'Importar CSV';

  @override
  String get csv_import_empty_file => 'El archivo seleccionado está vacío.';

  @override
  String get csv_excel_file_unsupported =>
      'Este es un archivo de Excel. Ábrelo y usa Guardar como > CSV, luego importa el CSV.';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return 'El archivo contiene $count filas, lo cual supera el límite seguro de $max filas.';
  }

  @override
  String get csv_import_format => 'Formato';

  @override
  String get csv_import_encoding => 'Codificación';

  @override
  String get csv_import_delimiter => 'Delimitador';

  @override
  String get csv_import_date_format => 'Formato de fecha';

  @override
  String get csv_import_format_autodetect => 'Detección automática';

  @override
  String get csv_import_format_buddy => 'Exportación de Buddy';

  @override
  String get csv_import_format_other => 'Otro archivo CSV';

  @override
  String get csv_import_format_generic => 'Otro archivo CSV';

  @override
  String get csv_import_delimiter_comma => 'Coma (,)';

  @override
  String get csv_import_delimiter_semicolon => 'Punto y coma (;)';

  @override
  String get csv_import_delimiter_tab => 'Tabulación';

  @override
  String get csv_import_delimiter_pipe => 'Barra vertical (|)';

  @override
  String get csv_import_date_auto => 'Automático';

  @override
  String get csv_import_date_day_first => 'DD/MM/AAAA';

  @override
  String get csv_import_date_month_first => 'MM/DD/AAAA';

  @override
  String get csv_import_encoding_utf8 => 'UTF-8';

  @override
  String get csv_import_encoding_windows1256 => 'Windows-1256 (Árabe)';

  @override
  String get csv_import_encoding_windows1252 => 'Windows-1252 (Occidental)';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count listos',
      one: '1 listo',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count duplicados',
      one: '1 duplicado',
    );
    return '$_temp0';
  }

  @override
  String csv_import_errors_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count errores',
      one: '1 error',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transferencias omitidas',
      one: '1 transferencia omitida',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return 'Duplicados omitidos ($count)';
  }

  @override
  String get csv_import_duplicates_toggle =>
      'Importar duplicados de todos modos';

  @override
  String csv_import_transfers_title(int count) {
    return 'Transferencias omitidas ($count)';
  }

  @override
  String get csv_import_transfers_toggle =>
      'Importar transferencias de todos modos';

  @override
  String csv_import_errors_title(int count) {
    return 'Filas con errores ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return 'Vista previa (Primeras $shown de $total filas)';
  }

  @override
  String get csv_import_category_mapping_title => 'Mapeo de categorías';

  @override
  String get csv_import_category_mapping_button => 'Mapear categorías';

  @override
  String get csv_import_category_mapping_subtitle =>
      'Mapea las categorías de origen a categorías de Buddy';

  @override
  String get csv_import_column_mapping_title => 'Mapeo de columnas';

  @override
  String get csv_import_change_columns_button => 'Cambiar columnas';

  @override
  String get csv_import_column_col_date => 'Fecha';

  @override
  String get csv_import_column_col_time => 'Hora';

  @override
  String get csv_import_column_col_amount => 'Monto';

  @override
  String get csv_import_column_col_income => 'Monto de ingreso';

  @override
  String get csv_import_column_col_expense => 'Monto de gasto';

  @override
  String get csv_import_column_col_type => 'Tipo';

  @override
  String get csv_import_column_col_category => 'Categoría';

  @override
  String get csv_import_column_col_note => 'Nota';

  @override
  String get csv_import_column_col_wallet => 'Billetera / Cuenta (ignorado)';

  @override
  String get csv_import_column_col_currency => 'Moneda (ignorado)';

  @override
  String get csv_import_column_col_ignore => 'Ignorar';

  @override
  String get csv_import_column_apply => 'Aplicar mapeo de columnas';

  @override
  String get csv_import_column_required_error =>
      'Por favor, selecciona las columnas de Fecha y Monto (o Ingreso/Gasto por separado)';

  @override
  String csv_import_writes_count(int count) {
    return 'Escrituras a realizar: $count';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transacciones',
      one: '1 transacción',
    );
    return 'Importar $_temp0';
  }

  @override
  String get csv_import_preview_mode_notice =>
      'Modo de vista previa de importación (Etapa B2). No se han escrito datos.';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return 'Este archivo contiene $count billeteras/cuentas. Todas las transacciones se importarán en tu única cuenta de Buddy.';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return 'Este archivo contiene $count monedas. Todas las transacciones se importarán en tu moneda actual.';
  }

  @override
  String csv_import_row_number(int number) {
    return 'Fila $number';
  }

  @override
  String get csv_import_cat_mapping_expense_section => 'Categorías de gastos';

  @override
  String get csv_import_cat_mapping_income_section => 'Categorías de ingresos';

  @override
  String csv_import_cat_create_new(String name) {
    return 'Crear nueva \"$name\"';
  }

  @override
  String get csv_import_cat_status_exact => 'Exacto';

  @override
  String get csv_import_cat_status_alias => 'Coincidente';

  @override
  String get csv_import_cat_status_unmatched => 'Sin coincidencia';

  @override
  String get settings_undo_import => 'Deshacer importación';

  @override
  String get settings_undo_import_subtitle =>
      'Revierte importaciones recientes de CSV y elimina las transacciones importadas';

  @override
  String get csv_import_progress_title => 'Importando transacciones';

  @override
  String csv_import_progress_status(int completed, int total) {
    return 'Importando $completed de $total transacciones...';
  }

  @override
  String get csv_import_progress_offline =>
      'Guardado en este dispositivo, se sincronizará cuando estés en línea';

  @override
  String get csv_import_cancel_button => 'Cancelar';

  @override
  String get csv_import_cancel_confirm_title => '¿Cancelar importación?';

  @override
  String get csv_import_cancel_confirm_message =>
      '¿Seguro que deseas detener la importación? Las transacciones ya guardadas permanecerán en tu cuenta y se podrán deshacer.';

  @override
  String get csv_import_cancel_confirm_yes => 'Cancelar importación';

  @override
  String get csv_import_cancel_confirm_no => 'Continuar importando';

  @override
  String get csv_import_success_title => 'Importación completada';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transacciones',
      one: '1 transacción',
    );
    return 'Se importaron con éxito $_temp0';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transacciones guardadas',
      one: '1 transacción guardada',
    );
    return '$_temp0 localmente. Se sincronizará cuando estés en línea.';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'guardaron $count transacciones',
      one: 'guardó 1 transacción',
    );
    return 'Importación cancelada. Se $_temp0.';
  }

  @override
  String get csv_import_undo_action => 'Deshacer';

  @override
  String get csv_import_undo_title => 'Deshacer importación';

  @override
  String get csv_import_undo_confirm_title =>
      '¿Eliminar transacciones importadas?';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return '¿Seguro que deseas eliminar $count transacciones importadas el $date? Cualquier modificación realizada en ellas también se eliminará permanentemente.';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return 'Eliminar también las categorías no utilizadas creadas durante esta importación ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'eliminaron con éxito $count transacciones importadas',
      one: 'eliminó con éxito 1 transacción importada',
    );
    return 'Se $_temp0';
  }

  @override
  String get csv_import_undo_already_undone =>
      'Este lote de importación ya ha sido deshecho';

  @override
  String get csv_import_no_batches_to_undo =>
      'No hay importaciones recientes disponibles para deshacer';

  @override
  String get csv_import_select_batch_to_undo =>
      'Selecciona una importación para deshacer';

  @override
  String get csv_import_quota_warning =>
      'Las importaciones grandes pueden consumir una cuota diaria significativa de Firebase';

  @override
  String get common_skip => 'Omitir';

  @override
  String get common_continue => 'Continuar';

  @override
  String get common_now => 'ahora';

  @override
  String get common_just_now => 'Justo ahora';

  @override
  String get common_not_now => 'Ahora no';

  @override
  String get auth_already_have_account => '¿Ya tienes una cuenta? ';

  @override
  String get auth_sign_in => 'Iniciar sesión';

  @override
  String get onboarding_step0_headline => 'Elige tu idioma';

  @override
  String get onboarding_step0_body =>
      'Puedes cambiar esto en cualquier momento en Ajustes.';

  @override
  String get onboarding_step1_headline =>
      '¿Dónde estás ubicado?\nElige tu moneda.';

  @override
  String get onboarding_step1_body =>
      'El seguimiento automático y los símbolos monetarios se ajustarán específicamente para tu país.';

  @override
  String get onboarding_step2_headline => 'Tus gastos se\nregistran solos.';

  @override
  String get onboarding_step2_body =>
      'Paga con cualquier banco o billetera como de costumbre. Buddy detecta la alerta de pago y la registra por ti.';

  @override
  String get onboarding_step3_headline => 'Nunca leemos\ntus códigos OTP.';

  @override
  String get onboarding_step3_body =>
      'Las alertas se filtran en tu teléfono. Los códigos bancarios OTP y los chats personales se ignoran.';

  @override
  String onboarding_step4_headline(String symbol) {
    return 'Cada herramienta pro.\n${symbol}0 para siempre.';
  }

  @override
  String get onboarding_step4_body =>
      'Mapas de calor, análisis de categorías y control de deudas con amigos desbloqueados desde el primer día.';

  @override
  String get onboarding_step4_cta => 'Comenzar a rastrear gratis';

  @override
  String get onboarding_footer_free_forever =>
      'Gratis para siempre. Sin anuncios. Privado por diseño.';

  @override
  String get onboarding_permission_title => 'Permitir acceso a notificaciones';

  @override
  String get onboarding_permission_body =>
      'Buddy lee las alertas de pago bancarias en tu teléfono para registrar gastos por ti. Los códigos OTP y chats personales se ignoran, y puedes desactivarlo en cualquier momento en Ajustes.';

  @override
  String get onboarding_permission_allow => 'Permitir y continuar';

  @override
  String get onboarding_stage_bank_alert => 'Alerta bancaria';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return 'Pagado $amount a $merchant vía $channel';
  }

  @override
  String get onboarding_categorized_and_logged => 'Categorizado y registrado';

  @override
  String get onboarding_reading_alert => 'Leyendo la alerta…';

  @override
  String get onboarding_filter_active_title =>
      'Filtro en el dispositivo activo';

  @override
  String get onboarding_filter_active_subtitle =>
      'Solo se usan alertas de pago. Nada más.';

  @override
  String get onboarding_sample_otp_title => 'Tu código de acceso OTP es 482910';

  @override
  String get onboarding_sample_otp_sub => 'SMS de contraseña y código OTP';

  @override
  String get onboarding_badge_ignored => 'IGNORADO';

  @override
  String get onboarding_sample_chat_title => 'Hola, ¿nos vemos para almorzar?';

  @override
  String get onboarding_sample_chat_sub => 'Chat personal';

  @override
  String get onboarding_sample_bank_sub =>
      'Alerta de transacción bancaria verificada';

  @override
  String get onboarding_badge_logged => 'REGISTRADO';

  @override
  String get onboarding_tab_heatmaps => 'Mapas de calor';

  @override
  String get onboarding_tab_borrow_lend => 'Préstamos';

  @override
  String get onboarding_tab_categories => 'Categorías';

  @override
  String onboarding_heatmap_title(String month) {
    return 'Mapa de calor de gastos de $month';
  }

  @override
  String get onboarding_heatmap_daily_avg => 'Promedio diario';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return 'Pico ($monthShort 5)';
  }

  @override
  String get onboarding_debt_tracker_title => 'Gestor de préstamos y deudas';

  @override
  String get onboarding_sample_debt_sub =>
      'Prestado • División de cuenta de cena';

  @override
  String get onboarding_sample_debt_due => 'Vence en 3 días';

  @override
  String get onboarding_sample_debt_settle => 'Saldar en 1 toque';

  @override
  String get onboarding_top_categories_title =>
      'Principales categorías de gastos';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return '$symbol$amount en total';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return '$pct% del total • $count transacciones';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return '${symbol}0 / para siempre';
  }

  @override
  String get onboarding_no_subscriptions => 'Sin suscripciones. Sin anuncios.';

  @override
  String get onboarding_pro_unlocked =>
      'Todas las funciones pro desbloqueadas desde el primer día.';

  @override
  String get onboarding_country_title =>
      '¿Dónde estás ubicado?\nElige tu moneda.';

  @override
  String get onboarding_country_search_hint =>
      'Buscar entre más de 195 países o monedas...';

  @override
  String get onboarding_country_no_match =>
      'No se encontró ningún país coincidente';

  @override
  String get onboarding_country_no_match_hint =>
      'Toca \"Otro\" en los botones superiores o revisa la ortografía';

  @override
  String onboarding_country_private_badge(String symbol) {
    return '100% privado • Sin acceso a banco • ${symbol}0 para siempre';
  }

  @override
  String get onboarding_pride_title_in =>
      'Orgullosamente adaptado para India 🇮🇳';

  @override
  String get onboarding_pride_title_ae => 'Optimizado para EAU 🇦🇪';

  @override
  String get onboarding_pride_title_us => 'Diseñado para Estados Unidos 🇺🇸';

  @override
  String get onboarding_pride_title_gb => 'Adaptado para Reino Unido 🇬🇧';

  @override
  String get onboarding_pride_title_sa =>
      'Orgullosamente creado para Arabia Saudita 🇸🇦';

  @override
  String get onboarding_pride_title_ca => 'Adaptado para Canadá 🇨🇦';

  @override
  String get onboarding_pride_title_au => 'Optimizado para Australia 🇦🇺';

  @override
  String get onboarding_pride_title_sg => 'Adaptado para Singapur 🇸🇬';

  @override
  String get onboarding_pride_title_pk => 'Adaptado para Pakistán 🇵🇰';

  @override
  String get onboarding_pride_title_bd => 'Adaptado para Bangladés 🇧🇩';

  @override
  String get onboarding_pride_title_ng => 'Adaptado para Nigeria 🇳🇬';

  @override
  String get onboarding_pride_title_ke => 'Adaptado para Kenia 🇰🇪';

  @override
  String get onboarding_pride_title_de => 'Optimizado para Alemania 🇩🇪';

  @override
  String get onboarding_pride_title_fr => 'Optimizado para Francia 🇫🇷';

  @override
  String get onboarding_pride_title_jp => 'Adaptado para Japón 🇯🇵';

  @override
  String get onboarding_pride_title_br => 'Adaptado para Brasil 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return 'Adaptado para $name $flag';
  }

  @override
  String get onboarding_pride_sub_in =>
      'Detecta automáticamente UPI y más de 40 bancos indios en ₹ (INR)';

  @override
  String get onboarding_pride_sub_ae =>
      'Detecta automáticamente ENBD, ADCB, FAB y tarjetas en AED';

  @override
  String get onboarding_pride_sub_us =>
      'Detecta automáticamente Chase, BoA, Amex y Apple Pay en \$';

  @override
  String get onboarding_pride_sub_gb =>
      'Detecta automáticamente Monzo, Barclays, Revolut y tarjetas en £';

  @override
  String get onboarding_pride_sub_sa =>
      'Detecta automáticamente Al Rajhi, SNB, Riyad y mada en SAR';

  @override
  String get onboarding_pride_sub_ca =>
      'Detecta automáticamente RBC, TD, Scotiabank e Interac en CA\$';

  @override
  String get onboarding_pride_sub_au =>
      'Detecta automáticamente CommBank, ANZ, NAB y tarjetas en A\$';

  @override
  String get onboarding_pride_sub_sg =>
      'Detecta automáticamente DBS, OCBC, UOB y PayNow en S\$';

  @override
  String get onboarding_pride_sub_pk =>
      'Detecta automáticamente HBL, Meezan, Raast y JazzCash en Rs';

  @override
  String get onboarding_pride_sub_bd =>
      'Detecta automáticamente bKash, Nagad y bancos locales en ৳';

  @override
  String get onboarding_pride_sub_ng =>
      'Detecta automáticamente GTBank, Access, Zenith y transferencias en ₦';

  @override
  String get onboarding_pride_sub_ke =>
      'Detecta automáticamente M-PESA y alertas de bancos kenianos en KSh';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return 'Seguimiento 100% privado en tu dispositivo en $symbol ($code)';
  }

  @override
  String get category_food_and_dining => 'Comida y restaurantes';

  @override
  String get category_groceries => 'Supermercado';

  @override
  String get category_transport => 'Transporte';

  @override
  String get category_fuel => 'Combustible';

  @override
  String get category_gym_and_fitness => 'Gimnasio y fitness';

  @override
  String get category_medical => 'Salud y medicina';

  @override
  String get category_education => 'Educación';

  @override
  String get category_rent => 'Alquiler';

  @override
  String get category_bills_and_utilities => 'Servicios y facturas';

  @override
  String get category_recharge => 'Recargas';

  @override
  String get category_coffee => 'Café';

  @override
  String get category_travel => 'Viajes';

  @override
  String get category_party => 'Fiestas y eventos';

  @override
  String get category_gifts_and_charity => 'Regalos y donaciones';

  @override
  String get category_subscriptions => 'Suscripciones';

  @override
  String get category_local_food => 'Comida local';

  @override
  String get category_wifi => 'WiFi';

  @override
  String get category_lending => 'Préstamos realizados';

  @override
  String get category_salary => 'Salario';

  @override
  String get category_freelance => 'Freelance';

  @override
  String get category_business => 'Negocios';

  @override
  String get category_investment => 'Inversiones';

  @override
  String get category_interest => 'Intereses';

  @override
  String get category_refund => 'Reembolso';

  @override
  String get category_gift => 'Regalo';

  @override
  String get category_cashback => 'Cashback';

  @override
  String get category_rental_income => 'Ingresos por alquiler';

  @override
  String get category_borrowing => 'Préstamos recibidos';

  @override
  String get category_other => 'Otros';

  @override
  String get type_income => 'Ingreso';

  @override
  String get type_expense => 'Gasto';

  @override
  String onboarding_step_indicator(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String get auth_sign_in_button => 'Iniciar sesión';

  @override
  String get auth_create_account => 'Crear cuenta';

  @override
  String get auth_no_internet =>
      'Sin conexión a internet. Por favor, comprueba tu red.';

  @override
  String get auth_login_success => '¡Sesión iniciada con éxito!';

  @override
  String get auth_google_success => '¡Sesión iniciada con Google con éxito!';

  @override
  String get auth_sign_in_cancelled => 'Inicio de sesión cancelado';

  @override
  String get auth_guest_success => 'Continuando como invitado';

  @override
  String get auth_enter_email_first =>
      'Primero introduce tu correo electrónico en el campo superior';

  @override
  String get auth_password_reset_sent =>
      '¡Enlace de restablecimiento enviado! Revisa tu bandeja de entrada.';

  @override
  String get auth_welcome_back => 'Bienvenido de nuevo';

  @override
  String get auth_sign_in_subtitle => 'Inicia sesión en tu cuenta de Buddy';

  @override
  String get auth_label_email_address => 'CORREO ELECTRÓNICO';

  @override
  String get auth_hint_email => 'Ingresa tu correo electrónico';

  @override
  String get auth_error_enter_email =>
      'Por favor, ingresa tu correo electrónico';

  @override
  String get auth_error_valid_email => 'Ingresa un correo electrónico válido';

  @override
  String get auth_label_password => 'CONTRASEÑA';

  @override
  String get auth_hint_password => 'Ingresa tu contraseña';

  @override
  String get auth_error_enter_password => 'Por favor, ingresa tu contraseña';

  @override
  String get auth_error_password_min_length =>
      'La contraseña debe tener al menos 6 caracteres';

  @override
  String get auth_forgot_password => '¿Olvidaste tu contraseña?';

  @override
  String get auth_signing_in => 'Iniciando sesión...';

  @override
  String get auth_or_continue_with => 'O CONTINÚA CON';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => 'Invitado';

  @override
  String get auth_dont_have_account => '¿No tienes una cuenta? ';

  @override
  String get auth_signup_success => '¡Cuenta creada con éxito!';

  @override
  String get auth_signup_subtitle =>
      'Comienza a controlar tu dinero sin esfuerzo';

  @override
  String get auth_label_full_name => 'NOMBRE COMPLETO';

  @override
  String get auth_hint_full_name => 'Ingresa tu nombre completo';

  @override
  String get auth_error_enter_name => 'Por favor, ingresa tu nombre';

  @override
  String get auth_error_name_min_length =>
      'El nombre debe tener al menos 2 caracteres';

  @override
  String get auth_hint_email_example => 'nombre@ejemplo.com';

  @override
  String get auth_hint_password_min => 'Al menos 6 caracteres';

  @override
  String get auth_error_enter_password_signup =>
      'Por favor, ingresa una contraseña';

  @override
  String get auth_label_confirm_password => 'CONFIRMAR CONTRASEÑA';

  @override
  String get auth_hint_confirm_password => 'Vuelve a ingresar tu contraseña';

  @override
  String get auth_error_confirm_password => 'Por favor, confirma tu contraseña';

  @override
  String get auth_error_passwords_do_not_match =>
      'Las contraseñas no coinciden';

  @override
  String get auth_creating_account => 'Creando cuenta...';

  @override
  String get common_or => 'O';

  @override
  String get auth_continue_with_google => 'Continuar con Google';

  @override
  String get auth_already_have_account_prompt => '¿Ya tienes una cuenta? ';

  @override
  String get auth_explore_as_guest =>
      'Explorar como invitado sin iniciar sesión';

  @override
  String get auth_password_weak => 'Débil (usa 8+ caracteres y números)';

  @override
  String get auth_password_good => 'Buena contraseña';

  @override
  String get auth_password_strong => 'Contraseña segura';

  @override
  String get auth_password_min_chars => 'Mínimo 6 caracteres';

  @override
  String get auth_trust_encryption =>
      'Cifrado AES de 256 bits  •  Enfoque local primero  •  Privado';

  @override
  String get auth_trust_consent =>
      'Tus datos financieros nunca salen de tu dispositivo sin consentimiento.';

  @override
  String get date_today => 'Hoy';

  @override
  String get date_yesterday => 'Ayer';

  @override
  String get home_greeting_morning => 'Buenos días,';

  @override
  String get home_greeting_afternoon => 'Buenas tardes,';

  @override
  String get home_greeting_evening => 'Buenas noches,';

  @override
  String get home_balance_label => 'Balance';

  @override
  String get home_monthly_income_label => 'Ingresos mensuales';

  @override
  String get home_monthly_expenses_label => 'Gastos mensuales';

  @override
  String get home_tab_balance => 'Balance';

  @override
  String get home_tab_income => 'Ingresos';

  @override
  String get home_tab_expense => 'Gastos';

  @override
  String get home_badge_net_available => 'Neto disponible';

  @override
  String get home_badge_deficit => 'Déficit este mes';

  @override
  String get home_badge_received => 'Total recibido este mes';

  @override
  String get home_badge_spent => 'Total gastado este mes';

  @override
  String get home_badge_debts_excluded => 'Deudas excluidas';

  @override
  String get home_header_recent_income => 'Ingresos recientes';

  @override
  String get home_header_recent_expenses => 'Gastos recientes';

  @override
  String get home_header_recent_transactions => 'Transacciones recientes';

  @override
  String get home_header_history => 'Historial';

  @override
  String get home_empty_income_title => 'Sin transacciones de ingresos';

  @override
  String get home_empty_expenses_title => 'Sin transacciones de gastos';

  @override
  String get home_empty_transactions_title => 'Aún no hay transacciones';

  @override
  String get home_empty_income_sub =>
      'Toca para añadir una transacción de ingreso';

  @override
  String get home_empty_expenses_sub =>
      'Toca para añadir una transacción de gasto';

  @override
  String get home_empty_transactions_sub =>
      'Toca para añadir tu primera transacción';

  @override
  String get home_cta_view_all_income => 'Ver todos los ingresos en Historial';

  @override
  String get home_cta_view_all_expenses => 'Ver todos los gastos en Historial';

  @override
  String get home_cta_view_all_transactions =>
      'Ver todas las transacciones en Historial';

  @override
  String get home_prompt_active_snackbar =>
      '¡El seguimiento automático está activo! Los SMS bancarios se registrarán automáticamente.';

  @override
  String get home_prompt_title => '¿Activar seguimiento automático?';

  @override
  String get home_prompt_desc =>
      'Buddy puede registrar automáticamente tus gastos leyendo de forma segura las notificaciones bancarias para que nunca tengas que anotarlos a mano.';

  @override
  String get home_prompt_f1_title => 'Instantáneo y sin esfuerzo';

  @override
  String get home_prompt_f1_desc =>
      'Registra gastos automáticamente desde notificaciones y SMS';

  @override
  String get home_prompt_f2_title => '100% privado y en tu dispositivo';

  @override
  String get home_prompt_f2_desc =>
      'Las notificaciones se leen localmente. Ningún dato sale jamás de tu dispositivo';

  @override
  String get home_prompt_f3_title => 'Control total en cualquier momento';

  @override
  String get home_prompt_f3_desc =>
      'Pausa o desactívalo cuando quieras en Ajustes';

  @override
  String get home_prompt_enable_snackbar =>
      '¡Activa \"Buddy\" en los ajustes de acceso a notificaciones para comenzar el seguimiento automático!';

  @override
  String get home_prompt_btn_turn_on => 'Activar seguimiento automático';

  @override
  String get home_prompt_btn_maybe_later => 'Quizás más tarde';

  @override
  String get txn_edit_title => 'Editar transacción';

  @override
  String get txn_new_title => 'Nueva transacción';

  @override
  String get txn_record_expense_subtitle => 'Registra un gasto realizado';

  @override
  String get txn_record_income_subtitle => 'Registra un ingreso recibido';

  @override
  String get txn_amount_label => 'Monto';

  @override
  String get txn_category_label => 'Categoría';

  @override
  String get txn_note_optional_label => 'Nota (opcional)';

  @override
  String get txn_date_label => 'Fecha';

  @override
  String get txn_note_hint => 'ej., Almuerzo con amigos, Supermercado...';

  @override
  String txn_view_all_categories(int count) {
    return 'Ver todas ($count)';
  }

  @override
  String txn_more_count(int count) {
    return 'Más ($count)';
  }

  @override
  String get txn_category_selected => 'Seleccionado';

  @override
  String get txn_more_categories => 'Más categorías';

  @override
  String txn_more_options_count(int count) {
    return '+$count opciones más';
  }

  @override
  String get txn_view_all_category_options =>
      'Ver todas las opciones de categorías';

  @override
  String get txn_expense_categories_title => 'Categorías de gastos';

  @override
  String get txn_income_categories_title => 'Categorías de ingresos';

  @override
  String txn_categories_available(int count) {
    return '$count categorías disponibles';
  }

  @override
  String get txn_search_categories_hint => 'Buscar categorías...';

  @override
  String get txn_no_categories_found => 'No se encontraron categorías';

  @override
  String get txn_delete_category_title => '¿Eliminar categoría?';

  @override
  String txn_delete_category_confirm(String name) {
    return '¿Seguro que deseas eliminar \"$name\"?\n\nLas transacciones existentes con esta categoría permanecerán intactas, pero esta categoría se eliminará de tu lista.';
  }

  @override
  String txn_category_deleted(String name) {
    return 'Categoría \"$name\" eliminada';
  }

  @override
  String txn_delete_category_error(String error) {
    return 'Error al eliminar la categoría: $error';
  }

  @override
  String get txn_update_expense => 'Actualizar gasto';

  @override
  String get txn_update_income => 'Actualizar ingreso';

  @override
  String get txn_save_expense => 'Guardar gasto';

  @override
  String get txn_save_income => 'Guardar ingreso';

  @override
  String get txn_error_enter_amount => 'Por favor, ingresa un monto';

  @override
  String get txn_error_valid_amount => 'Por favor, ingresa un monto válido';

  @override
  String get txn_error_select_category => 'Por favor, selecciona una categoría';

  @override
  String get txn_updated_online => '¡Transacción actualizada!';

  @override
  String get txn_updated_offline =>
      '¡Transacción actualizada localmente! (Se sincronizará cuando estés en línea)';

  @override
  String get txn_saved_online => '¡Transacción guardada!';

  @override
  String get txn_saved_offline =>
      '¡Transacción guardada localmente! (Se sincronizará cuando estés en línea)';

  @override
  String get txn_save_failed =>
      'Error al guardar. Por favor, inténtalo de nuevo.';

  @override
  String get cat_create_title => 'Crear categoría';

  @override
  String get cat_add_custom_expense =>
      'Añadir una categoría de gasto personalizada';

  @override
  String get cat_add_custom_income =>
      'Añadir una categoría de ingreso personalizada';

  @override
  String get cat_preview_default => 'Vista previa de la categoría';

  @override
  String get cat_expense_custom_subtitle => 'Gasto • Categoría personalizada';

  @override
  String get cat_income_custom_subtitle => 'Ingreso • Categoría personalizada';

  @override
  String get cat_preview_badge => 'VISTA PREVIA';

  @override
  String get cat_name_label => 'Nombre de la categoría';

  @override
  String get cat_name_hint => 'ej., Starbucks, Libros, Gimnasio';

  @override
  String get cat_color_label => 'Color de la categoría';

  @override
  String get cat_choose_icon_label => 'Elegir icono';

  @override
  String get cat_save_button => 'Guardar categoría';

  @override
  String cat_added_success(String name) {
    return 'Categoría \"$name\" añadida';
  }

  @override
  String get detail_appbar_title => 'Detalles de la transacción';

  @override
  String get detail_subtitle_income => 'Ingreso • Registrado en Buddy';

  @override
  String get detail_subtitle_expense => 'Gasto • Registrado en Buddy';

  @override
  String get detail_badge_auto => 'Auto';

  @override
  String get detail_total_income_received => 'Total de ingresos recibidos';

  @override
  String get detail_total_amount_spent => 'Monto total gastado';

  @override
  String get detail_recorded_in_buddy => 'Registrado en Buddy';

  @override
  String get detail_meta_time_label => 'Hora';

  @override
  String get detail_meta_time_subvalue => 'Registrado a las';

  @override
  String get detail_meta_category_subvalue => 'Clasificación';

  @override
  String get detail_meta_id_label => 'ID de transacción';

  @override
  String get detail_meta_id_subvalue => 'Referencia del sistema';

  @override
  String get detail_entry_source_header => 'ORIGEN DE ENTRADA';

  @override
  String get detail_source_manual_name => 'Entrada manual';

  @override
  String get detail_source_manual_sub => 'Creado manualmente en Buddy';

  @override
  String get detail_source_manual_badge => 'Manual';

  @override
  String get detail_source_bank_sms => 'SMS bancario';

  @override
  String get detail_source_smart_auto => 'Detección automática inteligente';

  @override
  String get detail_source_auto_payment => 'Pago detectado automáticamente';

  @override
  String get detail_source_auto_bank_alert =>
      'Alerta bancaria detectada automáticamente';

  @override
  String get detail_source_smart_sms => 'Detección inteligente por SMS';

  @override
  String get detail_source_auto_sms => 'Detectado automáticamente vía SMS';

  @override
  String get detail_source_auto_generic => 'Detectado automáticamente';

  @override
  String get detail_source_auto_app => 'Aplicación detectada automáticamente';

  @override
  String get detail_source_auto_card =>
      'Tarjeta/pago detectado automáticamente';

  @override
  String get detail_notes_and_remarks => 'NOTAS Y OBSERVACIONES';

  @override
  String get detail_open_receipt => 'Abrir recibo';

  @override
  String get detail_sheet_title => 'Recibo y exportación';

  @override
  String get detail_sheet_subtitle => 'Comprobante digital en PDF listo';

  @override
  String get detail_action_open_title => 'Abrir documento';

  @override
  String get detail_action_open_sub =>
      'Ver recibo en alta resolución en tu dispositivo';

  @override
  String get detail_action_share_title => 'Compartir recibo en PDF';

  @override
  String get detail_action_share_sub =>
      'Enviar por WhatsApp, Correo, Telegram o AirDrop';

  @override
  String get detail_action_print_title => 'Imprimir recibo';

  @override
  String get detail_action_print_sub =>
      'Enviar a impresora inalámbrica conectada';

  @override
  String get detail_delete_title => '¿Eliminar transacción?';

  @override
  String get detail_delete_confirm =>
      '¿Seguro que deseas eliminar esta transacción? Esta acción no se puede deshacer.';

  @override
  String detail_pdf_error(String error) {
    return 'Error al generar el PDF: $error';
  }

  @override
  String get filtered_title_all => 'Todas las transacciones';

  @override
  String get filtered_title_income => 'Transacciones de ingresos';

  @override
  String get filtered_title_expense => 'Transacciones de gastos';

  @override
  String get filtered_toggle_today => 'Hoy';

  @override
  String get filtered_toggle_this_month => 'Este mes';

  @override
  String get filtered_total_label => 'Total';

  @override
  String get filtered_empty_all => 'Sin transacciones';

  @override
  String get filtered_empty_income => 'Sin transacciones de ingresos';

  @override
  String get filtered_empty_expense => 'Sin transacciones de gastos';

  @override
  String filtered_empty_for_date(String date) {
    return 'para $date';
  }

  @override
  String get stats_appbar_title => 'Estadísticas';

  @override
  String get stats_pdf_no_txns =>
      'No se encontraron transacciones para este período';

  @override
  String get stats_report_daily => 'Informe diario';

  @override
  String get stats_report_weekly => 'Informe semanal';

  @override
  String get stats_report_monthly => 'Informe mensual';

  @override
  String get stats_report_yearly => 'Informe anual';

  @override
  String get stats_report_ready => 'Informe listo';

  @override
  String get stats_pdf_open => 'Abrir PDF';

  @override
  String get stats_pdf_share => 'Compartir PDF';

  @override
  String get stats_pdf_print => 'Imprimir PDF';

  @override
  String get stats_picker_select_day => 'Seleccionar día';

  @override
  String get stats_picker_select_week => 'Seleccionar semana';

  @override
  String get stats_picker_select_month => 'Seleccionar mes';

  @override
  String get stats_picker_select_year => 'Seleccionar año';

  @override
  String get stats_this_week => 'Esta semana';

  @override
  String get stats_last_week => 'La semana pasada';

  @override
  String get stats_period_day => 'Día';

  @override
  String get stats_period_week => 'Semana';

  @override
  String get stats_period_month => 'Mes';

  @override
  String get stats_period_year => 'Año';

  @override
  String get stats_mode_chart => 'Gráfico';

  @override
  String get stats_mode_calendar => 'Calendario';

  @override
  String get stats_total_spent => 'Total gastado';

  @override
  String get stats_total_earned => 'Total ingresado';

  @override
  String stats_pct_of_total(String pct) {
    return '$pct% del total';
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
      other: '$countString categorías',
      one: '1 categoría',
    );
    return '$_temp0';
  }

  @override
  String get stats_compare_yesterday => 'ayer';

  @override
  String get stats_compare_last_week => 'la semana pasada';

  @override
  String get stats_compare_last_month => 'el mes pasado';

  @override
  String get stats_compare_last_year => 'el año pasado';

  @override
  String stats_reset_filter(String name) {
    return 'Restablecer: $name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '$pct% vs $period';
  }

  @override
  String get stats_tap_slice_to_filter => 'Toca una porción para filtrar';

  @override
  String get stats_no_txns_today => 'No hay transacciones registradas para hoy';

  @override
  String stats_nothing_recorded(String range) {
    return 'Nada registrado para $range';
  }

  @override
  String get stats_category_breakdown => 'Desglose por categorías';

  @override
  String get stats_reset => 'Restablecer';

  @override
  String get stats_peak_none => 'Ninguno';

  @override
  String get stats_avg_txn => 'Promedio / Transacción';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString transacciones hoy',
      one: '1 transacción hoy',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => 'Promedio mensual';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString meses activos',
      one: '1 mes activo',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => 'Promedio diario';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString días activos',
      one: '1 día activo',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => 'Gasto máximo';

  @override
  String get stats_peak_income => 'Ingreso máximo';

  @override
  String stats_peak_label(String label) {
    return 'Pico · $label';
  }

  @override
  String get stats_no_activity => 'Sin actividad';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString transacciones',
      one: '1 transacción',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => 'No hay gastos aquí';

  @override
  String get stats_empty_title_income => 'No hay ingresos aquí';

  @override
  String get stats_empty_sub =>
      'Usa las flechas de arriba para consultar otro período.';

  @override
  String get stats_no_txns_found => 'No se encontraron transacciones.';

  @override
  String get debt_snack_separate_on =>
      'Modo separado ACTIVADO: Las deudas no afectarán el balance de tu billetera principal';

  @override
  String get debt_snack_separate_off =>
      'Modo combinado: Las deudas se suman al balance de tu billetera principal';

  @override
  String get debt_title => 'Préstamos y deudas';

  @override
  String get debt_subtitle =>
      'Controla préstamos a amigos, deudas y devoluciones';

  @override
  String get debt_separate_toggle => 'Separado';

  @override
  String get debt_hero_net_balance => 'Balance neto';

  @override
  String get debt_hero_to_receive_lent => 'Por cobrar (Prestado)';

  @override
  String get debt_hero_to_pay_borrowed => 'Por pagar (Deudas)';

  @override
  String get debt_hero_all_settled => 'Todo saldado';

  @override
  String get debt_hero_you_are_owed_net => 'Te deben en neto';

  @override
  String get debt_hero_you_owe_net => 'Debes en neto';

  @override
  String get debt_hero_no_pending_dues => 'Sin deudas pendientes';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pendientes por cobrar',
      one: '1 pendiente por cobrar',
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
      other: '$countString pendientes por pagar',
      one: '1 pendiente por pagar',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => 'Por cobrar';

  @override
  String get debt_tab_to_pay => 'Por pagar';

  @override
  String get debt_sync_dialog_title => '¿Mantener deudas separadas?';

  @override
  String get debt_sync_dialog_subtitle =>
      'Elige si el dinero prestado o debido afecta el balance de tu billetera principal.';

  @override
  String get debt_sync_keep_separate => 'Mantener separado';

  @override
  String get debt_sync_on_desc =>
      'ACTIVADO: Las deudas permanecen únicamente en esta pestaña';

  @override
  String get debt_sync_off_desc =>
      'DESACTIVADO (Predeterminado): Las deudas se combinan con el balance de tu billetera';

  @override
  String get debt_sync_bullet1_title =>
      'Cuando está DESACTIVADO (Predeterminado — Combinado)';

  @override
  String get debt_sync_bullet1_desc =>
      'El dinero que te deben tus amigos se suma a tu balance total. El dinero que debes a otros se resta. Ambos se reflejan en Inicio y Estadísticas.';

  @override
  String get debt_sync_bullet2_title => 'Cuando está ACTIVADO (Separado)';

  @override
  String get debt_sync_bullet2_desc =>
      'Los préstamos y deudas se quedan solo en esta pestaña. El balance de tu billetera principal y las estadísticas ignorarán completamente las deudas con amigos.';

  @override
  String get debt_sync_bullet3_title => 'Guardado en tu cuenta';

  @override
  String get debt_sync_bullet3_desc =>
      'Tu elección se recuerda automáticamente al reiniciar o reinstalar la app.';

  @override
  String get debt_sync_got_it => 'Entendido';

  @override
  String get debt_status_all => 'Todos';

  @override
  String get debt_status_pending => 'Pendiente';

  @override
  String get debt_status_settled => 'Saldado';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return 'Pagado a tiempo ($date)';
  }

  @override
  String get debt_status_paid_on_time => 'Pagado a tiempo';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return 'Pagado con $days d de retraso ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return 'Pagado con $days d de retraso';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return 'Saldado el $date';
  }

  @override
  String get debt_status_settled_alone => 'Saldado';

  @override
  String get debt_status_due_today => '¡Vence hoy!';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vencido por $count días',
      one: 'Vencido por 1 día',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => 'Vence mañana';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vence en $count días',
      one: 'Vence en 1 día',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => 'Amigo (Prestado)';

  @override
  String get debt_fallback_friend_borrowed => 'Amigo (Debo)';

  @override
  String debt_given_on_date(String date) {
    return 'Entregado el $date';
  }

  @override
  String debt_taken_on_date(String date) {
    return 'Recibido el $date';
  }

  @override
  String get debt_repayment_progress => 'Progreso de pago';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '$percent% • Pagado $paid de $total';
  }

  @override
  String debt_repay_date(String date) {
    return 'Fecha de pago: $date';
  }

  @override
  String get debt_action_remind => 'Recordar';

  @override
  String get debt_action_settle => 'Saldar';

  @override
  String get debt_action_repay => 'Pagar';

  @override
  String get debt_action_reopen => 'Reabrir';

  @override
  String get debt_empty_filtered_title => 'No hay registros coincidentes';

  @override
  String get debt_empty_title => 'Aún no hay registros de préstamos ni deudas';

  @override
  String get debt_empty_filtered_subtitle =>
      'Intenta seleccionar un filtro diferente arriba';

  @override
  String get debt_empty_subtitle =>
      'Presta dinero a amigos o lleva el control de lo que debes.\n¡Seguimiento automático de gastos e ingresos integrado!';

  @override
  String get debt_empty_show_all => 'Mostrar todos los registros';

  @override
  String get debt_empty_add_first => 'Añadir primer registro';

  @override
  String get debt_tab_lent => 'Prestado';

  @override
  String get debt_tab_borrowed => 'Debo';

  @override
  String get debt_sheet_edit_title => 'Editar registro de deuda';

  @override
  String get debt_sheet_new_lent_title => 'Nuevo registro de dinero prestado';

  @override
  String get debt_sheet_new_borrow_title => 'Nuevo registro de dinero debido';

  @override
  String get debt_sheet_lent_sub =>
      'Registra dinero que prestaste para cobrarlo más tarde';

  @override
  String get debt_sheet_borrow_sub =>
      'Registra dinero que pediste prestado para pagarlo más tarde';

  @override
  String get debt_contact_select_title => 'Seleccionar contacto anterior';

  @override
  String get debt_contact_search_hint => 'Buscar nombre de contacto...';

  @override
  String get debt_contact_empty => 'No se encontraron contactos';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros pendientes',
      one: '1 registro pendiente',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => 'Fecha de devolución';

  @override
  String get debt_date_lent => 'Fecha de préstamo';

  @override
  String get debt_date_borrowed => 'Fecha en que se pidió prestado';

  @override
  String get debt_error_enter_valid_amount =>
      'Por favor, ingresa un monto válido';

  @override
  String get debt_error_enter_contact =>
      'Por favor, ingresa el nombre del contacto';

  @override
  String get debt_snack_updated_offline =>
      '¡Registro actualizado localmente! (Se sincronizará cuando estés en línea)';

  @override
  String get debt_snack_saved_offline =>
      '¡Registro guardado localmente! (Se sincronizará cuando estés en línea)';

  @override
  String get debt_snack_updated => '¡Registro actualizado!';

  @override
  String get debt_snack_lent_saved => '¡Registro de préstamo guardado!';

  @override
  String get debt_snack_borrow_saved => '¡Registro de deuda guardado!';

  @override
  String debt_snack_save_failed(String error) {
    return 'Error al guardar: $error';
  }

  @override
  String get debt_error_enter_amount => 'Ingresa el monto';

  @override
  String get debt_error_enter_valid_number => 'Ingresa un número válido';

  @override
  String get debt_amount_label => 'Monto';

  @override
  String get debt_contact_hint_lent => 'Nombre del amigo o contacto';

  @override
  String get debt_contact_hint_borrow => 'Nombre del prestamista o contacto';

  @override
  String get debt_error_contact_required =>
      'El nombre del contacto es obligatorio';

  @override
  String get debt_contact_recent_label => 'Recientes:';

  @override
  String get debt_contact_suggestions_label => 'Sugerencias:';

  @override
  String debt_contact_more_count(int count) {
    return '+$count más';
  }

  @override
  String get debt_timeline_title => 'Cronograma de pago';

  @override
  String get debt_timeline_overdue => 'Vencido';

  @override
  String debt_timeline_days_remaining(int days) {
    return '$days d restantes';
  }

  @override
  String debt_timeline_in_days(int days) {
    return 'En $days días';
  }

  @override
  String get debt_quick_3_days => '+3 días';

  @override
  String get debt_quick_1_week => '+1 semana';

  @override
  String get debt_quick_2_weeks => '+2 semanas';

  @override
  String get debt_quick_1_month => '+1 mes';

  @override
  String get debt_urgency_flexible => 'Flexible';

  @override
  String get debt_urgency_normal => 'Normal';

  @override
  String get debt_urgency_strict => 'Estricto';

  @override
  String get debt_note_hint => 'Nota o motivo (opcional)';

  @override
  String get debt_remind_switch_label => 'Recordar el día del pago';

  @override
  String get debt_btn_update => 'Actualizar registro';

  @override
  String get debt_btn_save_lent => 'Guardar registro de préstamo';

  @override
  String get debt_btn_save_borrow => 'Guardar registro de deuda';

  @override
  String debt_reminder_subject(String amount) {
    return 'Recordatorio amistoso de pago ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return 'Hola, $name:\n\n¡Espero que estés muy bien! Te escribo un recordatorio amistoso sobre los $amount prestados el $date.\nComo acordamos, la fecha de pago esperada era $dueDate.\n\nPor favor, avísame cuando te sea conveniente hacer la transferencia. ¡Muchas gracias!';
  }

  @override
  String debt_snack_share_failed(String error) {
    return 'No se pudo abrir la opción de compartir: $error';
  }

  @override
  String get debt_settle_title_lent => 'Saldar monto prestado';

  @override
  String get debt_settle_title_borrow => 'Registrar pago de deuda';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • Restante: $remaining';
  }

  @override
  String get debt_settle_prompt_lent => '¿Cuánto te devolvieron?';

  @override
  String get debt_settle_prompt_borrow => '¿Cuánto estás pagando?';

  @override
  String get debt_settle_full_chip => 'Total';

  @override
  String get debt_settle_note_hint =>
      'Nota (opcional, ej. Transferencia, Efectivo, Parte 1)';

  @override
  String get debt_settle_label_settling => 'Saldando';

  @override
  String get debt_settle_label_fully_settled => '✅ Totalmente saldado';

  @override
  String get debt_settle_label_remaining => 'Restante';

  @override
  String get debt_settle_value_done => '¡Listo!';

  @override
  String get debt_settle_record_as_income =>
      'Registrar como Ingreso en tu historial';

  @override
  String get debt_settle_record_as_expense =>
      'Registrar como Gasto en tu historial';

  @override
  String get debt_snack_fully_settled => '¡Totalmente saldado!';

  @override
  String debt_snack_partial_payment(String amount) {
    return 'Pago parcial de $amount registrado.';
  }

  @override
  String get debt_btn_confirm_full_settlement => 'Confirmar saldo total';

  @override
  String get debt_btn_confirm_full_repayment => 'Confirmar pago total';

  @override
  String get debt_btn_record_partial_settlement => 'Registrar saldo parcial';

  @override
  String get debt_btn_record_partial_repayment => 'Registrar pago parcial';

  @override
  String get debt_snack_reopened => 'Registro reabierto como pendiente';

  @override
  String get debt_detail_title => 'Detalles de la deuda';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • Dinero prestado';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • Dinero debido';
  }

  @override
  String get debt_detail_direction_lent => 'Prestaste (Por cobrar)';

  @override
  String get debt_detail_direction_borrowed => 'Pediste prestado (Por pagar)';

  @override
  String get debt_detail_amount_fully_settled => 'Totalmente saldado';

  @override
  String get debt_detail_amount_remaining => 'Saldo restante';

  @override
  String get debt_detail_amount_to_receive => 'Monto por cobrar';

  @override
  String get debt_detail_amount_to_repay => 'Monto por pagar';

  @override
  String debt_detail_of_original(String amount) {
    return 'de $amount';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return 'Pagado: $amount ($percent%)';
  }

  @override
  String get debt_detail_100_repaid => '100% pagado';

  @override
  String debt_detail_left_amount(String amount) {
    return 'Falta: $amount';
  }

  @override
  String get debt_detail_meta_initiated => 'Fecha de inicio';

  @override
  String debt_detail_repaid_on(String date) {
    return 'Pagado el $date';
  }

  @override
  String get debt_detail_settled => 'Saldado';

  @override
  String get debt_detail_due_today => 'Vence hoy';

  @override
  String debt_detail_days_overdue(num days) {
    return '$days d de retraso';
  }

  @override
  String debt_detail_in_days(num days) {
    return 'En $days días';
  }

  @override
  String get debt_detail_notif_active =>
      'El recordatorio de notificación para la fecha de vencimiento está activo';

  @override
  String get debt_detail_note_label => 'Nota';

  @override
  String debt_detail_history_title(int count) {
    return 'Historial de pagos ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return 'Total: +$amount';
  }

  @override
  String get debt_settlement_note_full => 'Pago total';

  @override
  String get debt_settlement_note_partial => 'Pago parcial';

  @override
  String get debt_btn_record_settlement => 'Registrar cobro';

  @override
  String get debt_btn_record_repayment => 'Registrar pago';

  @override
  String get debt_btn_send_whatsapp => 'Enviar recordatorio por WhatsApp';

  @override
  String get debt_btn_reopen => 'Reabrir como deuda pendiente';

  @override
  String get debt_status_due_today_caps => 'Vence hoy';

  @override
  String debt_status_overdue_days_abs(num days) {
    return 'Vencido por $days días';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return 'Pendiente • Vence en $days días';
  }

  @override
  String get debt_delete_dialog_title => '¿Eliminar registro?';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return '¿Seguro que deseas eliminar este registro de deuda de $name ($amount)?';
  }

  @override
  String get debt_delete_linked_txn =>
      'Eliminar también la transacción asociada de Gasto/Ingreso';

  @override
  String get debt_snack_deleted => 'Registro eliminado';

  @override
  String get offline_banner_offline =>
      'Estás sin conexión • Trabajando localmente';

  @override
  String get offline_banner_online =>
      'De nuevo en línea • Sincronizando cambios';

  @override
  String get offline_banner_check => 'Comprobar';

  @override
  String get currency_picker_title_existing => 'Selecciona tu país y moneda';

  @override
  String get currency_picker_title_normal => 'País y moneda';

  @override
  String get currency_picker_note_existing =>
      '¡Buddy ahora es compatible con más de 195 países! Selecciona tu país para que los símbolos de moneda y el seguimiento automático coincidan con tu moneda local. Los montos de las transacciones existentes no cambiarán.';

  @override
  String get currency_picker_note_normal =>
      'Cambiar la moneda solo actualiza el símbolo mostrado y las reglas de seguimiento automático. Los montos de tus transacciones existentes no se convierten.';

  @override
  String get currency_picker_search_hint => 'Buscar país o moneda...';

  @override
  String get currency_picker_select_country => 'Selecciona un país';

  @override
  String currency_picker_save(String flag, String code) {
    return 'Guardar — $flag $code';
  }

  @override
  String get guest_modal_saved_google =>
      '¡Cuenta guardada con Google! Datos preservados.';

  @override
  String get guest_modal_merged_success =>
      '¡Fusionado con éxito! Todos los datos de invitado guardados.';

  @override
  String get guest_modal_linked_google =>
      '¡Cuenta vinculada con Google! Datos preservados.';

  @override
  String get guest_modal_merged_guest_added =>
      '¡Fusionado con éxito! Datos de invitado añadidos a la cuenta.';

  @override
  String get guest_modal_created_success =>
      '¡Cuenta creada! Todos tus datos están guardados.';

  @override
  String get guest_modal_signed_in_merged =>
      '¡Sesión iniciada! Transacciones de invitado fusionadas en la cuenta.';

  @override
  String get guest_modal_existing_title => 'Cuenta existente encontrada';

  @override
  String guest_modal_existing_msg(String email) {
    return 'Ya existe una cuenta con $email. ¿Deseas fusionar todas tus transacciones de invitado en esta cuenta?';
  }

  @override
  String get guest_modal_btn_merge => 'Fusionar datos';

  @override
  String get guest_modal_account_exists_title => 'La cuenta ya existe';

  @override
  String guest_modal_account_exists_msg(String email) {
    return 'Ya hay una cuenta registrada para $email. ¿Deseas cambiar a Iniciar sesión y fusionar tus datos de invitado?';
  }

  @override
  String get guest_modal_btn_signin_merge => 'Iniciar sesión y fusionar';

  @override
  String get guest_modal_header_save => 'Guarda tu cuenta';

  @override
  String get guest_modal_sub_preserve =>
      'Conserva todas tus transacciones permanentemente';

  @override
  String get guest_modal_sub_merge =>
      'Fusiona tus datos de invitado en una cuenta existente';

  @override
  String get guest_modal_google_save => 'Guardar con Google';

  @override
  String get guest_modal_google_signin =>
      'Iniciar sesión y fusionar con Google';

  @override
  String get guest_modal_divider_save => 'o guardar con correo electrónico';

  @override
  String get guest_modal_divider_signin =>
      'o iniciar sesión con correo electrónico';

  @override
  String get guest_modal_btn_save_account => 'Guardar cuenta';

  @override
  String get guest_modal_btn_signin_merge_data =>
      'Iniciar sesión y fusionar datos';

  @override
  String get guest_modal_loading_saving => 'Guardando cuenta...';

  @override
  String get guest_modal_loading_merging => 'Fusionando datos...';

  @override
  String get guest_modal_hint_password_create =>
      'Crea una contraseña (mínimo 6 caracteres)';

  @override
  String get guest_modal_hint_password_enter =>
      'Ingresa la contraseña de tu cuenta';

  @override
  String get profile_action_loading => 'Por favor, espera...';

  @override
  String get profile_action_loading_moment => 'Espera un momento...';

  @override
  String get profile_member_recent => 'Reciente';

  @override
  String get profile_section_appearance => 'Apariencia';

  @override
  String get profile_section_help => 'Ayuda y soporte';

  @override
  String get profile_rate_playstore => 'Califícanos en Play Store';

  @override
  String get profile_rate_playstore_sub =>
      'Si te gusta Buddy, déjanos una reseña';

  @override
  String get profile_report_bug => 'Informar de un error';

  @override
  String get profile_request_feature => 'Sugerir una función';

  @override
  String get profile_buy_chai => 'Invítame un café';

  @override
  String get profile_privacy_policy => 'Política de privacidad';

  @override
  String get profile_terms => 'Términos del servicio';

  @override
  String get profile_section_account => 'Cuenta';

  @override
  String get profile_signin_save => 'Iniciar sesión / Guardar cuenta';

  @override
  String get profile_signin_save_sub =>
      'Conserva todos tus datos de invitado permanentemente';

  @override
  String get profile_logout => 'Cerrar sesión';

  @override
  String get profile_delete_account => 'Eliminar cuenta';

  @override
  String get profile_delete_account_sub => 'Elimina permanentemente tus datos';

  @override
  String get profile_guest_banner_title => 'Guarda tus datos de invitado';

  @override
  String get profile_guest_banner_sub =>
      'Inicia sesión o crea una cuenta para sincronizar permanentemente.';

  @override
  String get profile_guest_user => 'Usuario invitado';

  @override
  String get profile_add_name => 'Añade tu nombre';

  @override
  String get profile_guest_signin_badge => 'Iniciar sesión';

  @override
  String get profile_guest_tap_save =>
      'Toca para iniciar sesión y guardar tus transacciones';

  @override
  String profile_member_since(String date) {
    return 'Miembro desde $date';
  }

  @override
  String get profile_balance_this_month => 'Balance este mes';

  @override
  String get profile_income_chip => 'Ingresos';

  @override
  String get profile_expenses_chip => 'Gastos';

  @override
  String get profile_stat_top_category => 'Categoría principal';

  @override
  String get profile_stat_saved => 'Ahorrado';

  @override
  String get profile_stat_transactions => 'Transacciones';

  @override
  String get profile_theme_system => 'Sistema';

  @override
  String get profile_theme_light => 'Claro';

  @override
  String get profile_theme_dark => 'Oscuro';

  @override
  String get profile_name_updated => 'Nombre actualizado';

  @override
  String get profile_edit_name_title => 'Editar nombre';

  @override
  String get profile_edit_name_sub =>
      'Ingresa el nombre que deseas mostrar en tu perfil e informes.';

  @override
  String get profile_edit_name_hint => 'Tu nombre';

  @override
  String get profile_btn_cancel => 'Cancelar';

  @override
  String get profile_btn_save => 'Guardar';

  @override
  String get profile_logout_guest_title => '¿Cerrar sesión como invitado?';

  @override
  String get profile_logout_guest_msg =>
      'Todas tus transacciones, categorías y deudas se eliminarán permanentemente.\n\n¡Guarda tu cuenta primero para proteger todos tus datos!';

  @override
  String get profile_logout_guest_btn_delete => 'Cerrar sesión y eliminar';

  @override
  String get profile_logout_guest_btn_save => 'Guardar cuenta primero';

  @override
  String get profile_logout_title => '¿Cerrar sesión?';

  @override
  String get profile_logout_msg =>
      'Deberás iniciar sesión de nuevo para acceder a tus datos.';

  @override
  String get profile_action_clearing_guest => 'Borrando datos de invitado...';

  @override
  String get profile_action_logging_out => 'Cerrando sesión...';

  @override
  String get profile_delete_title => '¿Eliminar cuenta?';

  @override
  String get profile_delete_msg =>
      'Esto eliminará permanentemente tu cuenta y todos tus datos. Esta acción no se puede deshacer.';

  @override
  String get profile_delete_btn_confirm => 'Eliminar';

  @override
  String get profile_delete_cannot_undo => 'Esta acción no se puede deshacer.';

  @override
  String get profile_action_deleting_account => 'Eliminando cuenta...';

  @override
  String get profile_delete_success => 'Cuenta eliminada con éxito';

  @override
  String get profile_verify_title => 'Verificación requerida';

  @override
  String get profile_verify_msg =>
      'Google requiere verificación de identidad para eliminar tu cuenta. ¿Deseas verificar con Google ahora?';

  @override
  String get profile_verify_btn_confirm => 'Verificar y eliminar';

  @override
  String get profile_verify_cancelled => 'Eliminación de cuenta cancelada.';

  @override
  String get profile_action_verifying_google => 'Verificando identidad...';

  @override
  String get profile_verify_google_cancelled =>
      'Verificación con Google cancelada. La cuenta no fue eliminada.';

  @override
  String get profile_action_verifying_pwd => 'Verificando contraseña...';

  @override
  String get profile_verify_pwd_incorrect =>
      'Contraseña incorrecta. La cuenta no fue eliminada.';

  @override
  String get profile_final_confirm_title => 'Confirmación final';

  @override
  String get profile_final_confirm_prefix => 'Por favor, escribe ';

  @override
  String get profile_final_confirm_keyword => 'ELIMINAR';

  @override
  String get profile_final_confirm_suffix =>
      '  a continuación para borrar permanentemente tu cuenta y todos los datos.';

  @override
  String get profile_final_confirm_btn => 'Eliminar todo';

  @override
  String get profile_pwd_confirm_title => 'Confirmar contraseña';

  @override
  String get profile_pwd_confirm_msg =>
      'Por favor, ingresa la contraseña de tu cuenta para autorizar la eliminación permanente.';

  @override
  String get profile_pwd_confirm_hint => 'Tu contraseña';

  @override
  String get profile_pwd_confirm_btn => 'Eliminar cuenta';

  @override
  String profile_snack_error(String error) {
    return 'Error: $error';
  }

  @override
  String get feedback_err_play_store => 'No se pudo abrir Google Play Store';

  @override
  String feedback_info_email_copied(String email) {
    return 'No se encontró aplicación de correo. ¡Correo del desarrollador ($email) copiado al portapapeles!';
  }

  @override
  String support_snack_copied(String url) {
    return 'Enlace de soporte copiado al portapapeles: $url';
  }

  @override
  String get support_prompt_title => '¿Disfrutas de Buddy? ☕';

  @override
  String get support_prompt_msg =>
      '¡Has estado controlando tus gastos con Buddy durante más de un mes! 💛\n\nBuddy es completamente gratis y sin anuncios. Si te ha facilitado la vida financiera, ¡considera invitarle un café al desarrollador para ayudar a que la app siga creciendo!';

  @override
  String get support_prompt_btn_chai => 'Invítame un café ☕';

  @override
  String get support_prompt_btn_rate => 'Calificar app / Enviar comentarios';

  @override
  String get support_prompt_btn_later => 'Quizás más tarde';

  @override
  String legal_err_cannot_open(String label) {
    return 'No se pudo abrir $label';
  }

  @override
  String legal_err_opening(String label, String error) {
    return 'Error al abrir $label: $error';
  }

  @override
  String get nav_home => 'Inicio';

  @override
  String get nav_stats => 'Estadísticas';

  @override
  String get nav_debts => 'Préstamos';

  @override
  String get nav_profile => 'Perfil';

  @override
  String csv_import_err_prefix(String error) {
    return 'Error de importación: $error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return 'Falló la importación: $message';
  }

  @override
  String get csv_import_btn_keep_saved => 'Mantener guardadas';

  @override
  String get csv_import_btn_undo_now => 'Deshacer ahora';

  @override
  String csv_import_undo_failed(String error) {
    return 'Error al deshacer: $error';
  }

  @override
  String get csv_import_no_categories_type =>
      'No se encontraron categorías para este tipo';

  @override
  String get settings_btn_enable => 'Activar';

  @override
  String get notif_action_yes => '✅ Sí, añadir';

  @override
  String get notif_action_no => '❌ No, ignorar';

  @override
  String notif_duplicate_big_text(int count) {
    return 'Se encontraron $count transacciones similares en las últimas 24 horas.\n\nToca \"Sí\" para añadir esta transacción o \"No\" para ignorarla.';
  }

  @override
  String get notif_duplicate_big_title => '⚠️ Posible duplicado';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ ¿Transacción duplicada?';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) - $count similares encontradas';
  }

  @override
  String get notif_added_big_text =>
      'Tu transacción se ha añadido automáticamente a tu registro de gastos.';

  @override
  String get notif_added_title => '✅ Transacción añadida';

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
    return '📅 Próximo: $person debe $amount';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 Próximo: Debes $amount a $person';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return '$person tiene programado devolver $amount en 2 días. ¡Quizás quieras enviarle un recordatorio!';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return 'Tu devolución de $amount a $person vence en 2 días. ¡Planifícalo con tiempo!';
  }

  @override
  String get notif_debt_advance_summary => 'Vence en 2 días';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 Devolución pendiente hoy: $person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 Devolución pendiente hoy: $person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return '$person tiene programado devolver $amount hoy. ¡Toca para ver los detalles!';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return 'Hoy es tu fecha programada para devolver $amount a $person.';
  }

  @override
  String get notif_debt_due_summary_lend =>
      'Devolución de prestatario pendiente';

  @override
  String get notif_debt_due_summary_borrow => 'Pago a prestamista pendiente';

  @override
  String csv_export_err_prefix(String error) {
    return 'Error de exportación: $error';
  }

  @override
  String get settings_snack_enable_buddy =>
      'Activa \"Buddy\" en los ajustes de acceso a notificaciones y luego regresa';

  @override
  String get pdf_receipt_income => 'RECIBO DE INGRESO';

  @override
  String get pdf_receipt_expense => 'RECIBO DE GASTO';

  @override
  String pdf_receipt_number(String shortId) {
    return 'RECIBO #$shortId';
  }

  @override
  String get pdf_receipt_total_income => 'TOTAL DE INGRESOS RECIBIDOS';

  @override
  String get pdf_receipt_total_expense => 'MONTO TOTAL PAGADO';

  @override
  String get pdf_receipt_verified => '[OK] Verificado y registrado en Buddy';

  @override
  String get pdf_receipt_specs => 'ESPECIFICACIONES DE LA TRANSACCIÓN';

  @override
  String get pdf_col_category => 'Categoría';

  @override
  String get pdf_col_type => 'Tipo de transacción';

  @override
  String get pdf_col_date => 'Fecha registrada';

  @override
  String get pdf_col_time => 'Hora registrada';

  @override
  String get pdf_col_entry_method => 'Método de registro';

  @override
  String get pdf_col_reference => 'Referencia interna';

  @override
  String get pdf_notes_remarks => 'NOTAS Y OBSERVACIONES';

  @override
  String get pdf_kpi_total_income => 'INGRESOS TOTALES';

  @override
  String get pdf_kpi_total_expense => 'GASTOS TOTALES';

  @override
  String get pdf_kpi_net_balance => 'BALANCE NETO';

  @override
  String get pdf_kpi_savings_rate => 'TASA DE AHORRO';

  @override
  String pdf_itemized_log(int count) {
    return 'REGISTRO DETALLADO DE TRANSACCIONES ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return 'Página $page de $total';
  }

  @override
  String get lang_picker_footer_note =>
      'Algunas traducciones son asistidas por máquina.';

  @override
  String get nav_home_short => 'Inicio';

  @override
  String get nav_stats_short => 'Estadísticas';

  @override
  String get nav_debts_short => 'Préstamos';

  @override
  String get nav_profile_short => 'Perfil';

  @override
  String get home_tab_balance_short => 'Balance';

  @override
  String get home_tab_income_short => 'Ingresos';

  @override
  String get home_tab_expense_short => 'Gastos';

  @override
  String get type_income_short => 'Ingreso';

  @override
  String get type_expense_short => 'Gasto';

  @override
  String get debt_tab_to_receive_short => 'Por cobrar';

  @override
  String get debt_tab_to_pay_short => 'Por pagar';

  @override
  String get debt_tab_lent_short => 'Prestado';

  @override
  String get debt_tab_borrowed_short => 'Debo';

  @override
  String get debt_status_all_short => 'Todos';

  @override
  String get debt_status_pending_short => 'Pendiente';

  @override
  String get debt_status_settled_short => 'Saldado';

  @override
  String get debt_urgency_flexible_short => 'Flexible';

  @override
  String get debt_urgency_normal_short => 'Normal';

  @override
  String get debt_urgency_strict_short => 'Estricto';

  @override
  String get common_save_short => 'Guardar';

  @override
  String get common_cancel_short => 'Cancelar';

  @override
  String get common_done_short => 'Listo';

  @override
  String get txn_save_expense_short => 'Guardar gasto';

  @override
  String get txn_save_income_short => 'Guardar ingreso';

  @override
  String get cat_save_button_short => 'Guardar categoría';

  @override
  String get debt_btn_save_lent_short => 'Guardar registro de préstamo';

  @override
  String get debt_btn_save_borrow_short => 'Guardar registro de deuda';

  @override
  String get debt_btn_record_settlement_short => 'Registrar cobro';

  @override
  String get guest_modal_google_save_short => 'Guardar con Google';

  @override
  String get guest_modal_btn_save_account_short => 'Guardar cuenta';

  @override
  String get filtered_toggle_today_short => 'Hoy';

  @override
  String get filtered_toggle_this_month_short => 'Este mes';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return '$total filas leídas: $ready listas, $duplicates duplicadas, $errors errores, $skipped omitidas';
  }

  @override
  String get csv_import_reconciliation_tap_hint =>
      'Toca para ver las filas omitidas y sus motivos';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return 'Filas omitidas ($count)';
  }

  @override
  String get csv_import_skipped_blank => 'Fila vacía';

  @override
  String get csv_import_skipped_summary => 'Fila de resumen o total';

  @override
  String get csv_import_skipped_header => 'Encabezado repetido';

  @override
  String get csv_import_skipped_preamble => 'Línea de cabecera del extracto';

  @override
  String get csv_import_skipped_transfer =>
      'Transferencia (excluida por defecto)';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filas no tenían categoría y se importarán como Other',
      one: '1 fila no tenía categoría y se importará como Other',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button => 'Guardar filas rechazadas';

  @override
  String get csv_import_save_rejected_button_short => 'Guardar rechazadas';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return 'Se guardaron $count filas rechazadas en Descargas como $fileName';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return 'Tratar estas $count filas como gasto';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return '$count como gasto';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return 'Tratar estas $count filas como ingreso';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return '$count como ingreso';
  }

  @override
  String get csv_import_no_transactions_found =>
      'No se encontraron transacciones en este archivo.';

  @override
  String get csv_import_unclosed_quote_banner =>
      'Posible comilla sin cerrar detectada. Revisa la lista de errores antes de importar.';

  @override
  String get csv_import_intro_title => 'Importar transacciones';

  @override
  String get csv_import_intro_body =>
      'Funciona con cualquier CSV bancario o exportación de Buddy. En Excel, usa Guardar como > CSV primero.';

  @override
  String get csv_import_choose_file_btn => 'Elegir archivo';

  @override
  String get csv_import_download_sample_btn => 'Descargar archivo de ejemplo';

  @override
  String csv_import_sample_saved(String fileName) {
    return 'Archivo de ejemplo guardado como $fileName';
  }

  @override
  String get csv_import_reading_file => 'Leyendo tu archivo…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transacciones encontradas',
      one: '1 transacción encontrada',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => 'Listas';

  @override
  String get csv_import_status_attention => 'Requiere revisión';

  @override
  String get csv_import_status_attention_short => 'Revisar';

  @override
  String get csv_import_status_skipped => 'Omitidas';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return 'Detectado: $delimiter, $dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => 'Separado por comas';

  @override
  String get csv_import_delimiter_word_semicolon => 'Separado por punto y coma';

  @override
  String get csv_import_delimiter_word_tab => 'Separado por tabulaciones';

  @override
  String get csv_import_delimiter_word_pipe => 'Separado por barra vertical';

  @override
  String get csv_import_date_word_dmy => 'día/mes/año';

  @override
  String get csv_import_date_word_mdy => 'mes/día/año';

  @override
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  ) {
    return '$sample se lee como $currentDate. ¿Cambiar a $alternateDate?';
  }

  @override
  String get csv_import_switch_btn => 'Cambiar';

  @override
  String get csv_import_keep_btn => 'Mantener';

  @override
  String get csv_import_encoding_tie_question =>
      'Elige la codificación que se lea correctamente:';

  @override
  String get csv_import_match_title => 'Emparejar columnas';

  @override
  String get csv_import_match_subtitle =>
      'Indica a Buddy qué contiene cada columna de tu archivo.';

  @override
  String get csv_import_match_continue => 'Continuar al resumen';

  @override
  String csv_import_sample_values_label(String examples) {
    return 'Ejemplos: $examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return 'Esto es $role';
  }

  @override
  String get csv_import_preview_top_title => 'Vista previa de transacciones';

  @override
  String get csv_import_see_all => 'Ver todo';

  @override
  String get csv_import_filter_all => 'Todas';

  @override
  String get csv_import_zero_disabled_reason =>
      'No hay transacciones listas para importar';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se crearán $count categorías nuevas',
      one: 'Se creará 1 categoría nueva',
      zero: 'Todas las categorías coinciden',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other => 'Poner sin coincidencia en Otros';

  @override
  String get csv_import_put_all_other_short => 'Todo a Otros';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ya en Buddy (omitidas)',
      one: '1 ya en Buddy (omitida)',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => 'Ver transacciones';

  @override
  String get csv_import_overflow_not_right => '¿No se lee bien?';

  @override
  String get csv_import_advanced_title => 'Opciones avanzadas';

  @override
  String get csv_import_fix_everything => 'Corregir todo lo posible';

  @override
  String get csv_import_fix_everything_short => 'Corregir todo';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: 'Se corrigieron $fixed problemas',
      one: 'Se corrigió 1 problema',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filas sin tipo conocido',
      one: '1 fila sin tipo conocido',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc =>
      'Elige si estas filas son gastos, ingresos u omitirlas.';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingresos con importe negativo',
      one: '1 ingreso con importe negativo',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc =>
      'Un ingreso negativo suele ser un gasto o devolución.';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filas sin fecha válida',
      one: '1 fila sin fecha válida',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc =>
      'Elige una fecha para todas, copia la anterior u omítelas.';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filas con importe inválido o cero',
      one: '1 fila con importe inválido o cero',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc =>
      'No hay corrección automática segura. Toca para editar u omitir.';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filas con columnas adicionales',
      one: '1 fila con columnas adicionales',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc =>
      'Las comas en notas suelen crear columnas extra.';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filas con comillas sin cerrar',
      one: '1 fila con comilla sin cerrar',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc =>
      'Una comilla abierta puede unir varias líneas en una sola fila.';

  @override
  String get csv_import_action_expense => 'Gasto';

  @override
  String get csv_import_action_income => 'Ingreso';

  @override
  String get csv_import_action_skip_these => 'Omitir estas';

  @override
  String get csv_import_action_treat_expense => 'Tratar como gasto';

  @override
  String get csv_import_action_pick_date => 'Elegir fecha para todas';

  @override
  String get csv_import_action_prev_date => 'Usar la fecha anterior';

  @override
  String get csv_import_action_merge_note => 'Unir texto extra en nota';

  @override
  String get csv_import_action_skip_damaged => 'Omitir parte dañada';

  @override
  String get csv_import_action_cancel_file => 'Cancelar y corregir archivo';

  @override
  String get csv_import_action_keep_skipped => 'Mantener omitidas';

  @override
  String get csv_import_action_as_expense => 'Importar como gasto';

  @override
  String get csv_import_action_as_income => 'Importar como ingreso';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pequeños ajustes',
      one: '1 pequeño ajuste',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count líneas no financieras ignoradas',
      one: '1 línea no financiera ignorada',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => 'Editar fila';

  @override
  String get csv_import_edit_save_include => 'Guardar e incluir';

  @override
  String get csv_import_edit_amount_error => 'Introduce un importe mayor que 0';

  @override
  String get csv_import_sample_rows_hint => 'Toca cualquier fila para editar';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Última importación: $count transacciones el $date',
      one: 'Última importación: 1 transacción el $date',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cambios pendientes de sincronizar',
      one: '1 cambio pendiente de sincronizar',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count pend.';
  }

  @override
  String get auth_pending_sync_title => 'Cambios sin sincronizar';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count cambios aún no se han sincronizado. Cerrar sesión puede perderlos.',
      one: '1 cambio aún no se ha sincronizado. Cerrar sesión puede perderlo.',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => 'Esperar';

  @override
  String get auth_pending_sync_sign_out_anyway => 'Cerrar sesión igual';

  @override
  String get auth_pending_sync_delete_anyway => 'Continuar igual';

  @override
  String get draft_restored_hint => 'Borrador restaurado';

  @override
  String get draft_discard_btn => 'Descartar';

  @override
  String import_interrupted_title(int saved, int total) {
    return 'Importación interrumpida: $saved de $total guardadas';
  }

  @override
  String get import_interrupted_continue => 'Continuar';

  @override
  String get import_interrupted_undo => 'Deshacer';

  @override
  String get import_interrupted_keep => 'Conservar lo guardado';

  @override
  String get import_limit_disabled_msg =>
      'La importación CSV no está disponible temporalmente. Inténtalo más tarde.';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return 'Espera ${seconds}s antes de iniciar otra importación.';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return 'Se alcanzó el límite diario ($used/$limit filas). ¿Guardar estas filas como importación pendiente para mañana?';
  }

  @override
  String get import_limit_over_cap_title => 'Dividir importación grande';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return 'Solo se pueden importar $allowed de $total filas ahora ($used/$dailyCap usadas hoy). ¿Importar $allowed ahora y guardar $remaining como pendiente?';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return 'Importar $count ahora';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return 'Guardar pendiente ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return 'Cupo de importación hoy: $remaining de $limit restantes';
  }

  @override
  String settings_pending_import_title(int count) {
    return 'Importación CSV pendiente ($count)';
  }

  @override
  String get settings_pending_import_subtitle =>
      'Toca para reanudar o descartar las filas restantes';

  @override
  String get settings_pending_import_resume => 'Reanudar importación';

  @override
  String get settings_pending_import_discard => 'Descartar';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return 'Espera ${seconds}s antes de exportar de nuevo.';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return 'Se eliminaron $deleted elementos ($remaining no se pudieron eliminar — toca Deshacer otra vez para reintentar).';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return 'Se alcanzó el límite de escritura en la nube. $saved guardadas; el resto sigue guardado localmente.';
  }

  @override
  String get windowed_loading_older_transactions =>
      'Cargando transacciones anteriores...';

  @override
  String get windowed_load_older_error =>
      'No se pudieron cargar las transacciones anteriores.';

  @override
  String get windowed_retry_btn => 'Reintentar';

  @override
  String get windowed_search_older_btn => 'Buscar transacciones anteriores';

  @override
  String get windowed_search_older_desc =>
      'Carga transacciones anteriores a tu período reciente.';

  @override
  String get windowed_full_export_warn_title => '¿Exportar historial completo?';

  @override
  String get windowed_full_export_warn_body =>
      'Las transacciones anteriores fuera de tu período reciente se cargarán una vez y se guardarán en caché en este dispositivo.';

  @override
  String get windowed_full_export_confirm_btn => 'Exportar todo';
}
