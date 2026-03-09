import Foundation

import STSPlatformAdapters
import STSUIFoundation

enum CaptureShellMode: String, CaseIterable, Identifiable {
    case home = "home"
    case recovery = "recovery"
    case session = "session"
    case approval = "approval"
    case audit = "audit"
    case remote = "remote"
    case capture = "capture"
    case review = "review"
    case export = "export"
    case appeal = "appeal"
    case library = "library"
    case settings = "settings"

    var id: String { rawValue }

    var title: String {
        switch self {
        case .home: "Home"
        case .recovery: "Recovery"
        case .session: "Session"
        case .approval: "Approval"
        case .audit: "Audit"
        case .remote: "Remote"
        case .capture: "Capture"
        case .review: "Review"
        case .export: "Export"
        case .appeal: "Appeal"
        case .library: "Library"
        case .settings: "Settings"
        }
    }

    var subtitle: String {
        switch self {
        case .home:
            "Resume recent work and orient the next authority session."
        case .recovery:
            "Inspect interrupted local state, diagnose blockers, and choose resume or discard explicitly."
        case .session:
            "Prepare project context, documents, and live-coach readiness."
        case .approval:
            "Grant, renew, or revoke remote authority with explicit local admin truth."
        case .audit:
            "Review recovery evidence, breaches, and local remediation before authority continues."
        case .remote:
            "Review remote disputes, acknowledgements, and local-first authority resolutions before commands can reopen control."
        case .capture:
            "Hold the actor-safe authority surface for recording and prompt truth."
        case .review:
            "Inspect takes and launch lightweight post-capture actions."
        case .export:
            "Package archive proof bundles, confirm downstream receipts, and keep handoff history local-first."
        case .appeal:
            "Challenge governance receipts, route relief evidence, and keep denial or reinstatement history explicit."
        case .library:
            "Browse scripts, references, and media context without leaving the authority app."
        case .settings:
            "Expose trust, permissions, and capture defaults with clear local truth."
        }
    }

    var symbolName: String {
        switch self {
        case .home: "house"
        case .recovery: "arrow.trianglehead.clockwise"
        case .session: "person.2.wave.2"
        case .approval: "checkmark.shield"
        case .audit: "doc.text.magnifyingglass"
        case .remote: "dot.radiowaves.left.and.right"
        case .capture: "record.circle"
        case .review: "play.square.stack"
        case .export: "square.and.arrow.up"
        case .appeal: "arrow.uturn.backward.circle"
        case .library: "books.vertical"
        case .settings: "slider.horizontal.3"
        }
    }

    var accessibilityIdentifier: String {
        "stscapture-mode-\(rawValue)"
    }

    var actionIdentifier: String {
        "stscapture-mode-\(rawValue)-button"
    }

    var nextMode: CaptureShellMode {
        switch self {
        case .home: .recovery
        case .recovery: .session
        case .session: .approval
        case .approval: .audit
        case .audit: .remote
        case .remote: .capture
        case .capture: .review
        case .review: .export
        case .export: .appeal
        case .appeal: .library
        case .library: .settings
        case .settings: .home
    }
    }
}

struct CaptureShellMetric: Identifiable, Hashable {
    let id: String
    let title: String
    let value: String
    let symbolName: String
}

struct CaptureShellPanel: Identifiable, Hashable {
    let id: String
    let eyebrow: String
    let title: String
    let summary: String
    let bulletPoints: [String]
    let footer: String?
}

struct CaptureRecentWorkItem: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let status: String
    let resumeMode: CaptureShellMode

    var accessibilityIdentifier: String {
        "stscapture-recent-work-\(id)"
    }
}

struct CaptureModeEntryCard: Identifiable, Hashable {
    let id: String
    let mode: CaptureShellMode
    let title: String
    let summary: String
    let badge: String

    var accessibilityIdentifier: String {
        "stscapture-home-entry-\(id)"
    }
}

enum CapturePrepState: String, Hashable {
    case ready = "ready"
    case pending = "pending"
    case attention = "attention"

    var title: String {
        switch self {
        case .ready: "Ready"
        case .pending: "Pending"
        case .attention: "Attention"
        }
    }

    var symbolName: String {
        switch self {
        case .ready: "checkmark.circle.fill"
        case .pending: "clock.fill"
        case .attention: "exclamationmark.triangle.fill"
        }
    }
}

struct CaptureSessionPrepItem: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let state: CapturePrepState

    var accessibilityIdentifier: String {
        "stscapture-session-prep-\(id)"
    }
}

struct CaptureJoinRequest: Identifiable, Hashable {
    let id: String
    let displayName: String
    let role: String
    let requestedScope: String
    let status: String

    var accessibilityIdentifier: String {
        "stscapture-session-\(id)"
    }
}

enum CaptureRemotePresenceState: String, Hashable {
    case connected = "Connected"
    case awaitingApproval = "Awaiting approval"
    case limitedAuthority = "Limited authority"

    var symbolName: String {
        switch self {
        case .connected: "dot.radiowaves.left.and.right"
        case .awaitingApproval: "person.badge.clock"
        case .limitedAuthority: "lock.shield"
        }
    }
}

struct CaptureRemotePresence: Identifiable, Hashable {
    let id: String
    let displayName: String
    let role: String
    let connectionLabel: String
    let authorityScope: String
    let detail: String
    let state: CaptureRemotePresenceState

    var accessibilityIdentifier: String {
        "stscapture-remote-presence-\(id)"
    }
}

enum CaptureRemoteRequestTrustLevel: String, Hashable {
    case advisory = "Advisory"
    case guarded = "Guarded"
    case elevated = "Elevated"

    var requiresLocalConfirmation: Bool {
        self == .elevated
    }
}

enum CaptureRemoteRequestStatus: String, Hashable {
    case waiting = "Waiting"
    case heldForConfirmation = "Held for local confirm"
    case ready = "Ready after review"
}

struct CaptureRemoteCommandRequest: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let requestedBy: String
    let commandLabel: String
    let trustLevel: CaptureRemoteRequestTrustLevel
    let status: CaptureRemoteRequestStatus
    let confirmationTitle: String?
    let confirmationDetail: String?
    let impactLabel: String?
    let responseWindowLabel: String?

    var requiresLocalConfirmation: Bool {
        trustLevel.requiresLocalConfirmation
    }

    var accessibilityIdentifier: String {
        "stscapture-remote-request-\(id)"
    }
}

enum CaptureRemoteOutcomeStatus: String, Hashable {
    case applied = "Applied"
    case declined = "Declined"
    case queued = "Queued"
}

struct CaptureRemoteCommandOutcome: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let status: CaptureRemoteOutcomeStatus
    let trustLevel: CaptureRemoteRequestTrustLevel
    let timestampLabel: String

    var accessibilityIdentifier: String {
        "stscapture-remote-outcome-\(id)"
    }
}

enum CaptureRemoteGovernanceDisputeState: String, Hashable {
    case pendingAcknowledgement = "Awaiting acknowledgement"
    case overrideReview = "Override review"
    case closedLocally = "Closed locally"
}

struct CaptureRemoteGovernanceDispute: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let remotePartyLabel: String
    let exportProofLabel: String
    let requestedResolutionLabel: String
    let state: CaptureRemoteGovernanceDisputeState

    var accessibilityIdentifier: String {
        "stscapture-remote-governance-dispute-\(id)"
    }
}

enum CaptureRemoteAuthorityResolutionState: String, Hashable {
    case reviewLocally = "Review locally"
    case overrideApplied = "Override applied"
    case revokedLocally = "Revoked locally"
}

struct CaptureRemoteAuthorityResolution: Identifiable, Hashable {
    let id: String
    let disputeID: String
    let title: String
    let detail: String
    let state: CaptureRemoteAuthorityResolutionState
    let ownerLabel: String
    let nextStepLabel: String

    var accessibilityIdentifier: String {
        "stscapture-remote-resolution-\(id)"
    }
}

enum CaptureRemoteGovernanceReceiptState: String, Hashable {
    case pendingAcknowledgement = "Awaiting acknowledgement"
    case acknowledgedRemotely = "Acknowledged remotely"
    case overrideNoticeIssued = "Override notice issued"
}

struct CaptureRemoteGovernanceReceipt: Identifiable, Hashable {
    let id: String
    let disputeID: String
    let title: String
    let detail: String
    let state: CaptureRemoteGovernanceReceiptState
    let timestampLabel: String
    let receiptLabel: String
    let acknowledgementLabel: String

    var accessibilityIdentifier: String {
        "stscapture-remote-governance-receipt-\(id)"
    }
}

enum CaptureRemoteDecisionHistoryState: String, Hashable {
    case loggedLocally = "Logged locally"
    case acknowledgedRemotely = "Acknowledged remotely"
    case revocationRecorded = "Revocation recorded"
}

struct CaptureRemoteDecisionHistoryEntry: Identifiable, Hashable {
    let id: String
    let disputeID: String
    let title: String
    let detail: String
    let state: CaptureRemoteDecisionHistoryState
    let timestampLabel: String
    let actorLabel: String
    let artifactLabel: String

    var accessibilityIdentifier: String {
        "stscapture-remote-decision-history-\(id)"
    }
}

enum CaptureApprovalAuthorityState: String, Hashable {
    case pending = "Pending decision"
    case limited = "Limited access"
    case expiring = "Expiring soon"
    case revoked = "Revoked"
}

struct CaptureApprovalParticipant: Identifiable, Hashable {
    let id: String
    let displayName: String
    let role: String
    let grantedScope: String
    let windowLabel: String
    let detail: String
    let nextActionLabel: String
    let state: CaptureApprovalAuthorityState

    var accessibilityIdentifier: String {
        "stscapture-approval-participant-\(id)"
    }
}

struct CaptureApprovalAdminRequest: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let requestedBy: String
    let requestedScope: String
    let requestedDurationLabel: String
    let trustLevel: CaptureRemoteRequestTrustLevel
    let decisionLabel: String
    let consequenceLabel: String

    var accessibilityIdentifier: String {
        "stscapture-approval-request-\(id)"
    }
}

enum CaptureApprovalOutcomeState: String, Hashable {
    case granted = "Granted locally"
    case renewed = "Renewed locally"
    case revoked = "Revoked locally"
    case reset = "Reset locally"
}

struct CaptureApprovalOutcome: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let state: CaptureApprovalOutcomeState
    let timestampLabel: String
    let artifactLabel: String

    var accessibilityIdentifier: String {
        "stscapture-approval-outcome-\(id)"
    }
}

enum CaptureAuditSeverity: String, Hashable {
    case notice = "Notice"
    case exception = "Exception"
    case breach = "Breach"
}

enum CaptureAuditEventKind: String, Hashable {
    case recovery = "Recovery Ledger"
    case exception = "Exception Review"
    case breach = "Breach Review"

    var symbolName: String {
        switch self {
        case .recovery:
            "arrow.trianglehead.clockwise"
        case .exception:
            "exclamationmark.circle"
        case .breach:
            "shield"
        }
    }
}

enum CaptureAuditClosureState: String, Hashable {
    case open = "Open"
    case remediating = "Remediating"
    case closed = "Closed"
}

struct CaptureAuditEvent: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let eventKind: CaptureAuditEventKind
    let severity: CaptureAuditSeverity
    let closureState: CaptureAuditClosureState
    let eventWindowLabel: String
    let evidenceSummary: String
    let recallLabel: String

    var accessibilityIdentifier: String {
        "stscapture-audit-event-\(id)"
    }
}

struct CaptureAuditEvidenceGroup: Identifiable, Hashable {
    let id: String
    let eventID: String
    let title: String
    let detail: String
    let artifactLabel: String
    let badge: String
    let symbolName: String

    var accessibilityIdentifier: String {
        "stscapture-audit-evidence-\(id)"
    }
}

enum CaptureAuditRemediationState: String, Hashable {
    case queued = "Queued locally"
    case active = "Active"
    case closed = "Closed"
}

struct CaptureAuditRemediation: Identifiable, Hashable {
    let id: String
    let eventID: String
    let title: String
    let detail: String
    let state: CaptureAuditRemediationState
    let ownerLabel: String
    let nextStepLabel: String

    var accessibilityIdentifier: String {
        "stscapture-audit-remediation-\(id)"
    }
}

enum CaptureAuditOutcomeState: String, Hashable {
    case recorded = "Recorded locally"
    case closed = "Closed locally"
    case recalled = "Recalled locally"
}

struct CaptureAuditOutcome: Identifiable, Hashable {
    let id: String
    let eventID: String
    let title: String
    let detail: String
    let state: CaptureAuditOutcomeState
    let timestampLabel: String
    let artifactLabel: String
    let recallLabel: String

    var accessibilityIdentifier: String {
        "stscapture-audit-outcome-\(id)"
    }
}

struct CaptureSessionDocument: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let kindLabel: String

    var accessibilityIdentifier: String {
        "stscapture-session-document-\(id)"
    }
}

enum CaptureReviewLinkKind: String, Hashable {
    case note = "Note"
    case coachFeedback = "Coach Feedback"
    case scriptReference = "Script Reference"

    var symbolName: String {
        switch self {
        case .note: "note.text"
        case .coachFeedback: "message.badge.waveform"
        case .scriptReference: "doc.text.magnifyingglass"
        }
    }
}

struct CaptureReviewCompareOption: Identifiable, Hashable {
    let id: String
    let takeID: String
    let title: String
    let detail: String
    let badge: String
}

struct CaptureReviewLink: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let kind: CaptureReviewLinkKind
    let badge: String

    var accessibilityIdentifier: String {
        "stscapture-review-link-\(id)"
    }
}

struct CaptureReviewNextAction: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let symbolName: String
    let badge: String

    var accessibilityIdentifier: String {
        "stscapture-review-action-\(id)"
    }
}

struct CaptureReviewTake: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let durationLabel: String
    let status: String
    let ownerDecisionLabel: String
    let coachFeedbackLabel: String
    let focusPoints: [String]
    let quickActions: [String]
    let compareOptions: [CaptureReviewCompareOption]
    let linkedItems: [CaptureReviewLink]
    let nextActions: [CaptureReviewNextAction]

    var accessibilityIdentifier: String {
        "stscapture-review-take-\(id)"
    }
}

enum CaptureRecoverySeverity: String, Hashable {
    case recoverable = "Recoverable"
    case attention = "Needs attention"
    case blocked = "Blocked"
}

