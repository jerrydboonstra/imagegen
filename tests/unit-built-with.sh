#!/usr/bin/env bash
# unit-built-with.sh: the "Logo made with imagegen" tile. Two SVG files other projects' READMEs link to (a light and a dark one),
# docs/built-with.md with the snippet and its links back to imagegen, and the tile at the foot of this README. An SVG shown as an image may fetch nothing, so the
# logo is inside each file and the name is drawn as outlines. Runs offline with python3 alone. Usage: tests/unit-built-with.sh
set -uo pipefail
cd "$(cd "$(dirname "$0")/.." && pwd)" || { echo "  FAIL  no plugin folder"; exit 1; }
python3 - <<'PY'
import base64, hashlib, os, re, sys
import xml.etree.ElementTree as ET

SVG, XLINK = "{http://www.w3.org/2000/svg}", "{http://www.w3.org/1999/xlink}"
NAME = "Logo made with imagegen"
FILES = {k: f"docs/assets/built-with-imagegen-{k}.svg" for k in ("light", "dark")}
CARD = {"light": ("#ffffff", "#d0d7de"), "dark": ("#161b22", "#30363d")}   # GitHub's own surface and border
PEAR = "c2c16aa096174d0389a53da75b6e2542f1db940dd365b51f7bb83f38b082ad74"   # sha256 of the 72 px pear in both files
ACCENT = {"light": "#4a7212", "dark": "#a3c644"}                           # pear green
HOST = "https://jerryboonstra.com/readme/imagegen/"
passed = failed = 0


def ok(name, cond, detail=""):
    global passed, failed
    if cond:
        passed += 1
        print(f"  ok    {name}")
    else:
        failed += 1
        print(f"  FAIL  {name}: {str(detail)[:300]}")


def read(rel):
    if not os.path.isfile(rel):
        return ""
    with open(rel, encoding="utf-8") as f:
        return f.read()


def tile(kind, rel):
    root = ET.fromstring(read(rel))
    width, height = float(root.get("width")), float(root.get("height"))
    ok(f"{kind}: 144 to 152 wide, 48 high", 144 <= width <= 152 and height == 48, (width, height))
    ok(f"{kind}: named for a screen reader", root.get("role") == "img" and root.get("aria-label") == NAME
       and root.findtext(SVG + "title") == NAME, root.attrib)
    names = [g for g in root.iter(SVG + "g") if g.get("class") == "name"]
    drawn = names[0].findall(SVG + "path") if len(names) == 1 else []
    ok(f"{kind}: the name is outlines, a path a letter", len(drawn) == len("imagegen"), len(drawn))
    ok(f"{kind}: no chevron: no other path", len(list(root.iter(SVG + "path"))) == len(drawn)
       and not any(p.get("stroke") for p in drawn), len(drawn))
    # "imagegen": the 4th and 6th letters are both g, the 5th and 7th both e, and the other four differ
    letters = [p.get("d") for p in drawn]
    ok(f"{kind}: the outlines repeat as the letters of imagegen do", len(letters) == 8 and letters[3] == letters[5]
       and letters[4] == letters[6] and len(set(letters)) == 6, len(set(letters)))
    texts = list(root.iter(SVG + "text"))
    ok(f"{kind}: one live text, the label", [t.text for t in texts] == ["LOGO MADE WITH"], [t.text for t in texts])
    label = texts[0]
    ok(f"{kind}: the label is 9 px, weight 600, tracked 0.6, pear green",
       (label.get("font-size"), label.get("font-weight"), label.get("letter-spacing"), label.get("fill"))
       == ("9", "600", "0.6", ACCENT[kind]), label.attrib)
    ok(f"{kind}: the label is pinned to a width that ends inside the card", label.get("lengthAdjust") == "spacingAndGlyphs"
       and 0 < float(label.get("textLength") or 0) <= width - float(label.get("x")) - 8, label.attrib)
    rects = list(root.iter(SVG + "rect"))
    card = next(r for r in rects if float(r.get("width", 0)) > 100)
    ok(f"{kind}: GitHub's surface and a 1 px border", (card.get("fill"), card.get("stroke")) == CARD[kind]
       and card.get("stroke-width", "1") == "1", card.attrib)
    if kind == "dark":
        edge = next(r for r in rects if r.get("fill") == "none")
        ok("dark: the logo chip has a light hairline", edge.get("stroke") == "#f0f6fc"
           and 0.08 <= float(edge.get("stroke-opacity")) <= 0.16, edge.attrib)
    image = next(root.iter(SVG + "image"))
    ok(f"{kind}: the logo is 36 px", (image.get("width"), image.get("height")) == ("36", "36"), image.get("width"))
    href = image.get("href") or ""
    ok(f"{kind}: href and xlink:href hold the same PNG data URI", href.startswith("data:image/png;base64,")
       and image.get(XLINK + "href") == href, href[:40])
    png = base64.b64decode(href.partition(",")[2], validate=True)
    size = (int.from_bytes(png[16:20], "big"), int.from_bytes(png[20:24], "big"))
    ok(f"{kind}: the PNG is 72 px square", png[:8] == b"\x89PNG\r\n\x1a\n" and size == (72, 72), size)
    ok(f"{kind}: the logo is imagegen's pear", hashlib.sha256(png).hexdigest() == PEAR, hashlib.sha256(png).hexdigest())
    ok(f"{kind}: no filter, shadow or outside reference", not list(root.iter(SVG + "filter")) and not image.get("filter")
       and not image.get("opacity") and not re.search(r"https?://(?!www\.w3\.org)", read(rel)))


