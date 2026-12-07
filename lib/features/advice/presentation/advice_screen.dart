import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/features/programs/presentation/programs.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/features/advice/data/article.dart';
import 'package:cycle_app/features/advice/data/articles.dart'
    show featuredArticleId;
import 'package:cycle_app/features/advice/data/articles_by_locale.dart';
import 'package:cycle_app/features/advice/data/saved_articles.dart';
import 'package:cycle_app/features/advice/presentation/advice_widgets.dart';
import 'package:cycle_app/features/advice/presentation/article_screen.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// The filter chosen with the chips: everything, one category, or saved.
sealed class _Filter {
  const _Filter();
}

class _All extends _Filter {
  const _All();
}

class _Saved extends _Filter {
  const _Saved();
}

class _Category extends _Filter {
  const _Category(this.category);
  final ArticleCategory category;

  @override
  bool operator ==(Object other) =>
      other is _Category && other.category == category;

  @override
  int get hashCode => category.hashCode;
}

/// Opens [article] in the reader with an iOS slide and swipe-back.
void openArticle(BuildContext context, Article article, SavedArticles saved) {
  Navigator.of(context).push(
    CupertinoPageRoute<void>(
      builder: (_) => ArticleScreen(article: article, saved: saved),
    ),
  );
}

/// The Advice tab: an offline library of short articles (DESIGN.md 16).
class AdviceScreen extends StatefulWidget {
  const AdviceScreen({super.key, this.saved, this.state});

  /// Bookmark store. Defaults to the app-wide one; tests pass their own.
  final SavedArticles? saved;

  /// For the 7-day programs (hidden without it).
  final AppState? state;

  @override
  State<AdviceScreen> createState() => _AdviceScreenState();
}

class _AdviceScreenState extends State<AdviceScreen> {
  final _search = TextEditingController();
  late final SavedArticles _saved = widget.saved ?? SavedArticles.shared;
  _Filter _filter = const _All();

  String get _query => _search.text.trim();

  @override
  void initState() {
    super.initState();
    _saved.load();
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _open(Article a) => openArticle(context, a, _saved);

  void _select(_Filter f) => setState(() => _filter = f);

  /// The library in the app language (English when not translated).
  List<Article> get _library =>
      articlesFor(Localizations.localeOf(context).languageCode);

  void _clearSearch() {
    _search.clear();
    FocusScope.of(context).unfocus();
    setState(() {});
  }

  /// Articles for the current filter, before search.
  List<Article> _pool() {
    final library = _library;
    return switch (_filter) {
      _All() => library,
      _Saved() => [for (final id in _saved.ids) ?articleIn(library, id)],
      _Category(:final category) => articlesInCategory(library, category),
    };
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _saved,
      builder: (context, _) {
        final browsing = _query.isEmpty && _filter is _All;
        return ListView(
          // No side padding here: chip and card rows run to the screen
          // edges (and stay tappable there); everything else uses _pad.
          padding: EdgeInsets.only(
            top: AppSpacing.lg,
            bottom: AppDims.bottomReserve(context),
          ),
          children: [
            _pad(StaggerIn(child: _header())),
            const SizedBox(height: AppSpacing.lg),
            _pad(StaggerIn(index: 1, child: _searchField())),
            const SizedBox(height: AppSpacing.md),
            StaggerIn(index: 2, child: _chips()),
            const SizedBox(height: AppSpacing.xl - 4),
            if (browsing && widget.state != null) ...[
              _pad(
                ListenableBuilder(
                  listenable: widget.state!,
                  builder: (context, _) =>
                      ProgramsSection(state: widget.state!),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
            if (browsing) ..._browse() else ..._list().map(_pad),
            const SizedBox(height: AppSpacing.lg),
            _pad(const EducationNote()),
          ],
        );
      },
    );
  }

  AppLocalizations get _l => context.l10n;

  static Widget _pad(Widget child) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
    child: child,
  );

  Widget _header() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(_l.advTitle, style: AppText.headline),
      const SizedBox(height: AppSpacing.xs),
      Text(_l.advSubtitle, style: AppText.onGlass(AppText.bodySmall)),
    ],
  );

