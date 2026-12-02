import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/features/advice/data/article.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// [c]'s name in the app language (ArticleCategory.label stays English).
String categoryLabel(AppLocalizations l, ArticleCategory c) => switch (c) {
  ArticleCategory.cycle => l.advCatCycle,
  ArticleCategory.periods => l.advCatPeriods,
  ArticleCategory.symptoms => l.advCatSymptoms,
  ArticleCategory.fertility => l.advCatFertility,
  ArticleCategory.pregnancy => l.advCatPregnancy,
  ArticleCategory.mind => l.advCatMind,
  ArticleCategory.nutrition => l.advCatNutrition,
  ArticleCategory.app => l.advCatApp,
};

// Phosphor icons set matchTextDirection, so carets and arrows mirror in
// RTL by themselves: never swap them by hand.

/// Spoken label for an article card: "Title. 4 minute read".
String articleSemantics(BuildContext context, Article a, {String? title}) =>
    '${title ?? a.title}. ${context.l10n.advReadingTimeLong(a.readingMinutes)}';

/// Blue or yellow art that is recoloured into the rose range (DESIGN.md 13).
const _pinkArt = {'calendar', 'regular', 'book', 'bell', 'shield', 'backpain'};

/// The 3D emoji for [name], recoloured when it would clash with the palette.
class AdviceEmoji extends StatelessWidget {
  const AdviceEmoji(this.name, {super.key, this.size = 40});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) =>
      LumaEmoji(name, size: size, pink: _pinkArt.contains(name));
}

const _cardShadow = [
  BoxShadow(color: Color(0x0D2E2530), blurRadius: 18, offset: Offset(0, 6)),
];

ShapeDecoration _whiteCard(double radius) => ShapeDecoration(
  color: AppColors.surface,
  shape: RoundedSuperellipseBorder(
    borderRadius: BorderRadius.all(Radius.circular(radius)),
    side: const BorderSide(color: AppColors.hairline),
  ),
  shadows: _cardShadow,
);

/// "4 min read" (localized) with a small clock.
class ReadingTime extends StatelessWidget {
  const ReadingTime(this.minutes, {super.key, this.color});

  final int minutes;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.plumSoft;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(PhosphorIconsRegular.clock, size: 14, color: c),
        const SizedBox(width: AppSpacing.xs),
        Flexible(
          child: Text(
            context.l10n.advReadingTime(minutes),
            style: AppText.caption.copyWith(color: c),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

/// A pastel tile holding an article's art.
class ArticleArtTile extends StatelessWidget {
  const ArticleArtTile({
    super.key,
    required this.article,
    required this.size,
    this.radius = AppRadii.tile,
  });

  final Article article;
  final double size;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: ShapeDecoration(
        color: article.category.tint,
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.all(Radius.circular(radius)),
        ),
      ),
      alignment: Alignment.center,
      child: AdviceEmoji(article.emoji, size: size * 0.62),
    );
  }
}

/// The big card at the top of the library.
class FeaturedArticleCard extends StatelessWidget {
  const FeaturedArticleCard({
    super.key,
    required this.article,
    required this.onOpen,
  });

