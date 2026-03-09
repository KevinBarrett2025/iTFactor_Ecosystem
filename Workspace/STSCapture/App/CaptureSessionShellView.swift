import SwiftUI

import STSPlatformAdapters
import STSUIFoundation

struct CaptureHomeShellCanvas: View {
    let experience: CaptureShellExperience
    @Binding var selectedRecentWorkID: String?
    let selectedRecentWork: CaptureRecentWorkItem?
    let onOpenMode: (CaptureShellMode) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CaptureCanvasCard(
                eyebrow: "Entry",
                title: "Choose the next authority path",
                summary: "Home now routes through explicit session, capture, and review entry cards instead of a generic placeholder shell.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(experience.modeEntryCards) { card in
                        Button {
                            onOpenMode(card.mode)
                        } label: {
                            HStack(alignment: .top, spacing: 12) {
                                Image(systemName: card.mode.symbolName)
                                    .font(.system(size: 17, weight: .semibold))
                                    .frame(width: 24, height: 24)
                                    .foregroundStyle(experience.primaryStyle.backgroundColor.swiftUIColor)

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(card.title)
                                        .font(.headline)
                                        .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)

                                    Text(card.summary)
                                        .font(.subheadline)
                                        .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.78))
                                        .fixedSize(horizontal: false, vertical: true)
                                }

                                Spacer(minLength: 8)

                                CaptureShellChip(
                                    text: card.badge,
                                    foreground: experience.primaryStyle.foregroundColor.swiftUIColor,
                                    background: experience.primaryStyle.backgroundColor.swiftUIColor
                                )
                            }
                            .padding(16)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(
                                RoundedRectangle(cornerRadius: 20, style: .continuous)
                                    .fill(experience.primaryStyle.backgroundColor.swiftUIColor.opacity(0.08))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                                            .stroke(experience.primaryStyle.backgroundColor.swiftUIColor.opacity(0.18), lineWidth: 1)
                                    )
                            )
                        }
                        .buttonStyle(.plain)
                        .accessibilityIdentifier(card.accessibilityIdentifier)
                    }
                }
            }
            .accessibilityIdentifier("stscapture-home-entry-shell")

            CaptureCanvasCard(
                eyebrow: "Recent Work",
                title: "Resume the right session without guesswork",
                summary: "Recent cards stay visible at the root while preserving where the next resume path should land.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(experience.recentWork) { item in
                        let isSelected = item.id == selectedRecentWork?.id

                        Button {
                            selectedRecentWorkID = item.id
                        } label: {
                            HStack(alignment: .top, spacing: 12) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(item.title)
                                        .font(.headline)
                                        .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)
                                    Text(item.detail)
                                        .font(.subheadline)
                                        .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.76))
                                        .fixedSize(horizontal: false, vertical: true)
                                }

                                Spacer(minLength: 8)

                                VStack(alignment: .trailing, spacing: 6) {
                                    CaptureShellChip(
                                        text: item.status,
                                        foreground: experience.primaryStyle.foregroundColor.swiftUIColor,
                                        background: experience.primaryStyle.backgroundColor.swiftUIColor
                                    )
                                    Text("Resume in \(item.resumeMode.title)")
                                        .font(.caption.weight(.semibold))
                                        .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.7))
                                }
                            }
                            .padding(16)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(
                                RoundedRectangle(cornerRadius: 20, style: .continuous)
                                    .fill(isSelected ? experience.primaryStyle.backgroundColor.swiftUIColor.opacity(0.12) : experience.cardStyle.backgroundColor.swiftUIColor.opacity(0.54))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                                            .stroke(
                                                isSelected ? experience.primaryStyle.backgroundColor.swiftUIColor : (experience.cardStyle.borderColor?.swiftUIColor ?? .clear),
                                                lineWidth: 1
                                            )
                                    )
                            )
                        }
                        .buttonStyle(.plain)
                        .accessibilityIdentifier(item.accessibilityIdentifier)
                    }
                }
            }
            .accessibilityIdentifier("stscapture-home-recent-work")
        }
    }
}

struct CaptureSessionShellCanvas: View {
    let experience: CaptureShellExperience
    @Binding var selectedJoinRequestID: String?
    let selectedJoinRequest: CaptureJoinRequest?

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CaptureCanvasCard(
                eyebrow: "Session Readiness",
                title: "Project, join code, and live state stay explicit before recording begins",
                summary: "The first session shell keeps readiness visible and keeps approval gating local-first before the actor enters capture.",
                style: experience.cardStyle
            ) {
                VStack(alignment: .leading, spacing: 14) {
                    HStack(spacing: 12) {
                        CaptureStatusMetric(title: "Project", value: experience.projectTitle, symbolName: "folder.fill")
                        CaptureStatusMetric(title: "Session", value: experience.sessionTitle, symbolName: "rectangle.stack.badge.person.crop")
                    }

                    HStack(spacing: 12) {
                        CaptureStatusMetric(title: "Join Code", value: experience.joinCode, symbolName: "key.fill")
                        CaptureStatusMetric(title: "Coach Link", value: experience.liveCoachConnected ? "Connected" : "Waiting", symbolName: "wave.3.right.circle.fill")
                    }
                }
            }
            .accessibilityIdentifier("stscapture-session-readiness-shell")

            CaptureCanvasCard(
                eyebrow: "Preparation",
                title: "Stage authority-safe session prep before going live",
                summary: "Project truth, teleprompter defaults, documents, and approval gating now have a dedicated prep shell.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(experience.sessionPrepChecklist) { item in
                        CaptureChecklistRow(item: item, style: experience.cardStyle)
                            .accessibilityIdentifier(item.accessibilityIdentifier)
                    }
                }
            }
            .accessibilityIdentifier("stscapture-session-prep-shell")

            CaptureCanvasCard(
                eyebrow: "Join Approval",
                title: "Review and approve remote access deliberately",
                summary: "Live-coach joins remain explicit requests, with the selected request detail kept visible before approval.",
                style: experience.cardStyle
            ) {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(experience.joinRequests) { request in
                        let isSelected = request.id == selectedJoinRequest?.id

                        Button {
                            selectedJoinRequestID = request.id
                        } label: {
                            HStack(alignment: .top, spacing: 12) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(request.displayName)
                                        .font(.headline)
                                        .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)
                                    Text("\(request.role) · \(request.requestedScope)")
                                        .font(.subheadline)
                                        .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.76))
                                        .fixedSize(horizontal: false, vertical: true)
                                }

                                Spacer(minLength: 8)

                                CaptureShellChip(
                                    text: request.status,
                                    foreground: experience.primaryStyle.foregroundColor.swiftUIColor,
                                    background: experience.primaryStyle.backgroundColor.swiftUIColor
                                )
                            }
                            .padding(16)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(
                                RoundedRectangle(cornerRadius: 20, style: .continuous)
                                    .fill(isSelected ? experience.primaryStyle.backgroundColor.swiftUIColor.opacity(0.12) : experience.cardStyle.backgroundColor.swiftUIColor.opacity(0.54))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                                            .stroke(
                                                isSelected ? experience.primaryStyle.backgroundColor.swiftUIColor : (experience.cardStyle.borderColor?.swiftUIColor ?? .clear),
                                                lineWidth: 1
                                            )
                                    )
                            )
                        }
                        .buttonStyle(.plain)
                        .accessibilityIdentifier(request.accessibilityIdentifier)
                    }

                    if let selectedJoinRequest {
                        Divider()

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Selected Request")
                                .font(.caption.weight(.bold))
                                .foregroundStyle(experience.primaryStyle.backgroundColor.swiftUIColor)
                            Text(selectedJoinRequest.displayName)
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)
                            Text("Scope: \(selectedJoinRequest.requestedScope)")
                                .font(.footnote)
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.74))
                        }
                    }
                }
            }
            .accessibilityIdentifier("stscapture-session-join-approvals")

            CaptureCanvasCard(
                eyebrow: "Documents",
                title: "Keep sides and references adjacent to live authority state",
                summary: "The session shell now makes room for focused document access without collapsing into a desktop document browser.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(experience.sessionDocuments) { document in
                        HStack(alignment: .top, spacing: 12) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(document.title)
                                    .font(.headline)
                                    .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)
                                Text(document.detail)
                                    .font(.subheadline)
                                    .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.76))
                                    .fixedSize(horizontal: false, vertical: true)
                            }

                            Spacer(minLength: 8)

                            CaptureShellChip(
                                text: document.kindLabel,
                                foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                background: experience.chipStyle.backgroundColor.swiftUIColor
                            )
                        }
                        .padding(16)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 20, style: .continuous)
                                .fill(experience.cardStyle.backgroundColor.swiftUIColor.opacity(0.54))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                                        .stroke(experience.cardStyle.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                                )
                        )
                        .accessibilityIdentifier(document.accessibilityIdentifier)
                    }
                }
            }
            .accessibilityIdentifier("stscapture-session-document-shell")
        }
    }
}

struct CaptureApprovalAdminShellCanvas: View {
    let experience: CaptureShellExperience
    @Binding var selectedParticipantID: String?
    let selectedParticipant: CaptureApprovalParticipant?
    @Binding var selectedRequestID: String?
    let selectedRequest: CaptureApprovalAdminRequest?

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CaptureCanvasCard(
                eyebrow: "Approval Summary",
                title: "Grant, renew, or revoke remote authority without losing local control",
                summary: "Approval-admin keeps live roster state, expiring windows, and recent local decisions visible before remote intent can move deeper into the capture session.",
                style: experience.cardStyle
            ) {
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 12) {
                        CaptureStatusMetric(
                            title: "Active",
                            value: "\(experience.approvalParticipants.filter { $0.state != .pending && $0.state != .revoked }.count) live",
                            symbolName: "checkmark.shield"
                        )
                        CaptureStatusMetric(
                            title: "Pending",
                            value: "\(experience.approvalParticipants.filter { $0.state == .pending }.count) waiting",
                            symbolName: "person.badge.clock"
                        )
                    }

                    HStack(spacing: 12) {
                        CaptureStatusMetric(
                            title: "Expiring",
                            value: "\(experience.approvalParticipants.filter { $0.state == .expiring }.count) soon",
                            symbolName: "clock"
                        )
                        CaptureStatusMetric(
                            title: "Latest action",
                            value: experience.approvalOutcomes.first?.state.rawValue ?? "Granted locally",
                            symbolName: "checkmark.message.fill"
                        )
                    }
                }
            }
            .accessibilityIdentifier("stscapture-approval-summary-shell")

            CaptureCanvasCard(
                eyebrow: "Approval Roster",
                title: "Approval roster keeps role state and expiration visible",
                summary: "Pending, limited, expiring, and revoked participants stay visible so the actor can grant, renew, or revoke without losing the local trust picture.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(experience.approvalParticipants) { participant in
                        let isSelected = participant.id == selectedParticipant?.id

                        Button {
                            selectedParticipantID = participant.id
                        } label: {
                            CaptureApprovalParticipantRow(
                                participant: participant,
                                isSelected: isSelected,
                                style: experience.cardStyle,
                                chipStyle: experience.chipStyle,
                                primaryStyle: experience.primaryStyle
                            )
                        }
                        .buttonStyle(.plain)
                        .accessibilityIdentifier(participant.accessibilityIdentifier)
                    }
                }
            }
            .accessibilityIdentifier("stscapture-approval-roster-shell")

            if let selectedParticipant {
                CaptureCanvasCard(
                    eyebrow: "Selected Approval",
                    title: selectedParticipant.displayName,
                    summary: selectedParticipant.detail,
                    style: experience.cardStyle
                ) {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 8) {
                            CaptureShellChip(
                                text: selectedParticipant.state.rawValue,
                                foreground: .white,
                                background: selectedParticipant.state.tintColor
                            )
                            CaptureShellChip(
                                text: selectedParticipant.windowLabel,
                                foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                background: experience.chipStyle.backgroundColor.swiftUIColor
                            )
                            CaptureShellChip(
                                text: selectedParticipant.role,
                                foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                background: experience.chipStyle.backgroundColor.swiftUIColor
                            )
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text(selectedParticipant.grantedScope)
                                .font(.headline)
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)
                            Text(selectedParticipant.nextActionLabel)
                                .font(.subheadline)
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.78))
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
                .accessibilityIdentifier("stscapture-approval-selected-shell")
            }

            CaptureCanvasCard(
                eyebrow: "Authority Requests",
                title: "Elevated authority requests stop here for local admin review",
                summary: "Renewals and fresh grants stay visible with their scope, duration, and local consequence before the actor accepts or revokes them.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(experience.approvalAdminRequests) { request in
                        let isSelected = request.id == selectedRequest?.id

                        Button {
                            selectedRequestID = request.id
                        } label: {
                            CaptureApprovalRequestRow(
                                request: request,
                                isSelected: isSelected,
                                style: experience.cardStyle,
                                chipStyle: experience.chipStyle,
                                primaryStyle: experience.primaryStyle
                            )
                        }
                        .buttonStyle(.plain)
                        .accessibilityIdentifier(request.accessibilityIdentifier)
                    }
                }
            }
            .accessibilityIdentifier("stscapture-approval-request-shell")

            if let selectedRequest {
                CaptureCanvasCard(
                    eyebrow: "Selected Decision",
                    title: selectedRequest.title,
                    summary: selectedRequest.detail,
                    style: experience.cardStyle
                ) {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 8) {
                            CaptureShellChip(
                                text: selectedRequest.trustLevel.rawValue,
                                foreground: .white,
                                background: selectedRequest.trustLevel.tintColor
                            )
                            CaptureShellChip(
                                text: selectedRequest.requestedDurationLabel,
                                foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                background: experience.chipStyle.backgroundColor.swiftUIColor
                            )
                            CaptureShellChip(
                                text: selectedRequest.decisionLabel,
                                foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                background: experience.chipStyle.backgroundColor.swiftUIColor
                            )
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text(selectedRequest.requestedScope)
                                .font(.headline)
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)
                            Text(selectedRequest.consequenceLabel)
                                .font(.subheadline)
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.78))
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
                .accessibilityIdentifier("stscapture-approval-request-detail-shell")
            }

            CaptureCanvasCard(
                eyebrow: "Admin Outcomes",
                title: "Recent admin actions and local resets stay visible",
                summary: "Grant, renew, revoke, and reset outcomes remain legible so the actor can see what changed before the remote queue continues.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(experience.approvalOutcomes) { outcome in
                        CaptureApprovalOutcomeRow(
                            outcome: outcome,
                            style: experience.cardStyle,
                            chipStyle: experience.chipStyle
                        )
                    }
                }
            }
            .accessibilityIdentifier("stscapture-approval-outcome-shell")
        }
    }
}

