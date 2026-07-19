import Foundation

/// Discoverable description of a single workaround.
public struct FixMetadata: Sendable, Equatable {
    /// Stable slug, e.g. `swiftui.scroll-dismisses-keyboard`.
    public let id: String
    public let title: String
    public let status: FixStatus
    public let platforms: Set<FixPlatform>
    public let notes: String?
    public let referenceURL: URL?

    public init(
        id: String,
        title: String,
        status: FixStatus,
        platforms: Set<FixPlatform>,
        notes: String? = nil,
        referenceURL: URL? = nil
    ) {
        self.id = id
        self.title = title
        self.status = status
        self.platforms = platforms
        self.notes = notes
        self.referenceURL = referenceURL
    }
}
