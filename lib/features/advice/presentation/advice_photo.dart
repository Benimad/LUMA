import 'package:flutter/material.dart';

/// Painted advice covers (DESIGN.md 40.3), selected by stable content id across all locales.
String advicePhotoForArticle(String id) => switch (id) {
  // One cover per article.
  'cycle-phases' => 'cycle',
  'cycle-normal' => 'cycle_normal',
  'cycle-irregular' => 'cycle_irregular',
  'period-cramps' => 'period',
  'period-heavy' => 'period_heavy',
  'period-products' => 'products',
  'period-pms' => 'pms',
  'headaches' => 'headaches',
  'bloating' => 'symptoms',
  'discharge' => 'discharge',
  'sleep-cycle' => 'sleep',
  'fertile-window' => 'fertility',
  'ovulation-tests' => 'ovulation_tests',
  'ttc-first-steps' => 'ttc',
  'pregnancy-signs' => 'pregnancy',
  'pregnancy-first-weeks' => 'pregnancy_weeks',
  'mood-cycle' => 'mood',
  'stress-cycle' => 'stress',
  'app-low-energy' => 'low_energy',
  'iron-periods' => 'nutrition',
  'app-meals' => 'meals',
  'move-cycle' => 'movement',
  'app-journal' => 'journal',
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
      'assets/illustrations/advice_$name.webp',
      width: width,
      height: height,
      fit: BoxFit.cover,
      filterQuality: FilterQuality.medium,
      excludeFromSemantics: true,
    ),
  );
}
