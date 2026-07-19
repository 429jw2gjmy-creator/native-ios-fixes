import XCTest
@testable import NativeIOSFixesUIKit

#if canImport(UIKit) && !os(watchOS)
import UIKit
#endif

final class KeyboardLayoutGuideTests: XCTestCase {
    func testMetadata() {
        XCTAssertEqual(KeyboardLayoutGuideFix.metadata.id, "uikit.keyboard-layout-guide")
        XCTAssertEqual(KeyboardLayoutGuideFix.metadata.status, .active)
    }

    #if canImport(UIKit) && !os(watchOS)
    @MainActor
    func testPinBottomActivatesConstraint() {
        let host = UIView(frame: CGRect(x: 0, y: 0, width: 320, height: 480))
        let child = UIView()
        host.addSubview(child)
        let constraint = KeyboardLayoutGuideFix.pinBottom(of: child, toKeyboardOf: host)
        XCTAssertNotNil(constraint)
        XCTAssertTrue(constraint?.isActive == true)
    }
    #endif
}