struct CaptureRecoveryCandidate: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let artifactLabel: String
    let statusLabel: String
    let salvageabilityLabel: String
    let resumeMode: CaptureShellMode
    let severity: CaptureRecoverySeverity

    var accessibilityIdentifier: String {
        "stscapture-recovery-candidate-\(id)"
    }
}

struct CaptureRecoveryIssue: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let resolutionHint: String
    let severity: CaptureRecoverySeverity

    var accessibilityIdentifier: String {
        "stscapture-recovery-issue-\(id)"
    }
}

enum CaptureRecoveryDecisionKind: String, Hashable {
    case resume = "Resume"
    case salvage = "Salvage"
    case discard = "Discard"

    var symbolName: String {
        switch self {
        case .resume: "arrow.clockwise.circle.fill"
        case .salvage: "shippingbox.circle.fill"
        case .discard: "trash.circle.fill"
        }
    }
}

struct CaptureRecoveryDecision: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let kind: CaptureRecoveryDecisionKind
    let badge: String

    var accessibilityIdentifier: String {
        "stscapture-recovery-decision-\(id)"
    }
}

enum CaptureRecoveryOutcomeState: String, Hashable {
    case restored = "Restored locally"
    case staged = "Staged for salvage"
    case discarded = "Discarded locally"
}

struct CaptureRecoveryOutcome: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let state: CaptureRecoveryOutcomeState
    let timestampLabel: String

    var accessibilityIdentifier: String {
        "stscapture-recovery-outcome-\(id)"
    }
}

enum CaptureExportDestinationKind: String, Hashable {
    case files = "Files"
    case shareSheet = "Share Sheet"
    case coachHandoff = "Coach Handoff"

    var symbolName: String {
        switch self {
        case .files: "folder.badge.plus"
        case .shareSheet: "square.and.arrow.up"
        case .coachHandoff: "person.crop.rectangle.stack"
        }
    }
}

struct CaptureExportProfile: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let destinationKind: CaptureExportDestinationKind
    let outputSummary: String
    let guardrail: String
    let estimatedSizeLabel: String
    let badge: String

    var accessibilityIdentifier: String {
        "stscapture-export-profile-\(id)"
    }
}

enum CaptureExportResultStatus: String, Hashable {
    case saved = "Saved"
    case shared = "Shared"
    case retryNeeded = "Retry needed"
    case cleaned = "Cleaned"
}

struct CaptureExportResult: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let status: CaptureExportResultStatus
    let destinationKind: CaptureExportDestinationKind
    let timestampLabel: String
    let artifactLabel: String

    var accessibilityIdentifier: String {
        "stscapture-export-result-\(id)"
    }
}

struct CaptureExportAction: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let symbolName: String
    let badge: String

    var accessibilityIdentifier: String {
        "stscapture-export-action-\(id)"
    }
}

enum CaptureAuditExportBundleState: String, Hashable {
    case ready = "Ready to seal"
    case heldForRetry = "Held for retry"
    case withheld = "Withheld locally"
}

struct CaptureAuditExportBundle: Identifiable, Hashable {
    let id: String
    let eventID: String
    let profileID: String
    let title: String
    let detail: String
    let state: CaptureAuditExportBundleState
    let packetSummary: String
    let receiptLabel: String
    let provenanceLabel: String
    let badge: String

    var accessibilityIdentifier: String {
        "stscapture-audit-export-bundle-\(id)"
    }
}

enum CaptureAuditExportReceiptStatus: String, Hashable {
    case issued = "Receipt issued"
    case shared = "Shared with receipt"
    case retryRequired = "Retry required"
}

struct CaptureAuditExportReceipt: Identifiable, Hashable {
    let id: String
    let bundleID: String
    let title: String
    let detail: String
    let status: CaptureAuditExportReceiptStatus
    let destinationKind: CaptureExportDestinationKind
    let timestampLabel: String
    let receiptLabel: String
    let artifactLabel: String

    var accessibilityIdentifier: String {
        "stscapture-audit-export-receipt-\(id)"
    }
}

enum CaptureAuditExportRetryState: String, Hashable {
    case ready = "Ready to retry"
    case blocked = "Blocked locally"
    case withheld = "Withheld locally"
}

struct CaptureAuditExportRetry: Identifiable, Hashable {
    let id: String
    let bundleID: String
    let title: String
    let detail: String
    let state: CaptureAuditExportRetryState
    let failureLabel: String
    let nextStepLabel: String

    var accessibilityIdentifier: String {
        "stscapture-audit-export-retry-\(id)"
    }
}

enum CaptureArchiveHandoffAcknowledgementState: String, Hashable {
    case pendingArchiveReceipt = "Awaiting archive receipt"
    case acknowledgedByArchive = "Acknowledged by archive"
    case withheldLocally = "Withheld locally"
}

struct CaptureArchiveHandoffAcknowledgement: Identifiable, Hashable {
    let id: String
    let bundleID: String
    let title: String
    let detail: String
    let state: CaptureArchiveHandoffAcknowledgementState
    let timestampLabel: String
    let archiveLabel: String
    let acknowledgementLabel: String

    var accessibilityIdentifier: String {
        "stscapture-archive-handoff-acknowledgement-\(id)"
    }
}

enum CaptureArchiveHandoffHistoryState: String, Hashable {
    case stagedLocally = "Staged locally"
    case transferredToArchive = "Transferred to archive"
    case retryRecorded = "Retry recorded"
}

struct CaptureArchiveHandoffHistoryEntry: Identifiable, Hashable {
    let id: String
    let bundleID: String
    let title: String
    let detail: String
    let state: CaptureArchiveHandoffHistoryState
    let timestampLabel: String
    let actorLabel: String
    let artifactLabel: String

    var accessibilityIdentifier: String {
        "stscapture-archive-handoff-history-\(id)"
    }
}

enum CaptureGovernanceAppealState: String, Hashable {
    case receiptChallenged = "Receipt challenged"
    case reliefReview = "Relief under review"
    case reinstatedWithBounds = "Reinstated with bounds"
}

struct CaptureGovernanceAppeal: Identifiable, Hashable {
    let id: String
    let disputeID: String
    let bundleID: String
    let title: String
    let detail: String
    let remotePartyLabel: String
    let challengedReceiptLabel: String
    let requestedReliefLabel: String
    let state: CaptureGovernanceAppealState

    var accessibilityIdentifier: String {
        "stscapture-governance-appeal-\(id)"
    }
}

enum CaptureGovernanceReliefState: String, Hashable {
    case pendingReview = "Pending relief review"
    case corridorOffered = "Relief corridor offered"
    case deniedLocally = "Relief denied locally"
}

struct CaptureGovernanceAppealReliefRequest: Identifiable, Hashable {
    let id: String
    let appealID: String
    let title: String
    let detail: String
    let state: CaptureGovernanceReliefState
    let challengeLabel: String
    let requestedByLabel: String
    let nextStepLabel: String

    var accessibilityIdentifier: String {
        "stscapture-governance-appeal-relief-\(id)"
    }
}

enum CaptureGovernanceEvidenceRouteState: String, Hashable {
    case sealedForAppeal = "Sealed for appeal"
    case routedToReview = "Routed to review"
    case retainedLocally = "Retained locally"
}

struct CaptureGovernanceAppealEvidenceRoute: Identifiable, Hashable {
    let id: String
    let appealID: String
    let title: String
    let detail: String
    let state: CaptureGovernanceEvidenceRouteState
    let evidenceLabel: String
    let routeLabel: String
    let destinationLabel: String

    var accessibilityIdentifier: String {
        "stscapture-governance-appeal-route-\(id)"
    }
}

enum CaptureGovernanceAppealDecisionState: String, Hashable {
    case heldAtBoundary = "Held at boundary"
    case deniedLocally = "Denied locally"
    case reinstatedWithLimits = "Reinstated with limits"
}

struct CaptureGovernanceAppealDecision: Identifiable, Hashable {
    let id: String
    let appealID: String
    let title: String
    let detail: String
    let state: CaptureGovernanceAppealDecisionState
    let ownerLabel: String
    let effectLabel: String

    var accessibilityIdentifier: String {
        "stscapture-governance-appeal-decision-\(id)"
    }
}

enum CaptureGovernanceAppealHistoryState: String, Hashable {
    case filedLocally = "Filed locally"
    case reliefRecorded = "Relief recorded"
    case reinstatementLogged = "Reinstatement logged"
}

struct CaptureGovernanceAppealHistoryEntry: Identifiable, Hashable {
    let id: String
    let appealID: String
    let title: String
    let detail: String
    let state: CaptureGovernanceAppealHistoryState
    let timestampLabel: String
    let actorLabel: String
    let artifactLabel: String

    var accessibilityIdentifier: String {
        "stscapture-governance-appeal-history-\(id)"
    }
}

struct CaptureAuditProvenanceSeal: Identifiable, Hashable {
    let id: String
    let bundleID: String
    let title: String
    let detail: String
    let sealLabel: String
    let artifactLabel: String
    let recallLabel: String

    var accessibilityIdentifier: String {
        "stscapture-audit-provenance-\(id)"
    }
}

struct CaptureShellExperience {
    let versionMarker: UIFoundationVersionMarker
    let importRequest: PlatformMediaImportRequest
    let accessPolicy: ExternalMediaAccessPolicy
    let primaryStyle: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle
    let cardStyle: PlatformPrimitiveStyle
    let liveCoachConnected: Bool
    let connectionQualityLabel: String
    let recordingStateLabel: String
    let teleprompterModeLabel: String
    let watchRemoteStatus: String
    let projectTitle: String
    let sessionTitle: String
    let joinCode: String
    let pendingJoinRequests: Int
    let freeStorageLabel: String
    let modeEntryCards: [CaptureModeEntryCard]
    let recentWork: [CaptureRecentWorkItem]
    let recoveryCandidates: [CaptureRecoveryCandidate]
    let recoveryIssues: [CaptureRecoveryIssue]
    let recoveryDecisions: [CaptureRecoveryDecision]
    let recoveryOutcomes: [CaptureRecoveryOutcome]
    let sessionPrepChecklist: [CaptureSessionPrepItem]
    let joinRequests: [CaptureJoinRequest]
    let sessionDocuments: [CaptureSessionDocument]
    let approvalParticipants: [CaptureApprovalParticipant]
    let approvalAdminRequests: [CaptureApprovalAdminRequest]
    let approvalOutcomes: [CaptureApprovalOutcome]
    let auditEvents: [CaptureAuditEvent]
    let auditEvidenceGroups: [CaptureAuditEvidenceGroup]
    let auditRemediations: [CaptureAuditRemediation]
    let auditOutcomes: [CaptureAuditOutcome]
    let auditGovernanceBoundaryLabel: String
    let auditRecallPolicyLabel: String
    let remotePresence: [CaptureRemotePresence]
    let remoteCommandRequests: [CaptureRemoteCommandRequest]
    let remoteCommandOutcomes: [CaptureRemoteCommandOutcome]
    let remoteGovernanceDisputes: [CaptureRemoteGovernanceDispute]
    let remoteAuthorityResolutions: [CaptureRemoteAuthorityResolution]
    let remoteGovernanceReceipts: [CaptureRemoteGovernanceReceipt]
    let remoteDecisionHistory: [CaptureRemoteDecisionHistoryEntry]
    let remoteTrustStateLabel: String
    let remoteApprovalPolicyLabel: String
    let remoteGovernanceBoundaryLabel: String
    let remoteAcknowledgementPolicyLabel: String
    let approvalResetPolicyLabel: String
    let reviewTakes: [CaptureReviewTake]
    let exportProfiles: [CaptureExportProfile]
    let exportResults: [CaptureExportResult]
    let exportActions: [CaptureExportAction]
    let auditExportBundles: [CaptureAuditExportBundle]
    let auditExportReceipts: [CaptureAuditExportReceipt]
    let auditExportRetries: [CaptureAuditExportRetry]
    let auditProvenanceSeals: [CaptureAuditProvenanceSeal]
    let archiveHandoffAcknowledgements: [CaptureArchiveHandoffAcknowledgement]
    let archiveHandoffHistory: [CaptureArchiveHandoffHistoryEntry]
    let archiveHandoffBoundaryLabel: String
    let archiveReceiptPolicyLabel: String
    let governanceAppeals: [CaptureGovernanceAppeal]
    let governanceAppealReliefRequests: [CaptureGovernanceAppealReliefRequest]
    let governanceAppealEvidenceRoutes: [CaptureGovernanceAppealEvidenceRoute]
    let governanceAppealDecisions: [CaptureGovernanceAppealDecision]
    let governanceAppealHistory: [CaptureGovernanceAppealHistoryEntry]
    let governanceAppealBoundaryLabel: String
    let governanceAppealRoutingPolicyLabel: String
    let governanceAppealReinstatementPolicyLabel: String