struct CaptureRecoveryAuditShellCanvas: View {
    let experience: CaptureShellExperience
    @Binding var selectedEventID: String?
    let selectedEvent: CaptureAuditEvent?

    private var evidenceGroups: [CaptureAuditEvidenceGroup] {
        experience.auditEvidenceGroups(for: selectedEvent?.id)
    }

    private var remediations: [CaptureAuditRemediation] {
        experience.auditRemediations(for: selectedEvent?.id)
    }

    private var outcomes: [CaptureAuditOutcome] {
        experience.auditOutcomes(for: selectedEvent?.id)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CaptureCanvasCard(
                eyebrow: "Audit Summary",
                title: "Recovery evidence and trust exceptions stay visible before work continues",
                summary: "The recovery-audit shell turns local breach review, exception handling, and remediation closure into an explicit actor-readable lane instead of silent cleanup.",
                style: experience.cardStyle
            ) {
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 12) {
                        CaptureStatusMetric(
                            title: "Ledger",
                            value: "\(experience.auditEvents.count) events",
                            symbolName: "list.bullet.rectangle"
                        )
                        CaptureStatusMetric(
                            title: "Critical",
                            value: "\(experience.auditEvents.filter { $0.severity == .breach }.count) breach",
                            symbolName: "shield"
                        )
                    }

                    HStack(spacing: 12) {
                        CaptureStatusMetric(
                            title: "Latest state",
                            value: selectedEvent?.closureState.rawValue ?? "Open",
                            symbolName: "checkmark.message.fill"
                        )
                        CaptureStatusMetric(
                            title: "Recall",
                            value: "Local-first",
                            symbolName: "arrow.uturn.backward.circle.fill"
                        )
                    }
                }
            }
            .accessibilityIdentifier("stscapture-audit-summary-shell")

            CaptureCanvasCard(
                eyebrow: "Event Ledger",
                title: "Choose the recovery or trust event to inspect",
                summary: "The ledger keeps breaches, exceptions, and recovery closures grouped as visible local events before the actor decides whether to remediate, recall, or continue.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(experience.auditEvents) { event in
                        let isSelected = event.id == selectedEvent?.id

                        Button {
                            selectedEventID = event.id
                        } label: {
                            CaptureAuditEventRow(
                                event: event,
                                isSelected: isSelected,
                                style: experience.cardStyle,
                                chipStyle: experience.chipStyle,
                                primaryStyle: experience.primaryStyle
                            )
                        }
                        .buttonStyle(.plain)
                        .accessibilityIdentifier(event.accessibilityIdentifier)
                    }
                }
            }
            .accessibilityIdentifier("stscapture-audit-ledger-shell")

            if let selectedEvent {
                CaptureCanvasCard(
                    eyebrow: "Selected Audit",
                    title: selectedEvent.title,
                    summary: selectedEvent.detail,
                    style: experience.cardStyle
                ) {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 8) {
                            CaptureShellChip(
                                text: selectedEvent.eventKind.rawValue,
                                foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                background: experience.chipStyle.backgroundColor.swiftUIColor
                            )
                            CaptureShellChip(
                                text: selectedEvent.severity.rawValue,
                                foreground: .white,
                                background: selectedEvent.severity.tintColor
                            )
                            CaptureShellChip(
                                text: selectedEvent.closureState.rawValue,
                                foreground: .white,
                                background: selectedEvent.closureState.tintColor
                            )
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text(selectedEvent.evidenceSummary)
                                .font(.headline)
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)
                            Text(selectedEvent.recallLabel)
                                .font(.subheadline)
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.78))
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
                .accessibilityIdentifier("stscapture-audit-selected-shell")
            }

            CaptureCanvasCard(
                eyebrow: "Evidence Groups",
                title: "Evidence stays grouped so closure and recall remain explainable",
                summary: "Audit evidence remains grouped by trust trail, request trail, and local artifact path so the actor can inspect what supports the remediation decision.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(evidenceGroups) { group in
                        CaptureAuditEvidenceRow(
                            group: group,
                            style: experience.cardStyle,
                            chipStyle: experience.chipStyle
                        )
                    }
                }
            }
            .accessibilityIdentifier("stscapture-audit-evidence-shell")

            CaptureCanvasCard(
                eyebrow: "Remediation",
                title: "Remediation and closure stay explicit",
                summary: "The audit shell makes the next local remediation step visible before it routes back to Approval, Recovery, or Export.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(remediations) { remediation in
                        CaptureAuditRemediationRow(
                            remediation: remediation,
                            style: experience.cardStyle,
                            chipStyle: experience.chipStyle
                        )
                    }
                }
            }
            .accessibilityIdentifier("stscapture-audit-remediation-shell")

            CaptureCanvasCard(
                eyebrow: "Audit Outcomes",
                title: "Recorded outcomes and recall paths stay visible after remediation",
                summary: "The lane preserves whether the event was only recorded, fully closed, or still recallable from a local path before work moves deeper into the session.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(outcomes) { outcome in
                        CaptureAuditOutcomeRow(
                            outcome: outcome,
                            style: experience.cardStyle,
                            chipStyle: experience.chipStyle
                        )
                    }
                }
            }
            .accessibilityIdentifier("stscapture-audit-outcome-shell")
        }
    }
}

struct CaptureRemoteControlShellCanvas: View {
    let experience: CaptureShellExperience
    @Binding var selectedJoinRequestID: String?
    let selectedJoinRequest: CaptureJoinRequest?
    @Binding var selectedRemoteRequestID: String?
    let selectedRemoteRequest: CaptureRemoteCommandRequest?
    @Binding var selectedGovernanceDisputeID: String?
    let selectedGovernanceDispute: CaptureRemoteGovernanceDispute?

    private var selectedResolutions: [CaptureRemoteAuthorityResolution] {
        experience.remoteAuthorityResolutions(for: selectedGovernanceDispute?.id)
    }

    private var selectedReceipts: [CaptureRemoteGovernanceReceipt] {
        experience.remoteGovernanceReceipts(for: selectedGovernanceDispute?.id)
    }

    private var selectedHistory: [CaptureRemoteDecisionHistoryEntry] {
        experience.remoteDecisionHistory(for: selectedGovernanceDispute?.id)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CaptureCanvasCard(
                eyebrow: "Presence",
                title: "Remote governance keeps presence visible before authority changes",
                summary: "Coach and support surfaces can connect early, but the local device still owns capture truth, dispute review, and every exported-proof acknowledgement.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(experience.remotePresence) { presence in
                        CaptureRemotePresenceRow(
                            presence: presence,
                            style: experience.cardStyle,
                            chipStyle: experience.chipStyle
                        )
                    }
                }
            }
            .accessibilityIdentifier("stscapture-remote-presence-shell")

            CaptureCanvasCard(
                eyebrow: "Approval",
                title: "Join approval and escalation still stop at local governance",
                summary: "Presence does not equal control. Requested scope, dispute boundaries, and revocation posture stay visible before anything changes locally.",
                style: experience.cardStyle
            ) {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(experience.joinRequests) { request in
                        let isSelected = request.id == selectedJoinRequest?.id

                        Button {
                            selectedJoinRequestID = request.id
                        } label: {
                            HStack(alignment: .top, spacing: 12) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(request.displayName)
                                        .font(.headline)
                                        .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)
                                    Text("\(request.role) · \(request.requestedScope)")
                                        .font(.subheadline)
                                        .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.76))
                                        .fixedSize(horizontal: false, vertical: true)
                                }

                                Spacer(minLength: 8)

                                CaptureShellChip(
                                    text: request.status,
                                    foreground: experience.primaryStyle.foregroundColor.swiftUIColor,
                                    background: experience.primaryStyle.backgroundColor.swiftUIColor
                                )
                            }
                            .padding(16)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(
                                RoundedRectangle(cornerRadius: 20, style: .continuous)
                                    .fill(isSelected ? experience.primaryStyle.backgroundColor.swiftUIColor.opacity(0.12) : experience.cardStyle.backgroundColor.swiftUIColor.opacity(0.54))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                                            .stroke(
                                                isSelected ? experience.primaryStyle.backgroundColor.swiftUIColor : (experience.cardStyle.borderColor?.swiftUIColor ?? .clear),
                                                lineWidth: 1
                                            )
                                    )
                            )
                        }
                        .buttonStyle(.plain)
                        .accessibilityIdentifier("stscapture-remote-approval-\(request.id)")
                    }

                    if let selectedJoinRequest {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Escalation law")
                                .font(.caption.weight(.bold))
                                .foregroundStyle(experience.primaryStyle.backgroundColor.swiftUIColor)

                            Text(selectedJoinRequest.displayName)
                                .font(.headline)
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)

                            Text(selectedJoinRequest.requestedScope)
                                .font(.subheadline)
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.78))
                                .fixedSize(horizontal: false, vertical: true)

                            HStack(spacing: 8) {
                                CaptureShellChip(
                                    text: selectedJoinRequest.status,
                                    foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                    background: experience.chipStyle.backgroundColor.swiftUIColor
                                )
                                CaptureShellChip(
                                    text: experience.remoteTrustStateLabel,
                                    foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                    background: experience.chipStyle.backgroundColor.swiftUIColor
                                )
                            }

                            Text(experience.remoteApprovalPolicyLabel)
                                .font(.footnote)
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.72))
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .padding(16)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 20, style: .continuous)
                                .fill(experience.cardStyle.backgroundColor.swiftUIColor.opacity(0.54))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                                        .stroke(experience.cardStyle.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                                )
                        )
                        .accessibilityIdentifier("stscapture-remote-escalation-law")
                    }
                }
            }
            .accessibilityIdentifier("stscapture-remote-approval-shell")

            CaptureCanvasCard(
                eyebrow: "Request Queue",
                title: "Remote intent stays queued beside the governance trail",
                summary: "The shell still distinguishes advisory, guarded, and elevated intent before any request can change prompt, take, or recording state.",
                style: experience.cardStyle
            ) {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(experience.remoteCommandRequests) { request in
                        let isSelected = request.id == selectedRemoteRequest?.id

                        Button {
                            selectedRemoteRequestID = request.id
                        } label: {
                            HStack(alignment: .top, spacing: 12) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(request.title)
                                        .font(.headline)
                                        .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)
                                    Text(request.detail)
                                        .font(.subheadline)
                                        .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.76))
                                        .fixedSize(horizontal: false, vertical: true)
                                }

                                Spacer(minLength: 8)

                                VStack(alignment: .trailing, spacing: 6) {
                                    CaptureShellChip(
                                        text: request.trustLevel.rawValue,
                                        foreground: .white,
                                        background: request.trustLevel.tintColor
                                    )
                                    Text(request.status.rawValue)
                                        .font(.caption.weight(.semibold))
                                        .foregroundStyle(request.status.tintColor)
                                }
                            }
                            .padding(16)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(
                                RoundedRectangle(cornerRadius: 20, style: .continuous)
                                    .fill(isSelected ? experience.primaryStyle.backgroundColor.swiftUIColor.opacity(0.12) : experience.cardStyle.backgroundColor.swiftUIColor.opacity(0.54))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                                            .stroke(
                                                isSelected ? experience.primaryStyle.backgroundColor.swiftUIColor : (experience.cardStyle.borderColor?.swiftUIColor ?? .clear),
                                                lineWidth: 1
                                            )
                                    )
                            )
                        }
                        .buttonStyle(.plain)
                        .accessibilityIdentifier(request.accessibilityIdentifier)
                    }

                    if let selectedRemoteRequest {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Selected request")
                                .font(.caption.weight(.bold))
                                .foregroundStyle(experience.primaryStyle.backgroundColor.swiftUIColor)

                            Text(selectedRemoteRequest.requestedBy)
                                .font(.headline)
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)

                            HStack(spacing: 8) {
                                CaptureShellChip(
                                    text: selectedRemoteRequest.commandLabel,
                                    foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                    background: experience.chipStyle.backgroundColor.swiftUIColor
                                )
                                CaptureShellChip(
                                    text: selectedRemoteRequest.status.rawValue,
                                    foreground: .white,
                                    background: selectedRemoteRequest.status.tintColor
                                )
                            }
                        }
                        .padding(16)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 20, style: .continuous)
                                .fill(experience.cardStyle.backgroundColor.swiftUIColor.opacity(0.54))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                                        .stroke(experience.cardStyle.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                                )
                        )
                        .accessibilityIdentifier("stscapture-remote-request-detail")
                    }
                }
            }
            .accessibilityIdentifier("stscapture-remote-request-queue")

            if let selectedRemoteRequest, selectedRemoteRequest.requiresLocalConfirmation {
                CaptureCanvasCard(
                    eyebrow: "Local Confirmation",
                    title: selectedRemoteRequest.confirmationTitle ?? "Local approval required",
                    summary: selectedRemoteRequest.confirmationDetail ?? "This request needs an explicit local decision before it can affect capture.",
                    style: experience.cardStyle
                ) {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 8) {
                            CaptureShellChip(
                                text: selectedRemoteRequest.trustLevel.rawValue,
                                foreground: .white,
                                background: selectedRemoteRequest.trustLevel.tintColor
                            )
                            if let impactLabel = selectedRemoteRequest.impactLabel {
                                CaptureShellChip(
                                    text: impactLabel,
                                    foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                    background: experience.chipStyle.backgroundColor.swiftUIColor
                                )
                            }
                        }

                        if let responseWindowLabel = selectedRemoteRequest.responseWindowLabel {
                            Text(responseWindowLabel)
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(experience.primaryStyle.backgroundColor.swiftUIColor)
                        }

                        Text("Only the local device can approve elevated requests that alter capture truth, pause state, or owner-visible overlays.")
                            .font(.footnote)
                            .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.76))
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
                .accessibilityIdentifier("stscapture-remote-confirmation-shell")
            }

            CaptureCanvasCard(
                eyebrow: "Governance Summary",
                title: "Choose the exported-proof or authority dispute to review",
                summary: "Disputes stay attached to the exact packet, reset notice, or closure summary that triggered them, so acknowledgements and overrides remain explicit.",
                style: experience.cardStyle
            ) {
                VStack(alignment: .leading, spacing: 16) {
                    HStack(spacing: 12) {
                        CaptureStatusMetric(
                            title: "Disputes",
                            value: "\(experience.remoteGovernanceDisputes.count)",
                            symbolName: "exclamationmark.bubble"
                        )
                        CaptureStatusMetric(
                            title: "Pending Acks",
                            value: "\(experience.remoteGovernanceReceipts.filter { $0.state == .pendingAcknowledgement }.count)",
                            symbolName: "checkmark.message"
                        )
                    }

                    HStack(spacing: 12) {
                        CaptureStatusMetric(
                            title: "Overrides",
                            value: "\(experience.remoteAuthorityResolutions.filter { $0.state == .overrideApplied }.count)",
                            symbolName: "checkmark.shield"
                        )
                        CaptureStatusMetric(
                            title: "Revoked",
                            value: "\(experience.remoteAuthorityResolutions.filter { $0.state == .revokedLocally }.count)",
                            symbolName: "lock.shield"
                        )
                    }

                    VStack(spacing: 12) {
                        ForEach(experience.remoteGovernanceDisputes) { dispute in
                            let isSelected = dispute.id == selectedGovernanceDispute?.id

                            Button {
                                selectedGovernanceDisputeID = dispute.id
                            } label: {
                                CaptureRemoteGovernanceDisputeRow(
                                    dispute: dispute,
                                    isSelected: isSelected,
                                    style: experience.cardStyle,
                                    chipStyle: experience.chipStyle,
                                    primaryStyle: experience.primaryStyle
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
            .accessibilityIdentifier("stscapture-remote-governance-disputes")

            if let selectedGovernanceDispute {
                CaptureCanvasCard(
                    eyebrow: "Selected Dispute",
                    title: selectedGovernanceDispute.title,
                    summary: selectedGovernanceDispute.detail,
                    style: experience.cardStyle
                ) {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 8) {
                            CaptureShellChip(
                                text: selectedGovernanceDispute.state.rawValue,
                                foreground: .white,
                                background: selectedGovernanceDispute.state.tintColor
                            )
                            CaptureShellChip(
                                text: selectedGovernanceDispute.remotePartyLabel,
                                foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                background: experience.chipStyle.backgroundColor.swiftUIColor
                            )
                        }

                        Text(selectedGovernanceDispute.exportProofLabel)
                            .font(.headline)
                            .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)

                        Text(selectedGovernanceDispute.requestedResolutionLabel)
                            .font(.subheadline)
                            .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.78))
                            .fixedSize(horizontal: false, vertical: true)

                        Text(experience.remoteGovernanceBoundaryLabel)
                            .font(.footnote)
                            .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.72))
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
                .accessibilityIdentifier("stscapture-remote-governance-detail")
            }

            if !selectedResolutions.isEmpty {
                CaptureCanvasCard(
                    eyebrow: "Authority Resolution",
                    title: "Override and revoke paths stay local-first",
                    summary: "The selected dispute shows whether the actor is still reviewing locally, keeping authority revoked, or acknowledging a bounded override.",
                    style: experience.cardStyle
                ) {
                    VStack(spacing: 12) {
                        ForEach(selectedResolutions) { resolution in
                            CaptureRemoteAuthorityResolutionRow(
                                resolution: resolution,
                                style: experience.cardStyle,
                                chipStyle: experience.chipStyle
                            )
                        }
                    }
                }
                .accessibilityIdentifier("stscapture-remote-governance-resolution-shell")
            }

            if !selectedReceipts.isEmpty {
                CaptureCanvasCard(
                    eyebrow: "Governance Receipts",
                    title: "Governance receipts and acknowledgements stay tied to the dispute",
                    summary: "Receipt drafts, issued notices, and accepted acknowledgements remain attached to the same dispute trail instead of becoming hidden delivery state.",
                    style: experience.cardStyle
                ) {
                    VStack(spacing: 12) {
                        ForEach(selectedReceipts) { receipt in
                            CaptureRemoteGovernanceReceiptRow(
                                receipt: receipt,
                                style: experience.cardStyle,
                                chipStyle: experience.chipStyle
                            )
                        }
                    }
                }
                .accessibilityIdentifier("stscapture-remote-governance-receipt-shell")
            }

            if !selectedHistory.isEmpty {
                CaptureCanvasCard(
                    eyebrow: "Decision History",
                    title: "Decision history keeps overrides and revocations attached to the same trail",
                    summary: "Every logged local decision, remote acknowledgement, and revocation record stays visible on the same governance path as the dispute itself.",
                    style: experience.cardStyle
                ) {
                    VStack(spacing: 12) {
                        ForEach(selectedHistory) { entry in
                            CaptureRemoteDecisionHistoryRow(
                                entry: entry,
                                style: experience.cardStyle,
                                chipStyle: experience.chipStyle
                            )
                        }
                    }
                }
                .accessibilityIdentifier("stscapture-remote-governance-history-shell")
            }

            CaptureCanvasCard(
                eyebrow: "Outcomes",
                title: "Recent remote outcomes stay visible beside the governance trail",
                summary: "Request execution outcomes remain readable after a decision so the actor can compare live command intent with the recorded governance path.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(experience.remoteCommandOutcomes) { outcome in
                        CaptureRemoteOutcomeRow(
                            outcome: outcome,
                            style: experience.cardStyle,
                            chipStyle: experience.chipStyle
                        )
                    }
                }
            }
            .accessibilityIdentifier("stscapture-remote-outcome-shell")
        }
    }
}

