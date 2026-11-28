#!/usr/bin/env bash
# kit.sh: the offline parts of /imagegen:kit. kit.py favicon-check fails a flat logo and passes a two-tone one (a transparent logo
# is judged as it looks on white); favicons lifts a faint logo's small icons, moving the mark and not its ground, and leaves a passing one's alone; kit.py card sets text on a background and keeps its size, and with no font it exits non-zero
# naming --font; kit.py fit and favicons make the exact sizes; the five pack files and the palettes hold no teal.
# KIT=<path> runs another copy of kit.py, and KITDIR=<dir> reads another copy of the kit's folder, which is how a mutant is tried.
# Needs a Python with Pillow, found the way doctor.sh --python finds it; FAILs (exit 1) when there is none. The one check that
# sets real text needs a system font and says it is skipped when there is none. Runs offline. Usage: tests/kit.sh
set -uo pipefail
here=$(cd "$(dirname "$0")/.." && pwd)
KITDIR=${KITDIR:-$here/skills/kit}
KIT=${KIT:-$KITDIR/kit.py}
py=$("$here/skills/imagegen/doctor.sh" --python 2>/dev/null) && [ -n "$py" ] || { py=python3; command -v python3 >/dev/null 2>&1 && python3 -c 'import PIL' 2>/dev/null || py=; }
[ -n "$py" ] || { echo "  FAIL  no Python with Pillow: run doctor.sh --fix"; exit 1; }
t=$(cd "$(mktemp -d)" && pwd -P); trap 'rm -rf "$t"' EXIT
export PYTHONDONTWRITEBYTECODE=1
pass=0 fail=0
ok()  { pass=$((pass + 1)); echo "  ok    $*"; }
bad() { fail=$((fail + 1)); echo "  FAIL  $*"; }
kit() { out=$("$py" "$KIT" "$@" 2>&1); rc=$?; }

"$py" - "$t" <<'PY' || { echo "  FAIL  could not make the fixtures"; exit 1; }
import sys
from PIL import Image, ImageDraw
t = sys.argv[1]
Image.new("RGB", (1024, 1024), "#669BBC").save(f"{t}/flat.png")
two = Image.new("RGB", (1024, 1024), "#FDF0D5"); two.paste((0, 48, 73), (256, 256, 768, 768)); two.save(f"{t}/two.png")
# black everywhere in RGB, opaque only in the middle: a dark mark on white to the eye, flat to code that drops alpha
mark = Image.new("RGBA", (1024, 1024), (0, 0, 0, 0)); mark.paste((0, 0, 0, 255), (256, 256, 768, 768)); mark.save(f"{t}/mark.png")
# two tones in RGB, all of it invisible: blank to the eye
ghost = two.convert("RGBA"); ghost.putalpha(0); ghost.save(f"{t}/ghost.png")
# faint but not flat: a pale disc with a second tone inside it, on near-white (about 0.10 at 48 and at 32 px)
faint = Image.new("RGB", (1024, 1024), (250, 247, 240)); d = ImageDraw.Draw(faint)
d.ellipse((160, 160, 864, 864), fill=(225, 190, 150)); d.ellipse((352, 352, 672, 672), fill=(190, 170, 200)); faint.save(f"{t}/faint.png")
# a pale grey square on transparency whose hidden pixels are black: faint on white (about 0.09)
veil = Image.new("RGBA", (1024, 1024), (0, 0, 0, 0)); veil.paste((200, 200, 200, 255), (256, 256, 768, 768)); veil.save(f"{t}/veil.png")
# the same square inside a faint see-through shading: its own colour is mid grey, but on white it shows 12 levels off, so it is ground
halo = Image.new("RGBA", (1024, 1024), (0, 0, 0, 0)); halo.paste((100, 100, 100, 20), (128, 128, 896, 896)); halo.paste((200, 200, 200, 255), (256, 256, 768, 768)); halo.save(f"{t}/halo.png")
# fine stripes: enough contrast at 48 px (0.17), too little at 32 px (0.13)
fine = Image.new("RGB", (1024, 1024), (240, 240, 240)); d = ImageDraw.Draw(fine)
for x in range(0, 1024, 64): d.rectangle((x, 0, x + 31, 1023), fill=(140, 140, 140))
fine.save(f"{t}/fine.png")
# two greys 12 levels apart: nothing a small icon can be made from
near = Image.new("RGB", (1024, 1024), (128, 128, 128)); near.paste((140, 140, 140), (256, 256, 768, 768)); near.save(f"{t}/near.png")
# a faint mark on a faintly striped ground (greys 232 and 244, the border's own two tones)
striped = Image.new("RGB", (1024, 1024), (244, 244, 244)); d = ImageDraw.Draw(striped)
for x in range(0, 1024, 128): d.rectangle((x, 0, x + 63, 1023), fill=(232, 232, 232))
d.ellipse((192, 192, 832, 832), fill=(170, 170, 170)); striped.save(f"{t}/striped.png")
# a faint mark in two tones on a flat ground; the pale tone sits between the ground and the icon's mean
tones = Image.new("RGB", (1024, 1024), (250, 250, 250)); d = ImageDraw.Draw(tones)
d.rectangle((152, 152, 871, 871), fill=(222, 222, 222)); d.rectangle((208, 208, 815, 815), fill=(170, 170, 170))
# and a patch 24 levels off the ground, halfway up the ramp from ground to mark
d.rectangle((24, 384, 127, 639), fill=(226, 226, 226)); tones.save(f"{t}/tones.png")
Image.new("RGB", (1280, 640), "#FDF0D5").save(f"{t}/bg-social.png")
Image.new("RGB", (1280, 320), "#003049").save(f"{t}/bg-banner.png")
# 1600x400, a red middle and blue side strips: a centre crop to 2:1 keeps only red
wide = Image.new("RGB", (1600, 400), (0, 0, 255)); wide.paste((255, 0, 0), (400, 0, 1200, 400)); wide.save(f"{t}/wide.png")
PY

