import 'package:cycle_app/domain/services/pregnancy.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// The fruit (with its article) for a size key, in the app language.
String fruitName(AppLocalizations l, String key) => switch (key) {
  'poppySeed' => l.pgFruitPoppySeed,
  'sesameSeed' => l.pgFruitSesameSeed,
  'lentil' => l.pgFruitLentil,
  'blueberry' => l.pgFruitBlueberry,
  'olive' => l.pgFruitOlive,
  'cherry' => l.pgFruitCherry,
  'strawberry' => l.pgFruitStrawberry,
  'chestnut' => l.pgFruitChestnut,
  'kiwi' => l.pgFruitKiwi,
  'lemon' => l.pgFruitLemon,
  'peach' => l.pgFruitPeach,
  'apple' => l.pgFruitApple,
  'avocado' => l.pgFruitAvocado,
  'pear' => l.pgFruitPear,
  'bellPepper' => l.pgFruitBellPepper,
  'mango' => l.pgFruitMango,
  'banana' => l.pgFruitBanana,
  'carrot' => l.pgFruitCarrot,
  'sweetPotato' => l.pgFruitSweetPotato,
  'grapefruit' => l.pgFruitGrapefruit,
  'corn' => l.pgFruitCorn,
  'broccoli' => l.pgFruitBroccoli,
  'lettuce' => l.pgFruitLettuce,
  'cucumber' => l.pgFruitCucumber,
  'eggplant' => l.pgFruitEggplant,
  'squash' => l.pgFruitSquash,
  'coconut' => l.pgFruitCoconut,
  'pineapple' => l.pgFruitPineapple,
  'cantaloupe' => l.pgFruitCantaloupe,
  'cabbage' => l.pgFruitCabbage,
  'pumpkin' => l.pgFruitPumpkin,
  'honeydew' => l.pgFruitHoneydew,
  'romaine' => l.pgFruitRomaine,
  _ => l.pgFruitWatermelon,
};

/// "Your baby / your body / tip" for a week.
({String baby, String body, String tip}) weekCopy(
  AppLocalizations l,
  int week,
) => switch (pregnancyStage(week)) {
  0 => (baby: l.pgS0Baby, body: l.pgS0Body, tip: l.pgS0Tip),
  1 => (baby: l.pgS1Baby, body: l.pgS1Body, tip: l.pgS1Tip),
  2 => (baby: l.pgS2Baby, body: l.pgS2Body, tip: l.pgS2Tip),
  3 => (baby: l.pgS3Baby, body: l.pgS3Body, tip: l.pgS3Tip),
  4 => (baby: l.pgS4Baby, body: l.pgS4Body, tip: l.pgS4Tip),
  5 => (baby: l.pgS5Baby, body: l.pgS5Body, tip: l.pgS5Tip),
  6 => (baby: l.pgS6Baby, body: l.pgS6Body, tip: l.pgS6Tip),
  7 => (baby: l.pgS7Baby, body: l.pgS7Body, tip: l.pgS7Tip),
  8 => (baby: l.pgS8Baby, body: l.pgS8Body, tip: l.pgS8Tip),
  9 => (baby: l.pgS9Baby, body: l.pgS9Body, tip: l.pgS9Tip),
  _ => (baby: l.pgS10Baby, body: l.pgS10Body, tip: l.pgS10Tip),
};

String trimesterName(AppLocalizations l, int t) => switch (t) {
  1 => l.pgTri1,
  2 => l.pgTri2,
  _ => l.pgTri3,
};

/// "about 5.4 cm · 14 g" (or kg from 1000 g), in the app language.
String sizeLine(AppLocalizations l, BabySize s, String Function(num) n) {
  final parts = <String>[
    if (s.cm != null) '${n(s.cm!)} ${l.pgUnitCm}',
    if (s.grams != null)
      s.grams! >= 1000
          ? '${n(s.grams! / 1000)} ${l.pgUnitKg}'
          : '${s.grams} ${l.pgUnitG}',
  ];
  return '${l.pgAbout} ${parts.join(' · ')}';
}
