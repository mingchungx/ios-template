---
name: ios
description: iOS / SwiftUI code style covering view structure, constants, system styling, state, Observation, MVVM, and concurrency. Use when writing, reviewing, or refactoring Swift or SwiftUI code.
---

# iOS / SwiftUI Code Style

Apply these rules to all new and edited Swift. A project's own instructions and design guidelines take precedence where they differ.

## View structure

- Build screens from small, composable views. Extract shared UI into subcomponents.
- Keep the `View` type itself to its stored properties (including `@State` and `@Environment`) and `body`.
- Move everything else (subviews, helpers, computed values) into a `private extension` in the same file. If another file needs it, give it its own file.

## Constants

- Put file-local constants in a `private enum Constants` as `static let` values.
- Prefer `.zero` over a literal `0` where the type provides it.

## Styling

- Use default SwiftUI components and styles, so the app picks up the latest Liquid Glass variants.
- Use default padding (`.padding()`) and semantic font styles (`.body`, `.title`, etc.). Never set explicit font or padding sizes.
- When a layout needs a value with no suitable default, name it in `Constants`.

## State and architecture

- Use MVVM with Observation: `@Observable` view models, owned by their view with `@State`.
- Use `@Environment` to inject state shared across views.
- Keep state narrow and write it deliberately, to avoid needless re-renders and memory churn. Derive values instead of storing copies of them.

## Concurrency

- Use `async`/`await` and structured concurrency, not completion handlers or Dispatch queues.
- Isolate view models to `@MainActor`.
- Start view-bound async work with `.task`, so it is cancelled when the view disappears.

## Comments

- Write minimal, self-documenting code. Comment only when the reason for something is not clear from the code.

## Example

```swift
import SwiftUI

struct CounterView: View {
    @State private var viewModel = CounterViewModel()

    var body: some View {
        VStack(spacing: Constants.spacing) {
            countLabel
            incrementButton
        }
        .padding()
    }
}

private extension CounterView {
    enum Constants {
        static let spacing: CGFloat = 12
    }

    var countLabel: some View {
        Text(viewModel.count, format: .number)
            .font(.largeTitle)
    }

    var incrementButton: some View {
        Button("Increment", action: viewModel.increment)
            .buttonStyle(.glass)
    }
}

@Observable
@MainActor
final class CounterViewModel {
    private(set) var count: Int = .zero

    func increment() {
        count += 1
    }
}
```
