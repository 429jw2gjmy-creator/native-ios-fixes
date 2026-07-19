# NativeIOSFixes

Swift Package monorepo of **native Apple framework workarounds** — versioned, opt-in APIs for UIKit, SwiftUI, Foundation, and shared metadata.

Not device-support notes. Not private-API tweaks. Import only the domains you need.

## Products

| Product | Import | Role |
|---------|--------|------|
| `NativeIOSFixesCore` | `import NativeIOSFixesCore` | `FixMetadata`, status, platforms |
| `NativeIOSFixesFoundation` | `import NativeIOSFixesFoundation` | Concurrency / Foundation helpers |
| `NativeIOSFixesSwiftUI` | `import NativeIOSFixesSwiftUI` | SwiftUI view modifiers |
| `NativeIOSFixesUIKit` | `import NativeIOSFixesUIKit` | UIKit layout helpers |
| `NativeIOSFixes` | `import NativeIOSFixes` | Umbrella re-export of all of the above |

## Platforms

iOS 15+, macOS 12+, tvOS 15+, watchOS 8+, visionOS 1+  
(Individual APIs may require newer OS versions via `@available`.)

## Install (SPM)

**Xcode:** File → Add Package Dependencies… → local path or git URL.

**Package.swift:**

```swift
dependencies: [
    .package(path: "../native-ios-fixes"), // or .package(url: "…", from: "0.1.0")
],
targets: [
    .target(
        name: "MyApp",
        dependencies: [
            .product(name: "NativeIOSFixesSwiftUI", package: "NativeIOSFixes"),
        ]
    ),
]
```

## Quick examples

```swift
import NativeIOSFixesFoundation

// Don't swallow CancellationError with try?
try await TaskSleepCancellationFix.sleepUnlessCancelled(nanoseconds: 250_000_000)
```

```swift
import NativeIOSFixesSwiftUI

ScrollView {
    // …
}
.nif_scrollDismissesKeyboardInteractively()
```

```swift
#if canImport(UIKit)
import NativeIOSFixesUIKit

KeyboardLayoutGuideFix.pinBottom(of: inputBar, toKeyboardOf: view)
#endif
```

## Catalog (11 fixes)

| Module | Highlights |
|--------|------------|
| Core | `FixMetadata`, status, platforms |
| Foundation | Task.sleep cancellation, MainActor.run, URLSession cancellation |
| SwiftUI | Keyboard dismiss scroll, NavigationStack backport, onChange backport, readable width |
| UIKit | Keyboard layout guide, first-responder resign, safe-area insets |

Full table: [docs/catalog.md](docs/catalog.md).
## Contributing

See [docs/contributing.md](docs/contributing.md) and [docs/fix-template.md](docs/fix-template.md).

## Develop

```bash
cd ~/projects/systems/native-ios-fixes
swift build
swift test
# or layout-only:
./scripts/verify-structure.sh
```

**Local note:** Command Line Tools alone can fail to link `Package.swift` (`PackageDescription` symbol error) even on CLT 16.4. Use **full Xcode** (`xcode-select -s /Applications/Xcode.app`) for local builds, or rely on CI.

**CI:** GitHub Actions on `macos-latest` runs `swift build` + `swift test` and is green on `main`.

### Install from GitHub

```swift
dependencies: [
    .package(url: "https://github.com/429jw2gjmy-creator/native-ios-fixes.git", from: "0.1.0"),
],
```## License

MIT — see [LICENSE](LICENSE).

## Design

Product decisions: [docs/superpowers/specs/2026-07-18-native-ios-fixes-design.md](docs/superpowers/specs/2026-07-18-native-ios-fixes-design.md).
