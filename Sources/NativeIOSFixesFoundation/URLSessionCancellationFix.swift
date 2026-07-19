import Foundation
import NativeIOSFixesCore

/// Ties URLSession tasks to structured concurrency cancellation.
///
/// ## Symptom
/// `URLSession.data(from:)` / `data(for:)` continue after the parent `Task` is cancelled,
/// or wrappers ignore `URLError.cancelled` and surface generic failures.
///
/// ## Status
/// - **active**
public enum URLSessionCancellationFix {
    public static let metadata = FixMetadata(
        id: "foundation.urlsession-cancellation",
        title: "URLSession data with cooperative cancellation",
        status: .active,
        platforms: Set(FixPlatform.allCases),
        notes: "Checks Task cancellation before request; maps cancel errors consistently."
    )

    /// Performs a data request, checking cooperative cancellation first.
    ///
    /// - Throws: `CancellationError` when the task is cancelled (including mapped URL cancel).
    public static func data(
        for request: URLRequest,
        session: URLSession = .shared
    ) async throws -> (Data, URLResponse) {
        try Task.checkCancellation()
        do {
            return try await session.data(for: request)
        } catch let error as URLError where error.code == .cancelled {
            throw CancellationError()
        }
    }

    /// Convenience for GET by URL.
    public static func data(
        from url: URL,
        session: URLSession = .shared
    ) async throws -> (Data, URLResponse) {
        try await data(for: URLRequest(url: url), session: session)
    }
}
