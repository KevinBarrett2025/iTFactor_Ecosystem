import XCTest
@testable import STSUIFoundation

final class STSUIFoundationTests: XCTestCase {
    func testModuleName() {
        XCTAssertEqual(STSUIFoundationModule.moduleName, "STSUIFoundation")
    }
}
