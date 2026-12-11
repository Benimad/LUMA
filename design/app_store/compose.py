"""Compose Petaly's App Store screenshots and a seven-up search-size proof.

Run with Python 3 and Pillow: python3 design/app_store/compose.py en (or fr).
The source rectangles refer to the 1320 × 2868 simulator exports, before scaling.
"""
import argparse
from pathlib import Path

from PIL import Image, ImageChops, ImageDraw, ImageFilter, ImageFont, PngImagePlugin

ROOT = Path(__file__).resolve().parent
FONTS = ROOT.parents[1] / "assets" / "fonts"
SIZE = W, H = 1320, 2868
WINE, PLUM = "#5A1F3D", "#8A4A68"
LANCZOS = Image.Resampling.LANCZOS
NAMES = ("01_today", "02_ai_answer", "03_calendar", "04_insights",
         "05_feelings", "06_day_log", "07_advice")
# Intentional editorial line breaks. The third field identifies the highlighted span.
COPY = {
    "en": [
        ("Know what your\nbody is doing today", "Cycle day, phase and next period at a glance", "today"),
        ('“Why do I feel\nlike this?”', "Ask Petaly. Answers from your own logs", "Why"),
        ("Plan around your\nnext period", "Period and fertile days, estimated for you", "next period"),
        ("Your cycle, finally\nmaking sense", "Patterns from your own logs", "making sense"),
        ("Your moods have\na rhythm", "See which phase brings which feeling", "rhythm"),
        ("Log your day\nin seconds", "Flow, moods, symptoms and more", "seconds"),
        ("Feel better in\nevery phase", "Short reads and 7-day programs", "every phase"),
    ],
    "fr": [
        ("Comprenez votre\ncorps aujourd'hui", "Jour du cycle, phase et prochaines règles\nd'un coup d'œil", "aujourd'hui"),
        ("« Pourquoi je me\nsens comme ça ? »", "Demandez à Petaly. Réponses tirées de vos notes", "Pourquoi"),
        ("Anticipez vos\nprochaines règles", "Règles et jours fertiles estimés pour vous", "prochaines règles"),
        ("Votre cycle,\nenfin clair", "Les tendances de vos propres notes", "clair"),
        ("Vos humeurs ont\nun rythme", "Voyez quelle phase amène quelle émotion", "rythme"),
        ("Notez votre journée\nen quelques secondes", "Flux, humeurs, symptômes et plus", "secondes"),
        ("Sentez-vous mieux\nà chaque phase", "Lectures courtes et programmes de 7 jours", "chaque phase"),
    ],
}

# Card interiors, including their original headings and supporting labels.
CROPS = {
    "en": {1: (120, 1616, 1200, 1845), 4: (76, 1672, 1244, 2562),
           5: (78, 394, 1242, 1362)},
    "fr": {1: (116, 1788, 1204, 2110), 4: (78, 548, 1242, 1173),
           5: (78, 350, 1242, 1458)},
}


def bezier(p0, p1, p2, p3):
    points = []
    for step in range(65):
        t = step / 64
        weights = ((1-t)**3, 3*(1-t)**2*t, 3*(1-t)*t*t, t**3)
        points.append(tuple(sum(w*p[axis] for w, p in zip(weights, (p0, p1, p2, p3)))
                            for axis in range(2)))
    return points


def background():
    top, bottom = (253, 236, 242), (246, 206, 221)
    gradient = Image.new("RGB", (1, H))
    gradient.putdata([tuple(round(a + (b-a)*y/(H-1)) for a, b in zip(top, bottom))
                      for y in range(H)])
    canvas = gradient.resize(SIZE)
    draw = ImageDraw.Draw(canvas, "RGBA")
    # Each petal has one pointed base, a folded shoulder and a rounded tip.
    for base, outer1, outer2, tip, inner1, inner2, tint in [
        ((-100, 1120), (-245, 825), (-190, 450), (18, 394),
         (239, 353), (151, 829), (245, 175, 197, 60)),
        ((1378, 855), (1144, 582), (1069, 276), (1219, 217),
         (1448, 149), (1537, 557), (245, 175, 197, 53)),
        ((-110, 2970), (-77, 2568), (70, 2264), (261, 2254),
         (464, 2252), (336, 2696), (248, 227, 234, 175)),
    ]:
        draw.polygon(bezier(base, outer1, outer2, tip) + bezier(tip, inner1, inner2, base), fill=tint)
    return canvas


