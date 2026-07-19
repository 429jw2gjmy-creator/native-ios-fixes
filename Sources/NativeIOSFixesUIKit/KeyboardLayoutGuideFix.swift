import NativeIOSFixesCore

#if canImport(UIKit) && !os(watchOS)
import UIKit

/// Helpers for pinning layout to `UIKeyboardLayoutGuide` without fighting safe areas.
///
/// ## Symptom
/// Manual keyboard notification math fights the safe area and home indicator; views jump
/// or leave a gap. `keyboardLayoutGuide` (iOS 15+) is the supported path but easy to misuse
/// when mixed with older bottom-constraint patterns.
///
/// ## Status
/// - **active**
///
/// ## Platforms
/// iOS, iPadOS, tvOS, visionOS (UIKit). Not available on watchOS or pure AppKit macOS.
public enum KeyboardLayoutGuideFix {
    public static let metadata = FixMetadata(
        id: "uikit.keyboard-layout-guide",
        title: "Keyboard layout guide bottom pin",
        status: .active,
        platforms: [.iOS, .tvOS, .visionOS],
        notes: "Pins a view's bottom to the host's keyboardLayoutGuide.topAnchor (iOS 15+)."
    )

    /// Pins `view.bottomAnchor` to the keyboard layout guide top of `host`.
    ///
    /// - Parameters:
    ///   - view: The view that should sit above the keyboard.
    ///   - host: Ancestor view that owns the keyboard layout guide (typically the controller's view).
    ///   - constant: Extra offset (negative moves the view further above the keyboard).
    /// - Returns: The active constraint, or `nil` if the platform path is unavailable.
    @MainActor
    @discardableResult
    public static func pinBottom(
        of view: UIView,
        toKeyboardOf host: UIView,
        constant: CGFloat = 0
    ) -> NSLayoutConstraint? {
        view.translatesAutoresizingMaskIntoConstraints = false
        if #available(iOS 15.0, tvOS 15.0, visionOS 1.0, *) {
            let constraint = view.bottomAnchor.constraint(
                equalTo: host.keyboardLayoutGuide.topAnchor,
                constant: constant
            )
            constraint.isActive = true
            return constraint
        }
        return nil
    }

    /// Pins leading/trailing of `view` to `host` and bottom to the keyboard layout guide.
    @MainActor
    @discardableResult
    public static func pinHorizontalAndBottom(
        of view: UIView,
        toKeyboardOf host: UIView,
        horizontalInset: CGFloat = 0,
        bottomConstant: CGFloat = 0
    ) -> [NSLayoutConstraint] {
        view.translatesAutoresizingMaskIntoConstraints = false
        let leading = view.leadingAnchor.constraint(equalTo: host.leadingAnchor, constant: horizontalInset)
        let trailing = view.trailingAnchor.constraint(equalTo: host.trailingAnchor, constant: -horizontalInset)
        leading.isActive = true
        trailing.isActive = true
        var constraints = [leading, trailing]
        if let bottom = pinBottom(of: view, toKeyboardOf: host, constant: bottomConstant) {
            constraints.append(bottom)
        }
        return constraints
    }
}

#else

/// Stub when UIKit is not linked (e.g. watchOS, pure AppKit macOS).
public enum KeyboardLayoutGuideFix {
    public static let metadata = FixMetadata(
        id: "uikit.keyboard-layout-guide",
        title: "Keyboard layout guide bottom pin",
        status: .active,
        platforms: [.iOS, .tvOS, .visionOS],
        notes: "UIKit unavailable on this platform; import is a no-op shell."
    )
}

#endif
