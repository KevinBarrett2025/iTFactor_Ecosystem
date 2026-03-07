import Foundation

import STSDomain

public enum STSSecurityContractVersion: String, Codable, Sendable {
    case v1 = "1.0.0"
}

public enum STSTrustStateLevel: Int, Codable, Sendable, Hashable {
    case none = 0
    case low = 1
    case normal = 2
    case high = 3
    case critical = 4
}

public enum STSRevocationReason: String, Codable, Sendable, Hashable {
    case superseded = "superseded"
    case policyViolation = "policy_violation"
    case compromised = "compromised"
    case revokedByAdmin = "revoked_by_admin"
    case expiry = "expiry"
    case userRemoved = "user_removed"
    case unknown = "unknown"
}

public protocol STSTrustState: Codable, Hashable, Sendable {
    associatedtype SubjectID
    associatedtype SubjectType

    var subjectID: SubjectID { get }
    var accountID: AccountID { get }
    var stateLevel: STSTrustStateLevel { get }
    var revoked: Bool { get }
    var revocationReason: STSRevocationReason? { get }
    var updatedAt: Date { get }
}

public struct STSAccountTrustState: Codable, Hashable, Sendable {
    public let accountID: AccountID
    public let stateLevel: STSTrustStateLevel
    public let revoked: Bool
    public let revocationReason: STSRevocationReason?
    public let revokedAt: Date?
    public let updatedAt: Date

    public init(
        accountID: AccountID,
        stateLevel: STSTrustStateLevel,
        revoked: Bool = false,
        revocationReason: STSRevocationReason? = nil,
        revokedAt: Date? = nil,
        updatedAt: Date
    ) {
        self.accountID = accountID
        self.stateLevel = stateLevel
        self.revoked = revoked
        self.revocationReason = revocationReason
        self.revokedAt = revokedAt
        self.updatedAt = updatedAt
    }
}

public struct STSAppInstanceTrustState: Codable, Hashable, Sendable {
    public let appInstanceID: AppInstanceID
    public let accountID: AccountID
    public let stateLevel: STSTrustStateLevel
    public let attestation: STSAttestationVerificationResult?
    public let revoked: Bool
    public let revocationReason: STSRevocationReason?
    public let revokedAt: Date?
    public let updatedAt: Date

    public init(
        appInstanceID: AppInstanceID,
        accountID: AccountID,
        stateLevel: STSTrustStateLevel,
        attestation: STSAttestationVerificationResult? = nil,
        revoked: Bool = false,
        revocationReason: STSRevocationReason? = nil,
        revokedAt: Date? = nil,
        updatedAt: Date
    ) {
        self.appInstanceID = appInstanceID
        self.accountID = accountID
        self.stateLevel = stateLevel
        self.attestation = attestation
        self.revoked = revoked
        self.revocationReason = revocationReason
        self.revokedAt = revokedAt
        self.updatedAt = updatedAt
    }
}

public struct STSDeviceTrustState: Codable, Hashable, Sendable {
    public let deviceID: DeviceID
    public let accountID: AccountID
    public let stateLevel: STSTrustStateLevel
    public let attestation: STSAttestationVerificationResult?
    public let revoked: Bool
    public let revocationReason: STSRevocationReason?
    public let revokedAt: Date?
    public let updatedAt: Date

    public init(
        deviceID: DeviceID,
        accountID: AccountID,
        stateLevel: STSTrustStateLevel,
        attestation: STSAttestationVerificationResult? = nil,
        revoked: Bool = false,
        revocationReason: STSRevocationReason? = nil,
        revokedAt: Date? = nil,
        updatedAt: Date
    ) {
        self.deviceID = deviceID
        self.accountID = accountID
        self.stateLevel = stateLevel
        self.attestation = attestation
        self.revoked = revoked
        self.revocationReason = revocationReason
        self.revokedAt = revokedAt
        self.updatedAt = updatedAt
    }
}

public enum STSRoleTrustGroup: String, Codable, Sendable, Hashable {
    case owner = "owner"
    case coach = "coach"
    case sessionOperator = "operator"
    case attendee = "attendee"
    case support = "support"
    case observer = "observer"
}

public enum STSSessionPermission: String, Codable, Sendable, Hashable, CaseIterable {
    case observeSession = "observe_session"
    case requestControl = "request_control"
    case sendControlCommand = "send_control_command"
    case viewLiveReview = "view_live_review"
    case manageParticipants = "manage_participants"
    case editSessionMetadata = "edit_session_metadata"
    case revokeParticipants = "revoke_participants"
}

public enum STSSessionTrustGrantStatus: String, Codable, Sendable, Hashable {
    case pending = "pending"
    case active = "active"
    case suspended = "suspended"
    case revoked = "revoked"
    case expired = "expired"
}

