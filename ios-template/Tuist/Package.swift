// swift-tools-version: 6.0
import PackageDescription

#if TUIST
    import struct ProjectDescription.PackageSettings

    let packageSettings = PackageSettings(
        // Customize the product types for specific package products.
        // Default is .staticFramework
        // productTypes: ["Alamofire": .framework,]
        productTypes: [:]
    )
#endif

// Swift Package dependencies. Add them here, reference the product from
// `Project.swift` as `.external(name: "…")`, then ask the user to run
// `tuist install && tuist generate`. Never add packages through Xcode.
let package = Package(
    name: "ios-template",
    dependencies: [
        // .package(url: "https://github.com/movingparts-io/Pow", from: "1.0.6"),
    ]
)
