import Foundation

import STSDomain
import STSPersistence

public enum STSMediaGraphContractVersion: String, Codable, Sendable {
    case v1 = "1.0.0"
}

public enum MediaGraphValidationError: Error, Equatable {
    case nonPositiveCanvasDimension(width: Int, height: Int)
    case invalidAspectRatio(horizontal: Int, vertical: Int)
    case nonPositiveFrameRate(Double)
    case invalidTime(label: String, value: Double)
    case negativeInteger(label: String, value: Int)
    case duplicateEffectID(EffectID)
    case mismatchedEffectOrder(expected: Set<EffectID>, actual: Set<EffectID>)
}

public protocol MediaGraphIdentifier: Codable, Hashable, Sendable {
    static var namespace: STSIdentifierNamespace { get }
    var rawValue: String { get }
    init(rawValue: String) throws
}

public extension MediaGraphIdentifier {
    init(_ rawValue: String) throws {
        try self.init(rawValue: rawValue)
    }
}

public struct TimelineID: MediaGraphIdentifier {
    public static let namespace = STSIdentifierNamespace("timeline")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct TrackID: MediaGraphIdentifier {
    public static let namespace = STSIdentifierNamespace("track")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct ClipID: MediaGraphIdentifier {
    public static let namespace = STSIdentifierNamespace("clip")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct AssetID: MediaGraphIdentifier {
    public static let namespace = STSIdentifierNamespace("asset")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct EffectID: MediaGraphIdentifier {
    public static let namespace = STSIdentifierNamespace("effect")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct MarkerID: MediaGraphIdentifier {
    public static let namespace = STSIdentifierNamespace("marker")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct MediaGraphRevision: RawRepresentable, Codable, Hashable, Sendable, Comparable {
    public let rawValue: Int

    public init?(rawValue: Int) {
        guard rawValue >= 0 else {
            return nil
        }

        self.rawValue = rawValue
    }

    public init(validating rawValue: Int) throws {
        guard rawValue >= 0 else {
            throw MediaGraphValidationError.negativeInteger(label: "graph_revision", value: rawValue)
        }

        self.rawValue = rawValue
    }

    public static func < (lhs: MediaGraphRevision, rhs: MediaGraphRevision) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

public struct MediaTimecode: Codable, Hashable, Sendable, Comparable {
    public let seconds: Double

    public init(seconds: Double) throws {
        guard seconds.isFinite, seconds >= 0 else {
            throw MediaGraphValidationError.invalidTime(label: "timecode_seconds", value: seconds)
        }

        self.seconds = seconds
    }

    public static func < (lhs: MediaTimecode, rhs: MediaTimecode) -> Bool {
        lhs.seconds < rhs.seconds
    }
}

public struct MediaDuration: Codable, Hashable, Sendable, Comparable {
    public let seconds: Double

    public init(seconds: Double) throws {
        guard seconds.isFinite, seconds >= 0 else {
            throw MediaGraphValidationError.invalidTime(label: "duration_seconds", value: seconds)
        }

        self.seconds = seconds
    }

    public static func < (lhs: MediaDuration, rhs: MediaDuration) -> Bool {
        lhs.seconds < rhs.seconds
    }
}

public struct MediaFrameRate: Codable, Hashable, Sendable {
    public let value: Double

    public init(_ value: Double) throws {
        guard value.isFinite, value > 0 else {
            throw MediaGraphValidationError.nonPositiveFrameRate(value)
        }

        self.value = value
    }
}

public struct SourceRange: Codable, Hashable, Sendable {
    public let start: MediaTimecode
    public let duration: MediaDuration

    public init(start: MediaTimecode, duration: MediaDuration) {
        self.start = start
        self.duration = duration
    }

    public var end: Double {
        start.seconds + duration.seconds
    }
}

public struct TimelineRange: Codable, Hashable, Sendable {
    public let start: MediaTimecode
    public let duration: MediaDuration

    public init(start: MediaTimecode, duration: MediaDuration) {
        self.start = start
        self.duration = duration
    }

    public var end: Double {
        start.seconds + duration.seconds
    }
}

public struct CanvasAspectRatio: Codable, Hashable, Sendable {
    public let horizontal: Int
    public let vertical: Int

    public init(horizontal: Int, vertical: Int) throws {
        guard horizontal > 0, vertical > 0 else {
            throw MediaGraphValidationError.invalidAspectRatio(horizontal: horizontal, vertical: vertical)
        }

        self.horizontal = horizontal
        self.vertical = vertical
    }
}

public enum MediaColorSpace: String, Codable, Sendable, Hashable {
    case sRGB = "srgb"
    case displayP3 = "display_p3"
    case rec709 = "rec_709"
    case rec2020 = "rec_2020"
}

public enum DynamicRangePolicy: String, Codable, Sendable, Hashable {
    case standardDynamicRange = "standard_dynamic_range"
    case wideColorPreview = "wide_color_preview"
    case highDynamicRangePreview = "high_dynamic_range_preview"
    case highDynamicRangeDelivery = "high_dynamic_range_delivery"
}

public struct CanvasSpec: Codable, Hashable, Sendable {
    public let width: Int
    public let height: Int
    public let aspectRatio: CanvasAspectRatio
    public let colorSpace: MediaColorSpace
    public let dynamicRangePolicy: DynamicRangePolicy

    public init(
        width: Int,
        height: Int,
        aspectRatio: CanvasAspectRatio,
        colorSpace: MediaColorSpace,
        dynamicRangePolicy: DynamicRangePolicy
    ) throws {
        guard width > 0, height > 0 else {
            throw MediaGraphValidationError.nonPositiveCanvasDimension(width: width, height: height)
        }

        self.width = width
        self.height = height
        self.aspectRatio = aspectRatio
        self.colorSpace = colorSpace
        self.dynamicRangePolicy = dynamicRangePolicy
    }
}

public enum TrackKind: String, Codable, Sendable, Hashable {
    case videoPrimary = "video_primary"
    case videoSecondary = "video_secondary"
    case smartFillBackground = "smart_fill_background"
    case pipOverlay = "pip_overlay"
    case titleOverlay = "title_overlay"
    case audioProduction = "audio_production"
    case audioVoiceOver = "audio_voice_over"
    case audioMusic = "audio_music"
    case audioGuide = "audio_guide"
    case metadataMarkers = "metadata_markers"
}

public enum AssetKind: String, Codable, Sendable, Hashable {
    case capturedVideo = "captured_video"
    case capturedPhoto = "captured_photo"
    case generatedSmartFill = "generated_smart_fill"
    case generatedPictureInPicture = "generated_picture_in_picture"
    case editedRender = "edited_render"
    case voiceOverTake = "voice_over_take"
    case image = "image"
    case documentDerivedGraphic = "document_derived_graphic"
    case proxy = "proxy"
    case future3DAsset = "future_3d_asset"
}

public enum RenderIntent: String, Codable, Sendable, Hashable, CaseIterable {
    case livePreview = "live_preview"
    case reviewPreview = "review_preview"
    case thumbnail = "thumbnail"
    case export = "export"
    case proxyGeneration = "proxy_generation"
    case analysisPass = "analysis_pass"
}

public struct MediaMetadataEntry: Codable, Hashable, Sendable {
    public let key: String
    public let value: String

    public init(key: String, value: String) {
        self.key = STSIdentifierNamingPolicy.canonicalized(key).replacingOccurrences(of: " ", with: "_")
        self.value = value.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}

public struct MediaMetadata: Codable, Hashable, Sendable {
    public let entries: [MediaMetadataEntry]

    public init(entries: [MediaMetadataEntry] = []) {
        self.entries = entries
    }

    public static let empty = MediaMetadata()
}

public enum AssetProvenanceKind: String, Codable, Sendable, Hashable {
    case capture = "capture"
    case imported = "imported"
    case generated = "generated"
    case restored = "restored"
}

public struct AssetProvenance: Codable, Hashable, Sendable {
    public let kind: AssetProvenanceKind
    public let sourceSessionID: SessionID?
    public let sourceTakeID: TakeID?
    public let sourceAssetID: AssetID?
    public let generator: String?
    public let createdAt: Date?

    public init(
        kind: AssetProvenanceKind,
        sourceSessionID: SessionID? = nil,
        sourceTakeID: TakeID? = nil,
        sourceAssetID: AssetID? = nil,
        generator: String? = nil,
        createdAt: Date? = nil
    ) {
        self.kind = kind
        self.sourceSessionID = sourceSessionID
        self.sourceTakeID = sourceTakeID
        self.sourceAssetID = sourceAssetID
        self.generator = generator?.trimmingCharacters(in: .whitespacesAndNewlines)
        self.createdAt = createdAt
    }
}

public struct AssetRef: Codable, Hashable, Sendable {
    public let assetID: AssetID
    public let assetKind: AssetKind
    public let storageRef: STSFileReference
    public let provenance: AssetProvenance
    public let metadata: MediaMetadata

    public init(
        assetID: AssetID,
        assetKind: AssetKind,
        storageRef: STSFileReference,
        provenance: AssetProvenance,
        metadata: MediaMetadata = .empty
    ) {
        self.assetID = assetID
        self.assetKind = assetKind
        self.storageRef = storageRef
        self.provenance = provenance
        self.metadata = metadata
    }
}

public struct ClipTransform: Codable, Hashable, Sendable {
    public let positionX: Double
    public let positionY: Double
    public let scaleX: Double
    public let scaleY: Double
    public let rotationDegrees: Double
    public let anchorX: Double
    public let anchorY: Double
    public let opacity: Double

    public init(
        positionX: Double = 0,
        positionY: Double = 0,
        scaleX: Double = 1,
        scaleY: Double = 1,
        rotationDegrees: Double = 0,
        anchorX: Double = 0.5,
        anchorY: Double = 0.5,
        opacity: Double = 1
    ) {
        self.positionX = positionX
        self.positionY = positionY
        self.scaleX = scaleX
        self.scaleY = scaleY
        self.rotationDegrees = rotationDegrees
        self.anchorX = anchorX
        self.anchorY = anchorY
        self.opacity = opacity
    }

    public static let identity = ClipTransform()
}

public enum MediaEffectKind: String, Codable, Sendable, Hashable {
    case trim = "trim"
    case crop = "crop"
    case transform = "transform"
    case opacity = "opacity"
    case blendMode = "blend_mode"
    case colorAdjust = "color_adjust"
    case smartFill = "smart_fill"
    case pipLayout = "pip_layout"
    case speed = "speed"
    case audioGain = "audio_gain"
    case audioDucking = "audio_ducking"
    case audioEQ = "audio_eq"
}

public struct MediaEffectParameter: Codable, Hashable, Sendable {
    public let key: String
    public let value: String

    public init(key: String, value: String) {
        self.key = STSIdentifierNamingPolicy.canonicalized(key).replacingOccurrences(of: " ", with: "_")
        self.value = value.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}

public struct MediaEffect: Codable, Hashable, Sendable {
    public let effectID: EffectID
    public let kind: MediaEffectKind
    public let parameters: [MediaEffectParameter]
    public let isBypassed: Bool

    public init(
        effectID: EffectID,
        kind: MediaEffectKind,
        parameters: [MediaEffectParameter] = [],
        isBypassed: Bool = false
    ) {
        self.effectID = effectID
        self.kind = kind
        self.parameters = parameters
        self.isBypassed = isBypassed
    }
}

public struct EffectStack: Codable, Hashable, Sendable {
    public let effects: [MediaEffect]
    public let effectOrder: [EffectID]

    public init(effects: [MediaEffect], effectOrder: [EffectID]? = nil) throws {
        var effectIDs = Set<EffectID>()
        for effect in effects {
            if effectIDs.contains(effect.effectID) {
                throw MediaGraphValidationError.duplicateEffectID(effect.effectID)
            }

            effectIDs.insert(effect.effectID)
        }

        let resolvedOrder = effectOrder ?? effects.map(\.effectID)
        var orderedIDs = Set<EffectID>()

        for effectID in resolvedOrder {
            if orderedIDs.contains(effectID) {
                throw MediaGraphValidationError.duplicateEffectID(effectID)
            }

            orderedIDs.insert(effectID)
        }

        guard orderedIDs == effectIDs else {
            throw MediaGraphValidationError.mismatchedEffectOrder(expected: effectIDs, actual: orderedIDs)
        }

        self.effects = effects
        self.effectOrder = resolvedOrder
    }

    public static let empty = try! EffectStack(effects: [])

    public var orderedEffects: [MediaEffect] {
        let index = Dictionary(uniqueKeysWithValues: effects.map { ($0.effectID, $0) })
        return effectOrder.compactMap { index[$0] }
    }
}

public struct Clip: Codable, Hashable, Sendable {
    public let clipID: ClipID
    public let assetRef: AssetRef
    public let trackID: TrackID
    public let sourceRange: SourceRange
    public let timelineRange: TimelineRange
    public let transform: ClipTransform
    public let effects: EffectStack
    public let metadata: MediaMetadata

    public init(
        clipID: ClipID,
        assetRef: AssetRef,
        trackID: TrackID,
        sourceRange: SourceRange,
        timelineRange: TimelineRange,
        transform: ClipTransform = .identity,
        effects: EffectStack = .empty,
        metadata: MediaMetadata = .empty
    ) {
        self.clipID = clipID
        self.assetRef = assetRef
        self.trackID = trackID
        self.sourceRange = sourceRange
        self.timelineRange = timelineRange
        self.transform = transform
        self.effects = effects
        self.metadata = metadata
    }
}

public struct Track: Codable, Hashable, Sendable {
    public let trackID: TrackID
    public let trackKind: TrackKind
    public let ordinal: Int
    public let isEnabled: Bool
    public let isLocked: Bool
    public let clips: [Clip]

    public init(
        trackID: TrackID,
        trackKind: TrackKind,
        ordinal: Int,
        isEnabled: Bool = true,
        isLocked: Bool = false,
        clips: [Clip] = []
    ) throws {
        guard ordinal >= 0 else {
            throw MediaGraphValidationError.negativeInteger(label: "track_ordinal", value: ordinal)
        }

        self.trackID = trackID
        self.trackKind = trackKind
        self.ordinal = ordinal
        self.isEnabled = isEnabled
        self.isLocked = isLocked
        self.clips = clips
    }
}

public enum TimelineMarkerKind: String, Codable, Sendable, Hashable {
    case note = "note"
    case jumpPoint = "jump_point"
    case takeMarker = "take_marker"
    case cuePoint = "cue_point"
    case exportChapter = "export_chapter"
}

public struct TimelineMarker: Codable, Hashable, Sendable {
    public let markerID: MarkerID
    public let kind: TimelineMarkerKind
    public let range: TimelineRange
    public let title: String
    public let metadata: MediaMetadata

    public init(
        markerID: MarkerID,
        kind: TimelineMarkerKind,
        range: TimelineRange,
        title: String,
        metadata: MediaMetadata = .empty
    ) {
        self.markerID = markerID
        self.kind = kind
        self.range = range
        self.title = title
        self.metadata = metadata
    }
}

public struct TimelineGraph: Codable, Hashable, Sendable {
    public let timelineID: TimelineID
    public let duration: MediaDuration
    public let tracks: [Track]
    public let markers: [TimelineMarker]

    public init(
        timelineID: TimelineID,
        duration: MediaDuration,
        tracks: [Track],
        markers: [TimelineMarker] = []
    ) {
        self.timelineID = timelineID
        self.duration = duration
        self.tracks = tracks
        self.markers = markers
    }
}

public enum MediaDiagnosticSeverity: String, Codable, Sendable, Hashable {
    case info = "info"
    case warning = "warning"
    case error = "error"
}

public struct MediaDiagnosticReference: Codable, Hashable, Sendable {
    public let identifier: String
    public let summary: String
    public let severity: MediaDiagnosticSeverity

    public init(identifier: String, summary: String, severity: MediaDiagnosticSeverity) {
        self.identifier = STSIdentifierNamingPolicy.canonicalized(identifier).replacingOccurrences(of: " ", with: "_")
        self.summary = summary.trimmingCharacters(in: .whitespacesAndNewlines)
        self.severity = severity
    }
}

public struct MediaGraphVersionMarker: Codable, Hashable, Sendable {
    public let contractVersion: STSMediaGraphContractVersion
    public let revision: MediaGraphRevision
    public let generatedAt: Date?

    public init(
        contractVersion: STSMediaGraphContractVersion,
        revision: MediaGraphRevision,
        generatedAt: Date? = nil
    ) {
        self.contractVersion = contractVersion
        self.revision = revision
        self.generatedAt = generatedAt
    }
}

public struct MediaProject: Codable, Hashable, Sendable {
    public let projectID: ProjectID
    public let version: MediaGraphVersionMarker
    public let canvasSpec: CanvasSpec
    public let frameRate: MediaFrameRate
    public let assetCatalog: [AssetRef]
    public let timeline: TimelineGraph
    public let metadata: MediaMetadata
    public let diagnostics: [MediaDiagnosticReference]

    public init(
        projectID: ProjectID,
        version: MediaGraphVersionMarker,
        canvasSpec: CanvasSpec,
        frameRate: MediaFrameRate,
        assetCatalog: [AssetRef],
        timeline: TimelineGraph,
        metadata: MediaMetadata = .empty,
        diagnostics: [MediaDiagnosticReference] = []
    ) {
        self.projectID = projectID
        self.version = version
        self.canvasSpec = canvasSpec
        self.frameRate = frameRate
        self.assetCatalog = assetCatalog
        self.timeline = timeline
        self.metadata = metadata
        self.diagnostics = diagnostics
    }
}