  final Article article;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return LumaPressable(
      onPressed: onOpen,
      semanticLabel: articleSemantics(
        context,
        article,
        title: context.l10n.advFeaturedLabel(article.title),
      ),
      child: Container(
        decoration: ShapeDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFCE4EC), Color(0xFFF7D3E0)],
          ),
          shape: const RoundedSuperellipseBorder(
            borderRadius: BorderRadius.all(Radius.circular(28)),
            side: BorderSide(color: Color(0xE6FFFFFF)),
          ),
          shadows: const [
            BoxShadow(
              color: Color(0x1A7A2E52),
              blurRadius: 24,
              offset: Offset(0, 10),
            ),
          ],
        ),
        padding: const EdgeInsetsDirectional.fromSTEB(20, 20, 12, 20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.advFeatured(
                      categoryLabel(context.l10n, article.category),
                    ),
                    style: AppText.eyebrow,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(article.title, style: AppText.title),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    article.summary,
                    style: AppText.bodySmall.copyWith(
                      color: AppColors.plumSoft,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Wrap(
                    spacing: AppSpacing.md,
                    runSpacing: AppSpacing.sm,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Container(
                        height: 34,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: const ShapeDecoration(
                          color: AppColors.primary,
                          shape: StadiumBorder(),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              context.l10n.advRead,
                              style: AppText.labelSmall.copyWith(
                                color: AppColors.onStrongFill,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Icon(
                              PhosphorIconsBold.arrowRight,
                              size: 14,
                              color: AppColors.onStrongFill,
                            ),
                          ],
                        ),
                      ),
                      ReadingTime(article.readingMinutes),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            GentleFloat(
              amplitude: 4,
              child: Container(
                width: 104,
                height: 104,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [Color(0xFFFFFFFF), Color(0x00FFFFFF)],
                  ),
                ),
                alignment: Alignment.center,
                child: AdviceEmoji(article.emoji, size: 84),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Card for horizontal rows: art on top, title and reading time below.
class ArticleCard extends StatelessWidget {
  const ArticleCard({super.key, required this.article, required this.onOpen});

  static const width = 188.0;
  static const height = 212.0;

  final Article article;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return LumaPressable(
      onPressed: onOpen,
      semanticLabel: articleSemantics(context, article),
      child: Container(
        width: width,
        height: height,
        decoration: _whiteCard(22),
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 100,
              width: double.infinity,
              decoration: ShapeDecoration(
                color: article.category.tint,
                shape: const RoundedSuperellipseBorder(
                  borderRadius: AppRadii.tileBorder,
                ),
              ),
              alignment: Alignment.center,
              child: AdviceEmoji(article.emoji, size: 64),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 10, 8, 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        article.title,
                        style: AppText.label.copyWith(
                          fontSize: 15,
                          height: 20 / 15,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    ReadingTime(article.readingMinutes),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A horizontal row of [ArticleCard]s.
class ArticleCarousel extends StatelessWidget {
  const ArticleCarousel({
    super.key,
    required this.articles,
    required this.onOpen,
    this.sidePadding = AppSpacing.screen,
  });

  final List<Article> articles;
  final ValueChanged<Article> onOpen;

  /// Space before the first and after the last card. The row itself runs
  /// edge to edge so cards stay tappable while scrolling.
  final double sidePadding;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: ArticleCard.height + 24,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: EdgeInsets.fromLTRB(sidePadding, 0, sidePadding, 24),
        itemCount: articles.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.md),
        itemBuilder: (context, i) => ArticleCard(
          article: articles[i],
          onOpen: () => onOpen(articles[i]),
        ),
      ),
    );
  }
}

/// Full-width row for lists (a category, search results, saved).
class ArticleRow extends StatelessWidget {
  const ArticleRow({super.key, required this.article, required this.onOpen});

  final Article article;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return LumaPressable(
      onPressed: onOpen,
      semanticLabel: articleSemantics(context, article),
      child: Container(
        decoration: _whiteCard(AppRadii.card - 2),
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            ArticleArtTile(article: article, size: 72),
            const SizedBox(width: AppSpacing.md + 2),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article.title,
                    style: AppText.label.copyWith(fontSize: 15),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    article.summary,
                    style: AppText.caption.copyWith(
                      color: AppColors.plumSoft,
                      fontSize: 13,
                      height: 18 / 13,
                      fontWeight: FontWeight.w400,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  ReadingTime(article.readingMinutes),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            Icon(
              PhosphorIconsRegular.caretRight,
              size: 18,
              color: AppColors.plumSoft,
            ),
          ],
        ),
      ),
    );
  }
}

/// A pill filter chip with optional art. Height is pinned to 40
/// (LESSONS.md 2026-11-28).
class AdviceChip extends StatelessWidget {
  const AdviceChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.emoji,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final String? emoji;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? AppColors.onStrongFill : AppColors.plum;
    return Semantics(
      selected: selected,
      child: LumaPressable(
        onPressed: onTap,
        child: AnimatedContainer(
          duration: LumaMotion.select,
          height: AppDims.chipHeight,
          padding: EdgeInsetsDirectional.fromSTEB(
            emoji != null || icon != null ? 10 : 16,
            0,
            16,
            0,
          ),
          decoration: ShapeDecoration(
            color: selected ? AppColors.primary : const Color(0xCCFFFFFF),
            shape: StadiumBorder(
              side: BorderSide(
                color: selected ? AppColors.primary : AppColors.hairline,
              ),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (emoji != null) ...[
                AdviceEmoji(emoji!, size: 22),
                const SizedBox(width: 6),
              ] else if (icon != null) ...[
                Icon(icon, size: 18, color: fg),
                const SizedBox(width: 6),
              ],
              Text(label, style: AppText.labelSmall.copyWith(color: fg)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Section title with an optional "See all" link.
class AdviceSectionHeader extends StatelessWidget {
  const AdviceSectionHeader({super.key, required this.title, this.onSeeAll});

  final String title;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: AppText.titleSmall.copyWith(color: AppColors.wine),
            ),
          ),
          if (onSeeAll != null)
            LumaPressable(
              onPressed: onSeeAll,
              semanticLabel: context.l10n.advSeeAllIn(title),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xs,
                  vertical: AppSpacing.sm,
                ),
                child: Text(
                  context.l10n.advSeeAll,
                  style: AppText.labelSmall.copyWith(color: AppColors.iris),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// "Education only, not medical advice." in the app language.
class EducationNote extends StatelessWidget {
  const EducationNote({super.key, this.text});

  /// Overrides the default localized note.
  final String? text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 1),
          child: Icon(
            PhosphorIconsRegular.info,
            size: 16,
            color: AppColors.plumSoft,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            text ?? context.l10n.advEducationNote,
            style: AppText.caption.copyWith(color: AppColors.plumSoft),
          ),
        ),
      ],
    );
  }
}

/// Empty state: small art, one plain line, a hint and one fixing action.
class AdviceEmptyState extends StatelessWidget {
  const AdviceEmptyState({
    super.key,
    required this.emoji,
    required this.title,
    required this.hint,
    this.actionLabel,
    this.onAction,
  });

  final String emoji;
  final String title;
  final String hint;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Column(
        children: [
          AdviceEmoji(emoji, size: 72),
          const SizedBox(height: AppSpacing.lg),
          Text(
            title,
            style: AppText.titleSmall.copyWith(color: AppColors.wine),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            hint,
            style: AppText.bodySmall.copyWith(color: AppColors.plumSoft),
            textAlign: TextAlign.center,
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: AppSpacing.lg),
            LumaButton.secondary(
              label: actionLabel!,
              onPressed: onAction,
              expand: false,
            ),
          ],
        ],
      ),
    );
  }
}
