import 'package:flutter/services.dart';

class HapticManager {
  HapticManager._();

  /// Bubble pop — sharp click
  static Future<void> popBubble() => HapticFeedback.lightImpact();

  /// Scratch drag tick — subtle selection click
  static Future<void> scratchTick() => HapticFeedback.selectionClick();

  /// Scratch fully revealed — heavier impact
  static Future<void> scratchComplete() => HapticFeedback.heavyImpact();

  /// Breath phase change — medium impact
  static Future<void> breathTick() => HapticFeedback.mediumImpact();
}
