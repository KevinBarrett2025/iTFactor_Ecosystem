import SwiftUI

import STSPlatformAdapters
import STSUIFoundation

struct CaptureShellView: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @State private var selectedMode: CaptureShellMode = .home
    @State private var selectedRecentWorkID = CaptureShellExperience.preview.defaultRecentWorkID
    @State private var selectedRecoveryCandidateID = CaptureShellExperience.preview.defaultRecoveryCandidateID
    @State private var selectedJoinRequestID = CaptureShellExperience.preview.defaultJoinRequestID
    @State private var selectedApprovalParticipantID = CaptureShellExperience.preview.defaultApprovalParticipantID
    @State private var selectedApprovalAdminRequestID = CaptureShellExperience.preview.defaultApprovalAdminRequestID
    @State private var selectedAuditEventID = CaptureShellExperience.preview.defaultAuditEventID
    @State private var selectedRemoteRequestID = CaptureShellExperience.preview.defaultRemoteRequestID
    @State private var selectedRemoteGovernanceDisputeID = CaptureShellExperience.preview.defaultRemoteGovernanceDisputeID
    @State private var selectedReviewTakeID = CaptureShellExperience.preview.defaultReviewTakeID
    @State private var selectedReviewCompareTakeID = CaptureShellExperience.preview.defaultReviewCompareTakeID
    @State private var selectedAuditExportBundleID = CaptureShellExperience.preview.defaultAuditExportBundleID
    @State private var selectedExportProfileID = CaptureShellExperience.preview.defaultExportProfileID
    @State private var selectedGovernanceAppealID = CaptureShellExperience.preview.defaultGovernanceAppealID

    private let experience = CaptureShellExperience.preview

    private var isRegularWidth: Bool {
        horizontalSizeClass == .regular
    }

    private var selectedRecentWork: CaptureRecentWorkItem? {
        experience.recentWork.first(where: { $0.id == selectedRecentWorkID }) ?? experience.recentWork.first
    }

    private var selectedRecoveryCandidate: CaptureRecoveryCandidate? {
        experience.recoveryCandidate(with: selectedRecoveryCandidateID) ?? experience.recoveryCandidates.first
    }

    private var selectedJoinRequest: CaptureJoinRequest? {
        experience.joinRequests.first(where: { $0.id == selectedJoinRequestID }) ?? experience.joinRequests.first
    }

    private var selectedApprovalParticipant: CaptureApprovalParticipant? {
        experience.approvalParticipant(with: selectedApprovalParticipantID) ?? experience.approvalParticipants.first
    }

    private var selectedApprovalAdminRequest: CaptureApprovalAdminRequest? {
        experience.approvalAdminRequest(with: selectedApprovalAdminRequestID) ?? experience.approvalAdminRequests.first
    }

    private var selectedAuditEvent: CaptureAuditEvent? {
        experience.auditEvent(with: selectedAuditEventID) ?? experience.auditEvents.first
    }

    private var selectedRemoteRequest: CaptureRemoteCommandRequest? {
        experience.remoteCommandRequest(with: selectedRemoteRequestID) ?? experience.remoteCommandRequests.first
    }

    private var selectedRemoteGovernanceDispute: CaptureRemoteGovernanceDispute? {
        experience.remoteGovernanceDispute(with: selectedRemoteGovernanceDisputeID) ?? experience.remoteGovernanceDisputes.first
    }

    private var selectedReviewTake: CaptureReviewTake? {
        experience.reviewTakes.first(where: { $0.id == selectedReviewTakeID }) ?? experience.reviewTakes.first
    }

    private var selectedExportProfile: CaptureExportProfile? {
        experience.exportProfile(with: selectedExportProfileID) ?? experience.exportProfiles.first
    }

    private var selectedAuditExportBundle: CaptureAuditExportBundle? {
        experience.auditExportBundle(with: selectedAuditExportBundleID) ?? experience.auditExportBundles.first
    }

    private var selectedGovernanceAppeal: CaptureGovernanceAppeal? {
        experience.governanceAppeal(with: selectedGovernanceAppealID) ?? experience.governanceAppeals.first
    }

    private var selectedReviewCompareTake: CaptureReviewTake? {
        let fallbackID = experience.defaultReviewCompareTakeID(for: selectedReviewTake?.id)
        let compareID = selectedReviewCompareTakeID ?? fallbackID

        guard let compareID, compareID != selectedReviewTake?.id else {
            return nil
        }

        return experience.reviewTake(with: compareID) ?? experience.reviewTake(with: fallbackID)
    }

    var body: some View {
        ZStack {
            CaptureBackgroundView()

            if isRegularWidth {
                regularWidthShell
            } else {
                compactShell
            }
        }
        .tint(experience.primaryStyle.backgroundColor.swiftUIColor)
        .animation(.spring(response: 0.34, dampingFraction: 0.84), value: selectedMode)
        .onChange(of: selectedMode) { _, newMode in
            switch newMode {
            case .home:
                selectedRecentWorkID = experience.defaultRecentWorkID
            case .recovery:
                selectedRecoveryCandidateID = experience.defaultRecoveryCandidateID
            case .session:
                selectedJoinRequestID = experience.defaultJoinRequestID
            case .approval:
                selectedApprovalParticipantID = experience.defaultApprovalParticipantID
                selectedApprovalAdminRequestID = experience.defaultApprovalAdminRequestID
            case .audit:
                selectedAuditEventID = experience.defaultAuditEventID
            case .remote:
                selectedJoinRequestID = experience.defaultJoinRequestID
                selectedRemoteRequestID = experience.defaultRemoteRequestID
                selectedRemoteGovernanceDisputeID = experience.defaultRemoteGovernanceDisputeID
            case .review:
                selectedReviewTakeID = experience.defaultReviewTakeID
                selectedReviewCompareTakeID = experience.defaultReviewCompareTakeID
            case .export:
                selectedAuditExportBundleID = experience.defaultAuditExportBundleID
                selectedExportProfileID = experience.defaultExportProfileID
            case .appeal:
                selectedGovernanceAppealID = experience.defaultGovernanceAppealID
            default:
                break
            }
        }
        .onChange(of: selectedAuditExportBundleID) { _, newBundleID in
            if let bundle = experience.auditExportBundle(with: newBundleID) {
                selectedExportProfileID = bundle.profileID
            }
        }
        .onChange(of: selectedReviewTakeID) { _, newTakeID in
            selectedReviewCompareTakeID = experience.defaultReviewCompareTakeID(for: newTakeID)
        }
        .accessibilityIdentifier("stscapture-root-shell")
    }

    private var compactShell: some View {
        VStack(spacing: 18) {
            shellHeader
            contentScrollView
        }
        .padding(.horizontal, 20)
        .padding(.top, 20)
        .safeAreaInset(edge: .bottom) {
            compactModeBar
        }
        .accessibilityIdentifier("stscapture-layout-compact")
    }

    private var regularWidthShell: some View {
        HStack(alignment: .top, spacing: 20) {
            regularModeRail
                .frame(width: 236)

            VStack(spacing: 18) {
                shellHeader
                contentScrollView
            }
            .frame(maxWidth: .infinity, alignment: .top)

            inspectorColumn
                .frame(width: 310)
        }
        .padding(24)
        .accessibilityIdentifier("stscapture-layout-regular")
    }

    private var shellHeader: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(alignment: .top, spacing: 16) {
                VStack(alignment: .leading, spacing: 10) {
                    Text(selectedMode.title)
                        .font(experience.primaryStyle.typography.swiftUIFont)
                        .fontWeight(.semibold)
                        .foregroundStyle(experience.primaryStyle.foregroundColor.swiftUIColor)

                    Text(selectedMode.subtitle)
                        .font(experience.cardStyle.typography.swiftUIFont)
                        .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.8))
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: 12)

                VStack(alignment: .trailing, spacing: 10) {
                    CaptureMetricBadge(
                        title: "Project",
                        value: experience.projectTitle,
                        symbolName: "folder.fill"
                    )
                    CaptureMetricBadge(
                        title: "Session",
                        value: experience.sessionTitle,
                        symbolName: "rectangle.stack.badge.person.crop"
                    )
                }
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(experience.statusMetrics(for: selectedMode)) { metric in
                        CaptureMetricPill(metric: metric, style: experience.chipStyle)
                    }
                }
            }

            HStack(spacing: 12) {
                CaptureActionButton(
                    title: actionTitle(for: selectedMode),
                    subtitle: "Advance shell context",
                    style: experience.primaryStyle
                ) {
                    selectedMode = selectedMode.nextMode
                }

                VStack(alignment: .leading, spacing: 6) {
                    Text("Package seams")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.75))
                    Text("UIFoundation \(experience.versionMarker.contractVersion.rawValue) + \(experience.importRequest.source.kind.rawValue.replacingOccurrences(of: "_", with: " "))")
                        .font(.subheadline)
                        .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .fill(experience.cardStyle.backgroundColor.swiftUIColor.opacity(0.7))
                        .overlay(
                            RoundedRectangle(cornerRadius: 18, style: .continuous)
                                .stroke(experience.cardStyle.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                        )
                )
            }
        }
        .padding(22)
        .background(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(experience.cardStyle.backgroundColor.swiftUIColor.opacity(0.88))
                .overlay(
                    RoundedRectangle(cornerRadius: 28, style: .continuous)
                        .stroke(experience.cardStyle.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .overlay(alignment: .topTrailing) {
            Circle()
                .fill(experience.primaryStyle.backgroundColor.swiftUIColor.opacity(0.16))
                .frame(width: 120, height: 120)
                .offset(x: 34, y: -48)
                .allowsHitTesting(false)
        }
        .accessibilityIdentifier("stscapture-shell-header")
    }

    private var contentScrollView: some View {
        ScrollView {
            modeContent
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.bottom, 12)
            .accessibilityElement(children: .contain)
            .accessibilityIdentifier(selectedMode.accessibilityIdentifier)
        }
    }

    @ViewBuilder
    private var modeContent: some View {
        switch selectedMode {
        case .home:
            CaptureHomeShellCanvas(
                experience: experience,
                selectedRecentWorkID: $selectedRecentWorkID,
                selectedRecentWork: selectedRecentWork
            ) { mode in
                selectedMode = mode
            }
        case .recovery:
            CaptureRecoveryShellCanvas(
                experience: experience,
                selectedCandidateID: $selectedRecoveryCandidateID,
                selectedCandidate: selectedRecoveryCandidate
            )
        case .session:
            CaptureSessionShellCanvas(
                experience: experience,
                selectedJoinRequestID: $selectedJoinRequestID,
                selectedJoinRequest: selectedJoinRequest
            )
        case .approval:
            CaptureApprovalAdminShellCanvas(
                experience: experience,
                selectedParticipantID: $selectedApprovalParticipantID,
                selectedParticipant: selectedApprovalParticipant,
                selectedRequestID: $selectedApprovalAdminRequestID,
                selectedRequest: selectedApprovalAdminRequest
            )
        case .audit:
            CaptureRecoveryAuditShellCanvas(
                experience: experience,
                selectedEventID: $selectedAuditEventID,
                selectedEvent: selectedAuditEvent
            )
        case .remote:
            CaptureRemoteControlShellCanvas(
                experience: experience,
                selectedJoinRequestID: $selectedJoinRequestID,
                selectedJoinRequest: selectedJoinRequest,
                selectedRemoteRequestID: $selectedRemoteRequestID,
                selectedRemoteRequest: selectedRemoteRequest,
                selectedGovernanceDisputeID: $selectedRemoteGovernanceDisputeID,
                selectedGovernanceDispute: selectedRemoteGovernanceDispute
            )
        case .review:
            CaptureReviewShellCanvas(
                experience: experience,
                selectedTakeID: $selectedReviewTakeID,
                selectedCompareTakeID: $selectedReviewCompareTakeID,
                selectedTake: selectedReviewTake,
                selectedCompareTake: selectedReviewCompareTake
            ) {
                selectedMode = .session
            }
        case .export:
            CaptureExportShellCanvas(
                experience: experience,
                selectedBundleID: $selectedAuditExportBundleID,
                selectedBundle: selectedAuditExportBundle,
                selectedProfileID: $selectedExportProfileID,
                selectedProfile: selectedExportProfile,
                selectedTake: selectedReviewTake ?? experience.reviewTakes.first
            )
        case .appeal:
            CaptureGovernanceAppealShellCanvas(
                experience: experience,
                selectedAppealID: $selectedGovernanceAppealID,
                selectedAppeal: selectedGovernanceAppeal
            )
        default:
            VStack(alignment: .leading, spacing: 16) {
                modeHeroSurface
                ForEach(experience.panels(for: selectedMode)) { panel in
                    CapturePanelCard(panel: panel, style: experience.cardStyle)
                }
            }
        }
    }

    private var modeHeroSurface: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(alignment: .top, spacing: 16) {
                ZStack {
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .fill(experience.primaryStyle.backgroundColor.swiftUIColor.opacity(0.14))
                        .frame(width: 72, height: 72)

                    Image(systemName: selectedMode.symbolName)
                        .font(.system(size: 30, weight: .semibold))
                        .foregroundStyle(experience.primaryStyle.backgroundColor.swiftUIColor)
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text(heroTitle(for: selectedMode))
                        .font(experience.cardStyle.typography.swiftUIFont.weight(.semibold))
                        .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)

                    Text(heroSummary(for: selectedMode))
                        .font(.subheadline)
                        .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.8))
                        .fixedSize(horizontal: false, vertical: true)
                }
            }

            HStack(spacing: 12) {
                CaptureInspectorTile(
                    title: "Live coach",
                    detail: experience.liveCoachConnected ? "Connected" : "Solo authority",
                    symbolName: "wave.3.right.circle.fill"
                )
                CaptureInspectorTile(
                    title: "Connection",
                    detail: experience.connectionQualityLabel,
                    symbolName: "dot.radiowaves.left.and.right"
                )
                CaptureInspectorTile(
                    title: "Watch",
                    detail: experience.watchRemoteStatus,
                    symbolName: "applewatch"
                )
            }
        }
        .padding(22)
        .background(
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .fill(experience.primaryStyle.backgroundColor.swiftUIColor.opacity(0.1))
                .overlay(
                    RoundedRectangle(cornerRadius: 26, style: .continuous)
                        .stroke(experience.primaryStyle.backgroundColor.swiftUIColor.opacity(0.22), lineWidth: 1)
                )
        )
    }

    private var regularModeRail: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Authority Modes")
                .font(.headline)
                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)

            ForEach(CaptureShellMode.allCases) { mode in
                modeButton(for: mode, vertical: true)
            }

            Spacer(minLength: 0)
        }
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(experience.cardStyle.backgroundColor.swiftUIColor.opacity(0.88))
                .overlay(
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .stroke(experience.cardStyle.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
    }

    private var compactModeBar: some View {
        VStack(spacing: 12) {
            Divider()
                .overlay(experience.cardStyle.borderColor?.swiftUIColor.opacity(0.7) ?? .clear)

            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 3), spacing: 12) {
                ForEach(CaptureShellMode.allCases) { mode in
                    modeButton(for: mode, vertical: false)
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 8)
        }
        .padding(.top, 8)
        .background(.ultraThinMaterial)
    }

    @ViewBuilder
    private var inspectorColumn: some View {
        switch selectedMode {
        case .home:
            CaptureHomeInspectorPane(
                experience: experience,
                selectedRecentWork: selectedRecentWork
            )
        case .recovery:
            CaptureRecoveryInspectorPane(
                experience: experience,
                selectedCandidate: selectedRecoveryCandidate
            )
        case .session:
            CaptureSessionInspectorPane(
                experience: experience,
                selectedJoinRequest: selectedJoinRequest
            )
        case .approval:
            CaptureApprovalAdminInspectorPane(
                experience: experience,
                selectedParticipant: selectedApprovalParticipant,
                selectedRequest: selectedApprovalAdminRequest
            )
        case .audit:
            CaptureRecoveryAuditInspectorPane(
                experience: experience,
                selectedEvent: selectedAuditEvent
            )
        case .remote:
            CaptureRemoteControlInspectorPane(
                experience: experience,
                selectedJoinRequest: selectedJoinRequest,
                selectedRemoteRequest: selectedRemoteRequest,
                selectedGovernanceDispute: selectedRemoteGovernanceDispute
            )
        case .review:
            CaptureReviewInspectorPane(
                experience: experience,
                selectedTake: selectedReviewTake,
                selectedCompareTake: selectedReviewCompareTake
            )
        case .export:
            CaptureExportInspectorPane(
                experience: experience,
                selectedBundle: selectedAuditExportBundle,
                selectedProfile: selectedExportProfile,
                selectedTake: selectedReviewTake ?? experience.reviewTakes.first
            )
        case .appeal:
            CaptureGovernanceAppealInspectorPane(
                experience: experience,
                selectedAppeal: selectedGovernanceAppeal
            )
        default:
            genericInspectorColumn
        }
    }

    private var genericInspectorColumn: some View {
        VStack(alignment: .leading, spacing: 16) {
            CaptureInspectorCard(title: "Recent Work", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(experience.recentWork) { item in
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text(item.title)
                                    .font(.subheadline.weight(.semibold))
                                Spacer(minLength: 8)
                                Text(item.status)
                                    .font(.caption.weight(.semibold))
                                    .foregroundStyle(experience.primaryStyle.backgroundColor.swiftUIColor)
                            }

                            Text(item.detail)
                                .font(.footnote)
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.76))
                        }
                    }
                }
            }

            CaptureInspectorCard(title: "Trust + Packages", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Import policy",
                        detail: experience.accessPolicy.isSatisfied ? "Ready for intake" : "Needs review",
                        symbolName: "checkmark.shield"
                    )
                    CaptureInspectorTile(
                        title: "Required capabilities",
                        detail: "\(experience.accessPolicy.requiredCapabilities.count)",
                        symbolName: "square.stack.3d.up"
                    )
                    CaptureInspectorTile(
                        title: "Shell revision",
                        detail: experience.versionMarker.designLanguageRevision ?? "capture-shell",
                        symbolName: "paintpalette"
                    )
                }
            }

            Spacer(minLength: 0)
        }
    }

    private func actionTitle(for mode: CaptureShellMode) -> String {
        switch mode {
        case .home: "Open Recovery"
        case .recovery: "Open Session"
        case .session: "Open Approval"
        case .approval: "Open Audit"
        case .audit: "Open Remote"
        case .remote: "Go Live"
        case .capture: "Move to Review"
        case .review: "Open Export"
        case .export: "Open Appeal"
        case .appeal: "Browse Library"
        case .library: "Open Settings"
        case .settings: "Back Home"
        }
    }

    private func heroTitle(for mode: CaptureShellMode) -> String {
        switch mode {
        case .home:
            "One authority app, twelve clear zones"
        case .recovery:
            "Make interrupted local work legible before anything resumes or disappears"
        case .session:
            "Prepare scripts, permissions, and join approvals before the actor steps in"
        case .approval:
            "Grant, renew, or revoke remote authority without losing local control"
        case .audit:
            "Review local trust events, evidence groups, and closure state before authority continues"
        case .remote:
            "Review disputes, receipts, and local authority boundaries before remote decisions can affect capture truth"
        case .capture:
            "Maintain the most reliable surface in the ecosystem"
        case .review:
            "Review takes and trigger transformations without widening into desktop editing"
        case .export:
            "Keep archive handoff bundles, receipts, and custody history visible before proof transfers"
        case .appeal:
            "Challenge governance receipts, route relief evidence, and keep denial or reinstatement explicit"
        case .library:
            "Keep broader project context accessible while protecting capture focus"
        case .settings:
            "Make trust, permissions, and recording state explicit"
        }
    }

    private func heroSummary(for mode: CaptureShellMode) -> String {
        switch mode {
        case .home:
            "The root shell now orients recent work, approval-aware live session entry, and package-backed readiness instead of rendering placeholder copy."
        case .recovery:
            "Recovery keeps interrupted drafts, blocked attachments, and discard choices explicit, with no silent restore of remote power or delivery depth."
        case .session:
            "Session prep keeps project truth, docs, and live-coach setup together for both iPhone and iPad."
        case .approval:
            "Approval admin keeps pending grants, expiring windows, revokes, and local reset consequences visible before remote intent moves deeper into the session."
        case .audit:
            "Audit turns recovery evidence, breach review, and remediation into one local-first shell instead of scattering that truth across recovery, approval, and export."
        case .remote:
            "Remote governance keeps request intent, exported-proof disputes, acknowledgements, and revocations on one local-first trail before anything can reopen control."
        case .capture:
            "Capture keeps prompt truth, remote connection clarity, and record confidence visible while preserving actor focus."
        case .review:
            "Review is immediate and actor-safe: takes, SmartFill, PiP, and lightweight export seams without becoming the Mac app."
        case .export:
            "Archive handoff clarifies bundle selection, downstream receipt state, retry boundaries, and custody history without widening into cloud upload or another product surface."
        case .appeal:
            "Appeal keeps receipt challenges, relief corridors, evidence routing, denials, and bounded reinstatements on one local-first trail instead of smearing them across remote and export."
        case .library:
            "Library broadens context across scripts, notes, and takes without erasing the app’s authority posture."
        case .settings:
            "Settings surfaces privacy, trust, storage, and teleprompter defaults so live state never feels hidden."
        }
    }

    @ViewBuilder
    private func modeButton(for mode: CaptureShellMode, vertical: Bool) -> some View {
        let isSelected = mode == selectedMode
        let foreground = isSelected ? experience.primaryStyle.foregroundColor.swiftUIColor : experience.chipStyle.foregroundColor.swiftUIColor
        let background = isSelected ? experience.primaryStyle.backgroundColor.swiftUIColor : experience.chipStyle.backgroundColor.swiftUIColor.opacity(0.96)
        let border = isSelected ? experience.primaryStyle.backgroundColor.swiftUIColor : (experience.chipStyle.borderColor?.swiftUIColor ?? .clear)

        Button {
            selectedMode = mode
        } label: {
            Group {
                if vertical {
                    HStack(spacing: 12) {
                        Image(systemName: mode.symbolName)
                            .font(.system(size: 16, weight: .semibold))
                            .frame(width: 22)

                        VStack(alignment: .leading, spacing: 2) {
                            Text(mode.title)
                                .font(.subheadline.weight(.semibold))
                            Text(mode.subtitle)
                                .font(.caption)
                                .lineLimit(2)
                                .foregroundStyle(foreground.opacity(0.78))
                        }

                        Spacer(minLength: 8)
                    }
                } else {
                    VStack(spacing: 6) {
                        Image(systemName: mode.symbolName)
                            .font(.system(size: 15, weight: .semibold))
                        Text(mode.title)
                            .font(.footnote.weight(.semibold))
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
            .foregroundStyle(foreground)
            .padding(.horizontal, vertical ? 14 : 10)
            .padding(.vertical, vertical ? 14 : 12)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(background)
                    .overlay(
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .stroke(border, lineWidth: 1)
                    )
            )
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier(mode.actionIdentifier)
    }
}

private struct CaptureBackgroundView: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    ColorToken.surfaceCanvas.swiftUIColor,
                    ColorToken.surfaceCanvas.swiftUIColor.opacity(0.96),
                    ColorToken.brandPrimary.swiftUIColor.opacity(0.18),
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            Circle()
                .fill(ColorToken.brandPrimary.swiftUIColor.opacity(0.12))
                .frame(width: 320, height: 320)
                .offset(x: 160, y: -260)
                .blur(radius: 20)

            Circle()
                .fill(ColorToken.strokeSubtle.swiftUIColor.opacity(0.25))
                .frame(width: 260, height: 260)
                .offset(x: -180, y: 250)
                .blur(radius: 16)
        }
    }
}

