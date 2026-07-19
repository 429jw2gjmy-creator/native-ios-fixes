import Foundation
import NativeIOSFixesCore

/// Workarounds for cooperative cancellation around `Task.sleep`.
///
/// ## Symptom
/// Call sites use `try? await Task.sleep(...)` and swallow `CancellationError`, so cancelled
/// tasks keep running follow-on work as if sleep completed successfully.
///
/// ## Status
/// - **active** — pattern guidance and helpers; not an OS bug, but a widespread correctness trap.
///
/// ## Platforms
/// All concurrency-capable Apple platforms supported by this package.
public enum TaskSleepCancellationFix {
    public static let metadata = FixMetadata(
        id: "foundation.task-sleep-cancellation",
        title: "Task.sleep cancellation-safe helpers",
        status: .active,
        platforms: Set(FixPlatform.allCases),
        notes: "Prefer throwing sleep + checkCancellation over try? that hides CancellationError."
    )

    /// Sleeps for `nanoseconds`, rethrowing `CancellationError` if the task is cancelled.
    ///
    /// Checks cancellation before and after the sleep so callers never treat a cancelled
    /// wait as a successful pause.
    public static func sleepUnlessCancelled(nanoseconds: UInt64) async throws {
        try Task.checkCancellation()
        try await Task.sleep(nanoseconds: nanoseconds)
        try Task.checkCancellation()
    }

    /// Duration-based sleep (iOS 16+ / macOS 13+ family) with the same cancellation guarantees.
    @available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, visionOS 1.0, *)
    public static func sleepUnlessCancelled<C: Clock>(
        for duration: C.Instant.Duration,
        clock: C = ContinuousClock()
    ) async throws {
        try Task.checkCancellation()
        try await clock.sleep(for: duration)
        try Task.checkCancellation()
    }

    /// Sleeps without throwing; returns `false` if the task was cancelled (instead of `true` on success).
    ///
    /// Use when a boolean branch is clearer than `do/catch`, and you must not ignore cancellation.
    @discardableResult
    public static func sleepCancellable(nanoseconds: UInt64) async -> Bool {
        do {
            try await sleepUnlessCancelled(nanoseconds: nanoseconds)
            return true
        } catch is CancellationError {
            return false
        } catch {
            return false
        }
    }
}
