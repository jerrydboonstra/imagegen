#!/usr/bin/env bash
# gallery.sh: the README's logo strip and docs/gallery.md hold together. Every file under docs/gallery/ is WebP, except a favicon
# (a name holding "favicon-"), which is PNG; the folder totals at most 2.5 MB (2,500,000 bytes); every image there is shown in
# README.md or docs/gallery.md, and every image either page shows has alt text. Every relative link and image path in the two pages
# reaches a file, and a link to a heading of gallery.md reaches one. In gallery.md every logo, social card and banner has a folded
# recipe under it; each logo recipe names the favicon lift and a favicon check whose values are the contrast of the favicons shipped
# beside it, measured with kit.py's own measure; no recipe names a path outside the gallery folder. No image with a width or height
# attribute is shown larger than its file's pixels (a browser scales it up soft, and GitHub strips image-rendering), and a size it
# can't judge (a percentage, a style) fails; no paragraph of either page holds more than two favicon images, so a favicon row
# doesn't wrap unevenly on a phone.
# DOCROOT=<dir> reads another copy of the plugin's README.md, docs/ and images/, which is how a mutant is tried. Needs a Python with Pillow,
# found the way doctor.sh --python finds it; FAILs (exit 1) when there is none. Runs offline. Usage: tests/gallery.sh
set -uo pipefail
here=$(cd "$(dirname "$0")/.." && pwd)
root=${DOCROOT:-$here}
py=$("$here/skills/imagegen/doctor.sh" --python 2>/dev/null) && [ -n "$py" ] || { py=python3; command -v python3 >/dev/null 2>&1 && python3 -c 'import PIL' 2>/dev/null || py=; }
[ -n "$py" ] || { echo "  FAIL  no Python with Pillow: run doctor.sh --fix"; exit 1; }
PYTHONDONTWRITEBYTECODE=1 "$py" - "$root" "$here/skills/kit/kit.py" <<'PY'
import importlib.util, os, re, sys
from pathlib import Path
from urllib.parse import urlsplit

root, kitpy = Path(sys.argv[1]), sys.argv[2]
passed = failed = 0
def ok(m):
    global passed; passed += 1; print(f"  ok    {m}")
def bad(m):
    global failed; failed += 1; print(f"  FAIL  {m}")

readme, page, folder = root / "README.md", root / "docs" / "gallery.md", root / "docs" / "gallery"
if not page.is_file() or not folder.is_dir():
    bad(f"no gallery: docs/gallery.md and docs/gallery/ must both exist")
    print(f"{passed} passed, {failed} failed"); sys.exit(1)
pages = {readme: readme.read_text(), page: page.read_text()}

files = sorted(p for p in folder.rglob("*") if p.is_file())
wrong = [p.name for p in files if not (p.suffix == ".png" if "favicon-" in p.name else p.suffix == ".webp")]
ok(f"all {len(files)} files are WebP, favicons PNG") if files and not wrong else bad(f"wrong format (WebP, favicons PNG): {wrong or 'no files'}")
total = sum(p.stat().st_size for p in files)
ok(f"docs/gallery/ totals {total:,} bytes, at most 2,500,000") if total <= 2_500_000 else bad(f"docs/gallery/ totals {total:,} bytes, over 2,500,000")

img_re = re.compile(r'<img\b[^>]*>', re.I)
def attr(tag, name):
    m = re.search(rf'(?<![\w-]){name}\s*=\s*(["\'])(.*?)\1', tag, re.S | re.I); return m.group(2) if m else None

# Match hosted pictures to their originals once, for both coverage and pixel checks.
host = "https://jerryboonstra.com/readme/imagegen/"
sources = [attr(tag, "src") for tag in img_re.findall(pages[readme])]
for tag in re.findall(r'<source\b[^>]*>', pages[readme], re.I):
    for candidate in (attr(tag, "srcset") or "").split(","):
        if candidate.strip(): sources.append(candidate.split()[0])
