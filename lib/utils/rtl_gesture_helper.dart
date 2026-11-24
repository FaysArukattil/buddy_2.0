import 'package:flutter/material.dart';

/// Central direction-aware helper for gestures, swipe accumulators, and pill geometry.
///
/// Ensures consistent RTL and LTR handling across all segmented controls,
/// swipeable carousels, bottom navbars, and headers.
class RtlGestureHelper {
  const RtlGestureHelper._();

  /// Returns true if the active [BuildContext] has [TextDirection.rtl].
  static bool isRtl(BuildContext context) {
    return Directionality.of(context) == TextDirection.rtl;
  }

  /// Converts horizontal drag delta [dx] for **content/carousel swipe** into page progression.
  ///
  /// Swiping content towards the START side advances to the NEXT page/tab:
  /// - In LTR: finger moves left (dx < 0) -> advances to next page (+).
  /// - In RTL: finger moves right (dx > 0) -> advances to next page (+).
  static double contentSwipeDeltaToPageDelta(double dx, TextDirection direction) {
    return direction == TextDirection.rtl ? dx : -dx;
  }

  /// Converts primary velocity for **content/carousel swipe** into logical velocity.
  ///
  /// Positive logical velocity advances to NEXT page:
  /// - In LTR: fling left (velocity < 0) -> positive logical velocity.
  /// - In RTL: fling right (velocity > 0) -> positive logical velocity.
  static double contentSwipeVelocity(double velocity, TextDirection direction) {
    return direction == TextDirection.rtl ? velocity : -velocity;
  }

  /// Converts horizontal drag delta [dx] for **sliding pill/tab drag** into page progression.
  ///
  /// Dragging the active indicator pill directly towards the next tab:
  /// - In LTR: tabs flow Left->Right. Dragging right (dx > 0) -> advances to next tab (+).
  /// - In RTL: tabs flow Right->Left. Dragging left (dx < 0) -> advances to next tab (+).
  static double pillDragDeltaToPageDelta(double dx, TextDirection direction) {
    return direction == TextDirection.rtl ? -dx : dx;
  }

  /// Converts primary velocity for **sliding pill/tab drag** into logical velocity.
  ///
  /// Positive logical velocity advances to NEXT tab:
  /// - In LTR: fling right (velocity > 0) -> positive logical velocity.
  /// - In RTL: fling left (velocity < 0) -> positive logical velocity.
  static double pillDragVelocity(double velocity, TextDirection direction) {
    return direction == TextDirection.rtl ? -velocity : velocity;
  }

  /// Resolves the target page/tab index from the current fractional page and logical velocity.
  ///
  /// - If [velocity] > [threshold]: advances to next tab (floor + 1).
  /// - If [velocity] < -[threshold]: retreats to previous tab (ceil - 1).
  /// - Otherwise: rounds to the nearest tab.
  static int resolveTargetPage({
    required double currentPage,
    required double velocity,
    double threshold = 250.0,
    int? maxIndex,
    int minIndex = 0,
  }) {
    int target = currentPage.round();
    if (velocity > threshold) {
      target = currentPage.floor() + 1;
    } else if (velocity < -threshold) {
      target = currentPage.ceil() - 1;
    }

    if (maxIndex != null) {
      return target.clamp(minIndex, maxIndex);
    }
    return target;
  }

  /// Computes the logical `start` offset for [PositionedDirectional] or [PaddingDirectional].
  ///
  /// Because [PositionedDirectional] measures `start` from the physical left in LTR
  /// and physical right in RTL, a single formula correctly positions the sliding pill
  /// in both reading directions.
  static double pillStartOffset({
    required double currentPage,
    required double itemWidth,
    double pillInset = 0.0,
    double stretch = 0.0,
    required double totalWidth,
    required double pillWidth,
  }) {
    final double rawStart = currentPage * itemWidth + pillInset - stretch / 2.0;
    final double maxStart = totalWidth - pillWidth - pillInset;
    if (maxStart < pillInset) return pillInset;
    return rawStart.clamp(pillInset, maxStart);
  }
}
