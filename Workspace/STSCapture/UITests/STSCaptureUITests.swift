import XCTest

final class STSCaptureUITests: XCTestCase {
    func testShellLaunchesIntoHomeAndCanSwitchToCaptureMode() {
        let app = XCUIApplication()
        app.launch()

        XCTAssertTrue(app.otherElements["stscapture-root-shell"].waitForExistence(timeout: 5))

        let homeSurface = app.otherElements["stscapture-mode-home"]
        XCTAssertTrue(homeSurface.waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["One authority app, six clear zones"].waitForExistence(timeout: 2))

        let captureButton = app.buttons["stscapture-mode-capture-button"]
        XCTAssertTrue(captureButton.waitForExistence(timeout: 2))
        captureButton.tap()

        let captureSurface = app.otherElements["stscapture-mode-capture"]
        XCTAssertTrue(captureSurface.waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Maintain the most reliable surface in the ecosystem"].waitForExistence(timeout: 2))
    }
}
