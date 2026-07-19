# Fix template checklist

Use this when adding a workaround.

## 1. Identity

- [ ] Stable ID: `<domain>.<kebab-name>` (e.g. `swiftui.list-selection-reset`)
- [ ] Public type or namespace name: `PascalCase` + `Fix` suffix when it is a single concern
- [ ] Module: Core / Foundation / SwiftUI / UIKit (or new domain module + `Package.swift` product)

## 2. Source

- [ ] File under `Sources/NativeIOSFixes<Domain>/`
- [ ] Doc comments: **Symptom**, **Status**, **Platforms**, optional reference URL
- [ ] `public static let metadata = FixMetadata(...)`
- [ ] Opt-in API only (no global swizzling by default)
- [ ] `@available` / `#if canImport` so other platforms still build
- [ ] `@MainActor` on UI entry points

## 3. Tests

- [ ] Metadata ID/status assertion
- [ ] Pure logic unit tests, or compile-smoke test for View modifiers
- [ ] UIKit tests wrapped in `#if canImport(UIKit) && !os(watchOS)`

## 4. Docs

- [ ] Row in `docs/catalog.md`
- [ ] Starter ID list in `NativeIOSFixesCatalog` if this is a highlighted fix
- [ ] README example only if the API is a primary showcase

## 5. Ship

- [ ] `swift build` / `swift test`
- [ ] Semver: new fix → minor; breaking API → major
