import 'dart:io';

import 'package:cycle_app/features/advice/data/articles.dart';
import 'package:cycle_app/features/advice/data/articles_by_locale.dart';
import 'package:cycle_app/features/advice/presentation/advice_photo.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('every article and translated guide has a local editorial photo', () {
    for (final locale in ['en', 'fr', 'es', 'de', 'it', 'nb', 'ar']) {
      for (final article in articlesFor(locale)) {
        final photo = advicePhotoForArticle(article.id);
        expect(
          File('assets/illustrations/advice_$photo.webp').existsSync(),
          isTrue,
          reason: '$locale: ${article.id}',
        );
        expect(
          photo,
          advicePhotoForArticle(
            articles.firstWhere((a) => a.id == article.id).id,
          ),
        );
      }
    }
    for (final photo in ['sleep', 'pms']) {
      expect(
        File('assets/illustrations/advice_$photo.webp').existsSync(),
        isTrue,
      );
    }
  });
}
