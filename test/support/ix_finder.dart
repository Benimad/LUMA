import 'package:cycle_app/core/design_system/luma_icon.dart';
import 'package:flutter_test/flutter_test.dart';

/// Finds an SVG icon ([LumaIcon]) by name, in any style.
Finder findIx(Ix icon) => find.byWidgetPredicate(
  (w) => w is LumaIcon && w.icon.name == icon.name,
  description: 'LumaIcon ${icon.name}',
);