    static let preview: CaptureShellExperience = {
        let now = Date(timeIntervalSince1970: 1_700_000_000)
        let photoRead = try! PlatformAccessRequirement(
            capability: .photoLibraryRead,
            purpose: .sourceRead,
            acceptedStatuses: [.authorized, .limited]
        )
        let shareHandoff = try! PlatformAccessRequirement(
            capability: .shareSheetHandoff,
            purpose: .bridgeHandoff,
            acceptedStatuses: [.authorized]
        )
        let filesExport = try! PlatformAccessRequirement(
            capability: .filesExport,
            purpose: .destinationWrite,
            acceptedStatuses: [.authorized]
        )
        let policy = ExternalMediaAccessPolicy(
            requiresExplicitUserIntent: true,
            preservesUserOwnership: true,
            allowOpenInPlace: false,
            allowBackgroundContinuation: false,
            requirements: [photoRead, shareHandoff, filesExport],
            authorizations: [
                PlatformCapabilityAuthorization(
                    capability: .photoLibraryRead,
                    status: .authorized,
                    updatedAt: now
                ),
                PlatformCapabilityAuthorization(
                    capability: .shareSheetHandoff,
                    status: .authorized,
                    updatedAt: now
                ),
                PlatformCapabilityAuthorization(
                    capability: .filesExport,
                    status: .authorized,
                    updatedAt: now
                ),
            ]
        )
        let source = try! PlatformMediaImportSource(
            kind: .photoLibrary,
            photosAsset: try! PhotosAssetBridgeRef(
                localIdentifier: "A6F4-SESSION-0001",
                mediaKind: .video,
                preferredRepresentation: .compatible,
                sourceFilename: "coach-scene.mov",
                isLocallyAvailable: true,
                createdAt: now
            )
        )

        return CaptureShellExperience(
            versionMarker: try! UIFoundationVersionMarker(
                contractVersion: .v1,
                designLanguageRevision: "capture-shell-v1",
                generatedAt: now
            ),
            importRequest: try! PlatformMediaImportRequest(
                requestID: try! PlatformImportRequestID(rawValue: "platform-import-request-capture-home"),
                source: source,
                accessPolicy: policy,
                coordinationMode: .copyIntoSandbox,
                permittedMediaKinds: [.video],
                requiresLocalAvailability: true,
                maximumDurationSeconds: 180,
                minimumFreeSpaceBytes: 5_000_000_000,
                requestedAt: now
            ),
            accessPolicy: policy,
            primaryStyle: .primaryButton,
            chipStyle: .secondaryChip,
            cardStyle: .surfaceCard,
            liveCoachConnected: true,
            connectionQualityLabel: "Stable",
            recordingStateLabel: "Ready to roll",
            teleprompterModeLabel: "Tracked with local override",
            watchRemoteStatus: "Companion ready",
            projectTitle: "Autumn Recall",
            sessionTitle: "Callback Session",
            joinCode: "ARK-241",
            pendingJoinRequests: 1,
            freeStorageLabel: "46 GB local free",
            modeEntryCards: [
                CaptureModeEntryCard(
                    id: "entry-recovery",
                    mode: .recovery,
                    title: "Resume Recovery",
                    summary: "Inspect interrupted drafts, pending handoffs, and discard choices before any state resumes locally.",
                    badge: "2 recoverable"
                ),
                CaptureModeEntryCard(
                    id: "entry-session",
                    mode: .session,
                    title: "Prepare Session",
                    summary: "Choose the active project, confirm documents, and stage live-coach approvals before recording.",
                    badge: "1 approval waiting"
                ),
                CaptureModeEntryCard(
                    id: "entry-capture",
                    mode: .capture,
                    title: "Open Capture HUD",
                    summary: "Jump back into the authority recording surface with prompt, signal, and record truth intact.",
                    badge: "Record ready"
                ),
                CaptureModeEntryCard(
                    id: "entry-review",
                    mode: .review,
                    title: "Review Latest Takes",
                    summary: "Inspect recent variants and launch actor-safe follow-on actions without widening into desktop editing.",
                    badge: "3 takes staged"
                ),
            ],
            recentWork: [
                CaptureRecentWorkItem(
                    id: "recent-work-1",
                    title: "Callback interruption",
                    detail: "Local draft, owner note, and coach packet staged after a dropped handoff.",
                    status: "Recovery ready",
                    resumeMode: .recovery
                ),
                CaptureRecentWorkItem(
                    id: "recent-work-2",
                    title: "Commercial slate",
                    detail: "Portrait framing locked · teleprompter notes saved",
                    status: "Ready",
                    resumeMode: .session
                ),
                CaptureRecentWorkItem(
                    id: "recent-work-3",
                    title: "Kitchen monologue",
                    detail: "2 preferred takes · SmartFill queued",
                    status: "Review",
                    resumeMode: .review
                ),
            ],
            recoveryCandidates: [
                CaptureRecoveryCandidate(
                    id: "recovery-interrupted-session",
                    title: "Interrupted callback session",
                    detail: "A local draft take, teleprompter anchor, and owner note survived the interruption and can resume without restoring remote power.",
                    artifactLabel: "Draft take + owner note",
                    statusLabel: "Resume available",
                    salvageabilityLabel: "Resume in Session",
                    resumeMode: .session,
                    severity: .recoverable
                ),
                CaptureRecoveryCandidate(
                    id: "recovery-coach-handoff",
                    title: "Pending coach handoff packet",
                    detail: "The export bundle stayed local when the remote link degraded after confirmation.",
                    artifactLabel: "Coach packet bundle",
                    statusLabel: "Salvage available",
                    salvageabilityLabel: "Return to Export",
                    resumeMode: .export,
                    severity: .attention
                ),
                CaptureRecoveryCandidate(
                    id: "recovery-pip-attachment",
                    title: "PiP source draft",
                    detail: "A close-up source was recovered locally, but one paired attachment is still missing and must be reviewed before reuse.",
                    artifactLabel: "PiP source draft",
                    statusLabel: "Blocked",
                    salvageabilityLabel: "Needs attachment check",
                    resumeMode: .review,
                    severity: .blocked
                ),
            ],
            recoveryIssues: [
                CaptureRecoveryIssue(
                    id: "recovery-storage-floor",
                    title: "Storage floor is narrowing",
                    detail: "Local recovery can still proceed, but salvage writes another master-sized artifact if the handoff is retried.",
                    resolutionHint: "Review cleanup choices before duplicating large exports.",
                    severity: .attention
                ),
                CaptureRecoveryIssue(
                    id: "recovery-missing-attachment",
                    title: "Close-up attachment still missing",
                    detail: "The local draft exists, but the paired attachment was not rehydrated after the interrupted share path.",
                    resolutionHint: "Keep the draft local and confirm attachment truth before reopening review.",
                    severity: .blocked
                ),
                CaptureRecoveryIssue(
                    id: "recovery-remote-authority",
                    title: "Remote approvals were cleared",
                    detail: "Recovered state never restores remote request power automatically after interruption.",
                    resolutionHint: "Resume locally first, then grant fresh approvals only if needed.",
                    severity: .recoverable
                ),
            ],
            recoveryDecisions: [
                CaptureRecoveryDecision(
                    id: "recovery-resume-session",
                    title: "Resume interrupted session",
                    detail: "Return to Session with the preserved draft take, note context, and teleprompter anchor still local-first.",
                    kind: .resume,
                    badge: "Local first"
                ),
                CaptureRecoveryDecision(
                    id: "recovery-salvage-export",
                    title: "Salvage handoff to Files",
                    detail: "Route the bounded coach packet back through Export and write it into an explicit local destination.",
                    kind: .salvage,
                    badge: "Bounded"
                ),
                CaptureRecoveryDecision(
                    id: "recovery-discard-preview",
                    title: "Discard stale preview copy",
                    detail: "Remove the disposable preview artifact while preserving the draft take and owner-visible truth.",
                    kind: .discard,
                    badge: "Cleanup"
                ),
            ],
            recoveryOutcomes: [
                CaptureRecoveryOutcome(
                    id: "recovery-outcome-restored",
                    title: "Callback session restored locally",
                    detail: "The last-known teleprompter anchor and owner note reopened without reviving remote command authority.",
                    state: .restored,
                    timestampLabel: "4m ago"
                ),
                CaptureRecoveryOutcome(
                    id: "recovery-outcome-salvaged",
                    title: "Coach packet staged for retry",
                    detail: "The pending handoff stayed local and was returned to Export for an explicit retry choice.",
                    state: .staged,
                    timestampLabel: "Now"
                ),
                CaptureRecoveryOutcome(
                    id: "recovery-outcome-discarded",
                    title: "Preview copy discarded",
                    detail: "A stale preview artifact was removed without mutating the recovered draft session.",
                    state: .discarded,
                    timestampLabel: "11m ago"
                ),
            ],
            sessionPrepChecklist: [
                CaptureSessionPrepItem(
                    id: "project-context",
                    title: "Project and session truth confirmed",
                    detail: "Autumn Recall · Callback Session remains the active authority context.",
                    state: .ready
                ),
                CaptureSessionPrepItem(
                    id: "documents",
                    title: "Sides and coaching notes loaded",
                    detail: "Focused overlays are staged for iPhone while richer docked context stays available for iPad.",
                    state: .ready
                ),
                CaptureSessionPrepItem(
                    id: "teleprompter",
                    title: "Teleprompter defaults reviewed",
                    detail: "Tracked mode is active with a local override fallback before remote requests arrive.",
                    state: .pending
                ),
                CaptureSessionPrepItem(
                    id: "approval",
                    title: "Remote join approval pending",
                    detail: "One live coach request still needs explicit acceptance before the session goes live.",
                    state: .attention
                ),
            ],
            joinRequests: [
                CaptureJoinRequest(
                    id: "join-coach-zoe",
                    displayName: "Zoe Chen",
                    role: "Remote coach",
                    requestedScope: "Reader audio, note jumps, pause/resume requests",
                    status: "Awaiting approval"
                ),
                CaptureJoinRequest(
                    id: "join-reader-ipad",
                    displayName: "Reader iPad",
                    role: "Local support",
                    requestedScope: "Sides follow-along only",
                    status: "Approved"
                ),
            ],
            sessionDocuments: [
                CaptureSessionDocument(
                    id: "document-sides",
                    title: "Sides",
                    detail: "Focused actor overlay with anchor-safe jumps.",
                    kindLabel: "Primary"
                ),
                CaptureSessionDocument(
                    id: "document-notes",
                    title: "Coach notes",
                    detail: "Performance cues and marks stay adjacent to live authority state.",
                    kindLabel: "Reference"
                ),
                CaptureSessionDocument(
                    id: "document-breakdown",
                    title: "Beat breakdown",
                    detail: "Context card for scene targets, coverage, and intent.",
                    kindLabel: "Context"
                ),
            ],
            approvalParticipants: [
                CaptureApprovalParticipant(
                    id: "approval-mason-expiring",
                    displayName: "Mason Park",
                    role: "Remote director",
                    grantedScope: "Beat markers and keep suggestions",
                    windowLabel: "Expires in 12m",
                    detail: "A prior local grant is still active, but the approval window closes soon unless the actor renews it deliberately.",
                    nextActionLabel: "Renew or revoke before the next take",
                    state: .expiring
                ),
                CaptureApprovalParticipant(
                    id: "approval-zoe-pending",
                    displayName: "Zoe Chen",
                    role: "Remote coach",
                    grantedScope: "Pause/resume, note jumps, and cue overlays",
                    windowLabel: "Decision needed now",
                    detail: "Presence is visible, but elevated coaching controls stay withheld until the local device grants an approval window.",
                    nextActionLabel: "Grant or deny coaching window",
                    state: .pending
                ),
                CaptureApprovalParticipant(
                    id: "approval-reader-limited",
                    displayName: "Reader iPad",
                    role: "Local support",
                    grantedScope: "Sides follow only",
                    windowLabel: "Active for this session",
                    detail: "Limited support access is active, but it cannot change recording state, teleprompter speed, or remote trust posture.",
                    nextActionLabel: "Keep limited or renew later",
                    state: .limited
                ),
                CaptureApprovalParticipant(
                    id: "approval-producer-revoked",
                    displayName: "Producer monitor",
                    role: "Remote observer",
                    grantedScope: "Observation only",
                    windowLabel: "Revoked 6m ago",
                    detail: "Observation access was cleared locally after a degraded reconnect and now requires a fresh join request.",
                    nextActionLabel: "Grant fresh join later if needed",
                    state: .revoked
                ),
            ],
            approvalAdminRequests: [
                CaptureApprovalAdminRequest(
                    id: "approval-renew-mason",
                    title: "Renew director review window",
                    detail: "Extend Mason's note-marking window through the next coached pass without widening into recording control.",
                    requestedBy: "Mason Park",
                    requestedScope: "Beat markers + keep suggestions",
                    requestedDurationLabel: "Renew for 20m",
                    trustLevel: .guarded,
                    decisionLabel: "Local renew required",
                    consequenceLabel: "If revoked instead, all queued director suggestions reset locally."
                ),
                CaptureApprovalAdminRequest(
                    id: "approval-grant-zoe",
                    title: "Grant live coach authority",
                    detail: "Open Zoe's elevated coaching window so pause/resume and cue overlays can be requested during the active session.",
                    requestedBy: "Zoe Chen",
                    requestedScope: "Pause/resume, note jumps, cue overlays",
                    requestedDurationLabel: "Grant for current session",
                    trustLevel: .elevated,
                    decisionLabel: "Explicit local grant required",
                    consequenceLabel: "If later revoked, any queued live-coach requests clear locally before reconnect."
                ),
            ],
            approvalOutcomes: [
                CaptureApprovalOutcome(
                    id: "approval-outcome-renewed",
                    title: "Director review window renewed locally",
                    detail: "Mason's note-marking window was extended without widening into record-state control.",
                    state: .renewed,
                    timestampLabel: "2m ago",
                    artifactLabel: "Active until 8:40 PM"
                ),
                CaptureApprovalOutcome(
                    id: "approval-outcome-revoked",
                    title: "Observation access revoked",
                    detail: "A remote observer was removed locally after a degraded reconnect and must request access again.",
                    state: .revoked,
                    timestampLabel: "6m ago",
                    artifactLabel: "Fresh join required"
                ),
                CaptureApprovalOutcome(
                    id: "approval-outcome-reset",
                    title: "Remote queue cleared locally",
                    detail: "The actor reset pending elevated requests before handing control back to a local-only posture.",
                    state: .reset,
                    timestampLabel: "Now",
                    artifactLabel: "Queued approvals discarded"
                ),
            ],
            auditEvents: [
                CaptureAuditEvent(
                    id: "audit-breach-approval-reset",
                    title: "Approval reset after repeated pause escalation",
                    detail: "Two elevated pause requests arrived after the local actor reset the remote queue. Capture held the requests, cleared their execution path, and preserved the review trail locally.",
                    eventKind: .breach,
                    severity: .breach,
                    closureState: .remediating,
                    eventWindowLabel: "Now",
                    evidenceSummary: "Approval reset trail + queued command transcript",
                    recallLabel: "Keep recall available until the next coached session begins"
                ),
                CaptureAuditEvent(
                    id: "audit-exception-handoff-drop",
                    title: "Coach handoff exception remained local",
                    detail: "The bounded coach packet failed final handoff when the remote link degraded, but the packet stayed in local export and the actor-visible state did not widen silently.",
                    eventKind: .exception,
                    severity: .exception,
                    closureState: .open,
                    eventWindowLabel: "6m ago",
                    evidenceSummary: "Export retry trace + packet inventory",
                    recallLabel: "Recall from Export before any retry or cleanup"
                ),
                CaptureAuditEvent(
                    id: "audit-recovery-preview-cleanup",
                    title: "Preview cleanup ledger preserved",
                    detail: "A disposable preview artifact was removed after recovery without mutating the preferred take or the restored owner note path.",
                    eventKind: .recovery,
                    severity: .notice,
                    closureState: .closed,
                    eventWindowLabel: "11m ago",
                    evidenceSummary: "Cleanup decision + preserved master reference",
                    recallLabel: "Recall the cleanup snapshot from the local audit ledger"
                ),
            ],
            auditEvidenceGroups: [
                CaptureAuditEvidenceGroup(
                    id: "audit-group-approval-ledger",
                    eventID: "audit-breach-approval-reset",
                    title: "Approval reset ledger",
                    detail: "Local approval-reset decisions, revocation timing, and fresh-grant requirements remain grouped before any remote window can reopen.",
                    artifactLabel: "Reset reason + actor-visible reset marker",
                    badge: "Trust trail",
                    symbolName: "checkmark.shield"
                ),
                CaptureAuditEvidenceGroup(
                    id: "audit-group-queued-requests",
                    eventID: "audit-breach-approval-reset",
                    title: "Queued command transcript",
                    detail: "Elevated pause and note-jump requests remain visible as denied or cleared requests rather than disappearing after the reset.",
                    artifactLabel: "3 queued requests · 1 denial note",
                    badge: "Request trail",
                    symbolName: "list.bullet.rectangle"
                ),
                CaptureAuditEvidenceGroup(
                    id: "audit-group-session-status",
                    eventID: "audit-breach-approval-reset",
                    title: "Status-rail snapshots",
                    detail: "The shell keeps the local-only trust posture and pending-confirmation badges grouped as one actor-readable audit path.",
                    artifactLabel: "Status rail snapshots",
                    badge: "Visible truth",
                    symbolName: "rectangle.stack.badge.person.crop"
                ),
                CaptureAuditEvidenceGroup(
                    id: "audit-group-export-packet",
                    eventID: "audit-exception-handoff-drop",
                    title: "Export packet inventory",
                    detail: "The failed coach handoff bundle remains listed with note sidecar, preferred take choice, and retry-needed state.",
                    artifactLabel: "Preferred take + note sidecar",
                    badge: "Packet",
                    symbolName: "shippingbox"
                ),
                CaptureAuditEvidenceGroup(
                    id: "audit-group-cleanup-proof",
                    eventID: "audit-recovery-preview-cleanup",
                    title: "Cleanup proof",
                    detail: "Preview removal is grouped with the preserved master reference and the last local decision that authorized cleanup.",
                    artifactLabel: "Preview cleanup marker",
                    badge: "Cleanup",
                    symbolName: "trash"
                ),
            ],
            auditRemediations: [
                CaptureAuditRemediation(
                    id: "audit-remediate-require-fresh-grant",
                    eventID: "audit-breach-approval-reset",
                    title: "Require a fresh grant before elevated control returns",
                    detail: "Remote coach presence can stay visible, but elevated pause and note-jump power stays closed until the actor grants a new local window.",
                    state: .active,
                    ownerLabel: "Local actor authority",
                    nextStepLabel: "Re-enter Approval for a deliberate fresh grant"
                ),
                CaptureAuditRemediation(
                    id: "audit-remediate-retry-export",
                    eventID: "audit-exception-handoff-drop",
                    title: "Retry coach packet from bounded Export",
                    detail: "Keep the failed handoff in local export and require an explicit retry instead of promoting it into remote orchestration.",
                    state: .queued,
                    ownerLabel: "Export retry path",
                    nextStepLabel: "Return to Export when the actor is ready"
                ),
                CaptureAuditRemediation(
                    id: "audit-remediate-close-cleanup",
                    eventID: "audit-recovery-preview-cleanup",
                    title: "Close cleanup review after recall window ends",
                    detail: "The cleanup path stays visible until the local recall window expires, then the closure can remain as recorded history only.",
                    state: .closed,
                    ownerLabel: "Recovery ledger",
                    nextStepLabel: "Closure complete"
                ),
            ],
            auditOutcomes: [
                CaptureAuditOutcome(
                    id: "audit-outcome-reset-recorded",
                    eventID: "audit-breach-approval-reset",
                    title: "Approval reset recorded locally",
                    detail: "The trust posture, cleared queue, and fresh-grant requirement were written into the audit shell without reopening remote control.",
                    state: .recorded,
                    timestampLabel: "Now",
                    artifactLabel: "Reset snapshot",
                    recallLabel: "Recall from the audit ledger before the next grant"
                ),
                CaptureAuditOutcome(
                    id: "audit-outcome-handoff-recall",
                    eventID: "audit-exception-handoff-drop",
                    title: "Coach packet held for recall",
                    detail: "The failed handoff remains recoverable from local export with the audit trail linked back to the exception review.",
                    state: .recalled,
                    timestampLabel: "5m ago",
                    artifactLabel: "Coach packet staged locally",
                    recallLabel: "Recall path returns to Export"
                ),
                CaptureAuditOutcome(
                    id: "audit-outcome-cleanup-closed",
                    eventID: "audit-recovery-preview-cleanup",
                    title: "Preview cleanup closure kept on-device",
                    detail: "The cleanup decision stayed visible after recovery and was closed without mutating the master take or owner note.",
                    state: .closed,
                    timestampLabel: "11m ago",
                    artifactLabel: "Cleanup closure marker",
                    recallLabel: "Recall available from local history only"
                ),
            ],
            auditGovernanceBoundaryLabel: "Audit explains local trust, evidence, and closure state without widening into cross-device governance.",
            auditRecallPolicyLabel: "Recall stays local-first: evidence can route back to Recovery or Export, but never silently reopens remote authority.",
            remotePresence: [
                CaptureRemotePresence(
                    id: "coach-zoe",
                    displayName: "Zoe Chen",
                    role: "Remote coach",
                    connectionLabel: "Stable low-latency audio",
                    authorityScope: "Pause/resume and note jumps when locally approved",
                    detail: "Presence is live, but any request that mutates capture truth still stops for local confirmation.",
                    state: .awaitingApproval
                ),
                CaptureRemotePresence(
                    id: "reader-ipad",
                    displayName: "Reader iPad",
                    role: "Local support",
                    connectionLabel: "Nearby Wi-Fi relay",
                    authorityScope: "Sides follow mode only",
                    detail: "Approved as a limited support surface without authority to change recording state.",
                    state: .limitedAuthority
                ),
            ],
            remoteCommandRequests: [
                CaptureRemoteCommandRequest(
                    id: "pause-note-jump",
                    title: "Pause after beat two",
                    detail: "Stop the active take at the next beat marker and reveal the coach note overlay for the pickup line.",
                    requestedBy: "Zoe Chen",
                    commandLabel: "Pause + note jump",
                    trustLevel: .elevated,
                    status: .heldForConfirmation,
                    confirmationTitle: "Approve pause and note jump?",
                    confirmationDetail: "This request changes live capture state and temporarily surfaces the coach note overlay. The local device must approve it explicitly.",
                    impactLabel: "Live capture state will pause locally",
                    responseWindowLabel: "15s local decision window"
                ),
                CaptureRemoteCommandRequest(
                    id: "prompt-slowdown",
                    title: "Slow prompt 8%",
                    detail: "Ease teleprompter speed for the pickup line while keeping the local override visible.",
                    requestedBy: "Reader iPad",
                    commandLabel: "Teleprompter speed",
                    trustLevel: .guarded,
                    status: .ready,
                    confirmationTitle: nil,
                    confirmationDetail: nil,
                    impactLabel: nil,
                    responseWindowLabel: nil
                ),
                CaptureRemoteCommandRequest(
                    id: "mark-alternate",
                    title: "Mark current take as alternate",
                    detail: "Queue an alternate marker for the current pass without interrupting recording or replacing owner keep state.",
                    requestedBy: "Zoe Chen",
                    commandLabel: "Take marker",
                    trustLevel: .advisory,
                    status: .waiting,
                    confirmationTitle: nil,
                    confirmationDetail: nil,
                    impactLabel: nil,
                    responseWindowLabel: nil
                ),
            ],
            remoteCommandOutcomes: [
                CaptureRemoteCommandOutcome(
                    id: "reader-audio-approved",
                    title: "Reader audio joined",
                    detail: "Limited support audio was approved locally before the actor re-entered the scene.",
                    status: .applied,
                    trustLevel: .guarded,
                    timestampLabel: "14s ago"
                ),
                CaptureRemoteCommandOutcome(
                    id: "pause-request-denied",
                    title: "Pause request denied",
                    detail: "Owner kept recording live and sent a retry note instead of handing off capture authority.",
                    status: .declined,
                    trustLevel: .elevated,
                    timestampLabel: "1m ago"
                ),
                CaptureRemoteCommandOutcome(
                    id: "prompt-preview-queued",
                    title: "Prompt speed preview queued",
                    detail: "The guarded teleprompter change is staged for the next local review cycle.",
                    status: .queued,
                    trustLevel: .guarded,
                    timestampLabel: "Now"
                ),
            ],
            remoteGovernanceDisputes: [
                CaptureRemoteGovernanceDispute(
                    id: "remote-dispute-coach-handoff",
                    title: "Coach handoff packet disputed after retry hold",
                    detail: "Zoe requested acknowledgement that the withheld coach packet will only retry through the bounded export path, not through live control.",
                    remotePartyLabel: "Zoe Chen · remote coach",
                    exportProofLabel: "Coach handoff retry packet",
                    requestedResolutionLabel: "Issue retry acknowledgement without reopening remote authority",
                    state: .pendingAcknowledgement
                ),
                CaptureRemoteGovernanceDispute(
                    id: "remote-dispute-approval-reset",
                    title: "Fresh-grant override request remains revoked",
                    detail: "The remote coach challenged the approval reset and asked for elevated pause control to reopen before the next take.",
                    remotePartyLabel: "Zoe Chen · remote coach",
                    exportProofLabel: "Approval reset evidence packet",
                    requestedResolutionLabel: "Keep elevated control revoked until a fresh local grant exists",
                    state: .overrideReview
                ),
                CaptureRemoteGovernanceDispute(
                    id: "remote-dispute-cleanup-closure",
                    title: "Cleanup closure summary acknowledged as final",
                    detail: "The shared cleanup closure summary was reviewed remotely and no further override or resend path is requested.",
                    remotePartyLabel: "Mason Park · director reviewer",
                    exportProofLabel: "Cleanup closure packet",
                    requestedResolutionLabel: "Keep the closure summary recorded as final",
                    state: .closedLocally
                ),
            ],
            remoteAuthorityResolutions: [
                CaptureRemoteAuthorityResolution(
                    id: "remote-resolution-coach-handoff",
                    disputeID: "remote-dispute-coach-handoff",
                    title: "Hold retry path inside Export until acknowledgement lands",
                    detail: "The actor can acknowledge the retry boundary, but the packet cannot re-enter live control or silent transport while the dispute stays open.",
                    state: .reviewLocally,
                    ownerLabel: "Local actor authority",
                    nextStepLabel: "Issue the retry acknowledgement from the governance receipt lane"
                ),
                CaptureRemoteAuthorityResolution(
                    id: "remote-resolution-approval-reset",
                    disputeID: "remote-dispute-approval-reset",
                    title: "Keep elevated authority revoked after the reset",
                    detail: "Remote presence may remain visible, but elevated pause and note-jump control stay closed until a fresh local grant is recorded.",
                    state: .revokedLocally,
                    ownerLabel: "Approval boundary",
                    nextStepLabel: "Fresh local grant required before any elevated request returns"
                ),
                CaptureRemoteAuthorityResolution(
                    id: "remote-resolution-cleanup-closure",
                    disputeID: "remote-dispute-cleanup-closure",
                    title: "Accept closure acknowledgement without reopening the packet",
                    detail: "The shared summary can be acknowledged remotely while the full cleanup packet stays sealed in local history.",
                    state: .overrideApplied,
                    ownerLabel: "Audit export boundary",
                    nextStepLabel: "Keep the packet sealed unless a new local share is issued"
                ),
            ],
            remoteGovernanceReceipts: [
                CaptureRemoteGovernanceReceipt(
                    id: "remote-receipt-coach-handoff",
                    disputeID: "remote-dispute-coach-handoff",
                    title: "Retry acknowledgement still needs remote confirmation",
                    detail: "The governance receipt draft exists locally, but it cannot finalize until the remote coach acknowledges the retry-only boundary.",
                    state: .pendingAcknowledgement,
                    timestampLabel: "Now",
                    receiptLabel: "GOV-241-retry-ack.pending",
                    acknowledgementLabel: "Remote acknowledgement required before retry"
                ),
                CaptureRemoteGovernanceReceipt(
                    id: "remote-receipt-approval-reset",
                    disputeID: "remote-dispute-approval-reset",
                    title: "Fresh-grant override notice issued",
                    detail: "The remote coach received a governance notice that the approval reset remains in effect until a fresh local grant is recorded.",
                    state: .overrideNoticeIssued,
                    timestampLabel: "2m ago",
                    receiptLabel: "GOV-241-reset-override.notice",
                    acknowledgementLabel: "Override notice issued; fresh grant still required"
                ),
                CaptureRemoteGovernanceReceipt(
                    id: "remote-receipt-cleanup-closure",
                    disputeID: "remote-dispute-cleanup-closure",
                    title: "Cleanup closure acknowledgement recorded",
                    detail: "The remote reviewer acknowledged the bounded closure summary without requesting a reopen or broader transport path.",
                    state: .acknowledgedRemotely,
                    timestampLabel: "9m ago",
                    receiptLabel: "GOV-241-cleanup-ack.receipt",
                    acknowledgementLabel: "Remote reviewer accepted the final closure summary"
                ),
            ],
            remoteDecisionHistory: [
                CaptureRemoteDecisionHistoryEntry(
                    id: "remote-history-coach-handoff",
                    disputeID: "remote-dispute-coach-handoff",
                    title: "Retry-only boundary logged for coach packet",
                    detail: "The actor preserved the retry-only export rule and attached the remote acknowledgement draft to the same dispute trail.",
                    state: .loggedLocally,
                    timestampLabel: "Now",
                    actorLabel: "Actor upheld local export boundary",
                    artifactLabel: "retry_ack_draft.json"
                ),
                CaptureRemoteDecisionHistoryEntry(
                    id: "remote-history-approval-reset",
                    disputeID: "remote-dispute-approval-reset",
                    title: "Approval reset revocation recorded",
                    detail: "The governance history shows that the approval reset stayed authoritative and no elevated request path reopened.",
                    state: .revocationRecorded,
                    timestampLabel: "3m ago",
                    actorLabel: "Actor kept elevated authority revoked",
                    artifactLabel: "approval_reset_notice.json"
                ),
                CaptureRemoteDecisionHistoryEntry(
                    id: "remote-history-cleanup-closure",
                    disputeID: "remote-dispute-cleanup-closure",
                    title: "Cleanup closure acknowledged without override",
                    detail: "The remote reviewer accepted the summary receipt and the local packet remained sealed.",
                    state: .acknowledgedRemotely,
                    timestampLabel: "9m ago",
                    actorLabel: "Remote reviewer acknowledged the final summary",
                    artifactLabel: "cleanup_ack_receipt.json"
                ),
            ],
            remoteTrustStateLabel: "Local authority enforced",
            remoteApprovalPolicyLabel: "Join approvals can open presence, but elevated commands still require per-request confirmation.",
            remoteGovernanceBoundaryLabel: "Governance receipts can acknowledge remote review, but they never reopen control without a fresh local decision.",
            remoteAcknowledgementPolicyLabel: "Acknowledgement, override, and revoke history stays attached to the same dispute trail so exported proof never becomes implicit.",
            approvalResetPolicyLabel: "Revoking or resetting remote authority clears queued elevated requests locally before any reconnect path begins.",
            reviewTakes: [
                CaptureReviewTake(
                    id: "take-callback-a",
                    title: "Callback A",
                    detail: "Preferred framing with clean slate and stable prompt timing.",
                    durationLabel: "00:42",
                    status: "Preferred",
                    ownerDecisionLabel: "Keep",
                    coachFeedbackLabel: "Advisory ready",
                    focusPoints: [
                        "Marked for director review",
                        "SmartFill variant queued",
                        "Re-enter Session if another coached pass is needed",
                    ],
                    quickActions: ["SmartFill", "PiP", "Export"],
                    compareOptions: [
                        CaptureReviewCompareOption(
                            id: "compare-callback-b",
                            takeID: "take-callback-b",
                            title: "Callback B",
                            detail: "Stronger eyeline with one late prompt pause to check.",
                            badge: "Eyeline alternate"
                        ),
                        CaptureReviewCompareOption(
                            id: "compare-closeup-pip",
                            takeID: "take-closeup-pip",
                            title: "Close-up PiP source",
                            detail: "Secondary source that can pair with the preferred take locally.",
                            badge: "PiP pair"
                        ),
                    ],
                    linkedItems: [
                        CaptureReviewLink(
                            id: "callback-a-owner-note",
                            title: "Owner note",
                            detail: "Keep this as the clean baseline before any broader handoff.",
                            kind: .note,
                            badge: "Pinned"
                        ),
                        CaptureReviewLink(
                            id: "callback-a-coach-feedback",
                            title: "Coach advisory",
                            detail: "Hold the first beat longer before line two; do not replace the owner keep decision.",
                            kind: .coachFeedback,
                            badge: "Advisory"
                        ),
                        CaptureReviewLink(
                            id: "callback-a-script-reference",
                            title: "Script anchor",
                            detail: "Scene 12A · beat 3 button remains the preferred emotional landing.",
                            kind: .scriptReference,
                            badge: "Sides"
                        ),
                    ],
                    nextActions: [
                        CaptureReviewNextAction(
                            id: "retry-session",
                            title: "Retry From Session",
                            detail: "Return to session prep and reopen the local approval path for another guided pass.",
                            symbolName: "arrow.uturn.backward.circle.fill",
                            badge: "Session"
                        ),
                        CaptureReviewNextAction(
                            id: "keep-current",
                            title: "Keep Current Take",
                            detail: "Preserve the preferred pass without widening into a desktop review queue.",
                            symbolName: "checkmark.circle.fill",
                            badge: "Actor-safe"
                        ),
                        CaptureReviewNextAction(
                            id: "favorite-handoff",
                            title: "Favorite For Handoff",
                            detail: "Pin the take for downstream review while keeping owner and coach signals separate.",
                            symbolName: "star.circle.fill",
                            badge: "Pinned"
                        ),
                        CaptureReviewNextAction(
                            id: "local-export",
                            title: "Local Export Entry",
                            detail: "Open the local-only export path without starting the final delivery pipeline.",
                            symbolName: "square.and.arrow.up.circle.fill",
                            badge: "Local only"
                        ),
                    ]
                ),
                CaptureReviewTake(
                    id: "take-callback-b",
                    title: "Callback B",
                    detail: "Stronger eyeline but one late prompt pause to review.",
                    durationLabel: "00:39",
                    status: "Compare",
                    ownerDecisionLabel: "Compare",
                    coachFeedbackLabel: "Retake suggested",
                    focusPoints: [
                        "Useful as an alternate emotional read",
                        "Prompt timing needs one pass check",
                        "Safe for lightweight trim only",
                    ],
                    quickActions: ["Compare", "Mark", "Return to Session"],
                    compareOptions: [
                        CaptureReviewCompareOption(
                            id: "compare-callback-a",
                            takeID: "take-callback-a",
                            title: "Callback A",
                            detail: "Cleaner prompt timing with slightly flatter eyeline.",
                            badge: "Preferred baseline"
                        ),
                        CaptureReviewCompareOption(
                            id: "compare-closeup-pip-b",
                            takeID: "take-closeup-pip",
                            title: "Close-up PiP source",
                            detail: "Secondary source remains available if the close-up pairing is needed.",
                            badge: "PiP source"
                        ),
                    ],
                    linkedItems: [
                        CaptureReviewLink(
                            id: "callback-b-owner-note",
                            title: "Owner note",
                            detail: "Hold as the emotional alternate, not the default keep.",
                            kind: .note,
                            badge: "Alternate"
                        ),
                        CaptureReviewLink(
                            id: "callback-b-coach-feedback",
                            title: "Coach timing note",
                            detail: "Prompt recovered, but one retake is still recommended before external sharing.",
                            kind: .coachFeedback,
                            badge: "Retake"
                        ),
                        CaptureReviewLink(
                            id: "callback-b-script-reference",
                            title: "Script anchor",
                            detail: "Beat 4 cross-check: keep the shift after the second question, not before it.",
                            kind: .scriptReference,
                            badge: "Cue"
                        ),
                    ],
                    nextActions: [
                        CaptureReviewNextAction(
                            id: "retry-session-b",
                            title: "Retry From Session",
                            detail: "Return to session prep to tighten the prompt beat with the coach still in context.",
                            symbolName: "arrow.uturn.backward.circle.fill",
                            badge: "Session"
                        ),
                        CaptureReviewNextAction(
                            id: "keep-alternate",
                            title: "Keep As Alternate",
                            detail: "Save this take as a valid variant without replacing the preferred pass.",
                            symbolName: "square.stack.3d.up.fill",
                            badge: "Alternate"
                        ),
                        CaptureReviewNextAction(
                            id: "favorite-emotional",
                            title: "Favorite Emotional Read",
                            detail: "Mark the stronger eyeline pass for later comparison or director handoff.",
                            symbolName: "heart.circle.fill",
                            badge: "Compare"
                        ),
                        CaptureReviewNextAction(
                            id: "local-export-b",
                            title: "Local Export Entry",
                            detail: "Make a local export available for actor review without leaving Capture.",
                            symbolName: "square.and.arrow.up.circle.fill",
                            badge: "Local only"
                        ),
                    ]
                ),
                CaptureReviewTake(
                    id: "take-closeup-pip",
                    title: "Close-up PiP source",
                    detail: "Secondary source captured for PiP composition and export follow-on.",
                    durationLabel: "00:18",
                    status: "Utility-ready",
                    ownerDecisionLabel: "Hold",
                    coachFeedbackLabel: "No coach note",
                    focusPoints: [
                        "PiP source is available without leaving Capture",
                        "Keep transformations routed through shared contracts",
                        "No desktop editing depth in this lane",
                    ],
                    quickActions: ["PiP", "Share", "Archive"],
                    compareOptions: [
                        CaptureReviewCompareOption(
                            id: "compare-pip-callback-a",
                            takeID: "take-callback-a",
                            title: "Callback A",
                            detail: "Preferred master take that this close-up can pair with locally.",
                            badge: "Master take"
                        ),
                    ],
                    linkedItems: [
                        CaptureReviewLink(
                            id: "pip-owner-note",
                            title: "Owner note",
                            detail: "Keep this source available for PiP only; avoid expanding into desktop compositing here.",
                            kind: .note,
                            badge: "Utility"
                        ),
                        CaptureReviewLink(
                            id: "pip-script-reference",
                            title: "Script anchor",
                            detail: "Use the close-up only on the final button if the preferred take stays primary.",
                            kind: .scriptReference,
                            badge: "Reference"
                        ),
                    ],
                    nextActions: [
                        CaptureReviewNextAction(
                            id: "keep-pip-source",
                            title: "Keep PiP Source",
                            detail: "Preserve the close-up as a local source for later PiP composition.",
                            symbolName: "pip.fill",
                            badge: "Utility"
                        ),
                        CaptureReviewNextAction(
                            id: "favorite-pip-pair",
                            title: "Favorite Pairing",
                            detail: "Pin the source to the preferred callback take without merging the assets here.",
                            symbolName: "link.circle.fill",
                            badge: "Pairing"
                        ),
                        CaptureReviewNextAction(
                            id: "local-export-pip",
                            title: "Local Export Entry",
                            detail: "Expose a local export handoff for the source file only.",
                            symbolName: "square.and.arrow.up.circle.fill",
                            badge: "Local only"
                        ),
                    ]
                ),
            ]
            ,
            exportProfiles: [
                CaptureExportProfile(
                    id: "export-files-master",
                    title: "Save local master",
                    detail: "Write the preferred take into the explicit Files handoff path without leaving Capture or implying cloud delivery.",
                    destinationKind: .files,
                    outputSummary: "Callback A · 1080p HEVC master with local notes sidecar",
                    guardrail: "Owner-visible local save only; no silent distribution.",
                    estimatedSizeLabel: "412 MB",
                    badge: "Primary"
                ),
                CaptureExportProfile(
                    id: "export-share-preview",
                    title: "Share actor preview",
                    detail: "Open the system share sheet with a lightweight review copy while keeping the local master and keep decision intact.",
                    destinationKind: .shareSheet,
                    outputSummary: "Callback A preview · trimmed review copy with slate removed",
                    guardrail: "Share sheet stays explicit and user-confirmed each time.",
                    estimatedSizeLabel: "96 MB",
                    badge: "Ad hoc"
                ),
                CaptureExportProfile(
                    id: "export-coach-handoff",
                    title: "Coach handoff packet",
                    detail: "Prepare a bounded handoff bundle for coach review with note context and chosen take state, but no account-linked delivery depth.",
                    destinationKind: .coachHandoff,
                    outputSummary: "Preferred take + owner note + coach advisory snapshot",
                    guardrail: "Handoff remains local-first and retryable if the session link degrades.",
                    estimatedSizeLabel: "138 MB",
                    badge: "Review"
                ),
            ],
            exportResults: [
                CaptureExportResult(
                    id: "result-files-master",
                    title: "Local master saved",
                    detail: "A Files-ready master was written into the project export folder with the owner note attached.",
                    status: .saved,
                    destinationKind: .files,
                    timestampLabel: "1m ago",
                    artifactLabel: "CallbackA_master_v3.mov"
                ),
                CaptureExportResult(
                    id: "result-preview-share",
                    title: "Actor preview shared",
                    detail: "The latest preview copy was sent through the share sheet without altering the saved master.",
                    status: .shared,
                    destinationKind: .shareSheet,
                    timestampLabel: "6m ago",
                    artifactLabel: "CallbackA_preview.mp4"
                ),
                CaptureExportResult(
                    id: "result-coach-handoff",
                    title: "Coach handoff retry needed",
                    detail: "The handoff packet stayed local after the remote session link degraded before final confirmation.",
                    status: .retryNeeded,
                    destinationKind: .coachHandoff,
                    timestampLabel: "Now",
                    artifactLabel: "Coach packet staged locally"
                ),
            ],
            exportActions: [
                CaptureExportAction(
                    id: "export-reveal-files",
                    title: "Reveal latest export",
                    detail: "Show the most recent local artifact and destination path before the actor leaves Capture.",
                    symbolName: "folder",
                    badge: "Reveal"
                ),
                CaptureExportAction(
                    id: "export-retry-handoff",
                    title: "Retry coach handoff",
                    detail: "Retry the bounded coach packet without reopening remote-control authority or cloud distribution work.",
                    symbolName: "arrow.clockwise.circle.fill",
                    badge: "Retry"
                ),
                CaptureExportAction(
                    id: "export-clean-preview",
                    title: "Clean preview copy",
                    detail: "Remove the disposable preview artifact while preserving the local master and review truth.",
                    symbolName: "trash.circle.fill",
                    badge: "Cleanup"
                ),
            ],
            auditExportBundles: [
                CaptureAuditExportBundle(
                    id: "audit-export-approval-reset",
                    eventID: "audit-breach-approval-reset",
                    profileID: "export-files-master",
                    title: "Approval reset evidence packet",
                    detail: "Bundle the reset ledger, denied elevated requests, and local trust markers before any proof is sealed or handed off.",
                    state: .ready,
                    packetSummary: "Reset ledger + denied request transcript + status-rail markers",
                    receiptLabel: "Receipt stays local until a fresh grant exists",
                    provenanceLabel: "Bound to the approval reset event and local trust snapshot",
                    badge: "Breach"
                ),
                CaptureAuditExportBundle(
                    id: "audit-export-coach-handoff",
                    eventID: "audit-exception-handoff-drop",
                    profileID: "export-coach-handoff",
                    title: "Coach handoff retry packet",
                    detail: "Keep the failed coach packet staged locally with its note sidecar, preferred take choice, and retry marker before any reissue.",
                    state: .heldForRetry,
                    packetSummary: "Preferred take + note sidecar + retry trace",
                    receiptLabel: "Retry receipt required before the packet can leave the app",
                    provenanceLabel: "Linked to the handoff exception review and retry trace",
                    badge: "Exception"
                ),
                CaptureAuditExportBundle(
                    id: "audit-export-cleanup-closure",
                    eventID: "audit-recovery-preview-cleanup",
                    profileID: "export-share-preview",
                    title: "Cleanup closure packet",
                    detail: "Seal the cleanup proof, preserved master reference, and closure note as a bounded summary the actor can share deliberately.",
                    state: .withheld,
                    packetSummary: "Cleanup proof + preserved master reference + closure note",
                    receiptLabel: "Withheld locally unless the actor explicitly shares the summary",
                    provenanceLabel: "Bound to recovery cleanup closure and local recall history",
                    badge: "Closure"
                ),
            ],
            auditExportReceipts: [
                CaptureAuditExportReceipt(
                    id: "audit-receipt-approval-reset",
                    bundleID: "audit-export-approval-reset",
                    title: "Approval reset packet sealed",
                    detail: "The breach packet was sealed into the local audit folder before any external retry or governance handoff could begin.",
                    status: .issued,
                    destinationKind: .files,
                    timestampLabel: "Now",
                    receiptLabel: "AUD-241-reset.receipt",
                    artifactLabel: "approval_reset_packet.zip"
                ),
                CaptureAuditExportReceipt(
                    id: "audit-receipt-coach-handoff",
                    bundleID: "audit-export-coach-handoff",
                    title: "Coach packet still needs a retry receipt",
                    detail: "The packet remains staged locally because the remote link degraded before final handoff confirmation could be written.",
                    status: .retryRequired,
                    destinationKind: .coachHandoff,
                    timestampLabel: "2m ago",
                    receiptLabel: "Retry token pending",
                    artifactLabel: "coach_packet_retry.bundle"
                ),
                CaptureAuditExportReceipt(
                    id: "audit-receipt-cleanup-closure",
                    bundleID: "audit-export-cleanup-closure",
                    title: "Cleanup closure summary shared with receipt",
                    detail: "A bounded closure summary was shared deliberately without exposing the preserved master or widening into cloud delivery.",
                    status: .shared,
                    destinationKind: .shareSheet,
                    timestampLabel: "9m ago",
                    receiptLabel: "AUD-241-cleanup-share.receipt",
                    artifactLabel: "cleanup_summary.pdf"
                ),
            ],
            auditExportRetries: [
                CaptureAuditExportRetry(
                    id: "audit-retry-approval-reset",
                    bundleID: "audit-export-approval-reset",
                    title: "Hold reset packet until a fresh grant exists",
                    detail: "The breach packet can be reviewed locally, but no outbound proof handoff should occur before a fresh approval window is recorded.",
                    state: .blocked,
                    failureLabel: "Approval reset is still under active remediation",
                    nextStepLabel: "Return to Approval after the fresh local grant is recorded"
                ),
                CaptureAuditExportRetry(
                    id: "audit-retry-coach-handoff",
                    bundleID: "audit-export-coach-handoff",
                    title: "Retry coach handoff when the link stabilizes",
                    detail: "The packet is ready to retry once the remote session path is stable and the actor explicitly reissues the export.",
                    state: .ready,
                    failureLabel: "Remote link degraded before the receipt could be issued",
                    nextStepLabel: "Retry from the bounded coach handoff route only"
                ),
                CaptureAuditExportRetry(
                    id: "audit-retry-cleanup-closure",
                    bundleID: "audit-export-cleanup-closure",
                    title: "Keep cleanup closure packet on-device",
                    detail: "No retry is needed unless the actor decides to re-share the closure summary from the local audit packet list.",
                    state: .withheld,
                    failureLabel: "Closure history is intentionally local-only by default",
                    nextStepLabel: "Reissue only through an explicit local share action"
                ),
            ],
            auditProvenanceSeals: [
                CaptureAuditProvenanceSeal(
                    id: "audit-seal-approval-reset",
                    bundleID: "audit-export-approval-reset",
                    title: "Approval reset provenance seal",
                    detail: "The seal ties the breach packet to the reset ledger, denied requests, and the actor-visible trust snapshot.",
                    sealLabel: "Seal: local reset lineage preserved",
                    artifactLabel: "trust_snapshot_approval_reset.json",
                    recallLabel: "Recall remains local until a fresh grant exists"
                ),
                CaptureAuditProvenanceSeal(
                    id: "audit-seal-coach-handoff",
                    bundleID: "audit-export-coach-handoff",
                    title: "Coach retry provenance seal",
                    detail: "The seal preserves the failed handoff trail, packet contents, and the exact retry boundary without reopening remote authority.",
                    sealLabel: "Seal: retry lineage preserved",
                    artifactLabel: "coach_retry_trace.json",
                    recallLabel: "Recall returns to Export before any retry leaves the device"
                ),
                CaptureAuditProvenanceSeal(
                    id: "audit-seal-cleanup-closure",
                    bundleID: "audit-export-cleanup-closure",
                    title: "Cleanup closure provenance seal",
                    detail: "The seal anchors the closure summary to the preserved master reference and the cleanup decision that stayed on-device.",
                    sealLabel: "Seal: closure lineage preserved",
                    artifactLabel: "cleanup_closure_manifest.json",
                    recallLabel: "Recall remains available from local audit history only"
                ),
            ],
            archiveHandoffAcknowledgements: [
                CaptureArchiveHandoffAcknowledgement(
                    id: "archive-ack-approval-reset",
                    bundleID: "audit-export-approval-reset",
                    title: "Archive vault receipt is waiting on custody confirmation",
                    detail: "The reset evidence packet is sealed locally, but downstream archive acknowledgement remains pending until the fresh-grant remediation closes.",
                    state: .pendingArchiveReceipt,
                    timestampLabel: "Now",
                    archiveLabel: "Local archive vault",
                    acknowledgementLabel: "Downstream receipt withheld until approval remediation closes"
                ),
                CaptureArchiveHandoffAcknowledgement(
                    id: "archive-ack-coach-handoff",
                    bundleID: "audit-export-coach-handoff",
                    title: "Coach retry packet remains on-device",
                    detail: "The retry packet was not handed off to archive because the remote link degraded before the archive route could confirm custody.",
                    state: .withheldLocally,
                    timestampLabel: "2m ago",
                    archiveLabel: "Coach review archive route",
                    acknowledgementLabel: "Retry receipt must land before downstream custody can begin"
                ),
                CaptureArchiveHandoffAcknowledgement(
                    id: "archive-ack-cleanup-closure",
                    bundleID: "audit-export-cleanup-closure",
                    title: "Cleanup closure summary acknowledged by archive",
                    detail: "The bounded closure summary reached the downstream archive path and returned an explicit acknowledgement without exposing the preserved master.",
                    state: .acknowledgedByArchive,
                    timestampLabel: "9m ago",
                    archiveLabel: "Actor summary archive",
                    acknowledgementLabel: "Archive acknowledged the bounded closure summary"
                ),
            ],
            archiveHandoffHistory: [
                CaptureArchiveHandoffHistoryEntry(
                    id: "archive-history-approval-reset",
                    bundleID: "audit-export-approval-reset",
                    title: "Reset evidence staged for archive custody",
                    detail: "The packet was sealed into the local archive staging area while downstream custody stayed blocked behind the open approval remediation.",
                    state: .stagedLocally,
                    timestampLabel: "Now",
                    actorLabel: "Actor preserved local-first archive custody",
                    artifactLabel: "archive/reset_staging_manifest.json"
                ),
                CaptureArchiveHandoffHistoryEntry(
                    id: "archive-history-coach-handoff",
                    bundleID: "audit-export-coach-handoff",
                    title: "Coach retry route recorded as a bounded reissue",
                    detail: "The handoff trail records that the coach packet must retry through the explicit archive route instead of silently resuming transport.",
                    state: .retryRecorded,
                    timestampLabel: "2m ago",
                    actorLabel: "Actor kept retry on the bounded archive path",
                    artifactLabel: "archive/coach_retry_route.json"
                ),
                CaptureArchiveHandoffHistoryEntry(
                    id: "archive-history-cleanup-closure",
                    bundleID: "audit-export-cleanup-closure",
                    title: "Cleanup closure summary transferred to archive",
                    detail: "The closure summary moved into the downstream archive path with a visible acknowledgement and without widening into a broader delivery center.",
                    state: .transferredToArchive,
                    timestampLabel: "9m ago",
                    actorLabel: "Archive acknowledged the bounded summary transfer",
                    artifactLabel: "archive/cleanup_transfer_receipt.json"
                ),
            ],
            archiveHandoffBoundaryLabel: "Archive handoff keeps downstream custody visible without widening into cloud upload or archive-center behavior.",
            archiveReceiptPolicyLabel: "Archive receipts, acknowledgements, and retry history stay attached to the same bundle trail so downstream custody never feels implied.",
            governanceAppeals: [
                CaptureGovernanceAppeal(
                    id: "appeal-coach-retry-ack",
                    disputeID: "remote-dispute-coach-handoff",
                    bundleID: "audit-export-coach-handoff",
                    title: "Retry-only receipt challenge stays bound to archive handoff",
                    detail: "Zoe challenged the withheld retry receipt and asked for a governance appeal that could reopen coach transport beyond the bounded export lane.",
                    remotePartyLabel: "Zoe Chen · remote coach",
                    challengedReceiptLabel: "GOV-241-retry-ack.pending",
                    requestedReliefLabel: "Acknowledge retry-only handoff without reopening live authority",
                    state: .receiptChallenged
                ),
                CaptureGovernanceAppeal(
                    id: "appeal-approval-reset-relief",
                    disputeID: "remote-dispute-approval-reset",
                    bundleID: "audit-export-approval-reset",
                    title: "Fresh-grant denial appeal requests limited relief",
                    detail: "The remote coach asked for note-review relief after the approval reset kept elevated pause control revoked.",
                    remotePartyLabel: "Zoe Chen · remote coach",
                    challengedReceiptLabel: "GOV-241-reset-override.notice",
                    requestedReliefLabel: "Offer limited note-review relief while elevated control stays revoked",
                    state: .reliefReview
                ),
                CaptureGovernanceAppeal(
                    id: "appeal-cleanup-reinstatement",
                    disputeID: "remote-dispute-cleanup-closure",
                    bundleID: "audit-export-cleanup-closure",
                    title: "Cleanup closure appeal narrows reinstatement to summary access",
                    detail: "Mason asked whether the bounded cleanup summary could be reinstated for reference without reopening the sealed packet.",
                    remotePartyLabel: "Mason Park · director reviewer",
                    challengedReceiptLabel: "GOV-241-cleanup-ack.receipt",
                    requestedReliefLabel: "Reinstate summary-only access and keep the sealed packet closed",
                    state: .reinstatedWithBounds
                ),
            ],
            governanceAppealReliefRequests: [
                CaptureGovernanceAppealReliefRequest(
                    id: "appeal-relief-coach-retry",
                    appealID: "appeal-coach-retry-ack",
                    title: "Challenge the pending retry receipt before relief is issued",
                    detail: "The coach can contest the pending acknowledgement, but any relief stays limited to the retry corridor and never reopens live control.",
                    state: .pendingReview,
                    challengeLabel: "Receipt challenge targets the retry-only governance receipt",
                    requestedByLabel: "Requested by Zoe Chen",
                    nextStepLabel: "Keep transport sealed until the retry-only acknowledgement lands"
                ),
                CaptureGovernanceAppealReliefRequest(
                    id: "appeal-relief-approval-reset",
                    appealID: "appeal-approval-reset-relief",
                    title: "Offer a note-review relief corridor without elevated control",
                    detail: "Limited relief can restore review visibility, but the approval reset still blocks pause and note-jump authority until a fresh local grant exists.",
                    state: .corridorOffered,
                    challengeLabel: "Override notice challenged as overly broad for note review",
                    requestedByLabel: "Requested by Zoe Chen",
                    nextStepLabel: "If relief is granted, keep it scoped to note review only"
                ),
                CaptureGovernanceAppealReliefRequest(
                    id: "appeal-relief-cleanup-summary",
                    appealID: "appeal-cleanup-reinstatement",
                    title: "Reopen request denied; summary-only relief remains available",
                    detail: "The appeal can preserve a summary reference, but the sealed cleanup packet stays closed unless a new local share is issued.",
                    state: .deniedLocally,
                    challengeLabel: "Reopen request challenged against final closure receipt",
                    requestedByLabel: "Requested by Mason Park",
                    nextStepLabel: "Use the reinstated summary route instead of reopening the packet"
                ),
            ],
            governanceAppealEvidenceRoutes: [
                CaptureGovernanceAppealEvidenceRoute(
                    id: "appeal-route-coach-retry",
                    appealID: "appeal-coach-retry-ack",
                    title: "Retry corridor evidence packet stays on the archive path",
                    detail: "The disputed retry proof keeps the failed handoff trace, note sidecar, and archive route manifest attached before any relief response is sent.",
                    state: .sealedForAppeal,
                    evidenceLabel: "coach_retry_trace.json + archive/coach_retry_route.json",
                    routeLabel: "Route through Export and archive handoff only",
                    destinationLabel: "Bounded coach handoff corridor"
                ),
                CaptureGovernanceAppealEvidenceRoute(
                    id: "appeal-route-approval-reset",
                    appealID: "appeal-approval-reset-relief",
                    title: "Reset-ledger evidence routes through approval and audit",
                    detail: "The relief review can inspect the reset ledger and denied-request transcript, but routing stays inside Approval and Audit until a fresh grant exists.",
                    state: .routedToReview,
                    evidenceLabel: "approval_reset_packet.zip + trust_snapshot_approval_reset.json",
                    routeLabel: "Route through Approval remediation review",
                    destinationLabel: "Approval boundary review"
                ),
                CaptureGovernanceAppealEvidenceRoute(
                    id: "appeal-route-cleanup-summary",
                    appealID: "appeal-cleanup-reinstatement",
                    title: "Closure summary evidence remains local while reinstated reference routes outward",
                    detail: "Only the bounded summary and acknowledgement can route outward; the sealed cleanup packet and preserved master stay local.",
                    state: .retainedLocally,
                    evidenceLabel: "cleanup_summary.pdf + cleanup_ack_receipt.json",
                    routeLabel: "Route the summary only",
                    destinationLabel: "Actor summary archive"
                ),
            ],
            governanceAppealDecisions: [
                CaptureGovernanceAppealDecision(
                    id: "appeal-decision-coach-retry",
                    appealID: "appeal-coach-retry-ack",
                    title: "Deny any live-control reopening while the receipt challenge is open",
                    detail: "The appeal can proceed, but no reinstatement is available for live coach control or silent transport.",
                    state: .heldAtBoundary,
                    ownerLabel: "Local actor authority",
                    effectLabel: "Retry-only corridor stays sealed until acknowledgement lands"
                ),
                CaptureGovernanceAppealDecision(
                    id: "appeal-decision-approval-reset",
                    appealID: "appeal-approval-reset-relief",
                    title: "Deny elevated control reinstatement and offer limited review relief",
                    detail: "The actor denied reinstating elevated pause control, but the relief corridor can reopen read-only note review after the appeal is logged.",
                    state: .deniedLocally,
                    ownerLabel: "Approval boundary",
                    effectLabel: "Elevated control stays revoked; limited review may return separately"
                ),
                CaptureGovernanceAppealDecision(
                    id: "appeal-decision-cleanup-summary",
                    appealID: "appeal-cleanup-reinstatement",
                    title: "Reinstate summary access without reopening the closure packet",
                    detail: "The appeal restored access to the bounded summary only, keeping the sealed cleanup packet and preserved master outside the relief corridor.",
                    state: .reinstatedWithLimits,
                    ownerLabel: "Audit export boundary",
                    effectLabel: "Summary access reinstated; full packet remains sealed"
                ),
            ],
            governanceAppealHistory: [
                CaptureGovernanceAppealHistoryEntry(
                    id: "appeal-history-coach-retry",
                    appealID: "appeal-coach-retry-ack",
                    title: "Retry receipt challenge filed on the same governance trail",
                    detail: "The actor logged the challenge against the pending retry acknowledgement and attached the appeal to the bounded handoff packet.",
                    state: .filedLocally,
                    timestampLabel: "Now",
                    actorLabel: "Actor preserved the appeal on the coach retry trail",
                    artifactLabel: "appeal_retry_challenge.json"
                ),
                CaptureGovernanceAppealHistoryEntry(
                    id: "appeal-history-approval-reset",
                    appealID: "appeal-approval-reset-relief",
                    title: "Limited relief corridor recorded after denial",
                    detail: "The appeal history records that elevated control stayed denied while a scoped note-review relief corridor remained available.",
                    state: .reliefRecorded,
                    timestampLabel: "2m ago",
                    actorLabel: "Actor recorded denial plus bounded relief",
                    artifactLabel: "appeal_relief_corridor.json"
                ),
                CaptureGovernanceAppealHistoryEntry(
                    id: "appeal-history-cleanup-summary",
                    appealID: "appeal-cleanup-reinstatement",
                    title: "Summary-only reinstatement logged against final closure",
                    detail: "The appeal trail shows that summary access was reinstated without reopening the sealed cleanup packet or the preserved master reference.",
                    state: .reinstatementLogged,
                    timestampLabel: "9m ago",
                    actorLabel: "Actor reinstated summary access only",
                    artifactLabel: "appeal_summary_reinstatement.json"
                ),
            ],
            governanceAppealBoundaryLabel: "Appeals can challenge receipts and request relief, but they never bypass local denial or reopen sealed authority paths implicitly.",
            governanceAppealRoutingPolicyLabel: "Appeal evidence stays attached to the same audit, export, and archive trails so routing remains explicit.",
            governanceAppealReinstatementPolicyLabel: "Denial, bounded relief, and reinstatement history stay on one appeal trail so reopened access never looks automatic."
        )
    }()

