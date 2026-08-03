import ProjectDescription

// Single source of truth for the Identity fields Xcode's General tab shows.
// They are mirrored into both the generated Info.plist and the build settings
// below, so `tuist generate` never leaves a field blank and there is nothing to
// re-enter by hand. Bump `buildNumber` for every App Store upload.
// See skills/increment-ios-version.md.
let displayName = "iOS Template"
let marketingVersion = "1.0" // CFBundleShortVersionString — the public "Version".
let buildNumber = "1" // CFBundleVersion — the "Build".
let appCategory = "public.app-category.utilities" // Utility.
let deploymentTarget = "26.0"

let project = Project(
    name: "ios-template",
    targets: [
        .target(
            name: "ios-template",
            destinations: [.iPhone],
            product: .app,
            bundleId: "com.example.iostemplate",
            deploymentTargets: .iOS(deploymentTarget),
            infoPlist: .extendingDefault(
                with: [
                    "CFBundleDisplayName": .string(displayName),
                    "CFBundleShortVersionString": "$(MARKETING_VERSION)",
                    "CFBundleVersion": "$(CURRENT_PROJECT_VERSION)",
                    "LSApplicationCategoryType": .string(appCategory),
                    "UILaunchStoryboardName": "LaunchScreen",
                    // Declares no non-exempt encryption, which is what skips the
                    // export-compliance questionnaire on every upload. True only
                    // while the app ships no custom crypto — revisit if that changes.
                    "ITSAppUsesNonExemptEncryption": false,
                ]
            ),
            buildableFolders: [
                "ios-template/Sources",
                "ios-template/Resources",
            ],
            dependencies: [
                // Swift Packages are declared in Tuist/Package.swift and referenced
                // here by product name, e.g. .external(name: "Pow").
            ],
            settings: .settings(
                base: [
                    // Xcode's General tab reads Identity from these build settings rather
                    // than from the Info.plist, which is why the fields come up blank and
                    // have to be retyped after every generate. The Info.plist above refers
                    // back to the first two via $(...) so there is only one source of truth.
                    "MARKETING_VERSION": .string(marketingVersion),
                    "CURRENT_PROJECT_VERSION": .string(buildNumber),
                    "INFOPLIST_KEY_CFBundleDisplayName": .string(displayName),
                    "INFOPLIST_KEY_LSApplicationCategoryType": .string(appCategory),
                ]
            )
        ),
        .target(
            name: "ios-templateTests",
            destinations: [.iPhone],
            product: .unitTests,
            bundleId: "com.example.iostemplate.tests",
            deploymentTargets: .iOS(deploymentTarget),
            infoPlist: .default,
            buildableFolders: [
                "ios-template/Tests"
            ],
            dependencies: [.target(name: "ios-template")]
        ),
    ]
)
