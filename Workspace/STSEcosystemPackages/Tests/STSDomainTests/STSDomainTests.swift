import XCTest
@testable import STSDomain

final class STSDomainTests: XCTestCase {
    func testModuleName() {
        XCTAssertEqual(STSDomainModule.moduleName, "STSDomain")
    }
}
