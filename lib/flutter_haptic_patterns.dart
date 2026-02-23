/// Semantic haptic feedback for Flutter.
///
/// Maps meaningful app events to multi-tap vibration patterns
/// calibrated on real devices.
///
/// ```dart
/// import 'package:flutter_haptic_patterns/flutter_haptic_patterns.dart';
///
/// await HapticPatterns.success();
/// await HapticPatterns.error();
/// await HapticPatterns.warning();
/// ```
library;

export 'src/haptic_patterns.dart';
