import 'package:flutter/material.dart';

import 'cycle_engine.dart';

class AppColors {
  static const period = Color(0xFFE5486B);
  static const predicted = Color(0xFFF4A3B5);
  static const fertile = Color(0xFF4FB3A9);
  static const ovulation = Color(0xFF7C5CFC);
  static const bg = Color(0xFFFFF7F8);
}

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: AppColors.period,
    brightness: Brightness.light,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.bg,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.bg,
      surfaceTintColor: Colors.transparent,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: .4)),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
  );
}

String phaseLabel(Phase p) => switch (p) {
  Phase.menstruation => 'Menstruation',
  Phase.follicular => 'Follicular phase',
  Phase.fertile => 'Fertile window',
  Phase.ovulation => 'Ovulation day',
  Phase.luteal => 'Luteal phase',
};

String phaseHint(Phase p) => switch (p) {
  Phase.menstruation => 'Rest, stay hydrated and be kind to yourself.',
  Phase.follicular => 'Energy is rising. Great time to start new things.',
  Phase.fertile => 'Chances of getting pregnant are higher.',
  Phase.ovulation => 'Peak fertility today.',
  Phase.luteal => 'You may feel tired or moody (PMS). Sleep well.',
};

Color phaseColor(Phase p) => switch (p) {
  Phase.menstruation => AppColors.period,
  Phase.follicular => const Color(0xFFF2A65A),
  Phase.fertile => AppColors.fertile,
  Phase.ovulation => AppColors.ovulation,
  Phase.luteal => const Color(0xFF6C7A99),
};
