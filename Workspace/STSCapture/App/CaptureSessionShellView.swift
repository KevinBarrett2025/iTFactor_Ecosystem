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

struct CaptureReviewShellCanvas: View {
    let experience: CaptureShellExperience
    @Binding var selectedTakeID: String?
    let selectedTake: CaptureReviewTake?
    let onResumeSession: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CaptureCanvasCard(
                eyebrow: "Take List",
                title: "Review stays immediate and actor-safe",
                summary: "The first review shell freezes a focused list/detail pattern for takes and quick actions without widening into desktop editing.",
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
                .accessibilityIdentifier("stscapture-review-take-detail")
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

struct CaptureReviewInspectorPane: View {
    let experience: CaptureShellExperience
    let selectedTake: CaptureReviewTake?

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
                        title: "Duration",
                        detail: selectedTake?.durationLabel ?? "00:00",
                        symbolName: "timer"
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
