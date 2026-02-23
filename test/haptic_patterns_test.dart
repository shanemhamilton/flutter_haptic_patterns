import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_haptic_patterns/flutter_haptic_patterns.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late List<MethodCall> log;
  late List<DateTime> timestamps;

  setUp(() {
    log = <MethodCall>[];
    timestamps = <DateTime>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
      log.add(call);
      if (call.method == 'HapticFeedback.vibrate') {
        timestamps.add(DateTime.now());
      }
      return null;
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
  });

  List<MethodCall> hapticCalls() =>
      log.where((c) => c.method == 'HapticFeedback.vibrate').toList();

  group('pattern sequences', () {
    test('success produces medium then heavy impact', () async {
      await HapticPatterns.success();

      final calls = hapticCalls();
      expect(calls, hasLength(2));
      expect(calls[0].arguments, 'HapticFeedbackType.mediumImpact');
      expect(calls[1].arguments, 'HapticFeedbackType.heavyImpact');
    });

    test('celebration produces medium, heavy, medium', () async {
      await HapticPatterns.celebration();

      final calls = hapticCalls();
      expect(calls, hasLength(3));
      expect(calls[0].arguments, 'HapticFeedbackType.mediumImpact');
      expect(calls[1].arguments, 'HapticFeedbackType.heavyImpact');
      expect(calls[2].arguments, 'HapticFeedbackType.mediumImpact');
    });

    test('error produces heavy, heavy, medium', () async {
      await HapticPatterns.error();

      final calls = hapticCalls();
      expect(calls, hasLength(3));
      expect(calls[0].arguments, 'HapticFeedbackType.heavyImpact');
      expect(calls[1].arguments, 'HapticFeedbackType.heavyImpact');
      expect(calls[2].arguments, 'HapticFeedbackType.mediumImpact');
    });

    test('warning produces two heavy impacts', () async {
      await HapticPatterns.warning();

      final calls = hapticCalls();
      expect(calls, hasLength(2));
      expect(calls[0].arguments, 'HapticFeedbackType.heavyImpact');
      expect(calls[1].arguments, 'HapticFeedbackType.heavyImpact');
    });

    test('transition produces single medium impact', () async {
      await HapticPatterns.transition();

      final calls = hapticCalls();
      expect(calls, hasLength(1));
      expect(calls[0].arguments, 'HapticFeedbackType.mediumImpact');
    });

    test('confirm produces single light impact', () async {
      await HapticPatterns.confirm();

      final calls = hapticCalls();
      expect(calls, hasLength(1));
      expect(calls[0].arguments, 'HapticFeedbackType.lightImpact');
    });

    test('selection produces selection click', () async {
      await HapticPatterns.selection();

      final calls = hapticCalls();
      expect(calls, hasLength(1));
      expect(calls[0].arguments, 'HapticFeedbackType.selectionClick');
    });

    test('refresh produces single medium impact', () async {
      await HapticPatterns.refresh();

      final calls = hapticCalls();
      expect(calls, hasLength(1));
      expect(calls[0].arguments, 'HapticFeedbackType.mediumImpact');
    });
  });

  group('timing gaps', () {
    test('success has a delay between impacts', () async {
      await HapticPatterns.success();

      expect(timestamps, hasLength(2));
      final gap = timestamps[1].difference(timestamps[0]);
      // Allow 50-200ms range to account for test execution overhead
      expect(gap.inMilliseconds, greaterThanOrEqualTo(50));
    });

    test('celebration has delays between all three impacts', () async {
      await HapticPatterns.celebration();

      expect(timestamps, hasLength(3));
      final gap1 = timestamps[1].difference(timestamps[0]);
      final gap2 = timestamps[2].difference(timestamps[1]);
      expect(gap1.inMilliseconds, greaterThanOrEqualTo(30));
      expect(gap2.inMilliseconds, greaterThanOrEqualTo(60));
    });

    test('error has delays between all three impacts', () async {
      await HapticPatterns.error();

      expect(timestamps, hasLength(3));
      final gap1 = timestamps[1].difference(timestamps[0]);
      final gap2 = timestamps[2].difference(timestamps[1]);
      expect(gap1.inMilliseconds, greaterThanOrEqualTo(30));
      expect(gap2.inMilliseconds, greaterThanOrEqualTo(30));
    });

    test('warning has a delay between impacts', () async {
      await HapticPatterns.warning();

      expect(timestamps, hasLength(2));
      final gap = timestamps[1].difference(timestamps[0]);
      expect(gap.inMilliseconds, greaterThanOrEqualTo(50));
    });
  });

  group('concurrency guard', () {
    test('overlapping calls are dropped', () async {
      // Fire two patterns without awaiting the first
      final first = HapticPatterns.success();
      final second = HapticPatterns.error();

      await first;
      await second;

      // Only the first pattern should have played (2 impacts for success)
      final calls = hapticCalls();
      expect(calls, hasLength(2));
      expect(calls[0].arguments, 'HapticFeedbackType.mediumImpact');
      expect(calls[1].arguments, 'HapticFeedbackType.heavyImpact');
    });

    test('sequential calls both play', () async {
      await HapticPatterns.success();
      await HapticPatterns.error();

      final calls = hapticCalls();
      expect(calls, hasLength(5)); // 2 for success + 3 for error
    });
  });

  group('platform support', () {
    test('supported returns true for mobile test environment', () {
      // Test runner defaults to android target platform
      expect(HapticPatterns.supported, isTrue);
    });
  });
}
