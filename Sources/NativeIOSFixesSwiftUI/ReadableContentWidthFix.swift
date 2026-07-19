import NativeIOSFixesCore
import SwiftUI

/// Limits readable measure on wide iPad / Mac / vision canvases.
///
/// ## Symptom
/// Body text stretches edge-to-edge on regular-width size classes, harming readability.
/// Hand-rolled max-width + center frames are reimplemented in every screen.
///
/// ## Status
/// - **active**
public enum ReadableContentWidthFix {
    public static let metadata = FixMetadata(
        id: "swiftui.readable-content-width",
        title: "Readable max width frame",
        status: .active,
        platforms: Set(FixPlatform.allCases),
        notes: "Default max width 672pt (roughly readable column); override per design system."
    )
}

public extension View {
    /// Constrains width for comfortable reading and centers in the parent.
    func nif_readableContentWidth(_ maxWidth: CGFloat = 672) -> some View {
        self
            .frame(maxWidth: maxWidth)
            .frame(maxWidth: .infinity)
    }
}
