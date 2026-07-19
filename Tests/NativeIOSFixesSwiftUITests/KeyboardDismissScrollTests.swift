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
            .nif_onChange(of: 1) { _ in }
            .nif_readableContentWidth()
        XCTAssertNotNil(view)
    }

    func testNavigationAndOnChangeMetadata() {
        XCTAssertEqual(KeyboardDismissScrollFix.metadata.id, "swiftui.keyboard-dismiss-scroll")
        XCTAssertEqual(NavigationStackBackportFix.metadata.id, "swiftui.navigation-stack-backport")
        XCTAssertEqual(OnChangeBackportFix.metadata.id, "swiftui.onchange-backport")
        XCTAssertEqual(ReadableContentWidthFix.metadata.id, "swiftui.readable-content-width")
    }

    func testNavigationContainerCompiles() {
        let root = NIFNavigationContainer {
            Text("root")
        }
        XCTAssertNotNil(root)
    }
}
