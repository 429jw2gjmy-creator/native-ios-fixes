import Foundation
import NativeIOSFixesCore

/// Safer main-actor hopping than ad-hoc `DispatchQueue.main.async` + force-casts.
///
/// ## Symptom
/// Background work updates UI via `DispatchQueue.main.async` without `MainActor`, causing
/// data races under Swift 6 concurrency checks, or uses `MainActor.assumeIsolated` unsafely.
///
/// ## Status
/// - **active**
public enum MainActorRunFix {
    public static let metadata = FixMetadata(
        id: "foundation.main-actor-run",
        title: "MainActor.run convenience for UI-bound work",
        status: .active,
        platforms: Set(FixPlatform.allCases),
        notes: "Prefer MainActor.run over bare DispatchQueue.main for hop + structured concurrency."
    )

    /// Runs `body` on the main actor and returns its result.
    @discardableResult
    public static func run<T: Sendable>(
        _ body: @MainActor @Sendable () throws -> T
    ) async rethrows -> T {
        try await MainActor.run(body: body)
    }

    /// Schedules `body` on the main actor without waiting (fire-and-forget Task).
    public static func schedule(_ body: @MainActor @Sendable @escaping () -> Void) {
        Task { @MainActor in
            body()
        }
    }
}