def text_block(canvas, copy):
    heading, subline, highlight = copy
    draw = ImageDraw.Draw(canvas, "RGBA")
    for text, fontfile, size, baseline, leading in [
        (heading, "NewsreaderDisplay-Medium.ttf", 120, 203, 126),
        (subline, "PlusJakartaSans-SemiBold.ttf", 50, 421, 61),
    ]:
        lines = text.splitlines()
        font = ImageFont.truetype(str(FONTS / fontfile), size)
        while max(font.getlength(line) for line in lines) > W - 164:
            size -= 1
            font = ImageFont.truetype(str(FONTS / fontfile), size)
        for index, line in enumerate(lines):
            x = (W - font.getlength(line)) / 2
            y = baseline + index * leading
            if text == heading and highlight in line:
                start = line.index(highlight)
                left = x + font.getlength(line[:start])
                right = left + font.getlength(highlight)
                draw.rounded_rectangle((left-14, y-76, right+14, y+7),
                                       radius=42, fill=(245, 175, 197, 153))
            draw.text((x, y), line, anchor="ls", font=font,
                      fill=WINE if text == heading else PLUM)


def rounded_mask(size, radius):
    # Antialias the vector silhouette without filtering the capture underneath.
    width, height = size
    mask = Image.new("L", (width*2, height*2))
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, width*2-1, height*2-1), 2*radius, fill=255)
    return mask.resize(size, LANCZOS)


def cast_shadow(canvas, bounds, radius, blur, offset, opacity):
    x, y, right, bottom = bounds
    layer = Image.new("L", SIZE)
    ImageDraw.Draw(layer).rounded_rectangle((x, y+offset, right, bottom+offset), radius, fill=opacity)
    canvas.paste((67, 33, 48), mask=layer.filter(ImageFilter.GaussianBlur(blur)))


def island_bounds(raw, lang):
    # Some simulator captures include the hardware overlay. Measure its black
    # silhouette on the unscaled export so the frame covers precisely that island.
    region = (420, 16, 900, 180)
    center = raw.crop(region)
    r, g, b = center.split()
    dark = ImageChops.lighter(ImageChops.lighter(r, g), b).point(lambda v: 255 if v < 45 else 0)
    box = dark.getbbox()
    if box and box[2]-box[0] >= 300:
        return tuple(v + region[i % 2] for i, v in enumerate(box))
    # The EN reference display is 440 pt wide. The FR 17 Pro is 402 pt wide.
    scale = W / (440 if lang == "en" else 402)
    width, top, height = 125*scale, 14*scale, 37*scale
    return ((W-width)/2, top, (W+width)/2, top+height)


