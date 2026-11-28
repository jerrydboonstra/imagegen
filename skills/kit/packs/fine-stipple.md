# fine-stipple

Default palette: 1

Style: fine stipple. Dots alone do the light and shade, lit from the upper left, on an off-white ground.

Fill `<SUBJECT>`, `<TITLE>` and `<COLOURS>` (the palette's hex values) in each prompt. The ground is off-white: the palette's lightest colour when that is near white, else #F7F6F1.

## Logo (1024x1024)

A square 1:1 logo: <SUBJECT>, one bold shape filling about three quarters of the frame, centred, on a plain off-white ground. Fine stipple style: all light and shade made of small dots, lit from the upper left, dense in shadow and sparse in light. Colours only from <COLOURS>, the subject mostly in a dark one. A strong, simple silhouette. No gradients, no outlines, no text.

## Favicon (48 px and 32 px)

Not generated: `kit.py favicons` scales it down from the logo and makes its mark lighter or darker if it comes out faint, while its background stays as faint as it was. The logo prompt's one bold shape and dark colour on the off-white ground are what keep it readable.

## Social card (1280x640)

A wide 2:1 social card on a plain off-white ground: <SUBJECT> in fine stipple on the left, lit from the upper left, and the words "<TITLE>", letter for letter, set large and plain on the right in the darkest colour. Colours only from <COLOURS>. Wide margins: keep everything inside the middle 80% of the frame. No other text.

## README banner (1280x320)

A very wide 4:1 banner on a plain off-white ground: a small <SUBJECT> in fine stipple, lit from the upper left, beside the words "<TITLE>", letter for letter, in the darkest colour. Colours only from <COLOURS>. Keep everything inside the middle horizontal band, no taller than half the frame, since the top and bottom may be cropped. No other text.
