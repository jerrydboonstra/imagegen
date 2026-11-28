#!/usr/bin/env python3
"""The exact steps of /imagegen:kit, done with Pillow instead of the image model.

  kit.py card BG OUT --title T [--subtitle S] [--color '#RRGGBB'] [--font PATH]
  kit.py fit IN OUT WxH
  kit.py favicons LOGO DIR
  kit.py favicon-check LOGO [--min 0.15]

card sets the title, and the subtitle under it, centred on BG, and writes OUT at BG's size. A one-character title is set
large, for a logo made of an initial. The text takes at most 70% of BG's width, shrinking to fit. Without --color the text is near-black on a light background, off-white on a dark one.
fit crops the centre of IN to the shape of WxH, resizes it to exactly that size and writes OUT. It never stretches. A side is at
most 8192. card, fit and favicons replace a file that is already there, and make the output folder when it is missing.
favicons writes DIR/favicon-48.png and DIR/favicon-32.png, scaled down from LOGO. An icon whose RMS contrast (the standard
deviation of its gray levels from 0 to 1, a transparent icon first put on white) is under 0.15 has its mark pushed lighter or
darker, away from its ground (the tone of the icon's border), toward 0.17: colours are kept, pixels near the ground's tone are
left alone, and no pixel's distance from that tone is multiplied by more than four. Each size is judged by itself, and LOGO is
not changed.
favicon-check measures the two icons favicons would write from LOGO. It prints "pass 48 px <value>, 32 px <value>" and exits 0,
or the same with "fail" and exits 1 when either value is below --min. It measures contrast only, so a pass doesn't prove the
mark is recognisable: look at favicon-48.png too.
Any other error exits 2. Needs Pillow: run this with the Python that imagegen's doctor.sh --python prints.
"""
import argparse
import os
import sys

try:
    from PIL import Image, ImageChops, ImageColor, ImageDraw, ImageFont, ImageOps, ImageStat
except ImportError:
    sys.stderr.write("kit.py needs Pillow: run imagegen's doctor.sh --fix, then run this with the Python doctor.sh --python prints\n")
    sys.exit(2)

# no font ships with the plugin: the first of these that exists, unless --font names one
FONTS = [
    "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf",
    "/System/Library/Fonts/Supplemental/Arial Bold.ttf",
]
# the longest side fit makes: a mistyped size would otherwise take all the memory there is
MAX_SIDE = 8192
# the widest card's text may be, as a share of the card's width: inside the middle three quarters the type-card backgrounds keep clear
TEXT_WIDTH = 0.7
# the favicon sizes, the contrast under which one is lifted, what it is lifted to (clear of the line), and the most the mark's
# distance from the ground's tone is multiplied by, so a logo with next to nothing in it stays failing instead of turning into noise
SIDES = (48, 32)
MIN_CONTRAST = 0.15
LIFT_TO = 0.17
MAX_LIFT = 4.0
# how many gray levels from the ground's tone are still ground, left as they are, and over how many more the lift comes in to full
# strength (a ramp, so a soft edge gets no hard step). 20 covers the faint stripes of the gallery's textured grounds.
# debt: one fixed width, told apart by gray level alone: a mark within 20 levels of its ground is not lifted, and a texture that
# strays further than 20 is widened; telling them apart by shape is the upgrade
GROUND = 20
RAMP = 8


def die(message):
    sys.stderr.write(f"kit.py: {message}\n")
    sys.exit(2)


def load(path):
    try:
        with Image.open(path) as im:
            return im.convert("RGBA")
    except (OSError, ValueError, Image.DecompressionBombError) as err:
        die(f"cannot read the image {path}: {err}")


def save(im, path):
    ext = path.lower().rsplit(".", 1)[-1]
    if ext in ("jpg", "jpeg"):
        im = im.convert("RGB")
    try:
        os.makedirs(os.path.dirname(path) or ".", exist_ok=True)
        im.save(path, **({"lossless": True} if ext == "webp" else {}))
    except (OSError, ValueError, KeyError) as err:
        die(f"cannot write {path}: {err}")


def find_font(named):
    if named:
        if not os.path.isfile(named):
            die(f"--font {named}: no such file")
        return named
    for path in FONTS:
        if os.path.isfile(path):
            return path
    die(f"no font found (looked for {', '.join(FONTS)}): name one with --font PATH")


def font_at(path, size):
    try:
        return ImageFont.truetype(path, size)
    except OSError as err:
        die(f"cannot load the font {path} ({err}): name another with --font PATH")


