import Foundation

public enum STSCloudContractVersion: String, Codable, Sendable {
    case v1 = "1.0.0"
}

public enum CloudDescriptorValidationError: Error, Equatable {
    case emptyValue
}

public protocol CloudStringIdentifier: Codable, Hashable, Sendable, CustomStringConvertible {
    var rawValue: String { get }
    init(rawValue: String) throws
}

public extension CloudStringIdentifier {
    var description: String {
        rawValue
    }
}

private func normalizeCloudString(_ rawValue: String) throws -> String {
    let normalized = rawValue.trimmingCharacters(in: .whitespacesAndNewlines)

    if normalized.isEmpty {
        throw CloudDescriptorValidationError.emptyValue
    }

    return normalized
}

public struct CloudContainerIdentifier: CloudStringIdentifier {
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try normalizeCloudString(rawValue).lowercased()
    }
}

public struct CloudZoneName: CloudStringIdentifier {
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try normalizeCloudString(rawValue)
    }
}

public struct CloudRecordNamespace: CloudStringIdentifier {
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try normalizeCloudString(rawValue).lowercased()
    }
}

public enum CloudDeploymentEnvironment: String, Codable, Sendable, Hashable {
    case development = "development"
    case production = "production"
}

public enum CloudMetadataUsagePolicy: String, Codable, Sendable, Hashable {
    case metadataMirror = "metadata_mirror"
    case collaborationArtifacts = "collaboration_artifacts"
    case recoveryLedger = "recovery_ledger"
    case realtimeProhibited = "realtime_prohibited"
}

public enum CloudDatabaseScope: String, Codable, Sendable, Hashable, CaseIterable {
    case `private` = "private"
    case shared = "shared"
    case `public` = "public"

    public var userVisible: Bool {
        self != .private
    }
}

public enum CloudRecordFamily: String, Codable, Sendable, Hashable, CaseIterable {
    case accountProfile = "account_profile"
    case trustSnapshot = "trust_snapshot"
    case projectMetadata = "project_metadata"
    case takeMetadata = "take_metadata"
    case scriptDocument = "script_document"
    case assetManifest = "asset_manifest"
    case sharedReview = "shared_review"
    case recoveryLedger = "recovery_ledger"

    public var defaultDatabaseScope: CloudDatabaseScope {
        switch self {
        case .sharedReview:
            return .shared
        case .accountProfile,
             .trustSnapshot,
             .projectMetadata,
             .takeMetadata,
             .scriptDocument,
             .assetManifest,
             .recoveryLedger:
            return .private
        }
    }

    public var defaultNamespace: String {
        switch self {
        case .accountProfile:
            return "account"
        case .trustSnapshot:
            return "security"
        case .projectMetadata, .takeMetadata, .assetManifest:
            return "project"
        case .scriptDocument:
            return "script"
        case .sharedReview:
            return "review"
        case .recoveryLedger:
            return "recovery"
        }
    }
}

public struct CloudContainerDescriptor: Codable, Hashable, Sendable {
    public let identifier: CloudContainerIdentifier
    public let environment: CloudDeploymentEnvironment
    public let usagePolicy: CloudMetadataUsagePolicy
    public let supportedScopes: Set<CloudDatabaseScope>
    public let supportedFamilies: Set<CloudRecordFamily>
    public let metadataVersion: STSCloudContractVersion

    public init(
        identifier: CloudContainerIdentifier,
        environment: CloudDeploymentEnvironment,
        usagePolicy: CloudMetadataUsagePolicy,
        supportedScopes: Set<CloudDatabaseScope> = Set(CloudDatabaseScope.allCases),
        supportedFamilies: Set<CloudRecordFamily> = Set(CloudRecordFamily.allCases),
        metadataVersion: STSCloudContractVersion = .v1
    ) {
        self.identifier = identifier
        self.environment = environment
        self.usagePolicy = usagePolicy
        self.supportedScopes = supportedScopes
        self.supportedFamilies = supportedFamilies
        self.metadataVersion = metadataVersion
    }

    public func supports(_ family: CloudRecordFamily, in scope: CloudDatabaseScope) -> Bool {
        supportedFamilies.contains(family) && supportedScopes.contains(scope)
    }
}

