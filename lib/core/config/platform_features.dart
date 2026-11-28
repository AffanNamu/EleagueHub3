// lib/core/config/platform_features.dart
import 'package:flutter/foundation.dart';

/// Features that are offered on some platforms only.
class PlatformFeatures {
  const PlatformFeatures._();

  /// Go Live / Watch Live (lib/features/live): the host shares their screen
  /// and front camera with nearby viewers over local Wi-Fi.
  ///
  /// Owner decision (2026-11-28): the iPhone app is voice-only -- no screen
  /// sharing and no camera/video streaming -- so this is not offered on iOS
  /// at all (no entry points, and the /live routes redirect home). It was
  /// already unavailable on web. Android keeps it. Voice rooms, Highlights
  /// and video in Feed posts are unaffected.
  static bool get liveVideoEnabled =>
      !kIsWeb && defaultTargetPlatform != TargetPlatform.iOS;
}