def card(a):
    if not a.title.strip():
        die("--title is empty")
    path = find_font(a.font)
    im = load(a.bg)
    w, h = im.size
    draw = ImageDraw.Draw(im)
    if a.color:
        try:
            color = ImageColor.getrgb(a.color)
        except ValueError:
            die(f"--color {a.color}: not a colour")
    else:
        middle = im.crop((w // 4, h // 4, w - w // 4, h - h // 4)).convert("L")
        color = (17, 17, 17) if ImageStat.Stat(middle).mean[0] > 128 else (250, 250, 247)
    lines = [(a.title, h * (0.65 if len(a.title) == 1 else 0.2))]
    if a.subtitle:
        lines.append((a.subtitle, h * 0.075))
    # debt: one line each, shrunk until it fits, so a very long subtitle gets small; wrapping is the upgrade
    set_lines = []
    for text, start in lines:
        size = max(1, int(start))
        while True:
            font = font_at(path, size)
            box = draw.textbbox((0, 0), text, font=font)
            if size == 1 or (box[2] - box[0] <= w * TEXT_WIDTH and box[3] - box[1] <= h * 0.7):
                break
            size = max(1, min(size - 1, int(size * 0.95)))
        set_lines.append((text, font, box))
    gap = int(h * 0.06)
    y = (h - sum(b[3] - b[1] for _, _, b in set_lines) - gap * (len(set_lines) - 1)) // 2
    for text, font, box in set_lines:
        # textbbox's offsets are taken off, so the ink itself is centred
        draw.text(((w - (box[2] - box[0])) // 2 - box[0], y - box[1]), text, font=font, fill=color)
        y += box[3] - box[1] + gap
    save(im, a.out)
    print(f"set the card {a.out} ({w}x{h}) with {os.path.basename(path)}")


def fit(a):
    try:
        w, h = (int(v) for v in a.size.lower().split("x"))
        if not (1 <= w <= MAX_SIDE and 1 <= h <= MAX_SIDE):
            raise ValueError
    except ValueError:
        die(f"the size is WxH, two whole numbers from 1 to {MAX_SIDE}, not '{a.size}'")
    im = load(a.image)
    save(ImageOps.fit(im, (w, h), Image.LANCZOS), a.out)
    print(f"fitted {a.image} ({im.width}x{im.height}) to {a.out} ({w}x{h})")


def on_white(icon):
    """The gray levels icon shows on white."""
    return Image.alpha_composite(Image.new("RGBA", icon.size, (255, 255, 255, 255)), icon).convert("L")


def contrast(icon):
    return ImageStat.Stat(on_white(icon)).stddev[0] / 255


def ground_tone(icon):
    """The ground's gray level: the median of the icon's outermost ring of pixels as shown on white, so white where that is transparent."""
    gray = on_white(icon)
    w, h = gray.size
    ring = sorted(gray.getpixel((x, y)) for y in range(h) for x in range(w) if x in (0, w - 1) or y in (0, h - 1))
    return ring[len(ring) // 2]


def stretch(icon, factor):
    """icon with each mark pixel's distance from the ground's tone multiplied by factor, and the ground (GROUND, RAMP) left alone. The same
    amount goes on a pixel's red, green and blue, so a colour gets lighter or darker and keeps its hue; the transparency is kept."""
    tone = ground_tone(icon)
    gray = icon.convert("L")
    wanted = gray.point(lambda v: round(tone + (v - tone) * factor))
    # what is ground is read from what shows, not from gray: a transparent pixel's hidden colour must not count
    weight = on_white(icon).point(lambda v: round(255 * min(1, max(0, abs(v - tone) - GROUND) / RAMP)))
    up = ImageChops.multiply(ImageChops.subtract(wanted, gray), weight)
    down = ImageChops.multiply(ImageChops.subtract(gray, wanted), weight)
    *colours, alpha = icon.split()
    return Image.merge("RGBA", [ImageChops.subtract(ImageChops.add(c, up), down) for c in colours] + [alpha])


def favicon(logo, side):
    """The icon favicons writes at side x side: the one both favicons and favicon-check use."""
    icon = logo.resize((side, side), Image.LANCZOS)
    if contrast(icon) >= MIN_CONTRAST:
        return icon
    # the smallest factor, in steps of 0.05, that reaches LIFT_TO; at MAX_LIFT it stops, reached or not
    for step in range(21, int(MAX_LIFT * 20) + 1):
        lifted = stretch(icon, step / 20)
        if contrast(lifted) >= LIFT_TO:
            break
    # a lift that raised nothing, as with no mark clear of the ground, is dropped: the icon is written as it was scaled
    return lifted if contrast(lifted) > contrast(icon) else icon


def favicons(a):
    im = load(a.logo)
    for side in SIDES:
        out = os.path.join(a.dir, f"favicon-{side}.png")
        save(favicon(im, side), out)
        print(f"wrote {out}")


def favicon_check(a):
    im = load(a.logo)
    values = {side: contrast(favicon(im, side)) for side in SIDES}
    passed = min(values.values()) >= a.min
    print(f"{'pass' if passed else 'fail'} " + ", ".join(f"{side} px {value:.3f}" for side, value in values.items()))
    return 0 if passed else 1


def main(argv=None):
    ap = argparse.ArgumentParser(prog="kit.py", description=__doc__.split("\n\n")[0])
    sub = ap.add_subparsers(dest="command", required=True)
    p = sub.add_parser("card", help="set a title on a background")
    p.add_argument("bg")
    p.add_argument("out")
    p.add_argument("--title", required=True)
    p.add_argument("--subtitle", default="")
    p.add_argument("--color")
    p.add_argument("--font")
    p.set_defaults(run=card)
    p = sub.add_parser("fit", help="centre-crop and resize to an exact size")
    p.add_argument("image")
    p.add_argument("out")
    p.add_argument("size")
    p.set_defaults(run=fit)
    p = sub.add_parser("favicons", help="write favicon-48.png and favicon-32.png")
    p.add_argument("logo")
    p.add_argument("dir")
    p.set_defaults(run=favicons)
    p = sub.add_parser("favicon-check", help="pass or fail the contrast of a logo's favicons")
    p.add_argument("logo")
    p.add_argument("--min", type=float, default=0.15)
    p.set_defaults(run=favicon_check)
    a = ap.parse_args(argv)
    return a.run(a) or 0


if __name__ == "__main__":
    sys.exit(main())