struct CaptureRecoveryShellCanvas: View {
    let experience: CaptureShellExperience
    @Binding var selectedCandidateID: String?
    let selectedCandidate: CaptureRecoveryCandidate?

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CaptureCanvasCard(
                eyebrow: "Recovery Summary",
                title: "Interrupted local work stays visible before any restore",
                summary: "Recovery surfaces draft truth, blocked attachments, and staged exports without silently resuming the session or reviving remote authority.",
                style: experience.cardStyle
            ) {
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 12) {
                        CaptureStatusMetric(
                            title: "Recoverable",
                            value: "\(experience.recoveryCandidates.count)",
                            symbolName: "arrow.trianglehead.clockwise"
                        )
                        CaptureStatusMetric(
                            title: "Blocked",
                            value: "\(experience.recoveryIssues.filter { $0.severity == .blocked }.count)",
                            symbolName: "exclamationmark.triangle.fill"
                        )
                    }

                    HStack(spacing: 12) {
                        CaptureStatusMetric(
                            title: "Latest outcome",
                            value: experience.recoveryOutcomes.first?.state.rawValue ?? "Restored locally",
                            symbolName: "checkmark.message.fill"
                        )
                        CaptureStatusMetric(
                            title: "Storage",
                            value: experience.freeStorageLabel,
                            symbolName: "internaldrive"
                        )
                    }
                }
            }
            .accessibilityIdentifier("stscapture-recovery-summary-shell")

            CaptureCanvasCard(
                eyebrow: "Recoverable State",
                title: "Choose what can resume locally before anything mutates",
                summary: "Recovered candidates make it clear whether the next safe path is Session, Review, or Export, and whether the state is truly resumable yet.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(experience.recoveryCandidates) { candidate in
                        let isSelected = candidate.id == selectedCandidate?.id

                        Button {
                            selectedCandidateID = candidate.id
                        } label: {
                            CaptureRecoveryCandidateRow(
                                candidate: candidate,
                                isSelected: isSelected,
                                style: experience.cardStyle,
                                chipStyle: experience.chipStyle,
                                primaryStyle: experience.primaryStyle
                            )
                        }
                        .buttonStyle(.plain)
                        .accessibilityIdentifier(candidate.accessibilityIdentifier)
                    }
                }
            }
            .accessibilityIdentifier("stscapture-recovery-candidate-shell")

            if let selectedCandidate {
                CaptureCanvasCard(
                    eyebrow: "Selected Recovery",
                    title: selectedCandidate.title,
                    summary: selectedCandidate.detail,
                    style: experience.cardStyle
                ) {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 8) {
                            CaptureShellChip(
                                text: selectedCandidate.statusLabel,
                                foreground: .white,
                                background: selectedCandidate.severity.tintColor
                            )
                            CaptureShellChip(
                                text: selectedCandidate.salvageabilityLabel,
                                foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                background: experience.chipStyle.backgroundColor.swiftUIColor
                            )
                            CaptureShellChip(
                                text: "Route: \(selectedCandidate.resumeMode.title)",
                                foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                background: experience.chipStyle.backgroundColor.swiftUIColor
                            )
                        }

                        Text(selectedCandidate.artifactLabel)
                            .font(.headline)
                            .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)
                    }
                }
                .accessibilityIdentifier("stscapture-recovery-selected-shell")
            }

            CaptureCanvasCard(
                eyebrow: "Diagnostics",
                title: "Diagnostics explain why recovery can proceed, salvage, or stop",
                summary: "The lane stays explicit about storage, missing attachments, and cleared trust so recovery never feels automatic or opaque.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(experience.recoveryIssues) { issue in
                        CaptureRecoveryIssueRow(
                            issue: issue,
                            style: experience.cardStyle,
                            chipStyle: experience.chipStyle
                        )
                    }
                }
            }
            .accessibilityIdentifier("stscapture-recovery-diagnostic-shell")

            CaptureCanvasCard(
                eyebrow: "Decisions",
                title: "Resume, salvage, or discard stays explicit",
                summary: "Recovery presents bounded actions without silently applying them or expanding into cloud-linked archive behavior.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(experience.recoveryDecisions) { decision in
                        CaptureRecoveryDecisionRow(
                            decision: decision,
                            style: experience.cardStyle,
                            chipStyle: experience.chipStyle
                        )
                    }
                }
            }
            .accessibilityIdentifier("stscapture-recovery-decision-shell")

            CaptureCanvasCard(
                eyebrow: "Recovery Outcomes",
                title: "Recent local recovery outcomes remain visible",
                summary: "Recovered, staged, and discarded states stay visible so the actor can see what happened before resuming the next session path.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(experience.recoveryOutcomes) { outcome in
                        CaptureRecoveryOutcomeRow(
                            outcome: outcome,
                            style: experience.cardStyle,
                            chipStyle: experience.chipStyle
                        )
                    }
                }
            }
            .accessibilityIdentifier("stscapture-recovery-outcome-shell")
        }
    }
}

struct CaptureExportShellCanvas: View {
    let experience: CaptureShellExperience
    @Binding var selectedBundleID: String?
    let selectedBundle: CaptureAuditExportBundle?
    @Binding var selectedProfileID: String?
    let selectedProfile: CaptureExportProfile?
    let selectedTake: CaptureReviewTake?

    private var selectedRoute: CaptureExportProfile? {
        selectedProfile ?? experience.exportProfile(with: selectedBundle?.profileID)
    }

    private var receipts: [CaptureAuditExportReceipt] {
        experience.auditExportBundleReceipts(for: selectedBundle?.id)
    }

    private var retries: [CaptureAuditExportRetry] {
        experience.auditExportBundleRetries(for: selectedBundle?.id)
    }

    private var acknowledgements: [CaptureArchiveHandoffAcknowledgement] {
        experience.archiveHandoffAcknowledgements(for: selectedBundle?.id)
    }

    private var history: [CaptureArchiveHandoffHistoryEntry] {
        experience.archiveHandoffHistory(for: selectedBundle?.id)
    }

