import 'package:flutter/services.dart';

class HapticService {
  // Light tap (UI feedback)
  static void light() {
    HapticFeedback.lightImpact();
  }

  // Medium impact (selection)
  static void medium() {
    HapticFeedback.mediumImpact();
  }

  // Heavy impact (important action)
  static void heavy() {
    HapticFeedback.heavyImpact();
  }

  // Success feedback
  static void success() {
    HapticFeedback.mediumImpact();
    Future.delayed(const Duration(milliseconds: 100), () {
      HapticFeedback.lightImpact();
    });
  }

  // Error feedback
  static void error() {
    HapticFeedback.heavyImpact();
    Future.delayed(const Duration(milliseconds: 50), () {
      HapticFeedback.mediumImpact();
    });
  }

  // Selection feedback (for dragging or scrubbing)
  static void selection() {
    HapticFeedback.selectionClick();
  }
}
