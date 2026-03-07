import Foundation

import STSDomain

public enum STSPersistenceContractVersion: String, Codable, Sendable {
    case v1 = "1.0.0"
}

public struct STSSQLiteSchemaVersion: Codable, Hashable, Sendable, Comparable, CustomStringConvertible {
    public let major: Int
    public let minor: Int
    public let patch: Int

    public init(major: Int, minor: Int = 0, patch: Int = 0) {
        self.major = major
        self.minor = minor
        self.patch = patch
    }

    public static func < (lhs: STSSQLiteSchemaVersion, rhs: STSSQLiteSchemaVersion) -> Bool {
        (lhs.major, lhs.minor, lhs.patch) < (rhs.major, rhs.minor, rhs.patch)
    }

    public var description: String {
        "\(major).\(minor).\(patch)"
    }
}

public enum STSPersistenceStoreKind: String, Codable, Sendable, Hashable {
    case sqlite = "sqlite"
    case fileAssetCatalog = "file_asset_catalog"
    case archive = "archive"
    case repairQuarantine = "repair_quarantine"
}

public enum STSPersistenceScope: String, Codable, Sendable, Hashable {
    case system = "system"
    case account = "account"
    case project = "project"
    case session = "session"
    case take = "take"
    case script = "script"
}

public struct STSPersistenceStoreDescriptor: Codable, Hashable, Sendable {
    public let storeKind: STSPersistenceStoreKind
    public let scope: STSPersistenceScope
    public let accountID: AccountID?
    public let projectID: ProjectID?
    public let sessionID: SessionID?
    public let takeID: TakeID?
    public let scriptID: ScriptID?
    public let schemaVersion: STSSQLiteSchemaVersion
    public let createdAt: Date

    public init(
        storeKind: STSPersistenceStoreKind,
        scope: STSPersistenceScope,
        accountID: AccountID? = nil,
        projectID: ProjectID? = nil,
        sessionID: SessionID? = nil,
        takeID: TakeID? = nil,
        scriptID: ScriptID? = nil,
        schemaVersion: STSSQLiteSchemaVersion,
        createdAt: Date
    ) {
        self.storeKind = storeKind
        self.scope = scope
        self.accountID = accountID
        self.projectID = projectID
        self.sessionID = sessionID
        self.takeID = takeID
        self.scriptID = scriptID
        self.schemaVersion = schemaVersion
        self.createdAt = createdAt
    }
}

public enum STSRelativePathError: Error, Equatable {
    case empty
    case absolutePath
    case parentTraversal
}

public struct STSRelativePath: Codable, Hashable, Sendable, CustomStringConvertible {
    public let rawValue: String

    public init(_ rawValue: String) throws {
        let trimmed = rawValue.trimmingCharacters(in: .whitespacesAndNewlines)

        if trimmed.isEmpty {
            throw STSRelativePathError.empty
        }

        if trimmed.hasPrefix("/") {
            throw STSRelativePathError.absolutePath
        }

        let components = trimmed.split(separator: "/").filter { $0 != "." }

        if components.contains("..") {
            throw STSRelativePathError.parentTraversal
        }

        if components.isEmpty {
            throw STSRelativePathError.empty
        }

        self.rawValue = components.map(String.init).joined(separator: "/")
    }

    public var description: String {
        rawValue
    }
}

public enum STSFileIntegrityAlgorithm: String, Codable, Sendable, Hashable {
    case sha256 = "sha256"
    case xxHash64 = "xxhash64"
}

public struct STSFileIntegrityDigest: Codable, Hashable, Sendable {
    public let algorithm: STSFileIntegrityAlgorithm
    public let value: String

    public init(algorithm: STSFileIntegrityAlgorithm, value: String) {
        self.algorithm = algorithm
        self.value = value.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    }
}

public enum STSFileReferenceKind: String, Codable, Sendable, Hashable {
    case captureAsset = "capture_asset"
    case proxyAsset = "proxy_asset"
    case waveform = "waveform"
    case transcript = "transcript"
    case export = "export"
    case archive = "archive"
    case diagnostics = "diagnostics"
}

public struct STSFileReference: Codable, Hashable, Sendable {
    public let path: STSRelativePath
    public let kind: STSFileReferenceKind
    public let scope: STSPersistenceScope
    public let projectID: ProjectID?
    public let sessionID: SessionID?
    public let takeID: TakeID?
    public let scriptID: ScriptID?
    public let contentType: String
    public let byteCount: Int64?
    public let digest: STSFileIntegrityDigest?

    public init(
        path: STSRelativePath,
        kind: STSFileReferenceKind,
        scope: STSPersistenceScope,
        projectID: ProjectID? = nil,
        sessionID: SessionID? = nil,
        takeID: TakeID? = nil,
        scriptID: ScriptID? = nil,
        contentType: String,
        byteCount: Int64? = nil,
        digest: STSFileIntegrityDigest? = nil
    ) {
        self.path = path
        self.kind = kind
        self.scope = scope
        self.projectID = projectID
        self.sessionID = sessionID
        self.takeID = takeID
        self.scriptID = scriptID
        self.contentType = contentType
        self.byteCount = byteCount
        self.digest = digest
    }
}

public enum STSAssetManifestEntryStatus: String, Codable, Sendable, Hashable {
    case pending = "pending"
    case materialized = "materialized"
    case missing = "missing"
    case quarantined = "quarantined"
    case archived = "archived"
}

public struct STSAssetManifestEntry: Codable, Hashable, Sendable {
    public let logicalName: String
    public let fileReference: STSFileReference
    public let status: STSAssetManifestEntryStatus
    public let lastValidatedAt: Date?

