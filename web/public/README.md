# public

Files served at the site root. A static export ships exactly what is in here —
there is no image optimization server, so put images in at the size you want
them delivered.

Expected, once you have them:

- `screenshot_1.png`, `screenshot_2.png`, `screenshot_3.png` — listed in
  `src/components/showcase.tsx`, which renders the grid only when that array is
  non-empty.
- An Open Graph image, listed in `metadata.openGraph.images` in
  `src/app/layout.tsx`.

The favicon and Apple touch icon are `icon.png` and `apple-icon.png` in
`src/app/`, not here — Next.js picks those up by filename.

Delete this file once the folder has real content.
