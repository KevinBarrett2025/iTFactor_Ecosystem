import XCTest
@testable import STSPlatformAdapters

final class STSPlatformAdaptersTests: XCTestCase {
    func testModuleName() {
        XCTAssertEqual(STSPlatformAdaptersModule.moduleName, "STSPlatformAdapters")
    }
}