private struct CaptureMetricBadge: View {
    let title: String
    let value: String
    let symbolName: String

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: symbolName)
                .font(.caption.weight(.semibold))
            VStack(alignment: .leading, spacing: 2) {
                Text(title.uppercased())
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(ColorToken.contentPrimary.swiftUIColor.opacity(0.65))
                Text(value)
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(ColorToken.contentPrimary.swiftUIColor)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(
            Capsule()
                .fill(ColorToken.surfaceCanvas.swiftUIColor.opacity(0.7))
                .overlay(
                    Capsule()
                        .stroke(ColorToken.strokeSubtle.swiftUIColor.opacity(0.8), lineWidth: 1)
                )
        )
    }
}

private struct CaptureMetricPill: View {
    let metric: CaptureShellMetric
    let style: PlatformPrimitiveStyle

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: metric.symbolName)
                .font(.caption.weight(.semibold))
            VStack(alignment: .leading, spacing: 1) {
                Text(metric.title)
                    .font(.caption2.weight(.bold))
                Text(metric.value)
                    .font(.footnote.weight(.semibold))
            }
        }
        .foregroundStyle(style.foregroundColor.swiftUIColor)
        .padding(.horizontal, style.horizontalPadding.cgFloat)
        .padding(.vertical, style.verticalPadding.cgFloat)
        .background(
            Capsule()
                .fill(style.backgroundColor.swiftUIColor)
                .overlay(
                    Capsule()
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
    }
}

