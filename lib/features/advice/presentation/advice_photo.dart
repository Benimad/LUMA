import 'package:flutter/material.dart';

/// Local editorial photos, selected by stable content id across all locales.
String advicePhotoForArticle(String id) => switch (id) {
  'cycle-phases' || 'cycle-normal' || 'cycle-irregular' => 'cycle',
  'period-cramps' || 'period-heavy' => 'period',
  'period-products' => 'products',
  'period-pms' || 'bloating' || 'headaches' || 'discharge' => 'symptoms',
  'sleep-cycle' => 'sleep',
  'fertile-window' || 'ovulation-tests' || 'ttc-first-steps' => 'fertility',
  'pregnancy-signs' || 'pregnancy-first-weeks' => 'pregnancy',
  'mood-cycle' || 'stress-cycle' || 'app-low-energy' => 'mood',
  'iron-periods' || 'app-meals' => 'nutrition',
  'move-cycle' => 'movement',
  _ => 'guide',
};

class AdvicePhoto extends StatelessWidget {
  const AdvicePhoto(
    this.name, {
    super.key,
    required this.width,
    required this.height,
    this.radius = 16,
  });

  final String name;
  final double width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(radius),
    child: Image.asset(
      'assets/illustrations/advice_$name.png',
      width: width,
      height: height,
      fit: BoxFit.cover,
      filterQuality: FilterQuality.medium,
      excludeFromSemantics: true,
    ),
  );
}