    var defaultRecentWorkID: String? {
        recentWork.first?.id
    }

    var defaultJoinRequestID: String? {
        joinRequests.first?.id
    }

    var defaultApprovalParticipantID: String? {
        approvalParticipants.first?.id
    }

    var defaultApprovalAdminRequestID: String? {
        approvalAdminRequests.first?.id
    }

    var defaultAuditEventID: String? {
        auditEvents.first?.id
    }

    var defaultRecoveryCandidateID: String? {
        recoveryCandidates.first?.id
    }

    var defaultReviewTakeID: String? {
        reviewTakes.first?.id
    }

    var defaultRemoteRequestID: String? {
        remoteCommandRequests.first?.id
    }

    var defaultRemoteGovernanceDisputeID: String? {
        remoteGovernanceDisputes.first?.id
    }

    var defaultExportProfileID: String? {
        exportProfiles.first?.id
    }

    var defaultAuditExportBundleID: String? {
        auditExportBundles.first?.id
    }

    var defaultGovernanceAppealID: String? {
        governanceAppeals.first?.id
    }

    var defaultReviewCompareTakeID: String? {
        defaultReviewCompareTakeID(for: defaultReviewTakeID)
    }

    func reviewTake(with id: String?) -> CaptureReviewTake? {
        guard let id else { return nil }
        return reviewTakes.first(where: { $0.id == id })
    }

