import 'dart:io';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Round 4 Ellipsis and Truncation Guard CI Suite', () {
    final libDir = Directory('lib');
    final dartFiles = <File>[];

    for (final entity in libDir.listSync(recursive: true)) {
      if (entity is File &&
          entity.path.endsWith('.dart') &&
          !entity.path.endsWith('.g.dart') &&
          !entity.path.endsWith('.freezed.dart') &&
          !entity.path.contains('app_localizations')) {
        dartFiles.add(entity);
      }
    }

    test('1. Every TextOverflow.(ellipsis|fade|clip) must have an allowed ellipsis-ok category', () {
      final overflowPattern = RegExp(r'TextOverflow\.(ellipsis|fade|clip)');
      final allowedCategories = ['user data', 'numeric amount', 'dense transaction-list row'];
      final violations = <String>[];

      for (final file in dartFiles) {
        final lines = file.readAsLinesSync();
        for (int i = 0; i < lines.length; i++) {
          final line = lines[i];
          if (overflowPattern.hasMatch(line)) {
            final prevLine = i > 0 ? lines[i - 1] : '';
            String? comment;
            if (line.contains('// ellipsis-ok:')) {
              comment = line.substring(line.indexOf('// ellipsis-ok:') + 15).trim();
            } else if (prevLine.contains('// ellipsis-ok:')) {
              comment = prevLine.substring(prevLine.indexOf('// ellipsis-ok:') + 15).trim();
            }

            if (comment == null || comment.isEmpty) {
              violations.add('${file.path}:${i + 1} Missing // ellipsis-ok: annotation -> ${line.trim()}');
            } else {
              final lower = comment.toLowerCase();
              final isAllowed = allowedCategories.any((cat) => lower.contains(cat));
              if (!isAllowed) {
                violations.add('${file.path}:${i + 1} Invalid category "$comment" (must match user data, numeric amount, or dense transaction-list row) -> ${line.trim()}');
              }
            }
          }
        }
      }

      if (violations.isNotEmpty) {
        fail('Found ${violations.length} disallowed overflow sites:\n${violations.join('\n')}');
      }
    });

    test('2. Every FittedBox wrapping Text must have fit-ok, ellipsis-ok, or AdaptiveLabel', () {
      final fittedPattern = RegExp(r'FittedBox\s*\(');
      final violations = <String>[];

      for (final file in dartFiles) {
        final lines = file.readAsLinesSync();
        for (int i = 0; i < lines.length; i++) {
          final line = lines[i];
          if (fittedPattern.hasMatch(line)) {
            final prevLine = i > 0 ? lines[i - 1] : '';
            final hasComment = line.contains('// fit-ok:') ||
                prevLine.contains('// fit-ok:') ||
                line.contains('// ellipsis-ok:') ||
                prevLine.contains('// ellipsis-ok:') ||
                line.contains('AdaptiveLabel');

            if (!hasComment) {
              violations.add('${file.path}:${i + 1} Unbounded FittedBox without // fit-ok: -> ${line.trim()}');
            }
          }
        }
      }

      if (violations.isNotEmpty) {
        fail('Found ${violations.length} unapproved FittedBox sites:\n${violations.join('\n')}');
      }
    });

    test('3. Fixed-height SizedBox/Container must not directly clamp l10n Text without protection', () {
      final fixedHeightPattern = RegExp(r'(SizedBox|Container)\s*\([^)]*?\bheight:\s*([0-9\.]+)[^)]*?\bchild:\s*(?:Center\s*\(\s*child:\s*)?(?:Directionality\s*\([^)]*?\bchild:\s*)?Text\s*\(');
      final violations = <String>[];

      for (final file in dartFiles) {
        final content = file.readAsStringSync();
        // Skip files that don't use l10n
        if (!content.contains('l10n.')) continue;

        final lines = file.readAsLinesSync();
        for (int i = 0; i < lines.length; i++) {
          final line = lines[i];
          // Check multi-line window for SizedBox/Container(height: ..., child: Text(context.l10n...))
          final window = lines.sublist(i, (i + 6).clamp(0, lines.length)).join(' ');
          if (fixedHeightPattern.hasMatch(window) &&
              window.contains('context.l10n.') &&
              !window.contains('AdaptiveLabel') &&
              !window.contains('SingleChildScrollView') &&
              !window.contains('minHeight') &&
              !window.contains('// fit-ok:') &&
              !window.contains('// ellipsis-ok:')) {
            violations.add('${file.path}:${i + 1} Fixed-height container directly clamps l10n Text: -> ${line.trim()}');
          }
        }
      }

      if (violations.isNotEmpty) {
        fail('Found ${violations.length} fixed-height clamping sites:\n${violations.join('\n')}');
      }
    });
  });
}
