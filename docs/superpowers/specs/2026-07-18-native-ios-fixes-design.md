# Native iOS Fixes — Design Spec

**Date:** 2026-07-18  
**Status:** Approved — implemented  
**Location:** `~/projects/systems/native-ios-fixes`  
**Zone:** systems  

## 1. Purpose

A Swift Package Manager (SPM) monorepo that collects **native Apple-framework workarounds** as versioned, importable modules. Apps adopt only the domains they need (`SwiftUI`, `UIKit`, `Foundation`, etc.) instead of copy-pasting tribal knowledge across projects.

This is a **developer code library**, not:

- Device recovery / support playbooks  
- Jailbreak or private-API tweak catalogs  
- An end-user application  

### Success criteria

| Criterion | Measure |
|-----------|---------|
| Selective import | App can depend on one domain product without pulling unrelated modules (except `Core`) |
| Discoverability | Every fix appears in `docs/catalog.md` with status and platforms |
| Repeatable contributions | New fixes follow a documented template (code + docs + tests + catalog entry) |
| Multiplatform safety | Package declares full Apple platform set; each API is gated with `@available` / `#if canImport` |
| First ship value | Scaffold plus a small set of real, high-value starter fixes that demonstrate the pattern |
| Verifiable build | `swift build` / `swift test` (or Xcode equivalent) pass for supported host tooling |

### Out of scope (v1)

- XCFramework / binary distribution  
- CocoaPods / Carthage  
- Large seeded catalog of dozens of historical workarounds  
- Full sample apps beyond a minimal example (optional, light)  
- Global method swizzling as the default pattern  
- Non-Apple platforms  

---

## 2. Architecture

### Approach

**Domain modules + shared Core + optional umbrella product** (Approach A).

### Repository layout

```text
native-ios-fixes/
├── Package.swift
├── README.md
├── LICENSE
├── Sources/
│   ├── NativeIOSFixesCore/
│   ├── NativeIOSFixesSwiftUI/
│   ├── NativeIOSFixesUIKit/
│   ├── NativeIOSFixesFoundation/
│   └── NativeIOSFixes/              # umbrella re-exports
├── Tests/
│   ├── NativeIOSFixesCoreTests/
│   ├── NativeIOSFixesSwiftUITests/
│   ├── NativeIOSFixesUIKitTests/
│   └── NativeIOSFixesFoundationTests/
├── Examples/                        # optional, light in v1
├── docs/
│   ├── contributing.md
│   ├── fix-template.md
│   ├── catalog.md
│   └── superpowers/
│       └── specs/
│           └── 2026-07-18-native-ios-fixes-design.md
└── .github/
    └── workflows/
        └── ci.yml
```

### SPM products

| Product | Dependencies | Role |
|---------|--------------|------|
| `NativeIOSFixesCore` | — | Shared metadata, version helpers, status types |
| `NativeIOSFixesSwiftUI` | Core | SwiftUI workarounds |
| `NativeIOSFixesUIKit` | Core | UIKit workarounds |
| `NativeIOSFixesFoundation` | Core | Foundation / related system API workarounds |
| `NativeIOSFixes` | All domain modules | Convenience umbrella re-export |

**Naming:** Product names use the `NativeIOSFixes*` prefix for searchability and SPM clarity, even though platforms include macOS, watchOS, tvOS, and visionOS. Domain names remain accurate; “iOS” here means *native Apple mobile/desktop frameworks*, not “iPhone only.”

### Platforms

`Package.swift` platforms (day one):

- iOS (covers iPadOS)  
- macOS  
- tvOS  
- watchOS  
- visionOS  

Minimum versions will be chosen at implementation time to match current Xcode defaults on the authoring machine (document exact versions in `Package.swift` and README). Prefer the lowest practical floors that still allow modern Swift concurrency and SwiftUI where needed; raise floors only when a fix requires it, and gate that fix rather than the whole package when possible.

### Fix shape (convention)

Each fix is:

1. **One public surface** — a type, `View` modifier, free-function group, or small enum namespace (e.g. `ScrollDismissesKeyboardFix`)  
2. **Opt-in** — callers apply the fix explicitly; no implicit global behavior  
3. **Documented in source** — DocC-style comments covering:  
   - Symptom  
   - Affected OS / Xcode versions (best effort)  
   - Status: `active` \| `superseded` \| `fixedInOS`  
   - Optional Feedback / radar / forum URL  
4. **Catalogued** — entry in `docs/catalog.md`  
5. **Tested** where meaningful — unit tests for pure logic; compile-only or platform-gated tests for UI-adjacent APIs  

**Anti-patterns (discouraged in v1):**

- Undocumented swizzling  
- Fixes that require private selectors without extreme isolation and explicit risk docs  
- Dumping unrelated utilities that are not workarounds  

### Core module responsibilities

`NativeIOSFixesCore` provides:

```swift
public enum FixStatus: String, Sendable, CaseIterable {
    case active
    case superseded
    case fixedInOS
}

public enum FixPlatform: String, Sendable, CaseIterable {
    case iOS
    case macOS
    case tvOS
    case watchOS
    case visionOS
}

public struct FixMetadata: Sendable, Equatable {
    public let id: String              // stable slug, e.g. "swiftui.scroll-dismisses-keyboard"
    public let title: String
    public let status: FixStatus
    public let platforms: Set<FixPlatform>
    public let notes: String?
    public let referenceURL: URL?
}
```

Domain modules may optionally expose a static registry of their fixes for tooling and docs generation later. **v1:** registry is hand-maintained in `docs/catalog.md` only (no code generation pipeline required for first ship).

### Umbrella module

