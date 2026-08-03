# Increment the iOS version

How to bump the version or build number of `iOS Template`.

## Where the values live

Everything is declared as constants at the top of `ios-template/Project.swift`:

```swift
let displayName = "iOS Template"
let marketingVersion = "1.0" // CFBundleShortVersionString — the public "Version".
let buildNumber = "1" // CFBundleVersion — the "Build".
let appCategory = "public.app-category.utilities" // Utility.
```

These constants are the single source of truth. They flow into two places further
down the same file — the generated `Info.plist` and the target's `settings:` block
(`MARKETING_VERSION` / `CURRENT_PROJECT_VERSION`). Edit only the constants; the
two downstream references already read from them and must not be given literals.

## Which one to change

- **`buildNumber`** — increment by 1 for **every** binary uploaded to App Store
  Connect, including TestFlight-only builds. App Store Connect rejects a build
  whose number it has already seen for the same version. This is the one you bump
  most of the time.
- **`marketingVersion`** — the version users see on the App Store. Bump it when
  shipping a user-facing release: patch (`1.0` → `1.0.1`) for fixes, minor
  (`1.0` → `1.1`) for new features, major for a significant reworking.

When `marketingVersion` changes, reset `buildNumber` to `"1"`.

Both are strings. Keep the quotes.

## Steps

1. Edit the constant(s) in `ios-template/Project.swift`.
2. Ask the user to run `tuist generate`. **Never run `tuist` commands yourself** —
   see `AGENTS.md`.
3. The regenerated Xcode project picks the values up automatically. There is
   nothing to type into Xcode.

## Do not

- **Do not** edit Version, Build, Display Name, or App Category in Xcode's
  target General tab. Those edits are written to `project.pbxproj`, which
  `tuist generate` overwrites — that is exactly the churn these constants exist
  to eliminate.
- **Do not** hand-edit `project.pbxproj`, `Derived/InfoPlists/*.plist`, or any
  other generated file. All of them are gitignored and rebuilt from the manifest.
- **Do not** hardcode a version into Swift source. Read it at runtime from the
  bundle instead:
  ```swift
  Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
  ```
