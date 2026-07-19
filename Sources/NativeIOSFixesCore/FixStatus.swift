/// Lifecycle of a published workaround in this package.
public enum FixStatus: String, Sendable, CaseIterable, Equatable {
    /// Still recommended for the claimed OS range.
    case active
    /// Prefer another fix or API in this package.
    case superseded
    /// Apple fixed the underlying issue in a later OS; kept for older deployment targets.
    case fixedInOS
}
