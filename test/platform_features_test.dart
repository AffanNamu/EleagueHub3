import 'package:eleaguehub3/core/config/platform_features.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

// The iPhone app is voice-only: Go Live / Watch Live (screen + camera
// sharing) must never be offered on iOS. Android keeps it.
void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('Go Live is not offered on iPhone', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    expect(PlatformFeatures.liveVideoEnabled, isFalse);
  });

  test('Go Live stays on Android', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    expect(PlatformFeatures.liveVideoEnabled, isTrue);
  });
}
