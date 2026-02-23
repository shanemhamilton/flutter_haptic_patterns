import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/services.dart';

/// Semantic haptic feedback patterns.
///
/// Flutter provides 4 haptic primitives. Your app has dozens of moments
/// that deserve tactile feedback. This class bridges that gap with 8 named
/// patterns that map physical intensity to semantic meaning.
///
/// All methods are no-ops on platforms without haptic hardware
/// (web, macOS, Linux, Windows).
class HapticPatterns {
  HapticPatterns._();

  static bool _isPlaying = false;

  /// Whether the current platform supports haptic feedback.
  static bool get supported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.android);

  /// Success completion: medium -> heavy (crescendo).
  ///
  /// The building intensity feels like momentum completing.
  /// Use for: task completed, payment confirmed, form submitted.
  static Future<void> success() => _play(() async {
        await HapticFeedback.mediumImpact();
        await Future.delayed(const Duration(milliseconds: 80));
        await HapticFeedback.heavyImpact();
      });

  /// Major achievement: medium -> heavy -> medium (triumph).
  ///
  /// The rise-peak-resolve arc feels like a small fanfare.
  /// Use for: achievement unlocked, milestone reached, streak completed.
  static Future<void> celebration() => _play(() async {
        await HapticFeedback.mediumImpact();
        await Future.delayed(const Duration(milliseconds: 60));
        await HapticFeedback.heavyImpact();
        await Future.delayed(const Duration(milliseconds: 100));
        await HapticFeedback.mediumImpact();
      });

  /// Error or failed action: heavy -> heavy -> medium (deflation).
  ///
  /// The descending intensity feels like something going wrong.
  /// Use for: validation failed, request denied, action rejected.
  static Future<void> error() => _play(() async {
        await HapticFeedback.heavyImpact();
        await Future.delayed(const Duration(milliseconds: 60));
        await HapticFeedback.heavyImpact();
        await Future.delayed(const Duration(milliseconds: 60));
        await HapticFeedback.mediumImpact();
      });

  /// Warning for destructive actions: double heavy tap.
  ///
  /// Two firm taps signal "are you sure?" without being aggressive.
  /// Use for: delete confirmation, cancel action, irreversible operation.
  static Future<void> warning() => _play(() async {
        await HapticFeedback.heavyImpact();
        await Future.delayed(const Duration(milliseconds: 80));
        await HapticFeedback.heavyImpact();
      });

  /// Status or screen transition: single medium impact.
  ///
  /// A clean punctuation mark between states.
  /// Use for: screen change, status update, mode switch.
  static Future<void> transition() => _play(() async {
        await HapticFeedback.mediumImpact();
      });

  /// Button press acknowledgment: single light impact.
  ///
  /// Subtle confirmation that a tap registered.
  /// Use for: button press, form field focus, nav item tap.
  static Future<void> confirm() => _play(() async {
        await HapticFeedback.lightImpact();
      });

  /// Toggle or selection change: selection click.
  ///
  /// The platform-native selection sound/feel.
  /// Use for: toggle, radio button, chip, checkbox.
  static Future<void> selection() => _play(() async {
        await HapticFeedback.selectionClick();
      });

  /// Pull-to-refresh trigger: medium impact.
  ///
  /// Marks the threshold crossing where a refresh will fire.
  /// Use for: pull-to-refresh, swipe threshold, drag commit.
  static Future<void> refresh() => _play(() async {
        await HapticFeedback.mediumImpact();
      });

  static Future<void> _play(Future<void> Function() pattern) async {
    if (!supported || _isPlaying) return;
    _isPlaying = true;
    try {
      await pattern();
    } finally {
      _isPlaying = false;
    }
  }
}
