# flutter_haptic_patterns

Semantic haptic feedback for Flutter. Maps meaningful app events to multi-tap vibration patterns calibrated on real devices.

## The problem

Flutter provides haptic primitives such as `lightImpact`, `mediumImpact`, `heavyImpact`, and `selectionClick`. Your app has dozens of moments that deserve tactile feedback — a successful payment, a failed validation, a destructive action warning. Sprinkling `HapticFeedback.mediumImpact()` everywhere produces a flat, pager-like experience.

## The solution

8 named patterns that map physical intensity to semantic meaning:

| Method | Pattern | Timing | Use case |
|--------|---------|--------|----------|
| `success()` | medium → heavy | 80ms gap | Task completed, payment confirmed |
| `celebration()` | medium → heavy → medium | 60ms, 100ms | Achievement unlocked, milestone reached |
| `error()` | heavy → heavy → medium | 60ms, 60ms | Validation failed, request denied |
| `warning()` | heavy → heavy | 80ms gap | Delete confirmation, destructive action |
| `transition()` | medium | single | Screen change, status update |
| `confirm()` | light | single | Button tap acknowledgment |
| `selection()` | selection click | single | Toggle, radio, checkbox |
| `refresh()` | medium | single | Pull-to-refresh trigger |

## Why patterns matter

A single `heavyImpact()` for both success and error trains users to ignore haptics entirely. The crescendo on `success()` (medium → heavy) feels like momentum building. The decrescendo on `error()` (heavy → heavy → medium) feels like something deflating. Users can't articulate why, but they feel the difference.

## Usage

```dart
import 'package:flutter_haptic_patterns/flutter_haptic_patterns.dart';

Future<void> onTaskCompleted() => HapticPatterns.success();
```

### In a Flutter widget

```dart
import 'package:flutter/material.dart';
import 'package:flutter_haptic_patterns/flutter_haptic_patterns.dart';

Widget hapticPreviewButton() => TextButton(
  onPressed: HapticPatterns.confirm,
  child: const Text('Try confirmation feedback'),
);
```

## Platform behavior

- **iOS and Android**: Calls Flutter's `HapticFeedback` APIs. The operating system and device determine the resulting feedback; individual patterns may not feel distinct on every device.
- **Web, macOS, Linux, Windows**: All methods are no-ops. No errors thrown.

`HapticPatterns.supported` reports whether the current Flutter target is iOS or Android (and is false on web). It checks the platform only; it does not detect whether the device has haptic hardware or whether haptics are enabled.

## Installation

```yaml
dependencies:
  flutter_haptic_patterns:
    git:
      url: https://github.com/shanemhamilton/flutter_haptic_patterns.git
      ref: 42ed7e2fce2b1006692b1532e371e5884bf055b1
```

This installs the verified repository revision directly from Git. The package is not currently published on pub.dev.

## Run the example

From the repository root, generate the Android and iOS runners with Flutter, then launch the demo on a connected phone. Use an Android device with the Android SDK or an iPhone with Xcode on macOS and development signing configured.

```sh
flutter create --platforms=android,ios --project-name flutter_haptic_patterns_example --empty example
cd example
flutter run
```

The generator preserves the demo source and its local package dependency. Tap a pattern in the demo to try its feedback.

If Xcode rejects the generated iOS deployment target, open `example/ios/Runner.xcworkspace` and update **iOS Deployment Target** under the Runner project's **Build Settings** to a version supported by your Xcode.

## Zero dependencies

The package uses Flutter's built-in haptic APIs and adds no runtime dependencies.

## License

MIT
