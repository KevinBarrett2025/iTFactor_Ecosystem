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
    let recentWork: [CaptureRecentWorkItem]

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
            recentWork: [
                CaptureRecentWorkItem(
                    id: "recent-work-1",
                    title: "Kitchen monologue",
                    detail: "2 preferred takes · SmartFill queued",
                    status: "Review"
                ),
                CaptureRecentWorkItem(
                    id: "recent-work-2",
                    title: "Commercial slate",
                    detail: "Portrait framing locked · teleprompter notes saved",
                    status: "Ready"
                ),
                CaptureRecentWorkItem(
                    id: "recent-work-3",
                    title: "Coach sync rehearsal",
                    detail: "Remote reader approved · PiP source archived",
                    status: "Session"
                ),
            ]
        )
    }()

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
                CaptureShellMetric(id: "metric-review-smartfill", title: "SmartFill", value: "Ready", symbolName: "sparkles.tv"),
                CaptureShellMetric(id: "metric-review-pip", title: "PiP", value: "Source captured", symbolName: "pip"),
                CaptureShellMetric(id: "metric-review-takes", title: "Recent Takes", value: "\(recentWork.count)", symbolName: "film.stack"),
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
