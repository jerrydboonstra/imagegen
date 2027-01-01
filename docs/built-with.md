# Logo made with imagegen

[imagegen](../README.md) makes logos, favicons, social cards and banners from Claude Code, using Codex's image model on your ChatGPT plan. [Install it](../README.md#set-up-from-zero) · [See the gallery](gallery.md)

A small tile for a project whose logo imagegen made. It is a credit, not a status badge: 148 by 48 pixels, with a light and a dark version that follow the reader's theme. Showing it is your choice; imagegen never adds it for you.

## Add it to your README

Paste this at the foot of your README, in its own paragraph. The tile links to imagegen's home page:

```html
<p>
  <a href="https://github.com/jerrydboonstra/imagegen">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://jerryboonstra.com/readme/imagegen/built-with-imagegen-dark-v1.svg">
      <img src="https://jerryboonstra.com/readme/imagegen/built-with-imagegen-light-v1.svg" alt="Logo made with imagegen" width="148" height="48">
    </picture>
  </a>
</p>
```

- **Where it goes:** at the foot of the README. Never in or near the badge row: it is more than twice a badge's height and says nothing about your build.
- **Versioned links:** the two addresses carry a version number, so a later change to the tile never alters your README.
- **A renderer without `<picture>` support** shows the fallback image, the light one.
- **Licence:** the two SVG files are under this repo's [MIT licence](../LICENSE). The name is drawn as outlines from Figtree, Copyright 2022 The Figtree Project Authors ([SIL Open Font License 1.1](https://openfontlicense.org)).

[← Back to imagegen](../README.md)
