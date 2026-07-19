#!/usr/bin/env zsh
# Layout smoke check when `swift build` is unavailable (e.g. CLT-only host).
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

required=(
  Package.swift
  LICENSE
  README.md
  Sources/NativeIOSFixesCore/FixMetadata.swift
  Sources/NativeIOSFixesCore/FixStatus.swift
  Sources/NativeIOSFixesCore/FixPlatform.swift
  Sources/NativeIOSFixesCore/Catalog.swift
  Sources/NativeIOSFixesFoundation/TaskSleepCancellationFix.swift
  Sources/NativeIOSFixesFoundation/MainActorRunFix.swift
  Sources/NativeIOSFixesFoundation/URLSessionCancellationFix.swift
  Sources/NativeIOSFixesSwiftUI/KeyboardDismissScrollFix.swift
  Sources/NativeIOSFixesSwiftUI/NavigationStackBackportFix.swift
  Sources/NativeIOSFixesSwiftUI/OnChangeBackportFix.swift
  Sources/NativeIOSFixesSwiftUI/ReadableContentWidthFix.swift
  Sources/NativeIOSFixesUIKit/KeyboardLayoutGuideFix.swift
  Sources/NativeIOSFixesUIKit/FirstResponderResignFix.swift
  Sources/NativeIOSFixesUIKit/SafeAreaInsetsFix.swift
  Sources/NativeIOSFixes/Exports.swift
  Tests/NativeIOSFixesCoreTests/FixMetadataTests.swift
  Tests/NativeIOSFixesFoundationTests/TaskSleepCancellationTests.swift
  Tests/NativeIOSFixesSwiftUITests/KeyboardDismissScrollTests.swift
  Tests/NativeIOSFixesUIKitTests/KeyboardLayoutGuideTests.swift
  docs/catalog.md
  docs/contributing.md
  docs/fix-template.md
  .github/workflows/ci.yml
)

missing=0
for f in "${required[@]}"; do
  if [[ ! -f "$f" ]]; then
    echo "MISSING: $f"
    missing=1
  fi
done

if [[ $missing -ne 0 ]]; then
  echo "Structure check FAILED"
  exit 1
fi

echo "Structure check OK ($(print -l ${required[@]} | wc -l | tr -d ' ') required files present)"
echo "Next: install full Xcode, then run: swift build && swift test"