    private var provenanceSeal: CaptureAuditProvenanceSeal? {
        experience.auditProvenanceSeal(for: selectedBundle?.id)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CaptureCanvasCard(
                eyebrow: "Archive Handoff",
                title: "Archive destinations, receipts, and proof bundles stay explicit before transfer",
                summary: "The archive-handoff shell keeps the selected bundle, downstream route, archive receipt state, and transfer history visible before any proof bundle is acknowledged, retried, or withheld.",
                style: experience.cardStyle
            ) {
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 12) {
                        CaptureStatusMetric(
                            title: "Handoff",
                            value: selectedBundle?.badge ?? "Breach",
                            symbolName: "shippingbox"
                        )
                        CaptureStatusMetric(
                            title: "Destination",
                            value: selectedRoute?.destinationKind.rawValue ?? "Files",
                            symbolName: selectedRoute?.destinationKind.symbolName ?? "square.and.arrow.up"
                        )
                    }

                    HStack(spacing: 12) {
                        CaptureStatusMetric(
                            title: "Archive receipt",
                            value: acknowledgements.first?.state.rawValue ?? "Awaiting archive receipt",
                            symbolName: "checkmark.message.fill"
                        )
                        CaptureStatusMetric(
                            title: "Transfer",
                            value: history.first?.state.rawValue ?? "Staged locally",
                            symbolName: "clock.arrow.trianglehead.counterclockwise.rotate.90"
                        )
                    }
                }
            }
            .accessibilityIdentifier("stscapture-export-summary-shell")

            CaptureCanvasCard(
                eyebrow: "Proof Bundles",
                title: "Choose an archive handoff bundle and downstream route before transfer begins",
                summary: "Bundle selection keeps breach, exception, and closure proof grouped with a deliberate archive route instead of collapsing handoff into one generic export action.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(experience.auditExportBundles) { bundle in
                        let isSelected = bundle.id == selectedBundle?.id

                        Button {
                            selectedBundleID = bundle.id
                            selectedProfileID = bundle.profileID
                        } label: {
                            CaptureAuditExportBundleRow(
                                bundle: bundle,
                                isSelected: isSelected,
                                style: experience.cardStyle,
                                chipStyle: experience.chipStyle,
                                primaryStyle: experience.primaryStyle
                            )
                        }
                        .buttonStyle(.plain)
                        .accessibilityIdentifier(bundle.accessibilityIdentifier)
                    }
                }
            }
            .accessibilityIdentifier("stscapture-export-bundle-shell")

            if let selectedBundle {
                CaptureCanvasCard(
                    eyebrow: "Selected Handoff Bundle",
                    title: selectedBundle.title,
                    summary: selectedBundle.detail,
                    style: experience.cardStyle
                ) {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 8) {
                            CaptureShellChip(
                                text: selectedBundle.state.rawValue,
                                foreground: .white,
                                background: selectedBundle.state.tintColor
                            )
                            CaptureShellChip(
                                text: selectedBundle.badge,
                                foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                background: experience.chipStyle.backgroundColor.swiftUIColor
                            )
                            if let selectedRoute {
                                CaptureShellChip(
                                    text: selectedRoute.destinationKind.rawValue,
                                    foreground: experience.primaryStyle.foregroundColor.swiftUIColor,
                                    background: experience.primaryStyle.backgroundColor.swiftUIColor
                                )
                            }
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text(selectedBundle.packetSummary)
                                .font(.headline)
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)

                            Text(selectedBundle.provenanceLabel)
                                .font(.subheadline)
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.78))
                                .fixedSize(horizontal: false, vertical: true)

                            Text(selectedBundle.receiptLabel)
                                .font(.footnote.weight(.semibold))
                                .foregroundStyle(experience.primaryStyle.backgroundColor.swiftUIColor)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
                .accessibilityIdentifier("stscapture-export-selected-shell")
            }

            if let selectedRoute, let selectedBundle {
                CaptureCanvasCard(
                    eyebrow: "Archive Destination",
                    title: selectedRoute.title,
                    summary: selectedRoute.detail,
                    style: experience.cardStyle
                ) {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 8) {
                            CaptureShellChip(
                                text: selectedRoute.destinationKind.rawValue,
                                foreground: experience.primaryStyle.foregroundColor.swiftUIColor,
                                background: experience.primaryStyle.backgroundColor.swiftUIColor
                            )
                            CaptureShellChip(
                                text: selectedRoute.estimatedSizeLabel,
                                foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                background: experience.chipStyle.backgroundColor.swiftUIColor
                            )
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text(selectedRoute.outputSummary)
                                .font(.headline)
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)

                            Text(selectedRoute.guardrail)
                                .font(.subheadline)
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.78))
                                .fixedSize(horizontal: false, vertical: true)

                            Text(experience.archiveHandoffBoundaryLabel)
                                .font(.footnote.weight(.semibold))
                                .foregroundStyle(experience.primaryStyle.backgroundColor.swiftUIColor)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
                .accessibilityIdentifier("stscapture-export-route-shell")
            }

            CaptureCanvasCard(
                eyebrow: "Archive Receipts",
                title: "Archive receipts and acknowledgements stay attached to the handoff bundle",
                summary: "Receipt issuance, downstream archive acknowledgements, and withheld custody all remain attached to the selected bundle so transfer truth never feels implied.",
                style: experience.cardStyle
            ) {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(receipts) { receipt in
                        CaptureAuditExportReceiptRow(
                            receipt: receipt,
                            style: experience.cardStyle,
                            chipStyle: experience.chipStyle
                        )
                    }

                    ForEach(acknowledgements) { acknowledgement in
                        CaptureArchiveHandoffAcknowledgementRow(
                            acknowledgement: acknowledgement,
                            style: experience.cardStyle,
                            chipStyle: experience.chipStyle
                        )
                    }
                }
            }
            .accessibilityIdentifier("stscapture-export-receipt-shell")

            CaptureCanvasCard(
                eyebrow: "Retry + Withhold",
                title: "Retry and withheld handoff state stays explicit until archive transfer completes",
                summary: "The lane keeps blocked, ready, and withheld retry paths visible so archive trouble never becomes silent cleanup or silent reissue.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(retries) { retry in
                        CaptureAuditExportRetryRow(
                            retry: retry,
                            style: experience.cardStyle,
                            chipStyle: experience.chipStyle
                        )
                    }
                }
            }
            .accessibilityIdentifier("stscapture-export-retry-shell")

            if !history.isEmpty || provenanceSeal != nil {
                CaptureCanvasCard(
                    eyebrow: "Archive History",
                    title: "Archive handoff history keeps custody and provenance on one trail",
                    summary: "Every archive-handoff path keeps local staging, downstream acknowledgement, retry history, and provenance on one actor-readable trail.",
                    style: experience.cardStyle
                ) {
                    VStack(spacing: 12) {
                        ForEach(history) { entry in
                            CaptureArchiveHandoffHistoryRow(
                                entry: entry,
                                style: experience.cardStyle,
                                chipStyle: experience.chipStyle
                            )
                        }

                        if let provenanceSeal {
                            CaptureAuditProvenanceSealRow(
                                seal: provenanceSeal,
                                style: experience.cardStyle,
                                chipStyle: experience.chipStyle
                            )
                        }
                    }
                }
                .accessibilityIdentifier("stscapture-export-provenance-shell")
            }
        }
    }
}

struct CaptureGovernanceAppealShellCanvas: View {
    let experience: CaptureShellExperience
    @Binding var selectedAppealID: String?
    let selectedAppeal: CaptureGovernanceAppeal?

    private var reliefRequests: [CaptureGovernanceAppealReliefRequest] {
        experience.governanceAppealReliefRequests(for: selectedAppeal?.id)
    }

    private var evidenceRoutes: [CaptureGovernanceAppealEvidenceRoute] {
        experience.governanceAppealEvidenceRoutes(for: selectedAppeal?.id)
    }

    private var decisions: [CaptureGovernanceAppealDecision] {
        experience.governanceAppealDecisions(for: selectedAppeal?.id)
    }

    private var history: [CaptureGovernanceAppealHistoryEntry] {
        experience.governanceAppealHistory(for: selectedAppeal?.id)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CaptureCanvasCard(
                eyebrow: "Governance Appeal",
                title: "Governance appeals keep receipt challenges, relief, and bounded outcomes visible",
                summary: "The governance-appeal shell keeps the challenged receipt, requested relief, evidence route, and the current denial or reinstatement posture visible before any boundary changes are implied.",
                style: experience.cardStyle
            ) {
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 12) {
                        CaptureStatusMetric(
                            title: "Appeals",
                            value: "\(experience.governanceAppeals.count) tracked",
                            symbolName: "arrow.uturn.backward.circle"
                        )
                        CaptureStatusMetric(
                            title: "Relief",
                            value: "\(experience.governanceAppealReliefRequests.filter { $0.state == .pendingReview }.count) pending",
                            symbolName: "checkmark.message.fill"
                        )
                    }

                    HStack(spacing: 12) {
                        CaptureStatusMetric(
                            title: "History",
                            value: "\(experience.governanceAppealHistory.count) recorded",
                            symbolName: "clock.arrow.trianglehead.counterclockwise.rotate.90"
                        )
                        CaptureStatusMetric(
                            title: "Selected",
                            value: selectedAppeal?.state.rawValue ?? "No appeal selected",
                            symbolName: selectedAppeal?.state.symbolName ?? "arrow.uturn.backward.circle"
                        )
                    }

                    if let selectedAppeal {
                        VStack(alignment: .leading, spacing: 8) {
                            Text(selectedAppeal.title)
                                .font(.headline)
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)

                            Text(selectedAppeal.detail)
                                .font(.subheadline)
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.78))
                                .fixedSize(horizontal: false, vertical: true)

                            Text(experience.governanceAppealBoundaryLabel)
                                .font(.footnote.weight(.semibold))
                                .foregroundStyle(experience.primaryStyle.backgroundColor.swiftUIColor)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
            }
            .accessibilityIdentifier("stscapture-appeal-summary-shell")

            CaptureCanvasCard(
                eyebrow: "Appeal Queue",
                title: "Choose the governance appeal and challenged receipt to inspect",
                summary: "Selection keeps receipt challenge posture, requested relief, and the downstream evidence route tied to one appeal before denial or reinstatement is considered.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(experience.governanceAppeals) { appeal in
                        let isSelected = appeal.id == selectedAppeal?.id

                        Button {
                            selectedAppealID = appeal.id
                        } label: {
                            CaptureGovernanceAppealRow(
                                appeal: appeal,
                                isSelected: isSelected,
                                style: experience.cardStyle,
                                chipStyle: experience.chipStyle,
                                primaryStyle: experience.primaryStyle
                            )
                        }
                        .buttonStyle(.plain)
                        .accessibilityIdentifier(appeal.accessibilityIdentifier)
                    }
                }
            }
            .accessibilityIdentifier("stscapture-appeal-queue-shell")

            if let selectedAppeal {
                CaptureCanvasCard(
                    eyebrow: "Receipt Challenge + Relief",
                    title: "Receipt challenge and requested relief stay explicit on the same appeal",
                    summary: selectedAppeal.detail,
                    style: experience.cardStyle
                ) {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 8) {
                            CaptureShellChip(
                                text: selectedAppeal.state.rawValue,
                                foreground: .white,
                                background: selectedAppeal.state.tintColor
                            )
                            CaptureShellChip(
                                text: selectedAppeal.remotePartyLabel,
                                foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                background: experience.chipStyle.backgroundColor.swiftUIColor
                            )
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text(selectedAppeal.challengedReceiptLabel)
                                .font(.headline)
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)

                            Text(selectedAppeal.requestedReliefLabel)
                                .font(.subheadline)
                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.78))
                                .fixedSize(horizontal: false, vertical: true)
                        }

                        ForEach(reliefRequests) { request in
                            CaptureGovernanceAppealReliefRow(
                                request: request,
                                style: experience.cardStyle,
                                chipStyle: experience.chipStyle
                            )
                        }
                    }
                }
                .accessibilityIdentifier("stscapture-appeal-relief-shell")
            }

            CaptureCanvasCard(
                eyebrow: "Evidence + Routing",
                title: "Appeal evidence stays routed through bounded approval, audit, export, or archive paths",
                summary: "Evidence routing keeps the appeal attached to the same audit, export, or archive trail instead of reopening authority through a hidden side path.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(evidenceRoutes) { route in
                        CaptureGovernanceAppealEvidenceRouteRow(
                            route: route,
                            style: experience.cardStyle,
                            chipStyle: experience.chipStyle
                        )
                    }
                }
            }
            .accessibilityIdentifier("stscapture-appeal-routing-shell")

            CaptureCanvasCard(
                eyebrow: "Denial + Reinstatement",
                title: "Denial and reinstatement outcomes stay bounded and local-first",
                summary: "Appeal decisions can deny reopening, hold a boundary, or reinstate a narrow relief corridor, but they never silently widen into restored remote authority.",
                style: experience.cardStyle
            ) {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(decisions) { decision in
                        CaptureGovernanceAppealDecisionRow(
                            decision: decision,
                            style: experience.cardStyle,
                            chipStyle: experience.chipStyle
                        )
                    }

                    Text(experience.governanceAppealReinstatementPolicyLabel)
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(experience.primaryStyle.backgroundColor.swiftUIColor)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .accessibilityIdentifier("stscapture-appeal-decision-shell")

            CaptureCanvasCard(
                eyebrow: "Appeal History",
                title: "Governance-appeal history keeps denial, relief, and reinstatement on one trail",
                summary: "The appeal trail records filed challenges, offered relief, and bounded reinstatements so reopened access never appears automatic or detached from the challenged receipt.",
                style: experience.cardStyle
            ) {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(history) { entry in
                        CaptureGovernanceAppealHistoryRow(
                            entry: entry,
                            style: experience.cardStyle,
                            chipStyle: experience.chipStyle
                        )
                    }

                    Text(experience.governanceAppealRoutingPolicyLabel)
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(experience.primaryStyle.backgroundColor.swiftUIColor)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .accessibilityIdentifier("stscapture-appeal-history-shell")
        }
    }
}

struct CaptureReviewShellCanvas: View {
    let experience: CaptureShellExperience
    @Binding var selectedTakeID: String?
    @Binding var selectedCompareTakeID: String?
    let selectedTake: CaptureReviewTake?
    let selectedCompareTake: CaptureReviewTake?
    let onResumeSession: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CaptureCanvasCard(
                eyebrow: "Take List",
                title: "Review stays immediate and actor-safe",
                summary: "The review shell keeps take selection, compare handoff, and next actions visible without widening into desktop editing or remote-approval depth.",
                style: experience.cardStyle
            ) {
                VStack(spacing: 12) {
                    ForEach(experience.reviewTakes) { take in
                        let isSelected = take.id == selectedTake?.id

                        Button {
                            selectedTakeID = take.id
                        } label: {
                            HStack(alignment: .top, spacing: 12) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(take.title)
                                        .font(.headline)
                                        .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)
                                    Text(take.detail)
                                        .font(.subheadline)
                                        .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.76))
                                        .fixedSize(horizontal: false, vertical: true)
                                }

                                Spacer(minLength: 8)

