import 'dart:io';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Hardcoded String Detector Tests', () {
    // Screens that have completed migration to ARB in Phase 4
    final migratedScreenPaths = [
      'lib/features/onboarding/onboarding_screen.dart',
      'lib/views/screens/onboarding/login_screen.dart',
      'lib/views/screens/onboarding/signup_screen.dart',
      'lib/views/widgets/auth_shell.dart',
      'lib/views/screens/bottomnavbarscreen/home_screen.dart',
      'lib/views/screens/add_transaction_screen.dart',
      'lib/views/screens/transaction_detail_screen.dart',
      'lib/views/screens/filtered_transactions_screen.dart',
      'lib/views/screens/bottomnavbarscreen/statistics_screen.dart',
      'lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart',
      'lib/views/screens/bottomnavbarscreen/profile_screen.dart',
      'lib/views/widgets/save_guest_account_modal.dart',
      'lib/views/widgets/setting_modal.dart',
      'lib/views/screens/bottomnavbarscreen/bottom_navbar_screen.dart',
      'lib/views/screens/import_csv_screen.dart',
      'lib/services/support_service.dart',
      'lib/services/feedback_service.dart',
      'lib/services/legal_service.dart',
      'lib/services/notification_helper.dart',
    ];

    // Screens pending migration in upcoming checkpoints (CP4)
    final pendingMigrationScreenPaths = [
    ];

    // Regex to match Text('...') or Text("...") containing alphabetical characters
    final textLiteralRegex = RegExp(r'''Text\s*\(\s*['"]([A-Za-z][^'"]*)['"]''');

    // Allowlist of non-translatable text literals (symbols, currencies, code markers, canonical math/formatting)
    final allowedLiterals = <String>{
      '₹',
      '\$',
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
      'M', // Weekday initial (Mon)
      'T', // Weekday initial (Tue/Thu)
      'W', // Weekday initial (Wed)
      'F', // Weekday initial (Fri)
      'S', // Weekday initial (Sat/Sun)
      '--',
      'N/A',
      'PREVIEW', // Design badge in custom category modal
      'AI', // Smart auto-detection badge
      'RK', // Onboarding mock avatar
      'Rahul Kumar', // Onboarding mock profile name
      'BUDDY', // Trademark / Brand logo in AuthShell
    };

    test('All migrated screens have 0 unallowlisted hardcoded Text literals', () {
      final violations = <String>[];

      for (final relPath in migratedScreenPaths) {
        final file = File(relPath);
        if (!file.existsSync()) {
          fail('Migrated file does not exist: $relPath');
        }

        final lines = file.readAsLinesSync();
        for (int i = 0; i < lines.length; i++) {
          final line = lines[i];

          // Skip comments, debug prints, asset paths, or keys
          final trimmed = line.trim();
          if (trimmed.startsWith('//') ||
              trimmed.startsWith('/*') ||
              trimmed.startsWith('*') ||
              trimmed.contains('debugPrint(') ||
              trimmed.contains('print(') ||
              trimmed.contains('Key(') ||
              trimmed.contains('ValueKey(')) {
            continue;
          }

          final matches = textLiteralRegex.allMatches(line);
          for (final match in matches) {
            final literal = match.group(1)?.trim() ?? '';
            if (!allowedLiterals.contains(literal)) {
              violations.add('$relPath:${i + 1} -> Found hardcoded literal: "$literal"');
            }
          }
        }
      }

      expect(
        violations,
        isEmpty,
        reason: 'Migrated screens contain hardcoded visible string literals that should use context.l10n:\n${violations.join('\n')}',
      );
    });

    test('Pending migration screens are explicitly tracked in allowlist', () {
      for (final relPath in pendingMigrationScreenPaths) {
        final file = File(relPath);
        expect(file.existsSync(), isTrue, reason: 'Pending screen file must exist: $relPath');
      }
    });
  });
}
