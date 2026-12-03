import 'dart:ui';

/// A teardrop petal pointing along +x: sharp tip at [tip], round end at
/// [end]. [widthRatio] is the half-width as a share of the length.
/// Shared by the Petaly mark and the petal ring, so both read as one family.
Path petalPath(double tip, double end, {double widthRatio = 0.34}) {
  final l = end - tip;
  final w = l * widthRatio;
  final a = tip;
  return Path()
    ..moveTo(a, 0)
    ..cubicTo(a + l * 0.16, -w * 0.18, a + l * 0.30, -w, a + l * 0.58, -w)
    ..cubicTo(a + l * 0.86, -w, end, -w * 0.55, end, 0)
    ..cubicTo(end, w * 0.55, a + l * 0.86, w, a + l * 0.58, w)
    ..cubicTo(a + l * 0.30, w, a + l * 0.16, w * 0.18, a, 0)
    ..close();
}

/// Dashed copy of [source] (for estimates: a dashed outline reads as
/// "not certain").
Path dashPath(Path source, {double dash = 3, double gap = 2.5}) {
  final out = Path();
  for (final metric in source.computeMetrics()) {
    var d = 0.0;
    while (d < metric.length) {
      out.addPath(metric.extractPath(d, d + dash), Offset.zero);
      d += dash + gap;
    }
  }
  return out;
}