                                VStack(alignment: .trailing, spacing: 6) {
                                    CaptureShellChip(
                                        text: take.status,
                                        foreground: experience.primaryStyle.foregroundColor.swiftUIColor,
                                        background: experience.primaryStyle.backgroundColor.swiftUIColor
                                    )
                                    Text(take.durationLabel)
                                        .font(.caption.weight(.semibold))
                                        .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.72))
                                }
                            }
                            .padding(16)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(
                                RoundedRectangle(cornerRadius: 20, style: .continuous)
                                    .fill(isSelected ? experience.primaryStyle.backgroundColor.swiftUIColor.opacity(0.12) : experience.cardStyle.backgroundColor.swiftUIColor.opacity(0.54))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                                            .stroke(
                                                isSelected ? experience.primaryStyle.backgroundColor.swiftUIColor : (experience.cardStyle.borderColor?.swiftUIColor ?? .clear),
                                                lineWidth: 1
                                            )
                                    )
                            )
                        }
                        .buttonStyle(.plain)
                        .accessibilityIdentifier(take.accessibilityIdentifier)
                    }
                }
            }
            .accessibilityIdentifier("stscapture-review-take-list")

            if let selectedTake {
                CaptureCanvasCard(
                    eyebrow: "Selected Take",
                    title: selectedTake.title,
                    summary: selectedTake.detail,
                    style: experience.cardStyle
                ) {
                    VStack(alignment: .leading, spacing: 14) {
                        HStack(spacing: 10) {
                            CaptureShellChip(
                                text: selectedTake.status,
                                foreground: experience.primaryStyle.foregroundColor.swiftUIColor,
                                background: experience.primaryStyle.backgroundColor.swiftUIColor
                            )
                            CaptureShellChip(
                                text: selectedTake.durationLabel,
                                foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                background: experience.chipStyle.backgroundColor.swiftUIColor
                            )
                            CaptureShellChip(
                                text: selectedTake.ownerDecisionLabel,
                                foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                background: experience.chipStyle.backgroundColor.swiftUIColor
                            )
                            CaptureShellChip(
                                text: selectedTake.coachFeedbackLabel,
                                foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                background: experience.chipStyle.backgroundColor.swiftUIColor
                            )
                        }

                        VStack(alignment: .leading, spacing: 10) {
                            ForEach(selectedTake.focusPoints, id: \.self) { point in
                                HStack(alignment: .top, spacing: 10) {
                                    Circle()
                                        .fill(experience.primaryStyle.backgroundColor.swiftUIColor)
                                        .frame(width: 7, height: 7)
                                        .padding(.top, 6)
                                    Text(point)
                                        .font(.subheadline)
                                        .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)
                                        .fixedSize(horizontal: false, vertical: true)
                                }
                            }
                        }

                        HStack(spacing: 8) {
                            ForEach(selectedTake.quickActions, id: \.self) { action in
                                CaptureShellChip(
                                    text: action,
                                    foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                    background: experience.chipStyle.backgroundColor.swiftUIColor
                                )
                            }
                        }
                    }
                }
                .accessibilityIdentifier("stscapture-review-take-detail")

                if !selectedTake.compareOptions.isEmpty {
                    CaptureCanvasCard(
                        eyebrow: "Compare",
                        title: "Switch between alternates without losing the current review thread",
                        summary: "Compare-ready alternates stay adjacent to the selected take so the actor can switch focus deliberately and locally.",
                        style: experience.cardStyle
                    ) {
                        VStack(alignment: .leading, spacing: 12) {
                            ForEach(selectedTake.compareOptions) { option in
                                let isSelected = option.takeID == selectedCompareTake?.id

                                Button {
                                    selectedCompareTakeID = option.takeID
                                } label: {
                                    HStack(alignment: .top, spacing: 12) {
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text(option.title)
                                                .font(.headline)
                                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)
                                            Text(option.detail)
                                                .font(.subheadline)
                                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.76))
                                                .fixedSize(horizontal: false, vertical: true)
                                        }

                                        Spacer(minLength: 8)

                                        CaptureShellChip(
                                            text: option.badge,
                                            foreground: experience.primaryStyle.foregroundColor.swiftUIColor,
                                            background: experience.primaryStyle.backgroundColor.swiftUIColor
                                        )
                                    }
                                    .padding(16)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(
                                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                                            .fill(isSelected ? experience.primaryStyle.backgroundColor.swiftUIColor.opacity(0.12) : experience.cardStyle.backgroundColor.swiftUIColor.opacity(0.54))
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 20, style: .continuous)
                                                    .stroke(
                                                        isSelected ? experience.primaryStyle.backgroundColor.swiftUIColor : (experience.cardStyle.borderColor?.swiftUIColor ?? .clear),
                                                        lineWidth: 1
                                                    )
                                            )
                                    )
                                }
                                .buttonStyle(.plain)
                                .accessibilityIdentifier("stscapture-review-compare-\(option.takeID)")
                            }

                            if let selectedCompareTake {
                                VStack(alignment: .leading, spacing: 10) {
                                    Text("Compare Focus")
                                        .font(.caption.weight(.bold))
                                        .foregroundStyle(experience.primaryStyle.backgroundColor.swiftUIColor)

                                    HStack(alignment: .top, spacing: 12) {
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text(selectedCompareTake.title)
                                                .font(.headline)
                                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor)
                                            Text(selectedCompareTake.detail)
                                                .font(.subheadline)
                                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.76))
                                                .fixedSize(horizontal: false, vertical: true)
                                        }

                                        Spacer(minLength: 8)

                                        VStack(alignment: .trailing, spacing: 6) {
                                            CaptureShellChip(
                                                text: selectedCompareTake.status,
                                                foreground: experience.chipStyle.foregroundColor.swiftUIColor,
                                                background: experience.chipStyle.backgroundColor.swiftUIColor
                                            )
                                            Text(selectedCompareTake.durationLabel)
                                                .font(.caption.weight(.semibold))
                                                .foregroundStyle(experience.cardStyle.foregroundColor.swiftUIColor.opacity(0.72))
                                        }
                                    }

                                    Button {
                                        selectedTakeID = selectedCompareTake.id
                                    } label: {
                                        Label("Switch focus to \(selectedCompareTake.title)", systemImage: "arrow.left.arrow.right.circle.fill")
                                            .font(.subheadline.weight(.semibold))
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .foregroundStyle(experience.primaryStyle.foregroundColor.swiftUIColor)
                                            .padding(.horizontal, 16)
                                            .padding(.vertical, 14)
                                            .background(
                                                RoundedRectangle(cornerRadius: 18, style: .continuous)
                                                    .fill(experience.primaryStyle.backgroundColor.swiftUIColor)
                                            )
                                    }
                                    .buttonStyle(.plain)
                                    .accessibilityIdentifier("stscapture-review-switch-focus")
                                }
                                .padding(16)
                                .background(
                                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                                        .fill(experience.cardStyle.backgroundColor.swiftUIColor.opacity(0.54))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 20, style: .continuous)
                                                .stroke(experience.cardStyle.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                                        )
                                )
                                .accessibilityIdentifier("stscapture-review-compare-focus")
                            }
                        }
                    }
                    .accessibilityIdentifier("stscapture-review-compare-shell")
                }

                if !selectedTake.linkedItems.isEmpty {
                    CaptureCanvasCard(
                        eyebrow: "Linked Context",
                        title: "Notes, coach feedback, and script anchors stay adjacent to the take",
                        summary: "Review-linked context stays visible without opening the heavier remote-approval or export surfaces.",
                        style: experience.cardStyle
                    ) {
                        VStack(spacing: 12) {
                            ForEach(selectedTake.linkedItems) { item in
                                CaptureReviewLinkedItemRow(
                                    item: item,
                                    style: experience.cardStyle,
                                    chipStyle: experience.chipStyle
                                )
                            }
                        }
                    }
                    .accessibilityIdentifier("stscapture-review-linked-items")
                }

                CaptureCanvasCard(
                    eyebrow: "Next Actions",
                    title: "Actor-safe next steps stay explicit",
                    summary: "Retry, keep, favorite, and local export entry remain available as bounded post-take actions.",
                    style: experience.cardStyle
                ) {
                    VStack(spacing: 12) {
                        ForEach(selectedTake.nextActions) { action in
                            CaptureReviewActionTile(
                                action: action,
                                style: experience.cardStyle,
                                chipStyle: experience.chipStyle
                            )
                        }

                        Button(action: onResumeSession) {
                            Label("Return to Session Prep", systemImage: "arrow.uturn.backward.circle.fill")
                                .font(.subheadline.weight(.semibold))
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .foregroundStyle(experience.primaryStyle.foregroundColor.swiftUIColor)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 14)
                                .background(
                                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                                        .fill(experience.primaryStyle.backgroundColor.swiftUIColor)
                                )
                        }
                        .buttonStyle(.plain)
                        .accessibilityIdentifier("stscapture-review-return-session")
                    }
                }
                .accessibilityIdentifier("stscapture-review-next-actions")
            }
        }
    }
}

struct CaptureHomeInspectorPane: View {
    let experience: CaptureShellExperience
    let selectedRecentWork: CaptureRecentWorkItem?

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CaptureInspectorCard(title: "Resume Focus", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Selected work",
                        detail: selectedRecentWork?.title ?? "No selection",
                        symbolName: "clock.arrow.circlepath"
                    )
                    CaptureInspectorTile(
                        title: "Resume target",
                        detail: selectedRecentWork?.resumeMode.title ?? "Session",
                        symbolName: "rectangle.inset.filled.and.person.filled"
                    )
                    CaptureInspectorTile(
                        title: "Storage",
                        detail: experience.freeStorageLabel,
                        symbolName: "internaldrive"
                    )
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
                        title: "Join approvals",
                        detail: "\(experience.pendingJoinRequests) waiting",
                        symbolName: "person.crop.circle.badge.questionmark"
                    )
                    CaptureInspectorTile(
                        title: "UI revision",
                        detail: experience.versionMarker.designLanguageRevision ?? "capture-shell",
                        symbolName: "paintpalette"
                    )
                }
            }

            Spacer(minLength: 0)
        }
        .accessibilityIdentifier("stscapture-home-inspector")
    }
}

struct CaptureRecoveryInspectorPane: View {
    let experience: CaptureShellExperience
    let selectedCandidate: CaptureRecoveryCandidate?

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CaptureInspectorCard(title: "Selected Recovery", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Candidate",
                        detail: selectedCandidate?.title ?? "No recovery candidate selected",
                        symbolName: "arrow.trianglehead.clockwise"
                    )
                    CaptureInspectorTile(
                        title: "Next route",
                        detail: selectedCandidate?.resumeMode.title ?? "Session",
                        symbolName: "point.topleft.down.curvedto.point.bottomright.up"
                    )
                    CaptureInspectorTile(
                        title: "Artifact",
                        detail: selectedCandidate?.artifactLabel ?? "No preserved artifact",
                        symbolName: "shippingbox"
                    )
                }
            }

            CaptureInspectorCard(title: "Diagnostics", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Blocked issues",
                        detail: "\(experience.recoveryIssues.filter { $0.severity == .blocked }.count)",
                        symbolName: "exclamationmark.triangle"
                    )
                    CaptureInspectorTile(
                        title: "Storage",
                        detail: experience.freeStorageLabel,
                        symbolName: "internaldrive"
                    )
                    CaptureInspectorTile(
                        title: "Remote authority",
                        detail: "Fresh approval required after recovery",
                        symbolName: "lock.shield"
                    )
                }
            }

            CaptureInspectorCard(title: "Bounds", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Restore law",
                        detail: "No silent resume or hidden mutation",
                        symbolName: "eye.trianglebadge.exclamationmark"
                    )
                    CaptureInspectorTile(
                        title: "Delivery depth",
                        detail: "Local resume, salvage, or discard only",
                        symbolName: "square.and.arrow.down.on.square"
                    )
                    CaptureInspectorTile(
                        title: "Outcome ledger",
                        detail: "\(experience.recoveryOutcomes.count) recent local states",
                        symbolName: "list.bullet.rectangle"
                    )
                }
            }

            Spacer(minLength: 0)
        }
        .accessibilityIdentifier("stscapture-recovery-inspector")
    }
}

struct CaptureSessionInspectorPane: View {
    let experience: CaptureShellExperience
    let selectedJoinRequest: CaptureJoinRequest?

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CaptureInspectorCard(title: "Join Focus", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Selected request",
                        detail: selectedJoinRequest?.displayName ?? "No request selected",
                        symbolName: "person.badge.plus"
                    )
                    CaptureInspectorTile(
                        title: "Role",
                        detail: selectedJoinRequest?.role ?? "Remote coach",
                        symbolName: "person.2.wave.2"
                    )
                    CaptureInspectorTile(
                        title: "Status",
                        detail: selectedJoinRequest?.status ?? "Awaiting approval",
                        symbolName: "checkmark.message"
                    )
                }
            }

            CaptureInspectorCard(title: "Session State", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Connection",
                        detail: experience.connectionQualityLabel,
                        symbolName: "dot.radiowaves.left.and.right"
                    )
                    CaptureInspectorTile(
                        title: "Teleprompter",
                        detail: experience.teleprompterModeLabel,
                        symbolName: "text.viewfinder"
                    )
                    CaptureInspectorTile(
                        title: "Watch remote",
                        detail: experience.watchRemoteStatus,
                        symbolName: "applewatch"
                    )
                }
            }

            Spacer(minLength: 0)
        }
        .accessibilityIdentifier("stscapture-session-inspector")
    }
}

struct CaptureApprovalAdminInspectorPane: View {
    let experience: CaptureShellExperience
    let selectedParticipant: CaptureApprovalParticipant?
    let selectedRequest: CaptureApprovalAdminRequest?

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CaptureInspectorCard(title: "Selected Approval", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Participant",
                        detail: selectedParticipant?.displayName ?? "No approval selected",
                        symbolName: selectedParticipant?.state.symbolName ?? "checkmark.shield"
                    )
                    CaptureInspectorTile(
                        title: "Window",
                        detail: selectedParticipant?.windowLabel ?? "No active window",
                        symbolName: "clock"
                    )
                    CaptureInspectorTile(
                        title: "Next action",
                        detail: selectedParticipant?.nextActionLabel ?? "Grant, renew, or revoke locally",
                        symbolName: "hand.raised.circle"
                    )
                }
            }

            CaptureInspectorCard(title: "Admin Request", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Decision focus",
                        detail: selectedRequest?.title ?? "No request selected",
                        symbolName: "checkmark.message"
                    )
                    CaptureInspectorTile(
                        title: "Scope",
                        detail: selectedRequest?.requestedScope ?? "No elevated scope requested",
                        symbolName: "person.crop.circle.badge.questionmark"
                    )
                    CaptureInspectorTile(
                        title: "Trust",
                        detail: selectedRequest?.trustLevel.rawValue ?? experience.remoteTrustStateLabel,
                        symbolName: "lock.shield"
                    )
                }
            }

            CaptureInspectorCard(title: "Bounds", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Authority law",
                        detail: experience.remoteTrustStateLabel,
                        symbolName: "checkmark.shield"
                    )
                    CaptureInspectorTile(
                        title: "Reset path",
                        detail: "Remote queue clears locally after revoke or reset",
                        symbolName: "arrow.uturn.backward.circle"
                    )
                    CaptureInspectorTile(
                        title: "Recent actions",
                        detail: "\(experience.approvalOutcomes.count) visible",
                        symbolName: "list.bullet.rectangle"
                    )
                }
            }

            Spacer(minLength: 0)
        }
        .accessibilityIdentifier("stscapture-approval-inspector")
    }
}

struct CaptureRecoveryAuditInspectorPane: View {
    let experience: CaptureShellExperience
    let selectedEvent: CaptureAuditEvent?

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CaptureInspectorCard(title: "Selected Audit", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Event",
                        detail: selectedEvent?.title ?? "No audit event selected",
                        symbolName: selectedEvent?.eventKind.symbolName ?? "doc.text.magnifyingglass"
                    )
                    CaptureInspectorTile(
                        title: "Closure",
                        detail: selectedEvent?.closureState.rawValue ?? "Open",
                        symbolName: selectedEvent?.closureState.symbolName ?? "clock"
                    )
                    CaptureInspectorTile(
                        title: "Recall",
                        detail: selectedEvent?.recallLabel ?? "Local recall path remains available",
                        symbolName: "arrow.uturn.backward.circle"
                    )
                }
            }

            CaptureInspectorCard(title: "Evidence", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Groups",
                        detail: "\(experience.auditEvidenceGroups(for: selectedEvent?.id).count) grouped",
                        symbolName: "square.stack.3d.up"
                    )
                    CaptureInspectorTile(
                        title: "Remediation",
                        detail: "\(experience.auditRemediations(for: selectedEvent?.id).filter { $0.state != .closed }.count) active",
                        symbolName: "wrench.and.screwdriver"
                    )
                    CaptureInspectorTile(
                        title: "Outcome",
                        detail: experience.auditOutcomes(for: selectedEvent?.id).first?.state.rawValue ?? "Recorded locally",
                        symbolName: "checkmark.message"
                    )
                }
            }

            CaptureInspectorCard(title: "Bounds", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Governance",
                        detail: experience.auditGovernanceBoundaryLabel,
                        symbolName: "lock.shield"
                    )
                    CaptureInspectorTile(
                        title: "Recall policy",
                        detail: experience.auditRecallPolicyLabel,
                        symbolName: "arrow.uturn.backward.circle"
                    )
                    CaptureInspectorTile(
                        title: "Ledger",
                        detail: "\(experience.auditEvents.count) visible events",
                        symbolName: "list.bullet.rectangle"
                    )
                }
            }

            Spacer(minLength: 0)
        }
        .accessibilityIdentifier("stscapture-audit-inspector")
    }
}

