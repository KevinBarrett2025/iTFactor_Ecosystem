import Foundation

import STSPlatformAdapters
import STSUIFoundation

enum CaptureShellMode: String, CaseIterable, Identifiable {
    case home = "home"
    case session = "session"
    case capture = "capture"
    case review = "review"
    case library = "library"
    case settings = "settings"

    var id: String { rawValue }

    var title: String {
        switch self {
        case .home: "Home"
        case .session: "Session"
        case .capture: "Capture"
        case .review: "Review"
        case .library: "Library"
        case .settings: "Settings"
        }
    }

    var subtitle: String {
        switch self {
        case .home:
            "Resume recent work and orient the next authority session."
        case .session:
            "Prepare project context, documents, and live-coach readiness."
        case .capture:
            "Hold the actor-safe authority surface for recording and prompt truth."
        case .review:
            "Inspect takes and launch lightweight post-capture actions."
        case .library:
            "Browse scripts, references, and media context without leaving the authority app."
        case .settings:
            "Expose trust, permissions, and capture defaults with clear local truth."
        }
    }

    var symbolName: String {
        switch self {
        case .home: "house"
        case .session: "person.2.wave.2"
        case .capture: "record.circle"
        case .review: "play.square.stack"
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
        case .home: .session
        case .session: .capture
        case .capture: .review
        case .review: .library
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
    let sessionPrepChecklist: [CaptureSessionPrepItem]
    let joinRequests: [CaptureJoinRequest]
    let sessionDocuments: [CaptureSessionDocument]
    let reviewTakes: [CaptureReviewTake]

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
                    title: "Kitchen monologue",
                    detail: "2 preferred takes · SmartFill queued",
                    status: "Review",
                    resumeMode: .review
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
                    title: "Coach sync rehearsal",
                    detail: "Remote reader approved · PiP source archived",
                    status: "Session",
                    resumeMode: .session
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
        )
    }()

    var defaultRecentWorkID: String? {
        recentWork.first?.id
    }

    var defaultJoinRequestID: String? {
        joinRequests.first?.id
    }

    var defaultReviewTakeID: String? {
        reviewTakes.first?.id
    }

    var defaultReviewCompareTakeID: String? {
        defaultReviewCompareTakeID(for: defaultReviewTakeID)
    }

    func reviewTake(with id: String?) -> CaptureReviewTake? {
        guard let id else { return nil }
        return reviewTakes.first(where: { $0.id == id })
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
        case .session:
            [
                CaptureShellMetric(id: "metric-session-project", title: "Project", value: projectTitle, symbolName: "folder"),
                CaptureShellMetric(id: "metric-session-policy", title: "Import", value: importRequest.source.kind.rawValue, symbolName: "square.and.arrow.down"),
                CaptureShellMetric(id: "metric-session-pending", title: "Approvals", value: "\(pendingJoinRequests) waiting", symbolName: "person.crop.circle.badge.questionmark"),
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
