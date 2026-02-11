import 'package:flutter/services.dart';

class HapticService {
  /// Light haptic feedback for subtle interactions
  static void light() {
    HapticFeedback.lightImpact();
  }

  /// Medium haptic feedback for standard interactions
  static void medium() {
    HapticFeedback.mediumImpact();
  }

  /// Heavy haptic feedback for important actions
  static void heavy() {
    HapticFeedback.heavyImpact();
  }

  /// Selection haptic for tab switches and toggles
  static void selection() {
    HapticFeedback.selectionClick();
  }
}
