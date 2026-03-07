import Foundation

import STSDomain
import STSPersistence

public enum STSPlatformAdaptersContractVersion: String, Codable, Sendable {
    case v1 = "1.0.0"
}

public enum PlatformAdapterContractValidationError: Error, Equatable {
    case emptyValue(label: String)
    case invalidAppGroupIdentifier(String)
    case invalidPositiveDouble(label: String, value: Double)
    case negativeInteger(label: String, value: Int)
    case negativeInt64(label: String, value: Int64)
    case missingAssociatedValue(label: String)
    case invalidAssociatedValue(label: String)
    case emptyMediaKindSet
    case emptyAuthorizationStatusSet(capability: PlatformAccessCapability)
    case orphanTransferResult
    case completedTransferMissingArtifact
    case emptyBookmarkData
}

public protocol PlatformAdapterIdentifier: Codable, Hashable, Sendable {
    static var namespace: STSIdentifierNamespace { get }
    var rawValue: String { get }
    init(rawValue: String) throws
}

public extension PlatformAdapterIdentifier {
    init(_ rawValue: String) throws {
        try self.init(rawValue: rawValue)
    }
}

public struct PlatformImportRequestID: PlatformAdapterIdentifier {
    public static let namespace = STSIdentifierNamespace("platform-import-request")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct PlatformExportRequestID: PlatformAdapterIdentifier {
    public static let namespace = STSIdentifierNamespace("platform-export-request")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct SecurityScopedBookmarkID: PlatformAdapterIdentifier {
    public static let namespace = STSIdentifierNamespace("platform-bookmark")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct AppGroupManifestID: PlatformAdapterIdentifier {
    public static let namespace = STSIdentifierNamespace("platform-app-group-manifest")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct PlatformTransferID: PlatformAdapterIdentifier {
    public static let namespace = STSIdentifierNamespace("platform-transfer")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct PlatformDiagnosticID: PlatformAdapterIdentifier {
    public static let namespace = STSIdentifierNamespace("platform-diagnostic")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public enum PlatformAdapterMediaKind: String, Codable, Sendable, Hashable, CaseIterable {
    case video = "video"
    case audio = "audio"
    case image = "image"
    case document = "document"
    case mixed = "mixed"
}

public enum PlatformMediaImportSourceKind: String, Codable, Sendable, Hashable, CaseIterable {
    case photoLibrary = "photo_library"
    case filesApp = "files_app"
    case shareSheet = "share_sheet"
    case appGroupManifest = "app_group_manifest"
    case localSandbox = "local_sandbox"
}

public enum PlatformMediaExportDestinationKind: String, Codable, Sendable, Hashable, CaseIterable {
    case photoLibrary = "photo_library"
    case filesApp = "files_app"
    case shareSheet = "share_sheet"
    case appGroupManifest = "app_group_manifest"
    case localSandbox = "local_sandbox"
}

public enum PhotosAssetRepresentation: String, Codable, Sendable, Hashable, CaseIterable {
    case original = "original"
    case current = "current"
    case compatible = "compatible"
}

public struct PhotosAssetBridgeRef: Codable, Hashable, Sendable {
    public let localIdentifier: String
    public let mediaKind: PlatformAdapterMediaKind
    public let preferredRepresentation: PhotosAssetRepresentation
    public let sourceFilename: String?
    public let isLocallyAvailable: Bool
    public let createdAt: Date?

    public init(
        localIdentifier: String,
        mediaKind: PlatformAdapterMediaKind,
        preferredRepresentation: PhotosAssetRepresentation,
        sourceFilename: String? = nil,
        isLocallyAvailable: Bool,
        createdAt: Date? = nil
    ) throws {
        self.localIdentifier = try normalizedNonEmpty(localIdentifier, label: "photos_local_identifier")
        self.mediaKind = mediaKind
        self.preferredRepresentation = preferredRepresentation
        self.sourceFilename = try normalizedOptionalNonEmpty(sourceFilename, label: "photos_source_filename")
        self.isLocallyAvailable = isLocallyAvailable
        self.createdAt = createdAt
    }
}

public enum SecurityScopedBookmarkScope: String, Codable, Sendable, Hashable, CaseIterable {
    case readOnlyFile = "read_only_file"
    case readWriteFile = "read_write_file"
    case readOnlyDirectory = "read_only_directory"
    case readWriteDirectory = "read_write_directory"
}

public struct SecurityScopedBookmarkRef: Codable, Hashable, Sendable {
    public let bookmarkID: SecurityScopedBookmarkID
    public let scope: SecurityScopedBookmarkScope
    public let bookmarkData: Data
    public let displayName: String
    public let contentType: String
    public let allowsWriteAccess: Bool
    public let stale: Bool
    public let sourceFileReference: STSFileReference?
    public let createdAt: Date
    public let lastResolvedAt: Date?

    public init(
        bookmarkID: SecurityScopedBookmarkID,
        scope: SecurityScopedBookmarkScope,
        bookmarkData: Data,
        displayName: String,
        contentType: String,
        allowsWriteAccess: Bool,
        stale: Bool = false,
        sourceFileReference: STSFileReference? = nil,
        createdAt: Date,
        lastResolvedAt: Date? = nil
    ) throws {
        guard !bookmarkData.isEmpty else {
            throw PlatformAdapterContractValidationError.emptyBookmarkData
        }

        self.bookmarkID = bookmarkID
        self.scope = scope
        self.bookmarkData = bookmarkData
        self.displayName = try normalizedNonEmpty(displayName, label: "bookmark_display_name")
        self.contentType = try normalizedNonEmpty(contentType, label: "bookmark_content_type")
        self.allowsWriteAccess = allowsWriteAccess
        self.stale = stale
        self.sourceFileReference = sourceFileReference
        self.createdAt = createdAt
        self.lastResolvedAt = lastResolvedAt
    }
}

public enum AppGroupManifestPayloadKind: String, Codable, Sendable, Hashable, CaseIterable {
    case shareExtensionInbox = "share_extension_inbox"
    case tempHandoffManifest = "temp_handoff_manifest"
    case importContract = "import_contract"
    case exportContract = "export_contract"
    case sharedCache = "shared_cache"
}

public struct AppGroupManifestRef: Codable, Hashable, Sendable {
    public let manifestID: AppGroupManifestID
    public let appGroupIdentifier: String
    public let manifestPath: STSRelativePath
    public let payloadKind: AppGroupManifestPayloadKind
    public let contentType: String
    public let producingBundleIdentifier: String
    public let projectID: ProjectID?
    public let takeID: TakeID?
    public let createdAt: Date

    public init(
        manifestID: AppGroupManifestID,
        appGroupIdentifier: String,
        manifestPath: STSRelativePath,
        payloadKind: AppGroupManifestPayloadKind,
        contentType: String,
        producingBundleIdentifier: String,
        projectID: ProjectID? = nil,
        takeID: TakeID? = nil,
        createdAt: Date
    ) throws {
        self.manifestID = manifestID
        self.appGroupIdentifier = try validatedAppGroupIdentifier(appGroupIdentifier)
        self.manifestPath = manifestPath
        self.payloadKind = payloadKind
        self.contentType = try normalizedNonEmpty(contentType, label: "manifest_content_type")
        self.producingBundleIdentifier = try normalizedNonEmpty(
            producingBundleIdentifier,
            label: "producing_bundle_identifier"
        )
        self.projectID = projectID
        self.takeID = takeID
        self.createdAt = createdAt
    }
}

public struct PlatformMediaImportSource: Codable, Hashable, Sendable {
    public let kind: PlatformMediaImportSourceKind
    public let photosAsset: PhotosAssetBridgeRef?
    public let securityScopedBookmark: SecurityScopedBookmarkRef?
    public let appGroupManifest: AppGroupManifestRef?
    public let localFileReference: STSFileReference?
    public let shareOriginBundleIdentifier: String?

    public init(
        kind: PlatformMediaImportSourceKind,
        photosAsset: PhotosAssetBridgeRef? = nil,
        securityScopedBookmark: SecurityScopedBookmarkRef? = nil,
        appGroupManifest: AppGroupManifestRef? = nil,
        localFileReference: STSFileReference? = nil,
        shareOriginBundleIdentifier: String? = nil
    ) throws {
        self.kind = kind
        self.photosAsset = photosAsset
        self.securityScopedBookmark = securityScopedBookmark
        self.appGroupManifest = appGroupManifest
        self.localFileReference = localFileReference
        self.shareOriginBundleIdentifier = try normalizedOptionalNonEmpty(
            shareOriginBundleIdentifier,
            label: "share_origin_bundle_identifier"
        )

        switch kind {
        case .photoLibrary:
            guard photosAsset != nil else {
                throw PlatformAdapterContractValidationError.missingAssociatedValue(label: "photos_asset")
            }
            guard securityScopedBookmark == nil, appGroupManifest == nil, localFileReference == nil,
                  self.shareOriginBundleIdentifier == nil else {
                throw PlatformAdapterContractValidationError.invalidAssociatedValue(label: "photo_library_source")
            }
        case .filesApp:
            guard securityScopedBookmark != nil else {
                throw PlatformAdapterContractValidationError.missingAssociatedValue(label: "security_scoped_bookmark")
            }
            guard photosAsset == nil, appGroupManifest == nil, localFileReference == nil,
                  self.shareOriginBundleIdentifier == nil else {
                throw PlatformAdapterContractValidationError.invalidAssociatedValue(label: "files_app_source")
            }
        case .shareSheet:
            guard self.shareOriginBundleIdentifier != nil else {
                throw PlatformAdapterContractValidationError.missingAssociatedValue(label: "share_origin_bundle_identifier")
            }

            guard securityScopedBookmark != nil || appGroupManifest != nil || localFileReference != nil else {
                throw PlatformAdapterContractValidationError.invalidAssociatedValue(
                    label: "share_sheet_source_payload"
                )
            }
        case .appGroupManifest:
            guard appGroupManifest != nil else {
                throw PlatformAdapterContractValidationError.missingAssociatedValue(label: "app_group_manifest")
            }
            guard photosAsset == nil, securityScopedBookmark == nil, localFileReference == nil,
                  self.shareOriginBundleIdentifier == nil else {
                throw PlatformAdapterContractValidationError.invalidAssociatedValue(label: "app_group_manifest_source")
            }
        case .localSandbox:
            guard localFileReference != nil else {
                throw PlatformAdapterContractValidationError.missingAssociatedValue(label: "local_file_reference")
            }
            guard photosAsset == nil, securityScopedBookmark == nil, appGroupManifest == nil,
                  self.shareOriginBundleIdentifier == nil else {
                throw PlatformAdapterContractValidationError.invalidAssociatedValue(label: "local_sandbox_source")
            }
        }
    }
}

public struct PlatformMediaExportDestination: Codable, Hashable, Sendable {
    public let kind: PlatformMediaExportDestinationKind
    public let photosAlbumIdentifier: String?
    public let securityScopedBookmark: SecurityScopedBookmarkRef?
    public let appGroupManifest: AppGroupManifestRef?
    public let localRelativePath: STSRelativePath?
    public let shareDestinationLabel: String?

    public init(
        kind: PlatformMediaExportDestinationKind,
        photosAlbumIdentifier: String? = nil,
        securityScopedBookmark: SecurityScopedBookmarkRef? = nil,
        appGroupManifest: AppGroupManifestRef? = nil,
        localRelativePath: STSRelativePath? = nil,
        shareDestinationLabel: String? = nil
    ) throws {
        self.kind = kind
        self.photosAlbumIdentifier = try normalizedOptionalNonEmpty(
            photosAlbumIdentifier,
            label: "photos_album_identifier"
        )
        self.securityScopedBookmark = securityScopedBookmark
        self.appGroupManifest = appGroupManifest
        self.localRelativePath = localRelativePath
        self.shareDestinationLabel = try normalizedOptionalNonEmpty(
            shareDestinationLabel,
            label: "share_destination_label"
        )

        switch kind {
        case .photoLibrary:
            guard securityScopedBookmark == nil, appGroupManifest == nil, localRelativePath == nil,
                  self.shareDestinationLabel == nil else {
                throw PlatformAdapterContractValidationError.invalidAssociatedValue(label: "photo_library_destination")
            }
        case .filesApp:
            guard securityScopedBookmark != nil else {
                throw PlatformAdapterContractValidationError.missingAssociatedValue(label: "security_scoped_bookmark")
            }
            guard appGroupManifest == nil, localRelativePath == nil, self.shareDestinationLabel == nil else {
                throw PlatformAdapterContractValidationError.invalidAssociatedValue(label: "files_app_destination")
            }
        case .shareSheet:
            guard securityScopedBookmark == nil, appGroupManifest == nil, localRelativePath == nil else {
                throw PlatformAdapterContractValidationError.invalidAssociatedValue(label: "share_sheet_destination")
            }
        case .appGroupManifest:
            guard appGroupManifest != nil else {
                throw PlatformAdapterContractValidationError.missingAssociatedValue(label: "app_group_manifest")
            }
            guard securityScopedBookmark == nil, localRelativePath == nil, self.shareDestinationLabel == nil else {
                throw PlatformAdapterContractValidationError.invalidAssociatedValue(
                    label: "app_group_manifest_destination"
                )
            }
        case .localSandbox:
            guard localRelativePath != nil else {
                throw PlatformAdapterContractValidationError.missingAssociatedValue(label: "local_relative_path")
            }
            guard securityScopedBookmark == nil, appGroupManifest == nil, self.shareDestinationLabel == nil else {
                throw PlatformAdapterContractValidationError.invalidAssociatedValue(label: "local_sandbox_destination")
            }
        }
    }
}

public enum PlatformAccessCapability: String, Codable, Sendable, Hashable, CaseIterable {
    case photoLibraryRead = "photo_library_read"
    case photoLibraryWrite = "photo_library_write"
    case filesImport = "files_import"
    case filesExport = "files_export"
    case securityScopedBookmarks = "security_scoped_bookmarks"
    case appGroupRead = "app_group_read"
    case appGroupWrite = "app_group_write"
    case shareSheetHandoff = "share_sheet_handoff"
    case openInPlace = "open_in_place"
    case backgroundTransfer = "background_transfer"
}

public enum PlatformAccessPurpose: String, Codable, Sendable, Hashable, CaseIterable {
    case sourceRead = "source_read"
    case destinationWrite = "destination_write"
    case bridgeHandoff = "bridge_handoff"
    case backgroundContinuation = "background_continuation"
}

public enum PlatformAuthorizationStatus: String, Codable, Sendable, Hashable, CaseIterable {
    case notDetermined = "not_determined"
    case denied = "denied"
    case restricted = "restricted"
    case limited = "limited"
    case authorized = "authorized"
}

public struct PlatformAccessRequirement: Codable, Hashable, Sendable {
    public let capability: PlatformAccessCapability
    public let purpose: PlatformAccessPurpose
    public let acceptedStatuses: Set<PlatformAuthorizationStatus>

    public init(
        capability: PlatformAccessCapability,
        purpose: PlatformAccessPurpose,
        acceptedStatuses: Set<PlatformAuthorizationStatus>
    ) throws {
        guard !acceptedStatuses.isEmpty else {
            throw PlatformAdapterContractValidationError.emptyAuthorizationStatusSet(capability: capability)
        }

        self.capability = capability
        self.purpose = purpose
        self.acceptedStatuses = acceptedStatuses
    }
}

public struct PlatformCapabilityAuthorization: Codable, Hashable, Sendable {
    public let capability: PlatformAccessCapability
    public let status: PlatformAuthorizationStatus
    public let updatedAt: Date?

    public init(
        capability: PlatformAccessCapability,
        status: PlatformAuthorizationStatus,
        updatedAt: Date? = nil
    ) {
        self.capability = capability
        self.status = status
        self.updatedAt = updatedAt
    }
}

public struct ExternalMediaAccessPolicy: Codable, Hashable, Sendable {
    public let requiresExplicitUserIntent: Bool
    public let preservesUserOwnership: Bool
    public let allowOpenInPlace: Bool
    public let allowBackgroundContinuation: Bool
    public let requirements: [PlatformAccessRequirement]
    public let authorizations: [PlatformCapabilityAuthorization]

    public init(
        requiresExplicitUserIntent: Bool,
        preservesUserOwnership: Bool = true,
        allowOpenInPlace: Bool = false,
        allowBackgroundContinuation: Bool = false,
        requirements: [PlatformAccessRequirement],
        authorizations: [PlatformCapabilityAuthorization] = []
    ) {
        self.requiresExplicitUserIntent = requiresExplicitUserIntent
        self.preservesUserOwnership = preservesUserOwnership
        self.allowOpenInPlace = allowOpenInPlace
        self.allowBackgroundContinuation = allowBackgroundContinuation
        self.requirements = requirements
        self.authorizations = authorizations
    }

    public var requiredCapabilities: Set<PlatformAccessCapability> {
        Set(requirements.map(\.capability))
    }

    public var missingRequiredCapabilities: Set<PlatformAccessCapability> {
        let authorizationByCapability = Dictionary(
            authorizations.map { ($0.capability, $0.status) },
            uniquingKeysWith: { _, newest in newest }
        )

        return Set(requirements.compactMap { requirement in
            guard let status = authorizationByCapability[requirement.capability] else {
                return requirement.capability
            }

            return requirement.acceptedStatuses.contains(status) ? nil : requirement.capability
        })
    }

    public var isSatisfied: Bool {
        missingRequiredCapabilities.isEmpty
    }
}

public enum PlatformFileCoordinationMode: String, Codable, Sendable, Hashable, CaseIterable {
    case copyIntoSandbox = "copy_into_sandbox"
    case openInPlace = "open_in_place"
    case coordinatedRead = "coordinated_read"
    case coordinatedWrite = "coordinated_write"
    case copyOutOfSandbox = "copy_out_of_sandbox"
}

public enum PlatformOverwritePolicy: String, Codable, Sendable, Hashable, CaseIterable {
    case createUniqueCopy = "create_unique_copy"
    case replaceExisting = "replace_existing"
    case failIfExists = "fail_if_exists"
}

public struct PlatformMediaImportRequest: Codable, Hashable, Sendable {
    public let requestID: PlatformImportRequestID
    public let source: PlatformMediaImportSource
    public let targetProjectID: ProjectID?
    public let targetTakeID: TakeID?
    public let requestingAppInstanceID: AppInstanceID?
    public let accessPolicy: ExternalMediaAccessPolicy
    public let coordinationMode: PlatformFileCoordinationMode
    public let permittedMediaKinds: Set<PlatformAdapterMediaKind>
    public let requiresLocalAvailability: Bool
    public let maximumDurationSeconds: Double?
    public let minimumFreeSpaceBytes: Int64?
    public let requestedAt: Date

    public init(
        requestID: PlatformImportRequestID,
        source: PlatformMediaImportSource,
        targetProjectID: ProjectID? = nil,
        targetTakeID: TakeID? = nil,
        requestingAppInstanceID: AppInstanceID? = nil,
        accessPolicy: ExternalMediaAccessPolicy,
        coordinationMode: PlatformFileCoordinationMode,
        permittedMediaKinds: Set<PlatformAdapterMediaKind>,
        requiresLocalAvailability: Bool = true,
        maximumDurationSeconds: Double? = nil,
        minimumFreeSpaceBytes: Int64? = nil,
        requestedAt: Date
    ) throws {
        guard !permittedMediaKinds.isEmpty else {
            throw PlatformAdapterContractValidationError.emptyMediaKindSet
        }

        if let maximumDurationSeconds {
            guard maximumDurationSeconds.isFinite, maximumDurationSeconds > 0 else {
                throw PlatformAdapterContractValidationError.invalidPositiveDouble(
                    label: "maximum_duration_seconds",
                    value: maximumDurationSeconds
                )
            }
        }

        if let minimumFreeSpaceBytes, minimumFreeSpaceBytes < 0 {
            throw PlatformAdapterContractValidationError.negativeInt64(
                label: "minimum_free_space_bytes",
                value: minimumFreeSpaceBytes
            )
        }

        self.requestID = requestID
        self.source = source
        self.targetProjectID = targetProjectID
        self.targetTakeID = targetTakeID
        self.requestingAppInstanceID = requestingAppInstanceID
        self.accessPolicy = accessPolicy
        self.coordinationMode = coordinationMode
        self.permittedMediaKinds = permittedMediaKinds
        self.requiresLocalAvailability = requiresLocalAvailability
        self.maximumDurationSeconds = maximumDurationSeconds
        self.minimumFreeSpaceBytes = minimumFreeSpaceBytes
        self.requestedAt = requestedAt
    }
}

public struct PlatformMediaExportRequest: Codable, Hashable, Sendable {
    public let requestID: PlatformExportRequestID
    public let sourceFileReference: STSFileReference
    public let destination: PlatformMediaExportDestination
    public let targetProjectID: ProjectID?
    public let targetTakeID: TakeID?
    public let requestingAppInstanceID: AppInstanceID?
    public let accessPolicy: ExternalMediaAccessPolicy
    public let coordinationMode: PlatformFileCoordinationMode
    public let overwritePolicy: PlatformOverwritePolicy
    public let outputDisplayName: String
    public let contentType: String
    public let estimatedByteCount: Int64?
    public let requestedAt: Date

    public init(
        requestID: PlatformExportRequestID,
        sourceFileReference: STSFileReference,
        destination: PlatformMediaExportDestination,
        targetProjectID: ProjectID? = nil,
        targetTakeID: TakeID? = nil,
        requestingAppInstanceID: AppInstanceID? = nil,
        accessPolicy: ExternalMediaAccessPolicy,
        coordinationMode: PlatformFileCoordinationMode,
        overwritePolicy: PlatformOverwritePolicy,
        outputDisplayName: String,
        contentType: String,
        estimatedByteCount: Int64? = nil,
        requestedAt: Date
    ) throws {
        if let estimatedByteCount, estimatedByteCount < 0 {
            throw PlatformAdapterContractValidationError.negativeInt64(
                label: "estimated_byte_count",
                value: estimatedByteCount
            )
        }

        self.requestID = requestID
        self.sourceFileReference = sourceFileReference
        self.destination = destination
        self.targetProjectID = targetProjectID
        self.targetTakeID = targetTakeID
        self.requestingAppInstanceID = requestingAppInstanceID
        self.accessPolicy = accessPolicy
        self.coordinationMode = coordinationMode
        self.overwritePolicy = overwritePolicy
        self.outputDisplayName = try normalizedNonEmpty(outputDisplayName, label: "output_display_name")
        self.contentType = try normalizedNonEmpty(contentType, label: "export_content_type")
        self.estimatedByteCount = estimatedByteCount
        self.requestedAt = requestedAt
    }
}

public enum PlatformTransferStatus: String, Codable, Sendable, Hashable, CaseIterable {
    case pending = "pending"
    case inProgress = "in_progress"
    case completed = "completed"
    case failed = "failed"
    case canceled = "canceled"
}

public enum PlatformAdapterDiagnosticSeverity: String, Codable, Sendable, Hashable, CaseIterable {
    case info = "info"
    case warning = "warning"
    case error = "error"
    case critical = "critical"
}

public enum PlatformAdapterDiagnosticCode: String, Codable, Sendable, Hashable, CaseIterable {
    case unsupportedAsset = "unsupported_asset"
    case authorizationDenied = "authorization_denied"
    case localAvailabilityFailed = "local_availability_failed"
    case insufficientHeadroom = "insufficient_headroom"
    case bookmarkStale = "bookmark_stale"
    case fileCoordinationFailed = "file_coordination_failed"
    case appGroupManifestMissing = "app_group_manifest_missing"
    case photosWriteFailed = "photos_write_failed"
    case shareSheetUnavailable = "share_sheet_unavailable"
}

public struct PlatformAdapterDiagnostic: Codable, Hashable, Sendable {
    public let diagnosticID: PlatformDiagnosticID
    public let code: PlatformAdapterDiagnosticCode
    public let severity: PlatformAdapterDiagnosticSeverity
    public let message: String
    public let relatedCapability: PlatformAccessCapability?
    public let relatedRelativePath: STSRelativePath?
    public let createdAt: Date

    public init(
        diagnosticID: PlatformDiagnosticID,
        code: PlatformAdapterDiagnosticCode,
        severity: PlatformAdapterDiagnosticSeverity,
        message: String,
        relatedCapability: PlatformAccessCapability? = nil,
        relatedRelativePath: STSRelativePath? = nil,
        createdAt: Date
    ) throws {
        self.diagnosticID = diagnosticID
        self.code = code
        self.severity = severity
        self.message = try normalizedNonEmpty(message, label: "diagnostic_message")
        self.relatedCapability = relatedCapability
        self.relatedRelativePath = relatedRelativePath
        self.createdAt = createdAt
    }
}

public struct PlatformMediaTransferResult: Codable, Hashable, Sendable {
    public let transferID: PlatformTransferID
    public let importRequestID: PlatformImportRequestID?
    public let exportRequestID: PlatformExportRequestID?
    public let status: PlatformTransferStatus
    public let materializedFileReference: STSFileReference?
    public let photosAsset: PhotosAssetBridgeRef?
    public let securityScopedBookmark: SecurityScopedBookmarkRef?
    public let appGroupManifest: AppGroupManifestRef?
    public let bytesTransferred: Int64?
    public let diagnostics: [PlatformAdapterDiagnostic]
    public let completedAt: Date?

    public init(
        transferID: PlatformTransferID,
        importRequestID: PlatformImportRequestID? = nil,
        exportRequestID: PlatformExportRequestID? = nil,
        status: PlatformTransferStatus,
        materializedFileReference: STSFileReference? = nil,
        photosAsset: PhotosAssetBridgeRef? = nil,
        securityScopedBookmark: SecurityScopedBookmarkRef? = nil,
        appGroupManifest: AppGroupManifestRef? = nil,
        bytesTransferred: Int64? = nil,
        diagnostics: [PlatformAdapterDiagnostic] = [],
        completedAt: Date? = nil
    ) throws {
        guard importRequestID != nil || exportRequestID != nil else {
            throw PlatformAdapterContractValidationError.orphanTransferResult
        }

        if let bytesTransferred, bytesTransferred < 0 {
            throw PlatformAdapterContractValidationError.negativeInt64(
                label: "bytes_transferred",
                value: bytesTransferred
            )
        }

        if status == .completed,
           materializedFileReference == nil,
           photosAsset == nil,
           securityScopedBookmark == nil,
           appGroupManifest == nil {
            throw PlatformAdapterContractValidationError.completedTransferMissingArtifact
        }

        self.transferID = transferID
        self.importRequestID = importRequestID
        self.exportRequestID = exportRequestID
        self.status = status
        self.materializedFileReference = materializedFileReference
        self.photosAsset = photosAsset
        self.securityScopedBookmark = securityScopedBookmark
        self.appGroupManifest = appGroupManifest
        self.bytesTransferred = bytesTransferred
        self.diagnostics = diagnostics
        self.completedAt = completedAt
    }

    public var isTerminal: Bool {
        switch status {
        case .completed, .failed, .canceled:
            return true
        case .pending, .inProgress:
            return false
        }
    }
}

private func normalizedNonEmpty(_ value: String, label: String) throws -> String {
    let normalized = value.trimmingCharacters(in: .whitespacesAndNewlines)

    if normalized.isEmpty {
        throw PlatformAdapterContractValidationError.emptyValue(label: label)
    }

    return normalized
}

private func normalizedOptionalNonEmpty(_ value: String?, label: String) throws -> String? {
    guard let value else {
        return nil
    }

    return try normalizedNonEmpty(value, label: label)
}

private func validatedAppGroupIdentifier(_ value: String) throws -> String {
    let normalized = try normalizedNonEmpty(value, label: "app_group_identifier")

    guard normalized.hasPrefix("group.") else {
        throw PlatformAdapterContractValidationError.invalidAppGroupIdentifier(normalized)
    }

    return normalized
}