hosted, invalid = {}, []
for src in filter(None, sources):
    url = urlsplit(src)
    if url.scheme not in ("http", "https") or not url.hostname or url.hostname.rstrip(".") == "raw.githubusercontent.com":
        invalid.append(f"relative or raw: {src}")
    elif src.startswith(host):
        match = re.fullmatch(r'([^/]+)-v\d+(\.[a-zA-Z0-9]+)', src[len(host):])
        name = "".join(match.groups()) if match else ""
        file = next((root / d / name for d in ("images", "docs/gallery", "docs/assets") if (root / d / name).is_file()), None)
        if file is None: invalid.append(f"no matching file: {src}")
        else: hosted[src] = file
ok("README pictures use web addresses and hosted names match files") if not invalid else bad(f"README pictures: {invalid}")

shown, noalt = set(), []
for p, text in pages.items():
    for tag in img_re.findall(text):
        src = attr(tag, "src")
        if p == readme and src in hosted: shown.add(hosted[src].resolve())
        elif src and not re.match(r'[a-z]+:', src): shown.add((p.parent / src).resolve())
        if not (attr(tag, "alt") or "").strip(): noalt.append(f"{p.name}: {src}")
    for alt, src in re.findall(r'!\[([^\]]*)\]\(([^)\s]+)', text):
        if not re.match(r'[a-z]+:', src): shown.add((p.parent / src).resolve())
        if not alt.strip(): noalt.append(f"{p.name}: {src}")
ok("every image on the two pages has alt text") if not noalt else bad(f"images with no alt text: {noalt}")
unshown = [p.name for p in files if p.resolve() not in shown]
ok("every file under docs/gallery/ is shown on a page") if not unshown else bad(f"not shown on either page: {unshown}")

def slugs(text):
    out, seen = set(), {}
    for h in re.findall(r'^#{1,6} +(.+?) *$', text, re.M):
        s = re.sub(r'[^\w\- ]', '', h.strip().lower()).replace(' ', '-')
        n = seen.get(s, 0); seen[s] = n + 1; out.add(s if n == 0 else f"{s}-{n}")
    return out
broken = []
for p, text in pages.items():
    targets = [attr(t, "src") for t in img_re.findall(text)] + [q for _, q in re.findall(r'\bhref=(["\'])(.*?)\1', text)] + re.findall(r'\]\(([^)\s]+)', text)
    for t in filter(None, targets):
        if re.match(r'[a-z]+:', t): continue
        path, _, frag = t.partition('#')
        dest = (p.parent / path).resolve() if path else p.resolve()
        # LICENSE sits at the root of the public repo; in a monorepo it is the one above the plugin, so it counts when one is
        if not dest.exists() and path == "LICENSE" and any((d / "LICENSE").is_file() for d in p.parent.resolve().parents): continue
        if not dest.exists(): broken.append(f"{p.name}: {t}"); continue
        if frag and dest in (page.resolve(), readme.resolve()) and frag not in slugs(pages[readme if dest == readme.resolve() else page]): broken.append(f"{p.name}: {t} (no such heading)")
ok("every relative link and image path reaches its target") if not broken else bad(f"broken links: {broken}")

text = pages[page]
blocks = re.findall(r'<details>\s*<summary>Recipe: ([^<]+)</summary>(.*?)</details>', text, re.S)
shown_re = re.compile(r'<img\b[^>]*?(?<![\w-])src=["\'](?:\./)?gallery/([^"\']+)["\'][^>]*>|!\[[^\]]*\]\((?:\./)?gallery/([^)\s]+)[^)]*\)', re.I)
big, unfolded = [], []
for m in shown_re.finditer(text):
    src = m.group(1) or m.group(2)
    if "favicon-" in src: continue
    big.append(src)
    if not re.match(r'\s*<details>\s*<summary>Recipe:', text[m.end():]): unfolded.append(src)
