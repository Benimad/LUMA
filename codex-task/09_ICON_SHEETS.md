# Petaly 3D icon set (replaces every emoji)

Goal: one consistent family of soft glossy 3D icons in the style of the
user's mockup (pink / rose / deep wine #7A2E52), used everywhere the app
shows an emoji today. The app loads them from `assets/emoji/<key>.png`, so
replacing those files changes the whole app at once.

## What Codex must produce

Two images, **1024x1024 or larger, PNG with a transparent background, no
watermark, no text**, saved as:

- `design/icon_sheets/sheet1.png`
- `design/icon_sheets/sheet2.png`

Each is a 4x4 grid of 16 separate icons, every icon centred in its own cell
with clear empty space around it (nothing touching).

### Shared style (put this in both prompts)

Soft glossy 3D icons for a premium feminine cycle-tracking app, rounded
friendly shapes, pastel pink and rose with deep wine accents (#7A2E52),
blush highlights, smooth subtle gradients, gentle specular shine, soft
light from the top left, no cast shadow, cute but elegant, like polished
clay or soft plastic. Same scale and same lighting for all 16 icons.

### Sheet 1, row by row (left to right)

1. glossy pink blood drop · pink lightning bolt · rose head silhouette in
   profile with a tiny zigzag at the temple · round pink balloon
2. low battery with one pink bar · three small glossy pink bubbles · pink
   adhesive bandage · soft pink spiral swirl
3. chocolate bar in a pink wrapper · pink desk calendar with a grid of dots ·
   pink and wine hourglass · pink crescent moon
4. glossy pink heart · three pink four-point sparkles · pink padlock with a
   heart-shaped keyhole · pink notification bell

### Sheet 2, row by row (left to right)

1. smiling peach-pink sun · pink sun half behind a white cloud · lilac rain
   cloud with two pink drops · pink thought bubble with three dots
2. glossy pink heart with tiny sparkles · seedling sprout in soil · sprig of
   three soft green leaves · five-petal pink blossom
3. pink lotus · pink tulip · deep rose · small bouquet tied with a wine ribbon
4. pink baby pacifier · open pink book · pink shield with a heart · small
   pink trash bin

## After the sheets exist (Claude does this)

```
python3 tool/slice_icon_sheet.py design/icon_sheets/sheet1.png assets/emoji \
  drop,cramps,headache,bloating,fatigue,acne,backpain,nausea,cravings,calendar,hourglass,moon,heart,sparkles,locked,bell
python3 tool/slice_icon_sheet.py design/icon_sheets/sheet2.png assets/emoji \
  smiling,mixed,worried,thinking,feelgood,seedling,herb,blossom,lotus,tulip,rose,bouquet,baby,book,shield,wastebasket
```

Aliases: regular = calendar, irregular = nausea (swirl), hibiscus = blossom,
party = sparkles, eyes = shield.
