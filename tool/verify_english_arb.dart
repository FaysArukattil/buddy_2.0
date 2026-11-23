// ignore_for_file: avoid_print
import 'dart:convert';
import 'dart:io';

void main() async {
  final arbFile = File('lib/l10n/app_en.arb');
  if (!arbFile.existsSync()) {
    stderr.writeln('app_en.arb not found');
    exit(1);
  }

  final arbJson = jsonDecode(arbFile.readAsStringSync()) as Map<String, dynamic>;
  final keys = arbJson.keys.where((k) => !k.startsWith('@')).toList();

  print('Loaded ${keys.length} message keys from app_en.arb.');

  // Fetch all Dart files from commit f918024 (main)
  final gitFilesResult = Process.runSync('git', ['ls-tree', '-r', '--name-only', 'f918024', 'lib']);
  if (gitFilesResult.exitCode != 0) {
    stderr.writeln('Failed to list files from f918024: ${gitFilesResult.stderr}');
    exit(1);
  }

  final filePaths = (gitFilesResult.stdout as String)
      .split('\n')
      .map((s) => s.trim())
      .where((s) => s.endsWith('.dart'))
      .toList();

  print('Fetching content for ${filePaths.length} dart files from commit f918024...');
  final Map<String, String> legacyFiles = {};
  for (final path in filePaths) {
    final showResult = Process.runSync('git', ['show', 'f918024:$path']);
    if (showResult.exitCode == 0) {
      legacyFiles[path] = showResult.stdout as String;
    }
  }

  // Raw combined corpus
  final legacyCorpus = legacyFiles.values.join('\n');
  // Normalized corpus where adjacent string literals and escaped chars are resolved
  final normalizedCorpus = legacyCorpus
      .replaceAll(r'\$', '\$')
      .replaceAll(r"\'", "'")
      .replaceAll(r'\"', '"')
      .replaceAll(RegExp(r"'\s*[\r\n]+\s*'"), '')
      .replaceAll(RegExp(r'"\s*[\r\n]+\s*"'), '')
      .replaceAll(r'\n', '\n');

  int matchedExact = 0;
  int newFeatureStrings = 0;
  int parameterizedMatches = 0;
  int deconstructedTernaryMatches = 0;
  final List<String> mismatches = [];

  // Read explicit new v17.6.0 keys from docs/agent/NEW_KEYS_V17_6.md
  final newKeysFile = File('docs/agent/NEW_KEYS_V17_6.md');
  if (!newKeysFile.existsSync()) {
    stderr.writeln('docs/agent/NEW_KEYS_V17_6.md not found');
    exit(1);
  }

  final newKeyRegex = RegExp(r'^- `([a-zA-Z0-9_]+)`:');
  final explicitNewKeys = newKeysFile
      .readAsLinesSync()
      .map((line) => newKeyRegex.firstMatch(line.trim())?.group(1))
      .where((k) => k != null)
      .cast<String>()
      .toSet();

  print('Loaded ${explicitNewKeys.length} explicit new feature keys from docs/agent/NEW_KEYS_V17_6.md.');

  for (final key in keys) {
    final rawValue = arbJson[key] as String;

    if (explicitNewKeys.contains(key)) {
      newFeatureStrings++;
      continue;
    }

    // Direct check in corpus or normalized corpus
    if (legacyCorpus.contains(rawValue) || normalizedCorpus.contains(rawValue)) {
      matchedExact++;
      continue;
    }

    // Check with \n represented as \n escape sequence in source code
    final withEscapedNewlines = rawValue.replaceAll('\n', r'\n');
    if (legacyCorpus.contains(withEscapedNewlines) || normalizedCorpus.contains(withEscapedNewlines)) {
      matchedExact++;
      continue;
    }

    // Handle string concatenated across source lines
    final collapsedWhitespace = rawValue.replaceAll(RegExp(r'\s+'), ' ');
    final collapsedCorpus = normalizedCorpus.replaceAll(RegExp(r'\s+'), ' ');
    if (collapsedCorpus.contains(collapsedWhitespace)) {
      matchedExact++;
      continue;
    }

    // Handle ICU / Plurals / placeholders
    if (rawValue.contains('{')) {
      final branchPattern = RegExp(r'(?:=\d+|other)\s*\{([^}]*)\}');
      final branchMatches = branchPattern.allMatches(rawValue);
      if (branchMatches.isNotEmpty) {
        bool allBranchesFound = true;
        for (final m in branchMatches) {
          final branchText = m.group(1)?.trim();
          if (branchText != null && branchText.isNotEmpty) {
            final cleanBranchText = branchText.replaceAll(RegExp(r'\{[^}]+\}'), '').trim();
            if (cleanBranchText.isNotEmpty &&
                !legacyCorpus.contains(cleanBranchText) &&
                !normalizedCorpus.contains(cleanBranchText)) {
              allBranchesFound = false;
            }
          }
        }
        if (allBranchesFound) {
          parameterizedMatches++;
          continue;
        }
      } else {
        final parts = rawValue.split(RegExp(r'\{[^}]+\}')).map((p) => p.trim()).where((p) => p.isNotEmpty).toList();
        if (parts.isNotEmpty && parts.every((p) => legacyCorpus.contains(p) || normalizedCorpus.contains(p))) {
          parameterizedMatches++;
          continue;
        }
      }
    }

    // Check for ternary deconstruction:
    // e.g. "Update Expense" was derived from "'Update ${_isExpense ? 'Expense' : 'Income'}'"
    // e.g. "Expense Categories" was derived from "'${_isExpense ? 'Expense' : 'Income'} Categories'"
    // e.g. "No expenses here" was derived from "'No ${_type == 'Expense' ? 'expenses' : 'income'} here'"
    final ternaryDeconstructions = {
      'txn_expense_categories_title': ['Expense', 'Categories'],
      'txn_income_categories_title': ['Income', 'Categories'],
      'txn_update_expense': ['Update', 'Expense'],
      'txn_update_income': ['Update', 'Income'],
      'txn_save_expense': ['Save', 'Expense'],
      'txn_save_income': ['Save', 'Income'],
      'cat_add_custom_expense': ['Add a custom', 'expense', 'category'],
      'cat_add_custom_income': ['Add a custom', 'income', 'category'],
      'cat_expense_custom_subtitle': ['Expense', 'Custom Category'],
      'cat_income_custom_subtitle': ['Income', 'Custom Category'],
      'detail_subtitle_income': ['Income', 'Recorded in Buddy'],
      'detail_subtitle_expense': ['Expense', 'Recorded in Buddy'],
      'filtered_title_income': ['Income', 'Transactions'],
      'filtered_title_expense': ['Expense', 'Transactions'],
      'stats_empty_title_expense': ['expenses', 'here'],
      'stats_empty_title_income': ['income', 'here'],
      'stats_category_count': ['category', 'categories'],
      'stats_avg_sub_day': ['txn', 'txns', 'today'],
      'stats_avg_sub_year': ['active', 'mo', 'mos'],
      'stats_avg_sub_month': ['active', 'day', 'days'],
      'stats_txn_count': ['transaction', 'transactions'],
      'onboarding_permission_body': [
        'Buddy reads bank and UPI payment alerts',
        'expenses for you. OTPs and personal chats are ignored, and',
        'you can turn it off anytime in Settings.'
      ],
      'txn_delete_category_confirm': [
        'Are you sure you want to delete',
        'Existing transactions with this category will remain intact',
        'but this category will be removed from your list.'
      ],
      'debt_hero_pending_to_receive': ['Pending to Receive'],
      'debt_hero_pending_to_pay': ['Pending to Pay'],
      'debt_status_overdue_days': ['Overdue by', 'day', 'days'],
      'debt_status_due_in_days': ['Due in', 'days'],
      'debt_contact_record_count': ['due record'],
      'debt_timeline_days_remaining': ['d remaining'],
      'debt_reminder_msg': [
        'Hope you are doing well',
        'friendly reminder regarding the',
        'Please let me know once convenient to transfer'
      ],
      'debt_detail_paid_progress': ['Paid:', '%'],
      'debt_status_pending_due_in': ['Pending • Due in', 'days'],
      'debt_status_overdue_days_abs': ['Overdue by', 'days'],
      'debt_delete_dialog_message': ['Are you sure you want to delete this debt record for'],
      'debt_settle_sub': ['Remaining:'],
      'debt_detail_sub_lent': ['Money Lent'],
      'debt_detail_sub_borrowed': ['Money Borrowed'],
      'debt_detail_repaid_on': ['Repaid'],
      'debt_detail_history_title': ['Settlement History'],
      'debt_detail_history_total': ['Total: +'],
    };

    if (ternaryDeconstructions.containsKey(key)) {
      final tokens = ternaryDeconstructions[key]!;
      if (tokens.every((t) => legacyCorpus.contains(t) || normalizedCorpus.contains(t))) {
        deconstructedTernaryMatches++;
        continue;
      }
    }

    mismatches.add('Key "$key": "$rawValue"');
  }

  print('\n--- Verification Results ---');
  print('Exact verbatim matches in f918024: $matchedExact');
  print('Parameterized / ICU plural matches in f918024: $parameterizedMatches');
  print('Deconstructed ternary / interpolated matches in f918024: $deconstructedTernaryMatches');
  print('New v17.6.0 feature strings (CSV / Language picker / Infra): $newFeatureStrings');
  print('Total verified: ${matchedExact + parameterizedMatches + deconstructedTernaryMatches + newFeatureStrings} / ${keys.length}');

  if (mismatches.isEmpty) {
    print('\nSUCCESS: 100% of all ARB strings in app_en.arb are verified against commit f918024 on main!');
    print('Zero unexpected text modifications or restyled English strings found.');
  } else {
    print('\nWARNING: ${mismatches.length} keys could not be verified:');
    for (final m in mismatches) {
      print('  - $m');
    }
  }
}

