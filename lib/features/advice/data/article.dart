import 'package:flutter/widgets.dart';

/// Article categories, in the order the library shows them.
enum ArticleCategory {
  cycle('Your cycle', 'blossom', Color(0xFFFBE3EA)),
  periods('Periods', 'drop', Color(0xFFF9DCDF)),
  symptoms('Symptoms & body', 'herb', Color(0xFFE8F0E4)),
  fertility('Fertility & trying', 'seedling', Color(0xFFEEE6F4)),
  pregnancy('Pregnancy basics', 'baby', Color(0xFFFCEBDD)),
  mind('Mind & mood', 'lotus', Color(0xFFF1E6F3)),
  nutrition('Nutrition & movement', 'tulip', Color(0xFFFDEBE3)),
  app('Using Petaly', 'book', Color(0xFFF7F0F2));

  const ArticleCategory(this.label, this.emoji, this.tint);

  final String label;

  /// File name in `assets/emoji/` (shown with `LumaEmoji`).
  final String emoji;

  /// Pastel behind the art on cards and in the reader.
  final Color tint;
}

/// One block of an article: an optional heading, paragraphs, then bullets.
class ArticleSection {
  const ArticleSection({
    this.heading,
    this.paragraphs = const [],
    this.bullets = const [],
  });

  final String? heading;
  final List<String> paragraphs;
  final List<String> bullets;
}

/// A reputable source, named by organisation and page title (no URLs, so
/// nothing can turn into a dead link).
class ArticleSource {
  const ArticleSource(this.organisation, this.title);

  final String organisation;
  final String title;
}

/// An offline article in the Advice library. Education only.
class Article {
  const Article({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required this.emoji,
    required this.sections,
    this.doctorNote,
    this.sources = const [],
    this.related = const [],
  });

  final String id;
  final String title;
  final ArticleCategory category;
  final String summary;

  /// File name in `assets/emoji/`.
  final String emoji;

  final List<ArticleSection> sections;

  /// "When to see a doctor" text. Null for app guides.
  final String? doctorNote;
  final List<ArticleSource> sources;

  /// Ids of articles shown under "Keep reading".
  final List<String> related;

  /// All words a reader goes through, used for the reading time.
  int get wordCount {
    var n = _words(title) + _words(summary) + _words(doctorNote ?? '');
    for (final s in sections) {
      n += _words(s.heading ?? '');
      for (final p in [...s.paragraphs, ...s.bullets]) {
        n += _words(p);
      }
    }
    return n;
  }

  /// Reading time at about 200 words a minute, at least 1 minute.
  int get readingMinutes {
    final m = (wordCount / 200).ceil();
    return m < 1 ? 1 : m;
  }

  /// Does this article match a search? Looks at the title, summary and
  /// category name ([categoryLabel], the shown name, or the English one),
  /// ignoring case.
  bool matches(String query, {String? categoryLabel}) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    final label = categoryLabel ?? category.label;
    return '$title $summary $label'.toLowerCase().contains(q);
  }

  static int _words(String s) =>
      s.trim().isEmpty ? 0 : s.trim().split(RegExp(r'\s+')).length;
}
