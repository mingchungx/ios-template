---
name: ios
description: iOS / SwiftUI code style. Use when writing, reviewing, or refactoring Swift or SwiftUI code in this repo.
---

# iOS / SwiftUI Code Style

- Prefer small, composable components; extract shared UI into subcomponents
- SwiftUI view files should contain only `body` in the View. Move everything else into a `private extension` in the same file, or a separate file if reused
- File-local constants go in a `private enum Constants` with `static let` values
- Use default padding and font styles (`.body`, `.title`, etc.) — never set explicit sizes
- For zero values, prefer `.zero` over magic numbers
- Use default SwiftUI components so the app picks up the latest Liquid Glass UI variants
- Be deliberate about state updates to avoid re-renders and memory churn
- Follow modern Swift concurrency and Observability patterns; use MVVM
- Write minimal, self-documenting code — no comments unless necessary

