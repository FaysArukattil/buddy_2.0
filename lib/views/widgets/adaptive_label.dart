import 'dart:math' as math;
import 'package:flutter/material.dart';

/// A deterministic, multi-rung text widget that guarantees full readability
/// without unexpected truncation, clipping, or unconstrained shrinking.
///
/// Follows the strict fit ladder:
/// 1. Full text at original style size, 1 line.
/// 2. Full text at original style size, 2 lines (if allowed by [maxLines]).
/// 3. Short variant (if provided) at original style size, 1 line.
/// 4. Short variant (if provided) at original style size, 2 lines.
/// 5. Shrink font size toward floor = max(11.0, 0.8 * design_size) across 2 lines.
/// 6. If tight constraints persist, allow parent layout expansion without clipping.
class AdaptiveLabel extends StatelessWidget {
  /// The full localized text.
  final String text;

  /// Optional shorter localized wording (abbreviation or natural synonym).
  final String? shortText;

  /// The target text style.
  final TextStyle? style;

  /// Maximum lines allowed (defaults to 2 for tight controls, up to 3 for cards/sheets).
  final int maxLines;

  /// Text alignment.
  final TextAlign textAlign;

  /// Text direction override (if null, resolved from Directionality.of(context)).
  final TextDirection? textDirection;

  /// Minimum font size floor in points. Defaults to max(11.0, 0.8 * design_size).
  final double? minFontSize;

  /// Whether the widget should let width expand when unconstrained.
  final bool expand;

  const AdaptiveLabel({
    super.key,
    required this.text,
    this.shortText,
    this.style,
    this.maxLines = 2,
    this.textAlign = TextAlign.center,
    this.textDirection,
    this.minFontSize,
    this.expand = false,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveDirection = textDirection ?? Directionality.of(context);
    final themeStyle = DefaultTextStyle.of(context).style;
    final baseStyle = (style != null ? themeStyle.merge(style) : themeStyle);
    final baseFontSize = baseStyle.fontSize ?? 14.0;
    final textScaler = MediaQuery.textScalerOf(context);
    final floorFontSize = minFontSize ?? math.max(11.0, baseFontSize * 0.8);

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth;

        // If maxWidth is unbounded, render base text directly (identical to plain Text)
        if (maxWidth.isInfinite) {
          return Text(
            text,
            style: baseStyle,
            textAlign: textAlign,
            textDirection: effectiveDirection,
            maxLines: maxLines,
            softWrap: true,
          );
        }

        // Helper to measure text height and line count with given text, fontSize, and maxLines
        bool fits(String candidate, double fontSize, int allowedLines) {
          final candidateStyle = baseStyle.copyWith(fontSize: fontSize);
          final textPainter = TextPainter(
            text: TextSpan(text: candidate, style: candidateStyle),
            textDirection: effectiveDirection,
            textScaler: textScaler,
            maxLines: allowedLines,
          )..layout(maxWidth: maxWidth);

          final hasOverflow = textPainter.didExceedMaxLines;
          final lines = textPainter.computeLineMetrics();
          final linesCount = lines.length;
          textPainter.dispose();

          return !hasOverflow && linesCount <= allowedLines;
        }

        // Rung 1: Full text at normal size, 1 line
        if (fits(text, baseFontSize, 1)) {
          return Text(
            text,
            style: baseStyle,
            textAlign: textAlign,
            textDirection: effectiveDirection,
            maxLines: 1,
            softWrap: false,
          );
        }

        // Rung 2: Full text at normal size, 2 lines (if maxLines >= 2)
        if (maxLines >= 2 && fits(text, baseFontSize, 2)) {
          return Text(
            text,
            style: baseStyle,
            textAlign: textAlign,
            textDirection: effectiveDirection,
            maxLines: 2,
            softWrap: true,
          );
        }

        // Rung 3: Short variant at normal size, 1 line
        if (shortText != null && shortText!.isNotEmpty && fits(shortText!, baseFontSize, 1)) {
          return Text(
            shortText!,
            style: baseStyle,
            textAlign: textAlign,
            textDirection: effectiveDirection,
            maxLines: 1,
            softWrap: false,
          );
        }

        // Rung 4: Short variant at normal size, 2 lines (if maxLines >= 2)
        if (shortText != null && shortText!.isNotEmpty && maxLines >= 2 && fits(shortText!, baseFontSize, 2)) {
          return Text(
            shortText!,
            style: baseStyle,
            textAlign: textAlign,
            textDirection: effectiveDirection,
            maxLines: 2,
            softWrap: true,
          );
        }

        // Rung 5: Iteratively shrink toward floor = max(11.0, 0.8 * design_size)
        // Prefer short variant if available, otherwise full text
        final targetText = (shortText != null && shortText!.isNotEmpty) ? shortText! : text;
        final linesAllowed = math.max(1, maxLines);

        for (double testSize = baseFontSize - 0.5; testSize >= floorFontSize; testSize -= 0.5) {
          if (fits(targetText, testSize, linesAllowed)) {
            return Text(
              targetText,
              style: baseStyle.copyWith(fontSize: testSize),
              textAlign: textAlign,
              textDirection: effectiveDirection,
              maxLines: linesAllowed,
              softWrap: true,
            );
          }
        }

        // Rung 6: If still does not fit within linesAllowed, allow line wrapping rather than truncating
        return Text(
          targetText,
          style: baseStyle.copyWith(fontSize: floorFontSize),
          textAlign: textAlign,
          textDirection: effectiveDirection,
          softWrap: true,
        );
      },
    );
  }
}