struct CaptureRemoteControlInspectorPane: View {
    let experience: CaptureShellExperience
    let selectedJoinRequest: CaptureJoinRequest?
    let selectedRemoteRequest: CaptureRemoteCommandRequest?
    let selectedGovernanceDispute: CaptureRemoteGovernanceDispute?

    private var selectedResolution: CaptureRemoteAuthorityResolution? {
        experience.remoteAuthorityResolutions(for: selectedGovernanceDispute?.id).first
    }

    private var selectedReceipt: CaptureRemoteGovernanceReceipt? {
        experience.remoteGovernanceReceipts(for: selectedGovernanceDispute?.id).first
    }

    private var selectedHistory: CaptureRemoteDecisionHistoryEntry? {
        experience.remoteDecisionHistory(for: selectedGovernanceDispute?.id).first
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CaptureInspectorCard(title: "Selected Governance", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Dispute",
                        detail: selectedGovernanceDispute?.title ?? "No dispute selected",
                        symbolName: selectedGovernanceDispute?.state.symbolName ?? "exclamationmark.bubble"
                    )
                    CaptureInspectorTile(
                        title: "Proof",
                        detail: selectedGovernanceDispute?.exportProofLabel ?? "Select a dispute to inspect its proof path",
                        symbolName: "shippingbox"
                    )
                    CaptureInspectorTile(
                        title: "Remote party",
                        detail: selectedGovernanceDispute?.remotePartyLabel ?? "Remote coach",
                        symbolName: "person.badge.shield.checkmark"
                    )
                }
            }

            CaptureInspectorCard(title: "Boundary", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Join focus",
                        detail: selectedJoinRequest?.displayName ?? "No approval selected",
                        symbolName: "person.crop.circle.badge.questionmark"
                    )
                    CaptureInspectorTile(
                        title: "Policy",
                        detail: experience.remoteGovernanceBoundaryLabel,
                        symbolName: "lock.shield"
                    )
                    CaptureInspectorTile(
                        title: "Acknowledgement",
                        detail: experience.remoteAcknowledgementPolicyLabel,
                        symbolName: "checkmark.message"
                    )
                }
            }

            CaptureInspectorCard(title: "Trail", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Request focus",
                        detail: selectedRemoteRequest?.commandLabel ?? "No request selected",
                        symbolName: "command"
                    )
                    CaptureInspectorTile(
                        title: "Resolution",
                        detail: selectedResolution?.state.rawValue ?? "Local review pending",
                        symbolName: selectedResolution?.state.symbolName ?? "lock.shield"
                    )
                    CaptureInspectorTile(
                        title: "Receipt / history",
                        detail: "\(selectedReceipt?.receiptLabel ?? "No receipt") · \(selectedHistory?.artifactLabel ?? "No history artifact")",
                        symbolName: selectedReceipt?.state.symbolName ?? "clock.arrow.trianglehead.counterclockwise.rotate.90"
                    )
                }
            }

            Spacer(minLength: 0)
        }
        .accessibilityIdentifier("stscapture-remote-inspector")
    }
}

struct CaptureReviewInspectorPane: View {
    let experience: CaptureShellExperience
    let selectedTake: CaptureReviewTake?
    let selectedCompareTake: CaptureReviewTake?

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CaptureInspectorCard(title: "Selected Take", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Take",
                        detail: selectedTake?.title ?? "No take selected",
                        symbolName: "film.stack"
                    )
                    CaptureInspectorTile(
                        title: "Status",
                        detail: selectedTake?.status ?? "Review",
                        symbolName: "checkmark.seal"
                    )
                    CaptureInspectorTile(
                        title: "Owner decision",
                        detail: selectedTake?.ownerDecisionLabel ?? "Keep",
                        symbolName: "person.crop.circle.badge.checkmark"
                    )
                    CaptureInspectorTile(
                        title: "Coach feedback",
                        detail: selectedTake?.coachFeedbackLabel ?? "No coach note",
                        symbolName: "message.badge.waveform"
                    )
                }
            }

            CaptureInspectorCard(title: "Compare Focus", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Selected alternate",
                        detail: selectedCompareTake?.title ?? "Choose an alternate from the compare shell",
                        symbolName: "square.split.2x1"
                    )
                    CaptureInspectorTile(
                        title: "Linked context",
                        detail: "\(selectedTake?.linkedItems.count ?? 0) review-linked items",
                        symbolName: "note.text"
                    )
                    CaptureInspectorTile(
                        title: "Next actions",
                        detail: "\(selectedTake?.nextActions.count ?? 0) actor-safe entries",
                        symbolName: "list.bullet.clipboard"
                    )
                }
            }

            CaptureInspectorCard(title: "Post-Capture Bounds", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "SmartFill",
                        detail: "Launch through shared contracts",
                        symbolName: "sparkles.tv"
                    )
                    CaptureInspectorTile(
                        title: "PiP",
                        detail: "Keep source work local and actor-safe",
                        symbolName: "pip"
                    )
                    CaptureInspectorTile(
                        title: "Boundary",
                        detail: "No desktop editing depth in Capture",
                        symbolName: "lock.square.stack"
                    )
                }
            }

            Spacer(minLength: 0)
        }
        .accessibilityIdentifier("stscapture-review-inspector")
    }
}

struct CaptureExportInspectorPane: View {
    let experience: CaptureShellExperience
    let selectedBundle: CaptureAuditExportBundle?
    let selectedProfile: CaptureExportProfile?
    let selectedTake: CaptureReviewTake?

    private var selectedRoute: CaptureExportProfile? {
        selectedProfile ?? experience.exportProfile(with: selectedBundle?.profileID)
    }

    private var receipts: [CaptureAuditExportReceipt] {
        experience.auditExportBundleReceipts(for: selectedBundle?.id)
    }

    private var retries: [CaptureAuditExportRetry] {
        experience.auditExportBundleRetries(for: selectedBundle?.id)
    }

    private var acknowledgements: [CaptureArchiveHandoffAcknowledgement] {
        experience.archiveHandoffAcknowledgements(for: selectedBundle?.id)
    }

    private var history: [CaptureArchiveHandoffHistoryEntry] {
        experience.archiveHandoffHistory(for: selectedBundle?.id)
    }

    private var provenanceSeal: CaptureAuditProvenanceSeal? {
        experience.auditProvenanceSeal(for: selectedBundle?.id)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CaptureInspectorCard(title: "Selected Handoff", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Bundle",
                        detail: selectedBundle?.title ?? "No handoff bundle selected",
                        symbolName: "shippingbox"
                    )
                    CaptureInspectorTile(
                        title: "Destination",
                        detail: selectedRoute?.title ?? "No destination selected",
                        symbolName: selectedRoute?.destinationKind.symbolName ?? "square.and.arrow.up"
                    )
                    CaptureInspectorTile(
                        title: "State",
                        detail: selectedBundle?.state.rawValue ?? "Ready to seal",
                        symbolName: "checkmark.seal"
                    )
                }
            }

            CaptureInspectorCard(title: "Receipt + Acknowledgement", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Receipt",
                        detail: receipts.first?.status.rawValue ?? "Receipt issued",
                        symbolName: "checkmark.message"
                    )
                    CaptureInspectorTile(
                        title: "Archive",
                        detail: acknowledgements.first?.archiveLabel ?? "No archive destination acknowledged yet",
                        symbolName: "archivebox"
                    )
                    CaptureInspectorTile(
                        title: "Acknowledgement",
                        detail: acknowledgements.first?.acknowledgementLabel ?? "No downstream acknowledgement yet",
                        symbolName: acknowledgements.first?.state.symbolName ?? "clock.badge.questionmark"
                    )
                }
            }

            CaptureInspectorCard(title: "History + Seal", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Retry",
                        detail: retries.first?.state.rawValue ?? "No retry needed",
                        symbolName: "arrow.clockwise.circle"
                    )
                    CaptureInspectorTile(
                        title: "History",
                        detail: history.first?.state.rawValue ?? "No handoff history yet",
                        symbolName: history.first?.state.symbolName ?? "clock.arrow.trianglehead.counterclockwise.rotate.90"
                    )
                    CaptureInspectorTile(
                        title: "Seal",
                        detail: provenanceSeal?.sealLabel ?? "Seal pending",
                        symbolName: "checkmark.seal.fill"
                    )
                }
            }

            Spacer(minLength: 0)
        }
        .accessibilityIdentifier("stscapture-export-inspector")
    }
}

struct CaptureGovernanceAppealInspectorPane: View {
    let experience: CaptureShellExperience
    let selectedAppeal: CaptureGovernanceAppeal?

    private var selectedRelief: CaptureGovernanceAppealReliefRequest? {
        experience.governanceAppealReliefRequests(for: selectedAppeal?.id).first
    }

    private var selectedRoute: CaptureGovernanceAppealEvidenceRoute? {
        experience.governanceAppealEvidenceRoutes(for: selectedAppeal?.id).first
    }

    private var selectedDecision: CaptureGovernanceAppealDecision? {
        experience.governanceAppealDecisions(for: selectedAppeal?.id).first
    }

    private var selectedHistory: CaptureGovernanceAppealHistoryEntry? {
        experience.governanceAppealHistory(for: selectedAppeal?.id).first
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CaptureInspectorCard(title: "Selected Appeal", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Appeal",
                        detail: selectedAppeal?.title ?? "No appeal selected",
                        symbolName: selectedAppeal?.state.symbolName ?? "arrow.uturn.backward.circle"
                    )
                    CaptureInspectorTile(
                        title: "Receipt",
                        detail: selectedAppeal?.challengedReceiptLabel ?? "No challenged receipt selected",
                        symbolName: "checkmark.message"
                    )
                    CaptureInspectorTile(
                        title: "Requested relief",
                        detail: selectedAppeal?.requestedReliefLabel ?? "No relief requested",
                        symbolName: "hand.raised.circle"
                    )
                }
            }

            CaptureInspectorCard(title: "Relief + Routing", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Relief state",
                        detail: selectedRelief?.state.rawValue ?? "No relief recorded",
                        symbolName: selectedRelief?.state.symbolName ?? "clock.badge.questionmark"
                    )
                    CaptureInspectorTile(
                        title: "Route",
                        detail: selectedRoute?.routeLabel ?? "No appeal route selected",
                        symbolName: selectedRoute?.state.symbolName ?? "arrow.triangle.branch"
                    )
                    CaptureInspectorTile(
                        title: "Destination",
                        detail: selectedRoute?.destinationLabel ?? "No bounded destination recorded",
                        symbolName: "shippingbox"
                    )
                }
            }

            CaptureInspectorCard(title: "Outcome Trail", style: experience.cardStyle) {
                VStack(alignment: .leading, spacing: 10) {
                    CaptureInspectorTile(
                        title: "Decision",
                        detail: selectedDecision?.state.rawValue ?? "No decision recorded",
                        symbolName: selectedDecision?.state.symbolName ?? "xmark.shield"
                    )
                    CaptureInspectorTile(
                        title: "History",
                        detail: selectedHistory?.state.rawValue ?? "No history recorded",
                        symbolName: selectedHistory?.state.symbolName ?? "list.bullet.clipboard"
                    )
                    CaptureInspectorTile(
                        title: "Policy",
                        detail: experience.governanceAppealBoundaryLabel,
                        symbolName: "lock.shield"
                    )
                }
            }

            Spacer(minLength: 0)
        }
        .accessibilityIdentifier("stscapture-appeal-inspector")
    }
}

private struct CaptureGovernanceAppealRow: View {
    let appeal: CaptureGovernanceAppeal
    let isSelected: Bool
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle
    let primaryStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: appeal.state.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(appeal.state.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(appeal.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(appeal.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
                Text(appeal.challengedReceiptLabel)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.7))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: appeal.state.rawValue,
                    foreground: .white,
                    background: appeal.state.tintColor
                )
                CaptureShellChip(
                    text: appeal.remotePartyLabel,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(isSelected ? primaryStyle.backgroundColor.swiftUIColor.opacity(0.12) : style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(isSelected ? primaryStyle.backgroundColor.swiftUIColor : (style.borderColor?.swiftUIColor ?? .clear), lineWidth: 1)
                )
        )
        .accessibilityIdentifier(appeal.accessibilityIdentifier)
    }
}

private struct CaptureGovernanceAppealReliefRow: View {
    let request: CaptureGovernanceAppealReliefRequest
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: request.state.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(request.state.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(request.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(request.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
                Text(request.nextStepLabel)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.7))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: request.state.rawValue,
                    foreground: .white,
                    background: request.state.tintColor
                )
                CaptureShellChip(
                    text: request.requestedByLabel,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(request.accessibilityIdentifier)
    }
}

private struct CaptureGovernanceAppealEvidenceRouteRow: View {
    let route: CaptureGovernanceAppealEvidenceRoute
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: route.state.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(route.state.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(route.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(route.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
                Text(route.routeLabel)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.7))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: route.state.rawValue,
                    foreground: .white,
                    background: route.state.tintColor
                )
                CaptureShellChip(
                    text: route.destinationLabel,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(route.accessibilityIdentifier)
    }
}

private struct CaptureGovernanceAppealDecisionRow: View {
    let decision: CaptureGovernanceAppealDecision
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: decision.state.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(decision.state.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(decision.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(decision.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
                Text(decision.effectLabel)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.7))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: decision.state.rawValue,
                    foreground: .white,
                    background: decision.state.tintColor
                )
                CaptureShellChip(
                    text: decision.ownerLabel,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(decision.accessibilityIdentifier)
    }
}

private struct CaptureGovernanceAppealHistoryRow: View {
    let entry: CaptureGovernanceAppealHistoryEntry
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: entry.state.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(entry.state.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(entry.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(entry.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
                Text(entry.actorLabel)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.7))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: entry.state.rawValue,
                    foreground: .white,
                    background: entry.state.tintColor
                )
                Text(entry.timestampLabel)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
                CaptureShellChip(
                    text: entry.artifactLabel,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(entry.accessibilityIdentifier)
    }
}

private struct CaptureRemotePresenceRow: View {
    let presence: CaptureRemotePresence
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: presence.state.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(presence.state.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(presence.displayName)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text("\(presence.role) · \(presence.connectionLabel)")
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                Text(presence.detail)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: presence.state.rawValue,
                    foreground: .white,
                    background: presence.state.tintColor
                )
                Text(presence.authorityScope)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
                    .multilineTextAlignment(.trailing)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(presence.accessibilityIdentifier)
    }
}

