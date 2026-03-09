import XCTest

final class STSCaptureUITests: XCTestCase {
    func testShellLaunchesIntoHomeAndCanSwitchAcrossRecoverySessionApprovalAuditRemoteReviewExportAndAppealShells() {
        let app = XCUIApplication()
        app.launch()

        XCTAssertTrue(app.otherElements["stscapture-root-shell"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["Home"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Resume recent work and orient the next authority session."].waitForExistence(timeout: 2))

        let recoveryButton = app.buttons["stscapture-mode-recovery-button"]
        XCTAssertTrue(recoveryButton.waitForExistence(timeout: 2))
        recoveryButton.tap()

        XCTAssertTrue(app.staticTexts["Recovery"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Inspect interrupted local state, diagnose blockers, and choose resume or discard explicitly."].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Choose what can resume locally before anything mutates"].waitForExistence(timeout: 2))

        app.swipeUp()

        XCTAssertTrue(app.staticTexts["Resume interrupted session"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Recent local recovery outcomes remain visible"].waitForExistence(timeout: 2))

        let sessionButton = app.buttons["stscapture-mode-session-button"]
        XCTAssertTrue(sessionButton.waitForExistence(timeout: 2))
        sessionButton.tap()

        XCTAssertTrue(app.staticTexts["Session"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Prepare project context, documents, and live-coach readiness."].waitForExistence(timeout: 2))

        let approvalButton = app.buttons["stscapture-mode-approval-button"]
        XCTAssertTrue(approvalButton.waitForExistence(timeout: 2))
        approvalButton.tap()

        XCTAssertTrue(app.staticTexts["Approval"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Grant, renew, or revoke remote authority with explicit local admin truth."].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Grant, renew, or revoke remote authority without losing local control"].waitForExistence(timeout: 2))

        app.swipeUp()

        XCTAssertTrue(app.staticTexts["Renew director review window"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Recent admin actions and local resets stay visible"].waitForExistence(timeout: 2))

        let auditButton = app.buttons["stscapture-mode-audit-button"]
        XCTAssertTrue(auditButton.waitForExistence(timeout: 2))
        auditButton.tap()

        XCTAssertTrue(app.staticTexts["Audit"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Recovery evidence and trust exceptions stay visible before work continues"].waitForExistence(timeout: 2))

        app.swipeUp()

        XCTAssertTrue(app.staticTexts["Choose the recovery or trust event to inspect"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Recorded outcomes and recall paths stay visible after remediation"].waitForExistence(timeout: 2))

        let remoteButton = app.buttons["stscapture-mode-remote-button"]
        XCTAssertTrue(remoteButton.waitForExistence(timeout: 2))
        remoteButton.tap()

        XCTAssertTrue(app.staticTexts["Remote governance keeps presence visible before authority changes"].waitForExistence(timeout: 2))

        app.swipeUp()

        XCTAssertTrue(app.staticTexts["Choose the exported-proof or authority dispute to review"].waitForExistence(timeout: 2))

        app.swipeUp()

        XCTAssertTrue(app.staticTexts["Governance receipts and acknowledgements stay tied to the dispute"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Decision history keeps overrides and revocations attached to the same trail"].waitForExistence(timeout: 2))

        let reviewButton = app.buttons["stscapture-mode-review-button"]
        XCTAssertTrue(reviewButton.waitForExistence(timeout: 2))
        reviewButton.tap()

        XCTAssertTrue(app.staticTexts["Review"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Inspect takes and launch lightweight post-capture actions."].waitForExistence(timeout: 2))

        let exportButton = app.buttons["stscapture-mode-export-button"]
        XCTAssertTrue(exportButton.waitForExistence(timeout: 2))
        exportButton.tap()

        XCTAssertTrue(app.staticTexts["Export"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Package archive proof bundles, confirm downstream receipts, and keep handoff history local-first."].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Choose an archive handoff bundle and downstream route before transfer begins"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Approval reset evidence packet"].waitForExistence(timeout: 2))

        app.swipeUp()

        XCTAssertTrue(app.staticTexts["Archive receipts and acknowledgements stay attached to the handoff bundle"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Archive handoff history keeps custody and provenance on one trail"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Retry and withheld handoff state stays explicit until archive transfer completes"].waitForExistence(timeout: 2))

        let appealButton = app.buttons["stscapture-mode-appeal-button"]
        XCTAssertTrue(appealButton.waitForExistence(timeout: 2))
        appealButton.tap()

        XCTAssertTrue(app.staticTexts["Appeal"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Challenge governance receipts, route relief evidence, and keep denial or reinstatement history explicit."].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Choose the governance appeal and challenged receipt to inspect"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Governance appeals keep receipt challenges, relief, and bounded outcomes visible"].waitForExistence(timeout: 2))

        app.swipeUp()

        XCTAssertTrue(app.staticTexts["Receipt challenge and requested relief stay explicit on the same appeal"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Appeal evidence stays routed through bounded approval, audit, export, or archive paths"].waitForExistence(timeout: 2))

        app.swipeUp()

        XCTAssertTrue(app.staticTexts["Denial and reinstatement outcomes stay bounded and local-first"].waitForExistence(timeout: 2))
        XCTAssertTrue(app.staticTexts["Governance-appeal history keeps denial, relief, and reinstatement on one trail"].waitForExistence(timeout: 2))
    }
}