    public init(
        logicalName: String,
        fileReference: STSFileReference,
        status: STSAssetManifestEntryStatus,
        lastValidatedAt: Date? = nil
    ) {
        self.logicalName = logicalName
        self.fileReference = fileReference
        self.status = status
        self.lastValidatedAt = lastValidatedAt
    }
}

public struct STSAssetManifest: Codable, Hashable, Sendable {
    public let projectID: ProjectID
    public let schemaVersion: STSSQLiteSchemaVersion
    public let generatedAt: Date
    public let entries: [STSAssetManifestEntry]

    public init(
        projectID: ProjectID,
        schemaVersion: STSSQLiteSchemaVersion,
        generatedAt: Date,
        entries: [STSAssetManifestEntry]
    ) {
        self.projectID = projectID
        self.schemaVersion = schemaVersion
        self.generatedAt = generatedAt
        self.entries = entries
    }

    public var missingEntries: [STSAssetManifestEntry] {
        entries.filter { $0.status == .missing }
    }
}

public enum STSPersistenceMigrationStage: String, Codable, Sendable, Hashable {
    case bootstrap = "bootstrap"
    case additive = "additive"
    case backfill = "backfill"
    case repair = "repair"
}

public struct STSPersistenceMigrationStep: Codable, Hashable, Sendable {
    public let identifier: String
    public let sourceVersion: STSSQLiteSchemaVersion
    public let targetVersion: STSSQLiteSchemaVersion
    public let stage: STSPersistenceMigrationStage
    public let requiresExclusiveAccess: Bool
    public let preservesFileReferences: Bool

    public init(
        identifier: String,
        sourceVersion: STSSQLiteSchemaVersion,
        targetVersion: STSSQLiteSchemaVersion,
        stage: STSPersistenceMigrationStage,
        requiresExclusiveAccess: Bool = true,
        preservesFileReferences: Bool = true
    ) {
        self.identifier = identifier
        self.sourceVersion = sourceVersion
        self.targetVersion = targetVersion
        self.stage = stage
        self.requiresExclusiveAccess = requiresExclusiveAccess
        self.preservesFileReferences = preservesFileReferences
    }
}

public struct STSPersistenceMigrationPlan: Codable, Hashable, Sendable {
    public let store: STSPersistenceStoreDescriptor
    public let steps: [STSPersistenceMigrationStep]

    public init(store: STSPersistenceStoreDescriptor, steps: [STSPersistenceMigrationStep]) {
        self.store = store
        self.steps = steps
    }

    public var targetVersion: STSSQLiteSchemaVersion {
        steps.last?.targetVersion ?? store.schemaVersion
    }

    public var requiresExclusiveAccess: Bool {
        steps.contains { $0.requiresExclusiveAccess }
    }
}

public enum STSTransactionIsolationLevel: String, Codable, Sendable, Hashable {
    case readCommitted = "read_committed"
    case repeatableRead = "repeatable_read"
    case serializable = "serializable"
}

public enum STSTransactionDurability: String, Codable, Sendable, Hashable {
    case bestEffort = "best_effort"
    case durable = "durable"
    case fsyncRequired = "fsync_required"
}

public enum STSTransactionBoundary: String, Codable, Sendable, Hashable {
    case singleRecord = "single_record"
    case aggregate = "aggregate"
    case manifestWrite = "manifest_write"
    case migration = "migration"
}

public struct STSLocalTransactionPolicy: Codable, Hashable, Sendable {
    public let isolationLevel: STSTransactionIsolationLevel
    public let durability: STSTransactionDurability
    public let boundary: STSTransactionBoundary
    public let requiresRollbackOnFailure: Bool
    public let allowsReadOnlyFallback: Bool

    public init(
        isolationLevel: STSTransactionIsolationLevel,
        durability: STSTransactionDurability,
        boundary: STSTransactionBoundary,
        requiresRollbackOnFailure: Bool = true,
        allowsReadOnlyFallback: Bool = false
    ) {
        self.isolationLevel = isolationLevel
        self.durability = durability
        self.boundary = boundary
        self.requiresRollbackOnFailure = requiresRollbackOnFailure
        self.allowsReadOnlyFallback = allowsReadOnlyFallback
    }
}

public enum STSPersistenceHealthStatus: String, Codable, Sendable, Hashable {
    case healthy = "healthy"
    case degraded = "degraded"
    case readOnly = "read_only"
    case recoveryRequired = "recovery_required"
    case unrecoverable = "unrecoverable"
}

public enum STSPersistenceRecoveryDisposition: String, Codable, Sendable, Hashable {
    case none = "none"
    case retryRead = "retry_read"
    case rebuildIndexes = "rebuild_indexes"
    case restoreFromManifest = "restore_from_manifest"
    case quarantineCorruption = "quarantine_corruption"
    case operatorIntervention = "operator_intervention"
}

public struct STSPersistenceRecoveryPolicy: Codable, Hashable, Sendable {
    public let healthStatus: STSPersistenceHealthStatus
    public let disposition: STSPersistenceRecoveryDisposition
    public let preservesLocalTruth: Bool
    public let allowsReadOnlyAccess: Bool

    public init(
        healthStatus: STSPersistenceHealthStatus,
        disposition: STSPersistenceRecoveryDisposition,
        preservesLocalTruth: Bool = true,
        allowsReadOnlyAccess: Bool = false
    ) {
        self.healthStatus = healthStatus
        self.disposition = disposition
        self.preservesLocalTruth = preservesLocalTruth
        self.allowsReadOnlyAccess = allowsReadOnlyAccess
    }
}
