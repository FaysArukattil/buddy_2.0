// ignore_for_file: avoid_print
// tool/scan_remaining_l10n.dart
import 'dart:io';

void main() {
  final libDir = Directory('lib');
  if (!libDir.existsSync()) {
    stderr.writeln('Directory "lib" does not exist.');
    exit(1);
  }

  final allowedLiterals = <String>{
    '₹',
    r'$',
    '€',
    '£',
    '•',
    '+',
    '-',
    '/',
    '0.00',
    '0',
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
    'A',
    'B',
    'C',
    'D',
    'X',
    'M',
    'T',
    'W',
    'F',
    'S',
    '--',
    'N/A',
    'PREVIEW',
    'AI',
    'DELETE',
    'Buddy',
    'INR',
    'AED',
    'USD',
    'EUR',
    'GBP',
  };

  // Comprehensive patterns matching UI text:
  // 1. Text('...') across single or multiple lines
  // 2. title: '...', subtitle: '...', label: '...', hintText: '...', etc.
  // 3. showSuccess('...'), showError('...')
  final uiPatterns = [
    RegExp(r'''Text\s*\(\s*['"]([A-Z][^'"]+)['"]''', multiLine: true),
    RegExp(r'''(?:title|subtitle|headerTitle|sectionTitle|label|hintText|confirmText|cancelText|dialogTitle)\s*:\s*['"]([A-Z][^'"]+)['"]'''),
    RegExp(r'''(?:showSuccess|showError|showInfo|showWarning)\s*\([^,]+,\s*['"]([A-Z][^'"]+)['"]'''),
  ];

  final files = libDir
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('.dart'))
      .where((f) => !f.path.contains('app_localizations'))
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));

  final Map<String, List<Map<String, dynamic>>> fileViolations = {};

  for (final file in files) {
    final relPath = file.path.replaceAll('\\', '/');
    final content = file.readAsStringSync();
    final lines = file.readAsLinesSync();
    final violations = <Map<String, dynamic>>[];
    final seen = <String>{};

    for (final pattern in uiPatterns) {
      for (final match in pattern.allMatches(content)) {
        final literal = match.group(1)?.trim() ?? '';
        if (allowedLiterals.contains(literal) ||
            literal.startsWith('assets/') ||
            literal.startsWith('http')) {
          continue;
        }

        // Determine line number
        final offset = match.start;
        int lineNum = 1;
        int currentOffset = 0;
        for (int i = 0; i < lines.length; i++) {
          currentOffset += lines[i].length + 1;
          if (currentOffset > offset) {
            lineNum = i + 1;
            break;
          }
        }

        final lineText = lineNum <= lines.length ? lines[lineNum - 1].trim() : '';
        // Skip comment lines
        if (lineText.startsWith('//') || lineText.startsWith('/*') || lineText.startsWith('*')) {
          continue;
        }

        final key = '$lineNum:$literal';
        if (!seen.contains(key)) {
          seen.add(key);
          violations.add({
            'line': lineNum,
            'literal': literal,
            'code': lineText,
          });
        }
      }
    }

    if (violations.isNotEmpty) {
      violations.sort((a, b) => (a['line'] as int).compareTo(b['line'] as int));
      fileViolations[relPath] = violations;
    }
  }

  final buffer = StringBuffer();
  buffer.writeln('# Buddy — Remaining Hardcoded Strings Audit');
  buffer.writeln();
  buffer.writeln('**Generated:** ${DateTime.now().toUtc().toIso8601String()}Z');
  buffer.writeln('**Scope:** Entire `lib/` codebase (87 Dart files)');
  buffer.writeln();

  int totalViolations = 0;
  for (final v in fileViolations.values) {
    totalViolations += v.length;
  }
  buffer.writeln('Found **$totalViolations** hardcoded user-visible text occurrences across **${fileViolations.length}** files.');
  buffer.writeln();

  buffer.writeln('## Summary by Migration Target');
  buffer.writeln();
  buffer.writeln('| Target Phase / Checkpoint | File | Hardcoded Literals Count | Description / Role | Status |');
  buffer.writeln('|---|---|---|---|---|');

  for (final entry in fileViolations.entries) {
    final path = entry.key;
    final count = entry.value.length;
    String target = 'Phase 4 Checkpoint 4c';
    String desc = 'Widget / helper component';

    if (path.contains('setting_modal.dart')) {
      target = 'Phase 4 Checkpoint 4b';
      desc = 'Settings modal sheet (Appearance, Currency, Data, Account)';
    } else if (path.contains('bottom_navbar_screen.dart')) {
      target = 'Phase 4 Checkpoint 4c';
      desc = 'Bottom navigation tab labels (Home, Stats, Borrow & Lend, Profile)';
    } else if (path.contains('pdf_service.dart')) {
      target = 'Phase 4 Checkpoint 4c';
      desc = 'Monthly / transaction PDF export headers and labels';
    } else if (path.contains('feedback_service.dart') || path.contains('support_service.dart') || path.contains('legal_service.dart')) {
      target = 'Phase 4 Checkpoint 4c';
      desc = 'Support, feedback, and legal user-facing dialogs';
    } else if (path.contains('import_csv_screen.dart')) {
      target = 'Phase 4 Checkpoint 4c';
      desc = 'CSV Import action feedback dialogs ("Keep saved", "Undo now")';
    } else if (path.contains('notification_test_helper.dart')) {
      target = 'Phase 6 (Debug Tooling)';
      desc = 'Developer-only notification simulation test harness';
    }

    buffer.writeln('| $target | `$path` | $count | $desc | Pending |');
  }

  buffer.writeln();
  buffer.writeln('---');
  buffer.writeln();
  buffer.writeln('## Detailed File Breakdown');
  buffer.writeln();

  for (final entry in fileViolations.entries) {
    final path = entry.key;
    final list = entry.value;
    buffer.writeln('### `$path` (${list.length} occurrences)');
    buffer.writeln();
    buffer.writeln('| Line | Literal | Code Snippet |');
    buffer.writeln('|---|---|---|');
    for (final item in list) {
      final codeClean = (item['code'] as String).replaceAll('|', '\\|');
      buffer.writeln('| ${item['line']} | `${item['literal']}` | `$codeClean` |');
    }
    buffer.writeln();
  }

  final outFile = File('docs/agent/L10N_REMAINING.md');
  outFile.writeAsStringSync(buffer.toString());
  print('Generated ${outFile.path} with $totalViolations strings across ${fileViolations.length} files.');
}
