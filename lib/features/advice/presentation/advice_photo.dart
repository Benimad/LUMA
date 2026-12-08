import 'package:flutter/material.dart';

/// Painted advice covers (DESIGN.md 40.3), selected by stable content id across all locales.
String advicePhotoForArticle(String id) => switch (id) {
  // Neighbours in one row get different covers.
  'cycle-phases' || 'cycle-normal' => 'cycle',
  'cycle-irregular' => 'guide',
  'period-cramps' => 'period',
  'period-heavy' || 'period-products' => 'products',
  'period-pms' || 'headaches' => 'pms',
  'bloating' || 'discharge' => 'symptoms',
  'sleep-cycle' => 'sleep',
  'fertile-window' || 'ttc-first-steps' => 'fertility',
  'ovulation-tests' => 'guide',
  'pregnancy-signs' || 'pregnancy-first-weeks' => 'pregnancy',
  'mood-cycle' || 'app-low-energy' => 'mood',
  'stress-cycle' => 'sleep',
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
      'assets/illustrations/advice_$name.webp',
      width: width,
      height: height,
      fit: BoxFit.cover,
      filterQuality: FilterQuality.medium,
      excludeFromSemantics: true,
    ),
  );
}
