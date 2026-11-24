import 'dart:io';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('A.5 RTL Geometry Guard Test', () {
    test('Scans lib/ for unannotated direction-sensitive physical geometry', () {
      final libDir = Directory('lib');
      expect(libDir.existsSync(), isTrue, reason: 'lib directory must exist');

      final violations = <String>[];

      // Patterns that introduce physical direction bias if unannotated
      final animatedPositionedRegex = RegExp(r'\bAnimatedPositioned\s*\(');
      final positionedRegex = RegExp(r'\bPositioned\s*\(');
      final leftRightParamRegex = RegExp(r'\b(left|right)\s*:');
      final borderSideRegex = RegExp(r'\bBorder\s*\([^)]*\b(left|right)\s*:');
      final borderRadiusRegex = RegExp(
          r'BorderRadius\.only\s*\([^)]*\b(topLeft|topRight|bottomLeft|bottomRight)\s*:');
      final textAlignRegex = RegExp(r'TextAlign\.(left|right)\b');

      final dartFiles = libDir
          .listSync(recursive: true)
          .whereType<File>()
          .where((f) => f.path.endsWith('.dart'));

      for (final file in dartFiles) {
        // Skip generated or pdf service files if applicable
        if (file.path.contains('.g.dart') || file.path.contains('l10n/app_localizations')) {
          continue;
        }

        final lines = file.readAsLinesSync();
        for (int i = 0; i < lines.length; i++) {
          final line = lines[i];
          final lineNum = i + 1;

          // If line has explicit rtl-ok annotation, allow it
          if (line.contains('// rtl-ok:')) {
            continue;
          }

          // 1. AnimatedPositioned must be AnimatedPositionedDirectional
          if (animatedPositionedRegex.hasMatch(line)) {
            violations.add(
              '${file.path}:$lineNum uses AnimatedPositioned without // rtl-ok: comment. Use AnimatedPositionedDirectional instead.',
            );
          }

          // 2. Positioned with left: or right:
          if (positionedRegex.hasMatch(line)) {
            // Check current and next 10 lines for left: or right:
            final chunk = lines.sublist(i, (i + 10).clamp(0, lines.length)).join(' ');
            if (chunk.contains('// rtl-ok:')) {
              continue;
            }
            if (leftRightParamRegex.hasMatch(chunk)) {
              violations.add(
                '${file.path}:$lineNum uses Positioned with left/right without // rtl-ok: comment. Use PositionedDirectional instead.',
              );
            }
          }

          // 3. Border(left/right)
          if (borderSideRegex.hasMatch(line)) {
            violations.add(
              '${file.path}:$lineNum uses Border(left/right) without // rtl-ok: comment. Use BorderDirectional instead.',
            );
          }

          // 4. BorderRadius.only(topLeft/etc)
          if (borderRadiusRegex.hasMatch(line)) {
            violations.add(
              '${file.path}:$lineNum uses BorderRadius.only(topLeft/topRight/...) without // rtl-ok: comment. Use BorderRadiusDirectional.only instead.',
            );
          }

          // 5. TextAlign.left / TextAlign.right
          if (textAlignRegex.hasMatch(line)) {
            violations.add(
              '${file.path}:$lineNum uses TextAlign.left/right without // rtl-ok: comment. Use TextAlign.start/end instead.',
            );
          }
        }
      }

      if (violations.isNotEmpty) {
        fail(
          'Found ${violations.length} unannotated direction-sensitive physical geometry sites:\n'
          '${violations.join('\n')}\n\n'
          'To resolve, convert to Directional equivalents (PositionedDirectional, BorderDirectional, etc.) '
          'or annotate with "// rtl-ok: <reason>" if intentionally non-directional.',
        );
      }
    });
  });
}
