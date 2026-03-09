import XCTest

@testable import STSCapture

final class STSCaptureTests: XCTestCase {
    func testFrozenModeSetMatchesPhase3Contract() {
        XCTAssertEqual(
            CaptureShellMode.allCases.map(\.rawValue),
            ["home", "recovery", "session", "approval", "audit", "remote", "capture", "review", "export", "appeal", "library", "settings"]
        )

        XCTAssertEqual(CaptureShellMode.home.nextMode, .recovery)
        XCTAssertEqual(CaptureShellMode.recovery.nextMode, .session)
        XCTAssertEqual(CaptureShellMode.session.nextMode, .approval)
        XCTAssertEqual(CaptureShellMode.approval.nextMode, .audit)
        XCTAssertEqual(CaptureShellMode.audit.nextMode, .remote)
        XCTAssertEqual(CaptureShellMode.remote.nextMode, .capture)
        XCTAssertEqual(CaptureShellMode.capture.nextMode, .review)
        XCTAssertEqual(CaptureShellMode.review.nextMode, .export)
        XCTAssertEqual(CaptureShellMode.export.nextMode, .appeal)
        XCTAssertEqual(CaptureShellMode.appeal.nextMode, .library)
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
            ["entry-recovery", "entry-session", "entry-capture", "entry-review"]
        )
        XCTAssertEqual(experience.modeEntryCards.map(\.mode), [.recovery, .session, .capture, .review])
        XCTAssertEqual(experience.defaultRecentWorkID, "recent-work-1")
        XCTAssertEqual(experience.recentWork.map(\.resumeMode), [.recovery, .session, .review])
    }

    func testRecoveryShellSeedsCandidatesDiagnosticsDecisionsAndOutcomes() {
        let experience = CaptureShellExperience.preview

        XCTAssertEqual(experience.defaultRecoveryCandidateID, "recovery-interrupted-session")
        XCTAssertEqual(
            experience.recoveryCandidates.map(\.id),
            ["recovery-interrupted-session", "recovery-coach-handoff", "recovery-pip-attachment"]
        )
        XCTAssertEqual(
            experience.recoveryCandidates.map(\.resumeMode),
            [.session, .export, .review]
        )
        XCTAssertEqual(
            experience.recoveryCandidates.map(\.severity),
            [.recoverable, .attention, .blocked]
        )
        XCTAssertEqual(
            experience.recoveryIssues.map(\.severity),
            [.attention, .blocked, .recoverable]
        )
        XCTAssertEqual(
            experience.recoveryDecisions.map(\.kind),
            [.resume, .salvage, .discard]
        )
        XCTAssertEqual(
            experience.recoveryOutcomes.map(\.state),
            [.restored, .staged, .discarded]
        )
        XCTAssertEqual(experience.recoveryCandidate(with: "recovery-coach-handoff")?.resumeMode, .export)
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

    func testApprovalShellSeedsRosterRequestsAndOutcomes() {
        let experience = CaptureShellExperience.preview

        XCTAssertEqual(experience.defaultApprovalParticipantID, "approval-mason-expiring")
        XCTAssertEqual(experience.defaultApprovalAdminRequestID, "approval-renew-mason")
        XCTAssertEqual(
            experience.approvalParticipants.map(\.id),
            ["approval-mason-expiring", "approval-zoe-pending", "approval-reader-limited", "approval-producer-revoked"]
        )
        XCTAssertEqual(
            experience.approvalParticipants.map(\.state),
            [.expiring, .pending, .limited, .revoked]
        )
        XCTAssertEqual(
            experience.approvalAdminRequests.map(\.id),
            ["approval-renew-mason", "approval-grant-zoe"]
        )
        XCTAssertEqual(
            experience.approvalAdminRequests.map(\.trustLevel),
            [.guarded, .elevated]
        )
        XCTAssertEqual(
            experience.approvalOutcomes.map(\.state),
            [.renewed, .revoked, .reset]
        )
        XCTAssertEqual(experience.approvalParticipant(with: "approval-zoe-pending")?.nextActionLabel, "Grant or deny coaching window")
        XCTAssertEqual(experience.approvalAdminRequest(with: "approval-grant-zoe")?.requestedDurationLabel, "Grant for current session")
    }

    func testAuditShellSeedsLedgerEvidenceRemediationAndOutcomes() {
        let experience = CaptureShellExperience.preview

        XCTAssertEqual(experience.defaultAuditEventID, "audit-breach-approval-reset")
        XCTAssertEqual(
            experience.auditEvents.map(\.id),
            ["audit-breach-approval-reset", "audit-exception-handoff-drop", "audit-recovery-preview-cleanup"]
        )
        XCTAssertEqual(
            experience.auditEvents.map(\.eventKind),
            [.breach, .exception, .recovery]
        )
        XCTAssertEqual(
            experience.auditEvents.map(\.severity),
            [.breach, .exception, .notice]
        )
        XCTAssertEqual(
            experience.auditEvents.map(\.closureState),
            [.remediating, .open, .closed]
        )
        XCTAssertEqual(
            experience.auditEvidenceGroups(for: "audit-breach-approval-reset").map(\.id),
            ["audit-group-approval-ledger", "audit-group-queued-requests", "audit-group-session-status"]
        )
        XCTAssertEqual(
            experience.auditRemediations(for: "audit-breach-approval-reset").map(\.state),
            [.active]
        )
        XCTAssertEqual(
            experience.auditOutcomes(for: "audit-exception-handoff-drop").map(\.state),
            [.recalled]
        )
        XCTAssertEqual(experience.auditEvent(with: "audit-recovery-preview-cleanup")?.recallLabel, "Recall the cleanup snapshot from the local audit ledger")
    }

    func testRemoteShellSeedsPresenceQueueAndConfirmationState() {
        let experience = CaptureShellExperience.preview

        XCTAssertEqual(
            experience.remotePresence.map(\.id),
            ["coach-zoe", "reader-ipad"]
        )
        XCTAssertEqual(
            experience.remotePresence.map(\.state),
            [.awaitingApproval, .limitedAuthority]
        )
        XCTAssertEqual(experience.defaultRemoteRequestID, "pause-note-jump")
        XCTAssertEqual(
            experience.remoteCommandRequests.map(\.id),
            ["pause-note-jump", "prompt-slowdown", "mark-alternate"]
        )
        XCTAssertEqual(
            experience.remoteCommandRequests.map(\.trustLevel),
            [.elevated, .guarded, .advisory]
        )
        XCTAssertEqual(
            experience.remoteCommandRequests.map(\.status),
            [.heldForConfirmation, .ready, .waiting]
        )
        XCTAssertTrue(experience.remoteCommandRequests[0].requiresLocalConfirmation)
        XCTAssertEqual(experience.remoteCommandRequests[0].confirmationTitle, "Approve pause and note jump?")
        XCTAssertEqual(experience.remoteTrustStateLabel, "Local authority enforced")
        XCTAssertEqual(
            experience.remoteCommandOutcomes.map(\.status),
            [.applied, .declined, .queued]
        )
    }

    func testExportShellSeedsProfilesResultsAndFollowOnActions() {
        let experience = CaptureShellExperience.preview

        XCTAssertEqual(experience.defaultExportProfileID, "export-files-master")
        XCTAssertEqual(
            experience.exportProfiles.map(\.id),
            ["export-files-master", "export-share-preview", "export-coach-handoff"]
        )
        XCTAssertEqual(
            experience.exportProfiles.map(\.destinationKind),
            [.files, .shareSheet, .coachHandoff]
        )
        XCTAssertEqual(experience.exportProfiles[0].estimatedSizeLabel, "412 MB")
        XCTAssertEqual(
            experience.exportResults.map(\.status),
            [.saved, .shared, .retryNeeded]
        )
        XCTAssertEqual(
            experience.exportActions.map(\.id),
            ["export-reveal-files", "export-retry-handoff", "export-clean-preview"]
        )
        XCTAssertEqual(experience.exportProfile(with: "export-share-preview")?.destinationKind, .shareSheet)
    }

    func testArchiveHandoffShellSeedsAcknowledgementsAndHistory() {
        let experience = CaptureShellExperience.preview

        XCTAssertEqual(experience.defaultAuditExportBundleID, "audit-export-approval-reset")
        XCTAssertEqual(
            experience.auditExportBundles.map(\.id),
            ["audit-export-approval-reset", "audit-export-coach-handoff", "audit-export-cleanup-closure"]
        )
        XCTAssertEqual(
            experience.auditExportBundles.map(\.state),
            [.ready, .heldForRetry, .withheld]
        )
        XCTAssertEqual(experience.auditExportBundle(with: "audit-export-coach-handoff")?.profileID, "export-coach-handoff")
        XCTAssertEqual(
            experience.auditExportBundleReceipts(for: "audit-export-approval-reset").map(\.status),
            [.issued]
        )
        XCTAssertEqual(
            experience.auditExportBundleReceipts(for: "audit-export-cleanup-closure").map(\.status),
            [.shared]
        )
        XCTAssertEqual(
            experience.auditExportBundleRetries(for: "audit-export-coach-handoff").map(\.state),
            [.ready]
        )
        XCTAssertEqual(
            experience.auditProvenanceSeal(for: "audit-export-approval-reset")?.sealLabel,
            "Seal: local reset lineage preserved"
        )
        XCTAssertEqual(
            experience.archiveHandoffAcknowledgements.map(\.id),
            ["archive-ack-approval-reset", "archive-ack-coach-handoff", "archive-ack-cleanup-closure"]
        )
        XCTAssertEqual(
            experience.archiveHandoffAcknowledgements(for: "audit-export-approval-reset").map(\.state),
            [.pendingArchiveReceipt]
        )
        XCTAssertEqual(
            experience.archiveHandoffHistory.map(\.id),
            ["archive-history-approval-reset", "archive-history-coach-handoff", "archive-history-cleanup-closure"]
        )
        XCTAssertEqual(
            experience.archiveHandoffHistory(for: "audit-export-coach-handoff").map(\.state),
            [.retryRecorded]
        )
        XCTAssertEqual(
            experience.archiveHandoffBoundaryLabel,
            "Archive handoff keeps downstream custody visible without widening into cloud upload or archive-center behavior."
        )
        XCTAssertEqual(
            experience.archiveReceiptPolicyLabel,
            "Archive receipts, acknowledgements, and retry history stay attached to the same bundle trail so downstream custody never feels implied."
        )
    }

    func testRemoteGovernanceShellSeedsDisputesResolutionsReceiptsAndHistory() {
        let experience = CaptureShellExperience.preview

        XCTAssertEqual(experience.defaultRemoteGovernanceDisputeID, "remote-dispute-coach-handoff")
        XCTAssertEqual(
            experience.remoteGovernanceDisputes.map(\.id),
            ["remote-dispute-coach-handoff", "remote-dispute-approval-reset", "remote-dispute-cleanup-closure"]
        )
        XCTAssertEqual(
            experience.remoteGovernanceDisputes.map(\.state),
            [.pendingAcknowledgement, .overrideReview, .closedLocally]
        )
        XCTAssertEqual(
            experience.remoteAuthorityResolutions(for: "remote-dispute-approval-reset").map(\.state),
            [.revokedLocally]
        )
        XCTAssertEqual(
            experience.remoteGovernanceReceipts(for: "remote-dispute-coach-handoff").map(\.state),
            [.pendingAcknowledgement]
        )
        XCTAssertEqual(
            experience.remoteDecisionHistory(for: "remote-dispute-cleanup-closure").map(\.state),
            [.acknowledgedRemotely]
        )
        XCTAssertEqual(
            experience.remoteGovernanceDispute(with: "remote-dispute-coach-handoff")?.exportProofLabel,
            "Coach handoff retry packet"
        )
        XCTAssertEqual(
            experience.remoteGovernanceBoundaryLabel,
            "Governance receipts can acknowledge remote review, but they never reopen control without a fresh local decision."
        )
        XCTAssertEqual(
            experience.remoteAcknowledgementPolicyLabel,
            "Acknowledgement, override, and revoke history stays attached to the same dispute trail so exported proof never becomes implicit."
        )
    }

    func testGovernanceAppealShellSeedsReliefRoutingDecisionsAndHistory() {
        let experience = CaptureShellExperience.preview

        XCTAssertEqual(experience.defaultGovernanceAppealID, "appeal-coach-retry-ack")
        XCTAssertEqual(
            experience.governanceAppeals.map(\.id),
            ["appeal-coach-retry-ack", "appeal-approval-reset-relief", "appeal-cleanup-reinstatement"]
        )
        XCTAssertEqual(
            experience.governanceAppeals.map(\.state),
            [.receiptChallenged, .reliefReview, .reinstatedWithBounds]
        )
        XCTAssertEqual(
            experience.governanceAppealReliefRequests(for: "appeal-coach-retry-ack").map(\.state),
            [.pendingReview]
        )
        XCTAssertEqual(
            experience.governanceAppealEvidenceRoutes(for: "appeal-approval-reset-relief").map(\.state),
            [.routedToReview]
        )
        XCTAssertEqual(
            experience.governanceAppealDecisions(for: "appeal-cleanup-reinstatement").map(\.state),
            [.reinstatedWithLimits]
        )
        XCTAssertEqual(
            experience.governanceAppealHistory(for: "appeal-approval-reset-relief").map(\.state),
            [.reliefRecorded]
        )
        XCTAssertEqual(
            experience.governanceAppeal(with: "appeal-coach-retry-ack")?.challengedReceiptLabel,
            "GOV-241-retry-ack.pending"
        )
        XCTAssertEqual(
            experience.governanceAppealBoundaryLabel,
            "Appeals can challenge receipts and request relief, but they never bypass local denial or reopen sealed authority paths implicitly."
        )
        XCTAssertEqual(
            experience.governanceAppealRoutingPolicyLabel,
            "Appeal evidence stays attached to the same audit, export, and archive trails so routing remains explicit."
        )
        XCTAssertEqual(
            experience.governanceAppealReinstatementPolicyLabel,
            "Denial, bounded relief, and reinstatement history stay on one appeal trail so reopened access never looks automatic."
        )
    }

    func testReviewShellSeedsTakeListAndDetailOrdering() {
        let experience = CaptureShellExperience.preview

        XCTAssertEqual(experience.defaultReviewTakeID, "take-callback-a")
        XCTAssertEqual(experience.defaultReviewCompareTakeID, "take-callback-b")
        XCTAssertEqual(
            experience.reviewTakes.map(\.id),
            ["take-callback-a", "take-callback-b", "take-closeup-pip"]
        )
        XCTAssertEqual(experience.reviewTakes[0].quickActions, ["SmartFill", "PiP", "Export"])
        XCTAssertEqual(experience.reviewTakes[0].ownerDecisionLabel, "Keep")
        XCTAssertEqual(experience.reviewTakes[0].coachFeedbackLabel, "Advisory ready")
        XCTAssertEqual(
            experience.reviewTakes[0].compareOptions.map(\.takeID),
            ["take-callback-b", "take-closeup-pip"]
        )
        XCTAssertEqual(
            experience.reviewTakes[0].linkedItems.map(\.kind),
            [.note, .coachFeedback, .scriptReference]
        )
        XCTAssertEqual(
            experience.reviewTakes[0].nextActions.map(\.id),
            ["retry-session", "keep-current", "favorite-handoff", "local-export"]
        )
        XCTAssertTrue(experience.reviewTakes[1].focusPoints.contains("Prompt timing needs one pass check"))
        XCTAssertEqual(experience.reviewTakes[2].linkedItems.map(\.kind), [.note, .scriptReference])
        XCTAssertEqual(experience.defaultReviewCompareTakeID(for: "take-closeup-pip"), "take-callback-a")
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

    func testRemoteModePanelsAndMetricsReflectGovernanceDisputeLaw() {
        let experience = CaptureShellExperience.preview

        let remotePanels = experience.panels(for: .remote)
        XCTAssertEqual(
            remotePanels.map(\.id),
            ["panel-remote-governance", "panel-remote-history"]
        )
        XCTAssertTrue(remotePanels[0].bulletPoints.contains("Coach handoff packet disputed after retry hold: Awaiting acknowledgement · Issue retry acknowledgement without reopening remote authority"))
        XCTAssertEqual(remotePanels[0].footer, "Governance receipts can acknowledge remote review, but they never reopen control without a fresh local decision.")
        XCTAssertEqual(remotePanels[1].footer, "Acknowledgement, override, and revoke history stays attached to the same dispute trail so exported proof never becomes implicit.")

        let remoteMetrics = experience.statusMetrics(for: .remote)
        XCTAssertEqual(
            remoteMetrics.map(\.id),
            ["metric-remote-disputes", "metric-remote-acknowledgements", "metric-remote-history"]
        )
        XCTAssertEqual(remoteMetrics[0].value, "3 tracked")
        XCTAssertEqual(remoteMetrics[1].value, "1 pending")
        XCTAssertEqual(remoteMetrics[2].value, "3 recorded")
    }

    func testApprovalModePanelsAndMetricsReflectVisibleAdminLaw() {
        let experience = CaptureShellExperience.preview

        let approvalPanels = experience.panels(for: .approval)
        XCTAssertEqual(
            approvalPanels.map(\.id),
            ["panel-approval-roster", "panel-approval-governance"]
        )
        XCTAssertTrue(approvalPanels[0].bulletPoints.contains("Mason Park: Expiring soon · Expires in 12m"))
        XCTAssertEqual(approvalPanels[1].footer, "Revoking or resetting remote authority clears queued elevated requests locally before any reconnect path begins.")

        let approvalMetrics = experience.statusMetrics(for: .approval)
        XCTAssertEqual(
            approvalMetrics.map(\.id),
            ["metric-approval-active", "metric-approval-expiring", "metric-approval-outcomes"]
        )
        XCTAssertEqual(approvalMetrics[0].value, "2 live")
        XCTAssertEqual(approvalMetrics[1].value, "1 soon")
        XCTAssertEqual(approvalMetrics[2].value, "3")
    }

    func testAuditModePanelsAndMetricsReflectRecoveryEvidenceAndClosureTruth() {
        let experience = CaptureShellExperience.preview

        let auditPanels = experience.panels(for: .audit)
        XCTAssertEqual(
            auditPanels.map(\.id),
            ["panel-audit-ledger", "panel-audit-remediation"]
        )
        XCTAssertTrue(auditPanels[0].bulletPoints.contains("Approval reset after repeated pause escalation: Remediating · Approval reset trail + queued command transcript"))
        XCTAssertEqual(auditPanels[1].footer, "Recall stays local-first: evidence can route back to Recovery or Export, but never silently reopens remote authority.")

        let auditMetrics = experience.statusMetrics(for: .audit)
        XCTAssertEqual(
            auditMetrics.map(\.id),
            ["metric-audit-events", "metric-audit-breaches", "metric-audit-remediation"]
        )
        XCTAssertEqual(auditMetrics[0].value, "3 events")
        XCTAssertEqual(auditMetrics[1].value, "1 breach")
        XCTAssertEqual(auditMetrics[2].value, "2 active")
    }

    func testExportModePanelsAndMetricsReflectArchiveHandoffTruth() {
        let experience = CaptureShellExperience.preview

        let exportPanels = experience.panels(for: .export)
        XCTAssertEqual(
            exportPanels.map(\.id),
            ["panel-export-archive-handoff", "panel-export-archive-history"]
        )
        let panelBulletPoints = exportPanels[0].bulletPoints
        XCTAssertEqual(panelBulletPoints.count, 3)
        XCTAssertTrue(panelBulletPoints.contains("Approval reset evidence packet: Ready to seal · Receipt stays local until a fresh grant exists"))
        XCTAssertTrue(panelBulletPoints.contains("Coach handoff retry packet: Held for retry · Retry receipt required before the packet can leave the app"))
        XCTAssertTrue(panelBulletPoints.contains("Cleanup closure packet: Withheld locally · Withheld locally unless the actor explicitly shares the summary"))
        XCTAssertEqual(exportPanels[1].title, "Receipts, acknowledgements, and retries stay on the same archive trail")
        XCTAssertEqual(exportPanels[0].footer, "Archive handoff keeps downstream custody visible without widening into cloud upload or archive-center behavior.")
        XCTAssertEqual(exportPanels[1].footer, "Archive receipts, acknowledgements, and retry history stay attached to the same bundle trail so downstream custody never feels implied.")

        let exportMetrics = experience.statusMetrics(for: .export)
        XCTAssertEqual(
            exportMetrics.map(\.id),
            ["metric-export-handoffs", "metric-export-archive-receipts", "metric-export-archive-history"]
        )
        XCTAssertEqual(exportMetrics[0].value, "3 staged")
        XCTAssertEqual(exportMetrics[1].value, "1 pending")
        XCTAssertEqual(exportMetrics[2].value, "3 recorded")
    }

    func testAppealModePanelsAndMetricsReflectReceiptChallengeLaw() {
        let experience = CaptureShellExperience.preview

        let appealPanels = experience.panels(for: .appeal)
        XCTAssertEqual(
            appealPanels.map(\.id),
            ["panel-appeal-summary", "panel-appeal-history"]
        )
        XCTAssertTrue(appealPanels[0].bulletPoints.contains("Retry-only receipt challenge stays bound to archive handoff: Receipt challenged · Acknowledge retry-only handoff without reopening live authority"))
        XCTAssertEqual(appealPanels[0].footer, "Appeals can challenge receipts and request relief, but they never bypass local denial or reopen sealed authority paths implicitly.")
        XCTAssertEqual(appealPanels[1].footer, "Denial, bounded relief, and reinstatement history stay on one appeal trail so reopened access never looks automatic.")

        let appealMetrics = experience.statusMetrics(for: .appeal)
        XCTAssertEqual(
            appealMetrics.map(\.id),
            ["metric-appeal-open", "metric-appeal-relief", "metric-appeal-history"]
        )
        XCTAssertEqual(appealMetrics[0].value, "3 tracked")
        XCTAssertEqual(appealMetrics[1].value, "1 pending")
        XCTAssertEqual(appealMetrics[2].value, "3 recorded")
    }

    func testRecoveryModePanelsAndMetricsReflectExplicitLocalRestoreTruth() {
        let experience = CaptureShellExperience.preview

        let recoveryPanels = experience.panels(for: .recovery)
        XCTAssertEqual(
            recoveryPanels.map(\.id),
            ["panel-recovery-summary", "panel-recovery-decisions"]
        )
        XCTAssertTrue(recoveryPanels[0].bulletPoints.contains("Interrupted callback session: Resume available · Resume in Session"))
        XCTAssertEqual(recoveryPanels[1].footer, "Recovered state never silently restores remote authority or account-linked delivery.")

        let recoveryMetrics = experience.statusMetrics(for: .recovery)
        XCTAssertEqual(
            recoveryMetrics.map(\.id),
            ["metric-recovery-candidates", "metric-recovery-blocked", "metric-recovery-outcomes"]
        )
        XCTAssertEqual(recoveryMetrics[0].value, "3 visible")
        XCTAssertEqual(recoveryMetrics[1].value, "1")
        XCTAssertEqual(recoveryMetrics[2].value, "3")
    }

    func testReviewModeMetricsReflectCompareFeedbackAndTakeCount() {
        let experience = CaptureShellExperience.preview

        let reviewMetrics = experience.statusMetrics(for: .review)
        XCTAssertEqual(
            reviewMetrics.map(\.id),
            ["metric-review-compare", "metric-review-feedback", "metric-review-takes"]
        )
        XCTAssertEqual(reviewMetrics[0].value, "2 alternates")
        XCTAssertEqual(reviewMetrics[1].value, "2 advisory")
        XCTAssertEqual(reviewMetrics[2].value, "3")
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
