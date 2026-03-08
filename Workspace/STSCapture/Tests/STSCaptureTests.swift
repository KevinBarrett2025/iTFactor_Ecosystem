import XCTest

@testable import STSCapture

final class STSCaptureTests: XCTestCase {
    func testFrozenModeSetMatchesPhase3Contract() {
        XCTAssertEqual(
            CaptureShellMode.allCases.map(\.rawValue),
            ["home", "session", "capture", "review", "library", "settings"]
        )

        XCTAssertEqual(CaptureShellMode.home.nextMode, .session)
        XCTAssertEqual(CaptureShellMode.session.nextMode, .capture)
        XCTAssertEqual(CaptureShellMode.capture.nextMode, .review)
        XCTAssertEqual(CaptureShellMode.review.nextMode, .library)
        XCTAssertEqual(CaptureShellMode.library.nextMode, .settings)
        XCTAssertEqual(CaptureShellMode.settings.nextMode, .home)
    }

    func testPreviewExperienceUsesFrozenPackageBackedSeams() {
        let experience = CaptureShellExperience.preview

        XCTAssertEqual(experience.versionMarker.contractVersion.rawValue, "1.0.0")
        XCTAssertEqual(experience.versionMarker.designLanguageRevision, "capture-shell-v1")
        XCTAssertEqual(experience.importRequest.source.kind.rawValue, "photo_library")
        XCTAssertEqual(experience.importRequest.requestID.rawValue, "platform-import-request-capture-home")
        XCTAssertTrue(experience.accessPolicy.requiresExplicitUserIntent)
        XCTAssertTrue(experience.accessPolicy.isSatisfied)
        XCTAssertEqual(experience.accessPolicy.requiredCapabilities.count, 3)
    }

    func testHomeShellSeedsEntryCardsAndResumeTargets() {
        let experience = CaptureShellExperience.preview

        XCTAssertEqual(
            experience.modeEntryCards.map(\.id),
            ["entry-session", "entry-capture", "entry-review"]
        )
        XCTAssertEqual(experience.modeEntryCards.map(\.mode), [.session, .capture, .review])
        XCTAssertEqual(experience.defaultRecentWorkID, "recent-work-1")
        XCTAssertEqual(experience.recentWork.map(\.resumeMode), [.review, .session, .session])
    }

    func testSessionShellSeedsPrepChecklistJoinRequestsAndDocuments() {
        let experience = CaptureShellExperience.preview

        XCTAssertEqual(
            experience.sessionPrepChecklist.map(\.id),
            ["project-context", "documents", "teleprompter", "approval"]
        )
        XCTAssertEqual(
            experience.sessionPrepChecklist.map(\.state),
            [.ready, .ready, .pending, .attention]
        )
        XCTAssertEqual(
            experience.joinRequests.map(\.id),
            ["join-coach-zoe", "join-reader-ipad"]
        )
        XCTAssertEqual(
            experience.sessionDocuments.map(\.id),
            ["document-sides", "document-notes", "document-breakdown"]
        )
    }

    func testReviewShellSeedsTakeListAndDetailOrdering() {
        let experience = CaptureShellExperience.preview

        XCTAssertEqual(experience.defaultReviewTakeID, "take-callback-a")
        XCTAssertEqual(
            experience.reviewTakes.map(\.id),
            ["take-callback-a", "take-callback-b", "take-closeup-pip"]
        )
        XCTAssertEqual(experience.reviewTakes[0].quickActions, ["SmartFill", "PiP", "Export"])
        XCTAssertTrue(experience.reviewTakes[1].focusPoints.contains("Prompt timing needs one pass check"))
    }

    func testCaptureModePanelsAndMetricsReflectAuthorityHudShell() {
        let experience = CaptureShellExperience.preview

        let capturePanels = experience.panels(for: .capture)
        XCTAssertEqual(
            capturePanels.map(\.id),
            ["panel-capture-authority", "panel-capture-surface"]
        )
        XCTAssertTrue(capturePanels[0].bulletPoints.contains("Recording state: Ready to roll"))
        XCTAssertTrue(capturePanels[0].bulletPoints.contains("Remote coach connected: yes"))

        let captureMetrics = experience.statusMetrics(for: .capture)
        XCTAssertEqual(
            captureMetrics.map(\.id),
            ["metric-capture-record", "metric-capture-coach", "metric-capture-teleprompter"]
        )
        XCTAssertEqual(captureMetrics[0].value, "Ready to roll")
        XCTAssertEqual(captureMetrics[1].value, "Connected")
        XCTAssertEqual(captureMetrics[2].value, "Tracked with local override")
    }

    func testSettingsModeSurfacesTrustAndVersionState() {
        let experience = CaptureShellExperience.preview

        let settingsPanels = experience.panels(for: .settings)
        XCTAssertEqual(
            settingsPanels.map(\.id),
            ["panel-settings-trust", "panel-settings-preferences"]
        )
        XCTAssertEqual(settingsPanels[0].footer, "Local-first truth remains mandatory even when network or cloud services degrade.")

        let settingsMetrics = experience.statusMetrics(for: .settings)
        XCTAssertEqual(settingsMetrics[0].title, "Trust")
        XCTAssertEqual(settingsMetrics[0].value, "Ready")
        XCTAssertEqual(settingsMetrics[2].value, experience.versionMarker.contractVersion.rawValue)
    }
}
