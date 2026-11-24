import 'package:flutter/foundation.dart';

/// Centralized clock provider for deterministic date and time operations,
/// particularly in tests, goldens, and greeting/date formatting.
class AppClock {
  AppClock._();

  static DateTime? _mockNow;

  /// Returns current DateTime, or the injected mock DateTime if set under test.
  /// In release builds (kReleaseMode), test overrides are strictly ignored and
  /// this unconditionally returns DateTime.now().
  static DateTime now() {
    if (!kReleaseMode && _mockNow != null) {
      return _mockNow!;
    }
    return DateTime.now();
  }

  /// Injects a fixed mock time for testing (e.g., golden baselines).
  /// Strictly prohibited and guarded by assert in release builds.
  @visibleForTesting
  static void setMockNow(DateTime mockDateTime) {
    assert(() {
      _mockNow = mockDateTime;
      return true;
    }(), 'AppClock.setMockNow is only permitted in test/debug mode');
  }

  /// Resets to system wall clock.
  @visibleForTesting
  static void reset() {
    _mockNow = null;
  }
}