`NativeIOSFixes` re-exports **Core and all domain modules** (`@_exported import` for each) so consumers who want everything can write:

```swift
import NativeIOSFixes
// FixMetadata, SwiftUI helpers, UIKit helpers, Foundation helpers all visible
```

Selective consumers use:

```swift
import NativeIOSFixesSwiftUI
// pulls Core transitively; does not pull UIKit or Foundation products
```

---

## 3. Lifecycle of a fix

```text
Symptom observed
    → Reproduce / identify framework surface
    → Implement opt-in API in the correct domain module
    → Document metadata (status, platforms, references)
    → Add tests (or justify absence in PR notes)
    → Add catalog.md row
    → Ship; later mark fixedInOS or superseded when OS catches up
```

**Deprecation policy:** Do not delete fixes immediately when Apple ships a fix. Mark `fixedInOS`, document the OS version that resolves the issue, and keep the API for a period so apps on older deployment targets still compile. Removal only after a documented major version bump if still needed.

**Versioning:** Semantic versioning of the package. Breaking public API changes → major version. New fixes and non-breaking additions → minor. Docs/catalog-only → patch when no code change.

---

## 4. Starter fixes (v1 seed)

Small, real examples that prove structure—not an encyclopedic catalog. Exact implementations may adjust during implementation if a cleaner public API emerges, but the intent of each seed stays.

| ID | Module | Intent |
|----|--------|--------|
| `foundation.task-sleep-cancellation` | Foundation | Safe wrappers / patterns around `Task.sleep` and cooperative cancellation edge cases commonly mishandled in apps |
| `swiftui.keyboard-dismiss-scroll` | SwiftUI | Cross-version helper for dismissing keyboard on scroll / interactive dismiss where behavior diverges by OS |
| `uikit.keyboard-layout-guide` | UIKit | Thin, documented helper around keyboard layout guide / safe area interaction pitfalls |
| `core.fix-metadata` | Core | Canonical `FixMetadata` / `FixStatus` types used by all modules |

Additional seeds only if they fit the same bar: known, opt-in, multiplatform-gated, and documentable without private APIs.

---

## 5. Error handling & safety

- Prefer **non-throwing** APIs for UI workarounds; use `Result` or throws only when failure is actionable  
- Never crash on unsupported platforms: gate with `#if` / `@available` and provide no-op or compile-time exclusion  
- Document thread expectations (`@MainActor` for UI) explicitly on public APIs  
- Swizzling (if ever required later): isolated type, explicit `enable()` / `disable()`, risk section in docs; not part of v1 starter set  

---

## 6. Testing & CI

### Tests

- **Core:** metadata types, any pure helpers — unit tests on all hosts that can run `swift test`  
- **Domain modules:** pure logic unit-tested; UIKit/SwiftUI integration tests gated to platforms where frameworks exist  
- **Compile coverage:** ensure each public API compiles under the platforms it claims via availability  

### CI (v1)

Ship a GitHub Actions workflow under `.github/workflows/ci.yml` that on push/PR:

1. Runs `swift build` on `macos-latest`  
2. Runs `swift test` on `macos-latest`  
3. If the runner’s Xcode supports it without flaky matrix cost, also `xcodebuild` for an iOS Simulator destination; otherwise document simulator build as a local check  

Also document “how to run tests locally” in README and `docs/contributing.md` so the package is usable offline without GitHub.

---

## 7. Documentation

| Artifact | Purpose |
|----------|---------|
| `README.md` | What the package is, install via SPM, import examples, link to catalog |
| `docs/catalog.md` | Index of all fixes (id, module, status, platforms, one-line summary) |
| `docs/fix-template.md` | Copy-paste checklist for new fixes |
| `docs/contributing.md` | Branching, naming, testing, deprecation rules |
| This design doc | Product decisions and architecture |

---

## 8. Integration with local workspace

- Path: `~/projects/systems/native-ios-fixes`  
- Symlink or entry from `~/projects/ZONE_MAP.md` under **systems** when implementing  
- Git repository root at the package root  
- Default branch: `main`  

Public vs private GitHub hosting is a deployment choice left to the user at push time; the design does not require a remote.

**License:** MIT (permissive, standard for reusable Swift packages). File is `LICENSE` at repo root.

---

## 9. Implementation outline (for planning, not execution yet)

1. Scaffold `Package.swift`, modules, LICENSE, README  
2. Implement `NativeIOSFixesCore` (`FixStatus`, `FixMetadata`, platforms enum)  
3. Implement starter domain fixes (Foundation, SwiftUI, UIKit) with docs  
4. Add unit tests for Core + pure helpers  
5. Write `catalog.md`, `fix-template.md`, `contributing.md`  
6. Add CI workflow  
7. Update `ZONE_MAP.md`  
8. Smoke-test `swift build` / `swift test`  

Detailed task breakdown belongs in the implementation plan after this spec is approved.

---

## 10. Decisions log

| Decision | Choice |
|----------|--------|
| Primary content | Developer code library |
| Distribution | SPM monorepo, multi-product |
| Architecture | Domain modules + Core + umbrella |
| Platforms | Full Apple multiplatform from day one |
| First version | Scaffold + few high-value starter fixes |
| Default fix style | Opt-in public APIs; no global swizzling in v1 |
| Discoverability | `docs/catalog.md` + source DocC comments |

---

## 11. Open items resolved in this spec

| Topic | Resolution |
|-------|------------|
| Empty vs seeded | Seeded lightly (scaffold + starters) |
| Single vs multi product | Multi product by domain |
| iOS-only vs multiplatform | Multiplatform, availability-gated |
| Umbrella package | Yes, optional convenience product |