public struct STSRoleTrust: Codable, Hashable, Sendable {
    public let role: STSRoleTrustGroup
    public let permissions: Set<STSSessionPermission>

    public init(role: STSRoleTrustGroup, permissions: Set<STSSessionPermission>) {
        self.role = role
        self.permissions = permissions
    }

    public static func operatorPermissions() -> Set<STSSessionPermission> {
        Set([
            .observeSession,
            .requestControl,
            .sendControlCommand,
            .viewLiveReview,
        ])
    }

    public static func ownerPermissions() -> Set<STSSessionPermission> {
        Set(STSSessionPermission.allCases)
    }

    public static let observerPermissions: Set<STSSessionPermission> = [
        .observeSession,
        .viewLiveReview,
    ]
}

public struct STSSessionTrustGrant: Codable, Hashable, Sendable {
    public let sessionID: SessionID
    public let accountID: AccountID
    public let deviceID: DeviceID?
    public let appInstanceID: AppInstanceID?
    public let grantorAccountID: AccountID
    public let role: STSRoleTrust
    public let status: STSSessionTrustGrantStatus
    public let issuedAt: Date
    public let expiresAt: Date?
    public let revokedAt: Date?
    public let revocationReason: STSRevocationReason?
    public let scopeSession: Bool
    public let scopeProjectIDs: Set<ProjectID>

    public init(
        sessionID: SessionID,
        accountID: AccountID,
        deviceID: DeviceID? = nil,
        appInstanceID: AppInstanceID? = nil,
        grantorAccountID: AccountID,
        role: STSRoleTrust,
        status: STSSessionTrustGrantStatus,
        issuedAt: Date,
        expiresAt: Date? = nil,
        revokedAt: Date? = nil,
        revocationReason: STSRevocationReason? = nil,
        scopeSession: Bool = true,
        scopeProjectIDs: Set<ProjectID> = Set()
    ) {
        self.sessionID = sessionID
        self.accountID = accountID
        self.deviceID = deviceID
        self.appInstanceID = appInstanceID
        self.grantorAccountID = grantorAccountID
        self.role = role
        self.status = status
        self.issuedAt = issuedAt
        self.expiresAt = expiresAt
        self.revokedAt = revokedAt
        self.revocationReason = revocationReason
        self.scopeSession = scopeSession
        self.scopeProjectIDs = scopeProjectIDs
    }

    public var isActive: Bool {
        guard status == .active else { return false }
        guard let expiresAt else { return true }
        return expiresAt > Date()
    }

    public var scopeProjectIsBound: Bool {
        !scopeProjectIDs.isEmpty
    }
}

public struct STSLocalAuthenticationPolicy: Codable, Hashable, Sendable {
    public let requiredContexts: Set<STSLocalAuthenticationContext>
    public let requiresPasscodeOnFailure: Bool

    public init(requiredContexts: Set<STSLocalAuthenticationContext>, requiresPasscodeOnFailure: Bool = true) {
        self.requiredContexts = requiredContexts
        self.requiresPasscodeOnFailure = requiresPasscodeOnFailure
    }
}

public enum STSLocalAuthenticationContext: String, Codable, Sendable, Hashable {
    case appLaunch = "app_launch"
    case sessionControl = "session_control"
    case adminAction = "admin_action"
    case grantSensitivePermission = "grant_sensitive_permission"
}

public enum STSAttestationType: String, Codable, Sendable, Hashable {
    case appAttest = "app_attest"
    case deviceCheck = "device_check"
    case platformSigned = "platform_signed"
    case unknown = "unknown"
}

public struct STSAttestationEvidence: Codable, Hashable, Sendable {
    public let attestationType: STSAttestationType
    public let issuedAt: Date
    public let rawPayload: Data
    public let clientDataHash: Data?
    public let metadata: [String: String]

    public init(
        attestationType: STSAttestationType,
        issuedAt: Date,
        rawPayload: Data,
        clientDataHash: Data? = nil,
        metadata: [String: String] = [:]
    ) {
        self.attestationType = attestationType
        self.issuedAt = issuedAt
        self.rawPayload = rawPayload
        self.clientDataHash = clientDataHash
        self.metadata = metadata
    }
}

public struct STSAttestationVerificationResult: Codable, Hashable, Sendable {
    public let isTrusted: Bool
    public let evidence: STSAttestationEvidence?
    public let verifiedAt: Date?
    public let reason: String?

    public init(
        isTrusted: Bool,
        evidence: STSAttestationEvidence? = nil,
        verifiedAt: Date? = nil,
        reason: String? = nil
    ) {
        self.isTrusted = isTrusted
        self.evidence = evidence
        self.verifiedAt = verifiedAt
        self.reason = reason
    }
}