private struct CaptureActionButton: View {
    let title: String
    let subtitle: String
    let style: PlatformPrimitiveStyle
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(style.typography.swiftUIFont)
                    .fontWeight(.semibold)
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.84))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .foregroundStyle(style.foregroundColor.swiftUIColor)
            .padding(.horizontal, style.horizontalPadding.cgFloat)
            .padding(.vertical, style.verticalPadding.cgFloat + 6)
            .background(
                RoundedRectangle(cornerRadius: style.cornerRadius.cgFloat + 6, style: .continuous)
                    .fill(style.backgroundColor.swiftUIColor)
            )
        }
        .buttonStyle(.plain)
    }
}

struct CapturePanelCard: View {
    let panel: CaptureShellPanel
    let style: PlatformPrimitiveStyle

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 8) {
                Text(panel.eyebrow.uppercased())
                    .font(.caption.weight(.bold))
                    .foregroundStyle(ColorToken.brandPrimary.swiftUIColor)

                Text(panel.title)
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor)

                Text(panel.summary)
                    .font(.body)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.8))
                    .fixedSize(horizontal: false, vertical: true)
            }

            VStack(alignment: .leading, spacing: 10) {
                ForEach(panel.bulletPoints, id: \.self) { point in
                    HStack(alignment: .top, spacing: 10) {
                        Circle()
                            .fill(ColorToken.brandPrimary.swiftUIColor)
                            .frame(width: 7, height: 7)
                            .padding(.top, 6)
                        Text(point)
                            .font(.subheadline)
                            .foregroundStyle(style.foregroundColor.swiftUIColor)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }

            if let footer = panel.footer {
                Text(footer)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.7))
            }
        }
        .padding(style.horizontalPadding.cgFloat + 6)
        .background(
            RoundedRectangle(cornerRadius: style.cornerRadius.cgFloat + 10, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.92))
                .overlay(
                    RoundedRectangle(cornerRadius: style.cornerRadius.cgFloat + 10, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
    }
}

