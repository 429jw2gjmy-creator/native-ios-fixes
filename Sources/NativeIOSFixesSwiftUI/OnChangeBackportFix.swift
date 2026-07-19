import NativeIOSFixesCore
import SwiftUI

/// Unified `onChange` that works across the iOS 16 → 17 API split.
///
/// ## Symptom
/// iOS 17 deprecates `onChange(of:perform:)` in favor of
/// `onChange(of:initial:_:)` with old/new values; multi-target apps need dual APIs.
///
/// ## Status
/// - **active**
public enum OnChangeBackportFix {
    public static let metadata = FixMetadata(
        id: "swiftui.onchange-backport",
        title: "onChange single-parameter backport",
        status: .active,
        platforms: Set(FixPlatform.allCases),
        notes: "Exposes nif_onChange(of:_:) with stable single-value closure."
    )
}

public extension View {
    /// Calls `action` with the new value when `value` changes.
    ///
    /// Uses the iOS 17+ two-parameter form under the hood when available, ignoring `old`.
    @ViewBuilder
    func nif_onChange<V: Equatable>(
        of value: V,
        _ action: @escaping (V) -> Void
    ) -> some View {
        if #available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, visionOS 1.0, *) {
            self.onChange(of: value) { _, newValue in
                action(newValue)
            }
        } else {
            self.onChange(of: value, perform: action)
        }
    }
}