    func remoteCommandRequest(with id: String?) -> CaptureRemoteCommandRequest? {
        guard let id else { return nil }
        return remoteCommandRequests.first(where: { $0.id == id })
    }

    func remoteGovernanceDispute(with id: String?) -> CaptureRemoteGovernanceDispute? {
        guard let id else { return nil }
        return remoteGovernanceDisputes.first(where: { $0.id == id })
    }

    func remoteAuthorityResolutions(for disputeID: String?) -> [CaptureRemoteAuthorityResolution] {
        guard let disputeID else { return [] }
        return remoteAuthorityResolutions.filter { $0.disputeID == disputeID }
    }

    func remoteGovernanceReceipts(for disputeID: String?) -> [CaptureRemoteGovernanceReceipt] {
        guard let disputeID else { return [] }
        return remoteGovernanceReceipts.filter { $0.disputeID == disputeID }
    }

    func remoteDecisionHistory(for disputeID: String?) -> [CaptureRemoteDecisionHistoryEntry] {
        guard let disputeID else { return [] }
        return remoteDecisionHistory.filter { $0.disputeID == disputeID }
    }

    func approvalParticipant(with id: String?) -> CaptureApprovalParticipant? {
        guard let id else { return nil }
        return approvalParticipants.first(where: { $0.id == id })
    }

