# RTL Geometry Audit (Round 3)

This document classifies direction-sensitive geometry and layout sites across , verifying that physical coordinates have been converted to directional geometry or documented as intentionally LTR / symmetric.

| File:Line | Pattern / Usage | Direction-Sensitive? | Status | Reason / Fix |
|---|---|---|---|---|
|  | onHorizontalDragUpdate (header swipe) | Yes | **Fixed** | RtlGestureHelper.contentSwipeDeltaToPageDelta |
|  | onHorizontalDragEnd (header swipe) | Yes | **Fixed** | RtlGestureHelper.contentSwipeVelocity & resolveTargetPage |
|  | onHorizontalDragUpdate (pill drag) | Yes | **Fixed** | RtlGestureHelper.pillDragDeltaToPageDelta |
|  | onHorizontalDragEnd (pill drag) | Yes | **Fixed** | RtlGestureHelper.pillDragVelocity & resolveTargetPage |
|  | Positioned(left: leftOffset) | Yes | **Fixed** | PositionedDirectional(start: leftOffset) |
|  | Positioned(left: 0, right: 0, top: 0) | No | **Correct as is** | Symmetric full-width overscroll backdrop (// rtl-ok: symmetric full-width) |
|  | EdgeInsetsDirectional.only(start: 18.5) | Yes | **Fixed** | Directional category stripe padding |
|  | PositionedDirectional(start: 0) | Yes | **Fixed** | Directional category stripe indicator |
|  | onHorizontalDragUpdate (hero swipe) | Yes | **Fixed** | RtlGestureHelper.contentSwipeDeltaToPageDelta |
|  | onHorizontalDragEnd (hero swipe) | Yes | **Fixed** | RtlGestureHelper.contentSwipeVelocity & resolveTargetPage |
|  | AnimatedPositioned(left: ...) | Yes | **Fixed** | AnimatedPositionedDirectional(start: isExpense ? 0 : segWidth) |
|  | AnimatedPositioned(left: ...) | Yes | **Fixed** | AnimatedPositionedDirectional(start: _selectedTab * segWidth) |
|  | Border(left: BorderSide(...)) | Yes | **Fixed** | BorderDirectional(start: BorderSide(...)) |
|  | Positioned(left: 0, right: 0, top: 0) | No | **Correct as is** | Symmetric full-width overscroll backdrop (// rtl-ok: symmetric full-width) |
|  | onHorizontalDragUpdate (header swipe) | Yes | **Fixed** | RtlGestureHelper.contentSwipeDeltaToPageDelta |
|  | onHorizontalDragEnd (header swipe) | Yes | **Fixed** | RtlGestureHelper.contentSwipeVelocity & resolveTargetPage |
|  | onHorizontalDragUpdate (type pill) | Yes | **Fixed** | RtlGestureHelper.pillDragDeltaToPageDelta |
|  | onHorizontalDragEnd (type pill) | Yes | **Fixed** | RtlGestureHelper.pillDragVelocity & resolveTargetPage |
|  | Positioned(left: leftOffset) | Yes | **Fixed** | PositionedDirectional(start: leftOffset) |
|  | onHorizontalDragUpdate (status pill) | Yes | **Fixed** | RtlGestureHelper.pillDragDeltaToPageDelta |
|  | onHorizontalDragEnd (status pill) | Yes | **Fixed** | RtlGestureHelper.pillDragVelocity & resolveTargetPage |
|  | Positioned(left: leftOffset) | Yes | **Fixed** | PositionedDirectional(start: leftOffset) |
|  | Positioned(left: 0) stripe | Yes | **Fixed** | PositionedDirectional(start: 0) category stripe |
|  | Positioned(right: -2) badge | Yes | **Fixed** | PositionedDirectional(end: -2) avatar badge |
|  | Positioned(left: 0, right: 0, top: 0) | No | **Correct as is** | Symmetric full-width overscroll backdrop (// rtl-ok: symmetric full-width) |
|  | onHorizontalDragUpdate (sheet slider) | Yes | **Fixed** | RtlGestureHelper.pillDragDeltaToPageDelta |
|  | onHorizontalDragEnd (sheet slider) | Yes | **Fixed** | RtlGestureHelper.pillDragVelocity & target |
|  | Positioned(left: leftOffset) | Yes | **Fixed** | PositionedDirectional(start: leftOffset) |
|  | onHorizontalDragUpdate (sheet body) | Yes | **Fixed** | RtlGestureHelper.pillDragDeltaToPageDelta |
|  | onHorizontalDragUpdate (navbar drag) | Yes | **Fixed** | Direction-aware drag velocity & offset |
|  | onHorizontalDragEnd (navbar drag) | Yes | **Fixed** | Direction-aware velocity sign inversion |
|  | Positioned(left: 0, right: 0, top: 0) | No | **Correct as is** | Symmetric full-width banner (// rtl-ok: symmetric full-width) |
|  | Positioned(left: 0, right: 0, bottom: 0) | No | **Correct as is** | Symmetric full-width bottom bar (// rtl-ok: symmetric full-width) |
|  | Positioned(right: 0) FAB badge | Yes | **Fixed** | PositionedDirectional(end: 0) |
|  | Positioned(left: 0, right: 0, top: 0) | No | **Correct as is** | Symmetric full-width overscroll backdrop (// rtl-ok: symmetric full-width) |
|  | AnimatedPositioned(left: ...) | Yes | **Fixed** | AnimatedPositionedDirectional(start: selectedIndex * tabWidth) |
|  | onHorizontalDragUpdate (body drag) | Yes | **Fixed** | RtlGestureHelper.pillDragDeltaToPageDelta |
|  | onHorizontalDragEnd (body drag) | Yes | **Fixed** | RtlGestureHelper.pillDragVelocity |
|  | onHorizontalDragUpdate (pill drag) | Yes | **Fixed** | RtlGestureHelper.pillDragDeltaToPageDelta |
|  | onHorizontalDragEnd (pill drag) | Yes | **Fixed** | RtlGestureHelper.pillDragVelocity |
|  | Positioned(left: leftOffset) | Yes | **Fixed** | PositionedDirectional(start: leftOffset) |
|  | Positioned(left: 0) stripe | Yes | **Fixed** | PositionedDirectional(start: 0) category stripe |
|  | Positioned(top: 0, left: 0) badge | Yes | **Fixed** | PositionedDirectional(top: 0, start: 0) badge |
|  | onPanUpdate (toggle) | Yes | **Fixed** | RtlGestureHelper.pillDragDeltaToPageDelta |
|  | Positioned(left: animatedLeft) | Yes | **Fixed** | PositionedDirectional(start: animatedLeft) |
|  | onHorizontalDragEnd | Yes | **Fixed** | RtlGestureHelper.contentSwipeVelocity |
|  | Positioned(left: 0) stripe | Yes | **Fixed** | PositionedDirectional(start: 0) category stripe |
|  | Positioned(top: 0, left: 0) badge | Yes | **Fixed** | PositionedDirectional(top: 0, start: 0) badge |
|  | AnimatedPositioned(left: ...) | Yes | **Fixed** | AnimatedPositionedDirectional(start: leftOffset) |
|  | Positioned(right: -1) badge | Yes | **Fixed** | PositionedDirectional(end: -1) avatar badge |
|  | Positioned(left: 0) stripe | Yes | **Fixed** | PositionedDirectional(start: 0) category stripe |
|  | Positioned(right: -70) glow | Yes | **Fixed** | PositionedDirectional(end: -70) ambient glow |
|  | AnimatedPositioned(left: ...) | Yes | **Fixed** | AnimatedPositionedDirectional(start: 3 + selectedIndex * tabWidth) |
|  | EdgeInsets.only(left: 4, ...) | Yes | **Fixed** | EdgeInsetsDirectional.only(start: 4, ...) |
|  | AnimatedPositioned(left: ...) | Yes | **Fixed** | AnimatedPositionedDirectional(start: selectedIndex * tabWidth) |
|  | pw.EdgeInsets.only(right: 12) | No | **Intentionally LTR** | PDF document coordinate system (package:pdf) is unaffected by device UI direction |
