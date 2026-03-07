import Foundation

import STSDomain
import STSSecurity

public enum STSRealtimeContractVersion: String, Codable, Sendable {
    case v1 = "1.0.0"
}

public enum RealtimeProtocolVersion: Int, Codable, Sendable {
    case v1 = 1
}

public enum RealtimeCounterValidationError: Error, Equatable {
    case negativeValue(label: String, value: Int)
}

public protocol RealtimeIdentifier: Codable, Hashable, Sendable {
    static var namespace: STSIdentifierNamespace { get }
    var rawValue: String { get }
    init(rawValue: String) throws
}

public extension RealtimeIdentifier {
    init(_ rawValue: String) throws {
        try self.init(rawValue: rawValue)
    }
}

public struct InviteID: RealtimeIdentifier {
    public static let namespace = STSIdentifierNamespace("invite")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct JoinRequestID: RealtimeIdentifier {
    public static let namespace = STSIdentifierNamespace("join-request")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct ParticipantID: RealtimeIdentifier {
    public static let namespace = STSIdentifierNamespace("participant")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct ParticipantGrantID: RealtimeIdentifier {
    public static let namespace = STSIdentifierNamespace("participant-grant")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct CommandID: RealtimeIdentifier {
    public static let namespace = STSIdentifierNamespace("command")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct ReconnectGrantID: RealtimeIdentifier {
    public static let namespace = STSIdentifierNamespace("reconnect-grant")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct AuthorityEpoch: RawRepresentable, Codable, Hashable, Sendable {
    public let rawValue: Int

    public init?(rawValue: Int) {
        guard rawValue >= 0 else {
            return nil
        }

        self.rawValue = rawValue
    }

    public init(validating rawValue: Int) throws {
        guard rawValue >= 0 else {
            throw RealtimeCounterValidationError.negativeValue(label: "authority_epoch", value: rawValue)
        }

        self.rawValue = rawValue
    }
}

public struct SnapshotVersion: RawRepresentable, Codable, Hashable, Sendable {
    public let rawValue: Int

    public init?(rawValue: Int) {
        guard rawValue >= 0 else {
            return nil
        }

        self.rawValue = rawValue
    }

    public init(validating rawValue: Int) throws {
        guard rawValue >= 0 else {
            throw RealtimeCounterValidationError.negativeValue(label: "snapshot_version", value: rawValue)
        }

        self.rawValue = rawValue
    }
}

public enum LiveSessionKind: String, Codable, Sendable, Hashable {
    case liveCoachingSession = "live_coaching_session"
    case localControlSession = "local_control_session"
    case postProductionSession = "post_production_session"
}

public enum RealtimeEffectiveSessionState: String, Codable, Sendable, Hashable {
    case notAttached = "not_attached"
    case awaitingApproval = "awaiting_approval"
    case connecting = "connecting"
    case liveReady = "live_ready"
    case recording = "recording"
    case postTakeReview = "post_take_review"
    case degraded = "degraded"
    case reconnecting = "reconnecting"
    case revoked = "revoked"
    case ended = "ended"
}

public enum RealtimeParticipantRole: String, Codable, Sendable, Hashable {
    case authorityActor = "authority_actor"
    case coachReader = "coach_reader"
    case observer = "observer"
    case `operator` = "operator"
    case admin = "admin"
}

public enum SessionInviteKind: String, Codable, Sendable, Hashable {
    case joinCode = "join_code"
    case directInvite = "direct_invite"
}

public enum SessionInviteStatus: String, Codable, Sendable, Hashable {
    case active = "active"
    case redeemed = "redeemed"
    case expired = "expired"
    case revoked = "revoked"
}

public enum JoinRequestStatus: String, Codable, Sendable, Hashable {
    case pending = "pending"
    case approved = "approved"
    case denied = "denied"
    case expired = "expired"
    case withdrawn = "withdrawn"
}

public enum ParticipantAccessState: String, Codable, Sendable, Hashable {
    case invited = "invited"
    case requestPending = "request_pending"
    case approved = "approved"
    case revoked = "revoked"
    case ended = "ended"
}

public enum ParticipantTransportState: String, Codable, Sendable, Hashable {
    case notConnected = "not_connected"
    case connecting = "connecting"
    case liveReady = "live_ready"
    case recordingConnected = "recording_connected"
    case degraded = "degraded"
    case disconnected = "disconnected"
    case reconnecting = "reconnecting"
}

public enum EffectivePresenceState: String, Codable, Sendable, Hashable {
    case invited = "invited"
    case awaitingApproval = "awaiting_approval"
    case joining = "joining"
    case connected = "connected"
    case recordingWithAuthority = "recording_with_authority"
    case degraded = "degraded"
    case disconnected = "disconnected"
    case reconnecting = "reconnecting"
    case removed = "removed"
    case ended = "ended"
}

public enum RealtimeCommandCategory: String, Codable, Sendable, Hashable {
    case connectionControls = "connection_controls"
    case recordLifecycle = "record_lifecycle"
    case teleprompterTuning = "teleprompter_tuning"
    case scriptNavigation = "script_navigation"
    case documentNavigation = "document_navigation"
    case previewOverlay = "preview_overlay"
    case reviewNavigation = "review_navigation"
    case diagnostics = "diagnostics"
    case sessionAdmin = "session_admin"
    case smartFill = "smart_fill"
    case pictureInPicture = "picture_in_picture"
}

public enum RealtimeCommandType: String, Codable, Sendable, Hashable, CaseIterable {
    case connectPreview = "connect_preview"
    case disconnectPreview = "disconnect_preview"
    case muteRemoteAudio = "mute_remote_audio"
    case unmuteRemoteAudio = "unmute_remote_audio"
    case requestStartRecording = "request_start_recording"
    case requestStopRecording = "request_stop_recording"
    case showTeleprompter = "show_teleprompter"
    case hideTeleprompter = "hide_teleprompter"
    case pauseTracking = "pause_tracking"
    case resumeTracking = "resume_tracking"
    case setSpeedBias = "set_speed_bias"
    case jumpToAnchor = "jump_to_anchor"
    case toggleHighlightMode = "toggle_highlight_mode"
    case selectScriptView = "select_script_view"
    case selectDocument = "select_document"
    case nextDocument = "next_document"
    case previousDocument = "previous_document"
    case requestTakeMarker = "request_take_marker"
    case requestReconnectSync = "request_reconnect_sync"
    case revokeParticipant = "revoke_participant"
    case requestSmartFillAction = "request_smart_fill_action"
    case requestPiPAction = "request_pip_action"
    case requestEditorEntry = "request_editor_entry"

    public var category: RealtimeCommandCategory {
        switch self {
        case .connectPreview, .disconnectPreview, .muteRemoteAudio, .unmuteRemoteAudio:
            return .connectionControls
        case .requestStartRecording, .requestStopRecording:
            return .recordLifecycle
        case .showTeleprompter, .hideTeleprompter, .pauseTracking, .resumeTracking, .setSpeedBias, .toggleHighlightMode:
            return .teleprompterTuning
        case .jumpToAnchor, .selectScriptView:
            return .scriptNavigation
        case .selectDocument, .nextDocument, .previousDocument:
            return .documentNavigation
        case .requestReconnectSync:
            return .diagnostics
        case .requestTakeMarker, .revokeParticipant, .requestEditorEntry:
            return .sessionAdmin
        case .requestSmartFillAction:
            return .smartFill
        case .requestPiPAction:
            return .pictureInPicture
        }
    }
}

public enum CommandAcknowledgementState: String, Codable, Sendable, Hashable {
    case receivedForEvaluation = "received_for_evaluation"
    case pendingLocalApproval = "pending_local_approval"
    case applied = "applied"
    case completed = "completed"
    case rejectedPermission = "rejected_permission"
    case rejectedState = "rejected_state"
    case rejectedStale = "rejected_stale"
    case rejectedRevoked = "rejected_revoked"
    case rejectedExpired = "rejected_expired"
    case rejectedDuplicate = "rejected_duplicate"
    case superseded = "superseded"
    case canceled = "canceled"
    case noop = "noop"

    public var isTerminal: Bool {
        switch self {
        case .receivedForEvaluation, .pendingLocalApproval:
            return false
        default:
            return true
        }
    }
}

public enum CommandAcknowledgementReasonCode: String, Codable, Sendable, Hashable {
    case sessionNotFound = "session_not_found"
    case participantNotApproved = "participant_not_approved"
    case staleSnapshotVersion = "stale_snapshot_version"
    case staleAuthorityEpoch = "stale_authority_epoch"
    case commandExpired = "command_expired"
    case participantRevoked = "participant_revoked"
    case duplicateCommand = "duplicate_command"
    case supersededByNewerIntent = "superseded_by_newer_intent"
    case stateNotPermitted = "state_not_permitted"
    case localApprovalRequired = "local_approval_required"
    case sessionEnded = "session_ended"
    case reconnectRequired = "reconnect_required"
    case unknown = "unknown"
}

public enum RecordingState: String, Codable, Sendable, Hashable {
    case idle = "idle"
    case ready = "ready"
    case recording = "recording"
    case postTakeReview = "post_take_review"
    case ended = "ended"
}

public enum RealtimeTrackingMode: String, Codable, Sendable, Hashable {
    case paused = "paused"
    case manual = "manual"
    case followAnchor = "follow_anchor"
    case followSpeech = "follow_speech"
}

public enum RealtimeHighlightMode: String, Codable, Sendable, Hashable {
    case off = "off"
    case actorFocus = "actorFocus"
    case readerFocus = "readerFocus"
    case balanced = "balanced"
}

public enum SessionConnectionQuality: String, Codable, Sendable, Hashable {
    case stable = "stable"
    case degraded = "degraded"
    case reconnecting = "reconnecting"
    case offline = "offline"
}

public enum RealtimePiPState: String, Codable, Sendable, Hashable {
    case hidden = "hidden"
    case coachPreview = "coach_preview"
    case referenceMedia = "reference_media"
    case remoteParticipant = "remote_participant"
    case unavailable = "unavailable"
}

public enum SmartFillAvailabilityState: String, Codable, Sendable, Hashable {
    case unavailable = "unavailable"
    case ready = "ready"
    case busy = "busy"
    case requiresNetwork = "requires_network"
}

public enum ReconnectRecoveryState: String, Codable, Sendable, Hashable {
    case connected = "connected"
    case degraded = "degraded"
    case disconnected = "disconnected"
    case reconnecting = "reconnecting"
    case reconnectExpired = "reconnect_expired"
    case revoked = "revoked"
    case ended = "ended"
}

public enum RealtimeParticipantPermission: String, Codable, Sendable, Hashable {
    case observeSession = "observe_session"
    case manageConnection = "manage_connection"
    case requestRecordLifecycle = "request_record_lifecycle"
    case requestScriptNavigation = "request_script_navigation"
    case requestTeleprompterTuning = "request_teleprompter_tuning"
    case requestPreviewOverlay = "request_preview_overlay"
    case requestReviewNavigation = "request_review_navigation"
    case requestDiagnostics = "request_diagnostics"
    case requestSessionAdmin = "request_session_admin"
}

public enum RealtimePiPAction: String, Codable, Sendable, Hashable {
    case showCoachPreview = "show_coach_preview"
    case hideCoachPreview = "hide_coach_preview"
    case showReferenceMedia = "show_reference_media"
    case restoreDefaultLayout = "restore_default_layout"
}

public enum SmartFillAction: String, Codable, Sendable, Hashable {
    case requestSuggestionRefresh = "request_suggestion_refresh"
    case requestPromptFill = "request_prompt_fill"
    case requestPromptDismiss = "request_prompt_dismiss"
}

public enum RevocationReason: String, Codable, Sendable, Hashable {
    case superseded = "superseded"
    case policyViolation = "policy_violation"
    case compromised = "compromised"
    case revokedByAuthority = "revoked_by_authority"
    case expired = "expired"
    case userRemoved = "user_removed"
    case reconnectExpired = "reconnect_expired"
    case sessionEnded = "session_ended"
    case unknown = "unknown"

    public init(securityReason: STSRevocationReason) {
        switch securityReason {
        case .superseded:
            self = .superseded
        case .policyViolation:
            self = .policyViolation
        case .compromised:
            self = .compromised
        case .revokedByAdmin:
            self = .revokedByAuthority
        case .expiry:
            self = .expired
        case .userRemoved:
            self = .userRemoved
        case .unknown:
            self = .unknown
        }
    }

    public var securityReason: STSRevocationReason {
        switch self {
        case .superseded:
            return .superseded
        case .policyViolation:
            return .policyViolation
        case .compromised:
            return .compromised
        case .revokedByAuthority:
            return .revokedByAdmin
        case .expired:
            return .expiry
        case .userRemoved:
            return .userRemoved
        case .reconnectExpired, .sessionEnded, .unknown:
            return .unknown
        }
    }
}

public struct ReconnectPolicy: Codable, Hashable, Sendable {
    public let reconnectAllowed: Bool
    public let reconnectWindowSeconds: Int
    public let reapprovalAfterDisconnectThreshold: Int
    public let reconnectSuppressedDuringRevocation: Bool
    public let reconnectSuppressedAfterSessionEnd: Bool

    public init(
        reconnectAllowed: Bool = true,
        reconnectWindowSeconds: Int,
        reapprovalAfterDisconnectThreshold: Int,
        reconnectSuppressedDuringRevocation: Bool = true,
        reconnectSuppressedAfterSessionEnd: Bool = true
    ) {
        self.reconnectAllowed = reconnectAllowed
        self.reconnectWindowSeconds = max(reconnectWindowSeconds, 0)
        self.reapprovalAfterDisconnectThreshold = max(reapprovalAfterDisconnectThreshold, 0)
        self.reconnectSuppressedDuringRevocation = reconnectSuppressedDuringRevocation
        self.reconnectSuppressedAfterSessionEnd = reconnectSuppressedAfterSessionEnd
    }
}

public struct RealtimeScriptBindingReference: Codable, Hashable, Sendable {
    public let scriptID: ScriptID
    public let anchorRawValue: String
    public let segmentRawValue: String?

    public init(
        scriptID: ScriptID,
        anchorRawValue: String,
        segmentRawValue: String? = nil
    ) {
        self.scriptID = scriptID
        self.anchorRawValue = STSIdentifierNamingPolicy.canonicalized(anchorRawValue)
        self.segmentRawValue = segmentRawValue.map(STSIdentifierNamingPolicy.canonicalized)
    }
}

public struct LiveSessionDescriptor: Codable, Hashable, Sendable {
    public let sessionID: SessionID
    public let kind: LiveSessionKind
    public let effectiveState: RealtimeEffectiveSessionState
    public let authorityUserID: UserID
    public let authorityAccountID: AccountID
    public let authorityDeviceID: DeviceID
    public let projectID: ProjectID?
    public let activeTakeID: TakeID?
    public let activeScriptID: ScriptID?
    public let createdAt: Date
    public let startedAt: Date?
    public let endedAt: Date?
    public let reconnectPolicy: ReconnectPolicy

    public init(
        sessionID: SessionID,
        kind: LiveSessionKind,
        effectiveState: RealtimeEffectiveSessionState,
        authorityUserID: UserID,
        authorityAccountID: AccountID,
        authorityDeviceID: DeviceID,
        projectID: ProjectID? = nil,
        activeTakeID: TakeID? = nil,
        activeScriptID: ScriptID? = nil,
        createdAt: Date,
        startedAt: Date? = nil,
        endedAt: Date? = nil,
        reconnectPolicy: ReconnectPolicy
    ) {
        self.sessionID = sessionID
        self.kind = kind
        self.effectiveState = effectiveState
        self.authorityUserID = authorityUserID
        self.authorityAccountID = authorityAccountID
        self.authorityDeviceID = authorityDeviceID
        self.projectID = projectID
        self.activeTakeID = activeTakeID
        self.activeScriptID = activeScriptID
        self.createdAt = createdAt
        self.startedAt = startedAt
        self.endedAt = endedAt
        self.reconnectPolicy = reconnectPolicy
    }
}

public struct SessionInvite: Codable, Hashable, Sendable {
    public let inviteID: InviteID
    public let sessionID: SessionID
    public let inviteKind: SessionInviteKind
    public let intendedRole: RealtimeParticipantRole
    public let createdAt: Date
    public let expiresAt: Date
    public let issuerUserID: UserID
    public let issuerDeviceID: DeviceID
    public let status: SessionInviteStatus
    public let redeemedAt: Date?
    public let redeemedByUserID: UserID?

    public init(
        inviteID: InviteID,
        sessionID: SessionID,
        inviteKind: SessionInviteKind,
        intendedRole: RealtimeParticipantRole,
        createdAt: Date,
        expiresAt: Date,
        issuerUserID: UserID,
        issuerDeviceID: DeviceID,
        status: SessionInviteStatus,
        redeemedAt: Date? = nil,
        redeemedByUserID: UserID? = nil
    ) {
        self.inviteID = inviteID
        self.sessionID = sessionID
        self.inviteKind = inviteKind
        self.intendedRole = intendedRole
        self.createdAt = createdAt
        self.expiresAt = expiresAt
        self.issuerUserID = issuerUserID
        self.issuerDeviceID = issuerDeviceID
        self.status = status
        self.redeemedAt = redeemedAt
        self.redeemedByUserID = redeemedByUserID
    }
}

public struct SessionJoinRequest: Codable, Hashable, Sendable {
    public let joinRequestID: JoinRequestID
    public let sessionID: SessionID
    public let inviteID: InviteID?
    public let requestingUserID: UserID
    public let requestingClientInstanceID: AppInstanceID
    public let requestedRole: RealtimeParticipantRole
    public let createdAt: Date
    public let expiresAt: Date
    public let status: JoinRequestStatus

    public init(
        joinRequestID: JoinRequestID,
        sessionID: SessionID,
        inviteID: InviteID? = nil,
        requestingUserID: UserID,
        requestingClientInstanceID: AppInstanceID,
        requestedRole: RealtimeParticipantRole,
        createdAt: Date,
        expiresAt: Date,
        status: JoinRequestStatus
    ) {
        self.joinRequestID = joinRequestID
        self.sessionID = sessionID
        self.inviteID = inviteID
        self.requestingUserID = requestingUserID
        self.requestingClientInstanceID = requestingClientInstanceID
        self.requestedRole = requestedRole
        self.createdAt = createdAt
        self.expiresAt = expiresAt
        self.status = status
    }
}

public struct ParticipantPresence: Codable, Hashable, Sendable {
    public let participantID: ParticipantID
    public let sessionID: SessionID
    public let participantGrantID: ParticipantGrantID?
    public let userID: UserID
    public let accountID: AccountID
    public let deviceID: DeviceID?
    public let clientInstanceID: AppInstanceID
    public let displayName: String
    public let role: RealtimeParticipantRole
    public let accessState: ParticipantAccessState
    public let transportState: ParticipantTransportState
    public let approvedAt: Date?
    public let lastSeenAt: Date?
    public let revokedAt: Date?
    public let revocationReason: RevocationReason?

    public init(
        participantID: ParticipantID,
        sessionID: SessionID,
        participantGrantID: ParticipantGrantID? = nil,
        userID: UserID,
        accountID: AccountID,
        deviceID: DeviceID? = nil,
        clientInstanceID: AppInstanceID,
        displayName: String,
        role: RealtimeParticipantRole,
        accessState: ParticipantAccessState,
        transportState: ParticipantTransportState,
        approvedAt: Date? = nil,
        lastSeenAt: Date? = nil,
        revokedAt: Date? = nil,
        revocationReason: RevocationReason? = nil
    ) {
        self.participantID = participantID
        self.sessionID = sessionID
        self.participantGrantID = participantGrantID
        self.userID = userID
        self.accountID = accountID
        self.deviceID = deviceID
        self.clientInstanceID = clientInstanceID
        self.displayName = displayName
        self.role = role
        self.accessState = accessState
        self.transportState = transportState
        self.approvedAt = approvedAt
        self.lastSeenAt = lastSeenAt
        self.revokedAt = revokedAt
        self.revocationReason = revocationReason
    }

    public var effectiveState: EffectivePresenceState {
        switch accessState {
        case .invited:
            return .invited
        case .requestPending:
            return .awaitingApproval
        case .revoked:
            return .removed
        case .ended:
            return .ended
        case .approved:
            switch transportState {
            case .notConnected, .connecting:
                return .joining
            case .liveReady:
                return .connected
            case .recordingConnected:
                return .recordingWithAuthority
            case .degraded:
                return .degraded
            case .disconnected:
                return .disconnected
            case .reconnecting:
                return .reconnecting
            }
        }
    }
}

public struct RealtimeCommandPayload: Codable, Hashable, Sendable {
    public let commandType: RealtimeCommandType
    public let anchorReference: RealtimeScriptBindingReference?
    public let documentID: ScriptID?
    public let speedBias: Double?
    public let highlightMode: RealtimeHighlightMode?
    public let markerNote: String?
    public let targetParticipantID: ParticipantID?
    public let revocationReason: RevocationReason?
    public let pipAction: RealtimePiPAction?
    public let smartFillAction: SmartFillAction?

    public init(
        commandType: RealtimeCommandType,
        anchorReference: RealtimeScriptBindingReference? = nil,
        documentID: ScriptID? = nil,
        speedBias: Double? = nil,
        highlightMode: RealtimeHighlightMode? = nil,
        markerNote: String? = nil,
        targetParticipantID: ParticipantID? = nil,
        revocationReason: RevocationReason? = nil,
        pipAction: RealtimePiPAction? = nil,
        smartFillAction: SmartFillAction? = nil
    ) {
        self.commandType = commandType
        self.anchorReference = anchorReference
        self.documentID = documentID
        self.speedBias = speedBias
        self.highlightMode = highlightMode
        self.markerNote = markerNote?.trimmingCharacters(in: .whitespacesAndNewlines)
        self.targetParticipantID = targetParticipantID
        self.revocationReason = revocationReason
        self.pipAction = pipAction
        self.smartFillAction = smartFillAction
    }
}

public struct RealtimeCommandEnvelope: Codable, Hashable, Sendable {
    public let protocolVersion: RealtimeProtocolVersion
    public let sessionID: SessionID
    public let commandID: CommandID
    public let issuedAt: Date
    public let issuedByParticipantID: ParticipantID
    public let participantGrantID: ParticipantGrantID?
    public let clientInstanceID: AppInstanceID
    public let expectedSnapshotVersion: SnapshotVersion?
    public let authorityEpochSeen: AuthorityEpoch
    public let freshUntil: Date
    public let clientSequence: Int
    public let roleAtEmission: RealtimeParticipantRole
    public let transportTraceID: String?
    public let payload: RealtimeCommandPayload

    public init(
        protocolVersion: RealtimeProtocolVersion = .v1,
        sessionID: SessionID,
        commandID: CommandID,
        issuedAt: Date,
        issuedByParticipantID: ParticipantID,
        participantGrantID: ParticipantGrantID? = nil,
        clientInstanceID: AppInstanceID,
        expectedSnapshotVersion: SnapshotVersion? = nil,
        authorityEpochSeen: AuthorityEpoch,
        freshUntil: Date,
        clientSequence: Int,
        roleAtEmission: RealtimeParticipantRole,
        transportTraceID: String? = nil,
        payload: RealtimeCommandPayload
    ) {
        self.protocolVersion = protocolVersion
        self.sessionID = sessionID
        self.commandID = commandID
        self.issuedAt = issuedAt
        self.issuedByParticipantID = issuedByParticipantID
        self.participantGrantID = participantGrantID
        self.clientInstanceID = clientInstanceID
        self.expectedSnapshotVersion = expectedSnapshotVersion
        self.authorityEpochSeen = authorityEpochSeen
        self.freshUntil = freshUntil
        self.clientSequence = clientSequence
        self.roleAtEmission = roleAtEmission
        self.transportTraceID = transportTraceID?.trimmingCharacters(in: .whitespacesAndNewlines)
        self.payload = payload
    }

    public var commandCategory: RealtimeCommandCategory {
        payload.commandType.category
    }

    public func isFresh(at date: Date) -> Bool {
        date <= freshUntil
    }
}

public struct CommandAcknowledgement: Codable, Hashable, Sendable {
    public let commandID: CommandID
    public let sessionID: SessionID
    public let participantID: ParticipantID
    public let ackState: CommandAcknowledgementState
    public let ackReasonCode: CommandAcknowledgementReasonCode?
    public let authorityEpoch: AuthorityEpoch
    public let snapshotVersionAfter: SnapshotVersion?
    public let ackTimestamp: Date
    public let supersedingCommandID: CommandID?

    public init(
        commandID: CommandID,
        sessionID: SessionID,
        participantID: ParticipantID,
        ackState: CommandAcknowledgementState,
        ackReasonCode: CommandAcknowledgementReasonCode? = nil,
        authorityEpoch: AuthorityEpoch,
        snapshotVersionAfter: SnapshotVersion? = nil,
        ackTimestamp: Date,
        supersedingCommandID: CommandID? = nil
    ) {
        self.commandID = commandID
        self.sessionID = sessionID
        self.participantID = participantID
        self.ackState = ackState
        self.ackReasonCode = ackReasonCode
        self.authorityEpoch = authorityEpoch
        self.snapshotVersionAfter = snapshotVersionAfter
        self.ackTimestamp = ackTimestamp
        self.supersedingCommandID = supersedingCommandID
    }
}

public struct AuthorityStatusSummary: Codable, Hashable, Sendable {
    public let authorityUserID: UserID
    public let authorityDeviceID: DeviceID
    public let effectiveState: RealtimeEffectiveSessionState
    public let captureContinuityProtected: Bool
    public let localApprovalRequiredForMutatingCommands: Bool

    public init(
        authorityUserID: UserID,
        authorityDeviceID: DeviceID,
        effectiveState: RealtimeEffectiveSessionState,
        captureContinuityProtected: Bool,
        localApprovalRequiredForMutatingCommands: Bool
    ) {
        self.authorityUserID = authorityUserID
        self.authorityDeviceID = authorityDeviceID
        self.effectiveState = effectiveState
        self.captureContinuityProtected = captureContinuityProtected
        self.localApprovalRequiredForMutatingCommands = localApprovalRequiredForMutatingCommands
    }
}

public struct RecordingStateSummary: Codable, Hashable, Sendable {
    public let state: RecordingState
    public let activeTakeID: TakeID?
    public let previewAvailable: Bool
    public let activeCameraAvailable: Bool
    public let recordedDurationSeconds: TimeInterval?

    public init(
        state: RecordingState,
        activeTakeID: TakeID? = nil,
        previewAvailable: Bool,
        activeCameraAvailable: Bool,
        recordedDurationSeconds: TimeInterval? = nil
    ) {
        self.state = state
        self.activeTakeID = activeTakeID
        self.previewAvailable = previewAvailable
        self.activeCameraAvailable = activeCameraAvailable
        self.recordedDurationSeconds = recordedDurationSeconds
    }
}

public struct TeleprompterStateSummary: Codable, Hashable, Sendable {
    public let isVisible: Bool
    public let trackingMode: RealtimeTrackingMode
    public let highlightMode: RealtimeHighlightMode
    public let speedBias: Double
    public let currentAnchor: RealtimeScriptBindingReference?
    public let selectedDocumentID: ScriptID?
    public let trackingConfidence: Double?

    public init(
        isVisible: Bool,
        trackingMode: RealtimeTrackingMode,
        highlightMode: RealtimeHighlightMode,
        speedBias: Double,
        currentAnchor: RealtimeScriptBindingReference? = nil,
        selectedDocumentID: ScriptID? = nil,
        trackingConfidence: Double? = nil
    ) {
        self.isVisible = isVisible
        self.trackingMode = trackingMode
        self.highlightMode = highlightMode
        self.speedBias = speedBias
        self.currentAnchor = currentAnchor
        self.selectedDocumentID = selectedDocumentID
        self.trackingConfidence = trackingConfidence
    }
}

public struct SessionSurfaceAvailability: Codable, Hashable, Sendable {
    public let previewAvailable: Bool
    public let teleprompterAvailable: Bool
    public let reviewAvailable: Bool
    public let pictureInPictureAvailable: Bool
    public let smartFillAvailable: Bool
    public let remoteAudioAvailable: Bool

    public init(
        previewAvailable: Bool,
        teleprompterAvailable: Bool,
        reviewAvailable: Bool,
        pictureInPictureAvailable: Bool,
        smartFillAvailable: Bool,
        remoteAudioAvailable: Bool
    ) {
        self.previewAvailable = previewAvailable
        self.teleprompterAvailable = teleprompterAvailable
        self.reviewAvailable = reviewAvailable
        self.pictureInPictureAvailable = pictureInPictureAvailable
        self.smartFillAvailable = smartFillAvailable
        self.remoteAudioAvailable = remoteAudioAvailable
    }
}

public struct PiPStateSummary: Codable, Hashable, Sendable {
    public let state: RealtimePiPState
    public let isVisible: Bool

    public init(state: RealtimePiPState, isVisible: Bool) {
        self.state = state
        self.isVisible = isVisible
    }
}

public struct SmartFillAvailabilitySummary: Codable, Hashable, Sendable {
    public let state: SmartFillAvailabilityState
    public let isAvailableLocally: Bool
    public let requiresOperatorApproval: Bool

    public init(
        state: SmartFillAvailabilityState,
        isAvailableLocally: Bool,
        requiresOperatorApproval: Bool
    ) {
        self.state = state
        self.isAvailableLocally = isAvailableLocally
        self.requiresOperatorApproval = requiresOperatorApproval
    }
}

public struct SessionSnapshot: Codable, Hashable, Sendable {
    public let protocolVersion: RealtimeProtocolVersion
    public let sessionID: SessionID
    public let snapshotVersion: SnapshotVersion
    public let generatedAt: Date
    public let authorityEpoch: AuthorityEpoch
    public let authorityDeviceID: DeviceID
    public let descriptor: LiveSessionDescriptor
    public let authorityStatus: AuthorityStatusSummary
    public let participantRoster: [ParticipantPresence]
    public let pendingJoinRequests: [SessionJoinRequest]
    public let connectionQuality: SessionConnectionQuality
    public let recordingState: RecordingStateSummary
    public let teleprompterState: TeleprompterStateSummary
    public let currentAnchor: RealtimeScriptBindingReference?
    public let selectedDocumentID: ScriptID?
    public let surfaceAvailability: SessionSurfaceAvailability
    public let pipState: PiPStateSummary
    public let smartFillAvailability: SmartFillAvailabilitySummary
    public let currentParticipantPermissions: Set<RealtimeParticipantPermission>

    public init(
        protocolVersion: RealtimeProtocolVersion = .v1,
        sessionID: SessionID,
        snapshotVersion: SnapshotVersion,
        generatedAt: Date,
        authorityEpoch: AuthorityEpoch,
        authorityDeviceID: DeviceID,
        descriptor: LiveSessionDescriptor,
        authorityStatus: AuthorityStatusSummary,
        participantRoster: [ParticipantPresence],
        pendingJoinRequests: [SessionJoinRequest] = [],
        connectionQuality: SessionConnectionQuality,
        recordingState: RecordingStateSummary,
        teleprompterState: TeleprompterStateSummary,
        currentAnchor: RealtimeScriptBindingReference? = nil,
        selectedDocumentID: ScriptID? = nil,
        surfaceAvailability: SessionSurfaceAvailability,
        pipState: PiPStateSummary,
        smartFillAvailability: SmartFillAvailabilitySummary,
        currentParticipantPermissions: Set<RealtimeParticipantPermission> = Set()
    ) {
        self.protocolVersion = protocolVersion
        self.sessionID = sessionID
        self.snapshotVersion = snapshotVersion
        self.generatedAt = generatedAt
        self.authorityEpoch = authorityEpoch
        self.authorityDeviceID = authorityDeviceID
        self.descriptor = descriptor
        self.authorityStatus = authorityStatus
        self.participantRoster = participantRoster
        self.pendingJoinRequests = pendingJoinRequests
        self.connectionQuality = connectionQuality
        self.recordingState = recordingState
        self.teleprompterState = teleprompterState
        self.currentAnchor = currentAnchor
        self.selectedDocumentID = selectedDocumentID
        self.surfaceAvailability = surfaceAvailability
        self.pipState = pipState
        self.smartFillAvailability = smartFillAvailability
        self.currentParticipantPermissions = currentParticipantPermissions
    }
}

public struct ReconnectGrant: Codable, Hashable, Sendable {
    public let reconnectGrantID: ReconnectGrantID
    public let sessionID: SessionID
    public let participantID: ParticipantID
    public let issuedAt: Date
    public let expiresAt: Date
    public let policy: ReconnectPolicy
    public let currentRecoveryState: ReconnectRecoveryState
    public let reapprovalRequired: Bool
    public let snapshotVersionAtGrant: SnapshotVersion?
    public let revocationReason: RevocationReason?

    public init(
        reconnectGrantID: ReconnectGrantID,
        sessionID: SessionID,
        participantID: ParticipantID,
        issuedAt: Date,
        expiresAt: Date,
        policy: ReconnectPolicy,
        currentRecoveryState: ReconnectRecoveryState,
        reapprovalRequired: Bool,
        snapshotVersionAtGrant: SnapshotVersion? = nil,
        revocationReason: RevocationReason? = nil
    ) {
        self.reconnectGrantID = reconnectGrantID
        self.sessionID = sessionID
        self.participantID = participantID
        self.issuedAt = issuedAt
        self.expiresAt = expiresAt
        self.policy = policy
        self.currentRecoveryState = currentRecoveryState
        self.reapprovalRequired = reapprovalRequired
        self.snapshotVersionAtGrant = snapshotVersionAtGrant
        self.revocationReason = revocationReason
    }

    public func reconnectAllowed(asOf date: Date = Date()) -> Bool {
        guard policy.reconnectAllowed else { return false }
        guard date <= expiresAt else { return false }

        switch currentRecoveryState {
        case .revoked:
            return !policy.reconnectSuppressedDuringRevocation
        case .ended:
            return !policy.reconnectSuppressedAfterSessionEnd
        case .reconnectExpired:
            return false
        default:
            return true
        }
    }
}
