import NativeIOSFixesCore

#if canImport(UIKit) && !os(watchOS)
import UIKit

/// Reads usable safe-area insets across multi-window / scene layouts.
///
/// ## Symptom
/// `UIApplication.shared.windows.first?.safeAreaInsets` is wrong with multiple scenes,
/// external displays, or when the key window is not the first window.
///
/// ## Status
/// - **active**
public enum SafeAreaInsetsFix {
    public static let metadata = FixMetadata(
        id: "uikit.safe-area-insets",
        title: "Foreground-scene safe area insets",
        status: .active,
        platforms: [.iOS, .tvOS, .visionOS],
        notes: "Prefers the key window of the foreground active scene."
    )

    /// Best-effort safe area insets for layout that is not view-hierarchy-bound.
    @MainActor
    public static func currentInsets() -> UIEdgeInsets {
        if let window = preferredWindow() {
            return window.safeAreaInsets
        }
        return .zero
    }

    @MainActor
    public static func preferredWindow() -> UIWindow? {
        let scenes = UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .filter { $0.activationState == .foregroundActive }

        for scene in scenes {
            if let key = scene.windows.first(where: \.isKeyWindow) {
                return key
            }
            if let first = scene.windows.first {
                return first
            }
        }

        return UIApplication.shared.windows.first { $0.isKeyWindow }
            ?? UIApplication.shared.windows.first
    }
}

#else

public enum SafeAreaInsetsFix {
    public static let metadata = FixMetadata(
        id: "uikit.safe-area-insets",
        title: "Foreground-scene safe area insets",
        status: .active,
        platforms: [.iOS, .tvOS, .visionOS],
        notes: "UIKit unavailable on this platform; import is a no-op shell."
    )
}

#endif
