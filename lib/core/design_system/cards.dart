import 'package:flutter/widgets.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/core/theme/app_theme.dart';

/// Dark plum card with a sparkle tile for one encouraging fact
/// (design/DESIGN.md 11). At most one per screen.
class LumaTipCard extends StatelessWidget {
  const LumaTipCard({super.key, required this.lead, required this.text});

  /// Bold first sentence.
  final String lead;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: const ShapeDecoration(
        color: AppColors.plum,
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.all(Radius.circular(22)),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const ShapeDecoration(
              color: Color(0x1FFFFFFF),
              shape: RoundedSuperellipseBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
            ),
            child: const Icon(
              PhosphorIconsRegular.sparkle,
              size: 20,
              color: AppColors.phaseFertile,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '$lead ',
                    style: AppText.label.copyWith(color: AppColors.cream),
                  ),
                  TextSpan(
                    text: text,
                    style: AppText.body.copyWith(
                      color: AppColors.cream.withValues(alpha: 0.75),
                      fontSize: 15,
                      height: 22 / 15,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// White card with a list of rows: day label, icon tile, title, eyebrow
/// sub-line and a status dot (Ready screen "Your first week").
class LumaPlanCard extends StatelessWidget {
  const LumaPlanCard({
    super.key,
    required this.title,
    required this.badge,
    required this.rows,
  });

  final String title;
  final String badge;

  /// (day, icon, title, sub-line, highlighted)
  final List<(String, IconData, String, String, bool)> rows;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const ShapeDecoration(
        color: AppColors.surface,
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.all(Radius.circular(24)),
          side: BorderSide(color: AppColors.hairline),
        ),
      ),
      child: Column(
        children: [
          Container(
            height: 3,
            margin: const EdgeInsets.symmetric(horizontal: 24),
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(3)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 16, 8),
            child: Row(
              children: [
                Expanded(child: Text(title, style: AppText.titleSmall)),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: const BoxDecoration(
                    color: AppColors.primarySoft,
                    borderRadius: AppRadii.pillBorder,
                  ),
                  child: Text(
                    badge,
                    style: AppText.eyebrow.copyWith(fontSize: 11),
                  ),
                ),
              ],
            ),
          ),
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0)
              const Padding(
                padding: EdgeInsets.only(left: 20),
                child: SizedBox(
                  height: 1,
                  width: double.infinity,
                  child: ColoredBox(color: AppColors.hairline),
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
              child: Row(
                children: [
                  SizedBox(
                    width: 44,
                    child: Text(
                      rows[i].$1,
                      style: AppText.eyebrow.copyWith(
                        color: AppColors.plumMuted,
                        fontSize: 11,
                      ),
                    ),
                  ),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: ShapeDecoration(
                      color: rows[i].$5
                          ? AppColors.primarySoft
                          : AppColors.cream,
                      shape: const RoundedSuperellipseBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                    ),
                    child: Icon(rows[i].$2, size: 20, color: AppColors.plum),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(rows[i].$3, style: AppText.label),
                        const SizedBox(height: 2),
                        Text(
                          rows[i].$4,
                          style: AppText.eyebrow.copyWith(
                            color: AppColors.plumMuted,
                            fontSize: 10.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: rows[i].$5
                          ? AppColors.primary
                          : AppColors.hairline,
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 4),
        ],
      ),
    );
  }
}