private struct CaptureApprovalParticipantRow: View {
    let participant: CaptureApprovalParticipant
    let isSelected: Bool
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle
    let primaryStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: participant.state.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(participant.state.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(participant.displayName)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text("\(participant.role) · \(participant.windowLabel)")
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                Text(participant.detail)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: participant.state.rawValue,
                    foreground: .white,
                    background: participant.state.tintColor
                )
                CaptureShellChip(
                    text: participant.nextActionLabel,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
                Text(participant.grantedScope)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
                    .multilineTextAlignment(.trailing)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(isSelected ? primaryStyle.backgroundColor.swiftUIColor.opacity(0.12) : style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(isSelected ? primaryStyle.backgroundColor.swiftUIColor : (style.borderColor?.swiftUIColor ?? .clear), lineWidth: 1)
                )
        )
    }
}

private struct CaptureApprovalRequestRow: View {
    let request: CaptureApprovalAdminRequest
    let isSelected: Bool
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle
    let primaryStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "checkmark.shield")
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(request.trustLevel.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(request.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text("\(request.requestedBy) · \(request.requestedDurationLabel)")
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                Text(request.detail)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: request.trustLevel.rawValue,
                    foreground: .white,
                    background: request.trustLevel.tintColor
                )
                CaptureShellChip(
                    text: request.decisionLabel,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
                Text(request.requestedScope)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
                    .multilineTextAlignment(.trailing)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(isSelected ? primaryStyle.backgroundColor.swiftUIColor.opacity(0.12) : style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(isSelected ? primaryStyle.backgroundColor.swiftUIColor : (style.borderColor?.swiftUIColor ?? .clear), lineWidth: 1)
                )
        )
    }
}

private struct CaptureRecoveryCandidateRow: View {
    let candidate: CaptureRecoveryCandidate
    let isSelected: Bool
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle
    let primaryStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: candidate.severity.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(candidate.severity.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(candidate.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(candidate.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: candidate.statusLabel,
                    foreground: .white,
                    background: candidate.severity.tintColor
                )
                CaptureShellChip(
                    text: candidate.salvageabilityLabel,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
                Text(candidate.artifactLabel)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
                    .multilineTextAlignment(.trailing)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(isSelected ? primaryStyle.backgroundColor.swiftUIColor.opacity(0.12) : style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(isSelected ? primaryStyle.backgroundColor.swiftUIColor : (style.borderColor?.swiftUIColor ?? .clear), lineWidth: 1)
                )
        )
    }
}

private struct CaptureRecoveryIssueRow: View {
    let issue: CaptureRecoveryIssue
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: issue.severity.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(issue.severity.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(issue.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(issue.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
                Text(issue.resolutionHint)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.7))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            CaptureShellChip(
                text: issue.severity.rawValue,
                foreground: .white,
                background: issue.severity.tintColor
            )
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(issue.accessibilityIdentifier)
    }
}

private struct CaptureRecoveryDecisionRow: View {
    let decision: CaptureRecoveryDecision
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: decision.kind.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(style.backgroundColor.swiftUIColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(decision.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(decision.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: decision.kind.rawValue,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
                Text(decision.badge)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(decision.accessibilityIdentifier)
    }
}

private struct CaptureAuditEventRow: View {
    let event: CaptureAuditEvent
    let isSelected: Bool
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle
    let primaryStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: event.eventKind.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(event.severity.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(event.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(event.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: event.severity.rawValue,
                    foreground: .white,
                    background: event.severity.tintColor
                )
                CaptureShellChip(
                    text: event.closureState.rawValue,
                    foreground: .white,
                    background: event.closureState.tintColor
                )
                Text(event.eventWindowLabel)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(isSelected ? primaryStyle.backgroundColor.swiftUIColor.opacity(0.12) : style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(isSelected ? primaryStyle.backgroundColor.swiftUIColor : (style.borderColor?.swiftUIColor ?? .clear), lineWidth: 1)
                )
        )
    }
}

private struct CaptureAuditEvidenceRow: View {
    let group: CaptureAuditEvidenceGroup
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: group.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(style.backgroundColor.swiftUIColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(group.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(group.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
                Text(group.artifactLabel)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.7))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            CaptureShellChip(
                text: group.badge,
                foreground: chipStyle.foregroundColor.swiftUIColor,
                background: chipStyle.backgroundColor.swiftUIColor
            )
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(group.accessibilityIdentifier)
    }
}

private struct CaptureAuditRemediationRow: View {
    let remediation: CaptureAuditRemediation
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: remediation.state.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(remediation.state.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(remediation.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(remediation.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
                Text(remediation.nextStepLabel)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.7))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: remediation.state.rawValue,
                    foreground: .white,
                    background: remediation.state.tintColor
                )
                CaptureShellChip(
                    text: remediation.ownerLabel,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(remediation.accessibilityIdentifier)
    }
}

private struct CaptureExportProfileRow: View {
    let profile: CaptureExportProfile
    let isSelected: Bool
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle
    let primaryStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: profile.destinationKind.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(primaryStyle.backgroundColor.swiftUIColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(profile.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(profile.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: profile.destinationKind.rawValue,
                    foreground: primaryStyle.foregroundColor.swiftUIColor,
                    background: primaryStyle.backgroundColor.swiftUIColor
                )
                CaptureShellChip(
                    text: profile.badge,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
                Text(profile.estimatedSizeLabel)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(isSelected ? primaryStyle.backgroundColor.swiftUIColor.opacity(0.12) : style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(isSelected ? primaryStyle.backgroundColor.swiftUIColor : (style.borderColor?.swiftUIColor ?? .clear), lineWidth: 1)
                )
        )
    }
}

private struct CaptureAuditExportBundleRow: View {
    let bundle: CaptureAuditExportBundle
    let isSelected: Bool
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle
    let primaryStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: bundle.state.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(bundle.state.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(bundle.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(bundle.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
                Text(bundle.packetSummary)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.68))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: bundle.state.rawValue,
                    foreground: .white,
                    background: bundle.state.tintColor
                )
                CaptureShellChip(
                    text: bundle.badge,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(isSelected ? primaryStyle.backgroundColor.swiftUIColor.opacity(0.12) : style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(isSelected ? primaryStyle.backgroundColor.swiftUIColor : (style.borderColor?.swiftUIColor ?? .clear), lineWidth: 1)
                )
        )
        .accessibilityIdentifier(bundle.accessibilityIdentifier)
    }
}

private struct CaptureReviewLinkedItemRow: View {
    let item: CaptureReviewLink
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: item.kind.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(style.backgroundColor.swiftUIColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(item.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: item.kind.rawValue,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
                Text(item.badge)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(item.accessibilityIdentifier)
    }
}

private struct CaptureExportResultRow: View {
    let result: CaptureExportResult
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: result.destinationKind.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(result.status.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(result.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(result.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: result.status.rawValue,
                    foreground: .white,
                    background: result.status.tintColor
                )
                CaptureShellChip(
                    text: result.destinationKind.rawValue,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
                Text(result.timestampLabel)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
                Text(result.artifactLabel)
                    .font(.caption2.weight(.medium))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.64))
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(result.accessibilityIdentifier)
    }
}

private struct CaptureAuditExportReceiptRow: View {
    let receipt: CaptureAuditExportReceipt
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: receipt.destinationKind.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(receipt.status.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(receipt.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(receipt.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: receipt.status.rawValue,
                    foreground: .white,
                    background: receipt.status.tintColor
                )
                CaptureShellChip(
                    text: receipt.destinationKind.rawValue,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
                Text(receipt.receiptLabel)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
                Text(receipt.artifactLabel)
                    .font(.caption2.weight(.medium))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.64))
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(receipt.accessibilityIdentifier)
    }
}

private struct CaptureArchiveHandoffAcknowledgementRow: View {
    let acknowledgement: CaptureArchiveHandoffAcknowledgement
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: acknowledgement.state.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(acknowledgement.state.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(acknowledgement.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(acknowledgement.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
                Text(acknowledgement.acknowledgementLabel)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.7))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: acknowledgement.state.rawValue,
                    foreground: .white,
                    background: acknowledgement.state.tintColor
                )
                Text(acknowledgement.timestampLabel)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
                CaptureShellChip(
                    text: acknowledgement.archiveLabel,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(acknowledgement.accessibilityIdentifier)
    }
}

private struct CaptureArchiveHandoffHistoryRow: View {
    let entry: CaptureArchiveHandoffHistoryEntry
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: entry.state.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(entry.state.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(entry.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(entry.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
                Text(entry.actorLabel)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.7))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: entry.state.rawValue,
                    foreground: .white,
                    background: entry.state.tintColor
                )
                Text(entry.timestampLabel)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
                CaptureShellChip(
                    text: entry.artifactLabel,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(entry.accessibilityIdentifier)
    }
}

private struct CaptureRemoteOutcomeRow: View {
    let outcome: CaptureRemoteCommandOutcome
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "checkmark.message")
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(outcome.status.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(outcome.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(outcome.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: outcome.status.rawValue,
                    foreground: .white,
                    background: outcome.status.tintColor
                )
                CaptureShellChip(
                    text: outcome.trustLevel.rawValue,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
                Text(outcome.timestampLabel)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(outcome.accessibilityIdentifier)
    }
}

private struct CaptureRemoteGovernanceDisputeRow: View {
    let dispute: CaptureRemoteGovernanceDispute
    let isSelected: Bool
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle
    let primaryStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: dispute.state.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(dispute.state.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(dispute.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(dispute.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
                Text(dispute.exportProofLabel)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.7))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: dispute.state.rawValue,
                    foreground: .white,
                    background: dispute.state.tintColor
                )
                CaptureShellChip(
                    text: dispute.remotePartyLabel,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(isSelected ? primaryStyle.backgroundColor.swiftUIColor.opacity(0.12) : style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(isSelected ? primaryStyle.backgroundColor.swiftUIColor : (style.borderColor?.swiftUIColor ?? .clear), lineWidth: 1)
                )
        )
        .accessibilityIdentifier(dispute.accessibilityIdentifier)
    }
}

private struct CaptureRemoteAuthorityResolutionRow: View {
    let resolution: CaptureRemoteAuthorityResolution
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: resolution.state.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(resolution.state.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(resolution.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(resolution.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
                Text(resolution.nextStepLabel)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.7))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: resolution.state.rawValue,
                    foreground: .white,
                    background: resolution.state.tintColor
                )
                CaptureShellChip(
                    text: resolution.ownerLabel,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(resolution.accessibilityIdentifier)
    }
}

private struct CaptureRemoteGovernanceReceiptRow: View {
    let receipt: CaptureRemoteGovernanceReceipt
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: receipt.state.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(receipt.state.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(receipt.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(receipt.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
                Text(receipt.acknowledgementLabel)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.7))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: receipt.state.rawValue,
                    foreground: .white,
                    background: receipt.state.tintColor
                )
                Text(receipt.timestampLabel)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
                CaptureShellChip(
                    text: receipt.receiptLabel,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(receipt.accessibilityIdentifier)
    }
}

private struct CaptureRemoteDecisionHistoryRow: View {
    let entry: CaptureRemoteDecisionHistoryEntry
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: entry.state.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(entry.state.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(entry.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(entry.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
                Text(entry.actorLabel)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.7))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: entry.state.rawValue,
                    foreground: .white,
                    background: entry.state.tintColor
                )
                Text(entry.timestampLabel)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
                CaptureShellChip(
                    text: entry.artifactLabel,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(entry.accessibilityIdentifier)
    }
}

private struct CaptureApprovalOutcomeRow: View {
    let outcome: CaptureApprovalOutcome
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: outcome.state.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(outcome.state.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(outcome.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(outcome.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: outcome.state.rawValue,
                    foreground: .white,
                    background: outcome.state.tintColor
                )
                Text(outcome.timestampLabel)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
                CaptureShellChip(
                    text: outcome.artifactLabel,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(outcome.accessibilityIdentifier)
    }
}

private struct CaptureExportActionRow: View {
    let action: CaptureExportAction
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: action.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(style.backgroundColor.swiftUIColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(action.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(action.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            CaptureShellChip(
                text: action.badge,
                foreground: chipStyle.foregroundColor.swiftUIColor,
                background: chipStyle.backgroundColor.swiftUIColor
            )
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(action.accessibilityIdentifier)
    }
}

private struct CaptureAuditExportRetryRow: View {
    let retry: CaptureAuditExportRetry
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: retry.state.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(retry.state.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(retry.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(retry.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
                Text(retry.failureLabel)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.68))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: retry.state.rawValue,
                    foreground: .white,
                    background: retry.state.tintColor
                )
                Text(retry.nextStepLabel)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
                    .multilineTextAlignment(.trailing)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(retry.accessibilityIdentifier)
    }
}

private struct CaptureAuditProvenanceSealRow: View {
    let seal: CaptureAuditProvenanceSeal
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "checkmark.seal.fill")
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(ColorToken.brandPrimary.swiftUIColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(seal.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(seal.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
                Text(seal.recallLabel)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.68))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: seal.sealLabel,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
                Text(seal.artifactLabel)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
                    .multilineTextAlignment(.trailing)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(seal.accessibilityIdentifier)
    }
}

private struct CaptureReviewActionTile: View {
    let action: CaptureReviewNextAction
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: action.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(style.backgroundColor.swiftUIColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(action.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(action.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            CaptureShellChip(
                text: action.badge,
                foreground: chipStyle.foregroundColor.swiftUIColor,
                background: chipStyle.backgroundColor.swiftUIColor
            )
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(action.accessibilityIdentifier)
    }
}

private struct CaptureCanvasCard<Content: View>: View {
    let eyebrow: String
    let title: String
    let summary: String
    let style: PlatformPrimitiveStyle
    let content: Content

    init(
        eyebrow: String,
        title: String,
        summary: String,
        style: PlatformPrimitiveStyle,
        @ViewBuilder content: () -> Content
    ) {
        self.eyebrow = eyebrow
        self.title = title
        self.summary = summary
        self.style = style
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 8) {
                Text(eyebrow.uppercased())
                    .font(.caption.weight(.bold))
                    .foregroundStyle(style.backgroundColor.swiftUIColor)

                Text(title)
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor)

                Text(summary)
                    .font(.body)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.82))
                    .fixedSize(horizontal: false, vertical: true)
            }

            content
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

private struct CaptureShellChip: View {
    let text: String
    let foreground: Color
    let background: Color

    var body: some View {
        Text(text)
            .font(.caption.weight(.semibold))
            .foregroundStyle(foreground)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(
                Capsule()
                    .fill(background.opacity(0.96))
            )
    }
}

private struct CaptureStatusMetric: View {
    let title: String
    let value: String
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
                Text(value)
                    .font(.footnote.weight(.medium))
                    .foregroundStyle(ColorToken.contentPrimary.swiftUIColor)
                    .lineLimit(2)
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

private struct CaptureChecklistRow: View {
    let item: CaptureSessionPrepItem
    let style: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: item.state.symbolName)
                .font(.system(size: 15, weight: .semibold))
                .frame(width: 20, height: 20)
                .foregroundStyle(item.state.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 8) {
                    Text(item.title)
                        .font(.headline)
                        .foregroundStyle(style.foregroundColor.swiftUIColor)
                    CaptureShellChip(
                        text: item.state.title,
                        foreground: .white,
                        background: item.state.tintColor
                    )
                }

                Text(item.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.76))
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
    }
}

private extension CapturePrepState {
    var tintColor: Color {
        switch self {
        case .ready:
            ColorToken.brandPrimary.swiftUIColor
        case .pending:
            .orange
        case .attention:
            .red
        }
    }
}

private struct CaptureRecoveryOutcomeRow: View {
    let outcome: CaptureRecoveryOutcome
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: outcome.state.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(outcome.state.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(outcome.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(outcome.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: outcome.state.rawValue,
                    foreground: .white,
                    background: outcome.state.tintColor
                )
                Text(outcome.timestampLabel)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
                CaptureShellChip(
                    text: "Local only",
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(outcome.accessibilityIdentifier)
    }
}

private struct CaptureAuditOutcomeRow: View {
    let outcome: CaptureAuditOutcome
    let style: PlatformPrimitiveStyle
    let chipStyle: PlatformPrimitiveStyle

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: outcome.state.symbolName)
                .font(.subheadline.weight(.semibold))
                .frame(width: 18, height: 18)
                .foregroundStyle(outcome.state.tintColor)

            VStack(alignment: .leading, spacing: 4) {
                Text(outcome.title)
                    .font(.headline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor)
                Text(outcome.detail)
                    .font(.subheadline)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.78))
                    .fixedSize(horizontal: false, vertical: true)
                Text(outcome.recallLabel)
                    .font(.footnote)
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.7))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                CaptureShellChip(
                    text: outcome.state.rawValue,
                    foreground: .white,
                    background: outcome.state.tintColor
                )
                CaptureShellChip(
                    text: outcome.artifactLabel,
                    foreground: chipStyle.foregroundColor.swiftUIColor,
                    background: chipStyle.backgroundColor.swiftUIColor
                )
                Text(outcome.timestampLabel)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(style.foregroundColor.swiftUIColor.opacity(0.72))
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(style.backgroundColor.swiftUIColor.opacity(0.54))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .stroke(style.borderColor?.swiftUIColor ?? .clear, lineWidth: 1)
                )
        )
        .accessibilityIdentifier(outcome.accessibilityIdentifier)
    }
}