# size FILE: WxH
size() { "$py" -c 'import sys; from PIL import Image; w, h = Image.open(sys.argv[1]).size; print(f"{w}x{h}")' "$1" 2>/dev/null; }
# changed A B: how many pixels differ, and how many of those sit in the outer 2 percent border
changed() { "$py" - "$1" "$2" <<'PY' 2>/dev/null
import sys
from PIL import Image
a = Image.open(sys.argv[1]).convert("RGB"); b = Image.open(sys.argv[2]).convert("RGB")
w, h = a.size; mx, my = w // 50, h // 50
n = edge = 0
for i, (p, q) in enumerate(zip(a.getdata(), b.getdata())):
    if p != q:
        n += 1; x, y = i % w, i // w
        edge += x < mx or x >= w - mx or y < my or y >= h - my
print(n, edge)
PY
}

echo "== favicon-check"
kit favicon-check "$t/flat.png"
[ "$rc" = 1 ] && [[ $out =~ ^fail\ 48\ px\ 0\.0+,\ 32\ px\ 0\.0+$ ]] && ok "a flat logo: '$out', exit 1" || bad "flat logo: exit $rc: $out"
kit favicon-check "$t/two.png"
[ "$rc" = 0 ] && [[ $out =~ ^pass\ 48\ px\ 0\.[0-9]+,\ 32\ px\ 0\.[0-9]+$ ]] && ok "a two-tone logo: '$out', exit 0" || bad "two-tone logo: exit $rc: $out"
kit favicon-check "$t/two.png" --min 0.9
[ "$rc" = 1 ] && [[ $out == fail\ * ]] && ok "--min 0.9 fails the same logo" || bad "--min: exit $rc: $out"
kit favicon-check "$t/mark.png"
[ "$rc" = 0 ] && [[ $out == pass\ * ]] && ok "a dark mark on transparency is judged on white: '$out'" || bad "transparent mark: exit $rc: $out"
kit favicon-check "$t/ghost.png"
[ "$rc" = 1 ] && [[ $out == fail\ * ]] && ok "a fully transparent logo is blank on white: '$out'" || bad "invisible logo: exit $rc: $out"
kit favicon-check "$t/absent.png"
[ "$rc" != 0 ] && [ "$rc" != 1 ] && grep -q 'absent.png' <<<"$out" && ! grep -q Traceback <<<"$out" && ok "a missing logo is an error (exit $rc), not a fail verdict" || bad "missing logo: exit $rc: $out"

