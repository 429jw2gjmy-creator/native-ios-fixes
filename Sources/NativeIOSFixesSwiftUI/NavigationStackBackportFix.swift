import NativeIOSFixesCore
import SwiftUI

/// Single entry for stack-style navigation across OS versions.
///
/// ## Symptom
/// Apps mix `NavigationView` (deprecated patterns / split bugs) and `NavigationStack`
/// (iOS 16+) with duplicated view hierarchies and inconsistent back-stack behavior.
///
/// ## Status
/// - **active** — uses `NavigationStack` when available, otherwise `NavigationView`.
public enum NavigationStackBackportFix {
    public static let metadata = FixMetadata(
        id: "swiftui.navigation-stack-backport",
        title: "NavigationStack with NavigationView fallback",
        status: .active,
        platforms: Set(FixPlatform.allCases),
        notes: "Prefer one root wrapper so call sites stop branching on OS version."
    )
}

/// Root container that prefers `NavigationStack`, falling back to `NavigationView`.
public struct NIFNavigationContainer<Content: View>: View {
    private let content: Content

    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    public var body: some View {
        if #available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, visionOS 1.0, *) {
            NavigationStack {
                content
            }
        } else {
            NavigationView {
                content
            }
            #if os(iOS)
            .navigationViewStyle(StackNavigationViewStyle())
            #endif
        }
    }
}
