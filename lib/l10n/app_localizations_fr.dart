// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => 'Enregistrer';

  @override
  String get common_cancel => 'Annuler';

  @override
  String get common_delete => 'Supprimer';

  @override
  String get common_edit => 'Modifier';

  @override
  String get common_done => 'Terminé';

  @override
  String get common_ok => 'OK';

  @override
  String get common_close => 'Fermer';

  @override
  String get common_add => 'Ajouter';

  @override
  String get common_back => 'Retour';

  @override
  String get common_loading => 'Chargement…';

  @override
  String get common_error => 'Une erreur s\'est produite. Veuillez réessayer.';

  @override
  String get common_retry => 'Réessayer';

  @override
  String get common_confirm => 'Confirmer';

  @override
  String get lang_picker_title => 'Choisissez votre langue';

  @override
  String get lang_picker_subtitle =>
      'Vous pouvez modifier cela à tout moment dans les Paramètres.';

  @override
  String get lang_picker_continue => 'Continuer';

  @override
  String get settings_language => 'Langue';

  @override
  String get settings_language_subtitle =>
      'Sélectionner la langue d\'affichage de l\'application';

  @override
  String get settings_title => 'Paramètres';

  @override
  String get settings_subtitle => 'Personnalisez Buddy selon vos besoins';

  @override
  String get settings_chip_autodetect => 'Détection auto';

  @override
  String get settings_chip_on => 'Activé';

  @override
  String get settings_chip_off => 'Désactivé';

  @override
  String get settings_chip_theme => 'Thème';

  @override
  String get settings_section_appearance => 'Apparence';

  @override
  String get settings_section_currency_region => 'Devise et région';

  @override
  String get settings_country_currency_title => 'Pays et devise';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol  (affichage uniquement — montants non convertis)';
  }

  @override
  String get settings_non_india_tip_active =>
      'Pour le suivi automatique, activez les alertes de transaction dans votre application bancaire. Buddy les détectera automatiquement.';

  @override
  String get settings_non_india_tip_pending =>
      'La détection automatique est déployée progressivement dans votre pays. Ajoutez vos transactions manuellement pour l\'instant — elle s\'activera dès qu\'elle sera prête.';

  @override
  String get settings_section_home_balance => 'Solde de l\'écran d\'accueil';

  @override
  String get settings_home_balance_debts_title => 'Inclure prêts et emprunts';

  @override
  String get settings_home_balance_debts_sub_on =>
      'Les dettes sont prises en compte dans votre solde';

  @override
  String get settings_home_balance_debts_sub_off =>
      'Les dettes sont suivies séparément';

  @override
  String get settings_section_smart_tracking => 'Suivi intelligent';

  @override
  String get settings_smart_tracking_title =>
      'Suivre les notifications bancaires';

  @override
  String get settings_smart_tracking_subtitle =>
      'Enregistrer automatiquement les transactions entrantes';

  @override
  String get settings_battery_optimization_title =>
      'Désactiver l\'optimisation de la batterie';

  @override
  String get settings_battery_optimization_subtitle =>
      'Maintient une détection fiable en arrière-plan';

  @override
  String get settings_autostart_title => 'Activer le démarrage automatique';

  @override
  String get settings_autostart_subtitle =>
      'Requis sur Vivo, Xiaomi, Oppo et Samsung';

  @override
  String get settings_snack_auto_detect_enabled =>
      'Détection automatique activée !';

  @override
  String get settings_snack_auto_detect_disabled =>
      'Détection automatique désactivée';

  @override
  String settings_snack_error_toggle(String error) {
    return 'Erreur : $error';
  }

  @override
  String get settings_section_data => 'Données';

  @override
  String get settings_clear_today_title =>
      'Effacer les données d\'aujourd\'hui';

  @override
  String get settings_clear_today_subtitle =>
      'Supprimer uniquement les enregistrements saisis aujourd\'hui';

  @override
  String get settings_clear_today_dialog_title =>
      'Effacer les données d\'aujourd\'hui ?';

  @override
  String get settings_clear_today_dialog_msg =>
      'Toutes les transactions d\'aujourd\'hui seront supprimées. Cette action est irréversible.';

  @override
  String settings_snack_deleted_today(int count) {
    return '$count transaction(s) supprimée(s) d\'aujourd\'hui';
  }

  @override
  String get settings_clear_month_title => 'Effacer ce mois-ci';

  @override
  String get settings_clear_month_subtitle =>
      'Supprimer les enregistrements saisis ce mois-ci';

  @override
  String get settings_clear_month_dialog_title =>
      'Effacer les données de ce mois-ci ?';

  @override
  String get settings_clear_month_dialog_msg =>
      'Toutes les transactions de ce mois-ci seront supprimées. Cette action est irréversible.';

  @override
  String settings_snack_deleted_month(int count) {
    return '$count transaction(s) supprimée(s) de ce mois-ci';
  }

  @override
  String get settings_clear_all_title => 'Effacer toutes les données';

  @override
  String get settings_clear_all_subtitle =>
      'Supprimer définitivement chaque transaction';

  @override
  String get settings_clear_all_dialog_title => 'Effacer toutes les données ?';

  @override
  String get settings_clear_all_dialog_msg =>
      'Toutes les transactions seront définitivement supprimées. Cette action est irréversible.';

  @override
  String get settings_snack_all_data_cleared =>
      'Toutes les données ont été effacées';

  @override
  String settings_undo_import_failed(String error) {
    return 'Échec de l\'annulation : $error';
  }

  @override
  String get settings_section_help_support => 'Aide et support';

  @override
  String get settings_rate_play_title => 'Noter sur Google Play';

  @override
  String get settings_rate_play_subtitle =>
      'Laisser un avis et une note sur le Play Store';

  @override
  String get settings_report_bug_title => 'Signaler un bug';

  @override
  String get settings_report_bug_subtitle =>
      'Envoyer un diagnostic directement au développeur';

  @override
  String get settings_request_feature_title => 'Suggérer une fonctionnalité';

  @override
  String get settings_request_feature_subtitle =>
      'Partagez vos idées pour améliorer Buddy';

  @override
  String get settings_buy_chai_title => 'Offrir un café au développeur ☕';

  @override
  String get settings_buy_chai_subtitle => 'Soutenir le développement de Buddy';

  @override
  String get settings_privacy_policy_title => 'Politique de confidentialité';

  @override
  String get settings_privacy_policy_subtitle =>
      'Comment Buddy protège vos données et notifications';

  @override
  String get settings_terms_title => 'Conditions d\'utilisation';

  @override
  String get settings_terms_subtitle =>
      'Conditions générales de l\'application';

  @override
  String get settings_section_account => 'Compte';

  @override
  String get settings_save_account_title =>
      'Se connecter / Enregistrer le compte';

  @override
  String get settings_save_account_subtitle =>
      'Conservez toutes vos données invité de façon permanente';

  @override
  String get settings_sign_out_title => 'Se déconnecter';

  @override
  String get settings_sign_out_subtitle =>
      'Déconnectez-vous de votre compte en toute sécurité';

  @override
  String get settings_delete_account_title => 'Supprimer le compte';

  @override
  String get settings_delete_account_subtitle =>
      'Supprimer définitivement votre compte et les données cloud';

  @override
  String get settings_action_msg_wait => 'Veuillez patienter...';

  @override
  String get settings_action_msg_wait_moment =>
      'Veuillez patienter un instant...';

  @override
  String get settings_logout_dialog_title => 'Se déconnecter ?';

  @override
  String get settings_logout_dialog_msg =>
      'Vous devrez vous reconnecter pour accéder à vos données.';

  @override
  String get settings_btn_logout => 'Se déconnecter';

  @override
  String get settings_action_msg_logging_out => 'Déconnexion en cours...';

  @override
  String get settings_delete_account_dialog_title => 'Supprimer le compte ?';

  @override
  String get settings_delete_account_dialog_msg =>
      'Cette action supprimera définitivement votre compte et TOUTES vos données (transactions, catégories, dettes, paramètres). Cette action est IRRÉVERSIBLE.';

  @override
  String get settings_action_msg_deleting =>
      'Suppression du compte en cours...';

  @override
  String get settings_snack_account_deleted => 'Compte supprimé avec succès';

  @override
  String get settings_reauth_dialog_title => 'Vérification requise';

  @override
  String get settings_reauth_dialog_msg =>
      'Google requiert une vérification d\'identité pour supprimer votre compte. Souhaitez-vous vous authentifier avec Google maintenant ?';

  @override
  String get settings_btn_verify_delete => 'Vérifier et supprimer';

  @override
  String get settings_snack_deletion_cancelled =>
      'Suppression du compte annulée.';

  @override
  String get settings_action_msg_verifying_identity =>
      'Vérification de l\'identité en cours...';

  @override
  String get settings_snack_google_cancelled =>
      'Vérification Google annulée. Le compte n\'a pas été supprimé.';

  @override
  String get settings_action_msg_verifying_password =>
      'Vérification du mot de passe en cours...';

  @override
  String get settings_snack_incorrect_password =>
      'Mot de passe incorrect. Le compte n\'a pas été supprimé.';

  @override
  String get settings_btn_cancel => 'Annuler';

  @override
  String get settings_btn_delete => 'Supprimer';

  @override
  String get settings_btn_confirm => 'Confirmer';

  @override
  String get settings_type_delete_title => 'Confirmation finale';

  @override
  String get settings_type_delete_prefix => 'Tapez ';

  @override
  String get settings_type_delete_keyword => 'DELETE';

  @override
  String get settings_type_delete_suffix =>
      ' pour supprimer définitivement votre compte et toutes ses données.';

  @override
  String get settings_type_delete_hint => 'DELETE';

  @override
  String get settings_btn_delete_forever => 'Supprimer définitivement';

  @override
  String get settings_password_dialog_title => 'Ressaisir le mot de passe';

  @override
  String get settings_password_dialog_msg =>
      'Pour votre sécurité, veuillez ressaisir votre mot de passe afin de confirmer la suppression du compte.';

  @override
  String get settings_password_dialog_hint => 'Mot de passe';

  @override
  String settings_footer_version(String version) {
    return 'Buddy $version';
  }

  @override
  String get settings_footer_tagline =>
      'Conçu pour une gestion financière sans effort';

  @override
  String get settings_export_csv => 'Exporter en CSV';

  @override
  String get settings_export_csv_subtitle =>
      'Exporter les transactions dans un fichier CSV RFC-4180';

  @override
  String get csv_export_title => 'Exporter en CSV';

  @override
  String get csv_export_range_all => 'Tout l\'historique';

  @override
  String get csv_export_range_this_month => 'Ce mois-ci';

  @override
  String get csv_export_range_custom => 'Période personnalisée';

  @override
  String get csv_export_select_range => 'Sélectionner la période';

  @override
  String get csv_export_empty => 'Aucune transaction trouvée à exporter';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions exportées',
      one: '1 transaction exportée',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject => 'Exportation des transactions Buddy';

  @override
  String csv_export_share_text(int count) {
    return '$count transactions exportées depuis Buddy';
  }

  @override
  String get csv_export_saved_title => 'Enregistré dans Téléchargements';

  @override
  String csv_export_saved_message(String fileName) {
    return 'Enregistré dans Téléchargements sous $fileName';
  }

  @override
  String get common_share => 'Partager';

  @override
  String get settings_import_csv => 'Importer un fichier CSV';

  @override
  String get settings_import_csv_subtitle =>
      'Importer des transactions depuis un fichier CSV';

  @override
  String get csv_import_title => 'Importer un fichier CSV';

  @override
  String get csv_import_empty_file => 'Le fichier sélectionné est vide.';

  @override
  String get csv_excel_file_unsupported =>
      'Il s\'agit d\'un fichier Excel. Ouvrez-le et faites Enregistrer sous > CSV, puis importez le fichier CSV.';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return 'Le fichier contient $count lignes, ce qui dépasse la limite sécurisée de $max lignes.';
  }

  @override
  String get csv_import_format => 'Format';

  @override
  String get csv_import_encoding => 'Encodage';

  @override
  String get csv_import_delimiter => 'Séparateur';

  @override
  String get csv_import_date_format => 'Format de date';

  @override
  String get csv_import_format_autodetect => 'Détection automatique';

  @override
  String get csv_import_format_buddy => 'Exportation Buddy';

  @override
  String get csv_import_format_other => 'Autre fichier CSV';

  @override
  String get csv_import_format_generic => 'Autre fichier CSV';

  @override
  String get csv_import_delimiter_comma => 'Virgule (,)';

  @override
  String get csv_import_delimiter_semicolon => 'Point-virgule (;)';

  @override
  String get csv_import_delimiter_tab => 'Tabulation';

  @override
  String get csv_import_delimiter_pipe => 'Barre verticale (|)';

  @override
  String get csv_import_date_auto => 'Auto';

  @override
  String get csv_import_date_day_first => 'JJ/MM/AAAA';

  @override
  String get csv_import_date_month_first => 'MM/JJ/AAAA';

  @override
  String get csv_import_encoding_utf8 => 'UTF-8';

  @override
  String get csv_import_encoding_windows1256 => 'Windows-1256 (Arabe)';

  @override
  String get csv_import_encoding_windows1252 => 'Windows-1252 (Occidental)';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prêtes',
      one: '1 prête',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doublons',
      one: '1 doublon',
    );
    return '$_temp0';
  }

  @override
  String csv_import_errors_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erreurs',
      one: '1 erreur',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count virements ignorés',
      one: '1 virement ignoré',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return 'Doublons ignorés ($count)';
  }

  @override
  String get csv_import_duplicates_toggle =>
      'Importer les doublons malgré tout';

  @override
  String csv_import_transfers_title(int count) {
    return 'Virements ignorés ($count)';
  }

  @override
  String get csv_import_transfers_toggle =>
      'Importer les virements malgré tout';

  @override
  String csv_import_errors_title(int count) {
    return 'Lignes avec erreurs ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return 'Aperçu ($shown premières lignes sur $total)';
  }

  @override
  String get csv_import_category_mapping_title =>
      'Correspondance des catégories';

  @override
  String get csv_import_category_mapping_button =>
      'Faire correspondre les catégories';

  @override
  String get csv_import_category_mapping_subtitle =>
      'Associer les catégories source aux catégories de Buddy';

  @override
  String get csv_import_column_mapping_title => 'Correspondance des colonnes';

  @override
  String get csv_import_change_columns_button => 'Modifier les colonnes';

  @override
  String get csv_import_column_col_date => 'Date';

  @override
  String get csv_import_column_col_time => 'Heure';

  @override
  String get csv_import_column_col_amount => 'Montant';

  @override
  String get csv_import_column_col_income => 'Montant du revenu';

  @override
  String get csv_import_column_col_expense => 'Montant de la dépense';

  @override
  String get csv_import_column_col_type => 'Type';

  @override
  String get csv_import_column_col_category => 'Catégorie';

  @override
  String get csv_import_column_col_note => 'Note';

  @override
  String get csv_import_column_col_wallet => 'Portefeuille / Compte (ignoré)';

  @override
  String get csv_import_column_col_currency => 'Devise (ignorée)';

  @override
  String get csv_import_column_col_ignore => 'Ignorer';

  @override
  String get csv_import_column_apply =>
      'Appliquer la correspondance des colonnes';

  @override
  String get csv_import_column_required_error =>
      'Veuillez sélectionner les colonnes Date et Montant (ou Revenu/Dépense séparés)';

  @override
  String csv_import_writes_count(int count) {
    return 'Écritures à effectuer : $count';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
    );
    return 'Importer $_temp0';
  }

  @override
  String get csv_import_preview_mode_notice =>
      'Mode aperçu d\'importation (Étape B2). Aucune donnée n\'a été écrite.';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return 'Ce fichier contient $count portefeuilles/comptes. Toutes les transactions seront importées dans votre compte Buddy unique.';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return 'Ce fichier contient $count devises. Toutes les transactions seront importées dans votre devise actuelle.';
  }

  @override
  String csv_import_row_number(int number) {
    return 'Ligne $number';
  }

  @override
  String get csv_import_cat_mapping_expense_section => 'Catégories de dépenses';

  @override
  String get csv_import_cat_mapping_income_section => 'Catégories de revenus';

  @override
  String csv_import_cat_create_new(String name) {
    return 'Créer une nouvelle catégorie « $name »';
  }

  @override
  String get csv_import_cat_status_exact => 'Exacte';

  @override
  String get csv_import_cat_status_alias => 'Associée';

  @override
  String get csv_import_cat_status_unmatched => 'Non associée';

  @override
  String get settings_undo_import => 'Annuler l\'importation';

  @override
  String get settings_undo_import_subtitle =>
      'Rétablir l\'état antérieur et supprimer les transactions importées';

  @override
  String get csv_import_progress_title => 'Importation des transactions';

  @override
  String csv_import_progress_status(int completed, int total) {
    return 'Importation de $completed sur $total transactions...';
  }

  @override
  String get csv_import_progress_offline =>
      'Enregistré sur cet appareil, synchronisation dès la reconnexion';

  @override
  String get csv_import_cancel_button => 'Annuler';

  @override
  String get csv_import_cancel_confirm_title => 'Annuler l\'importation ?';

  @override
  String get csv_import_cancel_confirm_message =>
      'Voulez-vous vraiment arrêter l\'importation ? Les transactions déjà enregistrées resteront dans votre compte et pourront être annulées.';

  @override
  String get csv_import_cancel_confirm_yes => 'Annuler l\'importation';

  @override
  String get csv_import_cancel_confirm_no => 'Continuer l\'importation';

  @override
  String get csv_import_success_title => 'Importation terminée';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions importées avec succès',
      one: '1 transaction importée avec succès',
    );
    return '$_temp0';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count transactions enregistrées localement. Synchronisation dès la reconnexion.',
      one:
          '1 transaction enregistrée localement. Synchronisation dès la reconnexion.',
    );
    return '$_temp0';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions ont été enregistrées.',
      one: '1 transaction a été enregistrée.',
    );
    return 'Importation annulée. $_temp0';
  }

  @override
  String get csv_import_undo_action => 'Annuler';

  @override
  String get csv_import_undo_title => 'Annuler l\'importation';

  @override
  String get csv_import_undo_confirm_title =>
      'Supprimer les transactions importées ?';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return 'Voulez-vous vraiment supprimer $count transactions importées le $date ? Toutes les modifications qui leur ont été apportées seront également définitivement supprimées.';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return 'Supprimer également les catégories inutilisées créées lors de cette importation ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions importées supprimées avec succès',
      one: '1 transaction importée supprimée avec succès',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_undo_already_undone =>
      'Ce lot d\'importation a déjà été annulé';

  @override
  String get csv_import_no_batches_to_undo =>
      'Aucune importation récente à annuler';

  @override
  String get csv_import_select_batch_to_undo =>
      'Sélectionner une importation à annuler';

  @override
  String get csv_import_quota_warning =>
      'Les importations volumineuses peuvent consommer une part importante du quota quotidien Firebase';

  @override
  String get common_skip => 'Passer';

  @override
  String get common_continue => 'Continuer';

  @override
  String get common_now => 'maintenant';

  @override
  String get common_just_now => 'À l\'instant';

  @override
  String get common_not_now => 'Pas maintenant';

  @override
  String get auth_already_have_account => 'Vous avez déjà un compte ? ';

  @override
  String get auth_sign_in => 'Se connecter';

  @override
  String get onboarding_step0_headline => 'Choisissez votre langue';

  @override
  String get onboarding_step0_body =>
      'Vous pouvez modifier cela à tout moment dans les Paramètres.';

  @override
  String get onboarding_step1_headline =>
      'Où résidez-vous ?\nChoisissez votre devise.';

  @override
  String get onboarding_step1_body =>
      'Le suivi automatique et les symboles monétaires seront adaptés précisément à votre pays.';

  @override
  String get onboarding_step2_headline =>
      'Vos dépenses\nse notent toutes seules.';

  @override
  String get onboarding_step2_body =>
      'Payez avec n\'importe quelle banque ou portefeuille comme d\'habitude. Buddy détecte l\'alerte de paiement et l\'enregistre pour vous.';

  @override
  String get onboarding_step3_headline =>
      'Nous ne lisons jamais\nvos codes SMS.';

  @override
  String get onboarding_step3_body =>
      'Les alertes sont filtrées sur votre téléphone. Les codes bancaires et discussions privées sont ignorés.';

  @override
  String onboarding_step4_headline(String symbol) {
    return 'Tous les outils pro.\n${symbol}0 pour toujours.';
  }

  @override
  String get onboarding_step4_body =>
      'Les cartes thermiques, les analyses par catégorie et le suivi des dettes entre amis sont disponibles dès le premier jour.';

  @override
  String get onboarding_step4_cta => 'Commencer le suivi gratuitement';

  @override
  String get onboarding_footer_free_forever =>
      'Gratuit pour toujours. Sans publicité. Privé par conception.';

  @override
  String get onboarding_permission_title =>
      'Autoriser l\'accès aux notifications';

  @override
  String get onboarding_permission_body =>
      'Buddy lit les alertes de paiement bancaires et UPI sur votre téléphone pour enregistrer vos dépenses. Les mots de passe à usage unique et conversations privées sont ignorés, et vous pouvez désactiver cette fonction à tout moment dans les Paramètres.';

  @override
  String get onboarding_permission_allow => 'Autoriser et continuer';

  @override
  String get onboarding_stage_bank_alert => 'Alerte bancaire';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return 'Payé $amount à $merchant via $channel';
  }

  @override
  String get onboarding_categorized_and_logged => 'Catégorisé et enregistré';

  @override
  String get onboarding_reading_alert => 'Lecture de l\'alerte…';

  @override
  String get onboarding_filter_active_title => 'Filtre sur l\'appareil actif';

  @override
  String get onboarding_filter_active_subtitle =>
      'Seules les alertes de paiement sont utilisées. Rien d\'autre.';

  @override
  String get onboarding_sample_otp_title =>
      'Votre code de connexion est 482910';

  @override
  String get onboarding_sample_otp_sub =>
      'SMS de code d\'accès et mot de passe';

  @override
  String get onboarding_badge_ignored => 'IGNORÉ';

  @override
  String get onboarding_sample_chat_title =>
      'Salut, on se retrouve pour le déjeuner ?';

  @override
  String get onboarding_sample_chat_sub => 'Conversation personnelle';

  @override
  String get onboarding_sample_bank_sub =>
      'Alerte de transaction bancaire vérifiée';

  @override
  String get onboarding_badge_logged => 'ENREGISTRÉ';

  @override
  String get onboarding_tab_heatmaps => 'Cartes thermiques';

  @override
  String get onboarding_tab_borrow_lend => 'Emprunts et prêts';

  @override
  String get onboarding_tab_categories => 'Catégories';

  @override
  String onboarding_heatmap_title(String month) {
    return 'Carte thermique des dépenses de $month';
  }

  @override
  String get onboarding_heatmap_daily_avg => 'Moyenne quotidienne';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return 'Pic ($monthShort 5)';
  }

  @override
  String get onboarding_debt_tracker_title => 'Suivi des emprunts et prêts';

  @override
  String get onboarding_sample_debt_sub =>
      'Prêté • Partage d\'addition de dîner';

  @override
  String get onboarding_sample_debt_due => 'Échéance dans 3 jours';

  @override
  String get onboarding_sample_debt_settle => 'Régler en 1 geste';

  @override
  String get onboarding_top_categories_title =>
      'Catégories de dépenses principales';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return '$symbol$amount au total';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return '$pct % du total • $count transactions';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return '${symbol}0 / pour toujours';
  }

  @override
  String get onboarding_no_subscriptions => 'Sans abonnement. Sans publicité.';

  @override
  String get onboarding_pro_unlocked =>
      'Toutes les fonctionnalités pro débloquées dès le premier jour.';

  @override
  String get onboarding_country_title =>
      'Où résidez-vous ?\nChoisissez votre devise.';

  @override
  String get onboarding_country_search_hint =>
      'Rechercher parmi plus de 195 pays ou devises...';

  @override
  String get onboarding_country_no_match => 'Aucun pays correspondant trouvé';

  @override
  String get onboarding_country_no_match_hint =>
      'Appuyez sur « Autre » dans les options ci-dessus ou vérifiez l\'orthographe';

  @override
  String onboarding_country_private_badge(String symbol) {
    return '100 % privé • Aucune connexion bancaire • ${symbol}0 pour toujours';
  }

  @override
  String get onboarding_pride_title_in => 'Fièrement adapté pour l\'Inde 🇮🇳';

  @override
  String get onboarding_pride_title_ae =>
      'Optimisé pour les Émirats arabes unis 🇦🇪';

  @override
  String get onboarding_pride_title_us => 'Conçu pour les États-Unis 🇺🇸';

  @override
  String get onboarding_pride_title_gb => 'Adapté pour le Royaume-Uni 🇬🇧';

  @override
  String get onboarding_pride_title_sa =>
      'Fièrement conçu pour l\'Arabie saoudite 🇸🇦';

  @override
  String get onboarding_pride_title_ca => 'Adapté pour le Canada 🇨🇦';

  @override
  String get onboarding_pride_title_au => 'Optimisé pour l\'Australie 🇦🇺';

  @override
  String get onboarding_pride_title_sg => 'Adapté pour Singapour 🇸🇬';

  @override
  String get onboarding_pride_title_pk => 'Adapté pour le Pakistan 🇵🇰';

  @override
  String get onboarding_pride_title_bd => 'Adapté pour le Bangladesh 🇧🇩';

  @override
  String get onboarding_pride_title_ng => 'Adapté pour le Nigéria 🇳🇬';

  @override
  String get onboarding_pride_title_ke => 'Adapté pour le Kenya 🇰🇪';

  @override
  String get onboarding_pride_title_de => 'Optimisé pour l\'Allemagne 🇩🇪';

  @override
  String get onboarding_pride_title_fr => 'Optimisé pour la France 🇫🇷';

  @override
  String get onboarding_pride_title_jp => 'Adapté pour le Japon 🇯🇵';

  @override
  String get onboarding_pride_title_br => 'Adapté pour le Brésil 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return 'Adapté pour $name $flag';
  }

  @override
  String get onboarding_pride_sub_in =>
      'Détecte automatiquement UPI et plus de 40 banques indiennes en ₹ (INR)';

  @override
  String get onboarding_pride_sub_ae =>
      'Détecte automatiquement ENBD, ADCB, FAB et les cartes en AED';

  @override
  String get onboarding_pride_sub_us =>
      'Détecte automatiquement Chase, BoA, Amex et Apple Pay en \$';

  @override
  String get onboarding_pride_sub_gb =>
      'Détecte automatiquement Monzo, Barclays, Revolut et les cartes en £';

  @override
  String get onboarding_pride_sub_sa =>
      'Détecte automatiquement Al Rajhi, SNB, Riyad et mada en SAR';

  @override
  String get onboarding_pride_sub_ca =>
      'Détecte automatiquement RBC, TD, Banque Scotia et Interac en CA\$';

  @override
  String get onboarding_pride_sub_au =>
      'Détecte automatiquement CommBank, ANZ, NAB et les cartes en A\$';

  @override
  String get onboarding_pride_sub_sg =>
      'Détecte automatiquement DBS, OCBC, UOB et PayNow en S\$';

  @override
  String get onboarding_pride_sub_pk =>
      'Détecte automatiquement HBL, Meezan, Raast et JazzCash en Rs';

  @override
  String get onboarding_pride_sub_bd =>
      'Détecte automatiquement bKash, Nagad et les banques locales en ৳';

  @override
  String get onboarding_pride_sub_ng =>
      'Détecte automatiquement GTBank, Access, Zenith et les virements en ₦';

  @override
  String get onboarding_pride_sub_ke =>
      'Détecte automatiquement M-PESA et les alertes bancaires kényanes en KSh';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return 'Suivi 100 % privé sur l\'appareil en $symbol ($code)';
  }

  @override
  String get category_food_and_dining => 'Restaurants et repas';

  @override
  String get category_groceries => 'Épicerie';

  @override
  String get category_transport => 'Transport';

  @override
  String get category_fuel => 'Carburant';

  @override
  String get category_gym_and_fitness => 'Sport et fitness';

  @override
  String get category_medical => 'Santé et médical';

  @override
  String get category_education => 'Éducation';

  @override
  String get category_rent => 'Loyer';

  @override
  String get category_bills_and_utilities => 'Factures et services';

  @override
  String get category_recharge => 'Recharge';

  @override
  String get category_coffee => 'Café';

  @override
  String get category_travel => 'Voyages';

  @override
  String get category_party => 'Sorties et fêtes';

  @override
  String get category_gifts_and_charity => 'Cadeaux et dons';

  @override
  String get category_subscriptions => 'Abonnements';

  @override
  String get category_local_food => 'Cuisine locale';

  @override
  String get category_wifi => 'Wi-Fi';

  @override
  String get category_lending => 'Prêt';

  @override
  String get category_salary => 'Salaire';

  @override
  String get category_freelance => 'Freelance';

  @override
  String get category_business => 'Entreprise';

  @override
  String get category_investment => 'Investissement';

  @override
  String get category_interest => 'Intérêts';

  @override
  String get category_refund => 'Remboursement';

  @override
  String get category_gift => 'Cadeau';

  @override
  String get category_cashback => 'Cashback';

  @override
  String get category_rental_income => 'Revenus locatifs';

  @override
  String get category_borrowing => 'Emprunt';

  @override
  String get category_other => 'Autre';

  @override
  String get type_income => 'Revenu';

  @override
  String get type_expense => 'Dépense';

  @override
  String onboarding_step_indicator(int current, int total) {
    return 'Étape $current sur $total';
  }

  @override
  String get auth_sign_in_button => 'Se connecter';

  @override
  String get auth_create_account => 'Créer un compte';

  @override
  String get auth_no_internet =>
      'Aucune connexion Internet. Veuillez vérifier votre réseau.';

  @override
  String get auth_login_success => 'Connexion réussie !';

  @override
  String get auth_google_success => 'Connexion avec Google réussie !';

  @override
  String get auth_sign_in_cancelled => 'Connexion annulée';

  @override
  String get auth_guest_success => 'Poursuite en mode invité';

  @override
  String get auth_enter_email_first =>
      'Saisissez d\'abord votre adresse e-mail ci-dessus';

  @override
  String get auth_password_reset_sent =>
      'Lien de réinitialisation envoyé ! Vérifiez votre boîte de réception.';

  @override
  String get auth_welcome_back => 'Bon retour';

  @override
  String get auth_sign_in_subtitle => 'Connectez-vous à votre compte Buddy';

  @override
  String get auth_label_email_address => 'ADRESSE E-MAIL';

  @override
  String get auth_hint_email => 'Entrez votre e-mail';

  @override
  String get auth_error_enter_email => 'Veuillez entrer votre e-mail';

  @override
  String get auth_error_valid_email => 'Entrez une adresse e-mail valide';

  @override
  String get auth_label_password => 'MOT DE PASSE';

  @override
  String get auth_hint_password => 'Entrez votre mot de passe';

  @override
  String get auth_error_enter_password => 'Veuillez entrer votre mot de passe';

  @override
  String get auth_error_password_min_length =>
      'Le mot de passe doit comporter au moins 6 caractères';

  @override
  String get auth_forgot_password => 'Mot de passe oublié ?';

  @override
  String get auth_signing_in => 'Connexion en cours...';

  @override
  String get auth_or_continue_with => 'OU CONTINUER AVEC';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => 'Invité';

  @override
  String get auth_dont_have_account => 'Vous n\'avez pas de compte ? ';

  @override
  String get auth_signup_success => 'Compte créé avec succès !';

  @override
  String get auth_signup_subtitle =>
      'Commencez à suivre vos finances sans effort';

  @override
  String get auth_label_full_name => 'NOM COMPLET';

  @override
  String get auth_hint_full_name => 'Entrez votre nom complet';

  @override
  String get auth_error_enter_name => 'Veuillez entrer votre nom';

  @override
  String get auth_error_name_min_length =>
      'Le nom doit comporter au moins 2 caractères';

  @override
  String get auth_hint_email_example => 'nom@exemple.com';

  @override
  String get auth_hint_password_min => 'Au moins 6 caractères';

  @override
  String get auth_error_enter_password_signup =>
      'Veuillez entrer un mot de passe';

  @override
  String get auth_label_confirm_password => 'CONFIRMER LE MOT DE PASSE';

  @override
  String get auth_hint_confirm_password => 'Confirmez votre mot de passe';

  @override
  String get auth_error_confirm_password =>
      'Veuillez confirmer votre mot de passe';

  @override
  String get auth_error_passwords_do_not_match =>
      'Les mots de passe ne correspondent pas';

  @override
  String get auth_creating_account => 'Création du compte...';

  @override
  String get common_or => 'OU';

  @override
  String get auth_continue_with_google => 'Continuer avec Google';

  @override
  String get auth_already_have_account_prompt => 'Vous avez déjà un compte ? ';

  @override
  String get auth_explore_as_guest =>
      'Découvrir en tant qu\'invité sans se connecter';

  @override
  String get auth_password_weak =>
      'Faible (utilisez 8+ caractères et chiffres)';

  @override
  String get auth_password_good => 'Bon mot de passe';

  @override
  String get auth_password_strong => 'Mot de passe fort';

  @override
  String get auth_password_min_chars => 'Minimum 6 caractères';

  @override
  String get auth_trust_encryption =>
      'Chiffrement AES 256 bits  •  Local d\'abord  •  Privé';

  @override
  String get auth_trust_consent =>
      'Vos données financières ne quittent jamais votre appareil sans votre consentement.';

  @override
  String get date_today => 'Aujourd\'hui';

  @override
  String get date_yesterday => 'Hier';

  @override
  String get home_greeting_morning => 'Bonjour,';

  @override
  String get home_greeting_afternoon => 'Bon après-midi,';

  @override
  String get home_greeting_evening => 'Bonsoir,';

  @override
  String get home_balance_label => 'Solde';

  @override
  String get home_monthly_income_label => 'Revenus du mois';

  @override
  String get home_monthly_expenses_label => 'Dépenses du mois';

  @override
  String get home_tab_balance => 'Solde';

  @override
  String get home_tab_income => 'Revenus';

  @override
  String get home_tab_expense => 'Dépenses';

  @override
  String get home_badge_net_available => 'Disponible net';

  @override
  String get home_badge_deficit => 'Déficit ce mois-ci';

  @override
  String get home_badge_received => 'Total reçu ce mois-ci';

  @override
  String get home_badge_spent => 'Total dépensé ce mois-ci';

  @override
  String get home_badge_debts_excluded => 'Dettes exclues';

  @override
  String get home_header_recent_income => 'Revenus récents';

  @override
  String get home_header_recent_expenses => 'Dépenses récentes';

  @override
  String get home_header_recent_transactions => 'Transactions récentes';

  @override
  String get home_header_history => 'Historique';

  @override
  String get home_empty_income_title => 'Aucun revenu';

  @override
  String get home_empty_expenses_title => 'Aucune dépense';

  @override
  String get home_empty_transactions_title =>
      'Aucune transaction pour le moment';

  @override
  String get home_empty_income_sub => 'Appuyez pour ajouter un revenu';

  @override
  String get home_empty_expenses_sub => 'Appuyez pour ajouter une dépense';

  @override
  String get home_empty_transactions_sub =>
      'Appuyez pour ajouter votre première transaction';

  @override
  String get home_cta_view_all_income =>
      'Voir tous les revenus dans l\'Historique';

  @override
  String get home_cta_view_all_expenses =>
      'Voir toutes les dépenses dans l\'Historique';

  @override
  String get home_cta_view_all_transactions =>
      'Voir toutes les transactions dans l\'Historique';

  @override
  String get home_prompt_active_snackbar =>
      'Le suivi automatique est actif ! Les SMS bancaires et UPI seront enregistrés automatiquement.';

  @override
  String get home_prompt_title => 'Activer le suivi automatique ?';

  @override
  String get home_prompt_desc =>
      'Buddy peut suivre automatiquement vos dépenses en lisant de façon sécurisée les notifications bancaires et UPI, pour que vous n\'ayez jamais à les saisir manuellement.';

  @override
  String get home_prompt_f1_title => 'Instantané et sans effort';

  @override
  String get home_prompt_f1_desc =>
      'Enregistre automatiquement les dépenses depuis GPay, PhonePe, Paytm et SMS';

  @override
  String get home_prompt_f2_title => '100 % privé et sur votre appareil';

  @override
  String get home_prompt_f2_desc =>
      'Les notifications sont traitées localement. Aucune donnée SMS ne quitte jamais votre appareil';

  @override
  String get home_prompt_f3_title => 'Contrôle total à tout moment';

  @override
  String get home_prompt_f3_desc =>
      'Mettez en pause ou désactivez la fonction quand vous le souhaitez dans les Paramètres';

  @override
  String get home_prompt_enable_snackbar =>
      'Activez « Buddy » dans les paramètres d\'accès aux notifications pour démarrer le suivi automatique !';

  @override
  String get home_prompt_btn_turn_on => 'Activer le suivi automatique';

  @override
  String get home_prompt_btn_maybe_later => 'Peut-être plus tard';

  @override
  String get txn_edit_title => 'Modifier la transaction';

  @override
  String get txn_new_title => 'Nouvelle transaction';

  @override
  String get txn_record_expense_subtitle => 'Enregistrez une dépense effectuée';

  @override
  String get txn_record_income_subtitle => 'Enregistrez un revenu reçu';

  @override
  String get txn_amount_label => 'Montant';

  @override
  String get txn_category_label => 'Catégorie';

  @override
  String get txn_note_optional_label => 'Note (facultatif)';

  @override
  String get txn_date_label => 'Date';

  @override
  String get txn_note_hint => 'ex. Déjeuner entre amis, Courses...';

  @override
  String txn_view_all_categories(int count) {
    return 'Tout afficher ($count)';
  }

  @override
  String txn_more_count(int count) {
    return 'Plus ($count)';
  }

  @override
  String get txn_category_selected => 'Sélectionné';

  @override
  String get txn_more_categories => 'Autres catégories';

  @override
  String txn_more_options_count(int count) {
    return '+$count options supplémentaires';
  }

  @override
  String get txn_view_all_category_options =>
      'Voir toutes les options de catégorie';

  @override
  String get txn_expense_categories_title => 'Catégories de dépenses';

  @override
  String get txn_income_categories_title => 'Catégories de revenus';

  @override
  String txn_categories_available(int count) {
    return '$count catégories disponibles';
  }

  @override
  String get txn_search_categories_hint => 'Rechercher des catégories...';

  @override
  String get txn_no_categories_found => 'Aucune catégorie trouvée';

  @override
  String get txn_delete_category_title => 'Supprimer la catégorie ?';

  @override
  String txn_delete_category_confirm(String name) {
    return 'Voulez-vous vraiment supprimer « $name » ?\n\nLes transactions existantes dans cette catégorie resteront intactes, mais cette catégorie sera retirée de votre liste.';
  }

  @override
  String txn_category_deleted(String name) {
    return 'Catégorie « $name » supprimée';
  }

  @override
  String txn_delete_category_error(String error) {
    return 'Échec de la suppression de la catégorie : $error';
  }

  @override
  String get txn_update_expense => 'Mettre à jour la dépense';

  @override
  String get txn_update_income => 'Mettre à jour le revenu';

  @override
  String get txn_save_expense => 'Enregistrer la dépense';

  @override
  String get txn_save_income => 'Enregistrer le revenu';

  @override
  String get txn_error_enter_amount => 'Veuillez saisir un montant';

  @override
  String get txn_error_valid_amount => 'Veuillez saisir un montant valide';

  @override
  String get txn_error_select_category => 'Veuillez sélectionner une catégorie';

  @override
  String get txn_updated_online => 'Transaction mise à jour !';

  @override
  String get txn_updated_offline =>
      'Transaction mise à jour localement ! (Synchronisation dès la reconnexion)';

  @override
  String get txn_saved_online => 'Transaction enregistrée !';

  @override
  String get txn_saved_offline =>
      'Transaction enregistrée localement ! (Synchronisation dès la reconnexion)';

  @override
  String get txn_save_failed =>
      'Échec de l\'enregistrement. Veuillez réessayer.';

  @override
  String get cat_create_title => 'Créer une catégorie';

  @override
  String get cat_add_custom_expense =>
      'Ajouter une catégorie de dépense personnalisée';

  @override
  String get cat_add_custom_income =>
      'Ajouter une catégorie de revenu personnalisée';

  @override
  String get cat_preview_default => 'Aperçu de la catégorie';

  @override
  String get cat_expense_custom_subtitle => 'Dépense • Catégorie personnalisée';

  @override
  String get cat_income_custom_subtitle => 'Revenu • Catégorie personnalisée';

  @override
  String get cat_preview_badge => 'APERÇU';

  @override
  String get cat_name_label => 'Nom de la catégorie';

  @override
  String get cat_name_hint => 'ex. Starbucks, Livres, Salle de sport';

  @override
  String get cat_color_label => 'Couleur de la catégorie';

  @override
  String get cat_choose_icon_label => 'Choisir une icône';

  @override
  String get cat_save_button => 'Enregistrer la catégorie';

  @override
  String cat_added_success(String name) {
    return 'Catégorie « $name » ajoutée';
  }

  @override
  String get detail_appbar_title => 'Détails de la transaction';

  @override
  String get detail_subtitle_income => 'Revenu • Enregistré dans Buddy';

  @override
  String get detail_subtitle_expense => 'Dépense • Enregistré dans Buddy';

  @override
  String get detail_badge_auto => 'Auto';

  @override
  String get detail_total_income_received => 'Total des revenus reçus';

  @override
  String get detail_total_amount_spent => 'Montant total dépensé';

  @override
  String get detail_recorded_in_buddy => 'Enregistré dans Buddy';

  @override
  String get detail_meta_time_label => 'Heure';

  @override
  String get detail_meta_time_subvalue => 'Enregistré à';

  @override
  String get detail_meta_category_subvalue => 'Classification';

  @override
  String get detail_meta_id_label => 'ID de transaction';

  @override
  String get detail_meta_id_subvalue => 'Référence système';

  @override
  String get detail_entry_source_header => 'SOURCE DE SAISIE';

  @override
  String get detail_source_manual_name => 'Saisie manuelle';

  @override
  String get detail_source_manual_sub => 'Créé manuellement dans Buddy';

  @override
  String get detail_source_manual_badge => 'Manuel';

  @override
  String get detail_source_bank_sms => 'SMS bancaire';

  @override
  String get detail_source_smart_auto => 'Détection automatique intelligente';

  @override
  String get detail_source_auto_payment => 'Paiement détecté automatiquement';

  @override
  String get detail_source_auto_bank_alert =>
      'Alerte bancaire détectée automatiquement';

  @override
  String get detail_source_smart_sms => 'Détection intelligente par SMS';

  @override
  String get detail_source_auto_sms => 'Détecté automatiquement par SMS';

  @override
  String get detail_source_auto_generic => 'Détecté automatiquement';

  @override
  String get detail_source_auto_app => 'Application détectée automatiquement';

  @override
  String get detail_source_auto_card =>
      'Carte/Paiement détecté automatiquement';

  @override
  String get detail_notes_and_remarks => 'NOTES ET REMARQUES';

  @override
  String get detail_open_receipt => 'Ouvrir le reçu';

  @override
  String get detail_sheet_title => 'Reçu et exportation';

  @override
  String get detail_sheet_subtitle => 'Relevé PDF numérique prêt';

  @override
  String get detail_action_open_title => 'Ouvrir le document';

  @override
  String get detail_action_open_sub =>
      'Afficher le reçu en haute résolution sur votre appareil';

  @override
  String get detail_action_share_title => 'Partager le reçu PDF';

  @override
  String get detail_action_share_sub =>
      'Envoyer via WhatsApp, e-mail, Telegram ou AirDrop';

  @override
  String get detail_action_print_title => 'Imprimer le reçu';

  @override
  String get detail_action_print_sub =>
      'Envoyer vers une imprimante sans fil connectée';

  @override
  String get detail_delete_title => 'Supprimer la transaction ?';

  @override
  String get detail_delete_confirm =>
      'Voulez-vous vraiment supprimer cette transaction ? Cette action est irréversible.';

  @override
  String detail_pdf_error(String error) {
    return 'Erreur lors de la génération du PDF : $error';
  }

  @override
  String get filtered_title_all => 'Toutes les transactions';

  @override
  String get filtered_title_income => 'Transactions de revenus';

  @override
  String get filtered_title_expense => 'Transactions de dépenses';

  @override
  String get filtered_toggle_today => 'Aujourd\'hui';

  @override
  String get filtered_toggle_this_month => 'Ce mois-ci';

  @override
  String get filtered_total_label => 'Total';

  @override
  String get filtered_empty_all => 'Aucune transaction';

  @override
  String get filtered_empty_income => 'Aucun revenu';

  @override
  String get filtered_empty_expense => 'Aucune dépense';

  @override
  String filtered_empty_for_date(String date) {
    return 'pour $date';
  }

  @override
  String get stats_appbar_title => 'Statistiques';

  @override
  String get stats_pdf_no_txns =>
      'Aucune transaction trouvée pour cette période';

  @override
  String get stats_report_daily => 'Rapport quotidien';

  @override
  String get stats_report_weekly => 'Rapport hebdomadaire';

  @override
  String get stats_report_monthly => 'Rapport mensuel';

  @override
  String get stats_report_yearly => 'Rapport annuel';

  @override
  String get stats_report_ready => 'Rapport prêt';

  @override
  String get stats_pdf_open => 'Ouvrir le PDF';

  @override
  String get stats_pdf_share => 'Partager le PDF';

  @override
  String get stats_pdf_print => 'Imprimer le PDF';

  @override
  String get stats_picker_select_day => 'Sélectionner un jour';

  @override
  String get stats_picker_select_week => 'Sélectionner une semaine';

  @override
  String get stats_picker_select_month => 'Sélectionner un mois';

  @override
  String get stats_picker_select_year => 'Sélectionner une année';

  @override
  String get stats_this_week => 'Cette semaine';

  @override
  String get stats_last_week => 'La semaine dernière';

  @override
  String get stats_period_day => 'Jour';

  @override
  String get stats_period_week => 'Semaine';

  @override
  String get stats_period_month => 'Mois';

  @override
  String get stats_period_year => 'Année';

  @override
  String get stats_mode_chart => 'Graphique';

  @override
  String get stats_mode_calendar => 'Calendrier';

  @override
  String get stats_total_spent => 'Total dépensé';

  @override
  String get stats_total_earned => 'Total gagné';

  @override
  String stats_pct_of_total(String pct) {
    return '$pct % du total';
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
      other: '$countString catégories',
      one: '1 catégorie',
    );
    return '$_temp0';
  }

  @override
  String get stats_compare_yesterday => 'hier';

  @override
  String get stats_compare_last_week => 'la semaine dernière';

  @override
  String get stats_compare_last_month => 'le mois dernier';

  @override
  String get stats_compare_last_year => 'l\'année dernière';

  @override
  String stats_reset_filter(String name) {
    return 'Réinitialiser : $name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '$pct % par rapport à $period';
  }

  @override
  String get stats_tap_slice_to_filter => 'Touchez une section pour filtrer';

  @override
  String get stats_no_txns_today =>
      'Aucune transaction enregistrée aujourd\'hui';

  @override
  String stats_nothing_recorded(String range) {
    return 'Rien d\'enregistré pour $range';
  }

  @override
  String get stats_category_breakdown => 'Répartition par catégorie';

  @override
  String get stats_reset => 'Réinitialiser';

  @override
  String get stats_peak_none => 'Aucun';

  @override
  String get stats_avg_txn => 'Moy. / Trans.';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString transactions aujourd\'hui',
      one: '1 transaction aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => 'Moyenne mensuelle';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString mois actifs',
      one: '1 mois actif',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => 'Moyenne quotidienne';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString jours actifs',
      one: '1 jour actif',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => 'Pic de dépenses';

  @override
  String get stats_peak_income => 'Pic de revenus';

  @override
  String stats_peak_label(String label) {
    return 'Pic · $label';
  }

  @override
  String get stats_no_activity => 'Aucune activité';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString transactions',
      one: '1 transaction',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => 'Aucune dépense ici';

  @override
  String get stats_empty_title_income => 'Aucun revenu ici';

  @override
  String get stats_empty_sub =>
      'Utilisez les flèches ci-dessus pour consulter une autre période.';

  @override
  String get stats_no_txns_found => 'Aucune transaction trouvée.';

  @override
  String get debt_snack_separate_on =>
      'Mode Séparé ACTIVÉ : les dettes n\'affecteront pas le solde principal de votre portefeuille';

  @override
  String get debt_snack_separate_off =>
      'Mode Combiné : les dettes sont ajoutées au solde principal de votre portefeuille';

  @override
  String get debt_title => 'Emprunts et prêts';

  @override
  String get debt_subtitle =>
      'Suivez les dettes, créances et remboursements entre proches';

  @override
  String get debt_separate_toggle => 'Séparer';

  @override
  String get debt_hero_net_balance => 'Solde net';

  @override
  String get debt_hero_to_receive_lent => 'À recevoir (Prêté)';

  @override
  String get debt_hero_to_pay_borrowed => 'À rembourser (Emprunté)';

  @override
  String get debt_hero_all_settled => 'Tout est réglé';

  @override
  String get debt_hero_you_are_owed_net => 'On vous doit net';

  @override
  String get debt_hero_you_owe_net => 'Vous devez net';

  @override
  String get debt_hero_no_pending_dues => 'Aucune dette en cours';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString en attente de réception',
      one: '1 en attente de réception',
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
      other: '$countString en attente de remboursement',
      one: '1 en attente de remboursement',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => 'À recevoir';

  @override
  String get debt_tab_to_pay => 'À rembourser';

  @override
  String get debt_sync_dialog_title => 'Garder les dettes séparées ?';

  @override
  String get debt_sync_dialog_subtitle =>
      'Choisissez si l\'argent emprunté ou prêté à des proches modifie le solde de votre portefeuille principal.';

  @override
  String get debt_sync_keep_separate => 'Garder séparé';

  @override
  String get debt_sync_on_desc =>
      'ACTIVÉ : les dettes restent uniquement dans cet onglet';

  @override
  String get debt_sync_off_desc =>
      'DÉSACTIVÉ (Par défaut) : les dettes sont combinées avec le solde de votre portefeuille';

  @override
  String get debt_sync_bullet1_title =>
      'Lorsque DÉSACTIVÉ (Par défaut — Combiné)';

  @override
  String get debt_sync_bullet1_desc =>
      'L\'argent que vos proches vous doivent est ajouté à votre solde total. L\'argent que vous devez est déduit. Les deux se reflètent dans l\'Accueil et les Statistiques.';

  @override
  String get debt_sync_bullet2_title => 'Lorsque ACTIVÉ (Séparé)';

  @override
  String get debt_sync_bullet2_desc =>
      'Les emprunts et prêts restent uniquement dans cet onglet. Le solde de votre portefeuille principal et vos statistiques ignoreront totalement les dettes entre proches.';

  @override
  String get debt_sync_bullet3_title => 'Enregistré sur votre compte';

  @override
  String get debt_sync_bullet3_desc =>
      'Votre choix est automatiquement conservé d\'un redémarrage ou d\'une réinstallation à l\'autre.';

  @override
  String get debt_sync_got_it => 'Compris';

  @override
  String get debt_status_all => 'Tous';

  @override
  String get debt_status_pending => 'En attente';

  @override
  String get debt_status_settled => 'Réglé';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return 'Payé à temps ($date)';
  }

  @override
  String get debt_status_paid_on_time => 'Payé à temps';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return 'Payé avec $days j de retard ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return 'Payé avec $days j de retard';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return 'Réglé le $date';
  }

  @override
  String get debt_status_settled_alone => 'Réglé';

  @override
  String get debt_status_due_today => 'Échéance aujourd\'hui !';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En retard de $count jours',
      one: 'En retard de 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => 'Échéance demain';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Échéance dans $count jours',
      one: 'Échéance dans 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => 'Ami (Prêté)';

  @override
  String get debt_fallback_friend_borrowed => 'Ami (Emprunté)';

  @override
  String debt_given_on_date(String date) {
    return 'Prêté le $date';
  }

  @override
  String debt_taken_on_date(String date) {
    return 'Emprunté le $date';
  }

  @override
  String get debt_repayment_progress => 'Progression du remboursement';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '$percent % • Payé $paid sur $total';
  }

  @override
  String debt_repay_date(String date) {
    return 'Remboursement : $date';
  }

  @override
  String get debt_action_remind => 'Rappeler';

  @override
  String get debt_action_settle => 'Régler';

  @override
  String get debt_action_repay => 'Rembourser';

  @override
  String get debt_action_reopen => 'Rouvrir';

  @override
  String get debt_empty_filtered_title => 'Aucun enregistrement correspondant';

  @override
  String get debt_empty_title => 'Aucun emprunt ni prêt pour le moment';

  @override
  String get debt_empty_filtered_subtitle =>
      'Essayez de sélectionner un autre filtre ci-dessus';

  @override
  String get debt_empty_subtitle =>
      'Prêtez de l\'argent à des proches ou suivez ce que vous devez.\nSuivi automatique des dépenses et revenus intégré !';

  @override
  String get debt_empty_show_all => 'Afficher tous les enregistrements';

  @override
  String get debt_empty_add_first => 'Ajouter un premier enregistrement';

  @override
  String get debt_tab_lent => 'Prêté';

  @override
  String get debt_tab_borrowed => 'Emprunté';

  @override
  String get debt_sheet_edit_title => 'Modifier la dette / créance';

  @override
  String get debt_sheet_new_lent_title => 'Nouveau prêt';

  @override
  String get debt_sheet_new_borrow_title => 'Nouvel emprunt';

  @override
  String get debt_sheet_lent_sub =>
      'Notez l\'argent prêté que vous récupérerez plus tard';

  @override
  String get debt_sheet_borrow_sub =>
      'Notez l\'argent emprunté que vous rembourserez plus tard';

  @override
  String get debt_contact_select_title => 'Sélectionner un contact existant';

  @override
  String get debt_contact_search_hint => 'Rechercher le nom d\'un contact...';

  @override
  String get debt_contact_empty => 'Aucun contact trouvé';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dettes/créances',
      one: '1 dette/créance',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => 'Date de remboursement';

  @override
  String get debt_date_lent => 'Date du prêt';

  @override
  String get debt_date_borrowed => 'Date de l\'emprunt';

  @override
  String get debt_error_enter_valid_amount =>
      'Veuillez saisir un montant valide';

  @override
  String get debt_error_enter_contact => 'Veuillez entrer le nom du contact';

  @override
  String get debt_snack_updated_offline =>
      'Enregistrement mis à jour localement ! (Synchronisation dès la reconnexion)';

  @override
  String get debt_snack_saved_offline =>
      'Enregistrement sauvegardé localement ! (Synchronisation dès la reconnexion)';

  @override
  String get debt_snack_updated => 'Enregistrement mis à jour !';

  @override
  String get debt_snack_lent_saved => 'Prêt enregistré !';

  @override
  String get debt_snack_borrow_saved => 'Emprunt enregistré !';

  @override
  String debt_snack_save_failed(String error) {
    return 'Échec de l\'enregistrement : $error';
  }

  @override
  String get debt_error_enter_amount => 'Entrez le montant';

  @override
  String get debt_error_enter_valid_number => 'Entrez un nombre valide';

  @override
  String get debt_amount_label => 'Montant';

  @override
  String get debt_contact_hint_lent => 'Nom de l\'ami ou du contact';

  @override
  String get debt_contact_hint_borrow => 'Nom du prêteur ou du contact';

  @override
  String get debt_error_contact_required => 'Le nom du contact est obligatoire';

  @override
  String get debt_contact_recent_label => 'Récents :';

  @override
  String get debt_contact_suggestions_label => 'Suggestions :';

  @override
  String debt_contact_more_count(int count) {
    return '+$count de plus';
  }

  @override
  String get debt_timeline_title => 'Échéancier de remboursement';

  @override
  String get debt_timeline_overdue => 'En retard';

  @override
  String debt_timeline_days_remaining(int days) {
    return '$days j restants';
  }

  @override
  String debt_timeline_in_days(int days) {
    return 'Dans $days jours';
  }

  @override
  String get debt_quick_3_days => '+3 jours';

  @override
  String get debt_quick_1_week => '+1 semaine';

  @override
  String get debt_quick_2_weeks => '+2 semaines';

  @override
  String get debt_quick_1_month => '+1 mois';

  @override
  String get debt_urgency_flexible => 'Flexible';

  @override
  String get debt_urgency_normal => 'Normale';

  @override
  String get debt_urgency_strict => 'Stricte';

  @override
  String get debt_note_hint => 'Note ou motif (facultatif)';

  @override
  String get debt_remind_switch_label => 'Rappeler le jour du remboursement';

  @override
  String get debt_btn_update => 'Mettre à jour l\'enregistrement';

  @override
  String get debt_btn_save_lent => 'Enregistrer le prêt';

  @override
  String get debt_btn_save_borrow => 'Enregistrer l\'emprunt';

  @override
  String debt_reminder_subject(String amount) {
    return 'Rappel amical de remboursement ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return 'Bonjour $name,\n\nJ\'espère que tu vas bien ! C\'est juste un petit rappel amical concernant les $amount empruntés le $date.\nComme convenu, la date de remboursement prévue était le $dueDate.\n\nFais-moi signe dès que tu peux effectuer le virement. Merci beaucoup !';
  }

  @override
  String debt_snack_share_failed(String error) {
    return 'Impossible d\'ouvrir le partage : $error';
  }

  @override
  String get debt_settle_title_lent => 'Régler le montant prêté';

  @override
  String get debt_settle_title_borrow => 'Enregistrer un remboursement';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • Reste : $remaining';
  }

  @override
  String get debt_settle_prompt_lent => 'Combien ont-ils remboursé ?';

  @override
  String get debt_settle_prompt_borrow => 'Combien remboursez-vous ?';

  @override
  String get debt_settle_full_chip => 'Totalité';

  @override
  String get debt_settle_note_hint =>
      'Note (facultatif, ex. Virement, Espèces, Partie 1)';

  @override
  String get debt_settle_label_settling => 'Règlement';

  @override
  String get debt_settle_label_fully_settled => '✅ Entièrement réglé';

  @override
  String get debt_settle_label_remaining => 'Reste';

  @override
  String get debt_settle_value_done => 'Terminé !';

  @override
  String get debt_settle_record_as_income =>
      'Enregistrer comme Revenu dans votre suivi';

  @override
  String get debt_settle_record_as_expense =>
      'Enregistrer comme Dépense dans votre suivi';

  @override
  String get debt_snack_fully_settled => 'Entièrement réglé !';

  @override
  String debt_snack_partial_payment(String amount) {
    return 'Paiement partiel de $amount enregistré.';
  }

  @override
  String get debt_btn_confirm_full_settlement =>
      'Confirmer le règlement intégral';

  @override
  String get debt_btn_confirm_full_repayment =>
      'Confirmer le remboursement intégral';

  @override
  String get debt_btn_record_partial_settlement =>
      'Enregistrer un règlement partiel';

  @override
  String get debt_btn_record_partial_repayment =>
      'Enregistrer un remboursement partiel';

  @override
  String get debt_snack_reopened => 'Enregistrement rouvert comme en attente';

  @override
  String get debt_detail_title => 'Détails de la dette / créance';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • Argent prêté';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • Argent emprunté';
  }

  @override
  String get debt_detail_direction_lent => 'Vous avez prêté (À recevoir)';

  @override
  String get debt_detail_direction_borrowed =>
      'Vous avez emprunté (À rembourser)';

  @override
  String get debt_detail_amount_fully_settled => 'Entièrement réglé';

  @override
  String get debt_detail_amount_remaining => 'Solde restant';

  @override
  String get debt_detail_amount_to_receive => 'Montant à recevoir';

  @override
  String get debt_detail_amount_to_repay => 'Montant à rembourser';

  @override
  String debt_detail_of_original(String amount) {
    return 'sur $amount';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return 'Payé : $amount ($percent %)';
  }

  @override
  String get debt_detail_100_repaid => '100 % remboursé';

  @override
  String debt_detail_left_amount(String amount) {
    return 'Reste : $amount';
  }

  @override
  String get debt_detail_meta_initiated => 'Date d\'engagement';

  @override
  String debt_detail_repaid_on(String date) {
    return 'Remboursé le $date';
  }

  @override
  String get debt_detail_settled => 'Réglé';

  @override
  String get debt_detail_due_today => 'Échéance aujourd\'hui';

  @override
  String debt_detail_days_overdue(num days) {
    return '$days j de retard';
  }

  @override
  String debt_detail_in_days(num days) {
    return 'Dans $days jours';
  }

  @override
  String get debt_detail_notif_active =>
      'Le rappel de notification pour la date d\'échéance est actif';

  @override
  String get debt_detail_note_label => 'Note';

  @override
  String debt_detail_history_title(int count) {
    return 'Historique des règlements ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return 'Total : +$amount';
  }

  @override
  String get debt_settlement_note_full => 'Règlement complet';

  @override
  String get debt_settlement_note_partial => 'Paiement partiel';

  @override
  String get debt_btn_record_settlement => 'Enregistrer un règlement';

  @override
  String get debt_btn_record_repayment => 'Enregistrer un remboursement';

  @override
  String get debt_btn_send_whatsapp => 'Envoyer un rappel WhatsApp';

  @override
  String get debt_btn_reopen => 'Rouvrir comme dette en attente';

  @override
  String get debt_status_due_today_caps => 'Échéance aujourd\'hui';

  @override
  String debt_status_overdue_days_abs(num days) {
    return 'En retard de $days jours';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return 'En attente • Échéance dans $days jours';
  }

  @override
  String get debt_delete_dialog_title => 'Supprimer l\'enregistrement ?';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return 'Voulez-vous vraiment supprimer cet enregistrement de dette pour $name ($amount) ?';
  }

  @override
  String get debt_delete_linked_txn =>
      'Supprimer également la transaction de Dépense/Revenu associée';

  @override
  String get debt_snack_deleted => 'Enregistrement supprimé';

  @override
  String get offline_banner_offline => 'Vous êtes hors ligne • Mode local';

  @override
  String get offline_banner_online =>
      'De retour en ligne • Synchronisation en cours';

  @override
  String get offline_banner_check => 'Vérifier';

  @override
  String get currency_picker_title_existing =>
      'Sélectionnez votre pays et votre devise';

  @override
  String get currency_picker_title_normal => 'Pays et devise';

  @override
  String get currency_picker_note_existing =>
      'Buddy prend désormais en charge plus de 195 pays ! Veuillez sélectionner votre pays afin que les symboles monétaires et le suivi automatique correspondent à votre devise locale. Les montants des transactions existantes restent inchangés.';

  @override
  String get currency_picker_note_normal =>
      'Changer de devise met uniquement à jour le symbole affiché et les règles de détection automatique. Vos montants existants ne sont pas convertis.';

  @override
  String get currency_picker_search_hint =>
      'Rechercher un pays ou une devise...';

  @override
  String get currency_picker_select_country => 'Sélectionner un pays';

  @override
  String currency_picker_save(String flag, String code) {
    return 'Enregistrer — $flag $code';
  }

  @override
  String get guest_modal_saved_google =>
      'Compte enregistré avec Google ! Données conservées.';

  @override
  String get guest_modal_merged_success =>
      'Fusion réussie ! Toutes les données invité ont été enregistrées.';

  @override
  String get guest_modal_linked_google =>
      'Compte associé à Google ! Données conservées.';

  @override
  String get guest_modal_merged_guest_added =>
      'Fusion réussie ! Données invité ajoutées au compte.';

  @override
  String get guest_modal_created_success =>
      'Compte créé ! Toutes vos données sont enregistrées.';

  @override
  String get guest_modal_signed_in_merged =>
      'Connexion réussie ! Les transactions invité ont été fusionnées dans votre compte.';

  @override
  String get guest_modal_existing_title => 'Compte existant trouvé';

  @override
  String guest_modal_existing_msg(String email) {
    return 'Un compte associé à $email existe déjà. Souhaitez-vous fusionner toutes vos transactions invité avec ce compte ?';
  }

  @override
  String get guest_modal_btn_merge => 'Fusionner les données';

  @override
  String get guest_modal_account_exists_title => 'Ce compte existe déjà';

  @override
  String guest_modal_account_exists_msg(String email) {
    return 'Un compte est déjà enregistré pour $email. Souhaitez-vous basculer vers Connexion et fusionner vos données invité ?';
  }

  @override
  String get guest_modal_btn_signin_merge => 'Se connecter et fusionner';

  @override
  String get guest_modal_header_save => 'Enregistrer votre compte';

  @override
  String get guest_modal_sub_preserve =>
      'Conservez toutes vos transactions de façon permanente';

  @override
  String get guest_modal_sub_merge =>
      'Fusionnez vos données invité dans un compte existant';

  @override
  String get guest_modal_google_save => 'Enregistrer avec Google';

  @override
  String get guest_modal_google_signin =>
      'Se connecter et fusionner avec Google';

  @override
  String get guest_modal_divider_save =>
      'ou enregistrer avec une adresse e-mail';

  @override
  String get guest_modal_divider_signin =>
      'ou se connecter avec une adresse e-mail';

  @override
  String get guest_modal_btn_save_account => 'Enregistrer le compte';

  @override
  String get guest_modal_btn_signin_merge_data =>
      'Se connecter et fusionner les données';

  @override
  String get guest_modal_loading_saving => 'Enregistrement du compte...';

  @override
  String get guest_modal_loading_merging => 'Fusion des données...';

  @override
  String get guest_modal_hint_password_create =>
      'Créez un mot de passe (6 caractères min.)';

  @override
  String get guest_modal_hint_password_enter =>
      'Entrez le mot de passe de votre compte';

  @override
  String get profile_action_loading => 'Veuillez patienter...';

  @override
  String get profile_action_loading_moment =>
      'Veuillez patienter un instant...';

  @override
  String get profile_member_recent => 'Récent';

  @override
  String get profile_section_appearance => 'Apparence';

  @override
  String get profile_section_help => 'Aide et support';

  @override
  String get profile_rate_playstore => 'Nous noter sur le Play Store';

  @override
  String get profile_rate_playstore_sub =>
      'Si vous aimez Buddy, laissez-nous un avis';

  @override
  String get profile_report_bug => 'Signaler un bug';

  @override
  String get profile_request_feature => 'Suggérer une fonctionnalité';

  @override
  String get profile_buy_chai => 'Offrir un café';

  @override
  String get profile_privacy_policy => 'Politique de confidentialité';

  @override
  String get profile_terms => 'Conditions d\'utilisation';

  @override
  String get profile_section_account => 'Compte';

  @override
  String get profile_signin_save => 'Se connecter / Enregistrer le compte';

  @override
  String get profile_signin_save_sub =>
      'Conservez toutes vos données invité de façon permanente';

  @override
  String get profile_logout => 'Se déconnecter';

  @override
  String get profile_delete_account => 'Supprimer le compte';

  @override
  String get profile_delete_account_sub =>
      'Supprime définitivement vos données';

  @override
  String get profile_guest_banner_title => 'Enregistrez vos données invité';

  @override
  String get profile_guest_banner_sub =>
      'Connectez-vous ou créez un compte pour synchroniser durablement.';

  @override
  String get profile_guest_user => 'Utilisateur invité';

  @override
  String get profile_add_name => 'Ajouter votre nom';

  @override
  String get profile_guest_signin_badge => 'Se connecter';

  @override
  String get profile_guest_tap_save =>
      'Appuyez pour vous connecter et enregistrer vos transactions';

  @override
  String profile_member_since(String date) {
    return 'Membre depuis le $date';
  }

  @override
  String get profile_balance_this_month => 'Solde ce mois-ci';

  @override
  String get profile_income_chip => 'Revenus';

  @override
  String get profile_expenses_chip => 'Dépenses';

  @override
  String get profile_stat_top_category => 'Catégorie principale';

  @override
  String get profile_stat_saved => 'Épargné';

  @override
  String get profile_stat_transactions => 'Transactions';

  @override
  String get profile_theme_system => 'Système';

  @override
  String get profile_theme_light => 'Clair';

  @override
  String get profile_theme_dark => 'Sombre';

  @override
  String get profile_name_updated => 'Nom mis à jour';

  @override
  String get profile_edit_name_title => 'Modifier le nom';

  @override
  String get profile_edit_name_sub =>
      'Entrez le nom que vous souhaitez afficher sur votre profil et vos rapports.';

  @override
  String get profile_edit_name_hint => 'Votre nom';

  @override
  String get profile_btn_cancel => 'Annuler';

  @override
  String get profile_btn_save => 'Enregistrer';

  @override
  String get profile_logout_guest_title => 'Se déconnecter du mode invité ?';

  @override
  String get profile_logout_guest_msg =>
      'Toutes vos transactions, catégories et dettes seront définitivement supprimées.\n\nEnregistrez d\'abord votre compte pour conserver toutes vos données en sécurité !';

  @override
  String get profile_logout_guest_btn_delete => 'Se déconnecter et supprimer';

  @override
  String get profile_logout_guest_btn_save => 'Enregistrer d\'abord le compte';

  @override
  String get profile_logout_title => 'Se déconnecter ?';

  @override
  String get profile_logout_msg =>
      'Vous devrez vous reconnecter pour accéder à vos données.';

  @override
  String get profile_action_clearing_guest =>
      'Suppression des données invité...';

  @override
  String get profile_action_logging_out => 'Déconnexion en cours...';

  @override
  String get profile_delete_title => 'Supprimer le compte ?';

  @override
  String get profile_delete_msg =>
      'Cette action supprime définitivement votre compte et toutes vos données. Cette action est irréversible.';

  @override
  String get profile_delete_btn_confirm => 'Supprimer';

  @override
  String get profile_delete_cannot_undo => 'Cette action est irréversible.';

  @override
  String get profile_action_deleting_account =>
      'Suppression du compte en cours...';

  @override
  String get profile_delete_success => 'Compte supprimé avec succès';

  @override
  String get profile_verify_title => 'Vérification requise';

  @override
  String get profile_verify_msg =>
      'Google requiert une vérification d\'identité pour supprimer votre compte. Souhaitez-vous vous authentifier avec Google maintenant ?';

  @override
  String get profile_verify_btn_confirm => 'Vérifier et supprimer';

  @override
  String get profile_verify_cancelled => 'Suppression du compte annulée.';

  @override
  String get profile_action_verifying_google =>
      'Vérification de l\'identité en cours...';

  @override
  String get profile_verify_google_cancelled =>
      'Vérification Google annulée. Le compte n\'a pas été supprimé.';

  @override
  String get profile_action_verifying_pwd =>
      'Vérification du mot de passe en cours...';

  @override
  String get profile_verify_pwd_incorrect =>
      'Mot de passe incorrect. Le compte n\'a pas été supprimé.';

  @override
  String get profile_final_confirm_title => 'Confirmation finale';

  @override
  String get profile_final_confirm_prefix => 'Veuillez saisir ';

  @override
  String get profile_final_confirm_keyword => 'DELETE';

  @override
  String get profile_final_confirm_suffix =>
      ' ci-dessous pour effacer définitivement votre compte et toutes ses données.';

  @override
  String get profile_final_confirm_btn => 'Tout supprimer';

  @override
  String get profile_pwd_confirm_title => 'Confirmer le mot de passe';

  @override
  String get profile_pwd_confirm_msg =>
      'Veuillez saisir le mot de passe de votre compte pour autoriser la suppression définitive.';

  @override
  String get profile_pwd_confirm_hint => 'Votre mot de passe';

  @override
  String get profile_pwd_confirm_btn => 'Supprimer le compte';

  @override
  String profile_snack_error(String error) {
    return 'Erreur : $error';
  }

  @override
  String get feedback_err_play_store =>
      'Impossible d\'ouvrir le Google Play Store';

  @override
  String feedback_info_email_copied(String email) {
    return 'Aucune application de messagerie trouvée. L\'adresse e-mail ($email) a été copiée dans le presse-papiers !';
  }

  @override
  String support_snack_copied(String url) {
    return 'Lien de soutien copié dans le presse-papiers : $url';
  }

  @override
  String get support_prompt_title => 'Vous appréciez Buddy ? ☕';

  @override
  String get support_prompt_msg =>
      'Vous suivez vos dépenses avec Buddy depuis plus d\'un mois ! 💛\n\nBuddy est entièrement gratuit et sans publicité. S\'il a facilité votre gestion financière, envisagez d\'offrir un café au développeur pour soutenir l\'évolution de l\'application !';

  @override
  String get support_prompt_btn_chai => 'Offrir un café ☕';

  @override
  String get support_prompt_btn_rate =>
      'Noter l\'application / Laisser un avis';

  @override
  String get support_prompt_btn_later => 'Peut-être plus tard';

  @override
  String legal_err_cannot_open(String label) {
    return 'Impossible d\'ouvrir $label';
  }

  @override
  String legal_err_opening(String label, String error) {
    return 'Erreur lors de l\'ouverture de $label : $error';
  }

  @override
  String get nav_home => 'Accueil';

  @override
  String get nav_stats => 'Statistiques';

  @override
  String get nav_debts => 'Dettes';

  @override
  String get nav_profile => 'Profil';

  @override
  String csv_import_err_prefix(String error) {
    return 'Erreur d\'importation : $error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return 'Échec de l\'importation : $message';
  }

  @override
  String get csv_import_btn_keep_saved => 'Conserver les enregistrements';

  @override
  String get csv_import_btn_undo_now => 'Annuler maintenant';

  @override
  String csv_import_undo_failed(String error) {
    return 'Échec de l\'annulation : $error';
  }

  @override
  String get csv_import_no_categories_type =>
      'Aucune catégorie trouvée pour ce type';

  @override
  String get settings_btn_enable => 'Activer';

  @override
  String get notif_action_yes => '✅ Oui, ajouter';

  @override
  String get notif_action_no => '❌ Non, ignorer';

  @override
  String notif_duplicate_big_text(int count) {
    return '$count transaction(s) similaire(s) trouvée(s) au cours des dernières 24 heures.\n\nAppuyez sur « Oui » pour ajouter cette transaction ou « Non » pour l\'ignorer.';
  }

  @override
  String get notif_duplicate_big_title => '⚠️ Doublon potentiel';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type : $amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ Transaction en double ?';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) - $count similaire(s) trouvée(s)';
  }

  @override
  String get notif_added_big_text =>
      'Votre transaction a été automatiquement ajoutée à votre suivi des dépenses.';

  @override
  String get notif_added_title => '✅ Transaction ajoutée';

  @override
  String notif_added_summary(String type, String amount) {
    return '$type : $amount';
  }

  @override
  String notif_added_body(String typeIcon, String amount, String category) {
    return '$typeIcon $amount - $category';
  }

  @override
  String notif_debt_advance_title_lend(String person, String amount) {
    return '📅 À venir : $person doit $amount';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 À venir : vous devez $amount à $person';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return '$person doit rembourser $amount dans 2 jours. Vous pouvez lui envoyer un rappel !';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return 'Votre remboursement de $amount à $person arrive à échéance dans 2 jours. Anticipez votre paiement !';
  }

  @override
  String get notif_debt_advance_summary => 'Échéance dans 2 jours';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 Remboursement dû aujourd\'hui : $person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 Remboursement dû aujourd\'hui : $person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return '$person doit vous rembourser $amount aujourd\'hui. Appuyez pour voir les détails !';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return 'C\'est aujourd\'hui la date prévue pour rembourser $amount à $person.';
  }

  @override
  String get notif_debt_due_summary_lend =>
      'Remboursement dû par l\'emprunteur';

  @override
  String get notif_debt_due_summary_borrow => 'Remboursement dû au prêteur';

  @override
  String csv_export_err_prefix(String error) {
    return 'Erreur d\'exportation : $error';
  }

  @override
  String get settings_snack_enable_buddy =>
      'Activez « Buddy » dans les paramètres d\'accès aux notifications, puis revenez';

  @override
  String get pdf_receipt_income => 'REÇU DE REVENU';

  @override
  String get pdf_receipt_expense => 'REÇU DE DÉPENSE';

  @override
  String pdf_receipt_number(String shortId) {
    return 'REÇU N° $shortId';
  }

  @override
  String get pdf_receipt_total_income => 'TOTAL DU REVENU REÇU';

  @override
  String get pdf_receipt_total_expense => 'MONTANT TOTAL PAYÉ';

  @override
  String get pdf_receipt_verified => '[OK] Vérifié et enregistré dans Buddy';

  @override
  String get pdf_receipt_specs => 'DÉTAILS DE LA TRANSACTION';

  @override
  String get pdf_col_category => 'Catégorie';

  @override
  String get pdf_col_type => 'Type de transaction';

  @override
  String get pdf_col_date => 'Date d\'enregistrement';

  @override
  String get pdf_col_time => 'Heure d\'enregistrement';

  @override
  String get pdf_col_entry_method => 'Méthode de saisie';

  @override
  String get pdf_col_reference => 'Référence interne';

  @override
  String get pdf_notes_remarks => 'NOTES ET REMARQUES';

  @override
  String get pdf_kpi_total_income => 'REVENUS TOTAUX';

  @override
  String get pdf_kpi_total_expense => 'DÉPENSES TOTALES';

  @override
  String get pdf_kpi_net_balance => 'SOLDE NET';

  @override
  String get pdf_kpi_savings_rate => 'TAUX D\'ÉPARGNE';

  @override
  String pdf_itemized_log(int count) {
    return 'HISTORIQUE DÉTAILLÉ DES TRANSACTIONS ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return 'Page $page sur $total';
  }

  @override
  String get lang_picker_footer_note =>
      'Certaines traductions sont assistées par ordinateur.';

  @override
  String get nav_home_short => 'Accueil';

  @override
  String get nav_stats_short => 'Statistiques';

  @override
  String get nav_debts_short => 'Dettes';

  @override
  String get nav_profile_short => 'Profil';

  @override
  String get home_tab_balance_short => 'Solde';

  @override
  String get home_tab_income_short => 'Revenus';

  @override
  String get home_tab_expense_short => 'Dépenses';

  @override
  String get type_income_short => 'Revenu';

  @override
  String get type_expense_short => 'Dépense';

  @override
  String get debt_tab_to_receive_short => 'À recevoir';

  @override
  String get debt_tab_to_pay_short => 'À rembourser';

  @override
  String get debt_tab_lent_short => 'Prêté';

  @override
  String get debt_tab_borrowed_short => 'Emprunté';

  @override
  String get debt_status_all_short => 'Tous';

  @override
  String get debt_status_pending_short => 'En attente';

  @override
  String get debt_status_settled_short => 'Réglé';

  @override
  String get debt_urgency_flexible_short => 'Flexible';

  @override
  String get debt_urgency_normal_short => 'Normale';

  @override
  String get debt_urgency_strict_short => 'Stricte';

  @override
  String get common_save_short => 'Enregistrer';

  @override
  String get common_cancel_short => 'Annuler';

  @override
  String get common_done_short => 'Terminé';

  @override
  String get txn_save_expense_short => 'Enregistrer la dépense';

  @override
  String get txn_save_income_short => 'Enregistrer le revenu';

  @override
  String get cat_save_button_short => 'Enregistrer la catégorie';

  @override
  String get debt_btn_save_lent_short => 'Enregistrer le prêt';

  @override
  String get debt_btn_save_borrow_short => 'Enregistrer l\'emprunt';

  @override
  String get debt_btn_record_settlement_short => 'Enregistrer un règlement';

  @override
  String get guest_modal_google_save_short => 'Enregistrer avec Google';

  @override
  String get guest_modal_btn_save_account_short => 'Enregistrer le compte';

  @override
  String get filtered_toggle_today_short => 'Aujourd\'hui';

  @override
  String get filtered_toggle_this_month_short => 'Ce mois-ci';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return '$total lignes lues : $ready prêtes, $duplicates doublons, $errors erreurs, $skipped ignorées';
  }

  @override
  String get csv_import_reconciliation_tap_hint =>
      'Appuyez pour voir les lignes ignorées et les raisons';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return 'Lignes ignorées ($count)';
  }

  @override
  String get csv_import_skipped_blank => 'Ligne vide';

  @override
  String get csv_import_skipped_summary => 'Ligne de résumé ou total';

  @override
  String get csv_import_skipped_header => 'En-tête répété';

  @override
  String get csv_import_skipped_preamble => 'Ligne d\'en-tête du relevé';

  @override
  String get csv_import_skipped_transfer => 'Virement (exclu par défaut)';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lignes sans catégorie seront importées comme Other',
      one: '1 ligne sans catégorie sera importée comme Other',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button =>
      'Enregistrer les lignes rejetées';

  @override
  String get csv_import_save_rejected_button_short => 'Enregistrer rejetées';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return '$count lignes rejetées enregistrées dans Téléchargements sous $fileName';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return 'Traiter ces $count lignes comme dépense';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return '$count en dépense';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return 'Traiter ces $count lignes comme revenu';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return '$count en revenu';
  }

  @override
  String get csv_import_no_transactions_found =>
      'Aucune transaction trouvée dans ce fichier.';

  @override
  String get csv_import_unclosed_quote_banner =>
      'Guillemet non fermé possible détecté. Vérifiez la liste d\'erreurs avant d\'importer.';

  @override
  String get csv_import_intro_title => 'Importer des transactions';

  @override
  String get csv_import_intro_body =>
      'Fonctionne avec tout fichier CSV bancaire ou export Buddy. Pour Excel, choisissez Enregistrer sous > CSV d\'abord.';

  @override
  String get csv_import_choose_file_btn => 'Choisir un fichier';

  @override
  String get csv_import_download_sample_btn => 'Télécharger un exemple';

  @override
  String csv_import_sample_saved(String fileName) {
    return 'Fichier exemple enregistré sous $fileName';
  }

  @override
  String get csv_import_reading_file => 'Lecture du fichier…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions trouvées',
      one: '1 transaction trouvée',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => 'Prêt';

  @override
  String get csv_import_status_attention => 'À vérifier';

  @override
  String get csv_import_status_attention_short => 'Vérifier';

  @override
  String get csv_import_status_skipped => 'Ignorées';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return 'Détecté : $delimiter, $dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => 'Séparé par virgules';

  @override
  String get csv_import_delimiter_word_semicolon =>
      'Séparé par points-virgules';

  @override
  String get csv_import_delimiter_word_tab => 'Séparé par tabulations';

  @override
  String get csv_import_delimiter_word_pipe => 'Séparé par barres';

  @override
  String get csv_import_date_word_dmy => 'jour/mois/année';

  @override
  String get csv_import_date_word_mdy => 'mois/jour/année';

  @override
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  ) {
    return '$sample est lu comme $currentDate. Passer à $alternateDate ?';
  }

  @override
  String get csv_import_switch_btn => 'Changer';

  @override
  String get csv_import_keep_btn => 'Conserver';

  @override
  String get csv_import_encoding_tie_question =>
      'Choisissez l\'encodage lisible :';

  @override
  String get csv_import_match_title => 'Associer les colonnes';

  @override
  String get csv_import_match_subtitle =>
      'Indiquez à Buddy ce que contient chaque colonne.';

  @override
  String get csv_import_match_continue => 'Continuer vers le résumé';

  @override
  String csv_import_sample_values_label(String examples) {
    return 'Exemples : $examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return 'Ceci est $role';
  }

  @override
  String get csv_import_preview_top_title => 'Aperçu des transactions';

  @override
  String get csv_import_see_all => 'Tout voir';

  @override
  String get csv_import_filter_all => 'Toutes';

  @override
  String get csv_import_zero_disabled_reason =>
      'Aucune transaction prête à importer';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouvelles catégories seront créées',
      one: '1 nouvelle catégorie sera créée',
      zero: 'Toutes les catégories correspondent',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other => 'Tout mettre dans Autre';

  @override
  String get csv_import_put_all_other_short => 'Tout dans Autre';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count déjà dans Buddy (ignorées)',
      one: '1 déjà dans Buddy (ignorée)',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => 'Voir les transactions';

  @override
  String get csv_import_overflow_not_right => 'Lecture incorrecte ?';

  @override
  String get csv_import_advanced_title => 'Options avancées';

  @override
  String get csv_import_fix_everything => 'Tout corriger automatiquement';

  @override
  String get csv_import_fix_everything_short => 'Tout corriger';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: '$fixed problèmes corrigés',
      one: '1 problème corrigé',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lignes sans type connu',
      one: '1 ligne sans type connu',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc =>
      'Choisissez dépense, revenu ou ignorer.';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count revenus avec montant négatif',
      one: '1 revenu avec montant négatif',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc =>
      'Un revenu négatif est généralement une dépense.';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lignes sans date valide',
      one: '1 ligne sans date valide',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc =>
      'Choisissez une date, reprenez la précédente ou ignorez.';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lignes avec montant nul ou invalide',
      one: '1 ligne avec montant nul ou invalide',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc =>
      'Aucun montant ne peut être deviné. Touchez pour modifier ou ignorer.';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lignes avec colonnes en trop',
      one: '1 ligne avec colonnes en trop',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc =>
      'Des virgules non protégées dans les notes créent souvent des colonnes en trop.';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lignes avec guillemets non fermés',
      one: '1 ligne avec guillemet non fermé',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc =>
      'Un guillemet ouvert peut fusionner plusieurs lignes.';

  @override
  String get csv_import_action_expense => 'Dépense';

  @override
  String get csv_import_action_income => 'Revenu';

  @override
  String get csv_import_action_skip_these => 'Ignorer';

  @override
  String get csv_import_action_treat_expense => 'Traiter comme dépense';

  @override
  String get csv_import_action_pick_date => 'Choisir une date pour tout';

  @override
  String get csv_import_action_prev_date => 'Utiliser la date précédente';

  @override
  String get csv_import_action_merge_note => 'Fusionner dans la note';

  @override
  String get csv_import_action_skip_damaged => 'Ignorer la partie endommagée';

  @override
  String get csv_import_action_cancel_file => 'Annuler et corriger le fichier';

  @override
  String get csv_import_action_keep_skipped => 'Laisser ignorées';

  @override
  String get csv_import_action_as_expense => 'Importer en dépense';

  @override
  String get csv_import_action_as_income => 'Importer en revenu';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count petits ajustements',
      one: '1 petit ajustement',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lignes non transactionnelles ignorées',
      one: '1 ligne non transactionnelle ignorée',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => 'Modifier la ligne';

  @override
  String get csv_import_edit_save_include => 'Enregistrer et inclure';

  @override
  String get csv_import_edit_amount_error => 'Entrez un montant supérieur à 0';

  @override
  String get csv_import_sample_rows_hint => 'Touchez une ligne pour modifier';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dernier import : $count transactions le $date',
      one: 'Dernier import : 1 transaction le $date',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modifications en attente de synchro',
      one: '1 modification en attente de synchro',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count en synchro';
  }

  @override
  String get auth_pending_sync_title => 'Modifications non synchronisées';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count modifications ne sont pas encore synchronisées. La déconnexion pourrait les perdre.',
      one:
          '1 modification n’est pas encore synchronisée. La déconnexion pourrait la perdre.',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => 'Attendre';

  @override
  String get auth_pending_sync_sign_out_anyway => 'Se déconnecter quand même';

  @override
  String get auth_pending_sync_delete_anyway => 'Continuer quand même';

  @override
  String get draft_restored_hint => 'Brouillon restauré';

  @override
  String get draft_discard_btn => 'Ignorer';

  @override
  String import_interrupted_title(int saved, int total) {
    return 'Import interrompu : $saved sur $total enregistrés';
  }

  @override
  String get import_interrupted_continue => 'Continuer';

  @override
  String get import_interrupted_undo => 'Annuler';

  @override
  String get import_interrupted_keep => 'Garder ce qui est enregistré';

  @override
  String get import_limit_disabled_msg =>
      'L’import CSV est temporairement indisponible. Réessayez plus tard.';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return 'Veuillez patienter ${seconds}s avant un autre import.';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return 'La limite quotidienne ($used/$limit lignes) est atteinte. Enregistrer ces lignes en attente pour demain ?';
  }

  @override
  String get import_limit_over_cap_title => 'Fractionner l’import';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return 'Seules $allowed lignes sur $total peuvent être importées maintenant ($used/$dailyCap aujourd’hui). Importer $allowed maintenant et mettre $remaining en attente ?';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return 'Importer $count maintenant';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return 'Mettre en attente ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return 'Quota d’import aujourd’hui : $remaining sur $limit restants';
  }

  @override
  String settings_pending_import_title(int count) {
    return 'Import CSV en attente ($count)';
  }

  @override
  String get settings_pending_import_subtitle =>
      'Appuyez pour reprendre ou supprimer les lignes restantes';

  @override
  String get settings_pending_import_resume => 'Reprendre l’import';

  @override
  String get settings_pending_import_discard => 'Supprimer';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return 'Veuillez patienter ${seconds}s avant d’exporter à nouveau.';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return '$deleted éléments supprimés ($remaining n’ont pas pu l’être — appuyez encore sur Annuler pour réessayer).';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return 'Limite d’écriture cloud atteinte. $saved enregistrés ; les lignes restantes restent sauvegardées localement.';
  }

  @override
  String get windowed_loading_older_transactions =>
      'Chargement des anciennes transactions...';

  @override
  String get windowed_load_older_error =>
      'Impossible de charger les anciennes transactions.';

  @override
  String get windowed_retry_btn => 'Réessayer';

  @override
  String get windowed_search_older_btn =>
      'Rechercher d\'anciennes transactions';

  @override
  String get windowed_search_older_desc =>
      'Charger les transactions antérieures à la période récente.';

  @override
  String get windowed_full_export_warn_title => 'Exporter tout l\'historique ?';

  @override
  String get windowed_full_export_warn_body =>
      'Les transactions antérieures à la période récente seront chargées une fois et mises en cache sur cet appareil.';

  @override
  String get windowed_full_export_confirm_btn => 'Tout exporter';
}
