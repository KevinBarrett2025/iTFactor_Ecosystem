import XCTest
@testable import STSScriptCore

final class STSScriptCoreTests: XCTestCase {
    func testModuleName() {
        XCTAssertEqual(STSScriptCoreModule.moduleName, "STSScriptCore")
    }
}
