import XCTest
@testable import STSMediaGraph

final class STSMediaGraphTests: XCTestCase {
    func testModuleName() {
        XCTAssertEqual(STSMediaGraphModule.moduleName, "STSMediaGraph")
    }
}
