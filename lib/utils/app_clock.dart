import 'package:flutter/foundation.dart';

/// Centralized clock provider for deterministic date and time operations,
/// particularly in tests, goldens, and greeting/date formatting.
class AppClock {
  static DateTime Function() _now = DateTime.now;

  /// Returns current DateTime, or the injected mock DateTime if set.
  static DateTime now() => _now();

  /// Injects a fixed mock time for testing (e.g., golden baselines).
  @visibleForTesting
  static void setMockNow(DateTime mockDateTime) {
    _now = () => mockDateTime;
  }

  /// Resets to system wall clock.
  @visibleForTesting
  static void reset() {
    _now = DateTime.now;
  }
}
