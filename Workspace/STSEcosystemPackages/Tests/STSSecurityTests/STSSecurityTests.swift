import XCTest
@testable import STSSecurity

final class STSSecurityTests: XCTestCase {
    func testModuleName() {
        XCTAssertEqual(STSSecurityModule.moduleName, "STSSecurity")
    }
}
