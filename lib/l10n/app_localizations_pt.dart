// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Buddy';

  @override
  String get common_save => 'Salvar';

  @override
  String get common_cancel => 'Cancelar';

  @override
  String get common_delete => 'Excluir';

  @override
  String get common_edit => 'Editar';

  @override
  String get common_done => 'Concluído';

  @override
  String get common_ok => 'OK';

  @override
  String get common_close => 'Fechar';

  @override
  String get common_add => 'Adicionar';

  @override
  String get common_back => 'Voltar';

  @override
  String get common_loading => 'Carregando…';

  @override
  String get common_error => 'Algo deu errado. Tente novamente.';

  @override
  String get common_retry => 'Tentar novamente';

  @override
  String get common_confirm => 'Confirmar';

  @override
  String get lang_picker_title => 'Escolha o idioma';

  @override
  String get lang_picker_subtitle =>
      'Você pode alterar isso a qualquer momento nas Configurações.';

  @override
  String get lang_picker_continue => 'Continuar';

  @override
  String get settings_language => 'Idioma';

  @override
  String get settings_language_subtitle =>
      'Selecione o idioma de exibição do aplicativo';

  @override
  String get settings_title => 'Configurações';

  @override
  String get settings_subtitle => 'Deixe o Buddy do seu jeito';

  @override
  String get settings_chip_autodetect => 'Detectar automaticamente';

  @override
  String get settings_chip_on => 'Ativado';

  @override
  String get settings_chip_off => 'Desativado';

  @override
  String get settings_chip_theme => 'Tema';

  @override
  String get settings_section_appearance => 'Aparência';

  @override
  String get settings_section_currency_region => 'Moeda e região';

  @override
  String get settings_country_currency_title => 'País e moeda';

  @override
  String settings_country_currency_subtitle(String code, String symbol) {
    return '$code · $symbol  (apenas exibição — valores não convertidos)';
  }

  @override
  String get settings_non_india_tip_active =>
      'Para o rastreamento automático, ative os alertas de transação no aplicativo do seu banco. O Buddy os detectará automaticamente.';

  @override
  String get settings_non_india_tip_pending =>
      'A detecção automática está sendo disponibilizada gradualmente para o seu país. Por enquanto, adicione transações manualmente — ela será ativada assim que estiver pronta.';

  @override
  String get settings_section_home_balance => 'Saldo inicial';

  @override
  String get settings_home_balance_debts_title => 'Incluir empréstimos';

  @override
  String get settings_home_balance_debts_sub_on =>
      'Dívidas e empréstimos contam no seu saldo';

  @override
  String get settings_home_balance_debts_sub_off =>
      'Dívidas e empréstimos são acompanhados separadamente';

  @override
  String get settings_section_smart_tracking => 'Rastreamento inteligente';

  @override
  String get settings_smart_tracking_title =>
      'Monitorar notificações bancárias';

  @override
  String get settings_smart_tracking_subtitle =>
      'Registrar automaticamente transações recebidas';

  @override
  String get settings_battery_optimization_title =>
      'Desativar otimização de bateria';

  @override
  String get settings_battery_optimization_subtitle =>
      'Mantém a detecção confiável em segundo plano';

  @override
  String get settings_autostart_title =>
      'Ativar acesso de inicialização automática';

  @override
  String get settings_autostart_subtitle =>
      'Necessário em aparelhos Vivo, Xiaomi, Oppo e Samsung';

  @override
  String get settings_snack_auto_detect_enabled =>
      'Detecção automática ativada!';

  @override
  String get settings_snack_auto_detect_disabled =>
      'Detecção automática desativada';

  @override
  String settings_snack_error_toggle(String error) {
    return 'Erro: $error';
  }

  @override
  String get settings_section_data => 'Dados';

  @override
  String get settings_clear_today_title => 'Limpar dados de hoje';

  @override
  String get settings_clear_today_subtitle =>
      'Excluir apenas os registros registrados hoje';

  @override
  String get settings_clear_today_dialog_title => 'Limpar Dados de Hoje?';

  @override
  String get settings_clear_today_dialog_msg =>
      'Isso excluirá todas as transações de hoje. Esta ação não pode ser desfeita.';

  @override
  String settings_snack_deleted_today(int count) {
    return 'Excluída(s) $count transação(ões) de hoje';
  }

  @override
  String get settings_clear_month_title => 'Limpar este mês';

  @override
  String get settings_clear_month_subtitle =>
      'Excluir registros registrados este mês';

  @override
  String get settings_clear_month_dialog_title => 'Limpar Dados Deste Mês?';

  @override
  String get settings_clear_month_dialog_msg =>
      'Isso excluirá todas as transações deste mês. Esta ação não pode ser desfeita.';

  @override
  String settings_snack_deleted_month(int count) {
    return 'Excluída(s) $count transação(ões) deste mês';
  }

  @override
  String get settings_clear_all_title => 'Limpar todos os dados';

  @override
  String get settings_clear_all_subtitle =>
      'Apagar permanentemente todas as transações';

  @override
  String get settings_clear_all_dialog_title => 'Limpar Todos os Dados?';

  @override
  String get settings_clear_all_dialog_msg =>
      'Isso excluirá TODAS as transações permanentemente. Esta ação não pode ser desfeita.';

  @override
  String get settings_snack_all_data_cleared => 'Todos os dados foram limpos';

  @override
  String settings_undo_import_failed(String error) {
    return 'Falha ao desfazer: $error';
  }

  @override
  String get settings_section_help_support => 'Ajuda e suporte';

  @override
  String get settings_rate_play_title => 'Avaliar no Google Play';

  @override
  String get settings_rate_play_subtitle =>
      'Deixe uma avaliação e nota na Play Store';

  @override
  String get settings_report_bug_title => 'Informar um erro';

  @override
  String get settings_report_bug_subtitle =>
      'Envie diagnósticos diretamente ao desenvolvedor por e-mail';

  @override
  String get settings_request_feature_title => 'Sugerir uma funcionalidade';

  @override
  String get settings_request_feature_subtitle =>
      'Compartilhe suas ideias para melhorar o Buddy';

  @override
  String get settings_buy_chai_title => 'Pague um cafezinho para o dev ☕';

  @override
  String get settings_buy_chai_subtitle => 'Apoie o desenvolvimento do Buddy';

  @override
  String get settings_privacy_policy_title => 'Política de privacidade';

  @override
  String get settings_privacy_policy_subtitle =>
      'Como o Buddy protege seus dados e notificações';

  @override
  String get settings_terms_title => 'Termos de serviço';

  @override
  String get settings_terms_subtitle => 'Termos e condições do aplicativo';

  @override
  String get settings_section_account => 'Conta';

  @override
  String get settings_save_account_title => 'Entrar / Salvar Conta';

  @override
  String get settings_save_account_subtitle =>
      'Preserve todos os seus dados de convidado permanentemente';

  @override
  String get settings_sign_out_title => 'Sair';

  @override
  String get settings_sign_out_subtitle => 'Saia da sua conta com segurança';

  @override
  String get settings_delete_account_title => 'Excluir conta';

  @override
  String get settings_delete_account_subtitle =>
      'Remova permanentemente a conta e os dados na nuvem';

  @override
  String get settings_action_msg_wait => 'Aguarde...';

  @override
  String get settings_action_msg_wait_moment => 'Aguarde um momento...';

  @override
  String get settings_logout_dialog_title => 'Sair?';

  @override
  String get settings_logout_dialog_msg =>
      'Você precisará entrar novamente para acessar seus dados.';

  @override
  String get settings_btn_logout => 'Sair';

  @override
  String get settings_action_msg_logging_out => 'Saindo...';

  @override
  String get settings_delete_account_dialog_title => 'Excluir Conta?';

  @override
  String get settings_delete_account_dialog_msg =>
      'Isso excluirá permanentemente sua conta e TODOS os seus dados (transações, categorias, dívidas, configurações). Esta ação NÃO PODE ser desfeita.';

  @override
  String get settings_action_msg_deleting => 'Excluindo conta...';

  @override
  String get settings_snack_account_deleted => 'Conta excluída com sucesso';

  @override
  String get settings_reauth_dialog_title => 'Verificação Necessária';

  @override
  String get settings_reauth_dialog_msg =>
      'O Google exige verificação de identidade para excluir sua conta. Gostaria de verificar com o Google agora?';

  @override
  String get settings_btn_verify_delete => 'Verificar e Excluir';

  @override
  String get settings_snack_deletion_cancelled =>
      'Exclusão de conta cancelada.';

  @override
  String get settings_action_msg_verifying_identity =>
      'Verificando identidade...';

  @override
  String get settings_snack_google_cancelled =>
      'Verificação do Google cancelada. A conta não foi excluída.';

  @override
  String get settings_action_msg_verifying_password => 'Verificando senha...';

  @override
  String get settings_snack_incorrect_password =>
      'Senha incorreta. A conta não foi excluída.';

  @override
  String get settings_btn_cancel => 'Cancelar';

  @override
  String get settings_btn_delete => 'Excluir';

  @override
  String get settings_btn_confirm => 'Confirmar';

  @override
  String get settings_type_delete_title => 'Confirmação Final';

  @override
  String get settings_type_delete_prefix => 'Digite ';

  @override
  String get settings_type_delete_keyword => 'DELETE';

  @override
  String get settings_type_delete_suffix =>
      ' para remover permanentemente sua conta e todos os dados.';

  @override
  String get settings_type_delete_hint => 'DELETE';

  @override
  String get settings_btn_delete_forever => 'Excluir Para Sempre';

  @override
  String get settings_password_dialog_title => 'Digite a Senha Novamente';

  @override
  String get settings_password_dialog_msg =>
      'Por segurança, digite sua senha novamente para confirmar a exclusão da conta.';

  @override
  String get settings_password_dialog_hint => 'Senha';

  @override
  String settings_footer_version(String version) {
    return 'Buddy $version';
  }

  @override
  String get settings_footer_tagline =>
      'Criado para um controle financeiro pessoal sem esforço';

  @override
  String get settings_export_csv => 'Exportar CSV';

  @override
  String get settings_export_csv_subtitle =>
      'Exportar transações para um arquivo CSV no padrão RFC-4180';

  @override
  String get csv_export_title => 'Exportar CSV';

  @override
  String get csv_export_range_all => 'Todo o período';

  @override
  String get csv_export_range_this_month => 'Este mês';

  @override
  String get csv_export_range_custom => 'Intervalo de datas personalizado';

  @override
  String get csv_export_select_range => 'Selecionar intervalo de datas';

  @override
  String get csv_export_empty => 'Nenhuma transação encontrada para exportar';

  @override
  String csv_export_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Exportadas $count transações',
      one: 'Exportada 1 transação',
    );
    return '$_temp0';
  }

  @override
  String get csv_export_share_subject => 'Exportação de Transações do Buddy';

  @override
  String csv_export_share_text(int count) {
    return 'Exportadas $count transações do Buddy';
  }

  @override
  String get csv_export_saved_title => 'Salvo em Downloads';

  @override
  String csv_export_saved_message(String fileName) {
    return 'Salvo em Downloads como $fileName';
  }

  @override
  String get common_share => 'Compartilhar';

  @override
  String get settings_import_csv => 'Importar arquivo CSV';

  @override
  String get settings_import_csv_subtitle =>
      'Importar transações de um arquivo CSV';

  @override
  String get csv_import_title => 'Importar CSV';

  @override
  String get csv_import_empty_file => 'O arquivo selecionado está vazio.';

  @override
  String get csv_excel_file_unsupported =>
      'Este é um arquivo Excel. Abra-o e use Salvar como > CSV, depois importe o arquivo CSV.';

  @override
  String csv_import_row_limit_exceeded(int count, int max) {
    return 'O arquivo contém $count linhas, excedendo o limite seguro de $max linhas.';
  }

  @override
  String get csv_import_format => 'Formato';

  @override
  String get csv_import_encoding => 'Codificação';

  @override
  String get csv_import_delimiter => 'Delimitador';

  @override
  String get csv_import_date_format => 'Formato de data';

  @override
  String get csv_import_format_autodetect => 'Detectar automaticamente';

  @override
  String get csv_import_format_buddy => 'Exportação do Buddy';

  @override
  String get csv_import_format_other => 'Outro arquivo CSV';

  @override
  String get csv_import_format_generic => 'Outro arquivo CSV';

  @override
  String get csv_import_delimiter_comma => 'Vírgula (,)';

  @override
  String get csv_import_delimiter_semicolon => 'Ponto e vírgula (;)';

  @override
  String get csv_import_delimiter_tab => 'Tabulação';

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
  String get csv_import_encoding_windows1252 => 'Windows-1252 (Ocidental)';

  @override
  String get csv_import_encoding_utf16 => 'UTF-16';

  @override
  String csv_import_ready_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prontas',
      one: '1 pronta',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count duplicadas',
      one: '1 duplicada',
    );
    return '$_temp0';
  }

  @override
  String csv_import_errors_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erros',
      one: '1 erro',
    );
    return '$_temp0';
  }

  @override
  String csv_import_transfers_skipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transferências ignoradas',
      one: '1 transferência ignorada',
    );
    return '$_temp0';
  }

  @override
  String csv_import_duplicates_title(int count) {
    return 'Duplicatas ignoradas ($count)';
  }

  @override
  String get csv_import_duplicates_toggle => 'Importar duplicatas mesmo assim';

  @override
  String csv_import_transfers_title(int count) {
    return 'Transferências ignoradas ($count)';
  }

  @override
  String get csv_import_transfers_toggle =>
      'Importar transferências mesmo assim';

  @override
  String csv_import_errors_title(int count) {
    return 'Linhas com erros ($count)';
  }

  @override
  String csv_import_preview_header(int shown, int total) {
    return 'Pré-visualização (Primeiras $shown de $total linhas)';
  }

  @override
  String get csv_import_category_mapping_title => 'Mapeamento de Categorias';

  @override
  String get csv_import_category_mapping_button => 'Mapear Categorias';

  @override
  String get csv_import_category_mapping_subtitle =>
      'Mapeie as categorias de origem para as categorias do Buddy';

  @override
  String get csv_import_column_mapping_title => 'Mapeamento de Colunas';

  @override
  String get csv_import_change_columns_button => 'Alterar colunas';

  @override
  String get csv_import_column_col_date => 'Data';

  @override
  String get csv_import_column_col_time => 'Hora';

  @override
  String get csv_import_column_col_amount => 'Valor';

  @override
  String get csv_import_column_col_income => 'Valor da receita';

  @override
  String get csv_import_column_col_expense => 'Valor da despesa';

  @override
  String get csv_import_column_col_type => 'Tipo';

  @override
  String get csv_import_column_col_category => 'Categoria';

  @override
  String get csv_import_column_col_note => 'Nota';

  @override
  String get csv_import_column_col_wallet => 'Carteira / Conta (ignorada)';

  @override
  String get csv_import_column_col_currency => 'Moeda (ignorada)';

  @override
  String get csv_import_column_col_ignore => 'Ignorar';

  @override
  String get csv_import_column_apply => 'Aplicar mapeamento de colunas';

  @override
  String get csv_import_column_required_error =>
      'Selecione as colunas de Data e Valor (ou Receita/Despesa separadas)';

  @override
  String csv_import_writes_count(int count) {
    return 'Gravações a realizar: $count';
  }

  @override
  String csv_import_button(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transações',
      one: '1 transação',
    );
    return 'Importar $_temp0';
  }

  @override
  String get csv_import_preview_mode_notice =>
      'Modo de pré-visualização de importação (Estágio B2). Nenhum dado foi gravado.';

  @override
  String csv_import_multi_wallet_warning(int count) {
    return 'Este arquivo contém $count carteiras/contas. Todas as transações serão importadas em sua única conta do Buddy.';
  }

  @override
  String csv_import_multi_currency_warning(int count) {
    return 'Este arquivo contém $count moedas. Todas as transações serão importadas em sua moeda atual.';
  }

  @override
  String csv_import_row_number(int number) {
    return 'Linha $number';
  }

  @override
  String get csv_import_cat_mapping_expense_section => 'Categorias de Despesas';

  @override
  String get csv_import_cat_mapping_income_section => 'Categorias de Receitas';

  @override
  String csv_import_cat_create_new(String name) {
    return 'Criar nova \"$name\"';
  }

  @override
  String get csv_import_cat_status_exact => 'Exata';

  @override
  String get csv_import_cat_status_alias => 'Correspondente';

  @override
  String get csv_import_cat_status_unmatched => 'Não correspondida';

  @override
  String get settings_undo_import => 'Desfazer Importação';

  @override
  String get settings_undo_import_subtitle =>
      'Reverter importações recentes de CSV e remover transações importadas';

  @override
  String get csv_import_progress_title => 'Importando Transações';

  @override
  String csv_import_progress_status(int completed, int total) {
    return 'Importando $completed de $total transações...';
  }

  @override
  String get csv_import_progress_offline =>
      'Salvo neste dispositivo, será sincronizado quando estiver online';

  @override
  String get csv_import_cancel_button => 'Cancelar';

  @override
  String get csv_import_cancel_confirm_title => 'Cancelar importação?';

  @override
  String get csv_import_cancel_confirm_message =>
      'Tem certeza de que deseja interromper a importação? Quaisquer transações já salvas permanecerão em sua conta e poderão ser desfeitas.';

  @override
  String get csv_import_cancel_confirm_yes => 'Cancelar Importação';

  @override
  String get csv_import_cancel_confirm_no => 'Continuar Importando';

  @override
  String get csv_import_success_title => 'Importação Concluída';

  @override
  String csv_import_success_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transações',
      one: '1 transação',
    );
    return 'Importada(s) com sucesso $_temp0';
  }

  @override
  String csv_import_success_offline_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transações salvas',
      one: '1 transação salva',
    );
    return '$_temp0 localmente. Sincronizará quando online.';
  }

  @override
  String csv_import_cancelled_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transações foram',
      one: '1 transação foi',
    );
    return 'Importação cancelada. $_temp0 salvas.';
  }

  @override
  String get csv_import_undo_action => 'Desfazer';

  @override
  String get csv_import_undo_title => 'Desfazer Importação';

  @override
  String get csv_import_undo_confirm_title => 'Excluir transações importadas?';

  @override
  String csv_import_undo_confirm_message(int count, String date) {
    return 'Tem certeza de que deseja excluir $count transações importadas em $date? Quaisquer edições feitas nelas também serão excluídas permanentemente.';
  }

  @override
  String csv_import_undo_delete_categories(int count) {
    return 'Também excluir categorias não utilizadas criadas durante esta importação ($count)';
  }

  @override
  String csv_import_undo_success(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transações importadas',
      one: '1 transação importada',
    );
    return 'Excluída(s) com sucesso $_temp0';
  }

  @override
  String get csv_import_undo_already_undone =>
      'Este lote de importação já foi desfeito';

  @override
  String get csv_import_no_batches_to_undo =>
      'Nenhuma importação recente disponível para desfazer';

  @override
  String get csv_import_select_batch_to_undo =>
      'Selecione uma Importação para Desfazer';

  @override
  String get csv_import_quota_warning =>
      'Importações grandes podem consumir uma cota diária significativa do Firebase';

  @override
  String get common_skip => 'Pular';

  @override
  String get common_continue => 'Continuar';

  @override
  String get common_now => 'agora';

  @override
  String get common_just_now => 'Agora mesmo';

  @override
  String get common_not_now => 'Agora não';

  @override
  String get auth_already_have_account => 'Já tem uma conta?  ';

  @override
  String get auth_sign_in => 'Entrar';

  @override
  String get onboarding_step0_headline => 'Escolha o seu idioma';

  @override
  String get onboarding_step0_body =>
      'Você pode alterar isso a qualquer momento nas Configurações.';

  @override
  String get onboarding_step1_headline =>
      'Onde você está localizado?\nEscolha sua moeda.';

  @override
  String get onboarding_step1_body =>
      'O rastreamento automático e os símbolos de moeda serão ajustados especificamente para o seu país.';

  @override
  String get onboarding_step2_headline => 'Seus gastos se\nregistram sozinhos.';

  @override
  String get onboarding_step2_body =>
      'Pague com qualquer banco ou carteira como de costume. O Buddy detecta o alerta de pagamento e o registra para você.';

  @override
  String get onboarding_step3_headline =>
      'Nós nunca lemos\nseus códigos de verificação.';

  @override
  String get onboarding_step3_body =>
      'Os alertas são filtrados no seu celular. Códigos de segurança bancários e conversas pessoais são ignorados.';

  @override
  String onboarding_step4_headline(String symbol) {
    return 'Todas as ferramentas pro.\n${symbol}0 para sempre.';
  }

  @override
  String get onboarding_step4_body =>
      'Mapas de calor, análises de categoria e controle de empréstimos entre amigos desbloqueados desde o primeiro dia.';

  @override
  String get onboarding_step4_cta => 'Comece a controlar grátis';

  @override
  String get onboarding_footer_free_forever =>
      'Gratuito para sempre. Sem anúncios. Privado por padrão.';

  @override
  String get onboarding_permission_title => 'Permitir acesso às notificações';

  @override
  String get onboarding_permission_body =>
      'O Buddy lê os alertas de pagamentos bancários no seu telefone para registrar as despesas para você. Códigos de segurança e conversas pessoais são ignorados, e você pode desativar isso quando quiser nas Configurações.';

  @override
  String get onboarding_permission_allow => 'Permitir e continuar';

  @override
  String get onboarding_stage_bank_alert => 'Alerta bancário';

  @override
  String onboarding_sample_paid(
    String amount,
    String merchant,
    String channel,
  ) {
    return 'Pago $amount para $merchant via $channel';
  }

  @override
  String get onboarding_categorized_and_logged => 'Categorizado e registrado';

  @override
  String get onboarding_reading_alert => 'Lendo o alerta…';

  @override
  String get onboarding_filter_active_title => 'Filtro no dispositivo ativo';

  @override
  String get onboarding_filter_active_subtitle =>
      'Apenas alertas de pagamento são usados. Nada mais.';

  @override
  String get onboarding_sample_otp_title => 'Seu código de login é 482910';

  @override
  String get onboarding_sample_otp_sub => 'SMS de código e senha';

  @override
  String get onboarding_badge_ignored => 'IGNORADO';

  @override
  String get onboarding_sample_chat_title => 'Oi, vamos almoçar juntos?';

  @override
  String get onboarding_sample_chat_sub => 'Conversa pessoal';

  @override
  String get onboarding_sample_bank_sub =>
      'Alerta de transação bancária verificada';

  @override
  String get onboarding_badge_logged => 'REGISTRADO';

  @override
  String get onboarding_tab_heatmaps => 'Mapas de Calor';

  @override
  String get onboarding_tab_borrow_lend => 'Empréstimos';

  @override
  String get onboarding_tab_categories => 'Categorias';

  @override
  String onboarding_heatmap_title(String month) {
    return 'Mapa de calor de gastos de $month';
  }

  @override
  String get onboarding_heatmap_daily_avg => 'Média diária';

  @override
  String onboarding_heatmap_peak(String monthShort) {
    return 'Pico ($monthShort 5)';
  }

  @override
  String get onboarding_debt_tracker_title => 'Controle de Empréstimos';

  @override
  String get onboarding_sample_debt_sub =>
      'Emprestado • Divisão da conta do jantar';

  @override
  String get onboarding_sample_debt_due => 'Vence em 3 dias';

  @override
  String get onboarding_sample_debt_settle => 'Quitar com 1 Toque';

  @override
  String get onboarding_top_categories_title =>
      'Principais Categorias de Gastos';

  @override
  String onboarding_categories_total(String symbol, String amount) {
    return 'Total de $symbol$amount';
  }

  @override
  String onboarding_category_pct_summary(int pct, int count) {
    return '$pct% do total • $count transações';
  }

  @override
  String onboarding_zero_forever(String symbol) {
    return '${symbol}0 / para sempre';
  }

  @override
  String get onboarding_no_subscriptions => 'Sem assinaturas. Sem anúncios.';

  @override
  String get onboarding_pro_unlocked =>
      'Todos os recursos pro desbloqueados desde o primeiro dia.';

  @override
  String get onboarding_country_title =>
      'Onde você está localizado?\nEscolha sua moeda.';

  @override
  String get onboarding_country_search_hint =>
      'Pesquise entre mais de 195 países ou moedas...';

  @override
  String get onboarding_country_no_match =>
      'Nenhum país correspondente encontrado';

  @override
  String get onboarding_country_no_match_hint =>
      'Toque em \"Outro\" nas opções acima ou verifique a ortografia';

  @override
  String onboarding_country_private_badge(String symbol) {
    return '100% Privado • Sem Login Bancário • ${symbol}0 Para Sempre';
  }

  @override
  String get onboarding_pride_title_in =>
      'Otimizado com orgulho para a Índia 🇮🇳';

  @override
  String get onboarding_pride_title_ae =>
      'Otimizado para os Emirados Árabes Unidos 🇦🇪';

  @override
  String get onboarding_pride_title_us =>
      'Desenvolvido para os Estados Unidos 🇺🇸';

  @override
  String get onboarding_pride_title_gb => 'Otimizado para o Reino Unido 🇬🇧';

  @override
  String get onboarding_pride_title_sa =>
      'Criado com orgulho para a Arábia Saudita 🇸🇦';

  @override
  String get onboarding_pride_title_ca => 'Otimizado para o Canadá 🇨🇦';

  @override
  String get onboarding_pride_title_au => 'Otimizado para a Austrália 🇦🇺';

  @override
  String get onboarding_pride_title_sg => 'Otimizado para Cingapura 🇸🇬';

  @override
  String get onboarding_pride_title_pk => 'Otimizado para o Paquistão 🇵🇰';

  @override
  String get onboarding_pride_title_bd => 'Otimizado para Bangladesh 🇧🇩';

  @override
  String get onboarding_pride_title_ng => 'Otimizado para a Nigéria 🇳🇬';

  @override
  String get onboarding_pride_title_ke => 'Otimizado para o Quênia 🇰🇪';

  @override
  String get onboarding_pride_title_de => 'Otimizado para a Alemanha 🇩🇪';

  @override
  String get onboarding_pride_title_fr => 'Otimizado para a França 🇫🇷';

  @override
  String get onboarding_pride_title_jp => 'Otimizado para o Japão 🇯🇵';

  @override
  String get onboarding_pride_title_br => 'Otimizado para o Brasil 🇧🇷';

  @override
  String onboarding_pride_title_generic(String name, String flag) {
    return 'Otimizado para $name $flag';
  }

  @override
  String get onboarding_pride_sub_in =>
      'Detecta automaticamente UPI e mais de 40 bancos indianos em ₹ (INR)';

  @override
  String get onboarding_pride_sub_ae =>
      'Detecta automaticamente ENBD, ADCB, FAB e cartões em AED';

  @override
  String get onboarding_pride_sub_us =>
      'Detecta automaticamente Chase, BoA, Amex e Apple Pay em \$';

  @override
  String get onboarding_pride_sub_gb =>
      'Detecta automaticamente Monzo, Barclays, Revolut e cartões em £';

  @override
  String get onboarding_pride_sub_sa =>
      'Detecta automaticamente Al Rajhi, SNB, Riyad e mada em SAR';

  @override
  String get onboarding_pride_sub_ca =>
      'Detecta automaticamente RBC, TD, Scotiabank e Interac em CA\$';

  @override
  String get onboarding_pride_sub_au =>
      'Detecta automaticamente CommBank, ANZ, NAB e cartões em A\$';

  @override
  String get onboarding_pride_sub_sg =>
      'Detecta automaticamente DBS, OCBC, UOB e PayNow em S\$';

  @override
  String get onboarding_pride_sub_pk =>
      'Detecta automaticamente HBL, Meezan, Raast e JazzCash em Rs';

  @override
  String get onboarding_pride_sub_bd =>
      'Detecta automaticamente bKash, Nagad e bancos locais em ৳';

  @override
  String get onboarding_pride_sub_ng =>
      'Detecta automaticamente GTBank, Access, Zenith e transferências em ₦';

  @override
  String get onboarding_pride_sub_ke =>
      'Detecta automaticamente M-PESA e alertas de bancos quenianos em KSh';

  @override
  String onboarding_pride_sub_generic(String symbol, String code) {
    return 'Rastreamento 100% no dispositivo e privado em $symbol ($code)';
  }

  @override
  String get category_food_and_dining => 'Alimentação e Restaurantes';

  @override
  String get category_groceries => 'Supermercado';

  @override
  String get category_transport => 'Transporte';

  @override
  String get category_fuel => 'Combustível';

  @override
  String get category_gym_and_fitness => 'Academia e Fitness';

  @override
  String get category_medical => 'Saúde e Medicina';

  @override
  String get category_education => 'Educação';

  @override
  String get category_rent => 'Aluguel';

  @override
  String get category_bills_and_utilities => 'Contas e Serviços';

  @override
  String get category_recharge => 'Recarga';

  @override
  String get category_coffee => 'Café';

  @override
  String get category_travel => 'Viagens';

  @override
  String get category_party => 'Festas e Lazer';

  @override
  String get category_gifts_and_charity => 'Presentes e Doações';

  @override
  String get category_subscriptions => 'Assinaturas';

  @override
  String get category_local_food => 'Comida Local';

  @override
  String get category_wifi => 'Wi-Fi';

  @override
  String get category_lending => 'Empréstimos Concedidos';

  @override
  String get category_salary => 'Salário';

  @override
  String get category_freelance => 'Freelance';

  @override
  String get category_business => 'Negócios';

  @override
  String get category_investment => 'Investimentos';

  @override
  String get category_interest => 'Juros';

  @override
  String get category_refund => 'Reembolso';

  @override
  String get category_gift => 'Presente';

  @override
  String get category_cashback => 'Cashback';

  @override
  String get category_rental_income => 'Renda de Aluguel';

  @override
  String get category_borrowing => 'Empréstimos Obtidos';

  @override
  String get category_other => 'Outros';

  @override
  String get type_income => 'Receita';

  @override
  String get type_expense => 'Despesa';

  @override
  String onboarding_step_indicator(int current, int total) {
    return 'Passo $current de $total';
  }

  @override
  String get auth_sign_in_button => 'Entrar';

  @override
  String get auth_create_account => 'Criar conta';

  @override
  String get auth_no_internet =>
      'Sem conexão com a internet. Verifique sua rede.';

  @override
  String get auth_login_success => 'Sessão iniciada com sucesso!';

  @override
  String get auth_google_success => 'Sessão iniciada com o Google com sucesso!';

  @override
  String get auth_sign_in_cancelled => 'Início de sessão cancelado';

  @override
  String get auth_guest_success => 'Continuando como convidado';

  @override
  String get auth_enter_email_first =>
      'Primeiro, digite seu endereço de e-mail no campo acima';

  @override
  String get auth_password_reset_sent =>
      'Link de redefinição de senha enviado! Verifique sua caixa de entrada.';

  @override
  String get auth_welcome_back => 'Bem-vindo de volta';

  @override
  String get auth_sign_in_subtitle => 'Entre na sua conta do Buddy';

  @override
  String get auth_label_email_address => 'ENDEREÇO DE E-MAIL';

  @override
  String get auth_hint_email => 'Digite seu e-mail ';

  @override
  String get auth_error_enter_email => 'Por favor, digite seu e-mail';

  @override
  String get auth_error_valid_email => 'Digite um endereço de e-mail válido';

  @override
  String get auth_label_password => 'SENHA';

  @override
  String get auth_hint_password => 'Digite sua senha';

  @override
  String get auth_error_enter_password => 'Por favor, digite sua senha';

  @override
  String get auth_error_password_min_length =>
      'A senha deve ter pelo menos 6 caracteres';

  @override
  String get auth_forgot_password => 'Esqueceu a senha?';

  @override
  String get auth_signing_in => 'Entrando...';

  @override
  String get auth_or_continue_with => 'OU CONTINUE COM';

  @override
  String get auth_google => 'Google';

  @override
  String get auth_guest => 'Convidado';

  @override
  String get auth_dont_have_account => 'Não tem uma conta? ';

  @override
  String get auth_signup_success => 'Conta criada com sucesso!';

  @override
  String get auth_signup_subtitle =>
      'Comece a controlar seu dinheiro facilmente';

  @override
  String get auth_label_full_name => 'NOME COMPLETO';

  @override
  String get auth_hint_full_name => 'Digite seu nome completo';

  @override
  String get auth_error_enter_name => 'Por favor, digite seu nome';

  @override
  String get auth_error_name_min_length =>
      'O nome deve ter pelo menos 2 caracteres';

  @override
  String get auth_hint_email_example => 'nome@exemplo.com';

  @override
  String get auth_hint_password_min => 'Pelo menos 6 caracteres';

  @override
  String get auth_error_enter_password_signup => 'Por favor, digite uma senha';

  @override
  String get auth_label_confirm_password => 'CONFIRMAR SENHA';

  @override
  String get auth_hint_confirm_password => 'Digite sua senha novamente';

  @override
  String get auth_error_confirm_password => 'Por favor, confirme sua senha';

  @override
  String get auth_error_passwords_do_not_match => 'As senhas não coincidem';

  @override
  String get auth_creating_account => 'Criando conta...';

  @override
  String get common_or => 'OU';

  @override
  String get auth_continue_with_google => 'Continuar com o Google';

  @override
  String get auth_already_have_account_prompt => 'Já tem uma conta? ';

  @override
  String get auth_explore_as_guest => 'Explorar como Convidado sem entrar';

  @override
  String get auth_password_weak => 'Fraca (use 8+ caracteres e números)';

  @override
  String get auth_password_good => 'Boa senha';

  @override
  String get auth_password_strong => 'Senha forte';

  @override
  String get auth_password_min_chars => 'Mínimo de 6 caracteres';

  @override
  String get auth_trust_encryption =>
      'Criptografia AES de 256 bits  •  Foco offline  •  Privado';

  @override
  String get auth_trust_consent =>
      'Seus dados financeiros nunca saem do seu dispositivo sem o seu consentimento.';

  @override
  String get date_today => 'Hoje';

  @override
  String get date_yesterday => 'Ontem';

  @override
  String get home_greeting_morning => 'Bom dia,';

  @override
  String get home_greeting_afternoon => 'Boa tarde,';

  @override
  String get home_greeting_evening => 'Boa noite,';

  @override
  String get home_balance_label => 'Saldo';

  @override
  String get home_monthly_income_label => 'Receitas mensais';

  @override
  String get home_monthly_expenses_label => 'Despesas mensais';

  @override
  String get home_tab_balance => 'Saldo';

  @override
  String get home_tab_income => 'Receitas';

  @override
  String get home_tab_expense => 'Despesas';

  @override
  String get home_badge_net_available => 'Líquido disponível';

  @override
  String get home_badge_deficit => 'Déficit neste mês';

  @override
  String get home_badge_received => 'Total recebido neste mês';

  @override
  String get home_badge_spent => 'Total gasto neste mês';

  @override
  String get home_badge_debts_excluded => 'Dívidas excluídas';

  @override
  String get home_header_recent_income => 'Receitas recentes';

  @override
  String get home_header_recent_expenses => 'Despesas recentes';

  @override
  String get home_header_recent_transactions => 'Transações recentes';

  @override
  String get home_header_history => 'Histórico';

  @override
  String get home_empty_income_title => 'Nenhuma transação de receita';

  @override
  String get home_empty_expenses_title => 'Nenhuma transação de despesa';

  @override
  String get home_empty_transactions_title => 'Nenhuma transação ainda';

  @override
  String get home_empty_income_sub =>
      'Toque para adicionar uma transação de receita';

  @override
  String get home_empty_expenses_sub =>
      'Toque para adicionar uma transação de despesa';

  @override
  String get home_empty_transactions_sub =>
      'Toque para adicionar sua primeira transação';

  @override
  String get home_cta_view_all_income => 'Ver todas as receitas no Histórico';

  @override
  String get home_cta_view_all_expenses => 'Ver todas as despesas no Histórico';

  @override
  String get home_cta_view_all_transactions =>
      'Ver todas as transações no Histórico';

  @override
  String get home_prompt_active_snackbar =>
      'O rastreamento automático está ativo! Alertas de bancos e pagamentos serão registrados automaticamente.';

  @override
  String get home_prompt_title => 'Ativar rastreamento automático?';

  @override
  String get home_prompt_desc =>
      'O Buddy pode monitorar seus gastos automaticamente lendo com segurança as notificações bancárias, para que você nunca precise registrá-los manualmente.';

  @override
  String get home_prompt_f1_title => 'Instantâneo e sem esforço';

  @override
  String get home_prompt_f1_desc =>
      'Registra despesas automaticamente a partir de apps de pagamento e SMS';

  @override
  String get home_prompt_f2_title => '100% privado e no dispositivo';

  @override
  String get home_prompt_f2_desc =>
      'As notificações são lidas localmente. Nenhum dado de SMS sai do seu aparelho';

  @override
  String get home_prompt_f3_title => 'Controle total a qualquer momento';

  @override
  String get home_prompt_f3_desc =>
      'Pause ou desative quando quiser nas Configurações';

  @override
  String get home_prompt_enable_snackbar =>
      'Ative o \"Buddy\" nas configurações de Acesso a Notificações para iniciar o rastreamento automático!';

  @override
  String get home_prompt_btn_turn_on => 'Ativar rastreamento automático';

  @override
  String get home_prompt_btn_maybe_later => 'Talvez mais tarde';

  @override
  String get txn_edit_title => 'Editar transação';

  @override
  String get txn_new_title => 'Nova transação';

  @override
  String get txn_record_expense_subtitle => 'Registre uma despesa realizada';

  @override
  String get txn_record_income_subtitle => 'Registre uma receita recebida';

  @override
  String get txn_amount_label => 'Valor';

  @override
  String get txn_category_label => 'Categoria';

  @override
  String get txn_note_optional_label => 'Nota (opcional)';

  @override
  String get txn_date_label => 'Data';

  @override
  String get txn_note_hint => 'ex.: Almoço com amigos, Supermercado...';

  @override
  String txn_view_all_categories(int count) {
    return 'Ver todas ($count)';
  }

  @override
  String txn_more_count(int count) {
    return 'Mais ($count)';
  }

  @override
  String get txn_category_selected => 'Selecionada';

  @override
  String get txn_more_categories => 'Mais categorias';

  @override
  String txn_more_options_count(int count) {
    return '+$count mais opções';
  }

  @override
  String get txn_view_all_category_options =>
      'Ver todas as opções de categoria';

  @override
  String get txn_expense_categories_title => 'Categorias de despesas';

  @override
  String get txn_income_categories_title => 'Categorias de receitas';

  @override
  String txn_categories_available(int count) {
    return '$count categorias disponíveis';
  }

  @override
  String get txn_search_categories_hint => 'Pesquisar categorias...';

  @override
  String get txn_no_categories_found => 'Nenhuma categoria encontrada';

  @override
  String get txn_delete_category_title => 'Excluir categoria?';

  @override
  String txn_delete_category_confirm(String name) {
    return 'Tem certeza de que deseja excluir \"$name\"?\n\nAs transações existentes com esta categoria permanecerão intactas, mas esta categoria será removida da sua lista.';
  }

  @override
  String txn_category_deleted(String name) {
    return 'Categoria \"$name\" excluída';
  }

  @override
  String txn_delete_category_error(String error) {
    return 'Falha ao excluir categoria: $error';
  }

  @override
  String get txn_update_expense => 'Atualizar despesa';

  @override
  String get txn_update_income => 'Atualizar receita';

  @override
  String get txn_save_expense => 'Salvar despesa';

  @override
  String get txn_save_income => 'Salvar receita';

  @override
  String get txn_error_enter_amount => 'Por favor, insira um valor';

  @override
  String get txn_error_valid_amount => 'Por favor, insira um valor válido';

  @override
  String get txn_error_select_category => 'Por favor, selecione uma categoria';

  @override
  String get txn_updated_online => 'Transação atualizada!';

  @override
  String get txn_updated_offline =>
      'Transação atualizada localmente! (Será sincronizada quando estiver online)';

  @override
  String get txn_saved_online => 'Transação salva!';

  @override
  String get txn_saved_offline =>
      'Transação salva localmente! (Será sincronizada quando estiver online)';

  @override
  String get txn_save_failed => 'Falha ao salvar. Tente novamente.';

  @override
  String get cat_create_title => 'Criar categoria';

  @override
  String get cat_add_custom_expense =>
      'Adicionar uma categoria de despesa personalizada';

  @override
  String get cat_add_custom_income =>
      'Adicionar uma categoria de receita personalizada';

  @override
  String get cat_preview_default => 'Pré-visualização da categoria';

  @override
  String get cat_expense_custom_subtitle => 'Despesa • Categoria personalizada';

  @override
  String get cat_income_custom_subtitle => 'Receita • Categoria personalizada';

  @override
  String get cat_preview_badge => 'PRÉ-VISUALIZAÇÃO';

  @override
  String get cat_name_label => 'Nome da categoria';

  @override
  String get cat_name_hint => 'ex.: Starbucks, Livros, Academia';

  @override
  String get cat_color_label => 'Cor da categoria';

  @override
  String get cat_choose_icon_label => 'Escolher ícone';

  @override
  String get cat_save_button => 'Salvar categoria';

  @override
  String cat_added_success(String name) {
    return 'Categoria \"$name\" adicionada';
  }

  @override
  String get detail_appbar_title => 'Detalhes da transação';

  @override
  String get detail_subtitle_income => 'Receita • Registrada no Buddy';

  @override
  String get detail_subtitle_expense => 'Despesa • Registrada no Buddy';

  @override
  String get detail_badge_auto => 'Automático';

  @override
  String get detail_total_income_received => 'Total de receitas recebidas';

  @override
  String get detail_total_amount_spent => 'Valor total gasto';

  @override
  String get detail_recorded_in_buddy => 'Registrado no Buddy';

  @override
  String get detail_meta_time_label => 'Hora';

  @override
  String get detail_meta_time_subvalue => 'Registrado às';

  @override
  String get detail_meta_category_subvalue => 'Classificação';

  @override
  String get detail_meta_id_label => 'ID da transação';

  @override
  String get detail_meta_id_subvalue => 'Referência do sistema';

  @override
  String get detail_entry_source_header => 'FONTE DO REGISTRO';

  @override
  String get detail_source_manual_name => 'Entrada manual';

  @override
  String get detail_source_manual_sub => 'Criada manualmente no Buddy';

  @override
  String get detail_source_manual_badge => 'Manual';

  @override
  String get detail_source_bank_sms => 'SMS bancário';

  @override
  String get detail_source_smart_auto => 'Detecção inteligente automática';

  @override
  String get detail_source_auto_payment =>
      'Pagamento detectado automaticamente';

  @override
  String get detail_source_auto_bank_alert =>
      'Alerta bancário detectado automaticamente';

  @override
  String get detail_source_smart_sms => 'Detecção inteligente por SMS';

  @override
  String get detail_source_auto_sms => 'Detectado automaticamente via SMS';

  @override
  String get detail_source_auto_generic => 'Detectado automaticamente';

  @override
  String get detail_source_auto_app => 'Aplicativo detectado automaticamente';

  @override
  String get detail_source_auto_card =>
      'Cartão/pagamento detectado automaticamente';

  @override
  String get detail_notes_and_remarks => 'NOTAS E OBSERVAÇÕES';

  @override
  String get detail_open_receipt => 'Abrir comprovante';

  @override
  String get detail_sheet_title => 'Comprovante e exportação';

  @override
  String get detail_sheet_subtitle => 'Extrato digital em PDF pronto';

  @override
  String get detail_action_open_title => 'Abrir documento';

  @override
  String get detail_action_open_sub =>
      'Ver comprovante em alta resolução no dispositivo';

  @override
  String get detail_action_share_title => 'Compartilhar comprovante em PDF';

  @override
  String get detail_action_share_sub =>
      'Enviar via WhatsApp, E-mail, Telegram ou AirDrop';

  @override
  String get detail_action_print_title => 'Imprimir comprovante';

  @override
  String get detail_action_print_sub =>
      'Enviar para uma impressora sem fio conectada';

  @override
  String get detail_delete_title => 'Excluir transação?';

  @override
  String get detail_delete_confirm =>
      'Tem certeza de que deseja excluir esta transação? Esta ação não pode ser desfeita.';

  @override
  String detail_pdf_error(String error) {
    return 'Erro ao gerar PDF: $error';
  }

  @override
  String get filtered_title_all => 'Todas as transações';

  @override
  String get filtered_title_income => 'Transações de receita';

  @override
  String get filtered_title_expense => 'Transações de despesa';

  @override
  String get filtered_toggle_today => 'Hoje';

  @override
  String get filtered_toggle_this_month => 'Este mês';

  @override
  String get filtered_total_label => 'Total';

  @override
  String get filtered_empty_all => 'Nenhuma transação';

  @override
  String get filtered_empty_income => 'Nenhuma transação de receita';

  @override
  String get filtered_empty_expense => 'Nenhuma transação de despesa';

  @override
  String filtered_empty_for_date(String date) {
    return 'para $date';
  }

  @override
  String get stats_appbar_title => 'Estatísticas';

  @override
  String get stats_pdf_no_txns =>
      'Nenhuma transação encontrada para este período';

  @override
  String get stats_report_daily => 'Relatório diário';

  @override
  String get stats_report_weekly => 'Relatório semanal';

  @override
  String get stats_report_monthly => 'Relatório mensal';

  @override
  String get stats_report_yearly => 'Relatório anual';

  @override
  String get stats_report_ready => 'Relatório pronto';

  @override
  String get stats_pdf_open => 'Abrir PDF';

  @override
  String get stats_pdf_share => 'Compartilhar PDF';

  @override
  String get stats_pdf_print => 'Imprimir PDF';

  @override
  String get stats_picker_select_day => 'Selecionar dia';

  @override
  String get stats_picker_select_week => 'Selecionar semana';

  @override
  String get stats_picker_select_month => 'Selecionar mês';

  @override
  String get stats_picker_select_year => 'Selecionar ano';

  @override
  String get stats_this_week => 'Esta semana';

  @override
  String get stats_last_week => 'Semana passada';

  @override
  String get stats_period_day => 'Dia';

  @override
  String get stats_period_week => 'Semana';

  @override
  String get stats_period_month => 'Mês';

  @override
  String get stats_period_year => 'Ano';

  @override
  String get stats_mode_chart => 'Gráfico';

  @override
  String get stats_mode_calendar => 'Calendário';

  @override
  String get stats_total_spent => 'Total gasto';

  @override
  String get stats_total_earned => 'Total recebido';

  @override
  String stats_pct_of_total(String pct) {
    return '$pct% do total';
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
      other: '$countString categorias',
      one: '1 categoria',
    );
    return '$_temp0';
  }

  @override
  String get stats_compare_yesterday => 'ontem';

  @override
  String get stats_compare_last_week => 'semana passada';

  @override
  String get stats_compare_last_month => 'mês passado';

  @override
  String get stats_compare_last_year => 'ano passado';

  @override
  String stats_reset_filter(String name) {
    return 'Redefinir: $name';
  }

  @override
  String stats_vs_comparison(String pct, String period) {
    return '$pct% vs $period';
  }

  @override
  String get stats_tap_slice_to_filter => 'Toque em uma fatia para filtrar';

  @override
  String get stats_no_txns_today => 'Nenhuma transação registrada para hoje';

  @override
  String stats_nothing_recorded(String range) {
    return 'Nada registrado para $range';
  }

  @override
  String get stats_category_breakdown => 'Detalhamento por categoria';

  @override
  String get stats_reset => 'Redefinir';

  @override
  String get stats_peak_none => 'Nenhum';

  @override
  String get stats_avg_txn => 'Média / Transação';

  @override
  String stats_avg_sub_day(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString transações hoje',
      one: '1 transação hoje',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_monthly => 'Média mensal';

  @override
  String stats_avg_sub_year(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString meses ativos',
      one: '1 mês ativo',
    );
    return '$_temp0';
  }

  @override
  String get stats_avg_daily => 'Média diária';

  @override
  String stats_avg_sub_month(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dias ativos',
      one: '1 dia ativo',
    );
    return '$_temp0';
  }

  @override
  String get stats_peak_spend => 'Pico de gastos';

  @override
  String get stats_peak_income => 'Pico de receitas';

  @override
  String stats_peak_label(String label) {
    return 'Pico · $label';
  }

  @override
  String get stats_no_activity => 'Sem atividade';

  @override
  String stats_txn_count(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString transações',
      one: '1 transação',
    );
    return '$_temp0';
  }

  @override
  String get stats_empty_title_expense => 'Nenhuma despesa aqui';

  @override
  String get stats_empty_title_income => 'Nenhuma receita aqui';

  @override
  String get stats_empty_sub => 'Use as setas acima para olhar outro período.';

  @override
  String get stats_no_txns_found => 'Nenhuma transação encontrada.';

  @override
  String get debt_snack_separate_on =>
      'Modo Separado ATIVADO: As dívidas não afetarão o saldo da sua carteira principal';

  @override
  String get debt_snack_separate_off =>
      'Modo Combinado: As dívidas são somadas ao saldo da sua carteira principal';

  @override
  String get debt_title => 'Empréstimos';

  @override
  String get debt_subtitle =>
      'Acompanhe dívidas, empréstimos e pagamentos com amigos';

  @override
  String get debt_separate_toggle => 'Separar';

  @override
  String get debt_hero_net_balance => 'Saldo Líquido';

  @override
  String get debt_hero_to_receive_lent => 'A Receber (Emprestado)';

  @override
  String get debt_hero_to_pay_borrowed => 'A Pagar (Tomado)';

  @override
  String get debt_hero_all_settled => 'Tudo Quitado';

  @override
  String get debt_hero_you_are_owed_net => 'Você tem a receber líquido';

  @override
  String get debt_hero_you_owe_net => 'Você deve líquido';

  @override
  String get debt_hero_no_pending_dues => 'Sem Pendências';

  @override
  String debt_hero_pending_to_receive(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pendentes a receber',
      one: '1 pendente a receber',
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
      other: '$countString pendentes a pagar',
      one: '1 pendente a pagar',
    );
    return '$_temp0';
  }

  @override
  String get debt_tab_to_receive => 'A Receber';

  @override
  String get debt_tab_to_pay => 'A Pagar';

  @override
  String get debt_sync_dialog_title => 'Manter Dívidas Separadas?';

  @override
  String get debt_sync_dialog_subtitle =>
      'Escolha se o dinheiro de empréstimos pessoais altera o saldo da sua carteira principal.';

  @override
  String get debt_sync_keep_separate => 'Manter Separadas';

  @override
  String get debt_sync_on_desc =>
      'ATIVADO: As pendências ficam apenas nesta aba';

  @override
  String get debt_sync_off_desc =>
      'DESATIVADO (Padrão): As pendências são combinadas com o saldo da sua carteira';

  @override
  String get debt_sync_bullet1_title =>
      'Quando DESATIVADO (Padrão — Combinado)';

  @override
  String get debt_sync_bullet1_desc =>
      'O dinheiro que amigos lhe devem é somado ao seu saldo total. O dinheiro que você deve aos outros é subtraído. Ambos refletem na tela Inicial e nas Estatísticas.';

  @override
  String get debt_sync_bullet2_title => 'Quando ATIVADO (Separado)';

  @override
  String get debt_sync_bullet2_desc =>
      'Os empréstimos ficam apenas nesta aba. O saldo da sua carteira principal e as estatísticas ignorarão completamente essas dívidas com amigos.';

  @override
  String get debt_sync_bullet3_title => 'Salvo na Sua Conta';

  @override
  String get debt_sync_bullet3_desc =>
      'Sua escolha é lembrada automaticamente mesmo ao reiniciar ou reinstalar o aplicativo.';

  @override
  String get debt_sync_got_it => 'Entendi';

  @override
  String get debt_status_all => 'Todos';

  @override
  String get debt_status_pending => 'Pendentes';

  @override
  String get debt_status_settled => 'Quitados';

  @override
  String debt_status_paid_on_time_with_date(String date) {
    return 'Pago em dia ($date)';
  }

  @override
  String get debt_status_paid_on_time => 'Pago em dia';

  @override
  String debt_status_paid_late_with_date(num days, String date) {
    return 'Pago com ${days}d de atraso ($date)';
  }

  @override
  String debt_status_paid_late(num days) {
    return 'Pago com ${days}d de atraso';
  }

  @override
  String debt_status_settled_on_date(String date) {
    return 'Quitado em $date';
  }

  @override
  String get debt_status_settled_alone => 'Quitado';

  @override
  String get debt_status_due_today => 'Vence Hoje!';

  @override
  String debt_status_overdue_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Atrasado há $count dias',
      one: 'Atrasado há 1 dia',
    );
    return '$_temp0';
  }

  @override
  String get debt_status_due_tomorrow => 'Vence amanhã';

  @override
  String debt_status_due_in_days(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vence em $count dias',
      one: 'Vence em 1 dia',
    );
    return '$_temp0';
  }

  @override
  String get debt_fallback_friend_lent => 'Amigo (Emprestado)';

  @override
  String get debt_fallback_friend_borrowed => 'Amigo (Tomado)';

  @override
  String debt_given_on_date(String date) {
    return 'Emprestado em $date';
  }

  @override
  String debt_taken_on_date(String date) {
    return 'Recebido em $date';
  }

  @override
  String get debt_repayment_progress => 'Progresso do Pagamento';

  @override
  String debt_repayment_progress_desc(num percent, String paid, String total) {
    return '$percent% • Pago $paid de $total';
  }

  @override
  String debt_repay_date(String date) {
    return 'Pagar até: $date';
  }

  @override
  String get debt_action_remind => 'Lembrar';

  @override
  String get debt_action_settle => 'Quitar';

  @override
  String get debt_action_repay => 'Pagar';

  @override
  String get debt_action_reopen => 'Reabrir';

  @override
  String get debt_empty_filtered_title => 'Nenhum registro correspondente';

  @override
  String get debt_empty_title => 'Nenhum registro de empréstimo ainda';

  @override
  String get debt_empty_filtered_subtitle =>
      'Tente selecionar um filtro diferente acima';

  @override
  String get debt_empty_subtitle =>
      'Empreste dinheiro para amigos ou controle o que você deve.\nRastreamento automático de receitas e despesas integrado!';

  @override
  String get debt_empty_show_all => 'Mostrar Todos os Registros';

  @override
  String get debt_empty_add_first => 'Adicionar Primeiro Registro';

  @override
  String get debt_tab_lent => 'Emprestado';

  @override
  String get debt_tab_borrowed => 'Tomado Emprestado';

  @override
  String get debt_sheet_edit_title => 'Editar Registro de Dívida';

  @override
  String get debt_sheet_new_lent_title => 'Novo Registro de Empréstimo';

  @override
  String get debt_sheet_new_borrow_title => 'Novo Registro de Dívida';

  @override
  String get debt_sheet_lent_sub =>
      'Registre o dinheiro que você deu para receber mais tarde';

  @override
  String get debt_sheet_borrow_sub =>
      'Registre o dinheiro que você pegou emprestado para pagar mais tarde';

  @override
  String get debt_contact_select_title => 'Selecionar Contato Anterior';

  @override
  String get debt_contact_search_hint => 'Pesquisar nome do contato...';

  @override
  String get debt_contact_empty => 'Nenhum contato encontrado';

  @override
  String debt_contact_record_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros pendentes',
      one: '1 registro pendente',
    );
    return '$_temp0';
  }

  @override
  String get debt_date_repayment => 'Data do Pagamento';

  @override
  String get debt_date_lent => 'Data do Empréstimo';

  @override
  String get debt_date_borrowed => 'Data da Dívida';

  @override
  String get debt_error_enter_valid_amount =>
      'Por favor, insira um valor válido';

  @override
  String get debt_error_enter_contact => 'Por favor, insira o nome do contato';

  @override
  String get debt_snack_updated_offline =>
      'Registro atualizado localmente! (Será sincronizado quando estiver online)';

  @override
  String get debt_snack_saved_offline =>
      'Registro salvo localmente! (Será sincronizado quando estiver online)';

  @override
  String get debt_snack_updated => 'Registro atualizado!';

  @override
  String get debt_snack_lent_saved => 'Registro de empréstimo salvo!';

  @override
  String get debt_snack_borrow_saved => 'Registro de dívida salvo!';

  @override
  String debt_snack_save_failed(String error) {
    return 'Falha ao salvar: $error';
  }

  @override
  String get debt_error_enter_amount => 'Insira o valor';

  @override
  String get debt_error_enter_valid_number => 'Insira um número válido';

  @override
  String get debt_amount_label => 'Valor';

  @override
  String get debt_contact_hint_lent => 'Nome do amigo ou contato';

  @override
  String get debt_contact_hint_borrow => 'Nome de quem emprestou ou contato';

  @override
  String get debt_error_contact_required => 'O nome do contato é obrigatório';

  @override
  String get debt_contact_recent_label => 'Recentes:';

  @override
  String get debt_contact_suggestions_label => 'Sugestões:';

  @override
  String debt_contact_more_count(int count) {
    return '+$count mais';
  }

  @override
  String get debt_timeline_title => 'Cronograma de Pagamento';

  @override
  String get debt_timeline_overdue => 'Atrasado';

  @override
  String debt_timeline_days_remaining(int days) {
    return '${days}d restantes';
  }

  @override
  String debt_timeline_in_days(int days) {
    return 'Em $days dias';
  }

  @override
  String get debt_quick_3_days => '+3 Dias';

  @override
  String get debt_quick_1_week => '+1 Semana';

  @override
  String get debt_quick_2_weeks => '+2 Semanas';

  @override
  String get debt_quick_1_month => '+1 Mês';

  @override
  String get debt_urgency_flexible => 'Flexível';

  @override
  String get debt_urgency_normal => 'Normal';

  @override
  String get debt_urgency_strict => 'Rigoroso';

  @override
  String get debt_note_hint => 'Nota ou motivo (opcional)';

  @override
  String get debt_remind_switch_label => 'Lembrar no dia do vencimento';

  @override
  String get debt_btn_update => 'Atualizar Registro';

  @override
  String get debt_btn_save_lent => 'Salvar Registro de Empréstimo';

  @override
  String get debt_btn_save_borrow => 'Salvar Registro de Dívida';

  @override
  String debt_reminder_subject(String amount) {
    return 'Lembrete Amigável de Pagamento ($amount)';
  }

  @override
  String debt_reminder_msg(
    String name,
    String amount,
    String date,
    String dueDate,
  ) {
    return 'Olá $name,\n\nTudo bem? Apenas um lembrete amigável referente ao valor de $amount emprestado em $date.\nConforme combinamos, a data prevista para devolução era $dueDate.\n\nPor favor, me avise quando for conveniente fazer a transferência. Obrigado!';
  }

  @override
  String debt_snack_share_failed(String error) {
    return 'Falha ao abrir compartilhamento: $error';
  }

  @override
  String get debt_settle_title_lent => 'Quitar Valor Emprestado';

  @override
  String get debt_settle_title_borrow => 'Registrar Pagamento';

  @override
  String debt_settle_sub(String name, String remaining) {
    return '$name • Restante: $remaining';
  }

  @override
  String get debt_settle_prompt_lent => 'Quanto foi pago de volta?';

  @override
  String get debt_settle_prompt_borrow => 'Quanto você está pagando?';

  @override
  String get debt_settle_full_chip => 'Total';

  @override
  String get debt_settle_note_hint =>
      'Nota (opcional, ex.: Pix, Dinheiro, Parte 1)';

  @override
  String get debt_settle_label_settling => 'Quitando';

  @override
  String get debt_settle_label_fully_settled => '✅ Totalmente Quitado';

  @override
  String get debt_settle_label_remaining => 'Restante';

  @override
  String get debt_settle_value_done => 'Concluído!';

  @override
  String get debt_settle_record_as_income =>
      'Registrar como Receita no seu controle';

  @override
  String get debt_settle_record_as_expense =>
      'Registrar como Despesa no seu controle';

  @override
  String get debt_snack_fully_settled => 'Totalmente quitado!';

  @override
  String debt_snack_partial_payment(String amount) {
    return 'Pagamento parcial de $amount registrado.';
  }

  @override
  String get debt_btn_confirm_full_settlement => 'Confirmar Quitação Total';

  @override
  String get debt_btn_confirm_full_repayment => 'Confirmar Pagamento Total';

  @override
  String get debt_btn_record_partial_settlement =>
      'Registrar Liquidação Parcial';

  @override
  String get debt_btn_record_partial_repayment => 'Registrar Pagamento Parcial';

  @override
  String get debt_snack_reopened => 'Registro reaberto como pendente';

  @override
  String get debt_detail_title => 'Detalhes da Dívida';

  @override
  String debt_detail_sub_lent(String name) {
    return '$name • Dinheiro Emprestado';
  }

  @override
  String debt_detail_sub_borrowed(String name) {
    return '$name • Dinheiro Tomado Emprestado';
  }

  @override
  String get debt_detail_direction_lent => 'Você Emprestou (A Receber)';

  @override
  String get debt_detail_direction_borrowed =>
      'Você Tomou Emprestado (A Pagar)';

  @override
  String get debt_detail_amount_fully_settled => 'Totalmente Quitado';

  @override
  String get debt_detail_amount_remaining => 'Saldo Restante';

  @override
  String get debt_detail_amount_to_receive => 'Valor a Receber';

  @override
  String get debt_detail_amount_to_repay => 'Valor a Pagar';

  @override
  String debt_detail_of_original(String amount) {
    return 'de $amount';
  }

  @override
  String debt_detail_paid_progress(String amount, int percent) {
    return 'Pago: $amount ($percent%)';
  }

  @override
  String get debt_detail_100_repaid => '100% Pago';

  @override
  String debt_detail_left_amount(String amount) {
    return 'Restante: $amount';
  }

  @override
  String get debt_detail_meta_initiated => 'Data de Início';

  @override
  String debt_detail_repaid_on(String date) {
    return 'Pago em $date';
  }

  @override
  String get debt_detail_settled => 'Quitado';

  @override
  String get debt_detail_due_today => 'Vence hoje';

  @override
  String debt_detail_days_overdue(num days) {
    return '${days}d em atraso';
  }

  @override
  String debt_detail_in_days(num days) {
    return 'Em $days dias';
  }

  @override
  String get debt_detail_notif_active =>
      'Lembrete por notificação de vencimento está ativo';

  @override
  String get debt_detail_note_label => 'Nota';

  @override
  String debt_detail_history_title(int count) {
    return 'Histórico de Liquidações ($count)';
  }

  @override
  String debt_detail_history_total(String amount) {
    return 'Total: +$amount';
  }

  @override
  String get debt_settlement_note_full => 'Quitação total';

  @override
  String get debt_settlement_note_partial => 'Pagamento parcial';

  @override
  String get debt_btn_record_settlement => 'Registrar Quitação';

  @override
  String get debt_btn_record_repayment => 'Registrar Pagamento';

  @override
  String get debt_btn_send_whatsapp => 'Enviar Lembrete por WhatsApp';

  @override
  String get debt_btn_reopen => 'Reabrir como Pendência';

  @override
  String get debt_status_due_today_caps => 'Vence Hoje';

  @override
  String debt_status_overdue_days_abs(num days) {
    return 'Atrasado em $days dias';
  }

  @override
  String debt_status_pending_due_in(num days) {
    return 'Pendente • Vence em $days dias';
  }

  @override
  String get debt_delete_dialog_title => 'Excluir Registro?';

  @override
  String debt_delete_dialog_message(String name, String amount) {
    return 'Tem certeza de que deseja excluir este registro de empréstimo de $name ($amount)?';
  }

  @override
  String get debt_delete_linked_txn =>
      'Também excluir transação associada de Despesa/Receita';

  @override
  String get debt_snack_deleted => 'Registro excluído';

  @override
  String get offline_banner_offline =>
      'Você está offline • Trabalhando localmente';

  @override
  String get offline_banner_online =>
      'De volta online • Sincronizando alterações';

  @override
  String get offline_banner_check => 'Verificar';

  @override
  String get currency_picker_title_existing => 'Selecione seu país e moeda';

  @override
  String get currency_picker_title_normal => 'País e moeda';

  @override
  String get currency_picker_note_existing =>
      'O Buddy agora oferece suporte a mais de 195 países! Selecione seu país para que os símbolos monetários e o rastreamento automático correspondam à sua moeda local. Os valores das transações existentes permanecem inalterados.';

  @override
  String get currency_picker_note_normal =>
      'Alterar a moeda atualiza apenas o símbolo de exibição e as regras de rastreamento automático. Os valores das suas transações existentes não são convertidos.';

  @override
  String get currency_picker_search_hint => 'Pesquisar país ou moeda...';

  @override
  String get currency_picker_select_country => 'Selecione um país';

  @override
  String currency_picker_save(String flag, String code) {
    return 'Salvar — $flag $code';
  }

  @override
  String get guest_modal_saved_google =>
      'Conta salva com o Google! Dados preservados.';

  @override
  String get guest_modal_merged_success =>
      'Mesclado com sucesso! Todos os dados de convidado foram salvos.';

  @override
  String get guest_modal_linked_google =>
      'Conta vinculada com o Google! Dados preservados.';

  @override
  String get guest_modal_merged_guest_added =>
      'Mesclado com sucesso! Dados de convidado adicionados à conta.';

  @override
  String get guest_modal_created_success =>
      'Conta criada! Todos os seus dados foram salvos.';

  @override
  String get guest_modal_signed_in_merged =>
      'Sessão iniciada! Transações de convidado mescladas na conta.';

  @override
  String get guest_modal_existing_title => 'Conta existente encontrada';

  @override
  String guest_modal_existing_msg(String email) {
    return 'Já existe uma conta com $email. Deseja mesclar todas as suas transações de convidado nesta conta?';
  }

  @override
  String get guest_modal_btn_merge => 'Mesclar dados';

  @override
  String get guest_modal_account_exists_title => 'A conta já existe';

  @override
  String guest_modal_account_exists_msg(String email) {
    return 'Uma conta para $email já está registrada. Deseja alternar para Entrar e mesclar seus dados de convidado?';
  }

  @override
  String get guest_modal_btn_signin_merge => 'Entrar e mesclar';

  @override
  String get guest_modal_header_save => 'Salvar sua conta';

  @override
  String get guest_modal_sub_preserve =>
      'Preserve todas as suas transações permanentemente';

  @override
  String get guest_modal_sub_merge =>
      'Mescle seus dados de convidado em uma conta existente';

  @override
  String get guest_modal_google_save => 'Salvar com o Google';

  @override
  String get guest_modal_google_signin => 'Entrar e mesclar com o Google';

  @override
  String get guest_modal_divider_save => 'ou salvar com e-mail';

  @override
  String get guest_modal_divider_signin => 'ou entrar com e-mail';

  @override
  String get guest_modal_btn_save_account => 'Salvar conta';

  @override
  String get guest_modal_btn_signin_merge_data => 'Entrar e mesclar dados';

  @override
  String get guest_modal_loading_saving => 'Salvando conta...';

  @override
  String get guest_modal_loading_merging => 'Mesclando dados...';

  @override
  String get guest_modal_hint_password_create =>
      'Crie uma senha (mínimo 6 caracteres)';

  @override
  String get guest_modal_hint_password_enter => 'Digite a senha da sua conta';

  @override
  String get profile_action_loading => 'Aguarde...';

  @override
  String get profile_action_loading_moment => 'Aguarde um momento...';

  @override
  String get profile_member_recent => 'Recente';

  @override
  String get profile_section_appearance => 'Aparência';

  @override
  String get profile_section_help => 'Ajuda e suporte';

  @override
  String get profile_rate_playstore => 'Avalie-nos na Play Store';

  @override
  String get profile_rate_playstore_sub =>
      'Se você adora o Buddy, por favor, deixe uma avaliação';

  @override
  String get profile_report_bug => 'Informar um erro';

  @override
  String get profile_request_feature => 'Sugerir uma funcionalidade';

  @override
  String get profile_buy_chai => 'Pague um cafezinho para o dev';

  @override
  String get profile_privacy_policy => 'Política de privacidade';

  @override
  String get profile_terms => 'Termos de serviço';

  @override
  String get profile_section_account => 'Conta';

  @override
  String get profile_signin_save => 'Entrar / Salvar Conta';

  @override
  String get profile_signin_save_sub =>
      'Mantenha todos os seus dados de convidado permanentemente';

  @override
  String get profile_logout => 'Sair';

  @override
  String get profile_delete_account => 'Excluir conta';

  @override
  String get profile_delete_account_sub => 'Remove permanentemente seus dados';

  @override
  String get profile_guest_banner_title => 'Salvar seus dados de convidado';

  @override
  String get profile_guest_banner_sub =>
      'Entre ou crie uma conta para sincronizar permanentemente.';

  @override
  String get profile_guest_user => 'Usuário Convidado';

  @override
  String get profile_add_name => 'Adicione seu nome';

  @override
  String get profile_guest_signin_badge => 'Entrar';

  @override
  String get profile_guest_tap_save =>
      'Toque para entrar e salvar suas transações';

  @override
  String profile_member_since(String date) {
    return 'Membro desde $date';
  }

  @override
  String get profile_balance_this_month => 'Saldo deste mês';

  @override
  String get profile_income_chip => 'Receitas';

  @override
  String get profile_expenses_chip => 'Despesas';

  @override
  String get profile_stat_top_category => 'Principal categoria';

  @override
  String get profile_stat_saved => 'Economizado';

  @override
  String get profile_stat_transactions => 'Transações';

  @override
  String get profile_theme_system => 'Sistema';

  @override
  String get profile_theme_light => 'Claro';

  @override
  String get profile_theme_dark => 'Escuro';

  @override
  String get profile_name_updated => 'Nome atualizado';

  @override
  String get profile_edit_name_title => 'Editar Nome';

  @override
  String get profile_edit_name_sub =>
      'Digite o nome que deseja exibir em seu perfil e relatórios.';

  @override
  String get profile_edit_name_hint => 'Seu nome';

  @override
  String get profile_btn_cancel => 'Cancelar';

  @override
  String get profile_btn_save => 'Salvar';

  @override
  String get profile_logout_guest_title => 'Sair como convidado?';

  @override
  String get profile_logout_guest_msg =>
      'Todas as suas transações, categorias e dívidas serão excluídas permanentemente.\n\nSalve sua conta primeiro para manter todos os seus dados em segurança!';

  @override
  String get profile_logout_guest_btn_delete => 'Sair e excluir';

  @override
  String get profile_logout_guest_btn_save => 'Salvar Conta Primeiro';

  @override
  String get profile_logout_title => 'Sair?';

  @override
  String get profile_logout_msg =>
      'Você precisará entrar novamente para acessar seus dados.';

  @override
  String get profile_action_clearing_guest => 'Limpando dados de convidado...';

  @override
  String get profile_action_logging_out => 'Saindo...';

  @override
  String get profile_delete_title => 'Excluir conta?';

  @override
  String get profile_delete_msg =>
      'Isso excluirá permanentemente sua conta e todos os seus dados. Esta ação não pode ser desfeita.';

  @override
  String get profile_delete_btn_confirm => 'Excluir';

  @override
  String get profile_delete_cannot_undo => 'Esta ação não pode ser desfeita.';

  @override
  String get profile_action_deleting_account => 'Excluindo conta...';

  @override
  String get profile_delete_success => 'Conta excluída com sucesso';

  @override
  String get profile_verify_title => 'Verificação Necessária';

  @override
  String get profile_verify_msg =>
      'O Google exige verificação de identidade para excluir sua conta. Gostaria de verificar com o Google agora?';

  @override
  String get profile_verify_btn_confirm => 'Verificar e Excluir';

  @override
  String get profile_verify_cancelled => 'Exclusão de conta cancelada.';

  @override
  String get profile_action_verifying_google => 'Verificando identidade...';

  @override
  String get profile_verify_google_cancelled =>
      'Verificação do Google cancelada. A conta não foi excluída.';

  @override
  String get profile_action_verifying_pwd => 'Verificando senha...';

  @override
  String get profile_verify_pwd_incorrect =>
      'Senha incorreta. A conta não foi excluída.';

  @override
  String get profile_final_confirm_title => 'Confirmação Final';

  @override
  String get profile_final_confirm_prefix => 'Por favor, digite ';

  @override
  String get profile_final_confirm_keyword => 'DELETE';

  @override
  String get profile_final_confirm_suffix =>
      ' abaixo para apagar permanentemente sua conta e todos os dados.';

  @override
  String get profile_final_confirm_btn => 'Excluir Tudo';

  @override
  String get profile_pwd_confirm_title => 'Confirmar Senha';

  @override
  String get profile_pwd_confirm_msg =>
      'Por favor, digite a senha da sua conta para autorizar a exclusão permanente.';

  @override
  String get profile_pwd_confirm_hint => 'Sua senha';

  @override
  String get profile_pwd_confirm_btn => 'Excluir Conta';

  @override
  String profile_snack_error(String error) {
    return 'Erro: $error';
  }

  @override
  String get feedback_err_play_store =>
      'Não foi possível abrir a Google Play Store';

  @override
  String feedback_info_email_copied(String email) {
    return 'Nenhum app de e-mail encontrado. E-mail do desenvolvedor ($email) copiado para a área de transferência!';
  }

  @override
  String support_snack_copied(String url) {
    return 'Link de apoio copiado para a área de transferência: $url';
  }

  @override
  String get support_prompt_title => 'Gostando do Buddy? ☕';

  @override
  String get support_prompt_msg =>
      'Você está acompanhando seus gastos com o Buddy há mais de um mês! 💛\n\nO Buddy é totalmente gratuito e sem anúncios. Se ele facilitou sua vida financeira, considere pagar um cafezinho ao desenvolvedor para ajudar o app a continuar crescendo!';

  @override
  String get support_prompt_btn_chai => 'Pagar um Cafezinho ☕';

  @override
  String get support_prompt_btn_rate => 'Avaliar o app / Enviar feedback';

  @override
  String get support_prompt_btn_later => 'Talvez mais tarde';

  @override
  String legal_err_cannot_open(String label) {
    return 'Não foi possível abrir $label';
  }

  @override
  String legal_err_opening(String label, String error) {
    return 'Erro ao abrir $label: $error';
  }

  @override
  String get nav_home => 'Início';

  @override
  String get nav_stats => 'Estatísticas';

  @override
  String get nav_debts => 'Dívidas';

  @override
  String get nav_profile => 'Perfil';

  @override
  String csv_import_err_prefix(String error) {
    return 'Erro de importação: $error';
  }

  @override
  String csv_import_failed_msg(String message) {
    return 'Falha na importação: $message';
  }

  @override
  String get csv_import_btn_keep_saved => 'Manter salvas';

  @override
  String get csv_import_btn_undo_now => 'Desfazer agora';

  @override
  String csv_import_undo_failed(String error) {
    return 'Falha ao desfazer: $error';
  }

  @override
  String get csv_import_no_categories_type =>
      'Nenhuma categoria encontrada para este tipo';

  @override
  String get settings_btn_enable => 'Ativar';

  @override
  String get notif_action_yes => '✅ Sim, adicionar';

  @override
  String get notif_action_no => '❌ Não, ignorar';

  @override
  String notif_duplicate_big_text(int count) {
    return 'Encontrada(s) $count transação(ões) semelhante(s) nas últimas 24 horas.\n\nToque em \"Sim\" para adicionar esta transação ou \"Não\" para ignorá-la.';
  }

  @override
  String get notif_duplicate_big_title => '⚠️ Possível duplicata';

  @override
  String notif_duplicate_summary(String type, String amount) {
    return '$type: $amount';
  }

  @override
  String get notif_duplicate_title => '⚠️ Transação duplicada?';

  @override
  String notif_duplicate_body(
    String typeIcon,
    String amount,
    String category,
    int count,
  ) {
    return '$typeIcon $amount ($category) - $count semelhante(s) encontrada(s)';
  }

  @override
  String get notif_added_big_text =>
      'Sua transação foi adicionada automaticamente ao seu controle financeiro.';

  @override
  String get notif_added_title => '✅ Transação adicionada';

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
    return '📅 Próximo: $person deve $amount';
  }

  @override
  String notif_debt_advance_title_borrow(String person, String amount) {
    return '📅 Próximo: Você deve $amount a $person';
  }

  @override
  String notif_debt_advance_body_lend(String person, String amount) {
    return '$person deve pagar $amount em 2 dias. Considere enviar um lembrete!';
  }

  @override
  String notif_debt_advance_body_borrow(String person, String amount) {
    return 'Seu pagamento de $amount a $person vence em 2 dias. Programe-se!';
  }

  @override
  String get notif_debt_advance_summary => 'Vence em 2 dias';

  @override
  String notif_debt_due_title_lend(String person) {
    return '💰 Pagamento vence hoje: $person';
  }

  @override
  String notif_debt_due_title_borrow(String person) {
    return '🔔 Pagamento vence hoje: $person';
  }

  @override
  String notif_debt_due_body_lend(String person, String amount) {
    return '$person deve pagar $amount hoje. Toque para ver os detalhes!';
  }

  @override
  String notif_debt_due_body_borrow(String person, String amount) {
    return 'Hoje é a data agendada para pagar $amount a $person.';
  }

  @override
  String get notif_debt_due_summary_lend =>
      'Vencimento de empréstimo concedido';

  @override
  String get notif_debt_due_summary_borrow => 'Vencimento de empréstimo tomado';

  @override
  String csv_export_err_prefix(String error) {
    return 'Erro de exportação: $error';
  }

  @override
  String get settings_snack_enable_buddy =>
      'Ative o \"Buddy\" nas configurações de acesso a notificações e retorne';

  @override
  String get pdf_receipt_income => 'COMPROVANTE DE RECEITA';

  @override
  String get pdf_receipt_expense => 'COMPROVANTE DE DESPESA';

  @override
  String pdf_receipt_number(String shortId) {
    return 'COMPROVANTE #$shortId';
  }

  @override
  String get pdf_receipt_total_income => 'TOTAL DE RECEITAS RECEBIDAS';

  @override
  String get pdf_receipt_total_expense => 'VALOR TOTAL PAGO';

  @override
  String get pdf_receipt_verified => '[OK] Verificado e registrado no Buddy';

  @override
  String get pdf_receipt_specs => 'ESPECIFICAÇÕES DA TRANSAÇÃO';

  @override
  String get pdf_col_category => 'Categoria';

  @override
  String get pdf_col_type => 'Tipo de transação';

  @override
  String get pdf_col_date => 'Data do registro';

  @override
  String get pdf_col_time => 'Hora do registro';

  @override
  String get pdf_col_entry_method => 'Método de registro';

  @override
  String get pdf_col_reference => 'Referência interna';

  @override
  String get pdf_notes_remarks => 'NOTAS E OBSERVAÇÕES';

  @override
  String get pdf_kpi_total_income => 'TOTAL DE RECEITAS';

  @override
  String get pdf_kpi_total_expense => 'TOTAL DE DESPESAS';

  @override
  String get pdf_kpi_net_balance => 'SALDO LÍQUIDO';

  @override
  String get pdf_kpi_savings_rate => 'TAXA DE POUPANÇA';

  @override
  String pdf_itemized_log(int count) {
    return 'REGISTRO DETALHADO DE TRANSAÇÕES ($count)';
  }

  @override
  String pdf_footer_page(int page, int total) {
    return 'Página $page de $total';
  }

  @override
  String get lang_picker_footer_note =>
      'Algumas traduções são assistidas por máquina.';

  @override
  String get nav_home_short => 'Início';

  @override
  String get nav_stats_short => 'Estatísticas';

  @override
  String get nav_debts_short => 'Dívidas';

  @override
  String get nav_profile_short => 'Perfil';

  @override
  String get home_tab_balance_short => 'Saldo';

  @override
  String get home_tab_income_short => 'Receitas';

  @override
  String get home_tab_expense_short => 'Despesas';

  @override
  String get type_income_short => 'Receita';

  @override
  String get type_expense_short => 'Despesa';

  @override
  String get debt_tab_to_receive_short => 'A Receber';

  @override
  String get debt_tab_to_pay_short => 'A Pagar';

  @override
  String get debt_tab_lent_short => 'Emprestado';

  @override
  String get debt_tab_borrowed_short => 'Tomado Emprestado';

  @override
  String get debt_status_all_short => 'Todos';

  @override
  String get debt_status_pending_short => 'Pendentes';

  @override
  String get debt_status_settled_short => 'Quitados';

  @override
  String get debt_urgency_flexible_short => 'Flexível';

  @override
  String get debt_urgency_normal_short => 'Normal';

  @override
  String get debt_urgency_strict_short => 'Rigoroso';

  @override
  String get common_save_short => 'Salvar';

  @override
  String get common_cancel_short => 'Cancelar';

  @override
  String get common_done_short => 'Concluído';

  @override
  String get txn_save_expense_short => 'Salvar despesa';

  @override
  String get txn_save_income_short => 'Salvar receita';

  @override
  String get cat_save_button_short => 'Salvar categoria';

  @override
  String get debt_btn_save_lent_short => 'Salvar Registro de Empréstimo';

  @override
  String get debt_btn_save_borrow_short => 'Salvar Registro de Dívida';

  @override
  String get debt_btn_record_settlement_short => 'Registrar Quitação';

  @override
  String get guest_modal_google_save_short => 'Salvar com o Google';

  @override
  String get guest_modal_btn_save_account_short => 'Salvar conta';

  @override
  String get filtered_toggle_today_short => 'Hoje';

  @override
  String get filtered_toggle_this_month_short => 'Este mês';

  @override
  String csv_import_reconciliation_summary(
    int total,
    int ready,
    int duplicates,
    int errors,
    int skipped,
  ) {
    return '$total linhas lidas: $ready prontas, $duplicates duplicadas, $errors erros, $skipped ignoradas';
  }

  @override
  String get csv_import_reconciliation_tap_hint =>
      'Toque para ver as linhas ignoradas e os motivos';

  @override
  String csv_import_skipped_sheet_title(int count) {
    return 'Linhas ignoradas ($count)';
  }

  @override
  String get csv_import_skipped_blank => 'Linha em branco';

  @override
  String get csv_import_skipped_summary => 'Linha de resumo ou total';

  @override
  String get csv_import_skipped_header => 'Cabeçalho repetido';

  @override
  String get csv_import_skipped_preamble => 'Linha de cabeçalho do extrato';

  @override
  String get csv_import_skipped_transfer =>
      'Transferência (excluída por padrão)';

  @override
  String csv_import_other_default_notice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count linhas estavam sem categoria e serão importadas como Other',
      one: '1 linha estava sem categoria e será importada como Other',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_save_rejected_button => 'Salvar linhas rejeitadas';

  @override
  String get csv_import_save_rejected_button_short => 'Salvar rejeitadas';

  @override
  String csv_import_rejected_saved_message(int count, String fileName) {
    return '$count linhas rejeitadas salvas em Downloads como $fileName';
  }

  @override
  String csv_import_treat_as_expense(int count) {
    return 'Tratar estas $count linhas como despesa';
  }

  @override
  String csv_import_treat_as_expense_short(int count) {
    return '$count como despesa';
  }

  @override
  String csv_import_treat_as_income(int count) {
    return 'Tratar estas $count linhas como receita';
  }

  @override
  String csv_import_treat_as_income_short(int count) {
    return '$count como receita';
  }

  @override
  String get csv_import_no_transactions_found =>
      'Nenhuma transação encontrada neste arquivo.';

  @override
  String get csv_import_unclosed_quote_banner =>
      'Possível aspa não fechada detectada. Verifique a lista de erros antes de importar.';

  @override
  String get csv_import_intro_title => 'Importar transações';

  @override
  String get csv_import_intro_body =>
      'Funciona com qualquer CSV bancário ou exportação do Buddy. No Excel, use Salvar como > CSV primeiro.';

  @override
  String get csv_import_choose_file_btn => 'Escolher arquivo';

  @override
  String get csv_import_download_sample_btn => 'Baixar arquivo de exemplo';

  @override
  String csv_import_sample_saved(String fileName) {
    return 'Arquivo de exemplo salvo como $fileName';
  }

  @override
  String get csv_import_reading_file => 'Lendo seu arquivo…';

  @override
  String csv_import_tx_found(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transações encontradas',
      one: '1 transação encontrada',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_status_ready => 'Prontas';

  @override
  String get csv_import_status_attention => 'Requer atenção';

  @override
  String get csv_import_status_attention_short => 'Atenção';

  @override
  String get csv_import_status_skipped => 'Ignoradas';

  @override
  String csv_import_detected_caption(String delimiter, String dateStyle) {
    return 'Detectado: $delimiter, $dateStyle';
  }

  @override
  String get csv_import_delimiter_word_comma => 'Separado por vírgulas';

  @override
  String get csv_import_delimiter_word_semicolon =>
      'Separado por ponto e vírgula';

  @override
  String get csv_import_delimiter_word_tab => 'Separado por tabulação';

  @override
  String get csv_import_delimiter_word_pipe => 'Separado por barra vertical';

  @override
  String get csv_import_date_word_dmy => 'dia/mês/ano';

  @override
  String get csv_import_date_word_mdy => 'mês/dia/ano';

  @override
  String csv_import_date_question(
    String sample,
    String currentDate,
    String alternateDate,
  ) {
    return '$sample é lido como $currentDate. Trocar para $alternateDate?';
  }

  @override
  String get csv_import_switch_btn => 'Trocar';

  @override
  String get csv_import_keep_btn => 'Manter assim';

  @override
  String get csv_import_encoding_tie_question =>
      'Escolha o formato de texto legível:';

  @override
  String get csv_import_match_title => 'Associar colunas';

  @override
  String get csv_import_match_subtitle =>
      'Diga ao Buddy o que cada coluna contém.';

  @override
  String get csv_import_match_continue => 'Continuar para o resumo';

  @override
  String csv_import_sample_values_label(String examples) {
    return 'Exemplos: $examples';
  }

  @override
  String csv_import_match_this_is(String role) {
    return 'Isto é $role';
  }

  @override
  String get csv_import_preview_top_title => 'Prévia das transações';

  @override
  String get csv_import_see_all => 'Ver tudo';

  @override
  String get csv_import_filter_all => 'Todas';

  @override
  String get csv_import_zero_disabled_reason =>
      'Nenhuma transação pronta para importar';

  @override
  String csv_import_new_categories_summary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count novas categorias serão criadas',
      one: '1 nova categoria será criada',
      zero: 'Todas as categorias combinadas',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_put_all_other => 'Colocar não associadas em Outros';

  @override
  String get csv_import_put_all_other_short => 'Tudo para Outros';

  @override
  String csv_import_duplicates_quiet_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count já estão no Buddy (ignoradas)',
      one: '1 já está no Buddy (ignorada)',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_view_transactions => 'Ver transações';

  @override
  String get csv_import_overflow_not_right => 'Não leu corretamente?';

  @override
  String get csv_import_advanced_title => 'Opções avançadas';

  @override
  String get csv_import_fix_everything => 'Corrigir tudo possível';

  @override
  String get csv_import_fix_everything_short => 'Corrigir tudo';

  @override
  String csv_import_fix_applied_summary(int fixed) {
    String _temp0 = intl.Intl.pluralLogic(
      fixed,
      locale: localeName,
      other: '$fixed problemas corrigidos',
      one: '1 problema corrigido',
    );
    return '$_temp0';
  }

  @override
  String csv_import_issue_unknown_type_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linhas com tipo desconhecido',
      one: '1 linha com tipo desconhecido',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unknown_type_desc =>
      'Escolha se são despesas, receitas ou se devem ser ignoradas.';

  @override
  String csv_import_issue_neg_income_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count receitas com valor negativo',
      one: '1 receita com valor negativo',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_neg_income_desc =>
      'Receitas negativas costumam ser despesas.';

  @override
  String csv_import_issue_bad_date_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linhas com datas inválidas',
      one: '1 linha com data inválida',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_date_desc =>
      'Escolha uma data, use a data válida anterior ou ignore.';

  @override
  String csv_import_issue_bad_amount_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linhas com valor inválido ou zero',
      one: '1 linha com valor inválido ou zero',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_bad_amount_desc =>
      'Não há palpite seguro. Toque na linha para editar ou ignore.';

  @override
  String csv_import_issue_extra_cols_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linhas com colunas extras',
      one: '1 linha com colunas extras',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_extra_cols_desc =>
      'Vírgulas extras nas notas costumam gerar colunas extras.';

  @override
  String csv_import_issue_unclosed_quote_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linhas com aspas não fechadas',
      one: '1 linha com aspa não fechada',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_issue_unclosed_quote_desc =>
      'Uma aspa aberta pode juntar várias linhas.';

  @override
  String get csv_import_action_expense => 'Despesa';

  @override
  String get csv_import_action_income => 'Receita';

  @override
  String get csv_import_action_skip_these => 'Ignorar estas';

  @override
  String get csv_import_action_treat_expense => 'Tratar como despesa';

  @override
  String get csv_import_action_pick_date => 'Escolher data para todas';

  @override
  String get csv_import_action_prev_date => 'Usar data válida anterior';

  @override
  String get csv_import_action_merge_note => 'Mesclar texto extra na nota';

  @override
  String get csv_import_action_skip_damaged => 'Ignorar parte danificada';

  @override
  String get csv_import_action_cancel_file => 'Cancelar e corrigir arquivo';

  @override
  String get csv_import_action_keep_skipped => 'Manter ignoradas';

  @override
  String get csv_import_action_as_expense => 'Importar como despesa';

  @override
  String get csv_import_action_as_income => 'Importar como receita';

  @override
  String csv_import_small_adjustments_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pequenos ajustes',
      one: '1 pequeno ajuste',
    );
    return '$_temp0';
  }

  @override
  String csv_import_structural_ignored_title(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linhas sem transação ignoradas',
      one: '1 linha sem transação ignorada',
    );
    return '$_temp0';
  }

  @override
  String get csv_import_edit_row_title => 'Editar linha';

  @override
  String get csv_import_edit_save_include => 'Salvar e incluir';

  @override
  String get csv_import_edit_amount_error => 'Digite um valor maior que 0';

  @override
  String get csv_import_sample_rows_hint =>
      'Toque em qualquer linha para editar';

  @override
  String settings_undo_import_last_batch(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Última importação: $count transações em $date',
      one: 'Última importação: 1 transação em $date',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alterações aguardando sincronização',
      one: '1 alteração aguardando sincronização',
    );
    return '$_temp0';
  }

  @override
  String sync_pending_count_short(int count) {
    return '$count sinc.';
  }

  @override
  String get auth_pending_sync_title => 'Alterações não sincronizadas';

  @override
  String auth_pending_sync_message(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count alterações ainda não foram sincronizadas. Sair pode perdê-las.',
      one: '1 alteração ainda não foi sincronizada. Sair pode perdê-la.',
    );
    return '$_temp0';
  }

  @override
  String get auth_pending_sync_wait => 'Aguardar';

  @override
  String get auth_pending_sync_sign_out_anyway => 'Sair assim mesmo';

  @override
  String get auth_pending_sync_delete_anyway => 'Continuar assim mesmo';

  @override
  String get draft_restored_hint => 'Rascunho restaurado';

  @override
  String get draft_discard_btn => 'Descartar';

  @override
  String import_interrupted_title(int saved, int total) {
    return 'Importação interrompida: $saved de $total salvas';
  }

  @override
  String get import_interrupted_continue => 'Continuar';

  @override
  String get import_interrupted_undo => 'Desfazer';

  @override
  String get import_interrupted_keep => 'Manter o que foi salvo';

  @override
  String get import_limit_disabled_msg =>
      'Importação CSV indisponível temporariamente. Tente novamente mais tarde.';

  @override
  String import_limit_cooldown_msg(int seconds) {
    return 'Aguarde ${seconds}s antes de iniciar outra importação.';
  }

  @override
  String import_limit_daily_exhausted_msg(int used, int limit) {
    return 'O limite diário ($used/$limit linhas) foi atingido. Salvar estas linhas como pendentes para amanhã?';
  }

  @override
  String get import_limit_over_cap_title => 'Dividir importação grande';

  @override
  String import_limit_over_cap_msg(
    int allowed,
    int total,
    int used,
    int dailyCap,
    int remaining,
  ) {
    return 'Só é possível importar $allowed de $total linhas agora ($used/$dailyCap usadas hoje). Importar $allowed agora e salvar $remaining como pendentes?';
  }

  @override
  String import_limit_import_part_btn(int count) {
    return 'Importar $count agora';
  }

  @override
  String import_limit_save_pending_btn(int count) {
    return 'Salvar pendente ($count)';
  }

  @override
  String import_limit_budget_banner(int remaining, int limit) {
    return 'Cota de hoje: $remaining de $limit restantes';
  }

  @override
  String settings_pending_import_title(int count) {
    return 'Importação CSV pendente ($count)';
  }

  @override
  String get settings_pending_import_subtitle =>
      'Toque para retomar ou descartar as linhas restantes';

  @override
  String get settings_pending_import_resume => 'Retomar importação';

  @override
  String get settings_pending_import_discard => 'Descartar';

  @override
  String settings_export_cooldown_msg(int seconds) {
    return 'Aguarde ${seconds}s antes de exportar novamente.';
  }

  @override
  String csv_import_undo_partial(int deleted, int remaining) {
    return '$deleted itens removidos ($remaining não puderam ser excluídos — toque em Desfazer novamente para tentar de novo).';
  }

  @override
  String import_quota_paused_msg(int saved) {
    return 'Limite de gravação na nuvem atingido. $saved salvas; as restantes continuam salvas localmente.';
  }

  @override
  String get windowed_loading_older_transactions =>
      'Carregando transações antigas...';

  @override
  String get windowed_load_older_error =>
      'Não foi possível carregar transações antigas.';

  @override
  String get windowed_retry_btn => 'Tentar novamente';

  @override
  String get windowed_search_older_btn => 'Buscar transações antigas';

  @override
  String get windowed_search_older_desc =>
      'Carregue transações anteriores ao período recente.';

  @override
  String get windowed_full_export_warn_title => 'Exportar histórico completo?';

  @override
  String get windowed_full_export_warn_body =>
      'Transações antigas fora do período recente serão carregadas uma vez e armazenadas em cache neste dispositivo.';

  @override
  String get windowed_full_export_confirm_btn => 'Exportar tudo';
}
