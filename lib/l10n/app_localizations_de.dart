// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => 'Speichern';

  @override
  String get common_cancel => 'Abbrechen';

  @override
  String get common_delete => 'Löschen';

  @override
  String get common_edit => 'Bearbeiten';

  @override
  String get common_done => 'Fertig';

  @override
  String get common_ok => 'OK';

  @override
  String get common_close => 'Schließen';

  @override
  String get common_add => 'Hinzufügen';

  @override
  String get common_back => 'Zurück';

  @override
  String get common_loading => 'Wird geladen…';

  @override
  String get common_error =>
      'Etwas ist schiefgelaufen. Bitte versuche es erneut.';

  @override
  String get common_retry => 'Wiederholen';

  @override
  String get common_confirm => 'Bestätigen';

  @override
  String get lang_picker_title => 'Sprache wählen';

  @override
  String get lang_picker_subtitle =>
      'Du kannst dies jederzeit in den Einstellungen ändern.';

  @override
  String get lang_picker_continue => 'Weiter';

  @override
  String get settings_language => 'Sprache';

  @override
  String get settings_language_subtitle => 'App-Anzeigesprache auswählen';

  @override
  String get settings_title => 'Einstellungen';

  @override
  String get settings_subtitle => 'Passe Buddy an deine Bedürfnisse an';

  @override
  String get settings_chip_autodetect => 'Automatisch';

  @override
  String get settings_chip_on => 'Ein';

  @override
  String get settings_chip_off => 'Aus';

  @override
  String get settings_chip_theme => 'Design';

  @override
  String get settings_section_appearance => 'Erscheinungsbild';

  @override
  String get settings_section_currency_region => 'Währung & Region';

  @override
  String get settings_country_currency_title => 'Land & Währung';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol  (nur Anzeige — Beträge werden nicht umgerechnet)';
  }

  @override
  String get settings_non_india_tip_active =>
      'Aktiviere für automatische Erfassung die Transaktionsbenachrichtigungen in deiner Bank-App. Buddy erkennt sie automatisch.';

  @override
  String get settings_non_india_tip_pending =>
      'Automatische Erkennung wird für dein Land schrittweise eingeführt. Erfasse Transaktionen vorerst manuell — sie aktiviert sich, sobald verfügbar.';

  @override
  String get settings_section_home_balance => 'Saldo auf Startseite';

  @override
  String get settings_home_balance_debts_title =>
      'Leihen & Verleihen einbeziehen';

  @override
  String get settings_home_balance_debts_sub_on =>
      'Schulden fließen in deinen Gesamtsaldo ein';

  @override
  String get settings_home_balance_debts_sub_off =>
      'Schulden werden separat verwaltet';

  @override
  String get settings_section_smart_tracking => 'Intelligente Erfassung';

  @override
  String get settings_smart_tracking_title => 'Bankbenachrichtigungen erfassen';

  @override
  String get settings_smart_tracking_subtitle =>
      'Eingehende Transaktionen automatisch erfassen';

  @override
  String get settings_battery_optimization_title =>
      'Akku-Optimierung deaktivieren';

  @override
  String get settings_battery_optimization_subtitle =>
      'Gewährleistet zuverlässige Erkennung im Hintergrund';

  @override
  String get settings_autostart_title => 'Autostart-Zugriff aktivieren';

  @override
  String get settings_autostart_subtitle =>
      'Erforderlich auf Vivo, Xiaomi, Oppo & Samsung';

  @override
  String get settings_snack_auto_detect_enabled =>
      'Automatische Erkennung aktiviert!';

  @override
  String get settings_snack_auto_detect_disabled =>
      'Automatische Erkennung deaktiviert';

  @override
  String settings_snack_error_toggle(String error) {
    return 'Fehler: $error';
  }

  @override
  String get settings_section_data => 'Daten';

  @override
  String get settings_clear_today_title => 'Heutige Daten löschen';

  @override
  String get settings_clear_today_subtitle =>
      'Nur heute erfasste Einträge löschen';

  @override
  String get settings_clear_today_dialog_title => 'Heutige Daten löschen?';

  @override
  String get settings_clear_today_dialog_msg =>
      'Dadurch werden alle Transaktionen von heute gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String settings_snack_deleted_today(int count) {
    return '$count Transaktion(en) von heute gelöscht';
  }

  @override
  String get settings_clear_month_title => 'Diesen Monat löschen';

  @override
  String get settings_clear_month_subtitle =>
      'In diesem Monat erfasste Einträge löschen';

  @override
  String get settings_clear_month_dialog_title =>
      'Daten dieses Monats löschen?';

  @override
  String get settings_clear_month_dialog_msg =>
      'Dadurch werden alle Transaktionen dieses Monats gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String settings_snack_deleted_month(int count) {
    return '$count Transaktion(en) aus diesem Monat gelöscht';
  }

  @override
  String get settings_clear_all_title => 'Alle Daten löschen';

  @override
  String get settings_clear_all_subtitle =>
      'Jede Transaktion dauerhaft löschen';

  @override
  String get settings_clear_all_dialog_title => 'Alle Daten löschen?';

  @override
  String get settings_clear_all_dialog_msg =>
      'Dadurch werden ALLE Transaktionen dauerhaft gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get settings_snack_all_data_cleared => 'Alle Daten gelöscht';

  @override
  String settings_undo_import_failed(String error) {
    return 'Rückgängigmachen fehlgeschlagen: $error';
  }

  @override
  String get settings_section_help_support => 'Hilfe & Support';

  @override
  String get settings_rate_play_title => 'Auf Google Play bewerten';

  @override
  String get settings_rate_play_subtitle =>
      'Teile eine Bewertung & Rezension im Play Store';

  @override
  String get settings_report_bug_title => 'Fehler melden';

  @override
  String get settings_report_bug_subtitle =>
      'Diagnosedaten direkt an Entwickler senden';

  @override
  String get settings_request_feature_title => 'Funktion vorschlagen';

  @override
  String get settings_request_feature_subtitle =>
      'Teile deine Ideen zur Verbesserung von Buddy';

  @override
  String get settings_buy_chai_title => 'Spendier dem Entwickler einen Chai ☕';

  @override
  String get settings_buy_chai_subtitle =>
      'Unterstütze die Entwicklung von Buddy';

  @override
  String get settings_privacy_policy_title => 'Datenschutzerklärung';

  @override
  String get settings_privacy_policy_subtitle =>
      'Wie Buddy deine Daten & Benachrichtigungen schützt';

  @override
  String get settings_terms_title => 'Nutzungsbedingungen';

  @override
  String get settings_terms_subtitle =>
      'Allgemeine Geschäftsbedingungen der App';

  @override
  String get settings_section_account => 'Konto';

  @override
  String get settings_save_account_title => 'Anmelden / Konto sichern';

  @override
  String get settings_save_account_subtitle =>
      'Behalte alle deine Gastdaten dauerhaft';

  @override
  String get settings_sign_out_title => 'Abmelden';

  @override
  String get settings_sign_out_subtitle => 'Sicher von deinem Konto abmelden';

  @override
  String get settings_delete_account_title => 'Konto löschen';

  @override
  String get settings_delete_account_subtitle =>
      'Konto & Cloud-Daten endgültig entfernen';

  @override
  String get settings_action_msg_wait => 'Bitte warten...';

  @override
  String get settings_action_msg_wait_moment => 'Bitte einen Moment warten...';

  @override
  String get settings_logout_dialog_title => 'Abmelden?';

  @override
  String get settings_logout_dialog_msg =>
      'Du musst dich erneut anmelden, um auf deine Daten zuzugreifen.';

  @override
  String get settings_btn_logout => 'Abmelden';

  @override
  String get settings_action_msg_logging_out => 'Abmeldung läuft...';

  @override
  String get settings_delete_account_dialog_title => 'Konto löschen?';

  @override
  String get settings_delete_account_dialog_msg =>
      'Dadurch werden dein Konto und ALLE deine Daten (Transaktionen, Kategorien, Schulden, Einstellungen) dauerhaft gelöscht. Diese Aktion kann NICHT rückgängig gemacht werden.';

  @override
  String get settings_action_msg_deleting => 'Konto wird gelöscht...';

  @override
  String get settings_snack_account_deleted => 'Konto erfolgreich gelöscht';

  @override
  String get settings_reauth_dialog_title => 'Bestätigung erforderlich';

  @override
  String get settings_reauth_dialog_msg =>
      'Google erfordert eine Identitätsprüfung, um dein Konto zu löschen. Möchtest du dich jetzt mit Google verifizieren?';

  @override
  String get settings_btn_verify_delete => 'Bestätigen & Löschen';

  @override
  String get settings_snack_deletion_cancelled => 'Kontolöschung abgebrochen.';

  @override
  String get settings_action_msg_verifying_identity =>
      'Identität wird bestätigt...';

  @override
  String get settings_snack_google_cancelled =>
      'Google-Bestätigung abgebrochen. Konto wurde nicht gelöscht.';

  @override
  String get settings_action_msg_verifying_password =>
      'Passwort wird überprüft...';

  @override
  String get settings_snack_incorrect_password =>
      'Falsches Passwort. Konto wurde nicht gelöscht.';

  @override
  String get settings_btn_cancel => 'Abbrechen';

  @override
  String get settings_btn_delete => 'Löschen';

  @override
  String get settings_btn_confirm => 'Bestätigen';

  @override
  String get settings_type_delete_title => 'Letzte Bestätigung';

  @override
  String get settings_type_delete_prefix => 'Gib ';

  @override
  String get settings_type_delete_keyword => 'DELETE';

  @override
  String get settings_type_delete_suffix =>
      ' ein, um dein Konto und alle Daten endgültig zu entfernen.';

  @override
  String get settings_type_delete_hint => 'DELETE';

  @override
  String get settings_btn_delete_forever => 'Für immer löschen';

  @override
  String get settings_password_dialog_title => 'Passwort erneut eingeben';

  @override
  String get settings_password_dialog_msg =>
      'Bitte gib dein Passwort zur Bestätigung der Kontolöschung erneut ein.';

  @override
  String get settings_password_dialog_hint => 'Passwort';

  @override
  String settings_footer_version(String version) {
    return 'Buddy $version';
  }

  @override
  String get settings_footer_tagline =>
      'Entwickelt für mühelose persönliche Finanzen';

  @override
  String get settings_export_csv => 'CSV exportieren';

  @override
  String get settings_export_csv_subtitle =>
      'Transaktionen in eine RFC-4180-CSV-Datei exportieren';

  @override
  String get csv_export_title => 'CSV exportieren';

  @override
  String get csv_export_range_all => 'Gesamter Zeitraum';

  @override
  String get csv_export_range_this_month => 'Dieser Monat';

  @override
  String get csv_export_range_custom => 'Benutzerdefinierter Zeitraum';

  @override
  String get csv_export_select_range => 'Datumsbereich wählen';

  @override
  String get csv_export_empty => 'Keine Transaktionen zum Exportieren gefunden';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Transaktionen exportiert',
      one: '1 Transaktion exportiert',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject => 'Buddy Transaktions-Export';

  @override
  String csv_export_share_text(int count) {
    return '$count Transaktionen aus Buddy exportiert';
  }

  @override
  String get csv_export_saved_title => 'In Downloads gespeichert';

  @override
  String csv_export_saved_message(String fileName) {
    return 'In Downloads als $fileName gespeichert';
  }

  @override
  String get common_share => 'Teilen';

  @override
  String get settings_import_csv => 'CSV-Datei importieren';

  @override
  String get settings_import_csv_subtitle =>
      'Transaktionen aus einer CSV-Datei importieren';

  @override
  String get csv_import_title => 'CSV importieren';

  @override
  String get csv_import_empty_file => 'Die ausgewählte Datei ist leer.';

  @override
  String get csv_excel_file_unsupported =>
      'Dies ist eine Excel-Datei. Öffne sie, wähle Speichern unter > CSV und importiere dann die CSV-Datei.';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return 'Die Datei enthält $count Zeilen. Dies überschreitet das sichere Limit von $max Zeilen.';
  }

  @override
  String get csv_import_format => 'Format';

  @override
  String get csv_import_encoding => 'Zeichenkodierung';

  @override
  String get csv_import_delimiter => 'Trennzeichen';

  @override
  String get csv_import_date_format => 'Datumsformat';

  @override
  String get csv_import_format_autodetect => 'Automatisch erkennen';

  @override
  String get csv_import_format_buddy => 'Buddy-Export';

  @override
  String get csv_import_format_other => 'Andere CSV-Datei';

  @override
  String get csv_import_format_generic => 'Andere CSV-Datei';

  @override
  String get csv_import_delimiter_comma => 'Komma (,)';

  @override
  String get csv_import_delimiter_semicolon => 'Semikolon (;)';

  @override
  String get csv_import_delimiter_tab => 'Tabulator';

  @override
  String get csv_import_delimiter_pipe => 'Pipe (|)';

  @override
  String get csv_import_date_auto => 'Automatisch';

  @override
  String get csv_import_date_day_first => 'TT/MM/JJJJ';

  @override
  String get csv_import_date_month_first => 'MM/TT/JJJJ';

  @override
  String get csv_import_encoding_utf8 => 'UTF-8';

  @override
  String get csv_import_encoding_windows1256 => 'Windows-1256 (Arabisch)';

  @override
  String get csv_import_encoding_windows1252 => 'Windows-1252 (Westeuropäisch)';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bereit',
      one: '1 bereit',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Duplikate',
      one: '1 Duplikat',
    );
    return '$_temp0';
  }

  @override
  String csv_import_errors_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fehler',
      one: '1 Fehler',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Umbuchungen übersprungen',
      one: '1 Umbuchung übersprungen',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return 'Übersprungene Duplikate ($count)';
  }

  @override
  String get csv_import_duplicates_toggle => 'Duplikate trotzdem importieren';

  @override
  String csv_import_transfers_title(int count) {
    return 'Übersprungene Umbuchungen ($count)';
  }

  @override
  String get csv_import_transfers_toggle => 'Umbuchungen trotzdem importieren';

  @override
  String csv_import_errors_title(int count) {
    return 'Zeilen mit Fehlern ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return 'Vorschau (Erste $shown von $total Zeilen)';
  }

  @override
  String get csv_import_category_mapping_title => 'Kategorie-Zuordnung';

  @override
  String get csv_import_category_mapping_button => 'Kategorien zuordnen';

  @override
  String get csv_import_category_mapping_subtitle =>
      'Quellkategorien den Buddy-Kategorien zuordnen';

  @override
  String get csv_import_column_mapping_title => 'Spalten-Zuordnung';

  @override
  String get csv_import_change_columns_button => 'Spalten ändern';

  @override
  String get csv_import_column_col_date => 'Datum';

  @override
  String get csv_import_column_col_time => 'Uhrzeit';

  @override
  String get csv_import_column_col_amount => 'Betrag';

  @override
  String get csv_import_column_col_income => 'Einnahmenbetrag';

  @override
  String get csv_import_column_col_expense => 'Ausgabenbetrag';

  @override
  String get csv_import_column_col_type => 'Typ';

  @override
  String get csv_import_column_col_category => 'Kategorie';

  @override
  String get csv_import_column_col_note => 'Notiz';

  @override
  String get csv_import_column_col_wallet => 'Wallet / Konto (ignoriert)';

  @override
  String get csv_import_column_col_currency => 'Währung (ignoriert)';

  @override
  String get csv_import_column_col_ignore => 'Ignorieren';

  @override
  String get csv_import_column_apply => 'Spaltenzuordnung anwenden';

  @override
  String get csv_import_column_required_error =>
      'Bitte wähle Datums- und Betragsspalten (oder getrennte Einnahmen/Ausgaben)';

  @override
  String csv_import_writes_count(int count) {
    return 'Durchzuführende Schreibvorgänge: $count';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Transaktionen importieren',
      one: '1 Transaktion importieren',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_preview_mode_notice =>
      'Import-Vorschaumodus (Stufe B2). Es wurden noch keine Daten geschrieben.';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return 'Diese Datei enthält $count Wallets/Konten. Alle Transaktionen werden in dein einziges Buddy-Konto importiert.';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return 'Diese Datei enthält $count Währungen. Alle Transaktionen werden in deine aktuelle Währung importiert.';
  }

  @override
  String csv_import_row_number(int number) {
    return 'Zeile $number';
  }

  @override
  String get csv_import_cat_mapping_expense_section => 'Ausgabenkategorien';

  @override
  String get csv_import_cat_mapping_income_section => 'Einnahmenkategorien';

  @override
  String csv_import_cat_create_new(String name) {
    return 'Neu erstellen: \"$name\"';
  }

  @override
  String get csv_import_cat_status_exact => 'Exakt';

  @override
  String get csv_import_cat_status_alias => 'Zugeordnet';

  @override
  String get csv_import_cat_status_unmatched => 'Nicht zugeordnet';

  @override
  String get settings_undo_import => 'Import rückgängig machen';

  @override
  String get settings_undo_import_subtitle =>
      'Kürzliche CSV-Importe zurücksetzen und importierte Transaktionen entfernen';

  @override
  String get csv_import_progress_title => 'Transaktionen werden importiert';

  @override
  String csv_import_progress_status(int completed, int total) {
    return '$completed von $total Transaktionen werden importiert...';
  }

  @override
  String get csv_import_progress_offline =>
      'Auf diesem Gerät gespeichert, wird synchronisiert, sobald online';

  @override
  String get csv_import_cancel_button => 'Abbrechen';

  @override
  String get csv_import_cancel_confirm_title => 'Import abbrechen?';

  @override
  String get csv_import_cancel_confirm_message =>
      'Bist du sicher, dass du den Import stoppen möchtest? Bereits gespeicherte Transaktionen verbleiben in deinem Konto und können rückgängig gemacht werden.';

  @override
  String get csv_import_cancel_confirm_yes => 'Import abbrechen';

  @override
  String get csv_import_cancel_confirm_no => 'Import fortsetzen';

  @override
  String get csv_import_success_title => 'Import abgeschlossen';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Transaktionen erfolgreich importiert',
      one: '1 Transaktion erfolgreich importiert',
    );
    return '$_temp0';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Transaktionen lokal gespeichert. Wird synchronisiert, sobald du online bist.',
      one:
          '1 Transaktion lokal gespeichert. Wird synchronisiert, sobald du online bist.',
    );
    return '$_temp0';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Import abgebrochen. $count Transaktionen wurden gespeichert.',
      one: 'Import abgebrochen. 1 Transaktion wurde gespeichert.',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_undo_action => 'Rückgängig';

  @override
  String get csv_import_undo_title => 'Import rückgängig machen';

  @override
  String get csv_import_undo_confirm_title =>
      'Importierte Transaktionen löschen?';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return 'Bist du sicher, dass du $count Transaktionen löschen möchtest, die am $date importiert wurden? Alle daran vorgenommenen Änderungen werden ebenfalls dauerhaft gelöscht.';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return 'Auch ungenutzte Kategorien löschen, die bei diesem Import erstellt wurden ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count importierte Transaktionen erfolgreich gelöscht',
      one: '1 importierte Transaktion erfolgreich gelöscht',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_undo_already_undone =>
      'Dieser Import wurde bereits rückgängig gemacht';

  @override
  String get csv_import_no_batches_to_undo =>
      'Keine kürzlichen Importe zum Rückgängigmachen verfügbar';

  @override
  String get csv_import_select_batch_to_undo =>
      'Import zum Rückgängigmachen auswählen';

  @override
  String get csv_import_quota_warning =>
      'Große Importe können das tägliche Firebase-Kontingent spürbar beanspruchen';

  @override
  String get common_skip => 'Überspringen';

  @override
  String get common_continue => 'Weiter';

  @override
  String get common_now => 'jetzt';

  @override
  String get common_just_now => 'Gerade eben';

  @override
  String get common_not_now => 'Nicht jetzt';

  @override
  String get auth_already_have_account => 'Hast du bereits ein Konto?  ';

  @override
  String get auth_sign_in => 'Anmelden';

  @override
  String get onboarding_step0_headline => 'Wähle deine Sprache';

  @override
  String get onboarding_step0_body =>
      'Du kannst dies jederzeit in den Einstellungen ändern.';

  @override
  String get onboarding_step1_headline =>
      'Wo bist du zu Hause?\nWähle deine Währung.';

  @override
  String get onboarding_step1_body =>
      'Auto-Erfassung und Währungssymbole werden speziell für dein Land optimiert.';

  @override
  String get onboarding_step2_headline =>
      'Deine Ausgaben\nerfassen sich von selbst.';

  @override
  String get onboarding_step2_body =>
      'Bezahle wie gewohnt mit jeder Bank oder Wallet. Buddy erkennt die Zahlungsbenachrichtigung und erfasst sie für dich.';

  @override
  String get onboarding_step3_headline =>
      'Wir lesen niemals\ndeine Einmal-Passwörter (OTPs).';

  @override
  String get onboarding_step3_body =>
      'Benachrichtigungen werden direkt auf deinem Smartphone gefiltert. Bank-OTPs und persönliche Chats werden ignoriert.';

  @override
  String onboarding_step4_headline(String symbol) {
    return 'Jedes Pro-Feature.\n${symbol}0 für immer.';
  }

  @override
  String get onboarding_step4_body =>
      'Heatmaps, Kategorie-Einblicke und Schuldenverwaltung mit Freunden sind ab dem ersten Tag freigeschaltet.';

  @override
  String get onboarding_step4_cta => 'Kostenlos starten';

  @override
  String get onboarding_footer_free_forever =>
      'Für immer kostenlos. Keine Werbung. Privat per Design.';

  @override
  String get onboarding_permission_title => 'Benachrichtigungszugriff erlauben';

  @override
  String get onboarding_permission_body =>
      'Buddy liest Zahlungsbenachrichtigungen von Banken auf deinem Smartphone, um Ausgaben automatisch zu erfassen. OTPs und persönliche Nachrichten werden ignoriert, und du kannst dies jederzeit in den Einstellungen deaktivieren.';

  @override
  String get onboarding_permission_allow => 'Erlauben & weiter';

  @override
  String get onboarding_stage_bank_alert => 'Bankbenachrichtigung';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return '$amount an $merchant via $channel gezahlt';
  }

  @override
  String get onboarding_categorized_and_logged => 'Kategorisiert und erfasst';

  @override
  String get onboarding_reading_alert => 'Benachrichtigung wird gelesen…';

  @override
  String get onboarding_filter_active_title => 'Lokaler Geräte-Filter aktiv';

  @override
  String get onboarding_filter_active_subtitle =>
      'Nur Zahlungsbenachrichtigungen werden verarbeitet. Nichts anderes.';

  @override
  String get onboarding_sample_otp_title => 'Dein Login-Code lautet 482910';

  @override
  String get onboarding_sample_otp_sub => 'OTP- und Passwort-SMS';

  @override
  String get onboarding_badge_ignored => 'IGNORIERT';

  @override
  String get onboarding_sample_chat_title =>
      'Hey, treffen wir uns zum Mittagessen?';

  @override
  String get onboarding_sample_chat_sub => 'Persönlicher Chat';

  @override
  String get onboarding_sample_bank_sub =>
      'Verifizierte Bank-Transaktionsbenachrichtigung';

  @override
  String get onboarding_badge_logged => 'ERFASST';

  @override
  String get onboarding_tab_heatmaps => 'Heatmaps';

  @override
  String get onboarding_tab_borrow_lend => 'Leihen & Verleihen';

  @override
  String get onboarding_tab_categories => 'Kategorien';

  @override
  String onboarding_heatmap_title(String month) {
    return 'Ausgaben-Heatmap für $month';
  }

  @override
  String get onboarding_heatmap_daily_avg => 'Tagesdurchschnitt';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return 'Spitze ($monthShort 5)';
  }

  @override
  String get onboarding_debt_tracker_title => 'Schulden- & Leih-Tracker';

  @override
  String get onboarding_sample_debt_sub =>
      'Verliehen • Restaurantrechnung aufgeteilt';

  @override
  String get onboarding_sample_debt_due => 'Fällig in 3 Tagen';

  @override
  String get onboarding_sample_debt_settle => '1-Tap Begleichen';

  @override
  String get onboarding_top_categories_title => 'Häufigste Ausgabenkategorien';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return '$symbol$amount gesamt';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return '$pct % der Gesamtsumme • $count Transaktionen';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return '${symbol}0 / für immer';
  }

  @override
  String get onboarding_no_subscriptions => 'Keine Abos. Keine Werbung.';

  @override
  String get onboarding_pro_unlocked =>
      'Alle Pro-Funktionen ab dem ersten Tag freigeschaltet.';

  @override
  String get onboarding_country_title =>
      'Wo bist du zu Hause?\nWähle deine Währung.';

  @override
  String get onboarding_country_search_hint =>
      'Über 195 Länder oder Währungen suchen...';

  @override
  String get onboarding_country_no_match => 'Kein passendes Land gefunden';

  @override
  String get onboarding_country_no_match_hint =>
      'Tippe oben auf \"Sonstige\" oder überprüfe die Schreibweise';

  @override
  String onboarding_country_private_badge(String symbol) {
    return '100 % Privat • Kein Bank-Login • ${symbol}0 für immer';
  }

  @override
  String get onboarding_pride_title_in =>
      'Mit Stolz für Indien abgestimmt 🇮🇳';

  @override
  String get onboarding_pride_title_ae => 'Optimiert für die VAE 🇦🇪';

  @override
  String get onboarding_pride_title_us => 'Entwickelt für die USA 🇺🇸';

  @override
  String get onboarding_pride_title_gb => 'Abgestimmt für Großbritannien 🇬🇧';

  @override
  String get onboarding_pride_title_sa =>
      'Mit Stolz für Saudi-Arabien gemacht 🇸🇦';

  @override
  String get onboarding_pride_title_ca => 'Abgestimmt für Kanada 🇨🇦';

  @override
  String get onboarding_pride_title_au => 'Optimiert für Australien 🇦🇺';

  @override
  String get onboarding_pride_title_sg => 'Abgestimmt für Singapur 🇸🇬';

  @override
  String get onboarding_pride_title_pk => 'Abgestimmt für Pakistan 🇵🇰';

  @override
  String get onboarding_pride_title_bd => 'Abgestimmt für Bangladesch 🇧🇩';

  @override
  String get onboarding_pride_title_ng => 'Abgestimmt für Nigeria 🇳🇬';

  @override
  String get onboarding_pride_title_ke => 'Abgestimmt für Kenia 🇰🇪';

  @override
  String get onboarding_pride_title_de => 'Optimiert für Deutschland 🇩🇪';

  @override
  String get onboarding_pride_title_fr => 'Optimiert für Frankreich 🇫🇷';

  @override
  String get onboarding_pride_title_jp => 'Abgestimmt für Japan 🇯🇵';

  @override
  String get onboarding_pride_title_br => 'Abgestimmt für Brasilien 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return 'Abgestimmt für $name $flag';
  }

  @override
  String get onboarding_pride_sub_in =>
      'Erkennt UPI & 40+ indische Banken automatisch in ₹ (INR)';

  @override
  String get onboarding_pride_sub_ae =>
      'Erkennt ENBD, ADCB, FAB & Karten automatisch in AED';

  @override
  String get onboarding_pride_sub_us =>
      'Erkennt Chase, BoA, Amex & Apple Pay automatisch in \$';

  @override
  String get onboarding_pride_sub_gb =>
      'Erkennt Monzo, Barclays, Revolut & Karten automatisch in £';

  @override
  String get onboarding_pride_sub_sa =>
      'Erkennt Al Rajhi, SNB, Riyad & mada automatisch in SAR';

  @override
  String get onboarding_pride_sub_ca =>
      'Erkennt RBC, TD, Scotiabank & Interac automatisch in CA\$';

  @override
  String get onboarding_pride_sub_au =>
      'Erkennt CommBank, ANZ, NAB & Karten automatisch in A\$';

  @override
  String get onboarding_pride_sub_sg =>
      'Erkennt DBS, OCBC, UOB & PayNow automatisch in S\$';

  @override
  String get onboarding_pride_sub_pk =>
      'Erkennt HBL, Meezan, Raast & JazzCash automatisch in Rs';

  @override
  String get onboarding_pride_sub_bd =>
      'Erkennt bKash, Nagad & lokale Banken automatisch in ৳';

  @override
  String get onboarding_pride_sub_ng =>
      'Erkennt GTBank, Zenith, Access & OPay automatisch in ₦';

  @override
  String get onboarding_pride_sub_ke =>
      'Erkennt M-Pesa, KCB, Equity & Karten automatisch in KSh';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return '100 % private Erfassung direkt auf dem Gerät in $symbol ($code)';
  }

  @override
  String get category_food_and_dining => 'Essen & Trinken';

  @override
  String get category_groceries => 'Lebensmittel';

  @override
  String get category_transport => 'Transport & Verkehr';

  @override
  String get category_fuel => 'Kraftstoff';

  @override
  String get category_gym_and_fitness => 'Fitness & Sport';

  @override
  String get category_medical => 'Medizin & Gesundheit';

  @override
  String get category_education => 'Bildung & Ausbildung';

  @override
  String get category_rent => 'Miete';

  @override
  String get category_bills_and_utilities => 'Rechnungen & Nebenkosten';

  @override
  String get category_recharge => 'Handyguthaben';

  @override
  String get category_coffee => 'Kaffee';

  @override
  String get category_travel => 'Reisen';

  @override
  String get category_party => 'Party & Feiern';

  @override
  String get category_gifts_and_charity => 'Geschenke & Spenden';

  @override
  String get category_subscriptions => 'Abonnements';

  @override
  String get category_local_food => 'Lokale Küche';

  @override
  String get category_wifi => 'WLAN';

  @override
  String get category_lending => 'Verleihen';

  @override
  String get category_salary => 'Gehalt';

  @override
  String get category_freelance => 'Freiberuflich';

  @override
  String get category_business => 'Geschäft';

  @override
  String get category_investment => 'Investition';

  @override
  String get category_interest => 'Zinsen';

  @override
  String get category_refund => 'Rückerstattung';

  @override
  String get category_gift => 'Geschenk';

  @override
  String get category_cashback => 'Cashback';

  @override
  String get category_rental_income => 'Mieteinnahmen';

  @override
  String get category_borrowing => 'Leihen';

  @override
  String get category_other => 'Sonstiges';

  @override
  String get type_income => 'Einnahme';

  @override
  String get type_expense => 'Ausgabe';

  @override
  String onboarding_step_indicator(int current, int total) {
    return 'Schritt $current von $total';
  }

  @override
  String get auth_sign_in_button => 'Anmelden';

  @override
  String get auth_create_account => 'Konto erstellen';

  @override
  String get auth_no_internet =>
      'Keine Internetverbindung. Bitte überprüfe dein Netzwerk.';

  @override
  String get auth_login_success => 'Erfolgreich angemeldet!';

  @override
  String get auth_google_success => 'Erfolgreich mit Google angemeldet!';

  @override
  String get auth_sign_in_cancelled => 'Anmeldung abgebrochen';

  @override
  String get auth_guest_success => 'Als Gast fortfahren';

  @override
  String get auth_enter_email_first =>
      'Gib zuerst deine E-Mail-Adresse im Feld oben ein';

  @override
  String get auth_password_reset_sent =>
      'Link zum Zurücksetzen des Passworts gesendet! Überprüfe deinen Posteingang.';

  @override
  String get auth_welcome_back => 'Willkommen zurück';

  @override
  String get auth_sign_in_subtitle => 'Melde dich bei deinem Buddy-Konto an';

  @override
  String get auth_label_email_address => 'E-MAIL-ADRESSE';

  @override
  String get auth_hint_email => 'Gib deine E-Mail-Adresse ein';

  @override
  String get auth_error_enter_email => 'Bitte gib deine E-Mail-Adresse ein';

  @override
  String get auth_error_valid_email => 'Gib eine gültige E-Mail-Adresse ein';

  @override
  String get auth_label_password => 'PASSWORT';

  @override
  String get auth_hint_password => 'Gib dein Passwort ein';

  @override
  String get auth_error_enter_password => 'Bitte gib dein Passwort ein';

  @override
  String get auth_error_password_min_length =>
      'Passwort muss mindestens 6 Zeichen lang sein';

  @override
  String get auth_forgot_password => 'Passwort vergessen?';

  @override
  String get auth_signing_in => 'Anmeldung läuft...';

  @override
  String get auth_or_continue_with => 'ODER WEITER MIT';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => 'Gast';

  @override
  String get auth_dont_have_account => 'Noch kein Konto? ';

  @override
  String get auth_signup_success => 'Konto erfolgreich erstellt!';

  @override
  String get auth_signup_subtitle => 'Starte mit müheloser Finanzübersicht';

  @override
  String get auth_label_full_name => 'VOLLSTÄNDIGER NAME';

  @override
  String get auth_hint_full_name => 'Gib deinen vollständigen Namen ein';

  @override
  String get auth_error_enter_name => 'Bitte gib deinen Namen ein';

  @override
  String get auth_error_name_min_length =>
      'Name muss mindestens 2 Zeichen lang sein';

  @override
  String get auth_hint_email_example => 'name@example.com';

  @override
  String get auth_hint_password_min => 'Mindestens 6 Zeichen';

  @override
  String get auth_error_enter_password_signup => 'Bitte gib ein Passwort ein';

  @override
  String get auth_label_confirm_password => 'PASSWORT BESTÄTIGEN';

  @override
  String get auth_hint_confirm_password => 'Passwort erneut eingeben';

  @override
  String get auth_error_confirm_password => 'Bitte bestätige dein Passwort';

  @override
  String get auth_error_passwords_do_not_match =>
      'Passwörter stimmen nicht überein';

  @override
  String get auth_creating_account => 'Konto wird erstellt...';

  @override
  String get common_or => 'ODER';

  @override
  String get auth_continue_with_google => 'Mit Google fortfahren';

  @override
  String get auth_already_have_account_prompt => 'Hast du bereits ein Konto? ';

  @override
  String get auth_explore_as_guest => 'Als Gast ohne Anmeldung erkunden';

  @override
  String get auth_password_weak => 'Schwach (mind. 8 Zeichen & Zahlen nutzen)';

  @override
  String get auth_password_good => 'Gutes Passwort';

  @override
  String get auth_password_strong => 'Starkes Passwort';

  @override
  String get auth_password_min_chars => 'Mindestens 6 Zeichen';

  @override
  String get auth_trust_encryption =>
      '256-Bit-AES-Verschlüsselung  •  Offline-First  •  Privat';

  @override
  String get auth_trust_consent =>
      'Deine Finanzdaten verlassen dein Gerät niemals ohne Zustimmung.';

  @override
  String get date_today => 'Heute';

  @override
  String get date_yesterday => 'Gestern';

  @override
  String get home_greeting_morning => 'Guten Morgen,';

  @override
  String get home_greeting_afternoon => 'Guten Tag,';

  @override
  String get home_greeting_evening => 'Guten Abend,';

  @override
  String get home_balance_label => 'Saldo';

  @override
  String get home_monthly_income_label => 'Monatliche Einnahmen';

  @override
  String get home_monthly_expenses_label => 'Monatliche Ausgaben';

  @override
  String get home_tab_balance => 'Saldo';

  @override
  String get home_tab_income => 'Einnahmen';

  @override
  String get home_tab_expense => 'Ausgaben';

  @override
  String get home_badge_net_available => 'Netto verfügbar';

  @override
  String get home_badge_deficit => 'Defizit diesen Monat';

  @override
  String get home_badge_received => 'Gesamteinnahmen diesen Monat';

  @override
  String get home_badge_spent => 'Gesamtausgaben diesen Monat';

  @override
  String get home_badge_debts_excluded => 'Schulden ausgeschlossen';

  @override
  String get home_header_recent_income => 'Letzte Einnahmen';

  @override
  String get home_header_recent_expenses => 'Letzte Ausgaben';

  @override
  String get home_header_recent_transactions => 'Letzte Transaktionen';

  @override
  String get home_header_history => 'Verlauf';

  @override
  String get home_empty_income_title => 'Keine Einnahmen';

  @override
  String get home_empty_expenses_title => 'Keine Ausgaben';

  @override
  String get home_empty_transactions_title => 'Noch keine Transaktionen';

  @override
  String get home_empty_income_sub => 'Tippe, um eine Einnahme hinzuzufügen';

  @override
  String get home_empty_expenses_sub => 'Tippe, um eine Ausgabe hinzuzufügen';

  @override
  String get home_empty_transactions_sub =>
      'Tippe, um deine erste Transaktion hinzuzufügen';

  @override
  String get home_cta_view_all_income => 'Alle Einnahmen im Verlauf anzeigen';

  @override
  String get home_cta_view_all_expenses => 'Alle Ausgaben im Verlauf anzeigen';

  @override
  String get home_cta_view_all_transactions =>
      'Alle Transaktionen im Verlauf anzeigen';

  @override
  String get home_prompt_active_snackbar =>
      'Automatische Erfassung ist aktiv! Bank- & UPI-SMS werden automatisch erfasst.';

  @override
  String get home_prompt_title => 'Automatische Erfassung aktivieren?';

  @override
  String get home_prompt_desc =>
      'Buddy kann deine Ausgaben automatisch erfassen, indem es Benachrichtigungen von Banken und Zahlungsdiensten sicher liest – ganz ohne manuelles Eintippen.';

  @override
  String get home_prompt_f1_title => 'Sofort & Mühelos';

  @override
  String get home_prompt_f1_desc =>
      'Erfasst Ausgaben automatisch aus Zahlungs-Apps & SMS';

  @override
  String get home_prompt_f2_title => '100 % Privat & Lokal auf dem Gerät';

  @override
  String get home_prompt_f2_desc =>
      'Benachrichtigungen werden ausschließlich lokal verarbeitet. Keine SMS-Daten verlassen jemals dein Gerät';

  @override
  String get home_prompt_f3_title => 'Jederzeit volle Kontrolle';

  @override
  String get home_prompt_f3_desc =>
      'Pausiere oder deaktiviere die Funktion jederzeit in den Einstellungen';

  @override
  String get home_prompt_enable_snackbar =>
      'Aktiviere \"Buddy\" in den Benachrichtigungszugriff-Einstellungen, um die Auto-Erfassung zu starten!';

  @override
  String get home_prompt_btn_turn_on => 'Auto-Erfassung aktivieren';

  @override
  String get home_prompt_btn_maybe_later => 'Vielleicht später';

  @override
  String get txn_edit_title => 'Transaktion bearbeiten';

  @override
  String get txn_new_title => 'Neue Transaktion';

  @override
  String get txn_record_expense_subtitle => 'Eine getätigte Ausgabe erfassen';

  @override
  String get txn_record_income_subtitle => 'Eine erhaltene Einnahme erfassen';

  @override
  String get txn_amount_label => 'Betrag';

  @override
  String get txn_category_label => 'Kategorie';

  @override
  String get txn_note_optional_label => 'Notiz (optional)';

  @override
  String get txn_date_label => 'Datum';

  @override
  String get txn_note_hint => 'z. B. Mittagessen mit Freunden, Einkauf...';

  @override
  String txn_view_all_categories(int count) {
    return 'Alle anzeigen ($count)';
  }

  @override
  String txn_more_count(int count) {
    return 'Mehr ($count)';
  }

  @override
  String get txn_category_selected => 'Ausgewählt';

  @override
  String get txn_more_categories => 'Weitere Kategorien';

  @override
  String txn_more_options_count(int count) {
    return '+$count weitere Optionen';
  }

  @override
  String get txn_view_all_category_options => 'Alle Kategorieoptionen anzeigen';

  @override
  String get txn_expense_categories_title => 'Ausgabenkategorien';

  @override
  String get txn_income_categories_title => 'Einnahmenkategorien';

  @override
  String txn_categories_available(int count) {
    return '$count Kategorien verfügbar';
  }

  @override
  String get txn_search_categories_hint => 'Kategorien suchen...';

  @override
  String get txn_no_categories_found => 'Keine Kategorien gefunden';

  @override
  String get txn_delete_category_title => 'Kategorie löschen?';

  @override
  String txn_delete_category_confirm(String name) {
    return 'Bist du sicher, dass du \"$name\" löschen möchtest?\n\nBestehende Transaktionen mit dieser Kategorie bleiben erhalten, aber die Kategorie wird aus deiner Liste entfernt.';
  }

  @override
  String txn_category_deleted(String name) {
    return 'Kategorie \"$name\" gelöscht';
  }

  @override
  String txn_delete_category_error(String error) {
    return 'Fehler beim Löschen der Kategorie: $error';
  }

  @override
  String get txn_update_expense => 'Ausgabe aktualisieren';

  @override
  String get txn_update_income => 'Einnahme aktualisieren';

  @override
  String get txn_save_expense => 'Ausgabe speichern';

  @override
  String get txn_save_income => 'Einnahme speichern';

  @override
  String get txn_error_enter_amount => 'Bitte gib einen Betrag ein';

  @override
  String get txn_error_valid_amount => 'Bitte gib einen gültigen Betrag ein';

  @override
  String get txn_error_select_category => 'Bitte wähle eine Kategorie';

  @override
  String get txn_updated_online => 'Transaktion aktualisiert!';

  @override
  String get txn_updated_offline =>
      'Transaktion lokal aktualisiert! (Wird synchronisiert, sobald du online bist)';

  @override
  String get txn_saved_online => 'Transaktion gespeichert!';

  @override
  String get txn_saved_offline =>
      'Transaktion lokal gespeichert! (Wird synchronisiert, sobald du online bist)';

  @override
  String get txn_save_failed =>
      'Fehler beim Speichern. Bitte versuche es erneut.';

  @override
  String get cat_create_title => 'Kategorie erstellen';

  @override
  String get cat_add_custom_expense =>
      'Benutzerdefinierte Ausgabenkategorie hinzufügen';

  @override
  String get cat_add_custom_income =>
      'Benutzerdefinierte Einnahmenkategorie hinzufügen';

  @override
  String get cat_preview_default => 'Kategorie-Vorschau';

  @override
  String get cat_expense_custom_subtitle => 'Ausgabe • Eigene Kategorie';

  @override
  String get cat_income_custom_subtitle => 'Einnahme • Eigene Kategorie';

  @override
  String get cat_preview_badge => 'VORSCHAU';

  @override
  String get cat_name_label => 'Kategoriename';

  @override
  String get cat_name_hint => 'z. B. Starbucks, Bücher, Fitnessstudio';

  @override
  String get cat_color_label => 'Kategoriefarbe';

  @override
  String get cat_choose_icon_label => 'Symbol auswählen';

  @override
  String get cat_save_button => 'Kategorie speichern';

  @override
  String cat_added_success(String name) {
    return 'Kategorie \"$name\" hinzugefügt';
  }

  @override
  String get detail_appbar_title => 'Transaktionsdetails';

  @override
  String get detail_subtitle_income => 'Einnahme • In Buddy erfasst';

  @override
  String get detail_subtitle_expense => 'Ausgabe • In Buddy erfasst';

  @override
  String get detail_badge_auto => 'Auto';

  @override
  String get detail_total_income_received => 'Gesamte Einnahmen erhalten';

  @override
  String get detail_total_amount_spent => 'Gesamtbetrag ausgegeben';

  @override
  String get detail_recorded_in_buddy => 'In Buddy erfasst';

  @override
  String get detail_meta_time_label => 'Uhrzeit';

  @override
  String get detail_meta_time_subvalue => 'Erfasst um';

  @override
  String get detail_meta_category_subvalue => 'Klassifizierung';

  @override
  String get detail_meta_id_label => 'Transaktions-ID';

  @override
  String get detail_meta_id_subvalue => 'Systemreferenz';

  @override
  String get detail_entry_source_header => 'ERFASSUNGSQUELLE';

  @override
  String get detail_source_manual_name => 'Manuelle Erfassung';

  @override
  String get detail_source_manual_sub => 'Manuell in Buddy erstellt';

  @override
  String get detail_source_manual_badge => 'Manuell';

  @override
  String get detail_source_bank_sms => 'Bank-SMS';

  @override
  String get detail_source_smart_auto => 'Intelligente Auto-Erkennung';

  @override
  String get detail_source_auto_payment => 'Automatisch erkannte Zahlung';

  @override
  String get detail_source_auto_bank_alert =>
      'Automatisch erkannte Bankbenachrichtigung';

  @override
  String get detail_source_smart_sms => 'Intelligente SMS-Erkennung';

  @override
  String get detail_source_auto_sms => 'Automatisch via SMS erkannt';

  @override
  String get detail_source_auto_generic => 'Automatisch erkannt';

  @override
  String get detail_source_auto_app => 'Automatisch erkannte App';

  @override
  String get detail_source_auto_card => 'Automatisch erkannte Karte/Zahlung';

  @override
  String get detail_notes_and_remarks => 'NOTIZEN & BEMERKUNGEN';

  @override
  String get detail_open_receipt => 'Beleg öffnen';

  @override
  String get detail_sheet_title => 'Beleg & Export';

  @override
  String get detail_sheet_subtitle => 'Digitaler PDF-Beleg bereit';

  @override
  String get detail_action_open_title => 'Dokument öffnen';

  @override
  String get detail_action_open_sub =>
      'Hochauflösenden Beleg auf deinem Gerät anzeigen';

  @override
  String get detail_action_share_title => 'PDF-Beleg teilen';

  @override
  String get detail_action_share_sub =>
      'Über WhatsApp, Mail, Telegram oder AirDrop senden';

  @override
  String get detail_action_print_title => 'Beleg drucken';

  @override
  String get detail_action_print_sub => 'An verbundenen WLAN-Drucker senden';

  @override
  String get detail_delete_title => 'Transaktion löschen?';

  @override
  String get detail_delete_confirm =>
      'Bist du sicher, dass du diese Transaktion löschen möchtest? Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String detail_pdf_error(String error) {
    return 'Fehler beim Erstellen der PDF: $error';
  }

  @override
  String get filtered_title_all => 'Alle Transaktionen';

  @override
  String get filtered_title_income => 'Einnahmen';

  @override
  String get filtered_title_expense => 'Ausgaben';

  @override
  String get filtered_toggle_today => 'Heute';

  @override
  String get filtered_toggle_this_month => 'Dieser Monat';

  @override
  String get filtered_total_label => 'Gesamt';

  @override
  String get filtered_empty_all => 'Keine Transaktionen';

  @override
  String get filtered_empty_income => 'Keine Einnahmen';

  @override
  String get filtered_empty_expense => 'Keine Ausgaben';

  @override
  String filtered_empty_for_date(String date) {
    return 'für $date';
  }

  @override
  String get stats_appbar_title => 'Statistiken';

  @override
  String get stats_pdf_no_txns =>
      'Keine Transaktionen für diesen Zeitraum gefunden';

  @override
  String get stats_report_daily => 'Tagesbericht';

  @override
  String get stats_report_weekly => 'Wochenbericht';

  @override
  String get stats_report_monthly => 'Monatsbericht';

  @override
  String get stats_report_yearly => 'Jahresbericht';

  @override
  String get stats_report_ready => 'Bericht bereit';

  @override
  String get stats_pdf_open => 'PDF öffnen';

  @override
  String get stats_pdf_share => 'PDF teilen';

  @override
  String get stats_pdf_print => 'PDF drucken';

  @override
  String get stats_picker_select_day => 'Tag auswählen';

  @override
  String get stats_picker_select_week => 'Woche auswählen';

  @override
  String get stats_picker_select_month => 'Monat auswählen';

  @override
  String get stats_picker_select_year => 'Jahr auswählen';

  @override
  String get stats_this_week => 'Diese Woche';

  @override
  String get stats_last_week => 'Letzte Woche';

  @override
  String get stats_period_day => 'Tag';

  @override
  String get stats_period_week => 'Woche';

  @override
  String get stats_period_month => 'Monat';

  @override
  String get stats_period_year => 'Jahr';

  @override
  String get stats_mode_chart => 'Diagramm';

  @override
  String get stats_mode_calendar => 'Kalender';

  @override
  String get stats_total_spent => 'Gesamtausgaben';

  @override
  String get stats_total_earned => 'Gesamteinnahmen';

  @override
  String stats_pct_of_total(String pct) {
    return '$pct % der Gesamtsumme';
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
      other: '$countString Kategorien',
      one: '1 Kategorie',
    );
    return '$_temp0';
  }

  @override
  String get stats_compare_yesterday => 'Gestern';

  @override
  String get stats_compare_last_week => 'Letzte Woche';

  @override
  String get stats_compare_last_month => 'Letzter Monat';

  @override
  String get stats_compare_last_year => 'Letztes Jahr';

  @override
  String stats_reset_filter(String name) {
    return 'Zurücksetzen: $name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '$pct % ggü. $period';
  }

  @override
  String get stats_tap_slice_to_filter => 'Tippe auf ein Segment zum Filtern';

  @override
  String get stats_no_txns_today => 'Heute keine Transaktionen erfasst';

  @override
  String stats_nothing_recorded(String range) {
    return 'Nichts erfasst für $range';
  }

  @override
  String get stats_category_breakdown => 'Kategorie-Aufschlüsselung';

  @override
  String get stats_reset => 'Zurücksetzen';

  @override
  String get stats_peak_none => 'Keine';

  @override
  String get stats_avg_txn => 'Durchschn. / Transaktion';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Transaktionen heute',
      one: '1 Transaktion heute',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => 'Monatsdurchschnitt';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString aktive Monate',
      one: '1 aktiver Monat',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => 'Tagesdurchschnitt';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString aktive Tage',
      one: '1 aktiver Tag',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => 'Höchste Ausgaben';

  @override
  String get stats_peak_income => 'Höchste Einnahmen';

  @override
  String stats_peak_label(String label) {
    return 'Spitze · $label';
  }

  @override
  String get stats_no_activity => 'Keine Aktivität';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Transaktionen',
      one: '1 Transaktion',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => 'Hier sind keine Ausgaben';

  @override
  String get stats_empty_title_income => 'Hier sind keine Einnahmen';

  @override
  String get stats_empty_sub =>
      'Nutze die Pfeile oben, um einen anderen Zeitraum anzuzeigen.';

  @override
  String get stats_no_txns_found => 'Keine Transaktionen gefunden.';

  @override
  String get debt_snack_separate_on =>
      'Separater Modus EIN: Schulden beeinflussen deinen Hauptsaldo nicht';

  @override
  String get debt_snack_separate_off =>
      'Kombinierter Modus: Schulden werden zu deinem Hauptsaldo hinzugerechnet';

  @override
  String get debt_title => 'Leihen & Verleihen';

  @override
  String get debt_subtitle =>
      'Schulden, Ausstände & Rückzahlungen mit Freunden erfassen';

  @override
  String get debt_separate_toggle => 'Separat';

  @override
  String get debt_hero_net_balance => 'Netto-Saldo';

  @override
  String get debt_hero_to_receive_lent => 'Zu erhalten (Verliehen)';

  @override
  String get debt_hero_to_pay_borrowed => 'Zu zahlen (Geliehen)';

  @override
  String get debt_hero_all_settled => 'Alles beglichen';

  @override
  String get debt_hero_you_are_owed_net => 'Dir wird netto geschuldet';

  @override
  String get debt_hero_you_owe_net => 'Du schuldest netto';

  @override
  String get debt_hero_no_pending_dues => 'Keine offenen Schulden';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ausstehend zu erhalten',
      one: '1 ausstehend zu erhalten',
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
      other: '$countString ausstehend zu zahlen',
      one: '1 ausstehend zu zahlen',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => 'Zu erhalten';

  @override
  String get debt_tab_to_pay => 'Zu zahlen';

  @override
  String get debt_sync_dialog_title => 'Schulden separat halten?';

  @override
  String get debt_sync_dialog_subtitle =>
      'Wähle, ob geliehenes & verliehenes Geld deinen Hauptsaldo beeinflusst.';

  @override
  String get debt_sync_keep_separate => 'Separat halten';

  @override
  String get debt_sync_on_desc => 'EIN: Schulden bleiben nur in diesem Tab';

  @override
  String get debt_sync_off_desc =>
      'AUS (Standard): Schulden werden mit deinem Gesamtsaldo kombiniert';

  @override
  String get debt_sync_bullet1_title => 'Wenn AUS (Standard — Kombiniert)';

  @override
  String get debt_sync_bullet1_desc =>
      'Geld, das Freunde dir schulden, wird zum Gesamtsaldo addiert. Geld, das du anderen schuldest, wird abgezogen. Beides spiegelt sich auf der Startseite und in Statistiken wider.';

  @override
  String get debt_sync_bullet2_title => 'Wenn EIN (Separat)';

  @override
  String get debt_sync_bullet2_desc =>
      'Leihen & Verleihen bleibt ausschließlich in diesem Tab. Dein Hauptsaldo und die Statistiken ignorieren diese Schulden vollständig.';

  @override
  String get debt_sync_bullet3_title => 'In deinem Konto gespeichert';

  @override
  String get debt_sync_bullet3_desc =>
      'Deine Auswahl wird bei App-Neustarts und Neuinstallationen automatisch beibehalten.';

  @override
  String get debt_sync_got_it => 'Verstanden';

  @override
  String get debt_status_all => 'Alle';

  @override
  String get debt_status_pending => 'Ausstehend';

  @override
  String get debt_status_settled => 'Beglichen';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return 'Pünktlich bezahlt ($date)';
  }

  @override
  String get debt_status_paid_on_time => 'Pünktlich bezahlt';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return '$days Tg. zu spät bezahlt ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return '$days Tg. zu spät bezahlt';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return 'Beglichen am $date';
  }

  @override
  String get debt_status_settled_alone => 'Beglichen';

  @override
  String get debt_status_due_today => 'Heute fällig!';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage überfällig',
      one: '1 Tag überfällig',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => 'Morgen fällig';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fällig in $count Tagen',
      one: 'Fällig in 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => 'Freund (Verliehen)';

  @override
  String get debt_fallback_friend_borrowed => 'Freund (Geliehen)';

  @override
  String debt_given_on_date(String date) {
    return 'Gegeben am $date';
  }

  @override
  String debt_taken_on_date(String date) {
    return 'Erhalten am $date';
  }

  @override
  String get debt_repayment_progress => 'Rückzahlungsfortschritt';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '$percent% • $paid von $total bezahlt';
  }

  @override
  String debt_repay_date(String date) {
    return 'Rückzahlung: $date';
  }

  @override
  String get debt_action_remind => 'Erinnern';

  @override
  String get debt_action_settle => 'Begleichen';

  @override
  String get debt_action_repay => 'Zurückzahlen';

  @override
  String get debt_action_reopen => 'Wiedereröffnen';

  @override
  String get debt_empty_filtered_title => 'Keine passenden Einträge';

  @override
  String get debt_empty_title => 'Noch keine Einträge für Leihen & Verleihen';

  @override
  String get debt_empty_filtered_subtitle =>
      'Versuche oben einen anderen Filter auszuwählen';

  @override
  String get debt_empty_subtitle =>
      'Verleihe Geld an Freunde oder behalte im Blick, was du schuldest.\nAutomatische Ausgaben- & Einnahmenerfassung integriert!';

  @override
  String get debt_empty_show_all => 'Alle Einträge anzeigen';

  @override
  String get debt_empty_add_first => 'Ersten Eintrag hinzufügen';

  @override
  String get debt_tab_lent => 'Verliehen';

  @override
  String get debt_tab_borrowed => 'Geliehen';

  @override
  String get debt_sheet_edit_title => 'Schuldeneintrag bearbeiten';

  @override
  String get debt_sheet_new_lent_title => 'Neuer Verleih-Eintrag';

  @override
  String get debt_sheet_new_borrow_title => 'Neuer Leih-Eintrag';

  @override
  String get debt_sheet_lent_sub => 'Geld erfassen, das du verliehen hast';

  @override
  String get debt_sheet_borrow_sub => 'Geld erfassen, das du dir geliehen hast';

  @override
  String get debt_contact_select_title => 'Kontakt auswählen';

  @override
  String get debt_contact_search_hint => 'Kontaktnamen suchen...';

  @override
  String get debt_contact_empty => 'Keine Kontakte gefunden';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fällige Einträge',
      one: '1 fälliger Eintrag',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => 'Rückzahlungsdatum';

  @override
  String get debt_date_lent => 'Verleihdatum';

  @override
  String get debt_date_borrowed => 'Leihdatum';

  @override
  String get debt_error_enter_valid_amount =>
      'Bitte gib einen gültigen Betrag ein';

  @override
  String get debt_error_enter_contact => 'Bitte gib einen Kontaktnamen ein';

  @override
  String get debt_snack_updated_offline =>
      'Eintrag lokal aktualisiert! (Wird synchronisiert, sobald du online bist)';

  @override
  String get debt_snack_saved_offline =>
      'Eintrag lokal gespeichert! (Wird synchronisiert, sobald du online bist)';

  @override
  String get debt_snack_updated => 'Eintrag aktualisiert!';

  @override
  String get debt_snack_lent_saved => 'Verleih-Eintrag gespeichert!';

  @override
  String get debt_snack_borrow_saved => 'Leih-Eintrag gespeichert!';

  @override
  String debt_snack_save_failed(String error) {
    return 'Fehler beim Speichern: $error';
  }

  @override
  String get debt_error_enter_amount => 'Betrag eingeben';

  @override
  String get debt_error_enter_valid_number => 'Gültige Zahl eingeben';

  @override
  String get debt_amount_label => 'Betrag';

  @override
  String get debt_contact_hint_lent => 'Name des Freundes oder Kontakts';

  @override
  String get debt_contact_hint_borrow => 'Name des Geldgebers oder Kontakts';

  @override
  String get debt_error_contact_required => 'Kontaktname ist erforderlich';

  @override
  String get debt_contact_recent_label => 'Kürzlich:';

  @override
  String get debt_contact_suggestions_label => 'Vorschläge:';

  @override
  String debt_contact_more_count(int count) {
    return '+$count weitere';
  }

  @override
  String get debt_timeline_title => 'Rückzahlungs-Zeitplan';

  @override
  String get debt_timeline_overdue => 'Überfällig';

  @override
  String debt_timeline_days_remaining(int days) {
    return 'Noch $days Tage';
  }

  @override
  String debt_timeline_in_days(int days) {
    return 'In $days Tagen';
  }

  @override
  String get debt_quick_3_days => '+3 Tage';

  @override
  String get debt_quick_1_week => '+1 Woche';

  @override
  String get debt_quick_2_weeks => '+2 Wochen';

  @override
  String get debt_quick_1_month => '+1 Monat';

  @override
  String get debt_urgency_flexible => 'Flexibel';

  @override
  String get debt_urgency_normal => 'Normal';

  @override
  String get debt_urgency_strict => 'Strikt';

  @override
  String get debt_note_hint => 'Notiz oder Grund (optional)';

  @override
  String get debt_remind_switch_label => 'Am Rückzahlungstag erinnern';

  @override
  String get debt_btn_update => 'Eintrag aktualisieren';

  @override
  String get debt_btn_save_lent => 'Verleih-Eintrag speichern';

  @override
  String get debt_btn_save_borrow => 'Leih-Eintrag speichern';

  @override
  String debt_reminder_subject(String amount) {
    return 'Freundliche Zahlungserinnerung ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return 'Hallo $name,\n\nich hoffe, es geht dir gut! Eine kurze freundliche Erinnerung bezüglich der am $date geliehenen $amount.\nWie besprochen war das geplante Rückzahlungsdatum am $dueDate.\n\nBitte gib mir kurz Bescheid, sobald es dir für die Überweisung passt. Vielen Dank!';
  }

  @override
  String debt_snack_share_failed(String error) {
    return 'Fehler beim Öffnen des Teilen-Dialogs: $error';
  }

  @override
  String get debt_settle_title_lent => 'Verliehenen Betrag begleichen';

  @override
  String get debt_settle_title_borrow => 'Rückzahlung erfassen';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • Verbleibend: $remaining';
  }

  @override
  String get debt_settle_prompt_lent => 'Wie viel wurde zurückgezahlt?';

  @override
  String get debt_settle_prompt_borrow => 'Wie viel zahlst du zurück?';

  @override
  String get debt_settle_full_chip => 'Vollständig';

  @override
  String get debt_settle_note_hint =>
      'Notiz (optional, z. B. Bar, Überweisung, Teil 1)';

  @override
  String get debt_settle_label_settling => 'Wird beglichen';

  @override
  String get debt_settle_label_fully_settled => '✅ Vollständig beglichen';

  @override
  String get debt_settle_label_remaining => 'Verbleibend';

  @override
  String get debt_settle_value_done => 'Erledigt!';

  @override
  String get debt_settle_record_as_income => 'Als Einnahme im Tracker erfassen';

  @override
  String get debt_settle_record_as_expense => 'Als Ausgabe im Tracker erfassen';

  @override
  String get debt_snack_fully_settled => 'Vollständig beglichen!';

  @override
  String debt_snack_partial_payment(String amount) {
    return 'Teilzahlung von $amount erfasst.';
  }

  @override
  String get debt_btn_confirm_full_settlement =>
      'Vollständige Begleichung bestätigen';

  @override
  String get debt_btn_confirm_full_repayment =>
      'Vollständige Rückzahlung bestätigen';

  @override
  String get debt_btn_record_partial_settlement => 'Teilbegleichung erfassen';

  @override
  String get debt_btn_record_partial_repayment => 'Teilrückzahlung erfassen';

  @override
  String get debt_snack_reopened => 'Eintrag als ausstehend wiedereröffnet';

  @override
  String get debt_detail_title => 'Details zum Schuldeneintrag';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • Geld verliehen';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • Geld geliehen';
  }

  @override
  String get debt_detail_direction_lent => 'Du hast verliehen (Zu erhalten)';

  @override
  String get debt_detail_direction_borrowed => 'Du hast geliehen (Zu zahlen)';

  @override
  String get debt_detail_amount_fully_settled => 'Vollständig beglichen';

  @override
  String get debt_detail_amount_remaining => 'Restbetrag';

  @override
  String get debt_detail_amount_to_receive => 'Zu erhaltender Betrag';

  @override
  String get debt_detail_amount_to_repay => 'Zurückzuzahlender Betrag';

  @override
  String debt_detail_of_original(String amount) {
    return 'von $amount';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return 'Bezahlt: $amount ($percent%)';
  }

  @override
  String get debt_detail_100_repaid => '100% zurückgezahlt';

  @override
  String debt_detail_left_amount(String amount) {
    return 'Übrig: $amount';
  }

  @override
  String get debt_detail_meta_initiated => 'Erstellt am';

  @override
  String debt_detail_repaid_on(String date) {
    return 'Zurückgezahlt am $date';
  }

  @override
  String get debt_detail_settled => 'Beglichen';

  @override
  String get debt_detail_due_today => 'Heute fällig';

  @override
  String debt_detail_days_overdue(num days) {
    return '$days Tg. überfällig';
  }

  @override
  String debt_detail_in_days(num days) {
    return 'In $days Tagen';
  }

  @override
  String get debt_detail_notif_active =>
      'Push-Erinnerung für Fälligkeitsdatum ist aktiv';

  @override
  String get debt_detail_note_label => 'Notiz';

  @override
  String debt_detail_history_title(int count) {
    return 'Rückzahlungsverlauf ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return 'Gesamt: +$amount';
  }

  @override
  String get debt_settlement_note_full => 'Vollständige Begleichung';

  @override
  String get debt_settlement_note_partial => 'Teilzahlung';

  @override
  String get debt_btn_record_settlement => 'Begleichung erfassen';

  @override
  String get debt_btn_record_repayment => 'Rückzahlung erfassen';

  @override
  String get debt_btn_send_whatsapp => 'WhatsApp-Erinnerung senden';

  @override
  String get debt_btn_reopen => 'Als offene Schuld wiedereröffnen';

  @override
  String get debt_status_due_today_caps => 'Heute fällig';

  @override
  String debt_status_overdue_days_abs(num days) {
    return 'Seit $days Tagen überfällig';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return 'Ausstehend • Fällig in $days Tagen';
  }

  @override
  String get debt_delete_dialog_title => 'Eintrag löschen?';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return 'Bist du sicher, dass du diesen Schuldeneintrag für $name ($amount) löschen möchtest?';
  }

  @override
  String get debt_delete_linked_txn =>
      'Auch zugehörige Einnahmen-/Ausgaben-Transaktion löschen';

  @override
  String get debt_snack_deleted => 'Eintrag gelöscht';

  @override
  String get offline_banner_offline => 'Du bist offline • Lokaler Modus';

  @override
  String get offline_banner_online =>
      'Wieder online • Änderungen werden synchronisiert';

  @override
  String get offline_banner_check => 'Prüfen';

  @override
  String get currency_picker_title_existing =>
      'Wähle dein Land & deine Währung';

  @override
  String get currency_picker_title_normal => 'Land & Währung';

  @override
  String get currency_picker_note_existing =>
      'Buddy unterstützt jetzt über 195 Länder! Bitte wähle dein Land, damit Finanzlogos und die automatische Erfassung deiner Landeswährung entsprechen. Bestehende Transaktionsbeträge bleiben unverändert.';

  @override
  String get currency_picker_note_normal =>
      'Das Ändern der Währung aktualisiert nur das angezeigte Symbol und die Regeln zur automatischen Erfassung. Deine bestehenden Transaktionsbeträge werden nicht umgerechnet.';

  @override
  String get currency_picker_search_hint => 'Land oder Währung suchen...';

  @override
  String get currency_picker_select_country => 'Land auswählen';

  @override
  String currency_picker_save(String flag, String code) {
    return 'Speichern — $flag $code';
  }

  @override
  String get guest_modal_saved_google =>
      'Konto mit Google gespeichert! Daten gesichert.';

  @override
  String get guest_modal_merged_success =>
      'Erfolgreich zusammengeführt! Alle Gastdaten gespeichert.';

  @override
  String get guest_modal_linked_google =>
      'Konto mit Google verknüpft! Daten gesichert.';

  @override
  String get guest_modal_merged_guest_added =>
      'Erfolgreich zusammengeführt! Gastdaten zum Konto hinzugefügt.';

  @override
  String get guest_modal_created_success =>
      'Konto erstellt! Alle deine Daten sind gesichert.';

  @override
  String get guest_modal_signed_in_merged =>
      'Angemeldet! Gasttransaktionen mit Konto zusammengeführt.';

  @override
  String get guest_modal_existing_title => 'Bestehendes Konto gefunden';

  @override
  String guest_modal_existing_msg(String email) {
    return 'Ein Konto mit $email existiert bereits. Möchtest du alle deine Gasttransaktionen mit diesem Konto zusammenführen?';
  }

  @override
  String get guest_modal_btn_merge => 'Daten zusammenführen';

  @override
  String get guest_modal_account_exists_title => 'Konto existiert bereits';

  @override
  String guest_modal_account_exists_msg(String email) {
    return 'Ein Konto für $email ist bereits registriert. Möchtest du zur Anmeldung wechseln und deine Gastdaten zusammenführen?';
  }

  @override
  String get guest_modal_btn_signin_merge => 'Anmelden & Zusammenführen';

  @override
  String get guest_modal_header_save => 'Konto speichern';

  @override
  String get guest_modal_sub_preserve =>
      'Alle deine Transaktionen dauerhaft sichern';

  @override
  String get guest_modal_sub_merge =>
      'Deine Gastdaten mit bestehendem Konto zusammenführen';

  @override
  String get guest_modal_google_save => 'Mit Google speichern';

  @override
  String get guest_modal_google_signin =>
      'Mit Google anmelden & zusammenführen';

  @override
  String get guest_modal_divider_save => 'oder mit E-Mail speichern';

  @override
  String get guest_modal_divider_signin => 'oder mit E-Mail anmelden';

  @override
  String get guest_modal_btn_save_account => 'Konto speichern';

  @override
  String get guest_modal_btn_signin_merge_data =>
      'Anmelden & Daten zusammenführen';

  @override
  String get guest_modal_loading_saving => 'Konto wird gespeichert...';

  @override
  String get guest_modal_loading_merging => 'Daten werden zusammengeführt...';

  @override
  String get guest_modal_hint_password_create =>
      'Passwort erstellen (mind. 6 Zeichen)';

  @override
  String get guest_modal_hint_password_enter => 'Dein Kontopasswort eingeben';

  @override
  String get profile_action_loading => 'Bitte warten...';

  @override
  String get profile_action_loading_moment => 'Bitte einen Moment warten...';

  @override
  String get profile_member_recent => 'Kürzlich';

  @override
  String get profile_section_appearance => 'Erscheinungsbild';

  @override
  String get profile_section_help => 'Hilfe & Support';

  @override
  String get profile_rate_playstore => 'Bewerte uns im Play Store';

  @override
  String get profile_rate_playstore_sub =>
      'Wenn dir Buddy gefällt, hinterlasse bitte eine Bewertung';

  @override
  String get profile_report_bug => 'Fehler melden';

  @override
  String get profile_request_feature => 'Funktion vorschlagen';

  @override
  String get profile_buy_chai => 'Spendier mir einen Chai';

  @override
  String get profile_privacy_policy => 'Datenschutzerklärung';

  @override
  String get profile_terms => 'Nutzungsbedingungen';

  @override
  String get profile_section_account => 'Konto';

  @override
  String get profile_signin_save => 'Anmelden / Konto sichern';

  @override
  String get profile_signin_save_sub =>
      'Behalte alle deine Gastdaten dauerhaft';

  @override
  String get profile_logout => 'Abmelden';

  @override
  String get profile_delete_account => 'Konto löschen';

  @override
  String get profile_delete_account_sub => 'Löscht deine Daten endgültig';

  @override
  String get profile_guest_banner_title => 'Sichere deine Gastdaten';

  @override
  String get profile_guest_banner_sub =>
      'Melde dich an oder erstelle ein Konto zur dauerhaften Sicherung.';

  @override
  String get profile_guest_user => 'Gastbenutzer';

  @override
  String get profile_add_name => 'Füge deinen Namen hinzu';

  @override
  String get profile_guest_signin_badge => 'Anmelden';

  @override
  String get profile_guest_tap_save =>
      'Tippe, um dich anzumelden & deine Transaktionen zu speichern';

  @override
  String profile_member_since(String date) {
    return 'Mitglied seit $date';
  }

  @override
  String get profile_balance_this_month => 'Saldo diesen Monat';

  @override
  String get profile_income_chip => 'Einnahmen';

  @override
  String get profile_expenses_chip => 'Ausgaben';

  @override
  String get profile_stat_top_category => 'Top-Kategorie';

  @override
  String get profile_stat_saved => 'Gespart';

  @override
  String get profile_stat_transactions => 'Transaktionen';

  @override
  String get profile_theme_system => 'System';

  @override
  String get profile_theme_light => 'Hell';

  @override
  String get profile_theme_dark => 'Dunkel';

  @override
  String get profile_name_updated => 'Name aktualisiert';

  @override
  String get profile_edit_name_title => 'Name bearbeiten';

  @override
  String get profile_edit_name_sub =>
      'Gib den Namen ein, der auf deinem Profil und in Berichten angezeigt werden soll.';

  @override
  String get profile_edit_name_hint => 'Dein Name';

  @override
  String get profile_btn_cancel => 'Abbrechen';

  @override
  String get profile_btn_save => 'Speichern';

  @override
  String get profile_logout_guest_title => 'Als Gast abmelden?';

  @override
  String get profile_logout_guest_msg =>
      'Alle deine Transaktionen, Kategorien und Schulden werden dauerhaft gelöscht.\n\nSichere zuerst dein Konto, damit deine Daten erhalten bleiben!';

  @override
  String get profile_logout_guest_btn_delete => 'Abmelden & Löschen';

  @override
  String get profile_logout_guest_btn_save => 'Zuerst Konto sichern';

  @override
  String get profile_logout_title => 'Abmelden?';

  @override
  String get profile_logout_msg =>
      'Du musst dich erneut anmelden, um auf deine Daten zuzugreifen.';

  @override
  String get profile_action_clearing_guest => 'Gastdaten werden gelöscht...';

  @override
  String get profile_action_logging_out => 'Abmeldung läuft...';

  @override
  String get profile_delete_title => 'Konto löschen?';

  @override
  String get profile_delete_msg =>
      'Dadurch werden dein Konto und alle deine Daten unwiderruflich gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get profile_delete_btn_confirm => 'Löschen';

  @override
  String get profile_delete_cannot_undo =>
      'Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get profile_action_deleting_account => 'Konto wird gelöscht...';

  @override
  String get profile_delete_success => 'Konto erfolgreich gelöscht';

  @override
  String get profile_verify_title => 'Bestätigung erforderlich';

  @override
  String get profile_verify_msg =>
      'Google erfordert eine Identitätsprüfung, um dein Konto zu löschen. Möchtest du dich jetzt mit Google verifizieren?';

  @override
  String get profile_verify_btn_confirm => 'Bestätigen & Löschen';

  @override
  String get profile_verify_cancelled => 'Kontolöschung abgebrochen.';

  @override
  String get profile_action_verifying_google => 'Identität wird bestätigt...';

  @override
  String get profile_verify_google_cancelled =>
      'Google-Bestätigung abgebrochen. Konto wurde nicht gelöscht.';

  @override
  String get profile_action_verifying_pwd => 'Passwort wird überprüft...';

  @override
  String get profile_verify_pwd_incorrect =>
      'Falsches Passwort. Konto wurde nicht gelöscht.';

  @override
  String get profile_final_confirm_title => 'Letzte Bestätigung';

  @override
  String get profile_final_confirm_prefix => 'Bitte gib unten ';

  @override
  String get profile_final_confirm_keyword => 'DELETE';

  @override
  String get profile_final_confirm_suffix =>
      ' ein, um dein Konto und alle Daten endgültig zu löschen.';

  @override
  String get profile_final_confirm_btn => 'Alles löschen';

  @override
  String get profile_pwd_confirm_title => 'Passwort bestätigen';

  @override
  String get profile_pwd_confirm_msg =>
      'Bitte gib dein Kontopasswort ein, um die endgültige Löschung zu autorisieren.';

  @override
  String get profile_pwd_confirm_hint => 'Dein Passwort';

  @override
  String get profile_pwd_confirm_btn => 'Konto löschen';

  @override
  String profile_snack_error(String error) {
    return 'Fehler: $error';
  }

  @override
  String get feedback_err_play_store =>
      'Google Play Store konnte nicht geöffnet werden';

  @override
  String feedback_info_email_copied(String email) {
    return 'Keine E-Mail-App gefunden. Entwickler-E-Mail ($email) in die Zwischenablage kopiert!';
  }

  @override
  String support_snack_copied(String url) {
    return 'Support-Link in Zwischenablage kopiert: $url';
  }

  @override
  String get support_prompt_title => 'Gefällt dir Buddy? ☕';

  @override
  String get support_prompt_msg =>
      'Du erfasst deine Ausgaben mit Buddy schon seit über einem Monat! 💛\n\nBuddy ist komplett kostenlos und werbefrei. Wenn es dein Finanzleben einfacher gemacht hat, lade den Entwickler gerne auf einen Chai ein, um die Weiterentwicklung der App zu unterstützen!';

  @override
  String get support_prompt_btn_chai => 'Spendier mir einen Chai ☕';

  @override
  String get support_prompt_btn_rate => 'App bewerten / Feedback senden';

  @override
  String get support_prompt_btn_later => 'Vielleicht später';

  @override
  String legal_err_cannot_open(String label) {
    return '$label konnte nicht geöffnet werden';
  }

  @override
  String legal_err_opening(String label, String error) {
    return 'Fehler beim Öffnen von $label: $error';
  }

  @override
  String get nav_home => 'Home';

  @override
  String get nav_stats => 'Statistiken';

  @override
  String get nav_debts => 'Schulden';

  @override
  String get nav_profile => 'Profil';

  @override
  String csv_import_err_prefix(String error) {
    return 'Importfehler: $error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return 'Import fehlgeschlagen: $message';
  }

  @override
  String get csv_import_btn_keep_saved => 'Gespeichert behalten';

  @override
  String get csv_import_btn_undo_now => 'Jetzt rückgängig machen';

  @override
  String csv_import_undo_failed(String error) {
    return 'Rückgängigmachen fehlgeschlagen: $error';
  }

  @override
  String get csv_import_no_categories_type =>
      'Keine Kategorien für diesen Typ gefunden';

  @override
  String get settings_btn_enable => 'Aktivieren';

  @override
  String get notif_action_yes => '✅ Ja, hinzufügen';

  @override
  String get notif_action_no => '❌ Nein, ignorieren';

  @override
  String notif_duplicate_big_text(int count) {
    return '$count ähnliche Transaktion(en) in den letzten 24 Stunden gefunden.\n\nTippe auf \"Ja\", um diese Transaktion hinzuzufügen, oder auf \"Nein\", um sie zu ignorieren.';
  }

  @override
  String get notif_duplicate_big_title => '⚠️ Mögliches Duplikat';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ Doppelte Transaktion?';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) - $count ähnliche gefunden';
  }

  @override
  String get notif_added_big_text =>
      'Deine Transaktion wurde automatisch zu deiner Ausgabenübersicht hinzugefügt.';

  @override
  String get notif_added_title => '✅ Transaktion hinzugefügt';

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
    return '📅 Bald fällig: $person schuldet $amount';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 Bald fällig: Du schuldest $person $amount';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return '$person soll in 2 Tagen $amount zurückzahlen. Du kannst eine Erinnerung senden!';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return 'Deine Rückzahlung von $amount an $person ist in 2 Tagen fällig. Bitte einplanen!';
  }

  @override
  String get notif_debt_advance_summary => 'Fällig in 2 Tagen';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 Rückzahlung heute fällig: $person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 Rückzahlung heute fällig: $person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return '$person soll heute $amount zurückzahlen. Tippe für Details!';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return 'Heute steht deine Rückzahlung von $amount an $person an.';
  }

  @override
  String get notif_debt_due_summary_lend =>
      'Rückzahlung durch Schuldner fällig';

  @override
  String get notif_debt_due_summary_borrow => 'Rückzahlung an Gläubiger fällig';

  @override
  String csv_export_err_prefix(String error) {
    return 'Exportfehler: $error';
  }

  @override
  String get settings_snack_enable_buddy =>
      'Aktiviere \"Buddy\" in den Benachrichtigungszugriff-Einstellungen und kehre zurück';

  @override
  String get pdf_receipt_income => 'EINNAHMENBELEG';

  @override
  String get pdf_receipt_expense => 'AUSGABENBELEG';

  @override
  String pdf_receipt_number(String shortId) {
    return 'BELEG #$shortId';
  }

  @override
  String get pdf_receipt_total_income => 'GESAMTE EINNAHMEN';

  @override
  String get pdf_receipt_total_expense => 'GESAMTBETRAG BEZAHLT';

  @override
  String get pdf_receipt_verified => '[OK] In Buddy verifiziert & erfasst';

  @override
  String get pdf_receipt_specs => 'TRANSAKTIONSDETAILS';

  @override
  String get pdf_col_category => 'Kategorie';

  @override
  String get pdf_col_type => 'Transaktionstyp';

  @override
  String get pdf_col_date => 'Erfassungsdatum';

  @override
  String get pdf_col_time => 'Erfassungszeit';

  @override
  String get pdf_col_entry_method => 'Erfassungsmethode';

  @override
  String get pdf_col_reference => 'Interne Referenz';

  @override
  String get pdf_notes_remarks => 'NOTIZEN & BEMERKUNGEN';

  @override
  String get pdf_kpi_total_income => 'GESAMTEINNAHMEN';

  @override
  String get pdf_kpi_total_expense => 'GESAMTAUSGABEN';

  @override
  String get pdf_kpi_net_balance => 'NETTO-SALDO';

  @override
  String get pdf_kpi_savings_rate => 'SPARQUOTE';

  @override
  String pdf_itemized_log(int count) {
    return 'AUFGESTELLES TRANSAKTIONSPROTOKOLL ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return 'Seite $page von $total';
  }

  @override
  String get lang_picker_footer_note =>
      'Einige Übersetzungen sind maschinell unterstützt.';

  @override
  String get nav_home_short => 'Home';

  @override
  String get nav_stats_short => 'Statistik';

  @override
  String get nav_debts_short => 'Schulden';

  @override
  String get nav_profile_short => 'Profil';

  @override
  String get home_tab_balance_short => 'Saldo';

  @override
  String get home_tab_income_short => 'Einnahmen';

  @override
  String get home_tab_expense_short => 'Ausgaben';

  @override
  String get type_income_short => 'Einnahmen';

  @override
  String get type_expense_short => 'Ausgaben';

  @override
  String get debt_tab_to_receive_short => 'Forderungen';

  @override
  String get debt_tab_to_pay_short => 'Verbindlichk.';

  @override
  String get debt_tab_lent_short => 'Verliehen';

  @override
  String get debt_tab_borrowed_short => 'Geliehen';

  @override
  String get debt_status_all_short => 'Alle';

  @override
  String get debt_status_pending_short => 'Offen';

  @override
  String get debt_status_settled_short => 'Erledigt';

  @override
  String get debt_urgency_flexible_short => 'Flexibel';

  @override
  String get debt_urgency_normal_short => 'Normal';

  @override
  String get debt_urgency_strict_short => 'Dringend';

  @override
  String get common_save_short => 'Speichern';

  @override
  String get common_cancel_short => 'Abbrechen';

  @override
  String get common_done_short => 'Fertig';

  @override
  String get txn_save_expense_short => 'Ausgabe sparen';

  @override
  String get txn_save_income_short => 'Einnahme sparen';

  @override
  String get cat_save_button_short => 'Kategorie sp.';

  @override
  String get debt_btn_save_lent_short => 'Verliehen sp.';

  @override
  String get debt_btn_save_borrow_short => 'Geliehen sp.';

  @override
  String get debt_btn_record_settlement_short => 'Abgleich sp.';

  @override
  String get guest_modal_google_save_short => 'Mit Google sp.';

  @override
  String get guest_modal_btn_save_account_short => 'Konto sichern';

  @override
  String get filtered_toggle_today_short => 'Heute';

  @override
  String get filtered_toggle_this_month_short => 'Dieser Monat';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return '$total Zeilen gelesen: $ready bereit, $duplicates Duplikate, $errors Fehler, $skipped übersprungen';
  }

  @override
  String get csv_import_reconciliation_tap_hint =>
      'Tippen für übersprungene Zeilen und Gründe';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return 'Übersprungene Zeilen ($count)';
  }

  @override
  String get csv_import_skipped_blank => 'Leere Zeile';

  @override
  String get csv_import_skipped_summary => 'Summen- oder Abschlusszeile';

  @override
  String get csv_import_skipped_header => 'Wiederholte Kopfzeile';

  @override
  String get csv_import_skipped_preamble => 'Kontoauszug-Kopfzeile';

  @override
  String get csv_import_skipped_transfer =>
      'Umbuchung (standardmäßig ausgeschlossen)';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Zeilen hatten keine Kategorie und werden als Other importiert',
      one: '1 Zeile hatte keine Kategorie und wird als Other importiert',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button => 'Abgelehnte Zeilen speichern';

  @override
  String get csv_import_save_rejected_button_short => 'Abgelehnte speichern';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return '$count abgelehnte Zeilen in Downloads als $fileName gespeichert';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return 'Diese $count Zeilen als Ausgabe behandeln';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return '$count als Ausgabe';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return 'Diese $count Zeilen als Einnahme behandeln';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return '$count als Einnahme';
  }

  @override
  String get csv_import_no_transactions_found =>
      'Keine Transaktionen in dieser Datei gefunden.';

  @override
  String get csv_import_unclosed_quote_banner =>
      'Mögliches nicht geschlossenes Anführungszeichen erkannt. Prüfen Sie vor dem Import die Fehlerliste.';

  @override
  String get csv_import_intro_title => 'Transaktionen importieren';

  @override
  String get csv_import_intro_body =>
      'Funktioniert mit jeder Bank-/App-CSV oder einem Buddy-Export. Excel-Dateien bitte zuerst als CSV speichern.';

  @override
  String get csv_import_choose_file_btn => 'Datei auswählen';

  @override
  String get csv_import_download_sample_btn => 'Beispieldatei herunterladen';

  @override
  String csv_import_sample_saved(String fileName) {
    return 'Beispieldatei als $fileName gespeichert';
  }

  @override
  String get csv_import_reading_file => 'Datei wird gelesen…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Transaktionen gefunden',
      one: '1 Transaktion gefunden',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => 'Bereit';

  @override
  String get csv_import_status_attention => 'Prüfung nötig';

  @override
  String get csv_import_status_attention_short => 'Prüfen';

  @override
  String get csv_import_status_skipped => 'Übersprungen';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return 'Erkannt: $delimiter, $dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => 'Kommagetrennt';

  @override
  String get csv_import_delimiter_word_semicolon => 'Semikolongetrennt';

  @override
  String get csv_import_delimiter_word_tab => 'Tabulatorgetrennt';

  @override
  String get csv_import_delimiter_word_pipe => 'Pipe-getrennt';

  @override
  String get csv_import_date_word_dmy => 'Tag/Monat/Jahr';

  @override
  String get csv_import_date_word_mdy => 'Monat/Tag/Jahr';

  @override
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  ) {
    return '$sample wird als $currentDate gelesen. Zu $alternateDate wechseln?';
  }

  @override
  String get csv_import_switch_btn => 'Wechseln';

  @override
  String get csv_import_keep_btn => 'Beibehalten';

  @override
  String get csv_import_encoding_tie_question =>
      'Zeichensatz mehrdeutig. Bitte lesbare Variante wählen:';

  @override
  String get csv_import_match_title => 'Spalten zuordnen';

  @override
  String get csv_import_match_subtitle =>
      'Wähle aus, was jede Spalte in deiner Datei enthält.';

  @override
  String get csv_import_match_continue => 'Weiter zur Übersicht';

  @override
  String csv_import_sample_values_label(String examples) {
    return 'Beispiele: $examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return 'Das ist $role';
  }

  @override
  String get csv_import_preview_top_title => 'Transaktionsvorschau';

  @override
  String get csv_import_see_all => 'Alle ansehen';

  @override
  String get csv_import_filter_all => 'Alle';

  @override
  String get csv_import_zero_disabled_reason =>
      'Keine bereiten Transaktionen zum Import';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neue Kategorien werden erstellt',
      one: '1 neue Kategorie wird erstellt',
      zero: 'Alle Kategorien zugeordnet',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other => 'Alle offenen in „Sonstiges“';

  @override
  String get csv_import_put_all_other_short => 'In Sonstiges';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bereits in Buddy (übersprungen)',
      one: '1 bereits in Buddy (übersprungen)',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => 'Transaktionen ansehen';

  @override
  String get csv_import_overflow_not_right => 'Stimmt etwas nicht?';

  @override
  String get csv_import_advanced_title => 'Erweiterte Optionen';

  @override
  String get csv_import_fix_everything => 'Alles Mögliche korrigieren';

  @override
  String get csv_import_fix_everything_short => 'Alles beheben';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: '$fixed Probleme behoben',
      one: '1 Problem behoben',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zeilen mit unbekanntem Typ',
      one: '1 Zeile mit unbekanntem Typ',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc =>
      'Wähle Ausgabe, Einnahme oder Überspringen.';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einnahmen mit negativem Betrag',
      one: '1 Einnahme mit negativem Betrag',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc =>
      'Negative Einnahmen sind meist Ausgaben oder Rückbuchungen.';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zeilen ohne gültiges Datum',
      one: '1 Zeile ohne gültiges Datum',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc =>
      'Datum wählen, vorheriges Datum übernehmen oder überspringen.';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zeilen mit ungültigem oder 0-Betrag',
      one: '1 Zeile mit ungültigem Betrag',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc =>
      'Beträge werden nicht geraten. Tippe zum Bearbeiten oder Überspringen.';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zeilen mit zusätzlichen Spalten',
      one: '1 Zeile mit zusätzlichen Spalten',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc =>
      'Meist verursacht durch Kommas innerhalb einer Notiz.';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zeilen mit offenem Anführungszeichen',
      one: '1 Zeile mit offenem Anführungszeichen',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc =>
      'Ein fehlendes Anführungszeichen kann mehrere Zeilen verschmelzen.';

  @override
  String get csv_import_action_expense => 'Ausgabe';

  @override
  String get csv_import_action_income => 'Einnahme';

  @override
  String get csv_import_action_skip_these => 'Überspringen';

  @override
  String get csv_import_action_treat_expense => 'Als Ausgabe behandeln';

  @override
  String get csv_import_action_pick_date => 'Datum für alle wählen';

  @override
  String get csv_import_action_prev_date => 'Vorheriges Datum nutzen';

  @override
  String get csv_import_action_merge_note => 'Zusatztext in Notiz einfügen';

  @override
  String get csv_import_action_skip_damaged => 'Defekten Teil überspringen';

  @override
  String get csv_import_action_cancel_file => 'Abbrechen & Datei korrigieren';

  @override
  String get csv_import_action_keep_skipped => 'Übersprungen lassen';

  @override
  String get csv_import_action_as_expense => 'Als Ausgabe importieren';

  @override
  String get csv_import_action_as_income => 'Als Einnahme importieren';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kleine Anpassungen',
      one: '1 kleine Anpassung',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nicht-Transaktionszeilen ignoriert',
      one: '1 Nicht-Transaktionszeile ignoriert',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => 'Zeile bearbeiten';

  @override
  String get csv_import_edit_save_include => 'Speichern & einbeziehen';

  @override
  String get csv_import_edit_amount_error => 'Betrag größer als 0 eingeben';

  @override
  String get csv_import_sample_rows_hint =>
      'Zum Bearbeiten auf eine Zeile tippen';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Letzter Import: $count Transaktionen am $date',
      one: 'Letzter Import: 1 Transaktion am $date',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Änderungen warten auf Sync',
      one: '1 Änderung wartet auf Sync',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count ausstehend';
  }

  @override
  String get auth_pending_sync_title => 'Nicht synchronisierte Änderungen';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Änderungen wurden noch nicht synchronisiert. Durch Abmelden können sie verloren gehen.',
      one:
          '1 Änderung wurde noch nicht synchronisiert. Durch Abmelden kann sie verloren gehen.',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => 'Warten';

  @override
  String get auth_pending_sync_sign_out_anyway => 'Trotzdem abmelden';

  @override
  String get auth_pending_sync_delete_anyway => 'Trotzdem fortfahren';

  @override
  String get draft_restored_hint => 'Entwurf wiederhergestellt';

  @override
  String get draft_discard_btn => 'Verwerfen';

  @override
  String import_interrupted_title(int saved, int total) {
    return 'Import unterbrochen: $saved von $total gespeichert';
  }

  @override
  String get import_interrupted_continue => 'Fortsetzen';

  @override
  String get import_interrupted_undo => 'Rückgängig';

  @override
  String get import_interrupted_keep => 'Gespeichertes behalten';

  @override
  String get import_limit_disabled_msg =>
      'CSV-Import ist vorübergehend nicht verfügbar. Bitte versuche es später erneut.';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return 'Bitte warte ${seconds}s vor dem nächsten Import.';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return 'Das heutige Importlimit ($used/$limit Zeilen) ist erreicht. Zeilen als ausstehenden Import für morgen speichern?';
  }

  @override
  String get import_limit_over_cap_title => 'Großen Import aufteilen';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return 'Aktuell können nur $allowed von $total Zeilen importiert werden ($used/$dailyCap heute genutzt). $allowed jetzt importieren und $remaining vormerken?';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return 'Jetzt $count importieren';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return 'Vormerken ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return 'Heutiges Importkontingent: $remaining von $limit übrig';
  }

  @override
  String settings_pending_import_title(int count) {
    return 'Ausstehender CSV-Import ($count)';
  }

  @override
  String get settings_pending_import_subtitle =>
      'Tippen zum Fortsetzen oder Verwerfen';

  @override
  String get settings_pending_import_resume => 'Import fortsetzen';

  @override
  String get settings_pending_import_discard => 'Verwerfen';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return 'Bitte warte ${seconds}s vor dem nächsten Export.';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return '$deleted Einträge entfernt ($remaining konnten nicht gelöscht werden — zum Wiederholen erneut auf Rückgängig tippen).';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return 'Cloud-Schreiblimit erreicht. $saved gespeichert; übrige Zeilen bleiben lokal sicher gespeichert.';
  }

  @override
  String get windowed_loading_older_transactions =>
      'Ältere Transaktionen werden geladen...';

  @override
  String get windowed_load_older_error =>
      'Ältere Transaktionen konnten nicht geladen werden.';

  @override
  String get windowed_retry_btn => 'Erneut versuchen';

  @override
  String get windowed_search_older_btn => 'Ältere Transaktionen durchsuchen';

  @override
  String get windowed_search_older_desc =>
      'Transaktionen vor dem aktuellen Zeitraum laden.';

  @override
  String get windowed_full_export_warn_title => 'Gesamten Verlauf exportieren?';

  @override
  String get windowed_full_export_warn_body =>
      'Ältere Transaktionen außerhalb des aktuellen Zeitraums werden einmalig geladen und auf diesem Gerät zwischengespeichert.';

  @override
  String get windowed_full_export_confirm_btn => 'Alle exportieren';
}
