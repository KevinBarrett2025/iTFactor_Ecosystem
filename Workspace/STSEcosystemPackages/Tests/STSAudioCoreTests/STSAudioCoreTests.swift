import XCTest
@testable import STSAudioCore

final class STSAudioCoreTests: XCTestCase {
    func testModuleName() {
        XCTAssertEqual(STSAudioCoreModule.moduleName, "STSAudioCore")
    }
}
