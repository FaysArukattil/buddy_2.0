// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => 'Salva';

  @override
  String get common_cancel => 'Annulla';

  @override
  String get common_delete => 'Elimina';

  @override
  String get common_edit => 'Modifica';

  @override
  String get common_done => 'Fatto';

  @override
  String get common_ok => 'OK';

  @override
  String get common_close => 'Chiudi';

  @override
  String get common_add => 'Aggiungi';

  @override
  String get common_back => 'Indietro';

  @override
  String get common_loading => 'Caricamento…';

  @override
  String get common_error => 'Si è verificato un errore. Riprova.';

  @override
  String get common_retry => 'Riprova';

  @override
  String get common_confirm => 'Conferma';

  @override
  String get lang_picker_title => 'Scegli la lingua';

  @override
  String get lang_picker_subtitle =>
      'Puoi modificarla in qualsiasi momento nelle Impostazioni.';

  @override
  String get lang_picker_continue => 'Continua';

  @override
  String get settings_language => 'Lingua';

  @override
  String get settings_language_subtitle =>
      'Seleziona la lingua di visualizzazione dell\'app';

  @override
  String get settings_title => 'Impostazioni';

  @override
  String get settings_subtitle =>
      'Personalizza Buddy in base alle tue esigenze';

  @override
  String get settings_chip_autodetect => 'Rilevamento automatico';

  @override
  String get settings_chip_on => 'Attivo';

  @override
  String get settings_chip_off => 'Disattivo';

  @override
  String get settings_chip_theme => 'Tema';

  @override
  String get settings_section_appearance => 'Aspetto';

  @override
  String get settings_section_currency_region => 'Valuta e regione';

  @override
  String get settings_country_currency_title => 'Paese e valuta';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol  (solo visualizzazione — gli importi non vengono convertiti)';
  }

  @override
  String get settings_non_india_tip_active =>
      'Per il tracciamento automatico, attiva le notifiche delle transazioni nella tua app bancaria. Buddy le rileverà automaticamente.';

  @override
  String get settings_non_india_tip_pending =>
      'Il rilevamento automatico è in fase di implementazione graduale per il tuo paese. Aggiungi le transazioni manualmente per ora — si attiverà non appena disponibile.';

  @override
  String get settings_section_home_balance => 'Saldo in Home';

  @override
  String get settings_home_balance_debts_title => 'Includi prestiti e debiti';

  @override
  String get settings_home_balance_debts_sub_on =>
      'I debiti vengono calcolati nel tuo saldo';

  @override
  String get settings_home_balance_debts_sub_off =>
      'I debiti sono tracciati separatamente';

  @override
  String get settings_section_smart_tracking => 'Tracciamento intelligente';

  @override
  String get settings_smart_tracking_title => 'Traccia notifiche bancarie';

  @override
  String get settings_smart_tracking_subtitle =>
      'Registra automaticamente le transazioni in entrata';

  @override
  String get settings_battery_optimization_title =>
      'Disattiva ottimizzazione batteria';

  @override
  String get settings_battery_optimization_subtitle =>
      'Mantiene il rilevamento affidabile in background';

  @override
  String get settings_autostart_title => 'Consenti avvio automatico';

  @override
  String get settings_autostart_subtitle =>
      'Richiesto su dispositivi Vivo, Xiaomi, Oppo e Samsung';

  @override
  String get settings_snack_auto_detect_enabled =>
      'Rilevamento automatico attivato!';

  @override
  String get settings_snack_auto_detect_disabled =>
      'Rilevamento automatico disattivato';

  @override
  String settings_snack_error_toggle(String error) {
    return 'Errore: $error';
  }

  @override
  String get settings_section_data => 'Dati';

  @override
  String get settings_clear_today_title => 'Cancella dati di oggi';

  @override
  String get settings_clear_today_subtitle =>
      'Elimina solo le registrazioni di oggi';

  @override
  String get settings_clear_today_dialog_title => 'Cancellare i dati di oggi?';

  @override
  String get settings_clear_today_dialog_msg =>
      'Questo eliminerà tutte le transazioni di oggi. L\'azione non può essere annullata.';

  @override
  String settings_snack_deleted_today(int count) {
    return 'Eliminate $count transazione/i di oggi';
  }

  @override
  String get settings_clear_month_title => 'Cancella questo mese';

  @override
  String get settings_clear_month_subtitle =>
      'Elimina le registrazioni di questo mese';

  @override
  String get settings_clear_month_dialog_title =>
      'Cancellare i dati di questo mese?';

  @override
  String get settings_clear_month_dialog_msg =>
      'Questo eliminerà tutte le transazioni di questo mese. L\'azione non può essere annullata.';

  @override
  String settings_snack_deleted_month(int count) {
    return 'Eliminate $count transazione/i di questo mese';
  }

  @override
  String get settings_clear_all_title => 'Cancella tutti i dati';

  @override
  String get settings_clear_all_subtitle =>
      'Elimina definitivamente ogni transazione';

  @override
  String get settings_clear_all_dialog_title => 'Cancellare tutti i dati?';

  @override
  String get settings_clear_all_dialog_msg =>
      'Questo eliminerà TUTTE le transazioni in modo permanente. L\'azione non può essere annullata.';

  @override
  String get settings_snack_all_data_cleared =>
      'Tutti i dati sono stati cancellati';

  @override
  String settings_undo_import_failed(String error) {
    return 'Annullamento non riuscito: $error';
  }

  @override
  String get settings_section_help_support => 'Aiuto e supporto';

  @override
  String get settings_rate_play_title => 'Valuta su Google Play';

  @override
  String get settings_rate_play_subtitle =>
      'Lascia una recensione e una valutazione sul Play Store';

  @override
  String get settings_report_bug_title => 'Segnala un bug';

  @override
  String get settings_report_bug_subtitle =>
      'Invia diagnostica direttamente allo sviluppatore via email';

  @override
  String get settings_request_feature_title => 'Richiedi una funzionalità';

  @override
  String get settings_request_feature_subtitle =>
      'Condividi le tue idee per migliorare Buddy';

  @override
  String get settings_buy_chai_title => 'Offri un caffè allo sviluppatore ☕';

  @override
  String get settings_buy_chai_subtitle => 'Supporta lo sviluppo di Buddy';

  @override
  String get settings_privacy_policy_title => 'Informativa sulla privacy';

  @override
  String get settings_privacy_policy_subtitle =>
      'Come Buddy protegge i tuoi dati e le notifiche';

  @override
  String get settings_terms_title => 'Termini di servizio';

  @override
  String get settings_terms_subtitle =>
      'Termini e condizioni dell\'applicazione';

  @override
  String get settings_section_account => 'Account';

  @override
  String get settings_save_account_title => 'Accedi / Salva account';

  @override
  String get settings_save_account_subtitle =>
      'Conserva tutti i tuoi dati ospite in modo permanente';

  @override
  String get settings_sign_out_title => 'Disconnetti';

  @override
  String get settings_sign_out_subtitle =>
      'Disconnettiti dal tuo account in sicurezza';

  @override
  String get settings_delete_account_title => 'Elimina account';

  @override
  String get settings_delete_account_subtitle =>
      'Rimuove definitivamente account e dati cloud';

  @override
  String get settings_action_msg_wait => 'Attendere prego...';

  @override
  String get settings_action_msg_wait_moment => 'Attendi un momento...';

  @override
  String get settings_logout_dialog_title => 'Disconnettersi?';

  @override
  String get settings_logout_dialog_msg =>
      'Dovrai accedere nuovamente per visualizzare i tuoi dati.';

  @override
  String get settings_btn_logout => 'Disconnetti';

  @override
  String get settings_action_msg_logging_out => 'Disconnessione in corso...';

  @override
  String get settings_delete_account_dialog_title => 'Eliminare l\'account?';

  @override
  String get settings_delete_account_dialog_msg =>
      'Questo eliminerà definitivamente il tuo account e TUTTI i tuoi dati (transazioni, categorie, debiti, impostazioni). Questa azione NON può essere annullata.';

  @override
  String get settings_action_msg_deleting =>
      'Eliminazione dell\'account in corso...';

  @override
  String get settings_snack_account_deleted => 'Account eliminato con successo';

  @override
  String get settings_reauth_dialog_title => 'Verifica richiesta';

  @override
  String get settings_reauth_dialog_msg =>
      'Google richiede la verifica dell\'identità per eliminare il tuo account. Vuoi verificare con Google adesso?';

  @override
  String get settings_btn_verify_delete => 'Verifica ed elimina';

  @override
  String get settings_snack_deletion_cancelled =>
      'Eliminazione dell\'account annullata.';

  @override
  String get settings_action_msg_verifying_identity =>
      'Verifica dell\'identità in corso...';

  @override
  String get settings_snack_google_cancelled =>
      'Verifica Google annullata. L\'account non è stato eliminato.';

  @override
  String get settings_action_msg_verifying_password =>
      'Verifica della password in corso...';

  @override
  String get settings_snack_incorrect_password =>
      'Password non corretta. Account non eliminato.';

  @override
  String get settings_btn_cancel => 'Annulla';

  @override
  String get settings_btn_delete => 'Elimina';

  @override
  String get settings_btn_confirm => 'Conferma';

  @override
  String get settings_type_delete_title => 'Conferma finale';

  @override
  String get settings_type_delete_prefix => 'Digita ';

  @override
  String get settings_type_delete_keyword => 'ELIMINA';

  @override
  String get settings_type_delete_suffix =>
      ' per rimuovere definitivamente il tuo account e tutti i dati.';

  @override
  String get settings_type_delete_hint => 'ELIMINA';

  @override
  String get settings_btn_delete_forever => 'Elimina per sempre';

  @override
  String get settings_password_dialog_title => 'Reinserisci la password';

  @override
  String get settings_password_dialog_msg =>
      'Per sicurezza, reinserisci la tua password per confermare l\'eliminazione dell\'account.';

  @override
  String get settings_password_dialog_hint => 'Password';

  @override
  String settings_footer_version(String version) {
    return 'Buddy $version';
  }

  @override
  String get settings_footer_tagline =>
      'Progettato per gestire le tue finanze personali senza sforzo';

  @override
  String get settings_export_csv => 'Esporta CSV';

  @override
  String get settings_export_csv_subtitle =>
      'Esporta le transazioni in un file CSV RFC-4180';

  @override
  String get csv_export_title => 'Esporta CSV';

  @override
  String get csv_export_range_all => 'Tutto il periodo';

  @override
  String get csv_export_range_this_month => 'Questo mese';

  @override
  String get csv_export_range_custom => 'Intervallo di date personalizzato';

  @override
  String get csv_export_select_range => 'Seleziona intervallo di date';

  @override
  String get csv_export_empty => 'Nessuna transazione trovata da esportare';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transazioni esportate',
      one: '1 transazione esportata',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject => 'Esportazione transazioni Buddy';

  @override
  String csv_export_share_text(int count) {
    return 'Esportate $count transazioni da Buddy';
  }

  @override
  String get csv_export_saved_title => 'Salvato in Download';

  @override
  String csv_export_saved_message(String fileName) {
    return 'Salvato in Download come $fileName';
  }

  @override
  String get common_share => 'Condividi';

  @override
  String get settings_import_csv => 'Importa file CSV';

  @override
  String get settings_import_csv_subtitle =>
      'Importa transazioni da un file CSV';

  @override
  String get csv_import_title => 'Importa CSV';

  @override
  String get csv_import_empty_file => 'Il file selezionato è vuoto.';

  @override
  String get csv_excel_file_unsupported =>
      'Questo è un file Excel. Aprilo e usa Salva con nome > CSV, quindi importa il file CSV.';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return 'Il file contiene $count righe, superando il limite di sicurezza di $max righe.';
  }

  @override
  String get csv_import_format => 'Formato';

  @override
  String get csv_import_encoding => 'Codifica';

  @override
  String get csv_import_delimiter => 'Delimitatore';

  @override
  String get csv_import_date_format => 'Formato data';

  @override
  String get csv_import_format_autodetect => 'Rilevamento automatico';

  @override
  String get csv_import_format_buddy => 'Esportazione Buddy';

  @override
  String get csv_import_format_other => 'Altro file CSV';

  @override
  String get csv_import_format_generic => 'Altro file CSV';

  @override
  String get csv_import_delimiter_comma => 'Virgola (,)';

  @override
  String get csv_import_delimiter_semicolon => 'Punto e virgola (;)';

  @override
  String get csv_import_delimiter_tab => 'Tabulazione';

  @override
  String get csv_import_delimiter_pipe => 'Barra verticale (|)';

  @override
  String get csv_import_date_auto => 'Auto';

  @override
  String get csv_import_date_day_first => 'GG/MM/AAAA';

  @override
  String get csv_import_date_month_first => 'MM/GG/AAAA';

  @override
  String get csv_import_encoding_utf8 => 'UTF-8';

  @override
  String get csv_import_encoding_windows1256 => 'Windows-1256 (Arabo)';

  @override
  String get csv_import_encoding_windows1252 => 'Windows-1252 (Occidentale)';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pronte',
      one: '1 pronta',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count duplicati',
      one: '1 duplicato',
    );
    return '$_temp0';
  }

  @override
  String csv_import_errors_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count errori',
      one: '1 errore',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trasferimenti ignorati',
      one: '1 trasferimento ignorato',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return 'Duplicati ignorati ($count)';
  }

  @override
  String get csv_import_duplicates_toggle => 'Importa comunque i duplicati';

  @override
  String csv_import_transfers_title(int count) {
    return 'Trasferimenti ignorati ($count)';
  }

  @override
  String get csv_import_transfers_toggle => 'Importa comunque i trasferimenti';

  @override
  String csv_import_errors_title(int count) {
    return 'Righe con errori ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return 'Anteprima (prime $shown di $total righe)';
  }

  @override
  String get csv_import_category_mapping_title => 'Mappatura categorie';

  @override
  String get csv_import_category_mapping_button => 'Mappa categorie';

  @override
  String get csv_import_category_mapping_subtitle =>
      'Mappa le categorie di origine con le categorie di Buddy';

  @override
  String get csv_import_column_mapping_title => 'Mappatura colonne';

  @override
  String get csv_import_change_columns_button => 'Modifica colonne';

  @override
  String get csv_import_column_col_date => 'Data';

  @override
  String get csv_import_column_col_time => 'Ora';

  @override
  String get csv_import_column_col_amount => 'Importo';

  @override
  String get csv_import_column_col_income => 'Importo entrata';

  @override
  String get csv_import_column_col_expense => 'Importo uscita';

  @override
  String get csv_import_column_col_type => 'Tipo';

  @override
  String get csv_import_column_col_category => 'Categoria';

  @override
  String get csv_import_column_col_note => 'Nota';

  @override
  String get csv_import_column_col_wallet => 'Portafoglio / Conto (ignorato)';

  @override
  String get csv_import_column_col_currency => 'Valuta (ignorata)';

  @override
  String get csv_import_column_col_ignore => 'Ignora';

  @override
  String get csv_import_column_apply => 'Applica mappatura colonne';

  @override
  String get csv_import_column_required_error =>
      'Seleziona le colonne Data e Importo (oppure Entrata/Uscita separate)';

  @override
  String csv_import_writes_count(int count) {
    return 'Scritture da eseguire: $count';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transazioni',
      one: '1 transazione',
    );
    return 'Importa $_temp0';
  }

  @override
  String get csv_import_preview_mode_notice =>
      'Modalità anteprima importazione (Fase B2). Nessun dato scritto.';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return 'Questo file contiene $count portafogli/conti. Tutte le transazioni verranno importate nel tuo unico account Buddy.';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return 'Questo file contiene $count valute. Tutte le transazioni verranno importate nella tua valuta attuale.';
  }

  @override
  String csv_import_row_number(int number) {
    return 'Riga $number';
  }

  @override
  String get csv_import_cat_mapping_expense_section => 'Categorie di spesa';

  @override
  String get csv_import_cat_mapping_income_section => 'Categorie di entrata';

  @override
  String csv_import_cat_create_new(String name) {
    return 'Crea nuova \"$name\"';
  }

  @override
  String get csv_import_cat_status_exact => 'Esatta';

  @override
  String get csv_import_cat_status_alias => 'Corrispondente';

  @override
  String get csv_import_cat_status_unmatched => 'Non associata';

  @override
  String get settings_undo_import => 'Annulla importazione';

  @override
  String get settings_undo_import_subtitle =>
      'Annulla le importazioni CSV recenti e rimuovi le transazioni importate';

  @override
  String get csv_import_progress_title => 'Importazione transazioni';

  @override
  String csv_import_progress_status(int completed, int total) {
    return 'Importazione di $completed su $total transazioni...';
  }

  @override
  String get csv_import_progress_offline =>
      'Salvato sul dispositivo, verrà sincronizzato quando online';

  @override
  String get csv_import_cancel_button => 'Annulla';

  @override
  String get csv_import_cancel_confirm_title => 'Annullare l\'importazione?';

  @override
  String get csv_import_cancel_confirm_message =>
      'Sei sicuro di voler interrompere l\'importazione? Le transazioni già salvate rimarranno nel tuo account e potranno essere annullate in seguito.';

  @override
  String get csv_import_cancel_confirm_yes => 'Annulla importazione';

  @override
  String get csv_import_cancel_confirm_no => 'Continua a importare';

  @override
  String get csv_import_success_title => 'Importazione completata';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transazioni',
      one: '1 transazione',
    );
    return 'Importata con successo $_temp0';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transazioni salvate',
      one: '1 transazione salvata',
    );
    return '$_temp0 localmente. Verrà sincronizzata quando online.';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sono state salvate $count transazioni',
      one: 'È stata salvata 1 transazione',
    );
    return 'Importazione annullata. $_temp0.';
  }

  @override
  String get csv_import_undo_action => 'Annulla';

  @override
  String get csv_import_undo_title => 'Annulla importazione';

  @override
  String get csv_import_undo_confirm_title =>
      'Eliminare le transazioni importate?';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return 'Sei sicuro di voler eliminare $count transazioni importate il $date? Anche le modifiche apportate verranno eliminate definitivamente.';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return 'Elimina anche le categorie inutilizzate create durante questa importazione ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transazioni importate',
      one: '1 transazione importata',
    );
    return 'Eliminata con successo $_temp0';
  }

  @override
  String get csv_import_undo_already_undone =>
      'Questo lotto di importazione è già stato annullato';

  @override
  String get csv_import_no_batches_to_undo =>
      'Nessuna importazione recente disponibile da annullare';

  @override
  String get csv_import_select_batch_to_undo =>
      'Seleziona un\'importazione da annullare';

  @override
  String get csv_import_quota_warning =>
      'Le importazioni di grandi dimensioni possono consumare una quota giornaliera significativa di Firebase';

  @override
  String get common_skip => 'Salta';

  @override
  String get common_continue => 'Continua';

  @override
  String get common_now => 'adesso';

  @override
  String get common_just_now => 'Proprio adesso';

  @override
  String get common_not_now => 'Non ora';

  @override
  String get auth_already_have_account => 'Hai già un account?   ';

  @override
  String get auth_sign_in => 'Accedi';

  @override
  String get onboarding_step0_headline => 'Scegli la tua lingua';

  @override
  String get onboarding_step0_body =>
      'Puoi modificarla in qualsiasi momento nelle Impostazioni.';

  @override
  String get onboarding_step1_headline =>
      'Dove ti trovi?\nScegli la tua valuta.';

  @override
  String get onboarding_step1_body =>
      'Il tracciamento automatico e i simboli monetari verranno configurati appositamente per il tuo paese.';

  @override
  String get onboarding_step2_headline =>
      'Le tue spese\nsi registrano da sole.';

  @override
  String get onboarding_step2_body =>
      'Paga con qualsiasi banca o conto come sempre. Buddy rileva l\'avviso di pagamento e lo registra per te.';

  @override
  String get onboarding_step3_headline =>
      'Non leggiamo mai\ni tuoi codici OTP.';

  @override
  String get onboarding_step3_body =>
      'Gli avvisi vengono filtrati sul tuo telefono. I codici bancari OTP e i messaggi personali vengono ignorati.';

  @override
  String onboarding_step4_headline(String symbol) {
    return 'Tutti gli strumenti pro.\n${symbol}0 per sempre.';
  }

  @override
  String get onboarding_step4_body =>
      'Mappe termiche, analisi delle categorie e monitoraggio dei debiti tra amici sono sbloccati fin dal primo giorno.';

  @override
  String get onboarding_step4_cta => 'Inizia a monitorare gratis';

  @override
  String get onboarding_footer_free_forever =>
      'Gratis per sempre. Senza pubblicità. Privato per progettazione.';

  @override
  String get onboarding_permission_title =>
      'Consenti l\'accesso alle notifiche';

  @override
  String get onboarding_permission_body =>
      'Buddy legge gli avvisi di pagamento bancari sul tuo telefono per registrare le spese per te. I codici OTP e le chat personali vengono ignorati, e puoi disattivare la funzione quando vuoi nelle Impostazioni.';

  @override
  String get onboarding_permission_allow => 'Consenti e continua';

  @override
  String get onboarding_stage_bank_alert => 'Avviso bancario';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return 'Pagato $amount a $merchant tramite $channel';
  }

  @override
  String get onboarding_categorized_and_logged => 'Categorizzato e registrato';

  @override
  String get onboarding_reading_alert => 'Lettura dell\'avviso in corso…';

  @override
  String get onboarding_filter_active_title => 'Filtro sul dispositivo attivo';

  @override
  String get onboarding_filter_active_subtitle =>
      'Vengono utilizzati solo gli avvisi di pagamento. Nient\'altro.';

  @override
  String get onboarding_sample_otp_title =>
      'Il tuo codice OTP di accesso è 482910';

  @override
  String get onboarding_sample_otp_sub => 'SMS con OTP e password';

  @override
  String get onboarding_badge_ignored => 'IGNORATO';

  @override
  String get onboarding_sample_chat_title => 'Ehi, ci vediamo per pranzo?';

  @override
  String get onboarding_sample_chat_sub => 'Chat personale';

  @override
  String get onboarding_sample_bank_sub =>
      'Avviso di transazione bancaria verificata';

  @override
  String get onboarding_badge_logged => 'REGISTRATO';

  @override
  String get onboarding_tab_heatmaps => 'Mappe termiche';

  @override
  String get onboarding_tab_borrow_lend => 'Prestiti';

  @override
  String get onboarding_tab_categories => 'Categorie';

  @override
  String onboarding_heatmap_title(String month) {
    return 'Mappa termica delle spese di $month';
  }

  @override
  String get onboarding_heatmap_daily_avg => 'Media giornaliera';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return 'Picco ($monthShort 5)';
  }

  @override
  String get onboarding_debt_tracker_title => 'Registro prestiti e debiti';

  @override
  String get onboarding_sample_debt_sub => 'Prestato • Divisione conto cena';

  @override
  String get onboarding_sample_debt_due => 'Scade tra 3 giorni';

  @override
  String get onboarding_sample_debt_settle => 'Salda in 1 tocco';

  @override
  String get onboarding_top_categories_title => 'Principali categorie di spesa';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return '$symbol$amount in totale';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return '$pct% del totale • $count transazioni';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return '${symbol}0 / per sempre';
  }

  @override
  String get onboarding_no_subscriptions =>
      'Nessun abbonamento. Nessuna pubblicità.';

  @override
  String get onboarding_pro_unlocked =>
      'Tutte le funzionalità pro sbloccate dal primo giorno.';

  @override
  String get onboarding_country_title =>
      'Dove ti trovi?\nScegli la tua valuta.';

  @override
  String get onboarding_country_search_hint =>
      'Cerca tra oltre 195 paesi o valute...';

  @override
  String get onboarding_country_no_match =>
      'Nessun paese corrispondente trovato';

  @override
  String get onboarding_country_no_match_hint =>
      'Tocca \"Altro\" nei filtri sopra o verifica l\'ortografia';

  @override
  String onboarding_country_private_badge(String symbol) {
    return '100% privato • Nessun accesso bancario • ${symbol}0 per sempre';
  }

  @override
  String get onboarding_pride_title_in =>
      'Ottimizzato con orgoglio per l\'India 🇮🇳';

  @override
  String get onboarding_pride_title_ae => 'Ottimizzato per gli EAU 🇦🇪';

  @override
  String get onboarding_pride_title_us => 'Creato per gli Stati Uniti 🇺🇸';

  @override
  String get onboarding_pride_title_gb => 'Ottimizzato per il Regno Unito 🇬🇧';

  @override
  String get onboarding_pride_title_sa =>
      'Creato con orgoglio per l\'Arabia Saudita 🇸🇦';

  @override
  String get onboarding_pride_title_ca => 'Ottimizzato per il Canada 🇨🇦';

  @override
  String get onboarding_pride_title_au => 'Ottimizzato per l\'Australia 🇦🇺';

  @override
  String get onboarding_pride_title_sg => 'Ottimizzato per Singapore 🇸🇬';

  @override
  String get onboarding_pride_title_pk => 'Ottimizzato per il Pakistan 🇵🇰';

  @override
  String get onboarding_pride_title_bd => 'Ottimizzato per il Bangladesh 🇧🇩';

  @override
  String get onboarding_pride_title_ng => 'Ottimizzato per la Nigeria 🇳🇬';

  @override
  String get onboarding_pride_title_ke => 'Ottimizzato per il Kenya 🇰🇪';

  @override
  String get onboarding_pride_title_de => 'Ottimizzato per la Germania 🇩🇪';

  @override
  String get onboarding_pride_title_fr => 'Ottimizzato per la Francia 🇫🇷';

  @override
  String get onboarding_pride_title_jp => 'Ottimizzato per il Giappone 🇯🇵';

  @override
  String get onboarding_pride_title_br => 'Ottimizzato per il Brasile 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return 'Ottimizzato per $name $flag';
  }

  @override
  String get onboarding_pride_sub_in =>
      'Rileva automaticamente UPI e oltre 40 banche indiane in ₹ (INR)';

  @override
  String get onboarding_pride_sub_ae =>
      'Rileva automaticamente ENBD, ADCB, FAB e carte in AED';

  @override
  String get onboarding_pride_sub_us =>
      'Rileva automaticamente Chase, BoA, Amex e Apple Pay in \$';

  @override
  String get onboarding_pride_sub_gb =>
      'Rileva automaticamente Monzo, Barclays, Revolut e carte in £';

  @override
  String get onboarding_pride_sub_sa =>
      'Rileva automaticamente Al Rajhi, SNB, Riyad e mada in SAR';

  @override
  String get onboarding_pride_sub_ca =>
      'Rileva automaticamente RBC, TD, Scotiabank e Interac in CA\$';

  @override
  String get onboarding_pride_sub_au =>
      'Rileva automaticamente CommBank, ANZ, NAB e carte in A\$';

  @override
  String get onboarding_pride_sub_sg =>
      'Rileva automaticamente DBS, OCBC, UOB e PayNow in S\$';

  @override
  String get onboarding_pride_sub_pk =>
      'Rileva automaticamente HBL, Meezan, Raast e JazzCash in Rs';

  @override
  String get onboarding_pride_sub_bd =>
      'Rileva automaticamente bKash, Nagad e banche locali in ৳';

  @override
  String get onboarding_pride_sub_ng =>
      'Rileva automaticamente GTBank, Access, Zenith e trasferimenti in ₦';

  @override
  String get onboarding_pride_sub_ke =>
      'Rileva automaticamente M-PESA e avvisi bancari keniani in KSh';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return 'Tracciamento privato al 100% sul tuo dispositivo in $symbol ($code)';
  }

  @override
  String get category_food_and_dining => 'Cibo e ristoranti';

  @override
  String get category_groceries => 'Spesa';

  @override
  String get category_transport => 'Trasporti';

  @override
  String get category_fuel => 'Carburante';

  @override
  String get category_gym_and_fitness => 'Palestra e fitness';

  @override
  String get category_medical => 'Salute e medicina';

  @override
  String get category_education => 'Istruzione';

  @override
  String get category_rent => 'Affitto';

  @override
  String get category_bills_and_utilities => 'Bollette e utenze';

  @override
  String get category_recharge => 'Ricariche';

  @override
  String get category_coffee => 'Caffè';

  @override
  String get category_travel => 'Viaggi';

  @override
  String get category_party => 'Feste ed eventi';

  @override
  String get category_gifts_and_charity => 'Regali e beneficenza';

  @override
  String get category_subscriptions => 'Abbonamenti';

  @override
  String get category_local_food => 'Cibo locale';

  @override
  String get category_wifi => 'Wi-Fi';

  @override
  String get category_lending => 'Prestiti concessi';

  @override
  String get category_salary => 'Stipendio';

  @override
  String get category_freelance => 'Freelance';

  @override
  String get category_business => 'Attività commerciale';

  @override
  String get category_investment => 'Investimenti';

  @override
  String get category_interest => 'Interessi';

  @override
  String get category_refund => 'Rimborso';

  @override
  String get category_gift => 'Regalo';

  @override
  String get category_cashback => 'Cashback';

  @override
  String get category_rental_income => 'Entrate da affitto';

  @override
  String get category_borrowing => 'Prestiti ricevuti';

  @override
  String get category_other => 'Altro';

  @override
  String get type_income => 'Entrata';

  @override
  String get type_expense => 'Uscita';

  @override
  String onboarding_step_indicator(int current, int total) {
    return 'Passo $current di $total';
  }

  @override
  String get auth_sign_in_button => 'Accedi';

  @override
  String get auth_create_account => 'Crea account';

  @override
  String get auth_no_internet =>
      'Nessuna connessione internet. Controlla la tua rete.';

  @override
  String get auth_login_success => 'Accesso effettuato con successo!';

  @override
  String get auth_google_success =>
      'Accesso con Google effettuato con successo!';

  @override
  String get auth_sign_in_cancelled => 'Accesso annullato';

  @override
  String get auth_guest_success => 'Prosegui come ospite';

  @override
  String get auth_enter_email_first =>
      'Inserisci prima il tuo indirizzo email nel campo sopra';

  @override
  String get auth_password_reset_sent =>
      'Link per reimpostare la password inviato! Controlla la posta in arrivo.';

  @override
  String get auth_welcome_back => 'Bentornato';

  @override
  String get auth_sign_in_subtitle => 'Accedi al tuo account Buddy';

  @override
  String get auth_label_email_address => 'INDIRIZZO EMAIL';

  @override
  String get auth_hint_email => 'Inserisci la tua email';

  @override
  String get auth_error_enter_email => 'Inserisci la tua email';

  @override
  String get auth_error_valid_email => 'Inserisci un indirizzo email valido';

  @override
  String get auth_label_password => 'PASSWORD';

  @override
  String get auth_hint_password => 'Inserisci la password';

  @override
  String get auth_error_enter_password => 'Inserisci la password';

  @override
  String get auth_error_password_min_length =>
      'La password deve contenere almeno 6 caratteri';

  @override
  String get auth_forgot_password => 'Password dimenticata?';

  @override
  String get auth_signing_in => 'Accesso in corso...';

  @override
  String get auth_or_continue_with => 'OPPURE CONTINUA CON';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => 'Ospite';

  @override
  String get auth_dont_have_account => 'Non hai un account?  ';

  @override
  String get auth_signup_success => 'Account creato con successo!';

  @override
  String get auth_signup_subtitle =>
      'Inizia a gestire il tuo denaro senza sforzo';

  @override
  String get auth_label_full_name => 'NOME COMPLETO';

  @override
  String get auth_hint_full_name => 'Inserisci il tuo nome completo';

  @override
  String get auth_error_enter_name => 'Inserisci il tuo nome';

  @override
  String get auth_error_name_min_length =>
      'Il nome deve contenere almeno 2 caratteri';

  @override
  String get auth_hint_email_example => 'nome@esempio.com';

  @override
  String get auth_hint_password_min => 'Almeno 6 caratteri';

  @override
  String get auth_error_enter_password_signup => 'Inserisci una password';

  @override
  String get auth_label_confirm_password => 'CONFERMA PASSWORD';

  @override
  String get auth_hint_confirm_password => 'Reinserisci la password';

  @override
  String get auth_error_confirm_password => 'Conferma la tua password';

  @override
  String get auth_error_passwords_do_not_match => 'Le password non coincidono';

  @override
  String get auth_creating_account => 'Creazione account...';

  @override
  String get common_or => 'O';

  @override
  String get auth_continue_with_google => 'Continua con Google';

  @override
  String get auth_already_have_account_prompt => 'Hai già un account?  ';

  @override
  String get auth_explore_as_guest => 'Esplora come ospite senza accedere';

  @override
  String get auth_password_weak => 'Debole (usa 8+ caratteri e numeri)';

  @override
  String get auth_password_good => 'Buona password';

  @override
  String get auth_password_strong => 'Password sicura';

  @override
  String get auth_password_min_chars => 'Minimo 6 caratteri';

  @override
  String get auth_trust_encryption =>
      'Crittografia AES a 256 bit  •  Funzionamento offline  •  Privato';

  @override
  String get auth_trust_consent =>
      'I tuoi dati finanziari non lasciano mai il tuo dispositivo senza consenso.';

  @override
  String get date_today => 'Oggi';

  @override
  String get date_yesterday => 'Ieri';

  @override
  String get home_greeting_morning => 'Buongiorno,';

  @override
  String get home_greeting_afternoon => 'Buon pomeriggio,';

  @override
  String get home_greeting_evening => 'Buonasera,';

  @override
  String get home_balance_label => 'Saldo';

  @override
  String get home_monthly_income_label => 'Entrate mensili';

  @override
  String get home_monthly_expenses_label => 'Uscite mensili';

  @override
  String get home_tab_balance => 'Saldo';

  @override
  String get home_tab_income => 'Entrate';

  @override
  String get home_tab_expense => 'Uscite';

  @override
  String get home_badge_net_available => 'Disponibilità netta';

  @override
  String get home_badge_deficit => 'Deficit questo mese';

  @override
  String get home_badge_received => 'Totale ricevuto questo mese';

  @override
  String get home_badge_spent => 'Totale speso questo mese';

  @override
  String get home_badge_debts_excluded => 'Debiti esclusi';

  @override
  String get home_header_recent_income => 'Entrate recenti';

  @override
  String get home_header_recent_expenses => 'Uscite recenti';

  @override
  String get home_header_recent_transactions => 'Transazioni recenti';

  @override
  String get home_header_history => 'Cronologia';

  @override
  String get home_empty_income_title => 'Nessuna transazione di entrata';

  @override
  String get home_empty_expenses_title => 'Nessuna transazione di uscita';

  @override
  String get home_empty_transactions_title => 'Nessuna transazione registrata';

  @override
  String get home_empty_income_sub => 'Tocca per aggiungere un\'entrata';

  @override
  String get home_empty_expenses_sub => 'Tocca per aggiungere un\'uscita';

  @override
  String get home_empty_transactions_sub =>
      'Tocca per aggiungere la tua prima transazione';

  @override
  String get home_cta_view_all_income =>
      'Mostra tutte le entrate nella Cronologia';

  @override
  String get home_cta_view_all_expenses =>
      'Mostra tutte le uscite nella Cronologia';

  @override
  String get home_cta_view_all_transactions =>
      'Mostra tutte le transazioni nella Cronologia';

  @override
  String get home_prompt_active_snackbar =>
      'Il tracciamento automatico è attivo! Gli SMS bancari e le notifiche verranno registrati automaticamente.';

  @override
  String get home_prompt_title => 'Attivare il tracciamento automatico?';

  @override
  String get home_prompt_desc =>
      'Buddy può registrare automaticamente le tue spese leggendo in modo sicuro le notifiche bancarie, così non dovrai più annotarle manualmente.';

  @override
  String get home_prompt_f1_title => 'Istantaneo e senza sforzo';

  @override
  String get home_prompt_f1_desc =>
      'Registra automaticamente le spese da notifiche bancarie e SMS';

  @override
  String get home_prompt_f2_title => '100% privato e sul dispositivo';

  @override
  String get home_prompt_f2_desc =>
      'Le notifiche vengono elaborate localmente. Nessun dato SMS lascia mai il tuo dispositivo';

  @override
  String get home_prompt_f3_title => 'Pieno controllo in ogni momento';

  @override
  String get home_prompt_f3_desc =>
      'Metti in pausa o disattiva la funzione quando vuoi nelle Impostazioni';

  @override
  String get home_prompt_enable_snackbar =>
      'Abilita \"Buddy\" nelle impostazioni di accesso alle notifiche per avviare il tracciamento automatico!';

  @override
  String get home_prompt_btn_turn_on => 'Attiva tracciamento automatico';

  @override
  String get home_prompt_btn_maybe_later => 'Forse più tardi';

  @override
  String get txn_edit_title => 'Modifica transazione';

  @override
  String get txn_new_title => 'Nuova transazione';

  @override
  String get txn_record_expense_subtitle => 'Registra una spesa effettuata';

  @override
  String get txn_record_income_subtitle => 'Registra un\'entrata ricevuta';

  @override
  String get txn_amount_label => 'Importo';

  @override
  String get txn_category_label => 'Categoria';

  @override
  String get txn_note_optional_label => 'Nota (facoltativa)';

  @override
  String get txn_date_label => 'Data';

  @override
  String get txn_note_hint => 'es. Pranzo con amici, Spesa alimentare...';

  @override
  String txn_view_all_categories(int count) {
    return 'Mostra tutte ($count)';
  }

  @override
  String txn_more_count(int count) {
    return 'Altro ($count)';
  }

  @override
  String get txn_category_selected => 'Selezionato';

  @override
  String get txn_more_categories => 'Altre categorie';

  @override
  String txn_more_options_count(int count) {
    return '+$count altre opzioni';
  }

  @override
  String get txn_view_all_category_options => 'Visualizza tutte le categorie';

  @override
  String get txn_expense_categories_title => 'Categorie di spesa';

  @override
  String get txn_income_categories_title => 'Categorie di entrata';

  @override
  String txn_categories_available(int count) {
    return '$count categorie disponibili';
  }

  @override
  String get txn_search_categories_hint => 'Cerca categorie...';

  @override
  String get txn_no_categories_found => 'Nessuna categoria trovata';

  @override
  String get txn_delete_category_title => 'Eliminare la categoria?';

  @override
  String txn_delete_category_confirm(String name) {
    return 'Sei sicuro di voler eliminare \"$name\"?\n\nLe transazioni esistenti associate a questa categoria rimarranno intatte, ma la categoria verrà rimossa dal tuo elenco.';
  }

  @override
  String txn_category_deleted(String name) {
    return 'Categoria \"$name\" eliminata';
  }

  @override
  String txn_delete_category_error(String error) {
    return 'Impossibile eliminare la categoria: $error';
  }

  @override
  String get txn_update_expense => 'Aggiorna spesa';

  @override
  String get txn_update_income => 'Aggiorna entrata';

  @override
  String get txn_save_expense => 'Salva spesa';

  @override
  String get txn_save_income => 'Salva entrata';

  @override
  String get txn_error_enter_amount => 'Inserisci un importo';

  @override
  String get txn_error_valid_amount => 'Inserisci un importo valido';

  @override
  String get txn_error_select_category => 'Seleziona una categoria';

  @override
  String get txn_updated_online => 'Transazione aggiornata!';

  @override
  String get txn_updated_offline =>
      'Transazione aggiornata localmente! (Verrà sincronizzata quando online)';

  @override
  String get txn_saved_online => 'Transazione salvata!';

  @override
  String get txn_saved_offline =>
      'Transazione salvata localmente! (Verrà sincronizzata quando online)';

  @override
  String get txn_save_failed => 'Salvataggio non riuscito. Riprova.';

  @override
  String get cat_create_title => 'Crea categoria';

  @override
  String get cat_add_custom_expense =>
      'Aggiungi una categoria di spesa personalizzata';

  @override
  String get cat_add_custom_income =>
      'Aggiungi una categoria di entrata personalizzata';

  @override
  String get cat_preview_default => 'Anteprima categoria';

  @override
  String get cat_expense_custom_subtitle => 'Uscita • Categoria personalizzata';

  @override
  String get cat_income_custom_subtitle => 'Entrata • Categoria personalizzata';

  @override
  String get cat_preview_badge => 'ANTEPRIMA';

  @override
  String get cat_name_label => 'Nome categoria';

  @override
  String get cat_name_hint => 'es. Starbucks, Libri, Palestra';

  @override
  String get cat_color_label => 'Colore categoria';

  @override
  String get cat_choose_icon_label => 'Scegli icona';

  @override
  String get cat_save_button => 'Salva categoria';

  @override
  String cat_added_success(String name) {
    return 'Categoria \"$name\" aggiunta';
  }

  @override
  String get detail_appbar_title => 'Dettagli transazione';

  @override
  String get detail_subtitle_income => 'Entrata • Registrata in Buddy';

  @override
  String get detail_subtitle_expense => 'Uscita • Registrata in Buddy';

  @override
  String get detail_badge_auto => 'Auto';

  @override
  String get detail_total_income_received => 'Totale entrate ricevute';

  @override
  String get detail_total_amount_spent => 'Importo totale speso';

  @override
  String get detail_recorded_in_buddy => 'Registrato in Buddy';

  @override
  String get detail_meta_time_label => 'Ora';

  @override
  String get detail_meta_time_subvalue => 'Registrato alle';

  @override
  String get detail_meta_category_subvalue => 'Classificazione';

  @override
  String get detail_meta_id_label => 'ID transazione';

  @override
  String get detail_meta_id_subvalue => 'Riferimento di sistema';

  @override
  String get detail_entry_source_header => 'ORIGINE DELLA TRANSAZIONE';

  @override
  String get detail_source_manual_name => 'Inserimento manuale';

  @override
  String get detail_source_manual_sub => 'Creata manualmente in Buddy';

  @override
  String get detail_source_manual_badge => 'Manuale';

  @override
  String get detail_source_bank_sms => 'SMS bancario';

  @override
  String get detail_source_smart_auto => 'Rilevamento automatico intelligente';

  @override
  String get detail_source_auto_payment => 'Pagamento rilevato automaticamente';

  @override
  String get detail_source_auto_bank_alert =>
      'Avviso bancario rilevato automaticamente';

  @override
  String get detail_source_smart_sms => 'Rilevamento SMS intelligente';

  @override
  String get detail_source_auto_sms => 'Rilevato automaticamente via SMS';

  @override
  String get detail_source_auto_generic => 'Rilevato automaticamente';

  @override
  String get detail_source_auto_app => 'Applicazione rilevata automaticamente';

  @override
  String get detail_source_auto_card =>
      'Carta/pagamento rilevato automaticamente';

  @override
  String get detail_notes_and_remarks => 'NOTE E OSSERVAZIONI';

  @override
  String get detail_open_receipt => 'Apri ricevuta';

  @override
  String get detail_sheet_title => 'Ricevuta ed esportazione';

  @override
  String get detail_sheet_subtitle => 'Documento digitale PDF pronto';

  @override
  String get detail_action_open_title => 'Apri documento';

  @override
  String get detail_action_open_sub =>
      'Visualizza ricevuta ad alta risoluzione sul tuo dispositivo';

  @override
  String get detail_action_share_title => 'Condividi ricevuta PDF';

  @override
  String get detail_action_share_sub =>
      'Invia tramite WhatsApp, Email, Telegram o AirDrop';

  @override
  String get detail_action_print_title => 'Stampa ricevuta';

  @override
  String get detail_action_print_sub =>
      'Invia alla stampante wireless collegata';

  @override
  String get detail_delete_title => 'Eliminare la transazione?';

  @override
  String get detail_delete_confirm =>
      'Sei sicuro di voler eliminare questa transazione? L\'azione non può essere annullata.';

  @override
  String detail_pdf_error(String error) {
    return 'Errore durante la generazione del PDF: $error';
  }

  @override
  String get filtered_title_all => 'Tutte le transazioni';

  @override
  String get filtered_title_income => 'Transazioni di entrata';

  @override
  String get filtered_title_expense => 'Transazioni di uscita';

  @override
  String get filtered_toggle_today => 'Oggi';

  @override
  String get filtered_toggle_this_month => 'Questo mese';

  @override
  String get filtered_total_label => 'Totale';

  @override
  String get filtered_empty_all => 'Nessuna transazione';

  @override
  String get filtered_empty_income => 'Nessuna transazione di entrata';

  @override
  String get filtered_empty_expense => 'Nessuna transazione di uscita';

  @override
  String filtered_empty_for_date(String date) {
    return 'per il $date';
  }

  @override
  String get stats_appbar_title => 'Statistiche';

  @override
  String get stats_pdf_no_txns =>
      'Nessuna transazione trovata per questo periodo';

  @override
  String get stats_report_daily => 'Rapporto giornaliero';

  @override
  String get stats_report_weekly => 'Rapporto settimanale';

  @override
  String get stats_report_monthly => 'Rapporto mensile';

  @override
  String get stats_report_yearly => 'Rapporto annuale';

  @override
  String get stats_report_ready => 'Rapporto pronto';

  @override
  String get stats_pdf_open => 'Apri PDF';

  @override
  String get stats_pdf_share => 'Condividi PDF';

  @override
  String get stats_pdf_print => 'Stampa PDF';

  @override
  String get stats_picker_select_day => 'Seleziona giorno';

  @override
  String get stats_picker_select_week => 'Seleziona settimana';

  @override
  String get stats_picker_select_month => 'Seleziona mese';

  @override
  String get stats_picker_select_year => 'Seleziona anno';

  @override
  String get stats_this_week => 'Questa settimana';

  @override
  String get stats_last_week => 'La scorsa settimana';

  @override
  String get stats_period_day => 'Giorno';

  @override
  String get stats_period_week => 'Settimana';

  @override
  String get stats_period_month => 'Mese';

  @override
  String get stats_period_year => 'Anno';

  @override
  String get stats_mode_chart => 'Grafico';

  @override
  String get stats_mode_calendar => 'Calendario';

  @override
  String get stats_total_spent => 'Totale speso';

  @override
  String get stats_total_earned => 'Totale incassato';

  @override
  String stats_pct_of_total(String pct) {
    return '$pct% del totale';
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
      other: '$countString categorie',
      one: '1 categoria',
    );
    return '$_temp0';
  }

  @override
  String get stats_compare_yesterday => 'ieri';

  @override
  String get stats_compare_last_week => 'la scorsa settimana';

  @override
  String get stats_compare_last_month => 'il mese scorso';

  @override
  String get stats_compare_last_year => 'l\'anno scorso';

  @override
  String stats_reset_filter(String name) {
    return 'Reimposta: $name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '$pct% rispetto a $period';
  }

  @override
  String get stats_tap_slice_to_filter => 'Tocca uno spicchio per filtrare';

  @override
  String get stats_no_txns_today => 'Nessuna transazione registrata per oggi';

  @override
  String stats_nothing_recorded(String range) {
    return 'Nessun dato registrato per $range';
  }

  @override
  String get stats_category_breakdown => 'Ripartizione per categorie';

  @override
  String get stats_reset => 'Reimposta';

  @override
  String get stats_peak_none => 'Nessuno';

  @override
  String get stats_avg_txn => 'Media / Transazione';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString transazioni oggi',
      one: '1 transazione oggi',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => 'Media mensile';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString mesi attivi',
      one: '1 mese attivo',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => 'Media giornaliera';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString giorni attivi',
      one: '1 giorno attivo',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => 'Spesa massima';

  @override
  String get stats_peak_income => 'Entrata massima';

  @override
  String stats_peak_label(String label) {
    return 'Picco · $label';
  }

  @override
  String get stats_no_activity => 'Nessuna attività';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString transazioni',
      one: '1 transazione',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => 'Nessuna spesa qui';

  @override
  String get stats_empty_title_income => 'Nessuna entrata qui';

  @override
  String get stats_empty_sub =>
      'Usa le frecce in alto per consultare un altro periodo.';

  @override
  String get stats_no_txns_found => 'Nessuna transazione trovata.';

  @override
  String get debt_snack_separate_on =>
      'Modalità separata ATTIVA: I debiti non influiranno sul saldo principale del portafoglio';

  @override
  String get debt_snack_separate_off =>
      'Modalità combinata: I debiti vengono sommati al saldo principale del portafoglio';

  @override
  String get debt_title => 'Prestiti e debiti';

  @override
  String get debt_subtitle => 'Gestisci prestiti tra amici, debiti e rimborsi';

  @override
  String get debt_separate_toggle => 'Separa';

  @override
  String get debt_hero_net_balance => 'Saldo netto';

  @override
  String get debt_hero_to_receive_lent => 'Da ricevere (Prestato)';

  @override
  String get debt_hero_to_pay_borrowed => 'Da pagare (Ricevuto in prestito)';

  @override
  String get debt_hero_all_settled => 'Tutto saldato';

  @override
  String get debt_hero_you_are_owed_net => 'Credito netto a tuo favore';

  @override
  String get debt_hero_you_owe_net => 'Debito netto dovuto';

  @override
  String get debt_hero_no_pending_dues => 'Nessun debito in sospeso';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Da ricevere',
      one: '1 Da ricevere',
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
      other: '$countString Da pagare',
      one: '1 Da pagare',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => 'Da ricevere';

  @override
  String get debt_tab_to_pay => 'Da pagare';

  @override
  String get debt_sync_dialog_title => 'Mantenere i debiti separati?';

  @override
  String get debt_sync_dialog_subtitle =>
      'Scegli se il denaro prestato o preso in prestito deve modificare il saldo principale del tuo portafoglio.';

  @override
  String get debt_sync_keep_separate => 'Mantieni separati';

  @override
  String get debt_sync_on_desc =>
      'ATTIVO: I debiti restano solo in questa scheda';

  @override
  String get debt_sync_off_desc =>
      'DISATTIVO (Predefinito): I debiti sono combinati con il saldo del portafoglio';

  @override
  String get debt_sync_bullet1_title =>
      'Quando DISATTIVO (Predefinito — Combinato)';

  @override
  String get debt_sync_bullet1_desc =>
      'Il denaro che gli amici ti devono viene aggiunto al saldo totale. Il denaro che devi agli altri viene sottratto. Entrambi si riflettono in Home e Statistiche.';

  @override
  String get debt_sync_bullet2_title => 'Quando ATTIVO (Separato)';

  @override
  String get debt_sync_bullet2_desc =>
      'Prestiti e debiti rimangono solo in questa scheda. Il saldo principale e le statistiche ignoreranno completamente i debiti tra amici.';

  @override
  String get debt_sync_bullet3_title => 'Salvato nel tuo account';

  @override
  String get debt_sync_bullet3_desc =>
      'La tua scelta viene memorizzata automaticamente anche dopo la chiusura o reinstallazione dell\'app.';

  @override
  String get debt_sync_got_it => 'Ho capito';

  @override
  String get debt_status_all => 'Tutti';

  @override
  String get debt_status_pending => 'In sospeso';

  @override
  String get debt_status_settled => 'Saldato';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return 'Pagato puntualmente ($date)';
  }

  @override
  String get debt_status_paid_on_time => 'Pagato puntualmente';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return 'Pagato con $days gg di ritardo ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return 'Pagato con $days gg di ritardo';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return 'Saldato il $date';
  }

  @override
  String get debt_status_settled_alone => 'Saldato';

  @override
  String get debt_status_due_today => 'Scade oggi!';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Scaduto da $count giorni',
      one: 'Scaduto da 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => 'Scade domani';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Scade tra $count giorni',
      one: 'Scade tra 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => 'Amico (Prestato)';

  @override
  String get debt_fallback_friend_borrowed => 'Amico (In debito)';

  @override
  String debt_given_on_date(String date) {
    return 'Dato il $date';
  }

  @override
  String debt_taken_on_date(String date) {
    return 'Ricevuto il $date';
  }

  @override
  String get debt_repayment_progress => 'Avanzamento rimborso';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '$percent% • Pagato $paid di $total';
  }

  @override
  String debt_repay_date(String date) {
    return 'Rimborso: $date';
  }

  @override
  String get debt_action_remind => 'Ricorda';

  @override
  String get debt_action_settle => 'Salda';

  @override
  String get debt_action_repay => 'Rimborsa';

  @override
  String get debt_action_reopen => 'Riapri';

  @override
  String get debt_empty_filtered_title => 'Nessun record corrispondente';

  @override
  String get debt_empty_title => 'Ancora nessun record di prestito o debito';

  @override
  String get debt_empty_filtered_subtitle =>
      'Prova a selezionare un filtro diverso sopra';

  @override
  String get debt_empty_subtitle =>
      'Presta denaro agli amici o tieni traccia di ciò che devi.\nTracciamento automatico di spese ed entrate integrato!';

  @override
  String get debt_empty_show_all => 'Mostra tutti i record';

  @override
  String get debt_empty_add_first => 'Aggiungi il primo record';

  @override
  String get debt_tab_lent => 'Prestato';

  @override
  String get debt_tab_borrowed => 'Preso in prestito';

  @override
  String get debt_sheet_edit_title => 'Modifica voce di debito';

  @override
  String get debt_sheet_new_lent_title => 'Nuovo prestito concesso';

  @override
  String get debt_sheet_new_borrow_title => 'Nuovo prestito ricevuto';

  @override
  String get debt_sheet_lent_sub =>
      'Registra denaro che hai prestato per riscuoterlo più tardi';

  @override
  String get debt_sheet_borrow_sub =>
      'Registra denaro ricevuto in prestito da restituire più tardi';

  @override
  String get debt_contact_select_title => 'Seleziona contatto precedente';

  @override
  String get debt_contact_search_hint => 'Cerca nome contatto...';

  @override
  String get debt_contact_empty => 'Nessun contatto trovato';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voci in sospeso',
      one: '1 voce in sospeso',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => 'Data di rimborso';

  @override
  String get debt_date_lent => 'Data del prestito';

  @override
  String get debt_date_borrowed => 'Data di ricezione';

  @override
  String get debt_error_enter_valid_amount => 'Inserisci un importo valido';

  @override
  String get debt_error_enter_contact => 'Inserisci il nome del contatto';

  @override
  String get debt_snack_updated_offline =>
      'Record aggiornato localmente! (Verrà sincronizzato quando online)';

  @override
  String get debt_snack_saved_offline =>
      'Record salvato localmente! (Verrà sincronizzato quando online)';

  @override
  String get debt_snack_updated => 'Record aggiornato!';

  @override
  String get debt_snack_lent_saved => 'Prestito concesso salvato!';

  @override
  String get debt_snack_borrow_saved => 'Prestito ricevuto salvato!';

  @override
  String debt_snack_save_failed(String error) {
    return 'Salvataggio non riuscito: $error';
  }

  @override
  String get debt_error_enter_amount => 'Inserisci l\'importo';

  @override
  String get debt_error_enter_valid_number => 'Inserisci un numero valido';

  @override
  String get debt_amount_label => 'Importo';

  @override
  String get debt_contact_hint_lent => 'Nome amico o contatto';

  @override
  String get debt_contact_hint_borrow => 'Nome creditore o contatto';

  @override
  String get debt_error_contact_required =>
      'Il nome del contatto è obbligatorio';

  @override
  String get debt_contact_recent_label => 'Recenti:';

  @override
  String get debt_contact_suggestions_label => 'Suggerimenti:';

  @override
  String debt_contact_more_count(int count) {
    return '+altri $count';
  }

  @override
  String get debt_timeline_title => 'Cronologia rimborso';

  @override
  String get debt_timeline_overdue => 'Scaduto';

  @override
  String debt_timeline_days_remaining(int days) {
    return '$days gg rimanenti';
  }

  @override
  String debt_timeline_in_days(int days) {
    return 'Tra $days giorni';
  }

  @override
  String get debt_quick_3_days => '+3 Giorni';

  @override
  String get debt_quick_1_week => '+1 Settimana';

  @override
  String get debt_quick_2_weeks => '+2 Settimane';

  @override
  String get debt_quick_1_month => '+1 Mese';

  @override
  String get debt_urgency_flexible => 'Flessibile';

  @override
  String get debt_urgency_normal => 'Normale';

  @override
  String get debt_urgency_strict => 'Rigoroso';

  @override
  String get debt_note_hint => 'Nota o motivo (facoltativo)';

  @override
  String get debt_remind_switch_label => 'Ricorda il giorno del rimborso';

  @override
  String get debt_btn_update => 'Aggiorna record';

  @override
  String get debt_btn_save_lent => 'Salva prestito concesso';

  @override
  String get debt_btn_save_borrow => 'Salva prestito ricevuto';

  @override
  String debt_reminder_subject(String amount) {
    return 'Promemoria amichevole per il rimborso ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return 'Ciao $name,\n\nspero che tutto vada bene! Solo un promemoria amichevole riguardo all\'importo di $amount prestato il $date.\nCome concordato, la data di rimborso prevista era $dueDate.\n\nFammi sapere appena ti è comodo effettuare il trasferimento. Grazie!';
  }

  @override
  String debt_snack_share_failed(String error) {
    return 'Impossibile aprire la condivisione: $error';
  }

  @override
  String get debt_settle_title_lent => 'Salda importo prestato';

  @override
  String get debt_settle_title_borrow => 'Registra rimborso';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • Rimanente: $remaining';
  }

  @override
  String get debt_settle_prompt_lent => 'Quanto ti è stato restituito?';

  @override
  String get debt_settle_prompt_borrow => 'Quanto stai restituendo?';

  @override
  String get debt_settle_full_chip => 'Totale';

  @override
  String get debt_settle_note_hint =>
      'Nota (facoltativa, es. Bonifico, Contanti, Parte 1)';

  @override
  String get debt_settle_label_settling => 'In liquidazione';

  @override
  String get debt_settle_label_fully_settled => '✅ Completamente saldato';

  @override
  String get debt_settle_label_remaining => 'Rimanente';

  @override
  String get debt_settle_value_done => 'Fatto!';

  @override
  String get debt_settle_record_as_income =>
      'Registra come Entrata nel tracker';

  @override
  String get debt_settle_record_as_expense =>
      'Registra come Uscita nel tracker';

  @override
  String get debt_snack_fully_settled => 'Completamente saldato!';

  @override
  String debt_snack_partial_payment(String amount) {
    return 'Registrato pagamento parziale di $amount.';
  }

  @override
  String get debt_btn_confirm_full_settlement => 'Conferma saldo totale';

  @override
  String get debt_btn_confirm_full_repayment => 'Conferma rimborso totale';

  @override
  String get debt_btn_record_partial_settlement => 'Registra saldo parziale';

  @override
  String get debt_btn_record_partial_repayment => 'Registra rimborso parziale';

  @override
  String get debt_snack_reopened => 'Record riaperto come in sospeso';

  @override
  String get debt_detail_title => 'Dettagli debito';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • Denaro prestato';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • Denaro preso in prestito';
  }

  @override
  String get debt_detail_direction_lent => 'Hai prestato (Da ricevere)';

  @override
  String get debt_detail_direction_borrowed =>
      'Hai preso in prestito (Da pagare)';

  @override
  String get debt_detail_amount_fully_settled => 'Completamente saldato';

  @override
  String get debt_detail_amount_remaining => 'Saldo rimanente';

  @override
  String get debt_detail_amount_to_receive => 'Importo da ricevere';

  @override
  String get debt_detail_amount_to_repay => 'Importo da rimborsare';

  @override
  String debt_detail_of_original(String amount) {
    return 'su $amount';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return 'Pagato: $amount ($percent%)';
  }

  @override
  String get debt_detail_100_repaid => '100% Rimborsato';

  @override
  String debt_detail_left_amount(String amount) {
    return 'Mancano: $amount';
  }

  @override
  String get debt_detail_meta_initiated => 'Data di inizio';

  @override
  String debt_detail_repaid_on(String date) {
    return 'Rimborsato il $date';
  }

  @override
  String get debt_detail_settled => 'Saldato';

  @override
  String get debt_detail_due_today => 'Scade oggi';

  @override
  String debt_detail_days_overdue(num days) {
    return '$days gg di ritardo';
  }

  @override
  String debt_detail_in_days(num days) {
    return 'Tra $days giorni';
  }

  @override
  String get debt_detail_notif_active =>
      'Il promemoria con notifica push per la data di scadenza è attivo';

  @override
  String get debt_detail_note_label => 'Nota';

  @override
  String debt_detail_history_title(int count) {
    return 'Cronologia rimborsi ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return 'Totale: +$amount';
  }

  @override
  String get debt_settlement_note_full => 'Saldo totale';

  @override
  String get debt_settlement_note_partial => 'Pagamento parziale';

  @override
  String get debt_btn_record_settlement => 'Registra riscossione';

  @override
  String get debt_btn_record_repayment => 'Registra rimborso';

  @override
  String get debt_btn_send_whatsapp => 'Invia promemoria su WhatsApp';

  @override
  String get debt_btn_reopen => 'Riapri come debito in sospeso';

  @override
  String get debt_status_due_today_caps => 'Scade oggi';

  @override
  String debt_status_overdue_days_abs(num days) {
    return 'Scaduto da $days giorni';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return 'In sospeso • Scade tra $days giorni';
  }

  @override
  String get debt_delete_dialog_title => 'Eliminare il record?';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return 'Sei sicuro di voler eliminare questo record di debito per $name ($amount)?';
  }

  @override
  String get debt_delete_linked_txn =>
      'Elimina anche la transazione associata di Uscita/Entrata';

  @override
  String get debt_snack_deleted => 'Record eliminato';

  @override
  String get offline_banner_offline => 'Sei offline • Modalità locale';

  @override
  String get offline_banner_online =>
      'Di nuovo online • Sincronizzazione modifiche';

  @override
  String get offline_banner_check => 'Verifica';

  @override
  String get currency_picker_title_existing => 'Seleziona paese e valuta';

  @override
  String get currency_picker_title_normal => 'Paese e valuta';

  @override
  String get currency_picker_note_existing =>
      'Buddy ora supporta oltre 195 paesi! Seleziona il tuo paese in modo che i simboli e il tracciamento automatico corrispondano alla tua valuta locale. Gli importi delle transazioni esistenti rimarranno invariati.';

  @override
  String get currency_picker_note_normal =>
      'Modificare la valuta aggiorna solo il simbolo visualizzato e le regole di tracciamento automatico. Gli importi delle transazioni esistenti non vengono convertiti.';

  @override
  String get currency_picker_search_hint => 'Cerca paese o valuta...';

  @override
  String get currency_picker_select_country => 'Seleziona un paese';

  @override
  String currency_picker_save(String flag, String code) {
    return 'Salva — $flag $code';
  }

  @override
  String get guest_modal_saved_google =>
      'Account salvato con Google! Dati preservati.';

  @override
  String get guest_modal_merged_success =>
      'Unione completata con successo! Tutti i dati ospite sono stati salvati.';

  @override
  String get guest_modal_linked_google =>
      'Account collegato con Google! Dati preservati.';

  @override
  String get guest_modal_merged_guest_added =>
      'Unione completata con successo! Dati ospite aggiunti all\'account.';

  @override
  String get guest_modal_created_success =>
      'Account creato! Tutti i tuoi dati sono salvati.';

  @override
  String get guest_modal_signed_in_merged =>
      'Accesso effettuato! Transazioni ospite unite all\'account.';

  @override
  String get guest_modal_existing_title => 'Trovato account esistente';

  @override
  String guest_modal_existing_msg(String email) {
    return 'Esiste già un account registrato con $email. Desideri unire tutte le tue transazioni ospite in questo account?';
  }

  @override
  String get guest_modal_btn_merge => 'Unisci dati';

  @override
  String get guest_modal_account_exists_title => 'L\'account esiste già';

  @override
  String guest_modal_account_exists_msg(String email) {
    return 'Un account per $email è già registrato. Vuoi passare alla schermata di accesso e unire i tuoi dati ospite?';
  }

  @override
  String get guest_modal_btn_signin_merge => 'Accedi e unisci';

  @override
  String get guest_modal_header_save => 'Salva il tuo account';

  @override
  String get guest_modal_sub_preserve =>
      'Conserva tutte le tue transazioni in modo permanente';

  @override
  String get guest_modal_sub_merge =>
      'Unisci i tuoi dati ospite nell\'account esistente';

  @override
  String get guest_modal_google_save => 'Salva con Google';

  @override
  String get guest_modal_google_signin => 'Accedi e unisci con Google';

  @override
  String get guest_modal_divider_save => 'oppure salva con l\'email';

  @override
  String get guest_modal_divider_signin => 'oppure accedi con l\'email';

  @override
  String get guest_modal_btn_save_account => 'Salva account';

  @override
  String get guest_modal_btn_signin_merge_data => 'Accedi e unisci dati';

  @override
  String get guest_modal_loading_saving =>
      'Salvataggio dell\'account in corso...';

  @override
  String get guest_modal_loading_merging => 'Unione dei dati in corso...';

  @override
  String get guest_modal_hint_password_create =>
      'Crea una password (minimo 6 caratteri)';

  @override
  String get guest_modal_hint_password_enter =>
      'Inserisci la password del tuo account';

  @override
  String get profile_action_loading => 'Attendere prego...';

  @override
  String get profile_action_loading_moment => 'Attendi un momento...';

  @override
  String get profile_member_recent => 'Recente';

  @override
  String get profile_section_appearance => 'Aspetto';

  @override
  String get profile_section_help => 'Aiuto e supporto';

  @override
  String get profile_rate_playstore => 'Valutaci su Play Store';

  @override
  String get profile_rate_playstore_sub =>
      'Se ti piace Buddy, lascia una recensione';

  @override
  String get profile_report_bug => 'Segnala un bug';

  @override
  String get profile_request_feature => 'Richiedi una funzionalità';

  @override
  String get profile_buy_chai => 'Offrimi un caffè';

  @override
  String get profile_privacy_policy => 'Informativa sulla privacy';

  @override
  String get profile_terms => 'Termini di servizio';

  @override
  String get profile_section_account => 'Account';

  @override
  String get profile_signin_save => 'Accedi / Salva account';

  @override
  String get profile_signin_save_sub =>
      'Conserva tutti i tuoi dati ospite in modo permanente';

  @override
  String get profile_logout => 'Disconnetti';

  @override
  String get profile_delete_account => 'Elimina account';

  @override
  String get profile_delete_account_sub =>
      'Rimuove permanentemente i tuoi dati';

  @override
  String get profile_guest_banner_title => 'Salva i tuoi dati ospite';

  @override
  String get profile_guest_banner_sub =>
      'Accedi o crea un account per sincronizzare in modo permanente.';

  @override
  String get profile_guest_user => 'Utente ospite';

  @override
  String get profile_add_name => 'Aggiungi il tuo nome';

  @override
  String get profile_guest_signin_badge => 'Accedi';

  @override
  String get profile_guest_tap_save =>
      'Tocca per accedere e salvare le tue transazioni';

  @override
  String profile_member_since(String date) {
    return 'Membro dal $date';
  }

  @override
  String get profile_balance_this_month => 'Saldo questo mese';

  @override
  String get profile_income_chip => 'Entrate';

  @override
  String get profile_expenses_chip => 'Uscite';

  @override
  String get profile_stat_top_category => 'Categoria principale';

  @override
  String get profile_stat_saved => 'Risparmiato';

  @override
  String get profile_stat_transactions => 'Transazioni';

  @override
  String get profile_theme_system => 'Sistema';

  @override
  String get profile_theme_light => 'Chiaro';

  @override
  String get profile_theme_dark => 'Scuro';

  @override
  String get profile_name_updated => 'Nome aggiornato';

  @override
  String get profile_edit_name_title => 'Modifica nome';

  @override
  String get profile_edit_name_sub =>
      'Inserisci il nome che desideri visualizzare sul tuo profilo e nei rapporti.';

  @override
  String get profile_edit_name_hint => 'Il tuo nome';

  @override
  String get profile_btn_cancel => 'Annulla';

  @override
  String get profile_btn_save => 'Salva';

  @override
  String get profile_logout_guest_title => 'Disconnettersi come ospite?';

  @override
  String get profile_logout_guest_msg =>
      'Tutte le tue transazioni, categorie e debiti verranno eliminati definitivamente.\n\nSalva prima il tuo account per conservare tutti i tuoi dati al sicuro!';

  @override
  String get profile_logout_guest_btn_delete => 'Disconnetti ed elimina';

  @override
  String get profile_logout_guest_btn_save => 'Prima salva l\'account';

  @override
  String get profile_logout_title => 'Disconnettersi?';

  @override
  String get profile_logout_msg =>
      'Dovrai accedere nuovamente per visualizzare i tuoi dati.';

  @override
  String get profile_action_clearing_guest =>
      'Eliminazione dati ospite in corso...';

  @override
  String get profile_action_logging_out => 'Disconnessione in corso...';

  @override
  String get profile_delete_title => 'Eliminare l\'account?';

  @override
  String get profile_delete_msg =>
      'Questo eliminerà definitivamente il tuo account e tutti i tuoi dati. L\'azione non può essere annullata.';

  @override
  String get profile_delete_btn_confirm => 'Elimina';

  @override
  String get profile_delete_cannot_undo =>
      'Questa azione non può essere annullata.';

  @override
  String get profile_action_deleting_account =>
      'Eliminazione dell\'account in corso...';

  @override
  String get profile_delete_success => 'Account eliminato con successo';

  @override
  String get profile_verify_title => 'Verifica richiesta';

  @override
  String get profile_verify_msg =>
      'Google richiede la verifica dell\'identità per eliminare il tuo account. Vuoi verificare con Google adesso?';

  @override
  String get profile_verify_btn_confirm => 'Verifica ed elimina';

  @override
  String get profile_verify_cancelled =>
      'Eliminazione dell\'account annullata.';

  @override
  String get profile_action_verifying_google =>
      'Verifica dell\'identità in corso...';

  @override
  String get profile_verify_google_cancelled =>
      'Verifica Google annullata. L\'account non è stato eliminato.';

  @override
  String get profile_action_verifying_pwd =>
      'Verifica della password in corso...';

  @override
  String get profile_verify_pwd_incorrect =>
      'Password non corretta. Account non eliminato.';

  @override
  String get profile_final_confirm_title => 'Conferma finale';

  @override
  String get profile_final_confirm_prefix => 'Digita ';

  @override
  String get profile_final_confirm_keyword => 'ELIMINA';

  @override
  String get profile_final_confirm_suffix =>
      ' qui sotto per cancellare definitivamente il tuo account e tutti i dati.';

  @override
  String get profile_final_confirm_btn => 'Elimina tutto';

  @override
  String get profile_pwd_confirm_title => 'Conferma password';

  @override
  String get profile_pwd_confirm_msg =>
      'Inserisci la password del tuo account per autorizzare l\'eliminazione definitiva.';

  @override
  String get profile_pwd_confirm_hint => 'La tua password';

  @override
  String get profile_pwd_confirm_btn => 'Elimina account';

  @override
  String profile_snack_error(String error) {
    return 'Errore: $error';
  }

  @override
  String get feedback_err_play_store => 'Impossibile aprire Google Play Store';

  @override
  String feedback_info_email_copied(String email) {
    return 'Nessuna app email trovata. Email dello sviluppatore ($email) copiata negli appunti!';
  }

  @override
  String support_snack_copied(String url) {
    return 'Link di supporto copiato negli appunti: $url';
  }

  @override
  String get support_prompt_title => 'Ti piace Buddy? ☕';

  @override
  String get support_prompt_msg =>
      'Stai monitorando le tue spese con Buddy da più di un mese! 💛\n\nBuddy è completamente gratuito e senza pubblicità. Se ti ha semplificato la gestione finanziaria, offri un caffè allo sviluppatore per aiutarlo a far crescere l\'app!';

  @override
  String get support_prompt_btn_chai => 'Offrimi un caffè ☕';

  @override
  String get support_prompt_btn_rate => 'Valuta l\'app / Invia feedback';

  @override
  String get support_prompt_btn_later => 'Forse più tardi';

  @override
  String legal_err_cannot_open(String label) {
    return 'Impossibile aprire $label';
  }

  @override
  String legal_err_opening(String label, String error) {
    return 'Errore durante l\'apertura di $label: $error';
  }

  @override
  String get nav_home => 'Home';

  @override
  String get nav_stats => 'Statistiche';

  @override
  String get nav_debts => 'Debiti';

  @override
  String get nav_profile => 'Profilo';

  @override
  String csv_import_err_prefix(String error) {
    return 'Errore di importazione: $error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return 'Importazione non riuscita: $message';
  }

  @override
  String get csv_import_btn_keep_saved => 'Mantieni salvate';

  @override
  String get csv_import_btn_undo_now => 'Annulla ora';

  @override
  String csv_import_undo_failed(String error) {
    return 'Annullamento non riuscito: $error';
  }

  @override
  String get csv_import_no_categories_type =>
      'Nessuna categoria trovata per questo tipo';

  @override
  String get settings_btn_enable => 'Attiva';

  @override
  String get notif_action_yes => '✅ Sì, aggiungi';

  @override
  String get notif_action_no => '❌ No, ignora';

  @override
  String notif_duplicate_big_text(int count) {
    return 'Trovata/e $count transazione/i simile/i nelle ultime 24 ore.\n\nTocca \"Sì\" per aggiungere questa transazione o \"No\" per ignorarla.';
  }

  @override
  String get notif_duplicate_big_title => '⚠️ Possibile duplicato';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ Transazione duplicata?';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) - Trovata/e $count simile/i';
  }

  @override
  String get notif_added_big_text =>
      'La tua transazione è stata aggiunta automaticamente al tuo monitoraggio spese.';

  @override
  String get notif_added_title => '✅ Transazione aggiunta';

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
    return '📅 In arrivo: $person deve $amount';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 In scadenza: Devi $amount a $person';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return '$person deve restituire $amount tra 2 giorni. Potresti inviargli un promemoria!';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return 'Il rimborso di $amount a $person scade tra 2 giorni. Pianificalo in anticipo!';
  }

  @override
  String get notif_debt_advance_summary => 'Scade tra 2 giorni';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 Rimborso previsto per oggi: $person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 Rimborso da effettuare oggi: $person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return '$person deve restituire $amount oggi. Tocca per verificare i dettagli!';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return 'Oggi è il giorno previsto per restituire $amount a $person.';
  }

  @override
  String get notif_debt_due_summary_lend => 'Rimborso debitore in scadenza';

  @override
  String get notif_debt_due_summary_borrow => 'Rimborso creditore in scadenza';

  @override
  String csv_export_err_prefix(String error) {
    return 'Errore di esportazione: $error';
  }

  @override
  String get settings_snack_enable_buddy =>
      'Abilita \"Buddy\" nelle impostazioni di accesso alle notifiche, poi ritorna qui';

  @override
  String get pdf_receipt_income => 'RICEVUTA DI ENTRATA';

  @override
  String get pdf_receipt_expense => 'RICEVUTA DI USCITA';

  @override
  String pdf_receipt_number(String shortId) {
    return 'RICEVUTA N. $shortId';
  }

  @override
  String get pdf_receipt_total_income => 'TOTALE ENTRATE RICEVUTE';

  @override
  String get pdf_receipt_total_expense => 'IMPORTO TOTALE PAGATO';

  @override
  String get pdf_receipt_verified => '[OK] Verificato e registrato in Buddy';

  @override
  String get pdf_receipt_specs => 'DETTAGLI DELLA TRANSAZIONE';

  @override
  String get pdf_col_category => 'Categoria';

  @override
  String get pdf_col_type => 'Tipo di transazione';

  @override
  String get pdf_col_date => 'Data registrazione';

  @override
  String get pdf_col_time => 'Ora registrazione';

  @override
  String get pdf_col_entry_method => 'Metodo di inserimento';

  @override
  String get pdf_col_reference => 'Riferimento interno';

  @override
  String get pdf_notes_remarks => 'NOTE E OSSERVAZIONI';

  @override
  String get pdf_kpi_total_income => 'TOTALE ENTRATE';

  @override
  String get pdf_kpi_total_expense => 'TOTALE USCITE';

  @override
  String get pdf_kpi_net_balance => 'SALDO NETTO';

  @override
  String get pdf_kpi_savings_rate => 'TASSO DI RISPARMIO';

  @override
  String pdf_itemized_log(int count) {
    return 'REGISTRO DETTAGLIATO DELLE TRANSAZIONI ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return 'Pagina $page di $total';
  }

  @override
  String get lang_picker_footer_note =>
      'Alcune traduzioni sono assistite da macchina.';

  @override
  String get nav_home_short => 'Home';

  @override
  String get nav_stats_short => 'Statistiche';

  @override
  String get nav_debts_short => 'Debiti';

  @override
  String get nav_profile_short => 'Profilo';

  @override
  String get home_tab_balance_short => 'Saldo';

  @override
  String get home_tab_income_short => 'Entrate';

  @override
  String get home_tab_expense_short => 'Uscite';

  @override
  String get type_income_short => 'Entrata';

  @override
  String get type_expense_short => 'Uscita';

  @override
  String get debt_tab_to_receive_short => 'Da ricevere';

  @override
  String get debt_tab_to_pay_short => 'Da pagare';

  @override
  String get debt_tab_lent_short => 'Prestato';

  @override
  String get debt_tab_borrowed_short => 'Preso in prestito';

  @override
  String get debt_status_all_short => 'Tutti';

  @override
  String get debt_status_pending_short => 'In sospeso';

  @override
  String get debt_status_settled_short => 'Saldato';

  @override
  String get debt_urgency_flexible_short => 'Flessibile';

  @override
  String get debt_urgency_normal_short => 'Normale';

  @override
  String get debt_urgency_strict_short => 'Rigoroso';

  @override
  String get common_save_short => 'Salva';

  @override
  String get common_cancel_short => 'Annulla';

  @override
  String get common_done_short => 'Fatto';

  @override
  String get txn_save_expense_short => 'Salva spesa';

  @override
  String get txn_save_income_short => 'Salva entrata';

  @override
  String get cat_save_button_short => 'Salva categoria';

  @override
  String get debt_btn_save_lent_short => 'Salva prestito concesso';

  @override
  String get debt_btn_save_borrow_short => 'Salva prestito ricevuto';

  @override
  String get debt_btn_record_settlement_short => 'Registra riscossione';

  @override
  String get guest_modal_google_save_short => 'Salva con Google';

  @override
  String get guest_modal_btn_save_account_short => 'Salva account';

  @override
  String get filtered_toggle_today_short => 'Oggi';

  @override
  String get filtered_toggle_this_month_short => 'Questo mese';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return '$total righe lette: $ready pronte, $duplicates duplicati, $errors errori, $skipped saltate';
  }

  @override
  String get csv_import_reconciliation_tap_hint =>
      'Tocca per vedere le righe saltate e i motivi';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return 'Righe saltate ($count)';
  }

  @override
  String get csv_import_skipped_blank => 'Riga vuota';

  @override
  String get csv_import_skipped_summary => 'Riga di riepilogo o totale';

  @override
  String get csv_import_skipped_header => 'Intestazione ripetuta';

  @override
  String get csv_import_skipped_preamble => 'Riga di intestazione estratto';

  @override
  String get csv_import_skipped_transfer =>
      'Trasferimento (escluso di default)';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count righe senza categoria verranno importate come Other',
      one: '1 riga senza categoria verrà importata come Other',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button => 'Salva righe rifiutate';

  @override
  String get csv_import_save_rejected_button_short => 'Salva rifiutate';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return 'Salvate $count righe rifiutate in Download come $fileName';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return 'Tratta queste $count righe come spesa';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return '$count come spesa';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return 'Tratta queste $count righe come entrata';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return '$count come entrata';
  }

  @override
  String get csv_import_no_transactions_found =>
      'Nessuna transazione trovata in questo file.';

  @override
  String get csv_import_unclosed_quote_banner =>
      'Possibile virgoletta non chiusa rilevata. Controlla l\'elenco errori prima di importare.';

  @override
  String get csv_import_intro_title => 'Importa transazioni';

  @override
  String get csv_import_intro_body =>
      'Funziona con qualsiasi CSV bancario o esportazione Buddy. Per file Excel usa prima Salva con nome > CSV.';

  @override
  String get csv_import_choose_file_btn => 'Scegli file';

  @override
  String get csv_import_download_sample_btn => 'Scarica file di esempio';

  @override
  String csv_import_sample_saved(String fileName) {
    return 'File di esempio salvato come $fileName';
  }

  @override
  String get csv_import_reading_file => 'Lettura file in corso…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transazioni trovate',
      one: '1 transazione trovata',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => 'Pronte';

  @override
  String get csv_import_status_attention => 'Da controllare';

  @override
  String get csv_import_status_attention_short => 'Controlla';

  @override
  String get csv_import_status_skipped => 'Saltate';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return 'Rilevato: $delimiter, $dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => 'Separato da virgole';

  @override
  String get csv_import_delimiter_word_semicolon =>
      'Separato da punto e virgola';

  @override
  String get csv_import_delimiter_word_tab => 'Separato da tab';

  @override
  String get csv_import_delimiter_word_pipe => 'Separato da pipe';

  @override
  String get csv_import_date_word_dmy => 'giorno/mese/anno';

  @override
  String get csv_import_date_word_mdy => 'mese/giorno/anno';

  @override
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  ) {
    return '$sample viene letto come $currentDate. Passare a $alternateDate?';
  }

  @override
  String get csv_import_switch_btn => 'Cambia';

  @override
  String get csv_import_keep_btn => 'Mantieni';

  @override
  String get csv_import_encoding_tie_question =>
      'Scegli lo stile di testo leggibile:';

  @override
  String get csv_import_match_title => 'Abbina le colonne';

  @override
  String get csv_import_match_subtitle =>
      'Indica a Buddy cosa contiene ogni colonna del file.';

  @override
  String get csv_import_match_continue => 'Continua al riepilogo';

  @override
  String csv_import_sample_values_label(String examples) {
    return 'Esempi: $examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return 'Questa è $role';
  }

  @override
  String get csv_import_preview_top_title => 'Anteprima transazioni';

  @override
  String get csv_import_see_all => 'Vedi tutto';

  @override
  String get csv_import_filter_all => 'Tutte';

  @override
  String get csv_import_zero_disabled_reason =>
      'Nessuna transazione pronta per l\'import';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Verranno create $count nuove categorie',
      one: 'Verrà creata 1 nuova categoria',
      zero: 'Tutte le categorie corrispondono',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other => 'Metti non abbinate in Altro';

  @override
  String get csv_import_put_all_other_short => 'Tutto in Altro';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count già su Buddy (saltate)',
      one: '1 già su Buddy (saltata)',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => 'Vedi transazioni';

  @override
  String get csv_import_overflow_not_right => 'Lettura errata?';

  @override
  String get csv_import_advanced_title => 'Opzioni avanzate';

  @override
  String get csv_import_fix_everything => 'Correggi tutto il possibile';

  @override
  String get csv_import_fix_everything_short => 'Correggi tutto';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: '$fixed problemi risolti',
      one: '1 problema risolto',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count righe con tipo sconosciuto',
      one: '1 riga con tipo sconosciuto',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc =>
      'Scegli se queste righe sono spese, entrate o saltate.';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entrate con importo negativo',
      one: '1 entrata con importo negativo',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc =>
      'Un\'entrata negativa è di solito una spesa.';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count righe con data non valida',
      one: '1 riga con data non valida',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc =>
      'Scegli una data, copia la precedente valida o salta.';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count righe con importo non valido o zero',
      one: '1 riga con importo non valido o zero',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc =>
      'Impossibile stimare gli importi. Tocca per modificare o salta.';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count righe con colonne extra',
      one: '1 riga con colonne extra',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc =>
      'Di solito causate da virgole nelle note.';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count righe con virgolette non chiuse',
      one: '1 riga con virgolette non chiuse',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc =>
      'Una virgoletta aperta può unire più righe.';

  @override
  String get csv_import_action_expense => 'Spesa';

  @override
  String get csv_import_action_income => 'Entrata';

  @override
  String get csv_import_action_skip_these => 'Salta queste';

  @override
  String get csv_import_action_treat_expense => 'Tratta come spesa';

  @override
  String get csv_import_action_pick_date => 'Scegli una data per tutte';

  @override
  String get csv_import_action_prev_date => 'Usa data valida precedente';

  @override
  String get csv_import_action_merge_note => 'Unisci testo extra nella nota';

  @override
  String get csv_import_action_skip_damaged => 'Salta parte danneggiata';

  @override
  String get csv_import_action_cancel_file => 'Annulla e correggi file';

  @override
  String get csv_import_action_keep_skipped => 'Tieni saltate';

  @override
  String get csv_import_action_as_expense => 'Importa come spesa';

  @override
  String get csv_import_action_as_income => 'Importa come entrata';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count piccole modifiche',
      one: '1 piccola modifica',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count righe non transazione ignorate',
      one: '1 riga non transazione ignorata',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => 'Modifica riga';

  @override
  String get csv_import_edit_save_include => 'Salva e includi';

  @override
  String get csv_import_edit_amount_error =>
      'Inserisci un importo maggiore di 0';

  @override
  String get csv_import_sample_rows_hint =>
      'Tocca qualsiasi riga per modificare';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ultimo import: $count transazioni il $date',
      one: 'Ultimo import: 1 transazione il $date',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modifiche in attesa di sincronizzazione',
      one: '1 modifica in attesa di sincronizzazione',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count in sync';
  }

  @override
  String get auth_pending_sync_title => 'Modifiche non sincronizzate';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count modifiche non sono ancora state sincronizzate. Uscendo potresti perderle.',
      one:
          '1 modifica non è ancora stata sincronizzata. Uscendo potresti perderla.',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => 'Attendi';

  @override
  String get auth_pending_sync_sign_out_anyway => 'Esci comunque';

  @override
  String get auth_pending_sync_delete_anyway => 'Continua comunque';

  @override
  String get draft_restored_hint => 'Bozza ripristinata';

  @override
  String get draft_discard_btn => 'Scarta';

  @override
  String import_interrupted_title(int saved, int total) {
    return 'Importazione interrotta: $saved su $total salvate';
  }

  @override
  String get import_interrupted_continue => 'Continua';

  @override
  String get import_interrupted_undo => 'Annulla';

  @override
  String get import_interrupted_keep => 'Mantieni salvate';

  @override
  String get import_limit_disabled_msg =>
      'L’importazione CSV è temporaneamente non disponibile. Riprova più tardi.';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return 'Attendi ${seconds}s prima di avviare un’altra importazione.';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return 'Limite giornaliero ($used/$limit righe) raggiunto. Salvare come importazione in sospeso per domani?';
  }

  @override
  String get import_limit_over_cap_title => 'Dividi importazione grande';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return 'Puoi importare solo $allowed di $total righe ora ($used/$dailyCap usate oggi). Importare $allowed ora e salvare $remaining in sospeso?';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return 'Importa $count ora';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return 'Salva in sospeso ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return 'Quota importazione oggi: $remaining su $limit rimaste';
  }

  @override
  String settings_pending_import_title(int count) {
    return 'Importazione CSV in sospeso ($count)';
  }

  @override
  String get settings_pending_import_subtitle =>
      'Tocca per riprendere o scartare le righe rimanenti';

  @override
  String get settings_pending_import_resume => 'Riprendi importazione';

  @override
  String get settings_pending_import_discard => 'Scarta';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return 'Attendi ${seconds}s prima di esportare di nuovo.';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return '$deleted elementi rimossi ($remaining non eliminati — tocca Annulla di nuovo per riprovare).';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return 'Limite di scrittura cloud raggiunto. $saved salvate; le altre righe restano salvate in locale.';
  }

  @override
  String get windowed_loading_older_transactions =>
      'Caricamento delle transazioni precedenti...';

  @override
  String get windowed_load_older_error =>
      'Impossibile caricare le transazioni precedenti.';

  @override
  String get windowed_retry_btn => 'Riprova';

  @override
  String get windowed_search_older_btn => 'Cerca transazioni precedenti';

  @override
  String get windowed_search_older_desc =>
      'Carica le transazioni precedenti al periodo recente.';

  @override
  String get windowed_full_export_warn_title =>
      'Esportare l\'intera cronologia?';

  @override
  String get windowed_full_export_warn_body =>
      'Le transazioni precedenti al periodo recente verranno caricate una sola volta e memorizzate nella cache di questo dispositivo.';

  @override
  String get windowed_full_export_confirm_btn => 'Esporta tutto';
}
