/// Hand-maintained registry of Core-level entries and cross-module IDs known at compile time.
public enum NativeIOSFixesCatalog {
    public static let coreFixMetadata = FixMetadata(
        id: "core.fix-metadata",
        title: "Fix metadata model",
        status: .active,
        platforms: Set(FixPlatform.allCases),
        notes: "Canonical FixMetadata / FixStatus / FixPlatform types shared by all modules."
    )

    /// IDs of starter fixes shipped in v1 (full detail lives in each domain module + docs/catalog.md).
    public static let starterFixIDs: [String] = [
        "core.fix-metadata",
        "foundation.task-sleep-cancellation",
        "swiftui.keyboard-dismiss-scroll",
        "uikit.keyboard-layout-guide",
    ]
}
