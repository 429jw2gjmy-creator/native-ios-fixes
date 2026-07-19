# Contributing

## Rules of thumb

1. **Opt-in APIs** — callers apply a helper or modifier; do not swizzle globally in v1.
2. **Document the bug** — symptom, OS range, status (`active` / `superseded` / `fixedInOS`).
3. **Multiplatform** — package must build on macOS; gate UIKit/SwiftUI-only code.
4. **Catalog** — every public fix gets a `docs/catalog.md` row and `FixMetadata`.
5. **No private APIs** unless isolated, documented as high risk, and explicitly justified.

## Local workflow

```bash
swift build
swift test
```

## Deprecation

When Apple ships a real fix:

1. Set `status` to `.fixedInOS` and note the OS version in `notes`.
2. Keep the API so older deployment targets still compile.
3. Remove only in a major version after a documented migration window.

## Versioning

- **major** — breaking public API  
- **minor** — new fixes / additive APIs  
- **patch** — docs, tests, non-API bugfixes  

## Layout

See the design spec under `docs/superpowers/specs/`.
