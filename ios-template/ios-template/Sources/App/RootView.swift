import SwiftUI

/// The app's first screen. Replace this with the real thing — it exists so a
/// fresh `tuist generate` builds and runs before any feature code is written.
struct RootView: View {
    var body: some View {
        VStack(spacing: Constants.spacing) {
            Image(systemName: "swift")
                .font(.largeTitle)
                .foregroundStyle(.tint)

            Text(Constants.appName)
                .font(.system(.largeTitle, design: .rounded))
                .bold()

            Text("Replace RootView with your first screen.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .multilineTextAlignment(.center)
        .padding()
    }
}

private extension RootView {
    enum Constants {
        static let spacing: CGFloat = 12

        /// Read from the bundle rather than hardcoded, so the display name stays
        /// declared in exactly one place — `Project.swift`.
        static let appName = Bundle.main
            .object(forInfoDictionaryKey: "CFBundleDisplayName") as? String ?? "iOS Template"
    }
}

#Preview {
    RootView()
}
