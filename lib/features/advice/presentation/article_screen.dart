import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/features/advice/data/article.dart';
import 'package:cycle_app/features/advice/data/articles_by_locale.dart';
import 'package:cycle_app/features/advice/data/saved_articles.dart';
import 'package:cycle_app/features/advice/presentation/advice_widgets.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// The article reader, pushed with a Cupertino route (swipe back works).
class ArticleScreen extends StatelessWidget {
  const ArticleScreen({super.key, required this.article, required this.saved});

  final Article article;
  final SavedArticles saved;

  void _openRelated(BuildContext context, Article a) {
    Navigator.of(context).push(
      CupertinoPageRoute<void>(
        builder: (_) => ArticleScreen(article: a, saved: saved),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Same id in the app language, so a language change shows up here too.
    final library = articlesFor(Localizations.localeOf(context).languageCode);
    final article = articleIn(library, this.article.id) ?? this.article;
    final related = relatedIn(library, article);
    final bottom = MediaQuery.paddingOf(context).bottom + AppSpacing.xxl;
    var step = 0;
    Widget enter(Widget child) =>
        StaggerIn(index: step < 5 ? step++ : 5, child: child);

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _TopBar(article: article, saved: saved),
            Expanded(
              child: ListView(
                key: const ValueKey('article-body'),
                padding: EdgeInsets.only(top: AppSpacing.sm, bottom: bottom),
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.screen,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        enter(_Hero(article: article)),
                        const SizedBox(height: AppSpacing.xl),
                        enter(
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                spacing: AppSpacing.md,
                                runSpacing: AppSpacing.xs,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    categoryLabel(
                                      context.l10n,
                                      article.category,
                                    ),
                                    style: AppText.eyebrow,
                                  ),
                                  ReadingTime(article.readingMinutes),
                                ],
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(article.title, style: AppText.headline),
                              const SizedBox(height: AppSpacing.md),
                              Text(article.summary, style: AppText.lead),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        for (final s in article.sections)
                          enter(_SectionBlock(section: s)),
                        if (article.doctorNote != null) ...[
                          const SizedBox(height: AppSpacing.sm),
                          _DoctorNote(text: article.doctorNote!),
                        ],
                        if (article.sources.isNotEmpty) ...[
                          const SizedBox(height: AppSpacing.xl),
                          _Sources(sources: article.sources),
                        ],
                        const SizedBox(height: AppSpacing.xl),
                        const EducationNote(),
                      ],
                    ),
                  ),
                  if (related.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.xxl),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.screen,
                      ),
                      child: AdviceSectionHeader(
                        title: context.l10n.advKeepReading,
                      ),
                    ),
                    ArticleCarousel(
                      articles: related,
                      onOpen: (a) => _openRelated(context, a),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.article, required this.saved});

  final Article article;
  final SavedArticles saved;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      child: Row(
        children: [
          // Tooltip "Back" also lets tests and assistive tech find it.
          Tooltip(
            message: context.l10n.commonBack,
            excludeFromSemantics: true,
            child: LumaIconButton(
              icon: PhosphorIconsBold.caretLeft,
              semanticLabel: context.l10n.commonBack,
              onPressed: () => Navigator.of(context).maybePop(),
            ),
          ),
          const Spacer(),
          ListenableBuilder(
            listenable: saved,
            builder: (context, _) {
              final on = saved.isSaved(article.id);
              return LumaIconButton(
                icon: on
                    ? PhosphorIconsFill.bookmarkSimple
                    : PhosphorIconsBold.bookmarkSimple,
                semanticLabel: on
                    ? context.l10n.advRemoveSaved
                    : context.l10n.advSaveArticle,
                onPressed: () {
                  HapticFeedback.selectionClick();
                  saved.toggle(article.id);
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 188,
      decoration: ShapeDecoration(
        color: article.category.tint,
        shape: const RoundedSuperellipseBorder(
          borderRadius: BorderRadius.all(Radius.circular(28)),
        ),
      ),
      alignment: Alignment.center,
      child: GentleFloat(
        amplitude: 5,
        child: Container(
          width: 150,
          height: 150,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [Color(0xFFFFFFFF), Color(0x00FFFFFF)],
            ),
          ),
          alignment: Alignment.center,
          child: AdviceEmoji(article.emoji, size: 112),
        ),
      ),
    );
  }
}

class _SectionBlock extends StatelessWidget {
  const _SectionBlock({required this.section});

  final ArticleSection section;

  static final _paragraph = AppText.body.copyWith(height: 1.6);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (section.heading != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Semantics(
              header: true,
              child: Text(
                section.heading!,
                style: AppText.title.copyWith(fontSize: 19, height: 24 / 19),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
          for (final (i, p) in section.paragraphs.indexed) ...[
            if (i > 0) const SizedBox(height: AppSpacing.md),
            Text(p, style: _paragraph),
          ],
          if (section.bullets.isNotEmpty) ...[
            if (section.paragraphs.isNotEmpty)
              const SizedBox(height: AppSpacing.md),
            for (final b in section.bullets)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 7,
                      height: 7,
                      margin: const EdgeInsetsDirectional.only(
                        top: 10,
                        end: 12,
                      ),
                      decoration: const BoxDecoration(
                        color: AppColors.rose,
                        shape: BoxShape.circle,
                      ),
                    ),
                    Expanded(child: Text(b, style: _paragraph)),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _DoctorNote extends StatelessWidget {
  const _DoctorNote({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.cardPadding),
      decoration: const ShapeDecoration(
        color: AppColors.primarySoft,
        shape: RoundedSuperellipseBorder(
          borderRadius: AppRadii.cardBorder,
          side: BorderSide(color: Color(0x337A2E52)),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const LumaIconBadge(
            icon: PhosphorIconsDuotone.stethoscope,
            tint: AppColors.surface,
            size: 44,
            square: true,
          ),
          const SizedBox(width: AppSpacing.md + 2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    context.l10n.advDoctorTitle,
                    style: AppText.titleSmall.copyWith(color: AppColors.wine),
                  ),
                ),
                const SizedBox(height: AppSpacing.xs + 2),
                Text(text, style: AppText.body.copyWith(fontSize: 15)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Sources extends StatelessWidget {
  const _Sources({required this.sources});

  final List<ArticleSource> sources;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            context.l10n.advSources,
            style: AppText.titleSmall.copyWith(color: AppColors.wine),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Container(
          decoration: const ShapeDecoration(
            color: Color(0xCCFFFFFF),
            shape: RoundedSuperellipseBorder(
              borderRadius: AppRadii.tileBorder,
              side: BorderSide(color: AppColors.hairline),
            ),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.xs,
          ),
          child: Column(
            children: [
              for (final (i, s) in sources.indexed) ...[
                if (i > 0)
                  const Divider(
                    height: 1,
                    thickness: 1,
                    color: AppColors.hairline,
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 1),
                        child: Icon(
                          PhosphorIconsRegular.bookOpen,
                          size: 18,
                          color: AppColors.iris,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '${s.organisation}  ',
                                style: AppText.labelSmall.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              TextSpan(
                                text: s.title,
                                style: AppText.labelSmall.copyWith(
                                  color: AppColors.plumSoft,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
