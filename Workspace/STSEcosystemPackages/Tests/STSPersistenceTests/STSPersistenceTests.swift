import XCTest
@testable import STSPersistence

final class STSPersistenceTests: XCTestCase {
    func testModuleName() {
        XCTAssertEqual(STSPersistenceModule.moduleName, "STSPersistence")
    }
}
