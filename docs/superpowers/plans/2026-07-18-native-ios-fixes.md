# Native iOS Fixes Implementation Plan

> **For agentic workers:** Implement task-by-task. Steps use checkbox syntax for tracking.

**Goal:** Ship a multi-product SPM monorepo of native Apple framework workarounds with Core, domain modules, umbrella, tests, docs, and CI.

**Architecture:** Domain modules (`SwiftUI`, `UIKit`, `Foundation`) depend on `NativeIOSFixesCore`. Umbrella re-exports all. Platform-gated with `#if canImport` / `@available`.

**Tech Stack:** Swift 5.9+, SPM, XCTest, GitHub Actions (macos-latest).

---

### Task 1: Package scaffold
- [x] Package.swift, LICENSE, README, module sources, tests, docs, CI
- [x] `swift build` / `swift test`
- [x] Update ZONE_MAP

See design: `docs/superpowers/specs/2026-07-18-native-ios-fixes-design.md`
