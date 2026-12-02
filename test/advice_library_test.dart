import 'dart:io';

import 'package:cycle_app/features/advice/data/article.dart';
import 'package:cycle_app/features/advice/data/articles.dart';
import 'package:cycle_app/features/advice/data/saved_articles.dart';
import 'package:cycle_app/features/advice/presentation/advice_screen.dart';
import 'package:cycle_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<SavedArticles> pumpLibrary(
  WidgetTester tester, {
  Map<String, Object> prefs = const {},
  Locale locale = const Locale('en'),
}) async {
  tester.view.physicalSize = const Size(430, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues(prefs);
  final saved = SavedArticles();
  await tester.pumpWidget(
    MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: AdviceScreen(saved: saved)),
    ),
  );
  await tester.pumpAndSettle();
  return saved;
}

/// Types into the search field without letting a focused caret keep
/// pumpAndSettle busy (LESSONS.md 2026-12-01).
Future<void> search(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(TextField), text);
  await tester.testTextInput.receiveAction(TextInputAction.search);
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Scrolls the chip row until [label] shows, then taps it.
Future<void> tapChip(WidgetTester tester, String label) async {
  final row = find.byKey(const ValueKey('advice-chips'));
  final chip = find.descendant(of: row, matching: find.text(label));
  await tester.scrollUntilVisible(
    chip,
    120,
    scrollable: find.descendant(of: row, matching: find.byType(Scrollable)),
  );
  await tester.ensureVisible(chip);
  await tester.pumpAndSettle();
  await tester.tap(chip);
  await tester.pumpAndSettle();
}

const featuredTitle = 'The four phases of your cycle';

void main() {
  group('library', () {
    testWidgets('shows the header, categories and featured article', (
      tester,
    ) async {
      await pumpLibrary(tester);
      expect(find.text('Daily advice'), findsOneWidget);
      expect(find.text('All'), findsOneWidget);
      expect(find.text('Your cycle'), findsWidgets);
      expect(find.text('Saved'), findsOneWidget);
      expect(find.text(featuredTitle), findsOneWidget);
      expect(find.text('Featured · Your cycle'), findsOneWidget);
      expect(find.text('Getting started'), findsOneWidget);
    });

    testWidgets('a category chip lists only that category', (tester) async {
      await pumpLibrary(tester);
      await tapChip(tester, 'Mind & mood');
      expect(find.text('Mind & mood · 2 articles'), findsOneWidget);
      expect(find.text('Stress and your cycle'), findsOneWidget);
      expect(find.text(featuredTitle), findsNothing);
    });

    testWidgets('search filters, then shows a plain empty state', (
      tester,
    ) async {
      await pumpLibrary(tester);
      await search(tester, 'cramps');
      expect(find.text('Period cramps: why they happen'), findsOneWidget);
      expect(find.text(featuredTitle), findsNothing);

      await search(tester, 'zzqx');
      expect(find.text('No articles match "zzqx".'), findsOneWidget);
      await tester.tap(find.text('Clear search').last);
      await tester.pumpAndSettle();
      expect(find.text(featuredTitle), findsOneWidget);
    });

    testWidgets('Saved starts empty with a plain message', (tester) async {
      await pumpLibrary(tester);
      await tapChip(tester, 'Saved');
      expect(find.text('Nothing saved yet.'), findsOneWidget);
    });
  });

  group('reader', () {
    testWidgets('opens an article with doctor note and sources, then back', (
      tester,
    ) async {
      await pumpLibrary(tester);
      await tester.tap(find.text(featuredTitle));
      await tester.pumpAndSettle();

      expect(find.text(featuredTitle), findsOneWidget);
      expect(find.text('Menstrual phase'), findsOneWidget);
      final list = find
          .descendant(
            of: find.byKey(const ValueKey('article-body')),
            matching: find.byType(Scrollable),
          )
          .first;
      await tester.scrollUntilVisible(
        find.text('When to see a doctor'),
        300,
        scrollable: list,
      );
      expect(find.text('When to see a doctor'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.textContaining('Your menstrual cycle'),
        300,
        scrollable: list,
      );
      expect(find.text('Sources'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.textContaining('Education only'),
        300,
        scrollable: list,
      );
      expect(find.textContaining('not medical advice'), findsOneWidget);

      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Daily advice'), findsOneWidget);
    });

    testWidgets('saving an article lists it under Saved', (tester) async {
      final saved = await pumpLibrary(tester);
      await tester.tap(find.text(featuredTitle));
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsLabel('Save article'));
      await tester.pumpAndSettle();
      expect(saved.isSaved('cycle-phases'), isTrue);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getStringList(SavedArticles.prefsKey), ['cycle-phases']);

      await tester.pageBack();
      await tester.pumpAndSettle();
      await tapChip(tester, 'Saved');
      expect(find.text('Saved · 1 article'), findsOneWidget);
      expect(find.text(featuredTitle), findsOneWidget);
    });

    testWidgets('saved ids load from storage', (tester) async {
      final saved = await pumpLibrary(
        tester,
        prefs: {
          SavedArticles.prefsKey: ['bloating'],
        },
      );
      expect(saved.isSaved('bloating'), isTrue);
    });
  });

  group('content', () {
    test('ids are unique and every related id exists', () {
      final ids = articles.map((a) => a.id).toList();
      expect(ids.toSet().length, ids.length);
      for (final a in articles) {
        for (final r in a.related) {
          expect(articleById(r), isNotNull, reason: '${a.id} -> $r');
        }
        expect(a.related, isNot(contains(a.id)));
      }
      expect(articleById(featuredArticleId), isNotNull);
    });

    test('every article and category art file exists', () {
      for (final a in articles) {
        expect(
          File('assets/emoji/${a.emoji}.png').existsSync(),
          isTrue,
          reason: a.emoji,
        );
      }
      for (final c in ArticleCategory.values) {
        expect(
          File('assets/emoji/${c.emoji}.png').existsSync(),
          isTrue,
          reason: c.emoji,
        );
      }
    });

    test('health articles have a doctor note and 1 to 3 sources', () {
      final health = articles.where((a) => a.category != ArticleCategory.app);
      expect(health.length, greaterThanOrEqualTo(16));
      for (final a in health) {
        expect(a.doctorNote, isNotNull, reason: a.id);
        expect(a.sources.length, inInclusiveRange(1, 3), reason: a.id);
        expect(a.wordCount, inInclusiveRange(230, 550), reason: a.id);
      }
    });

    test('search matches title, summary and category, ignoring case', () {
      final a = articleById('period-cramps')!;
      expect(a.matches('CRAMPS'), isTrue);
      expect(a.matches('get checked'), isTrue);
      expect(a.matches('periods'), isTrue);
      expect(a.matches('ovulation'), isFalse);
      expect(a.readingMinutes, greaterThanOrEqualTo(1));
    });
  });
}
