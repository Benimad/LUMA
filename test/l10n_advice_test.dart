import 'package:cycle_app/features/advice/data/article.dart';
import 'package:cycle_app/features/advice/data/articles.dart';
import 'package:cycle_app/features/advice/data/articles_by_locale.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'advice_library_test.dart' show pumpLibrary, search, tapChip;

void main() {
  group('articlesFor', () {
    test('unknown or English code gives the English library', () {
      expect(articlesFor('xx'), same(articles));
      expect(articlesFor('en'), same(articles));
    });

    test('an empty or incomplete list is not a translation', () {
      expect(isCompleteTranslation(const []), isFalse);
      expect(isCompleteTranslation(articles.take(5).toList()), isFalse);
      expect(isCompleteTranslation(articles.reversed.toList()), isFalse);
      expect(isCompleteTranslation(articles), isTrue);
    });

    test('French is complete and used', () {
      final fr = articlesFor('fr');
      expect(fr, isNot(same(articles)));
      expect(fr.first.title, 'Les quatre phases de votre cycle');
    });

    // Validates every translation file, including ones still in progress:
    // an empty file is allowed (English fallback), anything else must match.
    for (final MapEntry(key: code, value: list) in translatedArticles.entries) {
      test('$code: same ids, order, category, art, links and sources', () {
        if (list.isEmpty) return;
        expect(
          list.map((a) => a.id).toList(),
          articles.map((a) => a.id).toList(),
        );
        for (var i = 0; i < list.length; i++) {
          final t = list[i];
          final en = articles[i];
          expect(t.category, en.category, reason: t.id);
          expect(t.emoji, en.emoji, reason: t.id);
          expect(t.related, en.related, reason: t.id);
          expect(t.sections.length, en.sections.length, reason: t.id);
          expect(t.doctorNote == null, en.doctorNote == null, reason: t.id);
          expect(
            [for (final s in t.sources) '${s.organisation}|${s.title}'],
            [for (final s in en.sources) '${s.organisation}|${s.title}'],
            reason: t.id,
          );
          for (var j = 0; j < t.sections.length; j++) {
            final ts = t.sections[j];
            final es = en.sections[j];
            expect(ts.heading == null, es.heading == null, reason: t.id);
            expect(ts.paragraphs.length, es.paragraphs.length, reason: t.id);
            expect(ts.bullets.length, es.bullets.length, reason: t.id);
          }
        }
      });
    }
  });

  group('library in French', () {
    testWidgets('shows French UI, categories and article titles', (
      tester,
    ) async {
      await pumpLibrary(tester, locale: const Locale('fr'));
      expect(find.text('Conseils du jour'), findsOneWidget);
      expect(find.text('Tous'), findsOneWidget);
      expect(find.text('Les quatre phases de votre cycle'), findsOneWidget);
      expect(find.text('À la une · Votre cycle'), findsOneWidget);
      expect(find.text('Pour bien commencer'), findsOneWidget);
    });

    testWidgets('search works on the French text', (tester) async {
      await pumpLibrary(tester, locale: const Locale('fr'));
      await search(tester, 'crampes');
      expect(
        find.text('Douleurs de règles : pourquoi elles arrivent'),
        findsOneWidget,
      );
      await search(tester, 'zzqx');
      expect(
        find.text('Aucun article ne correspond à « zzqx ».'),
        findsOneWidget,
      );
    });

    testWidgets('a category chip uses the French name and count', (
      tester,
    ) async {
      await pumpLibrary(tester, locale: const Locale('fr'));
      await tapChip(tester, 'Esprit et humeur');
      expect(find.text('Esprit et humeur · 2 articles'), findsOneWidget);
      expect(find.text('Le stress et votre cycle'), findsOneWidget);
    });

    testWidgets('saved ids are shared across languages', (tester) async {
      await pumpLibrary(
        tester,
        locale: const Locale('fr'),
        prefs: {
          'advice_saved_articles': ['bloating'],
        },
      );
      await tapChip(tester, 'Enregistrés');
      expect(find.text('Ballonnements autour des règles'), findsOneWidget);
    });

    testWidgets('a language without a translation falls back to English', (
      tester,
    ) async {
      // Arabic UI; articles in Arabic once articles_ar.dart is complete.
      await pumpLibrary(tester, locale: const Locale('ar'));
      expect(find.text('نصائح يومية'), findsOneWidget);
      final first = articlesFor('ar').first;
      expect(find.text(first.title), findsOneWidget);
    });
  });

  test('article search accepts the shown category name', () {
    final Article a = articlesFor('fr').firstWhere((a) => a.id == 'bloating');
    expect(a.matches('corps', categoryLabel: 'Symptômes et corps'), isTrue);
  });
}
