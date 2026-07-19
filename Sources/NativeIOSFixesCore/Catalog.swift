/// Hand-maintained registry of Core-level entries and cross-module IDs known at compile time.
public enum NativeIOSFixesCatalog {
    public static let coreFixMetadata = FixMetadata(
        id: "core.fix-metadata",
        title: "Fix metadata model",
        status: .active,
        platforms: Set(FixPlatform.allCases),
        notes: "Canonical FixMetadata / FixStatus / FixPlatform types shared by all modules."
    )

    /// IDs of shipped fixes (detail lives in each domain module + docs/catalog.md).
    public static let allFixIDs: [String] = [
        "core.fix-metadata",
        "foundation.task-sleep-cancellation",
        "foundation.main-actor-run",
        "foundation.urlsession-cancellation",
        "swiftui.keyboard-dismiss-scroll",
        "swiftui.navigation-stack-backport",
        "swiftui.onchange-backport",
        "swiftui.readable-content-width",
        "uikit.keyboard-layout-guide",
        "uikit.first-responder-resign",
        "uikit.safe-area-insets",
    ]

    /// Back-compat alias.
    public static var starterFixIDs: [String] { allFixIDs }
}