echo "== card"
font=""
for f in /usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf "/System/Library/Fonts/Supplemental/Arial Bold.ttf"; do
  [ -f "$f" ] && { font=$f; break; }
done
if [ -z "$font" ]; then
  echo "  skip  setting text: neither DejaVuSans-Bold nor Arial Bold is on this host"
else
  for bg in social:1280x640 banner:1280x320; do
    n=${bg%%:*} want=${bg#*:}
    kit card "$t/bg-$n.png" "$t/card-$n.png" --title "an-extremely-long-repository-name-that-must-still-fit-inside" --subtitle "and a subtitle that is also much too long to fit at the first size anyone would try" --font "$font"
    got=$(size "$t/card-$n.png"); read -r px edge <<<"$(changed "$t/bg-$n.png" "$t/card-$n.png")"
    [ "$rc" = 0 ] && [ "$got" = "$want" ] && [ "${px:-0}" -gt 0 ] && ok "$n: $got kept, ${px} pixels differ from the background" || bad "$n card: exit $rc, size ${got:-none}, changed ${px:-?}: $out"
    [ "${edge:-x}" = 0 ] && ok "$n: long text stays clear of the edges" || bad "$n: ${edge:-?} changed pixels in the edge border"
    # the type-card backgrounds keep the middle three quarters of the width clear, so the text must stay inside it
    span=$("$py" -c 'import sys; from PIL import Image, ImageChops; a, b = (Image.open(f).convert("RGB") for f in sys.argv[1:3]); box = ImageChops.difference(a, b).getbbox(); print(int(box[0] >= a.width * 0.14 and box[2] <= a.width * 0.86), box[0], box[2], a.width)' "$t/bg-$n.png" "$t/card-$n.png" 2>/dev/null)
    [ "${span%% *}" = 1 ] && ok "$n: long text stays in the middle of the width" || bad "$n: text spans too wide (inside, left, right, width): ${span:-none}"
  done
  kit card "$t/bg-social.png" "$t/title.png" --title Pear --font "$font"; kit card "$t/bg-social.png" "$t/sub.png" --title Pear --subtitle "a fruit" --font "$font"
  read -r px _ <<<"$(changed "$t/title.png" "$t/sub.png")"
  [ "${px:-0}" -gt 0 ] && ok "--subtitle changes the card" || bad "--subtitle changed nothing"
  kit card "$t/bg-banner.png" "$t/btitle.png" --title Pear --font "$font"; kit card "$t/bg-banner.png" "$t/bsub.png" --title Pear --subtitle "a fruit" --font "$font"
  read -r px _ <<<"$(changed "$t/btitle.png" "$t/bsub.png")"
  [ "${px:-0}" -gt 0 ] && ok "--subtitle changes the banner too" || bad "--subtitle changed nothing on the banner"
  # ink CARD EXPR: how many pixels of the card satisfy EXPR on (r, g, b)
  ink() { "$py" -c 'import sys; from PIL import Image; f = eval("lambda r, g, b: " + sys.argv[2]); print(sum(1 for p in Image.open(sys.argv[1]).convert("RGB").getdata() if f(*p)))' "$1" "$2" 2>/dev/null; }
  dark=$(ink "$t/title.png" 'r + g + b < 120'); light=$(ink "$t/btitle.png" 'r > 230 and g > 230 and b > 225')
  [ "${dark:-0}" -gt 200 ] && [ "${light:-0}" -gt 100 ] && ok "default text: near-black on the light ground, off-white on the dark one" || bad "default text colour: dark ink on light ${dark:-?}, light ink on dark ${light:-?}"
  kit card "$t/bg-social.png" "$t/green.png" --title Pear --color '#00FF00' --font "$font"
  green=$(ink "$t/green.png" '(r, g, b) == (0, 255, 0)')
  [ "$rc" = 0 ] && [ "${green:-0}" -gt 200 ] && ok "--color sets the text's colour" || bad "--color: exit $rc, ${green:-?} pixels of it: $out"
  kit card "$t/flat.png" "$t/initial.png" --title P --color '#00FF00' --font "$font"
  tall=$("$py" -c 'import sys; from PIL import Image; im = Image.open(sys.argv[1]).convert("RGB"); ys = [i // im.width for i, p in enumerate(im.getdata()) if p == (0, 255, 0)]; print(100 * (max(ys) - min(ys) + 1) // im.height if ys else 0)' "$t/initial.png" 2>/dev/null)
  [ "${tall:-0}" -ge 35 ] && ok "a one-letter title is set large: ${tall}% of the square's height" || bad "the initial is ${tall:-?}% of the height, want 35 or more"
fi
kit card "$t/bg-social.png" "$t/badfont.png" --title Pear --font "$t/no-such-font.ttf"
[ "$rc" != 0 ] && grep -q -- '--font' <<<"$out" && ! grep -q Traceback <<<"$out" && [ ! -e "$t/badfont.png" ] && ok "a --font that is not there: exit $rc, names --font, writes nothing" || bad "bad --font: exit $rc: $out"
# no system font at all: point the lookup list at nothing and run the same main()
out=$("$py" - "$(dirname "$KIT")" "$KIT" "$t" <<'PY' 2>&1
import importlib.util, sys
spec = importlib.util.spec_from_file_location("kit", sys.argv[2]); kit = importlib.util.module_from_spec(spec); spec.loader.exec_module(kit)
t = sys.argv[3]
kit.FONTS = [f"{t}/none-1.ttf", f"{t}/none-2.ttf"]
kit.main(["card", f"{t}/bg-social.png", f"{t}/nofont.png", "--title", "Pear"])
PY
); rc=$?
[ "$rc" != 0 ] && grep -q -- '--font' <<<"$out" && ! grep -q Traceback <<<"$out" && [ ! -e "$t/nofont.png" ] && ok "no font found: exit $rc, names --font, writes nothing" || bad "no font found: exit $rc: $out"
out=$("$py" -c 'import importlib.util, sys; s = importlib.util.spec_from_file_location("kit", sys.argv[1]); k = importlib.util.module_from_spec(s); s.loader.exec_module(k); print("|".join(k.FONTS))' "$KIT" 2>&1)
[ "$out" = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf|/System/Library/Fonts/Supplemental/Arial Bold.ttf" ] && ok "the lookup is DejaVuSans-Bold, then Arial Bold" || bad "font lookup list: $out"

echo "== fit and favicons"
kit fit "$t/wide.png" "$t/fit.png" 1280x640
blue=$("$py" -c 'import sys; from PIL import Image; print(sum(1 for p in Image.open(sys.argv[1]).convert("RGB").getdata() if p[2] > p[0]))' "$t/fit.png" 2>/dev/null)
[ "$rc" = 0 ] && [ "$(size "$t/fit.png")" = 1280x640 ] && [ "${blue:-x}" = 0 ] && ok "fit crops the centre to 1280x640 without stretching" || bad "fit: exit $rc, size $(size "$t/fit.png"), blue ${blue:-?}: $out"
mkdir "$t/brand"; kit favicons "$t/two.png" "$t/brand"
[ "$rc" = 0 ] && [ "$(size "$t/brand/favicon-48.png")" = 48x48 ] && [ "$(size "$t/brand/favicon-32.png")" = 32x32 ] && ok "favicons writes favicon-48.png and favicon-32.png" || bad "favicons: exit $rc: $out"
res=$("$py" -c 'import sys; from PIL import Image
for n in (48, 32):
    im = Image.open(f"{sys.argv[1]}/favicon-{n}.png").convert("RGB"); print(sum(im.getpixel((n // 2, n // 2))), sum(im.getpixel((1, 1))), end=" ")' "$t/brand" 2>/dev/null)
read -r c48 e48 c32 e32 <<<"$res"
[ "${c48:-999}" -lt 200 ] && [ "${e48:-0}" -gt 600 ] && [ "${c32:-999}" -lt 200 ] && [ "${e32:-0}" -gt 600 ] && ok "both favicons show the logo: dark middle, light corner" || bad "favicon content (middle, corner at 48 then 32): $res"
# contrast FILE: the RMS contrast of FILE itself, on white, measured here and not by kit.py
contrast() { "$py" -c 'import sys; from PIL import Image, ImageStat; im = Image.open(sys.argv[1]).convert("RGBA"); seen = Image.alpha_composite(Image.new("RGBA", im.size, (255,) * 4), im); v = ImageStat.Stat(seen.convert("L")).stddev[0] / 255; print("%.3f" % v)' "$1" 2>/dev/null; }
# plain LOGO FILE SIDE: whether FILE holds LOGO scaled to SIDE and nothing else
plain() { "$py" -c 'import sys; from PIL import Image; a = Image.open(sys.argv[1]).convert("RGBA").resize((int(sys.argv[3]),) * 2, Image.LANCZOS); b = Image.open(sys.argv[2]).convert("RGBA"); sys.exit(a.tobytes() != b.tobytes())' "$@" 2>/dev/null; }
sum_of() { cksum < "$1"; }
atleast() { awk -v a="${1:-0}" -v b="$2" 'BEGIN { exit !(a + 0 >= b + 0) }'; }

before=$(sum_of "$t/faint.png")
kit favicons "$t/faint.png" "$t/faint-icons"
c48=$(contrast "$t/faint-icons/favicon-48.png"); c32=$(contrast "$t/faint-icons/favicon-32.png")
[ "$rc" = 0 ] && atleast "$c48" 0.15 && atleast "$c32" 0.15 && ok "a faint logo gets favicons with contrast $c48 and $c32" || bad "faint logo favicons: exit $rc, contrast ${c48:-?} and ${c32:-?}, want 0.15 or more"
[ "$(sum_of "$t/faint.png")" = "$before" ] && ok "favicons leaves the logo's bytes alone" || bad "favicons changed the logo file"
kit favicon-check "$t/faint.png"
[ "$rc" = 0 ] && [ "$out" = "pass 48 px $c48, 32 px $c32" ] && ok "favicon-check reports the favicons favicons writes: '$out'" || bad "faint logo check: exit $rc: $out (files measure $c48, $c32)"
# the mark keeps its colours: the lift changes how light a pixel is, not the gaps between its red, green and blue
gaps=$("$py" -c 'import sys; from PIL import Image; a = Image.open(sys.argv[1]).convert("RGB").resize((48, 48), Image.LANCZOS).getpixel((12, 24)); b = Image.open(sys.argv[2]).convert("RGB").getpixel((12, 24)); print(int(a != b and abs((a[0] - a[1]) - (b[0] - b[1])) <= 1 and abs((a[1] - a[2]) - (b[1] - b[2])) <= 1), a, b)' "$t/faint.png" "$t/faint-icons/favicon-48.png" 2>/dev/null)
[ "${gaps%% *}" = 1 ] && ok "the lifted icon keeps the mark's colour" || bad "colour after the lift (same, before, after): ${gaps:-none}"

# ground LOGO FILE SIDE: the spread of the ground's grays in LOGO scaled to SIDE and in FILE, the ground being the pixels within 20
# levels of the border's median gray in the scaled logo
ground() { "$py" - "$@" <<'PY' 2>/dev/null
import sys, statistics
from PIL import Image
n = int(sys.argv[3])
gray = lambda im: Image.alpha_composite(Image.new("RGBA", im.size, (255,) * 4), im.convert("RGBA")).convert("L")
a = gray(Image.open(sys.argv[1]).convert("RGBA").resize((n, n), Image.LANCZOS)); b = gray(Image.open(sys.argv[2]))
tone = statistics.median_high([a.getpixel((x, y)) for x in range(n) for y in range(n) if x in (0, n - 1) or y in (0, n - 1)])
at = [(x, y) for x in range(n) for y in range(n) if abs(a.getpixel((x, y)) - tone) <= 20]
print("%.3f %.3f" % tuple(statistics.pstdev([im.getpixel(p) for p in at]) for im in (a, b)))
PY
}
kit favicons "$t/striped.png" "$t/striped-icons"
for n in 48 32; do
  c=$(contrast "$t/striped-icons/favicon-$n.png"); read -r was now <<<"$(ground "$t/striped.png" "$t/striped-icons/favicon-$n.png" "$n")"
  atleast "$c" 0.15 && [ -n "$now" ] && atleast "$was" "$now" && ok "$n px: a faint mark on stripes is lifted to $c and the stripes stay as faint ($was, now $now)" || bad "striped ground at $n px: contrast ${c:-?}, ground spread ${was:-?} became ${now:-?}"
done
kit favicons "$t/tones.png" "$t/tones-icons"
# (8, 24) is in the mark's pale tone, (24, 24) in its dark one, (2, 2) in the ground
moved=$("$py" -c 'import sys; from PIL import Image; a = Image.open(sys.argv[1]).convert("L").resize((48, 48), Image.LANCZOS); b = Image.open(sys.argv[2]).convert("L"); v = [im.getpixel(p) for p in ((8, 24), (24, 24), (2, 2)) for im in (a, b)]; print(int(v[1] < v[0] and v[3] < v[2] and v[5] == v[4]), *v)' "$t/tones.png" "$t/tones-icons/favicon-48.png" 2>/dev/null)
[ "${moved%% *}" = 1 ] && ok "both of the mark's tones move away from the ground, and the ground stays" || bad "mark and ground (ok, then before and after of pale, dark, corner): ${moved:-none}"
# (3, 24) is in the patch: it moves, by a smaller share of its distance from the ground than the dark tone does
ramp=$("$py" -c 'import sys; from PIL import Image; a = Image.open(sys.argv[1]).convert("L").resize((48, 48), Image.LANCZOS); b = Image.open(sys.argv[2]).convert("L"); part, full = ((a.getpixel(p) - b.getpixel(p)) / (250 - a.getpixel(p)) for p in ((3, 24), (24, 24))); print(int(0 < part < 0.75 * full), round(part, 2), round(full, 2))' "$t/tones.png" "$t/tones-icons/favicon-48.png" 2>/dev/null)
[ "${ramp%% *}" = 1 ] && ok "between ground and mark the lift comes in by degrees" || bad "ramp (ok, share moved by the patch and by the mark): ${ramp:-none}"

kit favicons "$t/veil.png" "$t/veil-icons"
c48=$(contrast "$t/veil-icons/favicon-48.png"); c32=$(contrast "$t/veil-icons/favicon-32.png")
corner=$("$py" -c 'import sys; from PIL import Image; print(Image.open(sys.argv[1]).convert("RGBA").getpixel((1, 1))[3])' "$t/veil-icons/favicon-48.png" 2>/dev/null)
atleast "$c48" 0.15 && atleast "$c32" 0.15 && [ "$corner" = 0 ] && ok "a faint mark on transparency is lifted to $c48 and $c32, still transparent around it" || bad "faint transparent mark: contrast ${c48:-?} and ${c32:-?}, corner alpha ${corner:-?}"
kit favicons "$t/halo.png" "$t/halo-icons"
c48=$(contrast "$t/halo-icons/favicon-48.png")
# (8, 24) is in the shading, clear of its edges
kept=$("$py" -c 'import sys; from PIL import Image; a = Image.open(sys.argv[1]).convert("RGBA").resize((48, 48), Image.LANCZOS).getpixel((8, 24)); b = Image.open(sys.argv[2]).convert("RGBA").getpixel((8, 24)); print(int(a == b and 0 < a[3] < 40), a, b)' "$t/halo.png" "$t/halo-icons/favicon-48.png" 2>/dev/null)
atleast "$c48" 0.15 && [ "${kept%% *}" = 1 ] && ok "shading that shows as ground is left alone while the mark is lifted to $c48" || bad "faint shading: contrast ${c48:-?}, (kept, before, after): ${kept:-none}"
kit favicons "$t/two.png" "$t/two-icons"
plain "$t/two.png" "$t/two-icons/favicon-48.png" 48 && plain "$t/two.png" "$t/two-icons/favicon-32.png" 32 && ok "a logo that passes is only scaled down" || bad "a passing logo's favicons were changed"
kit favicons "$t/fine.png" "$t/fine-icons"
c32=$(contrast "$t/fine-icons/favicon-32.png")
plain "$t/fine.png" "$t/fine-icons/favicon-48.png" 48 && atleast "$c32" 0.15 && ok "each size is judged by itself: 48 px untouched, 32 px lifted to $c32" || bad "fine stripes: 32 px contrast ${c32:-?}, or the 48 px icon was changed"
kit favicons "$t/near.png" "$t/near-icons"; kit favicon-check "$t/near.png"
[ "$rc" = 1 ] && [[ $out == fail\ * ]] && ok "a nearly flat logo is not stretched into a pass: '$out'" || bad "nearly flat logo: exit $rc: $out"

# a fresh repo has no brand/ yet
kit fit "$t/two.png" "$t/new/brand/logo.png" 64x64
[ "$rc" = 0 ] && [ "$(size "$t/new/brand/logo.png")" = 64x64 ] && ok "fit makes the output folder" || bad "fit into a new folder: exit $rc: $out"
kit favicons "$t/two.png" "$t/new2/brand"
[ "$rc" = 0 ] && [ -f "$t/new2/brand/favicon-48.png" ] && ok "favicons makes the output folder" || bad "favicons into a new folder: exit $rc: $out"
# just past the limit and thin, so code with no limit makes a tiny image here and fails this check without eating memory
for big in 8193x4 4x8193; do
  kit fit "$t/two.png" "$t/big-$big.png" "$big"
  [ "$rc" = 2 ] && ! grep -q Traceback <<<"$out" && [ ! -e "$t/big-$big.png" ] && ok "a side past 8192 ($big) is refused" || bad "size $big: exit $rc: $(tail -1 <<<"$out")"
done

echo "== packs and palettes"
names=$(cd "$KITDIR/packs" 2>/dev/null && ls | sort | tr '\n' ' ')
[ "$names" = "drop-cloth-splatter.md fine-stipple.md night-pointillist.md silk-and-script.md type-card.md " ] && ok "the five pack files, and no others" || bad "pack files: ${names:-none}"
if [ -f "$KITDIR/palettes.md" ] && [ -d "$KITDIR/packs" ]; then
  hits=$(grep -ri teal "$KITDIR/packs" "$KITDIR/palettes.md"); g=$?
  [ "$g" = 1 ] && ok "no teal in a pack or palette" || bad "teal: grep exit $g: $hits"
else
  bad "no packs or palettes.md to grep"
fi
heads=$(grep -E '^## Palette [0-9]+$' "$KITDIR/palettes.md" 2>/dev/null | awk '{print $3}' | tr '\n' ' ')
[ "$heads" = "1 2 3 4 5 6 7 " ] && ok "palettes.md numbers Palette 1 to Palette 7" || bad "palette headings: ${heads:-none}"
want="#780000 #C1121F #003049 #FDF0D5 #669BBC #386641 #6A994E #F2E8CF #A7C957 #BC4749 #6F1D1B #BB9457 #99582A #432818 #FFE6A7 #CDB4DB #FFC8DD #BDE0FE #FFAFCC #A2D2FF #606C38 #283618 #DDA15E #FEFAE0 #BC6C25 #22223B #4A4E69 #C9ADA7 #9A8C98 #F2E9E4 #DAD7CD #A3B18A #3A5A40 #588157 "
got=$(grep -oE '#[0-9A-Fa-f]{6}' "$KITDIR/palettes.md" 2>/dev/null | tr '\n' ' ')
[ "$got" = "$want" ] && ok "palettes.md holds exactly the 34 colours, in order" || bad "palette colours: ${got:-none}"
for p in fine-stipple:1 night-pointillist:6 silk-and-script:3 drop-cloth-splatter:2 type-card:1; do
  n=${p%%:*} want=${p#*:}
  grep -qx "Default palette: $want" "$KITDIR/packs/$n.md" 2>/dev/null && ok "$n defaults to palette $want" || bad "$n: no 'Default palette: $want' line"
done

echo; echo "$pass passed, $fail failed"; [ "$fail" = 0 ]
