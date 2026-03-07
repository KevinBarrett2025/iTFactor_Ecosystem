import XCTest
@testable import STSVisionCore

final class STSVisionCoreTests: XCTestCase {
    func testModuleName() {
        XCTAssertEqual(STSVisionCoreModule.moduleName, "STSVisionCore")
    }
}
