//lib/core/Widgets/glass_scoffold.dart
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'animated_bubble_background.dart';

class GlassScaffold extends StatelessWidget {
  const GlassScaffold({
    super.key,
    this.appBar,
    required this.body,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.bottomNavigationBar,
    this.extendBody = true,
    this.resizeToAvoidBottomInset = true,
    this.useBubbles = true,
  });

  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final Widget? bottomNavigationBar;
  final bool extendBody;
  final bool resizeToAvoidBottomInset;
  final bool useBubbles;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;

    // ULTRA-SAFE WEB RENDERER
    // Fixes the "blank screen" crash on large desktop browsers by
    // removing complex stacks, floating gradients, and off-canvas elements
    // that exceed WebGL texture limits on large desktop monitors.
    if (kIsWeb) {
      return Scaffold(
        extendBody: extendBody,
        extendBodyBehindAppBar: appBar != null,
        resizeToAvoidBottomInset: resizeToAvoidBottomInset,
        backgroundColor: brightness == Brightness.dark
            ? const Color(0xFF0F172A)
            : const Color(0xFFFFFFFF),
        appBar: appBar,
        floatingActionButton: floatingActionButton,
        floatingActionButtonLocation: floatingActionButtonLocation,
        bottomNavigationBar: bottomNavigationBar,
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: AppTheme.backgroundGradient(brightness),
          ),
          // Bypassing StackFit.expand prevents layout constraint crashes
          child: body,
        ),
      );
    }

    final showBubbles = useBubbles && !kIsWeb;

    return Scaffold(
      extendBody: extendBody,
      extendBodyBehindAppBar: appBar != null,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      backgroundColor: Colors.transparent,
      appBar: appBar,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: floatingActionButtonLocation,
      bottomNavigationBar: bottomNavigationBar,
      body: Stack(
        fit: StackFit.expand,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: AppTheme.backgroundGradient(brightness),
            ),
          ),
          if (showBubbles)
            const Positioned.fill(
              child: IgnorePointer(
                child: AnimatedBubbleBackground(),
              ),
            ),
          if (brightness == Brightness.light)
            Positioned(
              top: -90,
              right: -70,
              child: IgnorePointer(
                child: Container(
                  width: 240,
                  height: 240,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Color(0x26B6FF00),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
          if (brightness == Brightness.dark)
            Positioned(
              bottom: -120,
              left: -80,
              child: IgnorePointer(
                child: Container(
                  width: 280,
                  height: 280,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Color(0x18B6FF00),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
          Positioned.fill(child: _WideScreenContent(child: body)),
        ],
      ),
    );
  }
}

/// Phone-style layouts stretch edge to edge on wide screens (an iPad in
/// landscape is 1180-1366pt wide), which App Review sees when it tests on
/// iPad. Above [maxWidth] the content is centred at [maxWidth] while the
/// background keeps filling the screen. MediaQuery's size is narrowed to
/// match, so layouts that read the screen width agree with the space they
/// actually get. Narrower screens -- every phone, and iPads in portrait --
/// are passed through unchanged.
class _WideScreenContent extends StatelessWidget {
  const _WideScreenContent({required this.child});

  static const double maxWidth = 900;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth <= maxWidth) return child;
        final mq = MediaQuery.of(context);
        return Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: maxWidth,
            height: constraints.maxHeight,
            child: MediaQuery(
              data: mq.copyWith(size: Size(maxWidth, mq.size.height)),
              child: child,
            ),
          ),
        );
      },
    );
  }
}
