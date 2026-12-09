import 'package:flutter/material.dart';

import 'package:cycle_app/core/design_system/design_system.dart';

/// "✓ NORMAL" (success) or "ⓘ OUTSIDE THE USUAL RANGE" (wine): the status
/// next to a cycle number (DESIGN.md 24, 26).
class RangeMark extends StatelessWidget {
  const RangeMark({
    super.key,
    required this.label,
    required this.ok,
    this.compact = false,
  });

  final String label;
  final bool ok;

  /// Sentence case, no letter spacing: for narrow tiles, where capitals
  /// would break inside a word ("NORMA L").
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final color = ok ? AppColors.success : AppColors.primary;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        LumaIcon(
          ok ? Ix.bold('check_circle') : Ix.bold('info'),
          size: compact ? 14 : 16,
          color: color,
        ),
        SizedBox(width: compact ? 3 : 4),
        Flexible(
          child: Text(
            compact ? label : label.toUpperCase(),
            style: AppText.labelSmall.copyWith(
              color: color,
              fontWeight: FontWeight.w800,
              letterSpacing: compact ? 0 : 0.6,
            ),
          ),
        ),
      ],
    );
  }
}