public struct CloudZoneDescriptor: Codable, Hashable, Sendable {
    public let containerIdentifier: CloudContainerIdentifier
    public let databaseScope: CloudDatabaseScope
    public let recordFamily: CloudRecordFamily
    public let namespace: CloudRecordNamespace
    public let zoneName: CloudZoneName
    public let retainsHistoricalChanges: Bool
    public let participatesInSharedReview: Bool

    public init(
        containerIdentifier: CloudContainerIdentifier,
        databaseScope: CloudDatabaseScope,
        recordFamily: CloudRecordFamily,
        namespace: CloudRecordNamespace,
        zoneName: CloudZoneName,
        retainsHistoricalChanges: Bool = true,
        participatesInSharedReview: Bool = false
    ) {
        self.containerIdentifier = containerIdentifier
        self.databaseScope = databaseScope
        self.recordFamily = recordFamily
        self.namespace = namespace
        self.zoneName = zoneName
        self.retainsHistoricalChanges = retainsHistoricalChanges
        self.participatesInSharedReview = participatesInSharedReview
    }

    public var qualifiedName: String {
        [
            containerIdentifier.rawValue,
            databaseScope.rawValue,
            namespace.rawValue,
            zoneName.rawValue,
        ].joined(separator: "/")
    }
}

public enum CloudSyncPhase: String, Codable, Sendable, Hashable {
    case bootstrap = "bootstrap"
    case incremental = "incremental"
    case recovery = "recovery"
}

public struct CloudSyncCursor: Codable, Hashable, Sendable {
    public let containerIdentifier: CloudContainerIdentifier
    public let databaseScope: CloudDatabaseScope
    public let recordFamily: CloudRecordFamily
    public let zoneName: CloudZoneName
    public let changeToken: String?
    public let generation: Int
    public let phase: CloudSyncPhase
    public let lastSyncedAt: Date?
    public let metadataVersion: STSCloudContractVersion

    public init(
        containerIdentifier: CloudContainerIdentifier,
        databaseScope: CloudDatabaseScope,
        recordFamily: CloudRecordFamily,
        zoneName: CloudZoneName,
        changeToken: String? = nil,
        generation: Int = 0,
        phase: CloudSyncPhase = .bootstrap,
        lastSyncedAt: Date? = nil,
        metadataVersion: STSCloudContractVersion = .v1
    ) {
        self.containerIdentifier = containerIdentifier
        self.databaseScope = databaseScope
        self.recordFamily = recordFamily
        self.zoneName = zoneName
        self.changeToken = changeToken?.trimmingCharacters(in: .whitespacesAndNewlines)
        self.generation = generation
        self.phase = phase
        self.lastSyncedAt = lastSyncedAt
        self.metadataVersion = metadataVersion
    }

    public var requiresBootstrap: Bool {
        changeToken == nil || changeToken?.isEmpty == true || phase == .bootstrap
    }
}

public enum CloudAccountAvailability: String, Codable, Sendable, Hashable {
    case available = "available"
    case noAccount = "no_account"
    case restricted = "restricted"
    case temporarilyUnavailable = "temporarily_unavailable"
    case unknown = "unknown"
}

public struct CloudAccountStatus: Codable, Hashable, Sendable {
    public let containerIdentifier: CloudContainerIdentifier
    public let availability: CloudAccountAvailability
    public let canSyncMetadata: Bool
    public let canAccessSharedDatabase: Bool
    public let requiresUserAction: Bool
    public let evaluatedAt: Date
    public let usagePolicy: CloudMetadataUsagePolicy

    public init(
        containerIdentifier: CloudContainerIdentifier,
        availability: CloudAccountAvailability,
        canSyncMetadata: Bool,
        canAccessSharedDatabase: Bool,
        requiresUserAction: Bool,
        evaluatedAt: Date,
        usagePolicy: CloudMetadataUsagePolicy
    ) {
        self.containerIdentifier = containerIdentifier
        self.availability = availability
        self.canSyncMetadata = canSyncMetadata
        self.canAccessSharedDatabase = canAccessSharedDatabase
        self.requiresUserAction = requiresUserAction
        self.evaluatedAt = evaluatedAt
        self.usagePolicy = usagePolicy
    }

    public var isReadyForMetadataSync: Bool {
        availability == .available && canSyncMetadata && !requiresUserAction
    }
}
