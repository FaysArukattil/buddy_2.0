import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:buddy/utils/rtl_gesture_helper.dart';
import 'package:buddy/views/widgets/adaptive_label.dart';

/// Item definition for [SlidingSegmentedControl].
class SlidingSegment {
  final Widget? icon;
  final String label;
  final String? shortLabel;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? selectedIconColor;
  final Color? unselectedIconColor;
  final TextStyle? activeTextStyle;
  final TextStyle? inactiveTextStyle;

  const SlidingSegment({
    this.icon,
    required this.label,
    this.shortLabel,
    this.activeColor,
    this.inactiveColor,
    this.selectedIconColor,
    this.unselectedIconColor,
    this.activeTextStyle,
    this.inactiveTextStyle,
  });
}

/// A direction-aware, sliding capsule segmented control.
///
/// Automatically handles RTL and LTR layouts with [PositionedDirectional]
/// and [RtlGestureHelper]. Supports optional swipe dragging between segments.
class SlidingSegmentedControl extends StatefulWidget {
  final List<SlidingSegment> segments;
  final int selectedIndex;
  final ValueChanged<int> onValueChanged;
  final double height;
  final double? width;
  final EdgeInsetsGeometry padding;
  final BoxDecoration? backgroundDecoration;
  final BoxDecoration? pillDecoration;
  final Duration animationDuration;
  final Curve animationCurve;
  final bool enableDrag;

  const SlidingSegmentedControl({
    super.key,
    required this.segments,
    required this.selectedIndex,
    required this.onValueChanged,
    this.height = 42.0,
    this.width,
    this.padding = const EdgeInsets.all(3.0),
    this.backgroundDecoration,
    this.pillDecoration,
    this.animationDuration = const Duration(milliseconds: 240),
    this.animationCurve = Curves.easeOutCubic,
    this.enableDrag = false,
  });

  @override
  State<SlidingSegmentedControl> createState() => _SlidingSegmentedControlState();
}

class _SlidingSegmentedControlState extends State<SlidingSegmentedControl> {
  double _dragAccumX = 0;
  double _dragStartPage = 0;
  bool _isDragging = false;
  double _dragPage = 0;

  @override
  Widget build(BuildContext context) {
    final int count = widget.segments.length;
    if (count == 0) return const SizedBox.shrink();

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final defaultBg = BoxDecoration(
      color: isDark ? Colors.black.withValues(alpha: 0.28) : Colors.black.withValues(alpha: 0.06),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: isDark ? Colors.white.withValues(alpha: 0.12) : Colors.black.withValues(alpha: 0.08),
        width: 1.0,
      ),
    );

    final defaultPill = BoxDecoration(
      color: isDark ? Colors.white.withValues(alpha: 0.22) : Colors.white,
      borderRadius: BorderRadius.circular(13),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.08),
          blurRadius: 6,
          offset: const Offset(0, 2),
        ),
      ],
    );

    return Container(
      width: widget.width,
      height: widget.height,
      decoration: widget.backgroundDecoration ?? defaultBg,
      padding: widget.padding,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double totalWidth = constraints.maxWidth;
          final double segWidth = totalWidth / count;
          final TextDirection direction = Directionality.of(context);

          final double activePage = _isDragging ? _dragPage : widget.selectedIndex.toDouble();
          final double startOffset = activePage * segWidth;

          Widget content = Stack(
            children: [
              // Direction-aware animated sliding indicator
              AnimatedPositionedDirectional(
                duration: _isDragging ? Duration.zero : widget.animationDuration,
                curve: widget.animationCurve,
                start: startOffset,
                top: 0,
                bottom: 0,
                width: segWidth,
                child: Container(
                  decoration: widget.pillDecoration ?? defaultPill,
                ),
              ),

              // Segment labels in logical row order (0 = start, count-1 = end)
              Row(
                children: [
                  for (int i = 0; i < count; i++)
                    Expanded(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          if (widget.selectedIndex != i) {
                            HapticFeedback.lightImpact();
                            widget.onValueChanged(i);
                          }
                        },
                        child: Center(
                          child: _buildSegmentItem(context, widget.segments[i], widget.selectedIndex == i),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          );

          if (!widget.enableDrag) {
            return content;
          }

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onHorizontalDragStart: (details) {
              setState(() {
                _isDragging = true;
                _dragAccumX = 0;
                _dragStartPage = widget.selectedIndex.toDouble();
                _dragPage = _dragStartPage;
              });
              HapticFeedback.lightImpact();
            },
            onHorizontalDragUpdate: (details) {
              final double logicalDx = RtlGestureHelper.pillDragDeltaToPageDelta(details.delta.dx, direction);
              _dragAccumX += logicalDx;
              final double deltaPages = _dragAccumX / segWidth;
              setState(() {
                _dragPage = (_dragStartPage + deltaPages).clamp(0.0, (count - 1).toDouble());
              });
            },
            onHorizontalDragEnd: (details) {
              final double rawV = details.primaryVelocity ?? 0;
              final double v = RtlGestureHelper.pillDragVelocity(rawV, direction);
              final int target = RtlGestureHelper.resolveTargetPage(
                currentPage: _dragPage,
                velocity: v,
                maxIndex: count - 1,
              );
              setState(() {
                _isDragging = false;
              });
              if (target != widget.selectedIndex) {
                HapticFeedback.lightImpact();
                widget.onValueChanged(target);
              }
            },
            onHorizontalDragCancel: () {
              setState(() {
                _isDragging = false;
              });
            },
            child: content,
          );
        },
      ),
    );
  }

  Widget _buildSegmentItem(BuildContext context, SlidingSegment item, bool isSelected) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeColor = item.activeColor ?? (isDark ? Colors.white : Colors.black87);
    final inactiveColor = item.inactiveColor ?? (isDark ? Colors.white60 : Colors.black45);

    final textStyle = isSelected
        ? (item.activeTextStyle ?? TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: activeColor))
        : (item.inactiveTextStyle ?? TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: inactiveColor));

    if (item.icon == null) {
      return AdaptiveLabel(
        text: item.label,
        shortText: item.shortLabel,
        style: textStyle,
        maxLines: 2,
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconTheme(
          data: IconThemeData(
            size: 14,
            color: isSelected ? (item.selectedIconColor ?? activeColor) : (item.unselectedIconColor ?? inactiveColor),
          ),
          child: item.icon!,
        ),
        const SizedBox(width: 5),
        Flexible(
          child: AdaptiveLabel(
            text: item.label,
            shortText: item.shortLabel,
            style: textStyle,
            maxLines: 2,
          ),
        ),
      ],
    );
  }
}