struct CaptureInspectorCard<Content: View>: View {
    let title: String
    let style: PlatformPrimitiveStyle
    let content: Content

    init(title: String, style: PlatformPrimitiveStyle, @ViewBuilder content: () -> Content) {
        self.title = title
        self.style = style
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(title)
                .font(.headline)
                .foregroundStyle(style.foregroundColor.swiftUIColor)

            content
        }
        .padding(style.horizontalPadding.cgFloat + 4)
        .background(
            RoundedRectangle(cornerRadius: style.cornerRadius.cgFloat + 8, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.9))
                .overlay(
                    RoundedRectangle(cornerRadius: style.cornerRadius.cgFloat + 8, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
    }
}

struct CaptureInspectorTile: View {
    let title: String
    let detail: String
    let symbolName: String

    var body: some View {
        HStack(alignment: .center, spacing: 10) {
            Image(systemName: symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18)
                .foregroundStyle(ColorToken.brandPrimary.swiftUIColor)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(ColorToken.contentPrimary.swiftUIColor.opacity(0.7))
                Text(detail)
                    .font(.footnote.weight(.medium))
                    .foregroundStyle(ColorToken.contentPrimary.swiftUIColor)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(ColorToken.surfaceCanvas.swiftUIColor.opacity(0.6))
        )
    }
}

extension ColorToken {
    var swiftUIColor: Color {
        let stripped = hexRGBA.replacingOccurrences(of: "#", with: "")
        let value = UInt64(stripped, radix: 16) ?? 0
        let red = Double((value >> 24) & 0xFF) / 255.0
        let green = Double((value >> 16) & 0xFF) / 255.0
        let blue = Double((value >> 8) & 0xFF) / 255.0
        let alpha = Double(value & 0xFF) / 255.0
        return Color(.sRGB, red: red, green: green, blue: blue, opacity: alpha)
    }
}

extension TypographyToken {
    var swiftUIFont: Font {
        Font.custom(familyName, size: CGFloat(pointSize), relativeTo: relativeTextStyle)
            .weight(weight.swiftUIFontWeight)
    }

    private var relativeTextStyle: Font.TextStyle {
        switch role {
        case .display: .largeTitle
        case .title: .title2
        case .body: .body
        case .label: .headline
        case .caption: .caption
        }
    }
}

extension SpacingToken {
    var cgFloat: CGFloat {
        CGFloat(points)
    }
}

extension TypographyWeight {
    var swiftUIFontWeight: Font.Weight {
        switch self {
        case .light: .light
        case .regular: .regular
        case .medium: .medium
        case .semibold: .semibold
        case .bold: .bold
        }
    }
}