ok(f"all {len(big)} logos, social cards and banners have a folded recipe under them") if big and not unfolded and len(blocks) == len(big) else bad(f"images with no recipe under them: {unfolded or 'none shown'}; {len(blocks)} recipes for {len(big)} images")
# a path in a recipe is a bare file name (or ./name, as the prompts say): anything else with a /, \ or ~ reaches outside the folder
outside = [f"{s}: {p}" for s, b in blocks for p in re.findall(r'[^\s`()"\']*[/\\~][^\s`()"\']*', b) if not re.fullmatch(r'\./[\w.-]+', p)]
ok("no recipe names a path outside the gallery folder") if blocks and not outside else bad(f"recipes naming a path outside the gallery: {outside or 'no recipes'}")

spec = importlib.util.spec_from_file_location("kit", kitpy); kit = importlib.util.module_from_spec(spec); spec.loader.exec_module(kit)
logos = re.findall(r'<img src="gallery/([\w-]+)-logo\.webp"[^>]*>\s*<details>\s*<summary>Recipe: logo</summary>(.*?)</details>', text, re.S)
nlogos = len(re.findall(r'gallery/[\w-]+-logo\.webp', text))
fav_bad = []
for name, body in logos:
    if not re.search(r'Favicon lift: (mark lifted|none needed)', body) or "lighter or darker" not in body:
        fav_bad.append(f"{name}: no favicon lift line"); continue
    m = re.search(r'Favicon check: (pass|fail) 48 px ([\d.]+), 32 px ([\d.]+)', body)
    if not m: fav_bad.append(f"{name}: no favicon check line"); continue
    if m.group(1) != ("pass" if min(float(m.group(2)), float(m.group(3))) >= kit.MIN_CONTRAST else "fail"):
        fav_bad.append(f"{name}: the check says {m.group(1)} for {m.group(2)} and {m.group(3)}")
    for side, want in (("48", m.group(2)), ("32", m.group(3))):
        icon = folder / f"{name}-favicon-{side}.png"
        got = f"{kit.contrast(kit.load(str(icon))):.3f}" if icon.is_file() else "missing"
        if got != want: fav_bad.append(f"{name} {side} px: recipe says {want}, shipped favicon measures {got}")
ok(f"all {len(logos)} logo recipes name the lift and the shipped favicons' check values") if logos and len(logos) == nlogos and not fav_bad else bad(f"favicon lines: {fav_bad or 'no logo recipes'}")

from PIL import Image
upscaled, crowded = [], []
for p, text in pages.items():
    for tag in img_re.findall(text):
        src = attr(tag, "src")
        if p == readme and src in hosted: file = hosted[src]
        elif not src or re.match(r'[a-z]+:', src): continue
        else: file = p.parent / re.split(r'[?#]', src)[0]
        if not file.is_file(): continue   # the link check above fails a missing file
        if file.suffix.lower() == ".svg": continue   # a vector file scales without loss, and Pillow cannot open one
        if re.search(r'(?<![\w-])style=', tag): upscaled.append(f"{p.name}: {src} is sized by a style, which can't be judged"); continue
        with Image.open(file) as im: w, h = im.size
        for name, real in (("width", w), ("height", h)):
            shown_at = attr(tag, name)
            if shown_at is None: continue
            m = re.fullmatch(r'\s*(\d+)\s*(px)?\s*', shown_at)
            if not m: upscaled.append(f"{p.name}: {src} {name}={shown_at!r} can't be judged"); continue
            if int(m.group(1)) > real: upscaled.append(f"{p.name}: {src} {name} {m.group(1)} > {real}")
    for n, para in enumerate(re.split(r'\n\s*\n', text), 1):
        favs = [attr(t, "src") for t in img_re.findall(para) if "favicon-" in (attr(t, "src") or "")]
        if len(favs) > 2: crowded.append(f"{p.name} paragraph {n} holds {len(favs)}")
ok("no image is shown larger than its own pixels") if not upscaled else bad(f"shown larger than the file: {upscaled[:6]}{' ...' if len(upscaled) > 6 else ''}")
ok("no paragraph holds more than two favicons") if not crowded else bad(f"paragraphs with more than two favicons: {crowded[:6]}{' ...' if len(crowded) > 6 else ''}")

print(f"{passed} passed, {failed} failed")
sys.exit(1 if failed else 0)
PY