    func approvalAdminRequest(with id: String?) -> CaptureApprovalAdminRequest? {
        guard let id else { return nil }
        return approvalAdminRequests.first(where: { $0.id == id })
    }

    func auditEvent(with id: String?) -> CaptureAuditEvent? {
        guard let id else { return nil }
        return auditEvents.first(where: { $0.id == id })
    }

    func auditEvidenceGroups(for eventID: String?) -> [CaptureAuditEvidenceGroup] {
        guard let eventID else { return [] }
        return auditEvidenceGroups.filter { $0.eventID == eventID }
    }

    func auditRemediations(for eventID: String?) -> [CaptureAuditRemediation] {
        guard let eventID else { return [] }
        return auditRemediations.filter { $0.eventID == eventID }
    }

    func auditOutcomes(for eventID: String?) -> [CaptureAuditOutcome] {
        guard let eventID else { return [] }
        return auditOutcomes.filter { $0.eventID == eventID }
    }

    func recoveryCandidate(with id: String?) -> CaptureRecoveryCandidate? {
        guard let id else { return nil }
        return recoveryCandidates.first(where: { $0.id == id })
    }

    func exportProfile(with id: String?) -> CaptureExportProfile? {
        guard let id else { return nil }
        return exportProfiles.first(where: { $0.id == id })
    }

