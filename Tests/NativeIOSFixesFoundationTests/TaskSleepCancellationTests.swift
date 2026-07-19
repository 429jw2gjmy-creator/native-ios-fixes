import XCTest
@testable import NativeIOSFixesFoundation

final class TaskSleepCancellationTests: XCTestCase {
    func testMetadata() {
        XCTAssertEqual(TaskSleepCancellationFix.metadata.id, "foundation.task-sleep-cancellation")
        XCTAssertEqual(TaskSleepCancellationFix.metadata.status, .active)
    }

    func testSleepUnlessCancelledCompletes() async throws {
        try await TaskSleepCancellationFix.sleepUnlessCancelled(nanoseconds: 1_000_000)
    }

    func testSleepCancellableReturnsTrueWhenNotCancelled() async {
        let ok = await TaskSleepCancellationFix.sleepCancellable(nanoseconds: 1_000_000)
        XCTAssertTrue(ok)
    }

    func testSleepCancellableReturnsFalseWhenCancelled() async {
        let task = Task {
            await TaskSleepCancellationFix.sleepCancellable(nanoseconds: 500_000_000)
        }
        task.cancel()
        let ok = await task.value
        XCTAssertFalse(ok)
    }
}
