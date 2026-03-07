import XCTest

final class STSDirectorUITests: XCTestCase {
    func testShellLaunches() {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.staticTexts["STSDirector Shell"].waitForExistence(timeout: 2))
    }
}
