# iOS Template — Design Guidelines

The design language for this app. When adding UI, match these conventions rather
than inventing new ones. When you establish a new one, write it down here.

> **This file ships as a skeleton.** The sections marked **TODO** are the ones
> only you can fill in — they are what make the app look like itself rather than
> like a template. Everything else is the house style and is safe to keep.

Target: **iOS 26+** (Liquid Glass, glass button styles, Metal stitchable shaders).

---

## 1. The feel — TODO

One paragraph: what should this app feel like to use? Three adjectives and what
they mean in practice. Everything below is downstream of this, and an agent that
reads only this section should still make choices you would agree with.

## 2. Surfaces — Liquid Glass

- **Group sections into cards.** Extract a shared `GlassCard` that applies
  `.glassEffect(.regular, in: .rect(cornerRadius: 28))` with consistent padding,
  and use it everywhere. Do not roll one-off translucent backgrounds.
- **Wrap groups of cards in a single `GlassEffectContainer`.** Multiple
  independent `.glassEffect` views without a container render inconsistently —
  glass adapts to what is behind it, and cards visibly shift colour when siblings
  resize or reflow. One container makes them render as a coordinated system. Use
  `spacing: 0` so separate cards don't blend into each other.
- **Never stack Liquid Glass on Liquid Glass.** A control inside a glass card must
  not add its own `.glassEffect` — nested glass strobes light/dark against a
  moving background. Small controls use `.background(.regularMaterial, in:)`
  instead: a stable frosted material that reads as glassy without the flicker.
- Native glass button styles (`.buttonStyle(.glass)`, `.glassProminent`) are fine
  for standalone buttons that sit directly on the background, not inside a card.

## 3. Background — TODO

Decide what sits behind the content and commit to it: a plain semantic
background, a static gradient, or an animated Metal shader
(`TimelineView(.animation)` driving a stitchable function). Whatever it is,
**fix it to the screen** and let content scroll over it, and keep it the sole
ambient motion — nothing should compete with it.

## 4. Color — TODO

Name the palette and where it lives (an enum owning the tints, not scattered
literals). Tint interactive accents from it; avoid introducing unrelated hues.

**Non-negotiable:** rely on semantic colors (`.primary`, `.secondary`,
`.regularMaterial`) so light and dark both work. Never hardcode a light-only or
dark-only color.

## 5. Typography

- **System fonts only, semantic sizes only.** Use `.largeTitle`, `.title2`,
  `.headline`, `.subheadline`, `.caption`. **Never set explicit point sizes.**
- Hero numbers use `.system(.largeTitle, design: .rounded)` bold — rounded reads
  as friendly and tactile.
- Secondary/context text is `.secondary`; captions are `.caption`/`.footnote`.
- Use `.monospacedDigit()` on any value that changes in place, so digits don't
  jitter.

## 6. Motion & animation

- **Animate the interaction, not the value.** Do not attach
  `.animation(_:value:)` to a field whose value can be seeded on appear — it will
  play a spurious transition on load. Wrap the *interaction* in `withAnimation`
  instead, so a numeric roll only plays on a real tap.
- **`.contentTransition(.numericText())`** on every changing number, so values
  roll rather than snap when animated by an interaction.
- Springs: `.snappy` for controls, `.smooth` for ambient changes. Keep durations
  short and lively.
- Staggered entrances beat simultaneous ones. Nothing should arrive as a wall.
- Honour Reduce Motion for anything decorative.

## 7. Haptics & sound

Haptics are part of the feel — use `.sensoryFeedback` (no UIKit):

- `.impact(weight: .medium)` when something meaningful changes state.
- `.impact(weight: .light)` on repeated small controls (steppers).
- `.selection` on discrete selections.
- Don't fire haptics on every continuous tick — gate them to meaningful changes.

If the app makes sound:

- **Sound lands on the press; haptics and particle effects can land on the
  release.** A click that arrives when the finger lifts sounds like lag.
- **Nothing sharp.** Harshness comes from the onset, not the volume: give every
  cue ~10ms to rise (a 2ms attack is a click) and stay in low registers.
- **Quiet, and never in the way.** Use the `.ambient` session so the ring/silent
  switch mutes it and other apps keep playing underneath. Respect a user-facing
  toggle in Settings, always, via one shared modifier — never call the player
  directly from a view.
- No music, no reward fanfares, no cue on anything continuous or frequent enough
  to become noise.

## 8. Layout & structure

- Sections stack vertically in a `ScrollView` with consistent spacing; each
  section is a card.
- **Collapsible sections**: a header row (title + chevron rotating `0° → -90°`)
  whose *entire* row is tappable (`.contentShape(.rect)` inside a `.plain`
  button), toggling with `withAnimation(.snappy)` and a `.transition(.opacity)`
  on the body. Secondary sections default collapsed.
- Extract every repeated control into a shared component the first time it is
  repeated, not the third.

## 9. Inputs

- **Keyboards must be dismissable.** Provide a keyboard toolbar button
  (`ToolbarItemGroup(placement: .keyboard)`) *and*
  `.scrollDismissesKeyboard(.interactively)`. Decimal pads have no return key, so
  both are required — gestures alone are not discoverable enough.
- The keyboard button is the **`keyboard.chevron.compact.down` icon**, never a
  text "Done": it reads as a keyboard control and stays distinct from a sheet's
  own dismiss control.
- **Sheets dismiss with an `xmark` icon** in `.confirmationAction` when they
  present information rather than confirm an edit. Give it an
  `.accessibilityLabel("Close")`.
- Sanitize numeric text entry through one shared helper (digits, one decimal
  separator, bounded fraction digits, locale-aware separator normalized to `.`).

## 10. Formatting & locale

- **Follow the device locale — never hardcode one.** Currency uses
  `.currency(code:)`, numbers use `.number.grouping(.automatic)`, both defaulting
  to `Locale.current`. Grouping marks and symbol placement are the user's
  regional convention (`$5,800,000` vs `5.800.000 $`).
- Never show a rounded value and compute with an unrounded one. The number on
  screen and the number in the math are the same number.

## 11. Accessibility

- Every icon-only control gets an `.accessibilityLabel`.
- Dynamic Type: semantic fonts get this for free — don't undo it with fixed
  frames. Check the largest accessibility size before shipping a screen.
- Decorative animation is decorative: nothing may be reachable *only* by
  gesture, and nothing critical may be conveyed by colour alone.

## 12. Code conventions (so the UI stays consistent)

- **MVVM + Observation.** `@Observable` view models and stores; inject stores via
  `@Environment`. Views own their view model with `@State`.
- **Views contain only `body`.** Move subviews, helpers, and computed values into
  a `private extension` in the same file, or into a shared component if reused.
- **File-local constants** live in a `private enum Constants` with `static let`.
  Prefer `.zero` over a magic `0`.
- **Default components and styles** so the app picks up the latest system
  variants automatically.
- Be deliberate about state writes to avoid needless re-renders (e.g. throttle
  continuous gesture updates before they drive recomputation).
- Self-documenting code; comment only where intent isn't obvious.

## 13. Source layout

```
Sources/
├── App/         # entry point, root view, app-level composition
├── Components/  # reusable UI with no feature knowledge
├── Features/    # one folder per feature: views + view models
├── Models/      # value types, enums, domain data
├── Services/    # stateless work: calculation, encoding, I/O
├── Stores/      # @Observable state that outlives a view
└── Support/     # small helpers and view modifiers
```

Create these as you need them — an empty folder is noise.
