import XCTest
@testable import NativeIOSFixesSwiftUI
import SwiftUI

final class KeyboardDismissScrollTests: XCTestCase {
    func testMetadata() {
        XCTAssertEqual(KeyboardDismissScrollFix.metadata.id, "swiftui.keyboard-dismiss-scroll")
        XCTAssertEqual(KeyboardDismissScrollFix.metadata.status, .active)
    }

    func testModifiersCompile() {
        let view = Text("hello")
            .nif_scrollDismissesKeyboardInteractively()
            .nif_scrollDismissesKeyboardImmediately()
        XCTAssertNotNil(view)
    }
}
