import XCTest
@testable import STSRenderCore

final class STSRenderCoreTests: XCTestCase {
    func testModuleName() {
        XCTAssertEqual(STSRenderCoreModule.moduleName, "STSRenderCore")
    }
}
