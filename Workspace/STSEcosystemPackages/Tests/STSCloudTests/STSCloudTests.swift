import XCTest
@testable import STSCloud

final class STSCloudTests: XCTestCase {
    func testModuleName() {
        XCTAssertEqual(STSCloudModule.moduleName, "STSCloud")
    }
}