print("== the two tiles")
for kind, rel in FILES.items():
    ok(f"{rel} is there", os.path.isfile(rel), "missing")
    if os.path.isfile(rel):
        try:
            tile(kind, rel)
        except Exception as e:
            ok(f"{kind}: the tile parses with its card, label and logo", False, repr(e))

print("== docs/built-with.md")
page = read("docs/built-with.md")
ok("the page is there", page, "missing")
ok("no URL on main", "/main/" not in page, "a /main/ URL")
ok("no address on raw.githubusercontent.com", "raw.githubusercontent.com" not in page.lower())
urls = re.findall(re.escape(HOST) + r"[^\"'\s)>]+", page)
ok("the snippet names both hosted tiles", len(urls) >= 2, urls)
for url in urls:
    match = re.fullmatch(r"([^/]+)-v[0-9]+(\.svg)", url[len(HOST):])
    rel = "docs/assets/" + "".join(match.groups()) if match else ""
    ok(f"{url} names a versioned tile in docs/assets/", rel in FILES.values() and os.path.isfile(rel), rel or "no versioned SVG name")
m = re.search(r"^```html\n(.*?)^```", page, re.S | re.M)
snippet = m.group(1) if m else ""
ok("the snippet links to the repo, with a dark source and a sized, named fallback", re.search(
    r'<a href="https://github\.com/jerrydboonstra/imagegen">\s*<picture>\s*'
    rf'<source media="\(prefers-color-scheme: dark\)" srcset="{re.escape(HOST)}built-with-imagegen-dark-v1\.svg">\s*'
    rf'<img src="{re.escape(HOST)}built-with-imagegen-light-v1\.svg" alt="{NAME}" width="\d+" height="48">\s*</picture>\s*</a>', snippet), snippet)
width = ET.fromstring(read(FILES["light"])).get("width") if os.path.isfile(FILES["light"]) else None
ok("the snippet's width is the tile's", width and f'width="{width}"' in snippet, width)

print("== docs/built-with.md links back to imagegen")
paras = [x for x in re.split(r"\n\s*\n", page.strip()) if x]
lead = paras[1] if len(paras) > 1 and paras[0].startswith("# ") else ""
ok("the first paragraph after the title links to ../README.md", "](../README.md)" in lead, lead)
ok("the last line links back to imagegen", page.rstrip("\n").split("\n")[-1] == "[\u2190 Back to imagegen](../README.md)",
   page.rstrip("\n").split("\n")[-1])
targets = re.findall(r"\]\(([^)\s]+)\)", page)
for want in ("../README.md#set-up-from-zero", "gallery.md"):
    ok(f"the page links to {want}", want in targets, targets)
for t in sorted({t for t in targets if not re.match(r"[a-z]+:", t)}):
    path, _, frag = t.partition("#")
    dest = os.path.normpath(os.path.join("docs", path))
    ok(f"{t}: the file is in the tree", os.path.isfile(dest), dest)
    if frag:
        slugs = {re.sub(r"[^\w\- ]", "", h.strip().lower()).replace(" ", "-")
                 for h in re.findall(r"^#{1,6} +(.+?) *$", read(dest), re.M)}
        ok(f"{t}: the heading is there", frag in slugs, sorted(slugs))

print("== the README's foot")
readme = read("README.md")
head, sep, foot = readme.partition("\n## License\n")
ok("the tile is nowhere before the License heading, the badge row included", sep and "built-with-imagegen" not in head)
ok("after the licence line, in picture form, with hosted tiles, linking to the page", re.search(
    r'MIT\. By [^\n]*\n\n<p>\s*<a href="docs/built-with\.md">\s*<picture>\s*'
    r'<source media="\(prefers-color-scheme: dark\)" srcset="https://jerryboonstra\.com/readme/imagegen/built-with-imagegen-dark-v1\.svg">\s*'
    rf'<img src="https://jerryboonstra\.com/readme/imagegen/built-with-imagegen-light-v1\.svg" alt="{NAME}" width="\d+" height="48">', foot), foot)

print(f"{passed} passed, {failed} failed")
sys.exit(1 if failed else 0)
PY
