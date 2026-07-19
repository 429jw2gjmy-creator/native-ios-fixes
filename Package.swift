// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "NativeIOSFixes",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
        .tvOS(.v15),
        .watchOS(.v8),
        .visionOS(.v1),
    ],
    products: [
        .library(name: "NativeIOSFixesCore", targets: ["NativeIOSFixesCore"]),
        .library(name: "NativeIOSFixesSwiftUI", targets: ["NativeIOSFixesSwiftUI"]),
        .library(name: "NativeIOSFixesUIKit", targets: ["NativeIOSFixesUIKit"]),
        .library(name: "NativeIOSFixesFoundation", targets: ["NativeIOSFixesFoundation"]),
        .library(name: "NativeIOSFixes", targets: ["NativeIOSFixes"]),
    ],
    targets: [
        .target(name: "NativeIOSFixesCore"),
        .target(
            name: "NativeIOSFixesSwiftUI",
            dependencies: ["NativeIOSFixesCore"]
        ),
        .target(
            name: "NativeIOSFixesUIKit",
            dependencies: ["NativeIOSFixesCore"]
        ),
        .target(
            name: "NativeIOSFixesFoundation",
            dependencies: ["NativeIOSFixesCore"]
        ),
        .target(
            name: "NativeIOSFixes",
            dependencies: [
                "NativeIOSFixesCore",
                "NativeIOSFixesSwiftUI",
                "NativeIOSFixesUIKit",
                "NativeIOSFixesFoundation",
            ]
        ),
        .testTarget(
            name: "NativeIOSFixesCoreTests",
            dependencies: ["NativeIOSFixesCore"]
        ),
        .testTarget(
            name: "NativeIOSFixesFoundationTests",
            dependencies: ["NativeIOSFixesFoundation"]
        ),
        .testTarget(
            name: "NativeIOSFixesSwiftUITests",
            dependencies: ["NativeIOSFixesSwiftUI"]
        ),
        .testTarget(
            name: "NativeIOSFixesUIKitTests",
            dependencies: ["NativeIOSFixesUIKit"]
        ),
    ]
)
