import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/core/design_system/design_system.dart';

/// "✓ NORMAL" (success) or "ⓘ OUTSIDE THE USUAL RANGE" (wine): the status
/// next to a cycle number (DESIGN.md 24, 26).
class RangeMark extends StatelessWidget {
  const RangeMark({super.key, required this.label, required this.ok});

  final String label;
  final bool ok;

  @override
  Widget build(BuildContext context) {
    final color = ok ? AppColors.success : AppColors.primary;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          ok ? PhosphorIconsFill.checkCircle : PhosphorIconsFill.info,
          size: 16,
          color: color,
        ),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            label.toUpperCase(),
            style: AppText.labelSmall.copyWith(
              color: color,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.6,
            ),
          ),
        ),
      ],
    );
  }
}