    func auditExportBundle(with id: String?) -> CaptureAuditExportBundle? {
        guard let id else { return nil }
        return auditExportBundles.first(where: { $0.id == id })
    }

    func governanceAppeal(with id: String?) -> CaptureGovernanceAppeal? {
        guard let id else { return nil }
        return governanceAppeals.first(where: { $0.id == id })
    }

    func governanceAppealReliefRequests(for appealID: String?) -> [CaptureGovernanceAppealReliefRequest] {
        guard let appealID else { return [] }
        return governanceAppealReliefRequests.filter { $0.appealID == appealID }
    }

    func governanceAppealEvidenceRoutes(for appealID: String?) -> [CaptureGovernanceAppealEvidenceRoute] {
        guard let appealID else { return [] }
        return governanceAppealEvidenceRoutes.filter { $0.appealID == appealID }
    }

    func governanceAppealDecisions(for appealID: String?) -> [CaptureGovernanceAppealDecision] {
        guard let appealID else { return [] }
        return governanceAppealDecisions.filter { $0.appealID == appealID }
    }

    func governanceAppealHistory(for appealID: String?) -> [CaptureGovernanceAppealHistoryEntry] {
        guard let appealID else { return [] }
        return governanceAppealHistory.filter { $0.appealID == appealID }
    }

    func auditExportBundleReceipts(for bundleID: String?) -> [CaptureAuditExportReceipt] {
        guard let bundleID else { return [] }
        return auditExportReceipts.filter { $0.bundleID == bundleID }
    }

    func auditExportBundleRetries(for bundleID: String?) -> [CaptureAuditExportRetry] {
        guard let bundleID else { return [] }
        return auditExportRetries.filter { $0.bundleID == bundleID }
    }

    func archiveHandoffAcknowledgements(for bundleID: String?) -> [CaptureArchiveHandoffAcknowledgement] {
        guard let bundleID else { return [] }
        return archiveHandoffAcknowledgements.filter { $0.bundleID == bundleID }
    }

    func archiveHandoffHistory(for bundleID: String?) -> [CaptureArchiveHandoffHistoryEntry] {
        guard let bundleID else { return [] }
        return archiveHandoffHistory.filter { $0.bundleID == bundleID }
    }

    func auditProvenanceSeal(for bundleID: String?) -> CaptureAuditProvenanceSeal? {
        guard let bundleID else { return nil }
        return auditProvenanceSeals.first(where: { $0.bundleID == bundleID })
    }

    func defaultReviewCompareTakeID(for takeID: String?) -> String? {
        reviewTake(with: takeID)?.compareOptions.first?.takeID
    }

