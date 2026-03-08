import XCTest

final class STSCaptureUITests: XCTestCase {
    func testShellLaunchesIntoHomeAndCanSwitchAcrossSessionRemoteReviewAndExportShells() {
        let app = XCUIApplication()
        app.launch()

        XCTAssertTrue(app.otherElements["stscapture-root-shell"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["Home"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Resume recent work and orient the next authority session."].waitForExistence(timeout: 2))

        let sessionButton = app.buttons["stscapture-mode-session-button"]
        XCTAssertTrue(sessionButton.waitForExistence(timeout: 2))
        sessionButton.tap()

        XCTAssertTrue(app.staticTexts["Session"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Prepare project context, documents, and live-coach readiness."].waitForExistence(timeout: 2))

        let remoteButton = app.buttons["stscapture-mode-remote-button"]
        XCTAssertTrue(remoteButton.waitForExistence(timeout: 2))
        remoteButton.tap()

        XCTAssertTrue(app.staticTexts["Remote presence stays visible before any command can land"].waitForExistence(timeout: 2))

        app.swipeUp()

        XCTAssertTrue(app.staticTexts["Remote commands queue up as requests, not silent actions"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Approve pause and note jump?"].waitForExistence(timeout: 2))

        let reviewButton = app.buttons["stscapture-mode-review-button"]
        XCTAssertTrue(reviewButton.waitForExistence(timeout: 2))
        reviewButton.tap()

        XCTAssertTrue(app.staticTexts["Review"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Inspect takes and launch lightweight post-capture actions."].waitForExistence(timeout: 2))

        let exportButton = app.buttons["stscapture-mode-export-button"]
        XCTAssertTrue(exportButton.waitForExistence(timeout: 2))
        exportButton.tap()

        XCTAssertTrue(app.staticTexts["Choose a bounded save or share target"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Save local master"].waitForExistence(timeout: 2))

        app.swipeUp()

        XCTAssertTrue(app.staticTexts["Recent output state stays visible after the handoff"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Reveal latest export"].waitForExistence(timeout: 2))
    }
}
