# iOS App Template

A starting point for a SwiftUI app built the way [The Comfort Slider](https://github.com/mingchungx/the-comfort-slider)
is built: a Tuist-generated Xcode project, a static Next.js marketing site that
carries the App Store Support URL and the legal pages, and a set of conventions
that let coding agents work in the repo without being re-briefed every session.

**This README is the manual for the template itself.** Run `./setup.sh` and it is
replaced with a README for your app.

---

## What you get

```
.
├── ios-template/           # the iOS app — Tuist manifests + Swift sources
│   ├── Project.swift       # identity, version, build number, deps, targets
│   ├── Tuist/Package.swift # Swift Package dependencies
│   └── ios-template/
│       ├── Sources/        # IosTemplateApp.swift + App/RootView.swift
│       ├── Resources/      # Assets.xcassets, LaunchScreen, PrivacyInfo.xcprivacy
│       └── Tests/
├── web/                    # Next.js 16 static-export marketing site
│   ├── src/lib/site.ts     # every piece of shared copy, in one file
│   └── src/app/            # landing page, /privacy, /terms
├── design/design.md        # UI/UX guidelines agents must follow
├── skills/                 # short runbooks for repeatable chores
├── tasks/                  # markdown issue tracker (gitignored by default)
├── assets/                 # screenshots and store art
├── AGENTS.md               # the brief every agent reads (CLAUDE.md points here)
└── setup.sh                # renames the template into your app
```

The pieces worth knowing about:

- **Tuist, no committed project.** `*.xcodeproj` and `*.xcworkspace` are
  gitignored; the project is regenerated from `Project.swift`. That kills
  `project.pbxproj` merge conflicts and makes the app's identity (display name,
  version, build number, category, bundle id) four constants at the top of one
  file instead of fields in Xcode's General tab.
- **A privacy manifest and legal pages that already say "collects nothing."**
  `PrivacyInfo.xcprivacy` declares no tracking and no collected data, with the
  `UserDefaults` required-reason declaration (`CA92.1`) that App Store Connect
  rejects uploads without. `/privacy` and `/terms` match. **All three are
  starting points you must verify against what your app actually does** — see
  the warning below.
- **A marketing site that ships as plain files.** `output: "export"` means
  `pnpm build` emits `web/out/`, hostable on Vercel, Pages, S3, anywhere.
- **`AGENTS.md` + `design/design.md` + `tasks/`.** The agent workflow: the brief,
  the design language, and a plain-markdown backlog. `CLAUDE.md` is a one-line
  pointer at `AGENTS.md` so both conventions resolve to the same document.

## Using it

```sh
git clone <this-template> my-app
cd my-app
./setup.sh
```

`setup.sh` asks for the app name, project slug, Swift type prefix, bundle
identifier, and the site details (URL, support email, company, repo). It then:

1. rewrites every `iOS Template` / `ios-template` / `IosTemplate` /
   `com.example.iostemplate` placeholder across the tree,
2. renames the project directories and the `*App.swift` / `*Tests.swift` files,
3. fills in `web/src/lib/site.ts`,
4. installs the app README over this one and deletes itself,
5. optionally renames the repo folder to match and re-initializes git history.

It prints a summary and asks for confirmation before touching anything, and it
refuses to run twice.

### After setup

```sh
cd <your-slug>
tuist install     # resolve Swift Package dependencies
tuist generate    # generate and open the Xcode project
```

Then, in order:

1. **Set the deployment target and destinations** in `Project.swift` — the
   template ships iOS 26 / iPhone-only. Change both if that is not you.
2. **Drop in the app icon.** `Resources/Assets.xcassets/AppIcon.appiconset/`
   wants a single 1024×1024 PNG with no alpha channel; add the filename to that
   folder's `Contents.json`.
3. **Write the launch screen.** `Resources/LaunchScreen.storyboard` shows the app
   name on a dark background. To add a logo, put one in an
   `Assets.xcassets/LaunchLogo.imageset/` and add an `imageView` to the
   storyboard — do not reference an image that does not exist yet, it breaks the
   build.
4. **Rewrite `design/design.md`.** It ships as a skeleton with the conventions
   that are genuinely app-agnostic filled in and the rest marked `TODO`. Agents
   follow this file; an empty one gets you inconsistent UI.
5. **Read the legal warning below, then fix the legal pages.**
6. `cd web && pnpm install && pnpm dev`, and replace the hero copy, the feature
   cards, and `web/public/` screenshots.

### The legal pages are a draft, not advice

`web/src/app/privacy/page.tsx`, `web/src/app/terms/page.tsx`, and
`PrivacyInfo.xcprivacy` assert that the app makes **no network requests**, has
**no analytics, ads, or accounts**, and stores everything on-device. That is true
of the template as shipped. The moment you add an SDK, an API call, a login, or a
permission prompt, those documents become false — and a false privacy policy is a
worse problem than no privacy policy.

Nothing here is legal advice. `site.legal` in `web/src/lib/site.ts` holds the
governing law, courts, and liability cap; set them for your jurisdiction and have
a lawyer read the result before you ship.

## Requirements

- [Tuist](https://tuist.dev) — `curl -Ls https://install.tuist.io | bash`
- Xcode with an iOS 26 SDK (or lower the deployment target)
- Node 20+ and pnpm, for `web/`

## Conventions worth keeping

- **`tasks/` contents are gitignored by default** (see the last lines of
  `.gitignore`, which commit only `tasks/README.md`), so the backlog stays local.
  Delete those lines to share it.
- **`.claude/settings.local.json` is gitignored** — tool permissions are per
  machine, not a project decision.
- **Never hand-edit generated files**: `project.pbxproj`, `Derived/`,
  `Tuist/.build/`, `web/out/`.
