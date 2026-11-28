# type-card

Default palette: 1

Style: type card. Every letter is real type, set by `kit.py card`. The model never draws text for this pack.

The ground is the palette's darkest colour and the text is its lightest (palette 1: ground #003049, text #FDF0D5). Fill `<SUBJECT>`, `<GROUND>` and `<COLOURS>` (the palette's hex values) in each prompt.

## Logo (1024x1024)

Not generated: the title's initial, set by `kit.py card` on a plain square of the ground colour.

## Favicon (48 px and 32 px)

Not generated: `kit.py favicons` scales it down from the logo and makes its mark lighter or darker if it comes out faint, while its background stays as faint as it was. One large letter is what keeps it readable.

## Social card (1280x640)

Generate the background only, then set the title and subtitle on it with `kit.py card`:

A wide 2:1 background on a flat ground <GROUND>: a few quiet, simple shapes hinting at <SUBJECT>, only near the left and right edges, each side's shapes within the outer eighth of the width, in colours from <COLOURS>. The middle three quarters of the width is plain flat <GROUND>, left empty for type added later. Absolutely no text, letters, numbers or symbols anywhere.

## README banner (1280x320)

Generate the background only, then set the title and subtitle on it with `kit.py card`:

A very wide 4:1 background on a flat ground <GROUND>: a few quiet, simple shapes hinting at <SUBJECT>, only at the far left and right ends, each end's shapes within the outer eighth of the width, in colours from <COLOURS>. The middle three quarters of the width is plain flat <GROUND>, left empty for type added later. Absolutely no text, letters, numbers or symbols anywhere.
