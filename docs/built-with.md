# Logo made with imagegen

A small tile for a project whose logo imagegen made. It is a credit, not a status badge: 148 by 48 pixels, with a light and a dark version that follow the reader's theme. Showing it is your choice; imagegen never adds it for you.

## Add it to your README

Paste this at the foot of your README, in its own paragraph:

```html
<p>
  <a href="https://github.com/jerrydboonstra/imagegen">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/jerrydboonstra/imagegen/imagegen-v0.3.0/docs/assets/built-with-imagegen-dark.svg">
      <img src="https://raw.githubusercontent.com/jerrydboonstra/imagegen/imagegen-v0.3.0/docs/assets/built-with-imagegen-light.svg" alt="Logo made with imagegen" width="148" height="48">
    </picture>
  </a>
</p>
```

- **Where it goes:** at the foot of the README. Never in or near the badge row: it is more than twice a badge's height and says nothing about your build.
- **Versioned links:** the two addresses name a release tag, so a later change to the tile never alters your README.
- **A renderer without `<picture>` support** shows the fallback image, the light one.
- **Licence:** the two SVG files are under this repo's [MIT licence](../LICENSE). The name is drawn as outlines from Figtree, Copyright 2022 The Figtree Project Authors ([SIL Open Font License 1.1](https://openfontlicense.org)).
