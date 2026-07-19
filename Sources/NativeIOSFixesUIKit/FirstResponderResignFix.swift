import NativeIOSFixesCore

#if canImport(UIKit) && !os(watchOS)
import UIKit

/// Reliable keyboard dismiss without hunting the current first responder.
///
/// ## Symptom
/// `textField.resignFirstResponder()` only works if you hold a reference; multi-field
/// forms leave the keyboard up. `endEditing(true)` on the key window is the robust path
/// but easy to mis-wire under multi-scene apps.
///
/// ## Status
/// - **active**
public enum FirstResponderResignFix {
    public static let metadata = FixMetadata(
        id: "uikit.first-responder-resign",
        title: "Scene-aware resign first responder",
        status: .active,
        platforms: [.iOS, .tvOS, .visionOS],
        notes: "Ends editing on the relevant window scene rather than deprecated shared keyWindow alone."
    )

    /// Resigns first responder for the app's foreground active window(s).
    @MainActor
    public static func resign() {
        let scenes = UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .filter { $0.activationState == .foregroundActive }

        if scenes.isEmpty {
            // Fallback for older single-window contexts / tests.
            UIApplication.shared.windows.forEach { $0.endEditing(true) }
            return
        }

        for scene in scenes {
            for window in scene.windows {
                window.endEditing(true)
            }
        }
    }

    /// Ends editing starting from a specific view's window.
    @MainActor
    public static func resign(from view: UIView) {
        view.window?.endEditing(true) ?? resign()
    }
}

#else

public enum FirstResponderResignFix {
    public static let metadata = FixMetadata(
        id: "uikit.first-responder-resign",
        title: "Scene-aware resign first responder",
        status: .active,
        platforms: [.iOS, .tvOS, .visionOS],
        notes: "UIKit unavailable on this platform; import is a no-op shell."
    )
}

#endif
