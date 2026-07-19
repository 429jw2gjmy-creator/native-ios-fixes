import NativeIOSFixesCore
import SwiftUI

/// Cross-version helper for dismissing the keyboard when the user scrolls.
///
/// ## Symptom
/// Keyboard stays up over scrollable content; `scrollDismissesKeyboard` is only available
/// from iOS 16 / macOS 13 and behavior differs by mode (`.immediately` vs `.interactively`).
///
/// ## Status
/// - **active** on older OS: no-op passthrough so call sites stay uniform.
/// - Prefer system API when available.
///
/// ## Platforms
/// SwiftUI platforms in this package (iOS, macOS, tvOS, watchOS, visionOS).
public enum KeyboardDismissScrollFix {
    public static let metadata = FixMetadata(
        id: "swiftui.keyboard-dismiss-scroll",
        title: "Scroll-dismisses-keyboard availability helper",
        status: .active,
        platforms: Set(FixPlatform.allCases),
        notes: "Applies scrollDismissesKeyboard when available; identity View otherwise."
    )
}

public extension View {
    /// Applies interactive keyboard dismiss-on-scroll when the OS supports it.
    ///
    /// On older OS versions this is a no-op so you can write one modifier chain for all
    /// deployment targets.
    @ViewBuilder
    func nif_scrollDismissesKeyboardInteractively() -> some View {
        if #available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, visionOS 1.0, *) {
            self.scrollDismissesKeyboard(.interactively)
        } else {
            self
        }
    }

    /// Applies immediate keyboard dismiss-on-scroll when the OS supports it.
    @ViewBuilder
    func nif_scrollDismissesKeyboardImmediately() -> some View {
        if #available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, visionOS 1.0, *) {
            self.scrollDismissesKeyboard(.immediately)
        } else {
            self
        }
    }
}