    func panels(for mode: CaptureShellMode) -> [CaptureShellPanel] {
        switch mode {
        case .home:
            [
                CaptureShellPanel(
                    id: "panel-home-entry",
                    eyebrow: "Entry",
                    title: "Resume the authority day without guesswork",
                    summary: "Start from recent work, a live session path, or a fresh session prep pass.",
                    bulletPoints: [
                        "Resume \(recentWork.first?.title ?? "recent work") without reopening package seams",
                        "Surface project and session truth before any live mutation begins",
                        "Keep recent capture history visible without turning Home into a library browser",
                    ],
                    footer: "UIFoundation \(versionMarker.contractVersion.rawValue) · Capture shell revision \(versionMarker.designLanguageRevision ?? "n/a")"
                ),
                CaptureShellPanel(
                    id: "panel-home-readiness",
                    eyebrow: "Readiness",
                    title: "Keep capture trust and ingest status visible",
                    summary: "The shell reflects package-owned bridge readiness before the user steps into Session or Capture.",
                    bulletPoints: [
                        "Import source: \(importRequest.source.kind.rawValue.replacingOccurrences(of: "_", with: " "))",
                        "Explicit user intent enforced: \(accessPolicy.requiresExplicitUserIntent ? "yes" : "no")",
                        "Storage headroom check: \(freeStorageLabel)",
                    ],
                    footer: "Required capabilities satisfied: \(accessPolicy.isSatisfied ? "yes" : "review needed")"
                ),
            ]
        case .recovery:
            [
                CaptureShellPanel(
                    id: "panel-recovery-summary",
                    eyebrow: "Recovery",
                    title: "Recovery keeps local truth explicit before anything resumes",
                    summary: "Interrupted session state, staged exports, and blocked drafts stay visible so the actor can decide what happens next.",
                    bulletPoints: recoveryCandidates.map { "\($0.title): \($0.statusLabel) · \($0.salvageabilityLabel)" },
                    footer: "Recovery explains what can resume, what needs diagnosis, and what should be discarded."
                ),
                CaptureShellPanel(
                    id: "panel-recovery-decisions",
                    eyebrow: "Decisions",
                    title: "Resume, salvage, or discard stays deliberate",
                    summary: "The shell turns local recovery into explicit choices instead of silent restore behavior.",
                    bulletPoints: recoveryDecisions.map { "\($0.title): \($0.kind.rawValue)" },
                    footer: "Recovered state never silently restores remote authority or account-linked delivery."
                ),
            ]
        case .session:
            [
                CaptureShellPanel(
                    id: "panel-session-prep",
                    eyebrow: "Preparation",
                    title: "Session setup stays actor-safe and local-first",
                    summary: "Choose the project, load documents, and confirm live-coach readiness before capture begins.",
                    bulletPoints: [
                        "Project: \(projectTitle)",
                        "Session: \(sessionTitle)",
                        "Join code ready for coach invite: \(joinCode)",
                    ],
                    footer: "Session prep is shared across iPhone and iPad, not duplicated into separate products."
                ),
                CaptureShellPanel(
                    id: "panel-session-docs",
                    eyebrow: "Documents",
                    title: "Expose scripts and notes without overwhelming performance",
                    summary: "The shell preserves room for focused iPhone overlays and richer iPad side-by-side document work.",
                    bulletPoints: [
                        "Sides, breakdowns, and notes stay adjacent to authority state",
                        "Teleprompter preferences remain persistent and locally authoritative",
                        "Live reader setup can be prepared before remote approval opens",
                    ],
                    footer: "Document law: simpler overlays on iPhone, richer docked context on iPad."
                ),
            ]
        case .approval:
            [
                CaptureShellPanel(
                    id: "panel-approval-roster",
                    eyebrow: "Approval Roster",
                    title: "Role state and expiration stay visible before live authority changes",
                    summary: "Approval-admin keeps pending, limited, expiring, and revoked participants visible so trust never feels implied or hidden.",
                    bulletPoints: approvalParticipants.map { "\($0.displayName): \($0.state.rawValue) · \($0.windowLabel)" },
                    footer: remoteApprovalPolicyLabel
                ),
                CaptureShellPanel(
                    id: "panel-approval-governance",
                    eyebrow: "Governance",
                    title: "Grant, renew, and revoke paths stay local-first",
                    summary: "Elevated requests stop in this shell for local review, while recent admin outcomes remain visible after the decision.",
                    bulletPoints: approvalAdminRequests.map { "\($0.title): \($0.decisionLabel)" },
                    footer: approvalResetPolicyLabel
                ),
            ]
        case .audit:
            [
                CaptureShellPanel(
                    id: "panel-audit-ledger",
                    eyebrow: "Audit Ledger",
                    title: "Recovery evidence and trust exceptions stay explicit",
                    summary: "Audit groups the local ledger, breach review, and exception state so the actor can see what happened before any next action resumes authority.",
                    bulletPoints: auditEvents.map { "\($0.title): \($0.closureState.rawValue) · \($0.evidenceSummary)" },
                    footer: auditGovernanceBoundaryLabel
                ),
                CaptureShellPanel(
                    id: "panel-audit-remediation",
                    eyebrow: "Remediation",
                    title: "Evidence, closure, and recall paths stay bounded",
                    summary: "The audit shell keeps remediation and recall local-first so recovery stays explanatory instead of becoming silent cleanup or cross-product governance.",
                    bulletPoints: auditRemediations.map { "\($0.title): \($0.state.rawValue)" },
                    footer: auditRecallPolicyLabel
                ),
            ]
        case .remote:
            [
                CaptureShellPanel(
                    id: "panel-remote-governance",
                    eyebrow: "Governance",
                    title: "Remote disputes and exported-proof decisions stay explicit",
                    summary: "The remote shell keeps exported-proof disputes, override review, and revoke posture visible so authority never drifts into implicit remote control.",
                    bulletPoints: remoteGovernanceDisputes.map { "\($0.title): \($0.state.rawValue) · \($0.requestedResolutionLabel)" },
                    footer: remoteGovernanceBoundaryLabel
                ),
                CaptureShellPanel(
                    id: "panel-remote-history",
                    eyebrow: "Decision History",
                    title: "Acknowledgements, overrides, and revocations stay tied to the same dispute trail",
                    summary: "The remote shell keeps the local history of governance receipts and decisions visible after exported proof is challenged or acknowledged.",
                    bulletPoints: remoteDecisionHistory.map { "\($0.title): \($0.state.rawValue)" },
                    footer: remoteAcknowledgementPolicyLabel
                ),
            ]
        case .capture:
            [
                CaptureShellPanel(
                    id: "panel-capture-authority",
                    eyebrow: "Authority HUD",
                    title: "The capture shell keeps truth visible while the actor performs",
                    summary: "Recording, connection quality, teleprompter state, and mode clarity stay present without crowding the lens.",
                    bulletPoints: [
                        "Recording state: \(recordingStateLabel)",
                        "Remote coach connected: \(liveCoachConnected ? "yes" : "no")",
                        "Teleprompter mode: \(teleprompterModeLabel)",
                    ],
                    footer: "Remote commands remain requests; the authority app validates and applies them."
                ),
                CaptureShellPanel(
                    id: "panel-capture-surface",
                    eyebrow: "Actor Focus",
                    title: "Hold a reliable preview, prompt, and control stack",
                    summary: "This shell foundation creates space for camera preview, record controls, document access, and floating remote media later.",
                    bulletPoints: [
                        "Prioritize camera preview and record controls over decorative chrome",
                        "Allow dismissible or minimized remote media without breaking local truth",
                        "Preserve a stable seam for scene, slate, and PiP source capture modes",
                    ],
                    footer: "Capture remains the most reliable surface in the ecosystem."
                ),
            ]
        case .review:
            [
                CaptureShellPanel(
                    id: "panel-review-takes",
                    eyebrow: "Review",
                    title: "Immediate post-capture actions stay within actor-safe boundaries",
                    summary: "The shell supports reviewing takes, marking variants, and re-entering session context without becoming the Mac workstation.",
                    bulletPoints: [
                        "Inspect take variants and adjacent outputs",
                        "Launch SmartFill or PiP flows through shared contracts",
                        "Keep export and lightweight edit actions focused and local",
                    ],
                    footer: "Review routes through shared contracts, not one-off private feature flows."
                ),
                CaptureShellPanel(
                    id: "panel-review-transform",
                    eyebrow: "Transformations",
                    title: "Expose SmartFill progress without turning Capture into the utility proving ground",
                    summary: "Review mode is where immediate transformation hooks belong, while deeper utility flows remain in `SmartFillUtility`.",
                    bulletPoints: [
                        "Initiate SmartFill requests from actor-safe context",
                        "Reflect PiP source material as part of take review",
                        "Keep export and delivery intentionally bounded",
                    ],
                    footer: "The app stays focused on capture and review, not desktop editing depth."
                ),
            ]
        case .export:
            [
                CaptureShellPanel(
                    id: "panel-export-archive-handoff",
                    eyebrow: "Archive Handoff",
                    title: "Archive handoff keeps bundle transfer and route choice explicit",
                    summary: "Bundle selection keeps breach, exception, and closure proof grouped with a bounded archive route before any downstream receipt is written.",
                    bulletPoints: auditExportBundles.map { "\($0.title): \($0.state.rawValue) · \($0.receiptLabel)" },
                    footer: archiveHandoffBoundaryLabel
                ),
                CaptureShellPanel(
                    id: "panel-export-archive-history",
                    eyebrow: "Archive History",
                    title: "Receipts, acknowledgements, and retries stay on the same archive trail",
                    summary: "The shell keeps downstream archive receipt state, retry history, and withheld local proof on one actor-readable handoff path.",
                    bulletPoints: archiveHandoffHistory.map { "\($0.title): \($0.state.rawValue)" },
                    footer: archiveReceiptPolicyLabel
                ),
            ]
        case .appeal:
            [
                CaptureShellPanel(
                    id: "panel-appeal-summary",
                    eyebrow: "Governance Appeal",
                    title: "Receipt challenges and requested relief stay explicit before any appeal outcome",
                    summary: "The appeal shell keeps challenged receipts, requested relief, and bounded appeal posture visible so a denial or reinstatement never feels implied.",
                    bulletPoints: governanceAppeals.map { "\($0.title): \($0.state.rawValue) · \($0.requestedReliefLabel)" },
                    footer: governanceAppealBoundaryLabel
                ),
                CaptureShellPanel(
                    id: "panel-appeal-history",
                    eyebrow: "Appeal Trail",
                    title: "Denial, reinstatement, and routing history stay on the same appeal trail",
                    summary: "Evidence routing, relief corridors, denials, and reinstatements remain attached to one governance-appeal record instead of scattering across other shells.",
                    bulletPoints: governanceAppealHistory.map { "\($0.title): \($0.state.rawValue)" },
                    footer: governanceAppealReinstatementPolicyLabel
                ),
            ]
        case .library:
            [
                CaptureShellPanel(
                    id: "panel-library-context",
                    eyebrow: "Context",
                    title: "Browse scripts, documents, and media without losing session truth",
                    summary: "Library mode gives broader project awareness while still feeling like the capture authority app.",
                    bulletPoints: recentWork.map { "\($0.title): \($0.detail)" },
                    footer: "Library is broader context, not a desktop archive manager."
                ),
                CaptureShellPanel(
                    id: "panel-library-portability",
                    eyebrow: "Portability",
                    title: "Keep the same authority model across iPhone and iPad",
                    summary: "The shell maintains one product model while adapting its presentation to device posture.",
                    bulletPoints: [
                        "iPhone remains focused, vertical, and low-distraction",
                        "iPad expands into split panels and stronger side-by-side visibility",
                        "Both form factors share one project, session, and take truth",
                    ],
                    footer: "Risk to avoid: letting iPad drift into a separate product."
                ),
            ]
        case .settings:
            [
                CaptureShellPanel(
                    id: "panel-settings-trust",
                    eyebrow: "Trust",
                    title: "Settings make live and local truth explicit",
                    summary: "Account state, permission state, recording state, and remote approval decisions stay visible and understandable.",
                    bulletPoints: [
                        "Required bridge capabilities: \(accessPolicy.requiredCapabilities.count)",
                        "Pending join requests: \(pendingJoinRequests)",
                        "Watch companion: \(watchRemoteStatus)",
                    ],
                    footer: "Local-first truth remains mandatory even when network or cloud services degrade."
                ),
                CaptureShellPanel(
                    id: "panel-settings-preferences",
                    eyebrow: "Preferences",
                    title: "Capture defaults stay user-owned and performance-aware",
                    summary: "Teleprompter defaults, privacy posture, and capture preferences live here without hiding system state.",
                    bulletPoints: [
                        "Persistent teleprompter preferences",
                        "Permission clarity for capture and import workflows",
                        "Storage and export awareness before transformation work begins",
                    ],
                    footer: "Settings should clarify what is live, local, and recording."
                ),
            ]
        }
    }

    func statusMetrics(for mode: CaptureShellMode) -> [CaptureShellMetric] {
        switch mode {
        case .home:
            [
                CaptureShellMetric(id: "metric-home-session", title: "Session", value: sessionTitle, symbolName: "sparkles.rectangle.stack"),
                CaptureShellMetric(id: "metric-home-join", title: "Join Code", value: joinCode, symbolName: "key"),
                CaptureShellMetric(id: "metric-home-storage", title: "Storage", value: freeStorageLabel, symbolName: "internaldrive"),
            ]
        case .recovery:
            [
                CaptureShellMetric(id: "metric-recovery-candidates", title: "Recoverable", value: "\(recoveryCandidates.count) visible", symbolName: "arrow.trianglehead.clockwise"),
                CaptureShellMetric(id: "metric-recovery-blocked", title: "Blocked", value: "\(recoveryIssues.filter { $0.severity == .blocked }.count)", symbolName: "exclamationmark.triangle"),
                CaptureShellMetric(id: "metric-recovery-outcomes", title: "Recent Outcomes", value: "\(recoveryOutcomes.count)", symbolName: "checkmark.message"),
            ]
        case .session:
            [
                CaptureShellMetric(id: "metric-session-project", title: "Project", value: projectTitle, symbolName: "folder"),
                CaptureShellMetric(id: "metric-session-policy", title: "Import", value: importRequest.source.kind.rawValue, symbolName: "square.and.arrow.down"),
                CaptureShellMetric(id: "metric-session-pending", title: "Approvals", value: "\(pendingJoinRequests) waiting", symbolName: "person.crop.circle.badge.questionmark"),
            ]
        case .approval:
            [
                CaptureShellMetric(id: "metric-approval-active", title: "Active", value: "\(approvalParticipants.filter { $0.state != .revoked && $0.state != .pending }.count) live", symbolName: "checkmark.shield"),
                CaptureShellMetric(id: "metric-approval-expiring", title: "Expiring", value: "\(approvalParticipants.filter { $0.state == .expiring }.count) soon", symbolName: "clock.badge.exclamationmark"),
                CaptureShellMetric(id: "metric-approval-outcomes", title: "Recent Actions", value: "\(approvalOutcomes.count)", symbolName: "checkmark.message"),
            ]
        case .audit:
            [
                CaptureShellMetric(id: "metric-audit-events", title: "Ledger", value: "\(auditEvents.count) events", symbolName: "list.bullet.rectangle"),
                CaptureShellMetric(id: "metric-audit-breaches", title: "Critical", value: "\(auditEvents.filter { $0.severity == .breach }.count) breach", symbolName: "shield"),
                CaptureShellMetric(id: "metric-audit-remediation", title: "Remediation", value: "\(auditRemediations.filter { $0.state != .closed }.count) active", symbolName: "wrench.and.screwdriver"),
            ]
        case .remote:
            [
                CaptureShellMetric(id: "metric-remote-disputes", title: "Disputes", value: "\(remoteGovernanceDisputes.count) tracked", symbolName: "exclamationmark.bubble"),
                CaptureShellMetric(id: "metric-remote-acknowledgements", title: "Acks", value: "\(remoteGovernanceReceipts.filter { $0.state == .pendingAcknowledgement }.count) pending", symbolName: "checkmark.message"),
                CaptureShellMetric(id: "metric-remote-history", title: "History", value: "\(remoteDecisionHistory.count) recorded", symbolName: "clock.arrow.trianglehead.counterclockwise.rotate.90"),
            ]
        case .capture:
            [
                CaptureShellMetric(id: "metric-capture-record", title: "Record", value: recordingStateLabel, symbolName: "record.circle"),
                CaptureShellMetric(id: "metric-capture-coach", title: "Coach", value: liveCoachConnected ? "Connected" : "Solo", symbolName: "wave.3.right.circle"),
                CaptureShellMetric(id: "metric-capture-teleprompter", title: "Prompt", value: teleprompterModeLabel, symbolName: "text.viewfinder"),
            ]
        case .review:
            [
                CaptureShellMetric(id: "metric-review-compare", title: "Compare", value: "\(reviewTakes.first?.compareOptions.count ?? 0) alternates", symbolName: "square.split.2x1"),
                CaptureShellMetric(id: "metric-review-feedback", title: "Coach", value: "\(reviewTakes.filter { $0.coachFeedbackLabel != "No coach note" }.count) advisory", symbolName: "message.badge.waveform"),
                CaptureShellMetric(id: "metric-review-takes", title: "Recent Takes", value: "\(reviewTakes.count)", symbolName: "film.stack"),
            ]
        case .export:
            [
                CaptureShellMetric(id: "metric-export-handoffs", title: "Handoffs", value: "\(auditExportBundles.count) staged", symbolName: "shippingbox"),
                CaptureShellMetric(id: "metric-export-archive-receipts", title: "Archive Receipts", value: "\(archiveHandoffAcknowledgements.filter { $0.state == .pendingArchiveReceipt }.count) pending", symbolName: "checkmark.message"),
                CaptureShellMetric(id: "metric-export-archive-history", title: "History", value: "\(archiveHandoffHistory.count) recorded", symbolName: "clock.arrow.trianglehead.counterclockwise.rotate.90"),
            ]
        case .appeal:
            [
                CaptureShellMetric(id: "metric-appeal-open", title: "Appeals", value: "\(governanceAppeals.count) tracked", symbolName: "arrow.uturn.backward.circle"),
                CaptureShellMetric(id: "metric-appeal-relief", title: "Relief", value: "\(governanceAppealReliefRequests.filter { $0.state == .pendingReview }.count) pending", symbolName: "checkmark.message"),
                CaptureShellMetric(id: "metric-appeal-history", title: "History", value: "\(governanceAppealHistory.count) recorded", symbolName: "clock.arrow.trianglehead.counterclockwise.rotate.90"),
            ]
        case .library:
            [
                CaptureShellMetric(id: "metric-library-docs", title: "Documents", value: "Sides + notes", symbolName: "doc.text"),
                CaptureShellMetric(id: "metric-library-project", title: "Project", value: projectTitle, symbolName: "square.stack"),
                CaptureShellMetric(id: "metric-library-watch", title: "Watch", value: watchRemoteStatus, symbolName: "applewatch"),
            ]
        case .settings:
            [
                CaptureShellMetric(id: "metric-settings-trust", title: "Trust", value: accessPolicy.isSatisfied ? "Ready" : "Review", symbolName: "checkmark.shield"),
                CaptureShellMetric(id: "metric-settings-connection", title: "Connection", value: connectionQualityLabel, symbolName: "dot.radiowaves.left.and.right"),
                CaptureShellMetric(id: "metric-settings-version", title: "UI", value: versionMarker.contractVersion.rawValue, symbolName: "paintpalette"),
            ]
        }
    }
}
