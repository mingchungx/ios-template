# assets

Marketing and store art that belongs to the repo but ships with neither target.

- **`screenshot_*.png`** — App Store screenshots, referenced by the root README.
  Capture them at a supported size (6.7" is 1290×2796) so the same files can go
  to App Store Connect.
- **`icon_1024.png`** — the source app icon, 1024×1024, **no alpha channel**.
  Apple rejects icons with transparency. Copy it into
  `ios-template/ios-template/Resources/Assets.xcassets/AppIcon.appiconset/` and
  add the filename to that folder's `Contents.json`.

Anything the site needs at runtime goes in `web/public/` instead — a static
export only serves what is in there.
