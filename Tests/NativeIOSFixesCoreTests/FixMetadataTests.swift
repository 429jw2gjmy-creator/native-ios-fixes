import XCTest
@testable import NativeIOSFixesCore

final class FixMetadataTests: XCTestCase {
    func testFixStatusCases() {
        XCTAssertEqual(FixStatus.allCases.count, 3)
        XCTAssertEqual(FixStatus.active.rawValue, "active")
        XCTAssertEqual(FixStatus.superseded.rawValue, "superseded")
        XCTAssertEqual(FixStatus.fixedInOS.rawValue, "fixedInOS")
    }

    func testFixPlatformCases() {
        XCTAssertEqual(Set(FixPlatform.allCases).count, 5)
    }

    func testMetadataEquality() {
        let a = FixMetadata(
            id: "core.fix-metadata",
            title: "Fix metadata model",
            status: .active,
            platforms: [.iOS, .macOS]
        )
        let b = FixMetadata(
            id: "core.fix-metadata",
            title: "Fix metadata model",
            status: .active,
            platforms: [.iOS, .macOS]
        )
        XCTAssertEqual(a, b)
    }

    func testCatalogStarterIDs() {
        XCTAssertTrue(NativeIOSFixesCatalog.starterFixIDs.contains("core.fix-metadata"))
        XCTAssertEqual(NativeIOSFixesCatalog.coreFixMetadata.status, .active)
        XCTAssertEqual(NativeIOSFixesCatalog.coreFixMetadata.id, "core.fix-metadata")
    }

    func testCatalogHasExpandedSet() {
        XCTAssertGreaterThanOrEqual(NativeIOSFixesCatalog.allFixIDs.count, 11)
        XCTAssertTrue(NativeIOSFixesCatalog.allFixIDs.contains("foundation.main-actor-run"))
        XCTAssertTrue(NativeIOSFixesCatalog.allFixIDs.contains("swiftui.onchange-backport"))
        XCTAssertTrue(NativeIOSFixesCatalog.allFixIDs.contains("uikit.safe-area-insets"))
    }
}
