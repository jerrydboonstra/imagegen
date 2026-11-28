# imagegen gallery

Ten brand kits, two in each of the five `/imagegen:kit` styles. Each kit came from one run: a logo, two favicons, a social card and a README banner, with the command that made it.

Every logo, social card and banner has its recipe folded under it: the prompt word for word, the Codex CLI version that ran it, and the finishing steps. The favicons share the logo's recipe. The kit names are made up.

Styles: [fine-stipple](#fine-stipple) · [night-pointillist](#night-pointillist) · [silk-and-script](#silk-and-script) · [drop-cloth-splatter](#drop-cloth-splatter) · [type-card](#type-card)

## fine-stipple

Dots alone do the light and shade, lit from the upper left, on an off-white ground.

### Marrowfen

`/imagegen:kit fine-stipple --palette 1 --title Marrowfen`

<img src="gallery/fine-stipple-marrowfen-logo.webp" alt="Marrowfen logo in the fine-stipple style: a grey heron standing on cream." width="256">

<details>
<summary>Recipe: logo</summary>

- image: logo.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A square 1:1 logo: a heron standing, one bold shape filling about three quarters of the frame, centred, on a plain off-white ground #FDF0D5. Fine stipple style: all light and shade made of small dots, lit from the upper left, dense in shadow and sparse in light. Colours only from #780000, #C1121F, #003049, #FDF0D5, #669BBC, the subject mostly in a dark one. A strong, simple silhouette. No gradients, no outlines, no text. Save it as ./logo.png. Save the generated image as it is: no resizing, cropping or recolouring. Reply with the file path only.

**Finishing**

- `kit fit logo-generated.png logo.png 1024x1024`
- `kit favicons logo.png .`
- `magick logo.png -resize 512x512 -quality 82 fine-stipple-marrowfen-logo.webp`
- `cp favicon-48.png fine-stipple-marrowfen-favicon-48.png`
- `cp favicon-32.png fine-stipple-marrowfen-favicon-32.png`
- `magick fine-stipple-marrowfen-favicon-48.png -filter point -resize 1800% fine-stipple-marrowfen-favicon-48-x3.png`
- `magick fine-stipple-marrowfen-favicon-32.png -filter point -resize 1800% fine-stipple-marrowfen-favicon-32-x3.png`

**Favicons**

- favicon-48.png and favicon-32.png: scaled down from logo.png with `kit.py favicons`, which makes a faint icon's mark lighter or darker, while its background stays as faint as it was.
- Favicon lift: none needed, both icons were clear enough.
- Favicon check: pass 48 px 0.187, 32 px 0.180

</details>

Favicons at actual size, 48 and 32 px:

<img src="gallery/fine-stipple-marrowfen-favicon-48.png" alt="Marrowfen favicon at 48 px: a grey heron standing, scaled down from the logo." width="48"> <img src="gallery/fine-stipple-marrowfen-favicon-32.png" alt="Marrowfen favicon at 32 px: a grey heron standing, scaled down from the logo." width="32">

The same two at three times their size, with sharp square pixels:

<img src="gallery/fine-stipple-marrowfen-favicon-48-x3.png" alt="Marrowfen favicon at 48 px, shown three times larger." width="144"> <img src="gallery/fine-stipple-marrowfen-favicon-32-x3.png" alt="Marrowfen favicon at 32 px, shown three times larger." width="96">

Their recipe is the logo's: see its Favicons part.

<img src="gallery/fine-stipple-marrowfen-social-card.webp" alt="Marrowfen social card in the fine-stipple style, 1280x640: the wordmark Marrowfen on cream." width="640">

<details>
<summary>Recipe: social card</summary>

- image: social-card.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A wide 2:1 social card on a plain off-white ground #FDF0D5: a heron standing in fine stipple on the left, lit from the upper left, and the words "Marrowfen", letter for letter, set large and plain on the right in the darkest colour. Colours only from #780000, #C1121F, #003049, #FDF0D5, #669BBC. Wide margins: keep everything inside the middle 80% of the frame. No other text. Save it as ./social-card.png. Save the generated image as it is: no resizing, cropping or recolouring. Reply with the file path only.

**Finishing**

- `kit fit social-card-generated.png social-card.png 1280x640`
- `magick social-card.png -quality 78 fine-stipple-marrowfen-social-card.webp`

</details>

<img src="gallery/fine-stipple-marrowfen-banner.webp" alt="Marrowfen README banner in the fine-stipple style, 1280x320: the wordmark Marrowfen on cream." width="640">

<details>
<summary>Recipe: README banner</summary>

- image: banner.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A very wide 4:1 banner on a plain off-white ground #FDF0D5: a small a heron standing in fine stipple, lit from the upper left, beside the words "Marrowfen", letter for letter, in the darkest colour. Colours only from #780000, #C1121F, #003049, #FDF0D5, #669BBC. Keep everything inside the middle horizontal band, no taller than half the frame, since the top and bottom may be cropped. No other text. Save it as ./banner.png. Save the generated image as it is: no resizing, cropping or recolouring. Reply with the file path only.

**Finishing**

- `kit fit banner-generated.png banner.png 1280x320`
- `magick banner.png -quality 80 fine-stipple-marrowfen-banner.webp`

</details>

### Quillbarrow

`/imagegen:kit fine-stipple --palette 5 --title Quillbarrow`

<img src="gallery/fine-stipple-quillbarrow-logo.webp" alt="Quillbarrow logo in the fine-stipple style: a hedgehog curled up asleep on cream." width="256">

<details>
<summary>Recipe: logo</summary>

- image: logo.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A square 1:1 logo: a curled hedgehog, one bold shape filling about three quarters of the frame, centred, on a plain off-white ground #FEFAE0. Fine stipple style: all light and shade made of small dots, lit from the upper left, dense in shadow and sparse in light. Colours only from #606C38, #283618, #DDA15E, #FEFAE0, #BC6C25, the subject mostly in a dark one. A strong, simple silhouette. No gradients, no outlines, no text. Save it as ./logo.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit logo-generated.png logo.png 1024x1024`
- `kit favicons logo.png .`
- `magick logo.png -resize 512x512 -quality 82 fine-stipple-quillbarrow-logo.webp`
- `cp favicon-48.png fine-stipple-quillbarrow-favicon-48.png`
- `cp favicon-32.png fine-stipple-quillbarrow-favicon-32.png`
- `magick fine-stipple-quillbarrow-favicon-48.png -filter point -resize 1800% fine-stipple-quillbarrow-favicon-48-x3.png`
- `magick fine-stipple-quillbarrow-favicon-32.png -filter point -resize 1800% fine-stipple-quillbarrow-favicon-32-x3.png`

**Favicons**

- favicon-48.png and favicon-32.png: scaled down from logo.png with `kit.py favicons`, which makes a faint icon's mark lighter or darker, while its background stays as faint as it was.
- Favicon lift: none needed, both icons were clear enough.
- Favicon check: pass 48 px 0.332, 32 px 0.328

</details>

Favicons at actual size, 48 and 32 px:

<img src="gallery/fine-stipple-quillbarrow-favicon-48.png" alt="Quillbarrow favicon at 48 px: a hedgehog curled up asleep, scaled down from the logo." width="48"> <img src="gallery/fine-stipple-quillbarrow-favicon-32.png" alt="Quillbarrow favicon at 32 px: a hedgehog curled up asleep, scaled down from the logo." width="32">

The same two at three times their size, with sharp square pixels:

<img src="gallery/fine-stipple-quillbarrow-favicon-48-x3.png" alt="Quillbarrow favicon at 48 px, shown three times larger." width="144"> <img src="gallery/fine-stipple-quillbarrow-favicon-32-x3.png" alt="Quillbarrow favicon at 32 px, shown three times larger." width="96">

Their recipe is the logo's: see its Favicons part.

<img src="gallery/fine-stipple-quillbarrow-social-card.webp" alt="Quillbarrow social card in the fine-stipple style, 1280x640: the wordmark Quillbarrow on cream." width="640">

<details>
<summary>Recipe: social card</summary>

- image: social-card.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A wide 2:1 social card on a plain off-white ground #FEFAE0: a curled hedgehog in fine stipple on the left, lit from the upper left, and the words "Quillbarrow", letter for letter, set large and plain on the right in the darkest colour. Colours only from #606C38, #283618, #DDA15E, #FEFAE0, #BC6C25. Wide margins: keep everything inside the middle 80% of the frame. No other text. Save it as ./social-card.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit social-card-generated.png social-card.png 1280x640`
- `magick social-card.png -quality 78 fine-stipple-quillbarrow-social-card.webp`

</details>

<img src="gallery/fine-stipple-quillbarrow-banner.webp" alt="Quillbarrow README banner in the fine-stipple style, 1280x320: the wordmark Quillbarrow on cream." width="640">

<details>
<summary>Recipe: README banner</summary>

- image: banner.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A very wide 4:1 banner on a plain off-white ground #FEFAE0: a small curled hedgehog in fine stipple, lit from the upper left, beside the words "Quillbarrow", letter for letter, in the darkest colour. Colours only from #606C38, #283618, #DDA15E, #FEFAE0, #BC6C25. Keep everything inside the middle horizontal band, no taller than half the frame, since the top and bottom may be cropped. No other text. Save it as ./banner.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit banner-generated.png banner.png 1280x320`
- `magick banner.png -quality 80 fine-stipple-quillbarrow-banner.webp`

</details>

## night-pointillist

Two colours of dots, amber and slate, on charcoal.

### Lanternmoth

`/imagegen:kit night-pointillist --palette 6 --title Lanternmoth`

<img src="gallery/night-pointillist-lanternmoth-logo.webp" alt="Lanternmoth logo in the night-pointillist style: a moth with open wings on charcoal." width="256">

<details>
<summary>Recipe: logo</summary>

- image: logo.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A square 1:1 logo: a moth with open wings, one bold shape filling about three quarters of the frame, centred, on a flat charcoal ground #22223B. Night pointillist style: the shape is built only from dots in two colours, amber #DDA15E for the lit parts and slate #9A8C98 for the rest. A strong, simple silhouette, bright against the ground. No other colours, no gradients, no outlines, no text. Save it as ./logo.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit logo-generated.png logo.png 1024x1024`
- `kit favicons logo.png .`
- `magick logo.png -resize 512x512 -quality 82 night-pointillist-lanternmoth-logo.webp`
- `cp favicon-48.png night-pointillist-lanternmoth-favicon-48.png`
- `cp favicon-32.png night-pointillist-lanternmoth-favicon-32.png`
- `magick night-pointillist-lanternmoth-favicon-48.png -filter point -resize 1800% night-pointillist-lanternmoth-favicon-48-x3.png`
- `magick night-pointillist-lanternmoth-favicon-32.png -filter point -resize 1800% night-pointillist-lanternmoth-favicon-32-x3.png`

**Favicons**

- favicon-48.png and favicon-32.png: scaled down from logo.png with `kit.py favicons`, which makes a faint icon's mark lighter or darker, while its background stays as faint as it was.
- Favicon lift: mark lifted, 48 px from 0.119; 32 px from 0.114.
- Favicon check: pass 48 px 0.173, 32 px 0.171

</details>

Favicons at actual size, 48 and 32 px:

<img src="gallery/night-pointillist-lanternmoth-favicon-48.png" alt="Lanternmoth favicon at 48 px: a moth with open wings, scaled down from the logo." width="48"> <img src="gallery/night-pointillist-lanternmoth-favicon-32.png" alt="Lanternmoth favicon at 32 px: a moth with open wings, scaled down from the logo." width="32">

The same two at three times their size, with sharp square pixels:

<img src="gallery/night-pointillist-lanternmoth-favicon-48-x3.png" alt="Lanternmoth favicon at 48 px, shown three times larger." width="144"> <img src="gallery/night-pointillist-lanternmoth-favicon-32-x3.png" alt="Lanternmoth favicon at 32 px, shown three times larger." width="96">

Their recipe is the logo's: see its Favicons part.

<img src="gallery/night-pointillist-lanternmoth-social-card.webp" alt="Lanternmoth social card in the night-pointillist style, 1280x640: the wordmark Lanternmoth on charcoal." width="640">

<details>
<summary>Recipe: social card</summary>

- image: social-card.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A wide 2:1 social card on a flat charcoal ground #22223B: a moth with open wings in pointillist dots of amber #DDA15E and slate #9A8C98 on the left, and the words "Lanternmoth", letter for letter, set large and plain on the right in amber. No other colours. Wide margins: keep everything inside the middle 80% of the frame. No other text. Save it as ./social-card.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit social-card-generated.png social-card.png 1280x640`
- `magick social-card.png -quality 78 night-pointillist-lanternmoth-social-card.webp`

</details>

<img src="gallery/night-pointillist-lanternmoth-banner.webp" alt="Lanternmoth README banner in the night-pointillist style, 1280x320: the wordmark Lanternmoth on charcoal." width="640">

<details>
<summary>Recipe: README banner</summary>

- image: banner.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A very wide 4:1 banner on a flat charcoal ground #22223B: a small moth with open wings in pointillist dots of amber #DDA15E and slate #9A8C98, beside the words "Lanternmoth", letter for letter, in amber. No other colours. Keep everything inside the middle horizontal band, no taller than half the frame, since the top and bottom may be cropped. No other text. Save it as ./banner.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit banner-generated.png banner.png 1280x320`
- `magick banner.png -quality 80 night-pointillist-lanternmoth-banner.webp`

</details>

### Tidewren

`/imagegen:kit night-pointillist --palette 7 --title Tidewren`

<img src="gallery/night-pointillist-tidewren-logo.webp" alt="Tidewren logo in the night-pointillist style: a lighthouse on a rock, its beams lit on charcoal." width="256">

<details>
<summary>Recipe: logo</summary>

- image: logo.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A square 1:1 logo: a lighthouse on a rock, one bold shape filling about three quarters of the frame, centred, on a flat charcoal ground #262626. Night pointillist style: the shape is built only from dots in two colours, amber #DDA15E for the lit parts and slate #A3B18A for the rest. A strong, simple silhouette, bright against the ground. No other colours, no gradients, no outlines, no text. Save it as ./logo.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit logo-generated.png logo.png 1024x1024`
- `kit favicons logo.png .`
- `magick logo.png -resize 512x512 -quality 82 night-pointillist-tidewren-logo.webp`
- `cp favicon-48.png night-pointillist-tidewren-favicon-48.png`
- `cp favicon-32.png night-pointillist-tidewren-favicon-32.png`
- `magick night-pointillist-tidewren-favicon-48.png -filter point -resize 1800% night-pointillist-tidewren-favicon-48-x3.png`
- `magick night-pointillist-tidewren-favicon-32.png -filter point -resize 1800% night-pointillist-tidewren-favicon-32-x3.png`

**Favicons**

- favicon-48.png and favicon-32.png: scaled down from logo.png with `kit.py favicons`, which makes a faint icon's mark lighter or darker, while its background stays as faint as it was.
- Favicon lift: mark lifted, 48 px from 0.110; 32 px from 0.107.
- Favicon check: pass 48 px 0.171, 32 px 0.171

</details>

Favicons at actual size, 48 and 32 px:

<img src="gallery/night-pointillist-tidewren-favicon-48.png" alt="Tidewren favicon at 48 px: a lighthouse on a rock, its beams lit, scaled down from the logo." width="48"> <img src="gallery/night-pointillist-tidewren-favicon-32.png" alt="Tidewren favicon at 32 px: a lighthouse on a rock, its beams lit, scaled down from the logo." width="32">

The same two at three times their size, with sharp square pixels:

<img src="gallery/night-pointillist-tidewren-favicon-48-x3.png" alt="Tidewren favicon at 48 px, shown three times larger." width="144"> <img src="gallery/night-pointillist-tidewren-favicon-32-x3.png" alt="Tidewren favicon at 32 px, shown three times larger." width="96">

Their recipe is the logo's: see its Favicons part.

<img src="gallery/night-pointillist-tidewren-social-card.webp" alt="Tidewren social card in the night-pointillist style, 1280x640: the wordmark Tidewren on charcoal." width="640">

<details>
<summary>Recipe: social card</summary>

- image: social-card.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A wide 2:1 social card on a flat charcoal ground #262626: a lighthouse on a rock in pointillist dots of amber #DDA15E and slate #A3B18A on the left, and the words "Tidewren", letter for letter, set large and plain on the right in amber. No other colours. Wide margins: keep everything inside the middle 80% of the frame. No other text. Save it as ./social-card.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit social-card-generated.png social-card.png 1280x640`
- `magick social-card.png -quality 78 night-pointillist-tidewren-social-card.webp`

</details>

<img src="gallery/night-pointillist-tidewren-banner.webp" alt="Tidewren README banner in the night-pointillist style, 1280x320: the wordmark Tidewren on charcoal." width="640">

<details>
<summary>Recipe: README banner</summary>

- image: banner.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A very wide 4:1 banner on a flat charcoal ground #262626: a small lighthouse on a rock in pointillist dots of amber #DDA15E and slate #A3B18A, beside the words "Tidewren", letter for letter, in amber. No other colours. Keep everything inside the middle horizontal band, no taller than half the frame, since the top and bottom may be cropped. No other text. Save it as ./banner.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit banner-generated.png banner.png 1280x320`
- `magick banner.png -quality 80 night-pointillist-tidewren-banner.webp`

</details>

## silk-and-script

Paisley on silk, with a gold script wordmark.

### Velmora

`/imagegen:kit silk-and-script --palette 3 --title Velmora`

<img src="gallery/silk-and-script-velmora-logo.webp" alt="Velmora logo in the silk-and-script style: a paisley with a gold script V on deep red silk." width="256">

<details>
<summary>Recipe: logo</summary>

- image: logo.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A square 1:1 logo: one large paisley shape, its inner pattern suggesting bergamot leaves and fruit, on a flat silk ground, with the single letter "V" in large flowing gold (#BB9457) script across it. Silk and script style: the soft sheen of printed silk, colours only from #6F1D1B, #BB9457, #99582A, #432818, #FFE6A7 plus the gold #BB9457. The paisley fills about three quarters of the frame and contrasts strongly with the ground. Bold enough to read when tiny. No other text. Save it as ./logo.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit logo-generated.png logo.png 1024x1024`
- `kit favicons logo.png .`
- `magick logo.png -resize 512x512 -quality 82 silk-and-script-velmora-logo.webp`
- `cp favicon-48.png silk-and-script-velmora-favicon-48.png`
- `cp favicon-32.png silk-and-script-velmora-favicon-32.png`
- `magick silk-and-script-velmora-favicon-48.png -filter point -resize 1800% silk-and-script-velmora-favicon-48-x3.png`
- `magick silk-and-script-velmora-favicon-32.png -filter point -resize 1800% silk-and-script-velmora-favicon-32-x3.png`

**Favicons**

- favicon-48.png and favicon-32.png: scaled down from logo.png with `kit.py favicons`, which makes a faint icon's mark lighter or darker, while its background stays as faint as it was.
- Favicon lift: none needed, both icons were clear enough.
- Favicon check: pass 48 px 0.221, 32 px 0.195

</details>

Favicons at actual size, 48 and 32 px:

<img src="gallery/silk-and-script-velmora-favicon-48.png" alt="Velmora favicon at 48 px: a paisley with a gold script V, scaled down from the logo." width="48"> <img src="gallery/silk-and-script-velmora-favicon-32.png" alt="Velmora favicon at 32 px: a paisley with a gold script V, scaled down from the logo." width="32">

The same two at three times their size, with sharp square pixels:

<img src="gallery/silk-and-script-velmora-favicon-48-x3.png" alt="Velmora favicon at 48 px, shown three times larger." width="144"> <img src="gallery/silk-and-script-velmora-favicon-32-x3.png" alt="Velmora favicon at 32 px, shown three times larger." width="96">

Their recipe is the logo's: see its Favicons part.

<img src="gallery/silk-and-script-velmora-social-card.webp" alt="Velmora social card in the silk-and-script style, 1280x640: the wordmark Velmora on deep red silk." width="640">

<details>
<summary>Recipe: social card</summary>

- image: social-card.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A wide 2:1 social card: a paisley silk pattern in colours from #6F1D1B, #BB9457, #99582A, #432818, #FFE6A7, quieter behind the middle, with the wordmark "Velmora", letter for letter, in large flowing gold (#BB9457) script across the centre. Wide margins: keep the wordmark inside the middle 80% of the frame. No other text. Save it as ./social-card.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit social-card-generated.png social-card.png 1280x640`
- `magick social-card.png -quality 78 silk-and-script-velmora-social-card.webp`

</details>

<img src="gallery/silk-and-script-velmora-banner.webp" alt="Velmora README banner in the silk-and-script style, 1280x320: the wordmark Velmora on deep red silk." width="640">

<details>
<summary>Recipe: README banner</summary>

- image: banner.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A very wide 4:1 banner: a paisley silk pattern in colours from #6F1D1B, #BB9457, #99582A, #432818, #FFE6A7, quieter behind the middle, with the wordmark "Velmora", letter for letter, in flowing gold (#BB9457) script. Keep the wordmark inside the middle horizontal band, no taller than half the frame, since the top and bottom may be cropped. No other text. Save it as ./banner.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit banner-generated.png banner.png 1280x320`
- `magick banner.png -quality 80 silk-and-script-velmora-banner.webp`

</details>

### Orrisford

`/imagegen:kit silk-and-script --palette 4 --title Orrisford`

<img src="gallery/silk-and-script-orrisford-logo.webp" alt="Orrisford logo in the silk-and-script style: a pale paisley with a gold script O on lilac silk." width="256">

<details>
<summary>Recipe: logo</summary>

- image: logo.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A square 1:1 logo: one large paisley shape, its inner pattern suggesting a scallop shell, on a flat silk ground, with the single letter "O" in large flowing gold (#BB9457) script across it. Silk and script style: the soft sheen of printed silk, colours only from #CDB4DB, #FFC8DD, #BDE0FE, #FFAFCC, #A2D2FF plus the gold #BB9457. The paisley fills about three quarters of the frame and contrasts strongly with the ground. Bold enough to read when tiny. No other text. Save it as ./logo.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit logo-generated.png logo.png 1024x1024`
- `kit favicons logo.png .`
- `magick logo.png -resize 512x512 -quality 82 silk-and-script-orrisford-logo.webp`
- `cp favicon-48.png silk-and-script-orrisford-favicon-48.png`
- `cp favicon-32.png silk-and-script-orrisford-favicon-32.png`
- `magick silk-and-script-orrisford-favicon-48.png -filter point -resize 1800% silk-and-script-orrisford-favicon-48-x3.png`
- `magick silk-and-script-orrisford-favicon-32.png -filter point -resize 1800% silk-and-script-orrisford-favicon-32-x3.png`

**Favicons**

- favicon-48.png and favicon-32.png: scaled down from logo.png with `kit.py favicons`, which makes a faint icon's mark lighter or darker, while its background stays as faint as it was.
- Favicon lift: mark lifted, 48 px from 0.079; 32 px from 0.074.
- Favicon check: pass 48 px 0.170, 32 px 0.170

</details>

Favicons at actual size, 48 and 32 px:

<img src="gallery/silk-and-script-orrisford-favicon-48.png" alt="Orrisford favicon at 48 px: a pale paisley with a gold script O, scaled down from the logo." width="48"> <img src="gallery/silk-and-script-orrisford-favicon-32.png" alt="Orrisford favicon at 32 px: a pale paisley with a gold script O, scaled down from the logo." width="32">

The same two at three times their size, with sharp square pixels:

<img src="gallery/silk-and-script-orrisford-favicon-48-x3.png" alt="Orrisford favicon at 48 px, shown three times larger." width="144"> <img src="gallery/silk-and-script-orrisford-favicon-32-x3.png" alt="Orrisford favicon at 32 px, shown three times larger." width="96">

Their recipe is the logo's: see its Favicons part.

<img src="gallery/silk-and-script-orrisford-social-card.webp" alt="Orrisford social card in the silk-and-script style, 1280x640: the wordmark Orrisford on lilac silk." width="640">

<details>
<summary>Recipe: social card</summary>

- image: social-card.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A wide 2:1 social card: a paisley silk pattern in colours from #CDB4DB, #FFC8DD, #BDE0FE, #FFAFCC, #A2D2FF, quieter behind the middle, with the wordmark "Orrisford", letter for letter, in large flowing gold (#BB9457) script across the centre. Wide margins: keep the wordmark inside the middle 80% of the frame. No other text. Save it as ./social-card.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit social-card-generated.png social-card.png 1280x640`
- `magick social-card.png -quality 78 silk-and-script-orrisford-social-card.webp`

</details>

<img src="gallery/silk-and-script-orrisford-banner.webp" alt="Orrisford README banner in the silk-and-script style, 1280x320: the wordmark Orrisford on lilac silk." width="640">

<details>
<summary>Recipe: README banner</summary>

- image: banner.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A very wide 4:1 banner: a paisley silk pattern in colours from #CDB4DB, #FFC8DD, #BDE0FE, #FFAFCC, #A2D2FF, quieter behind the middle, with the wordmark "Orrisford", letter for letter, in flowing gold (#BB9457) script. Keep the wordmark inside the middle horizontal band, no taller than half the frame, since the top and bottom may be cropped. No other text. Save it as ./banner.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit banner-generated.png banner.png 1280x320`
- `magick banner.png -quality 80 silk-and-script-orrisford-banner.webp`

</details>

## drop-cloth-splatter

Flat paint splats in the palette's colours, as on a painter's drop cloth.

### Kettlepop

`/imagegen:kit drop-cloth-splatter --palette 3 --title Kettlepop`

<img src="gallery/drop-cloth-splatter-kettlepop-logo.webp" alt="Kettlepop logo in the drop-cloth-splatter style: a brown kettle among paint splats on pale yellow." width="256">

<details>
<summary>Recipe: logo</summary>

- image: logo.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A square 1:1 logo: a whistling kettle as one bold, simple shape in the darkest colour, centred and filling about two thirds of the frame, with flat paint-splat marks around and behind it, on a plain ground in the lightest colour. Drop-cloth splatter style: flat marks with crisp edges, colours only from #6F1D1B, #BB9457, #99582A, #432818, #FFE6A7. Keep the splats clear of the shape's silhouette. No gradients, no drips with shading, no text. Save it as ./logo.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit logo-generated.png logo.png 1024x1024`
- `kit favicons logo.png .`
- `magick logo.png -resize 512x512 -quality 82 drop-cloth-splatter-kettlepop-logo.webp`
- `cp favicon-48.png drop-cloth-splatter-kettlepop-favicon-48.png`
- `cp favicon-32.png drop-cloth-splatter-kettlepop-favicon-32.png`
- `magick drop-cloth-splatter-kettlepop-favicon-48.png -filter point -resize 1800% drop-cloth-splatter-kettlepop-favicon-48-x3.png`
- `magick drop-cloth-splatter-kettlepop-favicon-32.png -filter point -resize 1800% drop-cloth-splatter-kettlepop-favicon-32-x3.png`

**Favicons**

- favicon-48.png and favicon-32.png: scaled down from logo.png with `kit.py favicons`, which makes a faint icon's mark lighter or darker, while its background stays as faint as it was.
- Favicon lift: none needed, both icons were clear enough.
- Favicon check: pass 48 px 0.314, 32 px 0.304

</details>

Favicons at actual size, 48 and 32 px:

<img src="gallery/drop-cloth-splatter-kettlepop-favicon-48.png" alt="Kettlepop favicon at 48 px: a brown kettle among paint splats, scaled down from the logo." width="48"> <img src="gallery/drop-cloth-splatter-kettlepop-favicon-32.png" alt="Kettlepop favicon at 32 px: a brown kettle among paint splats, scaled down from the logo." width="32">

The same two at three times their size, with sharp square pixels:

<img src="gallery/drop-cloth-splatter-kettlepop-favicon-48-x3.png" alt="Kettlepop favicon at 48 px, shown three times larger." width="144"> <img src="gallery/drop-cloth-splatter-kettlepop-favicon-32-x3.png" alt="Kettlepop favicon at 32 px, shown three times larger." width="96">

Their recipe is the logo's: see its Favicons part.

<img src="gallery/drop-cloth-splatter-kettlepop-social-card.webp" alt="Kettlepop social card in the drop-cloth-splatter style, 1280x640: the wordmark Kettlepop on pale yellow." width="640">

<details>
<summary>Recipe: social card</summary>

- image: social-card.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A wide 2:1 social card on a plain ground in the lightest colour: flat paint-splat marks in colours from #6F1D1B, #BB9457, #99582A, #432818, #FFE6A7 gathered toward the edges and corners, a whistling kettle as one bold dark shape on the left, and the words "Kettlepop", letter for letter, set large and plain on the right in the darkest colour, on clear ground. Wide margins: keep the shape and the words inside the middle 80% of the frame. No other text. Save it as ./social-card.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit social-card-generated.png social-card.png 1280x640`
- `magick social-card.png -quality 78 drop-cloth-splatter-kettlepop-social-card.webp`

</details>

<img src="gallery/drop-cloth-splatter-kettlepop-banner.webp" alt="Kettlepop README banner in the drop-cloth-splatter style, 1280x320: the wordmark Kettlepop on pale yellow." width="640">

<details>
<summary>Recipe: README banner</summary>

- image: banner.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A very wide 4:1 banner on a plain ground in the lightest colour: flat paint-splat marks in colours from #6F1D1B, #BB9457, #99582A, #432818, #FFE6A7 toward the two ends, and the words "Kettlepop", letter for letter, in the darkest colour on clear ground in the middle. Keep the words inside the middle horizontal band, no taller than half the frame, since the top and bottom may be cropped. No other text. Save it as ./banner.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit banner-generated.png banner.png 1280x320`
- `magick banner.png -quality 80 drop-cloth-splatter-kettlepop-banner.webp`

</details>

### Daubery

`/imagegen:kit drop-cloth-splatter --palette 2 --title Daubery`

<img src="gallery/drop-cloth-splatter-daubery-logo.webp" alt="Daubery logo in the drop-cloth-splatter style: a green paintbrush among paint splats on off-white." width="256">

<details>
<summary>Recipe: logo</summary>

- image: logo.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A square 1:1 logo: a paintbrush as one bold, simple shape in the darkest colour, centred and filling about two thirds of the frame, with flat paint-splat marks around and behind it, on a plain ground in the lightest colour. Drop-cloth splatter style: flat marks with crisp edges, colours only from #386641, #6A994E, #F2E8CF, #A7C957, #BC4749. Keep the splats clear of the shape's silhouette. No gradients, no drips with shading, no text. Save it as ./logo.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit logo-generated.png logo.png 1024x1024`
- `kit favicons logo.png .`
- `magick logo.png -resize 512x512 -quality 82 drop-cloth-splatter-daubery-logo.webp`
- `cp favicon-48.png drop-cloth-splatter-daubery-favicon-48.png`
- `cp favicon-32.png drop-cloth-splatter-daubery-favicon-32.png`
- `magick drop-cloth-splatter-daubery-favicon-48.png -filter point -resize 1800% drop-cloth-splatter-daubery-favicon-48-x3.png`
- `magick drop-cloth-splatter-daubery-favicon-32.png -filter point -resize 1800% drop-cloth-splatter-daubery-favicon-32-x3.png`

**Favicons**

- favicon-48.png and favicon-32.png: scaled down from logo.png with `kit.py favicons`, which makes a faint icon's mark lighter or darker, while its background stays as faint as it was.
- Favicon lift: none needed, both icons were clear enough.
- Favicon check: pass 48 px 0.234, 32 px 0.227

</details>

Favicons at actual size, 48 and 32 px:

<img src="gallery/drop-cloth-splatter-daubery-favicon-48.png" alt="Daubery favicon at 48 px: a green paintbrush among paint splats, scaled down from the logo." width="48"> <img src="gallery/drop-cloth-splatter-daubery-favicon-32.png" alt="Daubery favicon at 32 px: a green paintbrush among paint splats, scaled down from the logo." width="32">

The same two at three times their size, with sharp square pixels:

<img src="gallery/drop-cloth-splatter-daubery-favicon-48-x3.png" alt="Daubery favicon at 48 px, shown three times larger." width="144"> <img src="gallery/drop-cloth-splatter-daubery-favicon-32-x3.png" alt="Daubery favicon at 32 px, shown three times larger." width="96">

Their recipe is the logo's: see its Favicons part.

<img src="gallery/drop-cloth-splatter-daubery-social-card.webp" alt="Daubery social card in the drop-cloth-splatter style, 1280x640: the wordmark Daubery on off-white." width="640">

<details>
<summary>Recipe: social card</summary>

- image: social-card.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A wide 2:1 social card on a plain ground in the lightest colour: flat paint-splat marks in colours from #386641, #6A994E, #F2E8CF, #A7C957, #BC4749 gathered toward the edges and corners, a paintbrush as one bold dark shape on the left, and the words "Daubery", letter for letter, set large and plain on the right in the darkest colour, on clear ground. Wide margins: keep the shape and the words inside the middle 80% of the frame. No other text. Save it as ./social-card.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit social-card-generated.png social-card.png 1280x640`
- `magick social-card.png -quality 78 drop-cloth-splatter-daubery-social-card.webp`

</details>

<img src="gallery/drop-cloth-splatter-daubery-banner.webp" alt="Daubery README banner in the drop-cloth-splatter style, 1280x320: the wordmark Daubery on off-white." width="640">

<details>
<summary>Recipe: README banner</summary>

- image: banner.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A very wide 4:1 banner on a plain ground in the lightest colour: flat paint-splat marks in colours from #386641, #6A994E, #F2E8CF, #A7C957, #BC4749 toward the two ends, and the words "Daubery", letter for letter, in the darkest colour on clear ground in the middle. Keep the words inside the middle horizontal band, no taller than half the frame, since the top and bottom may be cropped. No other text. Save it as ./banner.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit banner-generated.png banner.png 1280x320`
- `magick banner.png -quality 80 drop-cloth-splatter-daubery-banner.webp`

</details>

## type-card

Every letter is real type, set by `kit.py card` with a font on your computer; the model draws no text.

### Cobblewick

`/imagegen:kit type-card --palette 5 --title Cobblewick --subtitle 'Small tools for slow mornings'`

<img src="gallery/type-card-cobblewick-logo.webp" alt="Cobblewick logo in the type-card style: a cream capital C on dark green." width="256">

<details>
<summary>Recipe: logo</summary>

- image: logo.png
- kind: type set
- made: 2026-11-26
- parent: none
- inputs: none

**Prompt**

none: set by kit.py

**Finishing**

- `kit card ground.png logo.png --title C --color '#FEFAE0'`
- `kit favicons logo.png .`
- `magick logo.png -resize 512x512 -quality 82 type-card-cobblewick-logo.webp`
- `cp favicon-48.png type-card-cobblewick-favicon-48.png`
- `cp favicon-32.png type-card-cobblewick-favicon-32.png`
- `magick type-card-cobblewick-favicon-48.png -filter point -resize 1800% type-card-cobblewick-favicon-48-x3.png`
- `magick type-card-cobblewick-favicon-32.png -filter point -resize 1800% type-card-cobblewick-favicon-32-x3.png`

**Favicons**

- favicon-48.png and favicon-32.png: scaled down from logo.png with `kit.py favicons`, which makes a faint icon's mark lighter or darker, while its background stays as faint as it was.
- Favicon lift: none needed, both icons were clear enough.
- Favicon check: pass 48 px 0.214, 32 px 0.210

</details>

Favicons at actual size, 48 and 32 px:

<img src="gallery/type-card-cobblewick-favicon-48.png" alt="Cobblewick favicon at 48 px: a cream capital C on dark green, scaled down from the logo." width="48"> <img src="gallery/type-card-cobblewick-favicon-32.png" alt="Cobblewick favicon at 32 px: a cream capital C on dark green, scaled down from the logo." width="32">

The same two at three times their size, with sharp square pixels:

<img src="gallery/type-card-cobblewick-favicon-48-x3.png" alt="Cobblewick favicon at 48 px, shown three times larger." width="144"> <img src="gallery/type-card-cobblewick-favicon-32-x3.png" alt="Cobblewick favicon at 32 px, shown three times larger." width="96">

Their recipe is the logo's: see its Favicons part.

<img src="gallery/type-card-cobblewick-social-card.webp" alt="Cobblewick social card in the type-card style, 1280x640: the wordmark Cobblewick and the line Small tools for slow mornings on dark green, with small drawings at each end." width="640">

<details>
<summary>Recipe: social card</summary>

- image: social-card.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A wide 2:1 background on a flat ground #283618: a few quiet, simple shapes hinting at a tool that schedules candle-making batches, only near the left and right edges, each side's shapes within the outer eighth of the width, in colours from #606C38, #283618, #DDA15E, #FEFAE0, #BC6C25. The middle three quarters of the width is plain flat #283618, left empty for type added later. Absolutely no text, letters, numbers or symbols anywhere. Save it as ./social-card-bg.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit social-card-bg-generated.png social-card-bg-fitted.png 1280x640`
- `kit card social-card-bg-fitted.png social-card.png --title Cobblewick --color '#FEFAE0' --subtitle 'Small tools for slow mornings'`
- `magick social-card.png -quality 78 type-card-cobblewick-social-card.webp`

</details>

<img src="gallery/type-card-cobblewick-banner.webp" alt="Cobblewick README banner in the type-card style, 1280x320: the wordmark Cobblewick on dark green, with small drawings at each end." width="640">

<details>
<summary>Recipe: README banner</summary>

- image: banner.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A very wide 4:1 background on a flat ground #283618: a few quiet, simple shapes hinting at a tool that schedules candle-making batches, only at the far left and right ends, each end's shapes within the outer eighth of the width, in colours from #606C38, #283618, #DDA15E, #FEFAE0, #BC6C25. The middle three quarters of the width is plain flat #283618, left empty for type added later. Absolutely no text, letters, numbers or symbols anywhere. Save it as ./banner-bg.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit banner-bg-generated.png banner-bg-fitted.png 1280x320`
- `kit card banner-bg-fitted.png banner.png --title Cobblewick --color '#FEFAE0' --subtitle 'Small tools for slow mornings'`
- `magick banner.png -quality 80 type-card-cobblewick-banner.webp`

</details>

### Fernhollow

`/imagegen:kit type-card --palette 1 --title Fernhollow`

<img src="gallery/type-card-fernhollow-logo.webp" alt="Fernhollow logo in the type-card style: a cream capital F on navy." width="256">

<details>
<summary>Recipe: logo</summary>

- image: logo.png
- kind: type set
- made: 2026-11-26
- parent: none
- inputs: none

**Prompt**

none: set by kit.py

**Finishing**

- `kit card ground.png logo.png --title F --color '#FDF0D5'`
- `kit favicons logo.png .`
- `magick logo.png -resize 512x512 -quality 82 type-card-fernhollow-logo.webp`
- `cp favicon-48.png type-card-fernhollow-favicon-48.png`
- `cp favicon-32.png type-card-fernhollow-favicon-32.png`
- `magick type-card-fernhollow-favicon-48.png -filter point -resize 1800% type-card-fernhollow-favicon-48-x3.png`
- `magick type-card-fernhollow-favicon-32.png -filter point -resize 1800% type-card-fernhollow-favicon-32-x3.png`

**Favicons**

- favicon-48.png and favicon-32.png: scaled down from logo.png with `kit.py favicons`, which makes a faint icon's mark lighter or darker, while its background stays as faint as it was.
- Favicon lift: none needed, both icons were clear enough.
- Favicon check: pass 48 px 0.205, 32 px 0.200

</details>

Favicons at actual size, 48 and 32 px:

<img src="gallery/type-card-fernhollow-favicon-48.png" alt="Fernhollow favicon at 48 px: a cream capital F on navy, scaled down from the logo." width="48"> <img src="gallery/type-card-fernhollow-favicon-32.png" alt="Fernhollow favicon at 32 px: a cream capital F on navy, scaled down from the logo." width="32">

The same two at three times their size, with sharp square pixels:

<img src="gallery/type-card-fernhollow-favicon-48-x3.png" alt="Fernhollow favicon at 48 px, shown three times larger." width="144"> <img src="gallery/type-card-fernhollow-favicon-32-x3.png" alt="Fernhollow favicon at 32 px, shown three times larger." width="96">

Their recipe is the logo's: see its Favicons part.

<img src="gallery/type-card-fernhollow-social-card.webp" alt="Fernhollow social card in the type-card style, 1280x640: the wordmark Fernhollow on navy, with small drawings at each end." width="640">

<details>
<summary>Recipe: social card</summary>

- image: social-card.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A wide 2:1 background on a flat ground #003049: a few quiet, simple shapes hinting at a ledger that sorts receipts, with a fern leaf, only near the left and right edges, each side's shapes within the outer eighth of the width, in colours from #780000, #C1121F, #003049, #FDF0D5, #669BBC. The middle three quarters of the width is plain flat #003049, left empty for type added later. Absolutely no text, letters, numbers or symbols anywhere. Save it as ./social-card-bg.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit social-card-bg-generated.png social-card-bg-fitted.png 1280x640`
- `kit card social-card-bg-fitted.png social-card.png --title Fernhollow --color '#FDF0D5'`
- `magick social-card.png -quality 78 type-card-fernhollow-social-card.webp`

</details>

<img src="gallery/type-card-fernhollow-banner.webp" alt="Fernhollow README banner in the type-card style, 1280x320: the wordmark Fernhollow on navy, with small drawings at each end." width="640">

<details>
<summary>Recipe: README banner</summary>

- image: banner.png
- kind: generate
- made: 2026-11-26 with codex-cli 0.169.0
- parent: none
- inputs: none

**Prompt**

> Use the $imagegen image generation tool to make this image. A very wide 4:1 background on a flat ground #003049: a few quiet, simple shapes hinting at a ledger that sorts receipts, with a fern leaf, only at the far left and right ends, each end's shapes within the outer eighth of the width, in colours from #780000, #C1121F, #003049, #FDF0D5, #669BBC. The middle three quarters of the width is plain flat #003049, left empty for type added later. Absolutely no text, letters, numbers or symbols anywhere. Save it as ./banner-bg.png. Save the generated image as it is: no resizing, cropping or recolouring. Call the image generation tool exactly once and keep what it returns, whatever its size or shape. Reply with the file path only.

**Finishing**

- `kit fit banner-bg-generated.png banner-bg-fitted.png 1280x320`
- `kit card banner-bg-fitted.png banner.png --title Fernhollow --color '#FDF0D5'`
- `magick banner.png -quality 80 type-card-fernhollow-banner.webp`

</details>

Back to the [README](../README.md#brand-kit).
