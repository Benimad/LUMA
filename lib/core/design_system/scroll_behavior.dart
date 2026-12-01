import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/material.dart';

/// iOS bouncing scroll on every platform (design/DESIGN.md 6b), with mouse
/// and trackpad drag kept for Chrome and desktop.
class LumaScrollBehavior extends MaterialScrollBehavior {
  const LumaScrollBehavior();

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) =>
      const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics());

  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
    PointerDeviceKind.stylus,
  };

  // No Android stretch/glow: the bounce is the overscroll.
  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) => child;
}
