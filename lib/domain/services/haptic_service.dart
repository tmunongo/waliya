import 'package:flutter/services.dart';

class HapticService {
  static bool _enabled = true;

  static void setEnabled(bool enabled) {
    _enabled = enabled;
  }

  // Light tap (UI feedback)
  static void light() {
    if (!_enabled) return;
    HapticFeedback.lightImpact();
  }

  // Medium impact (selection)
  static void medium() {
    if (!_enabled) return;
    HapticFeedback.mediumImpact();
  }

  // Heavy impact (important action)
  static void heavy() {
    if (!_enabled) return;
    HapticFeedback.heavyImpact();
  }

  // Success feedback
  static void success() {
    if (!_enabled) return;
    HapticFeedback.mediumImpact();
    Future.delayed(const Duration(milliseconds: 100), () {
      HapticFeedback.lightImpact();
    });
  }

  // Error feedback
  static void error() {
    if (!_enabled) return;
    HapticFeedback.heavyImpact();
    Future.delayed(const Duration(milliseconds: 50), () {
      HapticFeedback.mediumImpact();
    });
  }

  // Selection feedback (for dragging or scrubbing)
  static void selection() {
    if (!_enabled) return;
    HapticFeedback.selectionClick();
  }
}
