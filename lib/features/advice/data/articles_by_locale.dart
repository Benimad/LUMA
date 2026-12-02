import 'package:cycle_app/features/advice/data/article.dart';
import 'package:cycle_app/features/advice/data/articles.dart';
import 'package:cycle_app/features/advice/data/articles_ar.dart';
import 'package:cycle_app/features/advice/data/articles_de.dart';
import 'package:cycle_app/features/advice/data/articles_es.dart';
import 'package:cycle_app/features/advice/data/articles_fr.dart';
import 'package:cycle_app/features/advice/data/articles_it.dart';
import 'package:cycle_app/features/advice/data/articles_nb.dart';

/// Translated article lists by language code. Each one holds the same ids,
/// in the same order, as the English [articles].
const Map<String, List<Article>> translatedArticles = {
  'fr': articlesFr,
  'es': articlesEs,
  'de': articlesDe,
  'it': articlesIt,
  'nb': articlesNb,
  'ar': articlesAr,
};

/// True when [list] has exactly the English ids, in the English order.
bool isCompleteTranslation(List<Article> list) {
  if (list.length != articles.length) return false;
  for (var i = 0; i < list.length; i++) {
    if (list[i].id != articles[i].id) return false;
  }
  return true;
}

final Map<String, List<Article>> _cache = {};

/// The library in [languageCode], or English when that language has no
/// complete translation.
List<Article> articlesFor(String languageCode) =>
    _cache.putIfAbsent(languageCode, () {
      final list = translatedArticles[languageCode];
      return list != null && isCompleteTranslation(list) ? list : articles;
    });

/// The article with [id] in [list], or null.
Article? articleIn(List<Article> list, String id) {
  for (final a in list) {
    if (a.id == id) return a;
  }
  return null;
}

/// Articles of [category] in [list], in library order.
List<Article> articlesInCategory(
  List<Article> list,
  ArticleCategory category,
) => list.where((a) => a.category == category).toList();

/// [article]'s related articles found in [list], in the order it lists them.
List<Article> relatedIn(List<Article> list, Article article) => article.related
    .map((id) => articleIn(list, id))
    .whereType<Article>()
    .toList();