def phone(canvas, raw, number, lang):
    screen_w = {1: 1018, 2: 920}.get(number, 992)
    scale = screen_w / W
    screen_h = round(H * scale)
    bezel = 18
    sx, sy = (W-screen_w)//2, H-78-bezel-screen_h
    x, y = sx-bezel, sy-bezel
    right, bottom = W-x-1, H-79
    radius = round(screen_w * 0.142)
    cast_shadow(canvas, (x+2, y+5, right-2, bottom), radius+bezel, 37, 24, 104)
    draw = ImageDraw.Draw(canvas)
    for side, top, length in [("left", .172, .031), ("left", .242, .059),
                              ("left", .317, .059), ("right", .272, .097)]:
        bx = x-6 if side == "left" else right-2
        by = round(y+screen_h*top)
        draw.rounded_rectangle((bx, by, bx+8, by+round(screen_h*length)),
                               4, fill="#353438", outline="#717074")
    draw.rounded_rectangle((x,y,right,bottom), radius+bezel, fill="#2A2A2E",
                           outline="#6B6B70", width=2)
    draw.rounded_rectangle((x+7,y+7,right-7,bottom-7), radius+bezel-7, fill="#09090A")
    display = raw.resize((screen_w, screen_h), LANCZOS)
    island = tuple(round(v*scale) for v in island_bounds(raw, lang))
    ImageDraw.Draw(display).rounded_rectangle(island, radius=(island[3]-island[1])//2, fill="black")
    canvas.paste(display, (sx,sy), rounded_mask(display.size, radius))
    return sx, sy, scale


def question(raw):
    # The chat bubble is the only large area of solid plum below the nav bar.
    # Isolate its outline, retaining the captured text and antialiased corners.
    area = (22, 333, W-20, 1080)
    sample = raw.crop(area)
    target = (122, 46, 82)
    difference = ImageChops.difference(sample, Image.new("RGB", sample.size, target))
    r, g, b = difference.split()
    similar = ImageChops.lighter(ImageChops.lighter(r, g), b).point(lambda v: 255 if v < 5 else 0)
    # Flood from the row with the most plum pixels. Only the connected bubble
    # background survives, so text in the toolbar or answer cannot enter its crop.
    seed_y = max(range(sample.height),
                 key=lambda y: similar.crop((0, y, sample.width, y+1)).histogram()[255])
    seed_row = similar.crop((0, seed_y, sample.width, seed_y+1)).getbbox()
    if not seed_row:
        raise ValueError("Could not locate the captured question bubble")
    ImageDraw.floodfill(similar, (seed_row[0], seed_y), 128)
    component = similar.point(lambda v: 255 if v == 128 else 0)
    mask = Image.new("L", sample.size)
    draw = ImageDraw.Draw(mask)
    for y in range(sample.height):
        row = component.crop((0, y, sample.width, y+1)).getbbox()
        if row and row[2]-row[0] > 300:
            draw.line((row[0], y, row[2]-1, y), fill=255)
    bounds = mask.getbbox()
    if not bounds:
        raise ValueError("Could not locate the captured question bubble")
    return sample.crop(bounds), mask.crop(bounds)


def floating_card(canvas, raw, lang, number, device):
    sx, sy, scale = device
    if number == 2:
        crop, mask = question(raw)
        factor = scale*1.3
        size = tuple(round(d*factor) for d in crop.size)
        card = crop.resize(size, LANCZOS)
        x, y = (W-size[0])//2+26, (447+sy-size[1])//2
        cast_shadow(canvas, (x+5,y+4,x+size[0]-5,y+size[1]), 40, 16, 10, 74)
        canvas.paste(card, (x,y), mask.resize(size, LANCZOS))
        return
    crop_box = CROPS[lang][number]
    crop = raw.crop(crop_box)
    factor = scale*(1.25 if number == 1 else 1.19)
    body_size = tuple(round(v*factor) for v in crop.size)
    padding = 12 if number == 1 else 10
    card = Image.new("RGB", tuple(v+padding*2 for v in body_size), "white")
    body = crop.resize(body_size, LANCZOS)
    if number == 1:
        # Feather the edge of the captured blush block into its white mount.
        edge = Image.new("L", body_size)
        ImageDraw.Draw(edge).rounded_rectangle((9, 9, body.width-10, body.height-10), 22, fill=255)
        card.paste(body, (padding, padding), edge.filter(ImageFilter.GaussianBlur(8)))
    else:
        card.paste(body, (padding, padding))
    # Keep the magnified detail directly over its original location, with a
    # slight overhang on alternate sides. Preserve both navigation and headings.
    offset = {1: 46, 4: -31, 5: 31}[number]
    x = (W-card.width)//2+offset
    y = round(sy + (crop_box[1]+crop_box[3])*scale/2 - card.height/2)
    if number == 4:
        y = min(y, round(sy + scale*H*.895) - card.height)
    bounds = (x, y, x+card.width-1, y+card.height-1)
    cast_shadow(canvas, bounds, 38, 22, 14, 81)
    canvas.paste(card, (x,y), rounded_mask(card.size, 38))


def save_rgb(image, path):
    metadata = PngImagePlugin.PngInfo()
    metadata.add(b"sRGB", b"\x00")  # IEC 61966-2-1, perceptual rendering intent
    image.save(path, pnginfo=metadata)


def compose(lang):
    folder = ROOT / "screenshots" / lang
    out = folder / "framed"
    out.mkdir(parents=True, exist_ok=True)
    base = background()
    thumb = (300, round(300*H/W))
    sheet = Image.new("RGB", (thumb[0]*len(NAMES), thumb[1]))
    for number, (name, copy) in enumerate(zip(NAMES, COPY[lang]), 1):
        with Image.open(folder / "raw" / f"{name}.png") as source:
            if source.size != SIZE:
                raise ValueError(f"{name} must be {W} × {H}, got {source.size}")
            raw = source.convert("RGB")
        canvas = base.copy()
        text_block(canvas, copy)
        device = phone(canvas, raw, number, lang)
        if number in (1, 2, 4, 5):
            floating_card(canvas, raw, lang, number, device)
        save_rgb(canvas, out / f"{number:02}.png")
        sheet.paste(canvas.resize(thumb, LANCZOS), ((number-1)*thumb[0], 0))
    save_rgb(sheet, folder / "_sheet.png")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("language", choices=COPY)
    compose(parser.parse_args().language)