  Widget _searchField() {
    return Container(
      height: 50,
      decoration: lumaFrost(radius: 999),
      padding: const EdgeInsetsDirectional.only(start: 16, end: 6),
      child: Row(
        children: [
          const Icon(
            PhosphorIconsRegular.magnifyingGlass,
            size: 20,
            color: AppColors.plumSoft,
          ),
          const SizedBox(width: AppSpacing.sm + 2),
          Expanded(
            child: TextField(
              controller: _search,
              onChanged: (_) => setState(() {}),
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => FocusScope.of(context).unfocus(),
              style: AppText.body,
              cursorColor: AppColors.primary,
              decoration: InputDecoration(
                hintText: _l.advSearchHint,
                hintStyle: AppText.body.copyWith(color: AppColors.plumSoft),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          if (_search.text.isNotEmpty)
            LumaPressable(
              onPressed: _clearSearch,
              semanticLabel: _l.advClearSearch,
              child: const SizedBox.square(
                dimension: 40,
                child: Icon(
                  PhosphorIconsFill.xCircle,
                  size: 20,
                  color: AppColors.plumSoft,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _chips() {
    final chips = <Widget>[
      AdviceChip(
        label: _l.advAll,
        selected: _filter is _All,
        onTap: () => _select(const _All()),
      ),
      AdviceChip(
        label: _l.advSaved,
        icon: _filter is _Saved
            ? PhosphorIconsFill.bookmarkSimple
            : PhosphorIconsRegular.bookmarkSimple,
        selected: _filter is _Saved,
        onTap: () => _select(const _Saved()),
      ),
      for (final c in ArticleCategory.values)
        AdviceChip(
          label: categoryLabel(_l, c),
          icon: categoryIcon(c),
          selected: _filter == _Category(c),
          onTap: () => _select(_Category(c)),
        ),
    ];
    return SizedBox(
      height: AppDims.chipHeight,
      child: ListView.separated(
        key: const ValueKey('advice-chips'),
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
        itemCount: chips.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (_, i) => chips[i],
      ),
    );
  }

  /// Default view: featured, getting started, then one row per category.
  List<Widget> _browse() {
    final featured = articleIn(_library, featuredArticleId)!;
    return [
      _pad(
        StaggerIn(
          index: 3,
          child: FeaturedArticleCard(
            article: featured,
            onOpen: () => _open(featured),
          ),
        ),
      ),
      const SizedBox(height: AppSpacing.xl + 4),
      StaggerIn(
        index: 4,
        child: _section(ArticleCategory.app, title: _l.advGettingStarted),
      ),
      for (final c in ArticleCategory.values)
        if (c != ArticleCategory.app) _section(c),
    ];
  }

  Widget _section(ArticleCategory c, {String? title}) {
    final items = articlesInCategory(
      _library,
      c,
    ).where((a) => a.id != featuredArticleId).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _pad(
          AdviceSectionHeader(
            title: title ?? categoryLabel(_l, c),
            onSeeAll: () => _select(_Category(c)),
          ),
        ),
        ArticleCarousel(articles: items, onOpen: _open),
        const SizedBox(height: AppSpacing.sm),
      ],
    );
  }

  /// Filtered view: a category, saved articles, or search results.
  List<Widget> _list() {
    final pool = _pool();
    final results = pool
        .where(
          (a) =>
              a.matches(_query, categoryLabel: categoryLabel(_l, a.category)),
        )
        .toList();

    if (results.isEmpty) {
      if (_query.isNotEmpty) {
        return [
          AdviceEmptyState(
            icon: PhosphorIconsRegular.magnifyingGlass,
            title: _l.advNoMatchTitle(_query),
            hint: _l.advNoMatchHint,
            actionLabel: _l.advClearSearch,
            onAction: _clearSearch,
          ),
        ];
      }
      if (_filter is _Saved) {
        return [
          AdviceEmptyState(
            icon: PhosphorIconsRegular.bookmarkSimple,
            title: _l.advSavedEmptyTitle,
            hint: _l.advSavedEmptyHint,
          ),
        ];
      }
    }

    final heading = switch (_filter) {
      _All() => null,
      _Saved() => _l.advSaved,
      _Category(:final category) => categoryLabel(_l, category),
    };
    final count = _l.advArticleCount(results.length);
    return [
      Text(
        heading == null ? count : '$heading · $count',
        style: AppText.onGlass(AppText.bodySmall),
      ),
      const SizedBox(height: AppSpacing.md),
      for (final (i, a) in results.indexed)
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: StaggerIn(
            key: ValueKey('${_filter.hashCode}-$_query-${a.id}'),
            index: i < 6 ? i : 6,
            child: ArticleRow(article: a, onOpen: () => _open(a)),
          ),
        ),
    ];
  }
}
