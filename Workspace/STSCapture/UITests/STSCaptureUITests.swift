import XCTest

final class STSCaptureUITests: XCTestCase {
    func testShellLaunches() {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.staticTexts["STSCapture Shell"].waitForExistence(timeout: 2))
    }
}