private extension CaptureRemotePresenceState {
    var tintColor: Color {
        switch self {
        case .connected:
            ColorToken.brandPrimary.swiftUIColor
        case .awaitingApproval:
            .orange
        case .limitedAuthority:
            .purple
        }
    }
}

private extension CaptureApprovalAuthorityState {
    var symbolName: String {
        switch self {
        case .pending:
            "person.badge.clock"
        case .limited:
            "lock.shield"
        case .expiring:
            "clock"
        case .revoked:
            "xmark.shield"
        }
    }

    var tintColor: Color {
        switch self {
        case .pending:
            .orange
        case .limited:
            .purple
        case .expiring:
            .red
        case .revoked:
            .gray
        }
    }
}

private extension CaptureRecoverySeverity {
    var symbolName: String {
        switch self {
        case .recoverable:
            "checkmark.arrow.trianglehead.counterclockwise"
        case .attention:
            "exclamationmark.arrow.trianglehead.clockwise"
        case .blocked:
            "xmark.octagon.fill"
        }
    }

    var tintColor: Color {
        switch self {
        case .recoverable:
            ColorToken.brandPrimary.swiftUIColor
        case .attention:
            .orange
        case .blocked:
            .red
        }
    }
}

private extension CaptureApprovalOutcomeState {
    var symbolName: String {
        switch self {
        case .granted:
            "checkmark.shield.fill"
        case .renewed:
            "arrow.clockwise.circle.fill"
        case .revoked:
            "xmark.shield.fill"
        case .reset:
            "arrow.uturn.backward.circle.fill"
        }
    }

    var tintColor: Color {
        switch self {
        case .granted, .renewed:
            ColorToken.brandPrimary.swiftUIColor
        case .revoked:
            .red
        case .reset:
            .gray
        }
    }
}

private extension CaptureRemoteRequestTrustLevel {
    var tintColor: Color {
        switch self {
        case .advisory:
            ColorToken.brandPrimary.swiftUIColor
        case .guarded:
            .orange
        case .elevated:
            .red
        }
    }
}

private extension CaptureRemoteRequestStatus {
    var tintColor: Color {
        switch self {
        case .waiting:
            ColorToken.brandPrimary.swiftUIColor
        case .heldForConfirmation:
            .red
        case .ready:
            .orange
        }
    }
}

private extension CaptureRemoteOutcomeStatus {
    var tintColor: Color {
        switch self {
        case .applied:
            ColorToken.brandPrimary.swiftUIColor
        case .declined:
            .red
        case .queued:
            .orange
        }
    }
}

private extension CaptureRemoteGovernanceDisputeState {
    var symbolName: String {
        switch self {
        case .pendingAcknowledgement:
            "exclamationmark.bubble"
        case .overrideReview:
            "arrow.triangle.branch"
        case .closedLocally:
            "checkmark.seal"
        }
    }

    var tintColor: Color {
        switch self {
        case .pendingAcknowledgement:
            .orange
        case .overrideReview:
            .blue
        case .closedLocally:
            ColorToken.brandPrimary.swiftUIColor
        }
    }
}

private extension CaptureRemoteAuthorityResolutionState {
    var symbolName: String {
        switch self {
        case .reviewLocally:
            "person.badge.clock"
        case .overrideApplied:
            "checkmark.shield"
        case .revokedLocally:
            "lock.shield"
        }
    }

    var tintColor: Color {
        switch self {
        case .reviewLocally:
            .orange
        case .overrideApplied:
            .blue
        case .revokedLocally:
            .red
        }
    }
}

private extension CaptureRemoteGovernanceReceiptState {
    var symbolName: String {
        switch self {
        case .pendingAcknowledgement:
            "clock.badge.questionmark"
        case .acknowledgedRemotely:
            "checkmark.message"
        case .overrideNoticeIssued:
            "envelope.badge"
        }
    }

    var tintColor: Color {
        switch self {
        case .pendingAcknowledgement:
            .orange
        case .acknowledgedRemotely:
            ColorToken.brandPrimary.swiftUIColor
        case .overrideNoticeIssued:
            .blue
        }
    }
}

private extension CaptureRemoteDecisionHistoryState {
    var symbolName: String {
        switch self {
        case .loggedLocally:
            "list.bullet.clipboard"
        case .acknowledgedRemotely:
            "checkmark.circle"
        case .revocationRecorded:
            "lock.rotation"
        }
    }

    var tintColor: Color {
        switch self {
        case .loggedLocally:
            .blue
        case .acknowledgedRemotely:
            ColorToken.brandPrimary.swiftUIColor
        case .revocationRecorded:
            .red
        }
    }
}

private extension CaptureGovernanceAppealState {
    var symbolName: String {
        switch self {
        case .receiptChallenged:
            "exclamationmark.bubble"
        case .reliefReview:
            "arrow.triangle.branch"
        case .reinstatedWithBounds:
            "checkmark.shield"
        }
    }

    var tintColor: Color {
        switch self {
        case .receiptChallenged:
            .orange
        case .reliefReview:
            .blue
        case .reinstatedWithBounds:
            ColorToken.brandPrimary.swiftUIColor
        }
    }
}

private extension CaptureGovernanceReliefState {
    var symbolName: String {
        switch self {
        case .pendingReview:
            "clock.badge.questionmark"
        case .corridorOffered:
            "arrow.left.and.right.circle"
        case .deniedLocally:
            "xmark.shield"
        }
    }

    var tintColor: Color {
        switch self {
        case .pendingReview:
            .orange
        case .corridorOffered:
            .blue
        case .deniedLocally:
            .red
        }
    }
}

private extension CaptureGovernanceEvidenceRouteState {
    var symbolName: String {
        switch self {
        case .sealedForAppeal:
            "lock.doc"
        case .routedToReview:
            "arrow.triangle.branch"
        case .retainedLocally:
            "archivebox"
        }
    }

    var tintColor: Color {
        switch self {
        case .sealedForAppeal:
            .orange
        case .routedToReview:
            .blue
        case .retainedLocally:
            .gray
        }
    }
}

private extension CaptureGovernanceAppealDecisionState {
    var symbolName: String {
        switch self {
        case .heldAtBoundary:
            "hand.raised.circle"
        case .deniedLocally:
            "xmark.shield"
        case .reinstatedWithLimits:
            "checkmark.shield"
        }
    }

    var tintColor: Color {
        switch self {
        case .heldAtBoundary:
            .orange
        case .deniedLocally:
            .red
        case .reinstatedWithLimits:
            ColorToken.brandPrimary.swiftUIColor
        }
    }
}

private extension CaptureGovernanceAppealHistoryState {
    var symbolName: String {
        switch self {
        case .filedLocally:
            "list.bullet.clipboard"
        case .reliefRecorded:
            "checkmark.message"
        case .reinstatementLogged:
            "arrow.uturn.backward.circle"
        }
    }

    var tintColor: Color {
        switch self {
        case .filedLocally:
            .blue
        case .reliefRecorded:
            .orange
        case .reinstatementLogged:
            ColorToken.brandPrimary.swiftUIColor
        }
    }
}

private extension CaptureRecoveryOutcomeState {
    var symbolName: String {
        switch self {
        case .restored:
            "checkmark.circle.fill"
        case .staged:
            "shippingbox.circle.fill"
        case .discarded:
            "trash.circle.fill"
        }
    }

    var tintColor: Color {
        switch self {
        case .restored:
            ColorToken.brandPrimary.swiftUIColor
        case .staged:
            .orange
        case .discarded:
            .gray
        }
    }
}

private extension CaptureAuditSeverity {
    var tintColor: Color {
        switch self {
        case .notice:
            ColorToken.brandPrimary.swiftUIColor
        case .exception:
            .orange
        case .breach:
            .red
        }
    }
}

private extension CaptureAuditClosureState {
    var symbolName: String {
        switch self {
        case .open:
            "clock"
        case .remediating:
            "wrench.and.screwdriver"
        case .closed:
            "checkmark.seal"
        }
    }

    var tintColor: Color {
        switch self {
        case .open:
            .orange
        case .remediating:
            .blue
        case .closed:
            ColorToken.brandPrimary.swiftUIColor
        }
    }
}

private extension CaptureAuditRemediationState {
    var symbolName: String {
        switch self {
        case .queued:
            "clock.arrow.circlepath"
        case .active:
            "wrench.and.screwdriver"
        case .closed:
            "checkmark.circle"
        }
    }

    var tintColor: Color {
        switch self {
        case .queued:
            .orange
        case .active:
            .blue
        case .closed:
            ColorToken.brandPrimary.swiftUIColor
        }
    }
}

private extension CaptureAuditOutcomeState {
    var symbolName: String {
        switch self {
        case .recorded:
            "list.bullet.clipboard"
        case .closed:
            "checkmark.seal"
        case .recalled:
            "arrow.uturn.backward.circle"
        }
    }

    var tintColor: Color {
        switch self {
        case .recorded:
            .orange
        case .closed:
            ColorToken.brandPrimary.swiftUIColor
        case .recalled:
            .blue
        }
    }
}

private extension CaptureAuditExportBundleState {
    var symbolName: String {
        switch self {
        case .ready:
            "shippingbox.fill"
        case .heldForRetry:
            "arrow.clockwise.circle.fill"
        case .withheld:
            "lock.doc.fill"
        }
    }

    var tintColor: Color {
        switch self {
        case .ready:
            ColorToken.brandPrimary.swiftUIColor
        case .heldForRetry:
            .orange
        case .withheld:
            .gray
        }
    }
}

private extension CaptureAuditExportReceiptStatus {
    var tintColor: Color {
        switch self {
        case .issued:
            ColorToken.brandPrimary.swiftUIColor
        case .shared:
            .blue
        case .retryRequired:
            .orange
        }
    }
}

private extension CaptureArchiveHandoffAcknowledgementState {
    var symbolName: String {
        switch self {
        case .pendingArchiveReceipt:
            "clock.badge.questionmark"
        case .acknowledgedByArchive:
            "archivebox.fill"
        case .withheldLocally:
            "lock.doc.fill"
        }
    }

    var tintColor: Color {
        switch self {
        case .pendingArchiveReceipt:
            .orange
        case .acknowledgedByArchive:
            ColorToken.brandPrimary.swiftUIColor
        case .withheldLocally:
            .gray
        }
    }
}

private extension CaptureArchiveHandoffHistoryState {
    var symbolName: String {
        switch self {
        case .stagedLocally:
            "tray.and.arrow.down.fill"
        case .transferredToArchive:
            "archivebox.fill"
        case .retryRecorded:
            "arrow.clockwise.circle.fill"
        }
    }

    var tintColor: Color {
        switch self {
        case .stagedLocally:
            .blue
        case .transferredToArchive:
            ColorToken.brandPrimary.swiftUIColor
        case .retryRecorded:
            .orange
        }
    }
}

private extension CaptureAuditExportRetryState {
    var symbolName: String {
        switch self {
        case .ready:
            "arrow.clockwise.circle.fill"
        case .blocked:
            "exclamationmark.shield.fill"
        case .withheld:
            "lock.shield.fill"
        }
    }

    var tintColor: Color {
        switch self {
        case .ready:
            .orange
        case .blocked:
            .red
        case .withheld:
            .gray
        }
    }
}

private extension CaptureExportResultStatus {
    var tintColor: Color {
        switch self {
        case .saved:
            ColorToken.brandPrimary.swiftUIColor
        case .shared:
            .blue
        case .retryNeeded:
            .orange
        case .cleaned:
            .gray
        }
    }
}
