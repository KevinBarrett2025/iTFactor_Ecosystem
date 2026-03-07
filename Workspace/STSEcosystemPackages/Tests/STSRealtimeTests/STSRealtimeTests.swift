import XCTest
@testable import STSRealtime

final class STSRealtimeTests: XCTestCase {
    func testModuleName() {
        XCTAssertEqual(STSRealtimeModule.moduleName, "STSRealtime")
    }
}
