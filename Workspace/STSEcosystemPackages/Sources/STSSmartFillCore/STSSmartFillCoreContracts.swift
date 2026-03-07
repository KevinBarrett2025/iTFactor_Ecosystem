import Foundation

import STSDomain

public enum STSSmartFillCoreContractVersion: String, Codable, Sendable {
    case v1 = "1.0.0"
}

public enum SmartFillContractValidationError: Error, Equatable {
    case emptyValue(label: String)
    case absolutePathHint(String)
    case parentTraversal(String)
    case negativeInteger(label: String, value: Int)
    case invalidPositiveDouble(label: String, value: Double)
    case missingAssociatedValue(label: String)
}

public protocol SmartFillIdentifier: Codable, Hashable, Sendable {
    static var namespace: STSIdentifierNamespace { get }
    var rawValue: String { get }
    init(rawValue: String) throws
}

public extension SmartFillIdentifier {
    init(_ rawValue: String) throws {
        try self.init(rawValue: rawValue)
    }
}

public struct SmartFillJobID: SmartFillIdentifier {
    public static let namespace = STSIdentifierNamespace("smartfill-job")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct SmartFillPresetID: SmartFillIdentifier {
    public static let namespace = STSIdentifierNamespace("smartfill-preset")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct SmartFillOutputID: SmartFillIdentifier {
    public static let namespace = STSIdentifierNamespace("smartfill-output")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct SmartFillEventID: SmartFillIdentifier {
    public static let namespace = STSIdentifierNamespace("smartfill-event")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct SmartFillDiagnosticID: SmartFillIdentifier {
    public static let namespace = STSIdentifierNamespace("smartfill-diagnostic")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct SmartFillPathHint: Codable, Hashable, Sendable, CustomStringConvertible {
    public let rawValue: String

    public init(_ rawValue: String) throws {
        let trimmed = rawValue.trimmingCharacters(in: .whitespacesAndNewlines)

        if trimmed.isEmpty {
            throw SmartFillContractValidationError.emptyValue(label: "path_hint")
        }

        if trimmed.hasPrefix("/") {
            throw SmartFillContractValidationError.absolutePathHint(trimmed)
        }

        let components = trimmed.split(separator: "/").filter { $0 != "." }

        if components.contains("..") {
            throw SmartFillContractValidationError.parentTraversal(trimmed)
        }

        if components.isEmpty {
            throw SmartFillContractValidationError.emptyValue(label: "path_hint")
        }

        self.rawValue = components.map(String.init).joined(separator: "/")
    }

    public var description: String {
        rawValue
    }
}

public struct SmartFillCanvas: Codable, Hashable, Sendable {
    public let width: Int
    public let height: Int

    public init(width: Int, height: Int) throws {
        guard width > 0 else {
            throw SmartFillContractValidationError.negativeInteger(label: "canvas_width", value: width)
        }

        guard height > 0 else {
            throw SmartFillContractValidationError.negativeInteger(label: "canvas_height", value: height)
        }

        self.width = width
        self.height = height
    }
}

public enum SmartFillOrientationClass: String, Codable, Sendable, Hashable, CaseIterable {
    case portrait = "portrait"
    case landscape = "landscape"
    case square = "square"
    case mixed = "mixed"
}

public enum SmartFillOrientationNormalizationPolicy: String, Codable, Sendable, Hashable, CaseIterable {
    case preserveEncodedOrientation = "preserve_encoded_orientation"
    case normalizeToPortrait = "normalize_to_portrait"
    case normalizeToLandscape = "normalize_to_landscape"
    case normalizeToCanvas = "normalize_to_canvas"
}

public struct SmartFillSourceVideoRef: Codable, Hashable, Sendable {
    public let projectID: ProjectID?
    public let takeID: TakeID?
    public let pathHint: SmartFillPathHint
    public let contentType: String
    public let durationSeconds: Double
    public let orientationClass: SmartFillOrientationClass
    public let normalizationPolicy: SmartFillOrientationNormalizationPolicy

    public init(
        projectID: ProjectID? = nil,
        takeID: TakeID? = nil,
        pathHint: SmartFillPathHint,
        contentType: String,
        durationSeconds: Double,
        orientationClass: SmartFillOrientationClass,
        normalizationPolicy: SmartFillOrientationNormalizationPolicy
    ) throws {
        let normalizedContentType = contentType.trimmingCharacters(in: .whitespacesAndNewlines)

        if normalizedContentType.isEmpty {
            throw SmartFillContractValidationError.emptyValue(label: "content_type")
        }

        guard durationSeconds.isFinite, durationSeconds > 0 else {
            throw SmartFillContractValidationError.invalidPositiveDouble(
                label: "duration_seconds",
                value: durationSeconds
            )
        }

        self.projectID = projectID
        self.takeID = takeID
        self.pathHint = pathHint
        self.contentType = normalizedContentType
        self.durationSeconds = durationSeconds
        self.orientationClass = orientationClass
        self.normalizationPolicy = normalizationPolicy
    }
}

public enum SmartFillBackgroundAssetKind: String, Codable, Sendable, Hashable, CaseIterable {
    case image = "image"
    case video = "video"
}

public struct SmartFillBackgroundAssetRef: Codable, Hashable, Sendable {
    public let kind: SmartFillBackgroundAssetKind
    public let pathHint: SmartFillPathHint
    public let contentType: String

    public init(kind: SmartFillBackgroundAssetKind, pathHint: SmartFillPathHint, contentType: String) throws {
        let normalizedContentType = contentType.trimmingCharacters(in: .whitespacesAndNewlines)

        if normalizedContentType.isEmpty {
            throw SmartFillContractValidationError.emptyValue(label: "background_content_type")
        }

        self.kind = kind
        self.pathHint = pathHint
        self.contentType = normalizedContentType
    }
}

public struct SmartFillAutoBackgroundPreset: Codable, Hashable, Sendable {
    public let presetID: SmartFillPresetID
    public let displayName: String

    public init(presetID: SmartFillPresetID, displayName: String) throws {
        let normalizedName = displayName.trimmingCharacters(in: .whitespacesAndNewlines)

        if normalizedName.isEmpty {
            throw SmartFillContractValidationError.emptyValue(label: "background_preset_display_name")
        }

        self.presetID = presetID
        self.displayName = normalizedName
    }
}

public struct SmartFillGeneratedBackgroundDescriptor: Codable, Hashable, Sendable {
    public let recipeIdentifier: String
    public let summary: String

    public init(recipeIdentifier: String, summary: String) throws {
        self.recipeIdentifier = try STSIdentifierNamingPolicy.validate(recipeIdentifier)

        let normalizedSummary = summary.trimmingCharacters(in: .whitespacesAndNewlines)

        if normalizedSummary.isEmpty {
            throw SmartFillContractValidationError.emptyValue(label: "generated_background_summary")
        }

        self.summary = normalizedSummary
    }
}

public struct SmartFillGraphReference: Codable, Hashable, Sendable {
    public let projectID: ProjectID
    public let graphVersion: Int
    public let nodeIdentifier: String

    public init(projectID: ProjectID, graphVersion: Int, nodeIdentifier: String) throws {
        guard graphVersion >= 0 else {
            throw SmartFillContractValidationError.negativeInteger(label: "graph_version", value: graphVersion)
        }

        self.projectID = projectID
        self.graphVersion = graphVersion
        self.nodeIdentifier = try STSIdentifierNamingPolicy.validate(nodeIdentifier)
    }
}

public enum SmartFillBackgroundSource: Hashable, Sendable {
    case autoPreset(SmartFillAutoBackgroundPreset)
    case customImage(SmartFillBackgroundAssetRef)
    case customVideo(SmartFillBackgroundAssetRef)
    case generatedBackground(SmartFillGeneratedBackgroundDescriptor)
    case graphReference(SmartFillGraphReference)
}

extension SmartFillBackgroundSource: Codable {
    private enum CodingKeys: String, CodingKey {
        case kind
        case autoPreset
        case customImage
        case customVideo
        case generatedBackground
        case graphReference
    }

    private enum Kind: String, Codable {
        case autoPreset = "auto_preset"
        case customImage = "custom_image"
        case customVideo = "custom_video"
        case generatedBackground = "generated_background"
        case graphReference = "graph_reference"
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let kind = try container.decode(Kind.self, forKey: .kind)

        switch kind {
        case .autoPreset:
            self = .autoPreset(try container.decode(SmartFillAutoBackgroundPreset.self, forKey: .autoPreset))
        case .customImage:
            self = .customImage(try container.decode(SmartFillBackgroundAssetRef.self, forKey: .customImage))
        case .customVideo:
            self = .customVideo(try container.decode(SmartFillBackgroundAssetRef.self, forKey: .customVideo))
        case .generatedBackground:
            self = .generatedBackground(
                try container.decode(SmartFillGeneratedBackgroundDescriptor.self, forKey: .generatedBackground)
            )
        case .graphReference:
            self = .graphReference(try container.decode(SmartFillGraphReference.self, forKey: .graphReference))
        }
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        switch self {
        case let .autoPreset(value):
            try container.encode(Kind.autoPreset, forKey: .kind)
            try container.encode(value, forKey: .autoPreset)
        case let .customImage(value):
            try container.encode(Kind.customImage, forKey: .kind)
            try container.encode(value, forKey: .customImage)
        case let .customVideo(value):
            try container.encode(Kind.customVideo, forKey: .kind)
            try container.encode(value, forKey: .customVideo)
        case let .generatedBackground(value):
            try container.encode(Kind.generatedBackground, forKey: .kind)
            try container.encode(value, forKey: .generatedBackground)
        case let .graphReference(value):
            try container.encode(Kind.graphReference, forKey: .kind)
            try container.encode(value, forKey: .graphReference)
        }
    }
}

public struct SmartFillUnitScalar: Codable, Hashable, Sendable, Comparable {
    public let rawValue: Double

    public init(_ rawValue: Double) {
        self.rawValue = max(0, min(1, rawValue))
    }

    public static func < (lhs: SmartFillUnitScalar, rhs: SmartFillUnitScalar) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

public struct SmartFillSignedScalar: Codable, Hashable, Sendable, Comparable {
    public let rawValue: Double

    public init(_ rawValue: Double) {
        self.rawValue = max(-1, min(1, rawValue))
    }

    public static func < (lhs: SmartFillSignedScalar, rhs: SmartFillSignedScalar) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

public struct SmartFillStyleMetadataEntry: Codable, Hashable, Sendable {
    public let key: String
    public let value: String

    public init(key: String, value: String) throws {
        self.key = try STSIdentifierNamingPolicy.validate(key)

        let normalizedValue = value.trimmingCharacters(in: .whitespacesAndNewlines)
        if normalizedValue.isEmpty {
            throw SmartFillContractValidationError.emptyValue(label: "style_metadata_value")
        }

        self.value = normalizedValue
    }
}

public struct SmartFillStyle: Codable, Hashable, Sendable {
    public let presetID: SmartFillPresetID?
    public let blur: SmartFillUnitScalar
    public let saturation: SmartFillSignedScalar
    public let brightness: SmartFillSignedScalar
    public let contrast: SmartFillSignedScalar
    public let vignette: SmartFillUnitScalar
    public let grain: SmartFillUnitScalar
    public let shadowLift: SmartFillUnitScalar
    public let highlightRolloff: SmartFillUnitScalar
    public let metadata: [SmartFillStyleMetadataEntry]

    public init(
        presetID: SmartFillPresetID? = nil,
        blur: SmartFillUnitScalar,
        saturation: SmartFillSignedScalar,
        brightness: SmartFillSignedScalar,
        contrast: SmartFillSignedScalar,
        vignette: SmartFillUnitScalar,
        grain: SmartFillUnitScalar,
        shadowLift: SmartFillUnitScalar = SmartFillUnitScalar(0),
        highlightRolloff: SmartFillUnitScalar = SmartFillUnitScalar(0),
        metadata: [SmartFillStyleMetadataEntry] = []
    ) {
        self.presetID = presetID
        self.blur = blur
        self.saturation = saturation
        self.brightness = brightness
        self.contrast = contrast
        self.vignette = vignette
        self.grain = grain
        self.shadowLift = shadowLift
        self.highlightRolloff = highlightRolloff
        self.metadata = metadata
    }
}

public extension SmartFillStyle {
    static let neutral = try! SmartFillStyle(
        presetID: SmartFillPresetID(rawValue: "smartfill-preset-neutral"),
        blur: SmartFillUnitScalar(0.20),
        saturation: SmartFillSignedScalar(0.0),
        brightness: SmartFillSignedScalar(0.0),
        contrast: SmartFillSignedScalar(0.0),
        vignette: SmartFillUnitScalar(0.08),
        grain: SmartFillUnitScalar(0.0)
    )

    static let studioClean = try! SmartFillStyle(
        presetID: SmartFillPresetID(rawValue: "smartfill-preset-studio-clean"),
        blur: SmartFillUnitScalar(0.24),
        saturation: SmartFillSignedScalar(0.08),
        brightness: SmartFillSignedScalar(0.06),
        contrast: SmartFillSignedScalar(0.10),
        vignette: SmartFillUnitScalar(0.10),
        grain: SmartFillUnitScalar(0.02)
    )

    static let warmLift = try! SmartFillStyle(
        presetID: SmartFillPresetID(rawValue: "smartfill-preset-warm-lift"),
        blur: SmartFillUnitScalar(0.26),
        saturation: SmartFillSignedScalar(0.16),
        brightness: SmartFillSignedScalar(0.12),
        contrast: SmartFillSignedScalar(0.04),
        vignette: SmartFillUnitScalar(0.08),
        grain: SmartFillUnitScalar(0.03),
        shadowLift: SmartFillUnitScalar(0.12)
    )

    static let coolContrast = try! SmartFillStyle(
        presetID: SmartFillPresetID(rawValue: "smartfill-preset-cool-contrast"),
        blur: SmartFillUnitScalar(0.28),
        saturation: SmartFillSignedScalar(-0.06),
        brightness: SmartFillSignedScalar(-0.02),
        contrast: SmartFillSignedScalar(0.18),
        vignette: SmartFillUnitScalar(0.12),
        grain: SmartFillUnitScalar(0.04),
        highlightRolloff: SmartFillUnitScalar(0.10)
    )

    static let softDepth = try! SmartFillStyle(
        presetID: SmartFillPresetID(rawValue: "smartfill-preset-soft-depth"),
        blur: SmartFillUnitScalar(0.32),
        saturation: SmartFillSignedScalar(0.04),
        brightness: SmartFillSignedScalar(0.04),
        contrast: SmartFillSignedScalar(-0.04),
        vignette: SmartFillUnitScalar(0.14),
        grain: SmartFillUnitScalar(0.05),
        shadowLift: SmartFillUnitScalar(0.08),
        highlightRolloff: SmartFillUnitScalar(0.14)
    )

    static let dramaticSeparation = try! SmartFillStyle(
        presetID: SmartFillPresetID(rawValue: "smartfill-preset-dramatic-separation"),
        blur: SmartFillUnitScalar(0.36),
        saturation: SmartFillSignedScalar(0.10),
        brightness: SmartFillSignedScalar(-0.06),
        contrast: SmartFillSignedScalar(0.24),
        vignette: SmartFillUnitScalar(0.18),
        grain: SmartFillUnitScalar(0.07),
        shadowLift: SmartFillUnitScalar(0.06),
        highlightRolloff: SmartFillUnitScalar(0.18)
    )

    static let builtInPresets: [SmartFillStyle] = [
        .neutral,
        .studioClean,
        .warmLift,
        .coolContrast,
        .softDepth,
        .dramaticSeparation,
    ]
}

public enum SmartFillRenderIntent: String, Codable, Sendable, Hashable, CaseIterable {
    case interactivePreview = "interactive_preview"
    case highQualityPreview = "high_quality_preview"
    case finalExport = "final_export"
}

public enum SmartFillOutputProfileFamily: String, Codable, Sendable, Hashable, CaseIterable {
    case utilityDefaultShare = "utility_default_share"
    case balanced1080p = "balanced_1080p"
    case highQuality = "high_quality"
    case editorIntegrated = "editor_integrated"
}

public enum SmartFillVideoCodec: String, Codable, Sendable, Hashable, CaseIterable {
    case h264 = "h264"
    case hevc = "hevc"
    case proRes422HQ = "prores_422_hq"
    case sourceCompatible = "source_compatible"
}

public enum SmartFillBitratePolicyMode: String, Codable, Sendable, Hashable {
    case targetKbps = "target_kbps"
    case cappedKbps = "capped_kbps"
    case sourcePreserving = "source_preserving"
}

public struct SmartFillBitratePolicy: Codable, Hashable, Sendable {
    public let mode: SmartFillBitratePolicyMode
    public let kilobitsPerSecond: Int?

    public init(mode: SmartFillBitratePolicyMode, kilobitsPerSecond: Int? = nil) throws {
        switch mode {
        case .sourcePreserving:
            break
        case .targetKbps, .cappedKbps:
            guard let kilobitsPerSecond else {
                throw SmartFillContractValidationError.missingAssociatedValue(label: "kilobits_per_second")
            }

            guard kilobitsPerSecond > 0 else {
                throw SmartFillContractValidationError.negativeInteger(
                    label: "kilobits_per_second",
                    value: kilobitsPerSecond
                )
            }
        }

        self.mode = mode
        self.kilobitsPerSecond = kilobitsPerSecond
    }
}

public enum SmartFillFrameRatePolicyMode: String, Codable, Sendable, Hashable {
    case matchSource = "match_source"
    case fixed = "fixed"
    case capped = "capped"
}

public struct SmartFillFrameRatePolicy: Codable, Hashable, Sendable {
    public let mode: SmartFillFrameRatePolicyMode
    public let framesPerSecond: Double?

    public init(mode: SmartFillFrameRatePolicyMode, framesPerSecond: Double? = nil) throws {
        switch mode {
        case .matchSource:
            break
        case .fixed, .capped:
            guard let framesPerSecond else {
                throw SmartFillContractValidationError.missingAssociatedValue(label: "frames_per_second")
            }

            guard framesPerSecond.isFinite, framesPerSecond > 0 else {
                throw SmartFillContractValidationError.invalidPositiveDouble(
                    label: "frames_per_second",
                    value: framesPerSecond
                )
            }
        }

        self.mode = mode
        self.framesPerSecond = framesPerSecond
    }
}

public enum SmartFillAudioCodec: String, Codable, Sendable, Hashable, CaseIterable {
    case aac = "aac"
    case linearPCM = "linear_pcm"
    case passthrough = "passthrough"
}

public enum SmartFillAudioChannelLayout: String, Codable, Sendable, Hashable, CaseIterable {
    case mono = "mono"
    case stereo = "stereo"
    case sourcePreserving = "source_preserving"
}

public struct SmartFillAudioPolicy: Codable, Hashable, Sendable {
    public let codec: SmartFillAudioCodec
    public let channelLayout: SmartFillAudioChannelLayout
    public let sampleRateHz: Int
    public let kilobitsPerSecond: Int?

    public init(
        codec: SmartFillAudioCodec,
        channelLayout: SmartFillAudioChannelLayout,
        sampleRateHz: Int,
        kilobitsPerSecond: Int? = nil
    ) throws {
        guard sampleRateHz > 0 else {
            throw SmartFillContractValidationError.negativeInteger(label: "sample_rate_hz", value: sampleRateHz)
        }

        if let kilobitsPerSecond {
            guard kilobitsPerSecond > 0 else {
                throw SmartFillContractValidationError.negativeInteger(
                    label: "audio_kilobits_per_second",
                    value: kilobitsPerSecond
                )
            }
        }

        self.codec = codec
        self.channelLayout = channelLayout
        self.sampleRateHz = sampleRateHz
        self.kilobitsPerSecond = kilobitsPerSecond
    }
}

public struct SmartFillOutputSpec: Codable, Hashable, Sendable {
    public let intent: SmartFillRenderIntent
    public let profileFamily: SmartFillOutputProfileFamily
    public let canvas: SmartFillCanvas
    public let codec: SmartFillVideoCodec
    public let bitratePolicy: SmartFillBitratePolicy
    public let frameRatePolicy: SmartFillFrameRatePolicy
    public let audioPolicy: SmartFillAudioPolicy

    public init(
        intent: SmartFillRenderIntent,
        profileFamily: SmartFillOutputProfileFamily,
        canvas: SmartFillCanvas,
        codec: SmartFillVideoCodec,
        bitratePolicy: SmartFillBitratePolicy,
        frameRatePolicy: SmartFillFrameRatePolicy,
        audioPolicy: SmartFillAudioPolicy
    ) {
        self.intent = intent
        self.profileFamily = profileFamily
        self.canvas = canvas
        self.codec = codec
        self.bitratePolicy = bitratePolicy
        self.frameRatePolicy = frameRatePolicy
        self.audioPolicy = audioPolicy
    }
}

public enum SmartFillSaveDestinationKind: String, Codable, Sendable, Hashable, CaseIterable {
    case standaloneOutputCreation = "standalone_output_creation"
    case captureVariantUpdate = "capture_variant_update"
    case saveToPhotos = "save_to_photos"
    case saveToFiles = "save_to_files"
}

public struct SmartFillSavePolicy: Codable, Hashable, Sendable {
    public let destinationKind: SmartFillSaveDestinationKind
    public let directoryHint: SmartFillPathHint?
    public let fileStem: String?

    public init(
        destinationKind: SmartFillSaveDestinationKind,
        directoryHint: SmartFillPathHint? = nil,
        fileStem: String? = nil
    ) throws {
        self.destinationKind = destinationKind
        self.directoryHint = directoryHint
        self.fileStem = try fileStem.map { try STSIdentifierNamingPolicy.validate($0) }
    }
}

public enum SmartFillRequestOrigin: Hashable, Sendable {
    case utilityStandalone
    case captureVariant(takeID: TakeID)
    case captureStandalone(projectID: ProjectID?)
    case directorTimeline(projectID: ProjectID)
    case externalImport
}

extension SmartFillRequestOrigin: Codable {
    private enum CodingKeys: String, CodingKey {
        case kind
        case takeID
        case projectID
    }

    private enum Kind: String, Codable {
        case utilityStandalone = "utility_standalone"
        case captureVariant = "capture_variant"
        case captureStandalone = "capture_standalone"
        case directorTimeline = "director_timeline"
        case externalImport = "external_import"
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let kind = try container.decode(Kind.self, forKey: .kind)

        switch kind {
        case .utilityStandalone:
            self = .utilityStandalone
        case .captureVariant:
            self = .captureVariant(takeID: try container.decode(TakeID.self, forKey: .takeID))
        case .captureStandalone:
            self = .captureStandalone(projectID: try container.decodeIfPresent(ProjectID.self, forKey: .projectID))
        case .directorTimeline:
            self = .directorTimeline(projectID: try container.decode(ProjectID.self, forKey: .projectID))
        case .externalImport:
            self = .externalImport
        }
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        switch self {
        case .utilityStandalone:
            try container.encode(Kind.utilityStandalone, forKey: .kind)
        case let .captureVariant(takeID):
            try container.encode(Kind.captureVariant, forKey: .kind)
            try container.encode(takeID, forKey: .takeID)
        case let .captureStandalone(projectID):
            try container.encode(Kind.captureStandalone, forKey: .kind)
            try container.encodeIfPresent(projectID, forKey: .projectID)
        case let .directorTimeline(projectID):
            try container.encode(Kind.directorTimeline, forKey: .kind)
            try container.encode(projectID, forKey: .projectID)
        case .externalImport:
            try container.encode(Kind.externalImport, forKey: .kind)
        }
    }
}

public struct SmartFillJobRequest: Codable, Hashable, Sendable {
    public let jobID: SmartFillJobID
    public let sourceVideoRef: SmartFillSourceVideoRef
    public let backgroundSource: SmartFillBackgroundSource
    public let style: SmartFillStyle
    public let outputSpec: SmartFillOutputSpec
    public let savePolicy: SmartFillSavePolicy
    public let requestOrigin: SmartFillRequestOrigin
    public let createdAt: Date?

    public init(
        jobID: SmartFillJobID,
        sourceVideoRef: SmartFillSourceVideoRef,
        backgroundSource: SmartFillBackgroundSource,
        style: SmartFillStyle,
        outputSpec: SmartFillOutputSpec,
        savePolicy: SmartFillSavePolicy,
        requestOrigin: SmartFillRequestOrigin,
        createdAt: Date? = nil
    ) {
        self.jobID = jobID
        self.sourceVideoRef = sourceVideoRef
        self.backgroundSource = backgroundSource
        self.style = style
        self.outputSpec = outputSpec
        self.savePolicy = savePolicy
        self.requestOrigin = requestOrigin
        self.createdAt = createdAt
    }
}

public struct SmartFillProgress: Codable, Hashable, Sendable, Comparable {
    public let fractionCompleted: Double

    public init(_ fractionCompleted: Double) {
        self.fractionCompleted = max(0, min(1, fractionCompleted))
    }

    public static func < (lhs: SmartFillProgress, rhs: SmartFillProgress) -> Bool {
        lhs.fractionCompleted < rhs.fractionCompleted
    }
}

public enum SmartFillEventKind: String, Codable, Sendable, Hashable, CaseIterable {
    case queued = "queued"
    case validating = "validating"
    case preparing = "preparing"
    case rendering = "rendering"
    case exporting = "exporting"
    case saving = "saving"
    case completed = "completed"
    case failed = "failed"
    case cancelled = "cancelled"
}

public enum SmartFillOutputKind: String, Codable, Sendable, Hashable, CaseIterable {
    case preview = "preview"
    case export = "export"
    case thumbnail = "thumbnail"
    case diagnostics = "diagnostics"
}

public struct SmartFillOutputRef: Codable, Hashable, Sendable {
    public let outputID: SmartFillOutputID
    public let kind: SmartFillOutputKind
    public let pathHint: SmartFillPathHint
    public let contentType: String
    public let byteCount: Int64?

    public init(
        outputID: SmartFillOutputID,
        kind: SmartFillOutputKind,
        pathHint: SmartFillPathHint,
        contentType: String,
        byteCount: Int64? = nil
    ) throws {
        let normalizedContentType = contentType.trimmingCharacters(in: .whitespacesAndNewlines)

        if normalizedContentType.isEmpty {
            throw SmartFillContractValidationError.emptyValue(label: "output_content_type")
        }

        if let byteCount {
            guard byteCount >= 0 else {
                throw SmartFillContractValidationError.negativeInteger(label: "byte_count", value: Int(byteCount))
            }
        }

        self.outputID = outputID
        self.kind = kind
        self.pathHint = pathHint
        self.contentType = normalizedContentType
        self.byteCount = byteCount
    }
}

public enum SmartFillDiagnosticSeverity: String, Codable, Sendable, Hashable, CaseIterable {
    case info = "info"
    case warning = "warning"
    case error = "error"
}

public struct SmartFillDiagnostic: Codable, Hashable, Sendable {
    public let diagnosticID: SmartFillDiagnosticID
    public let code: String
    public let summary: String
    public let severity: SmartFillDiagnosticSeverity

    public init(
        diagnosticID: SmartFillDiagnosticID,
        code: String,
        summary: String,
        severity: SmartFillDiagnosticSeverity
    ) throws {
        self.diagnosticID = diagnosticID
        self.code = try STSIdentifierNamingPolicy.validate(code)

        let normalizedSummary = summary.trimmingCharacters(in: .whitespacesAndNewlines)
        if normalizedSummary.isEmpty {
            throw SmartFillContractValidationError.emptyValue(label: "diagnostic_summary")
        }

        self.summary = normalizedSummary
        self.severity = severity
    }
}

public enum SmartFillErrorCode: String, Codable, Sendable, Hashable, CaseIterable {
    case invalidInput = "invalid_input"
    case unsupportedSource = "unsupported_source"
    case unsupportedCodec = "unsupported_codec"
    case permissionDenied = "permission_denied"
    case exportFailed = "export_failed"
    case saveFailed = "save_failed"
    case cancelled = "cancelled"
    case insufficientStorage = "insufficient_storage"
    case internalInvariant = "internal_invariant"
}

public struct SmartFillError: Codable, Hashable, Sendable {
    public let code: SmartFillErrorCode
    public let summary: String
    public let isRetryable: Bool
    public let diagnostics: [SmartFillDiagnostic]

    public init(
        code: SmartFillErrorCode,
        summary: String,
        isRetryable: Bool,
        diagnostics: [SmartFillDiagnostic] = []
    ) throws {
        let normalizedSummary = summary.trimmingCharacters(in: .whitespacesAndNewlines)

        if normalizedSummary.isEmpty {
            throw SmartFillContractValidationError.emptyValue(label: "error_summary")
        }

        self.code = code
        self.summary = normalizedSummary
        self.isRetryable = isRetryable
        self.diagnostics = diagnostics
    }
}

public struct SmartFillResult: Codable, Hashable, Sendable {
    public let jobID: SmartFillJobID
    public let outputRefs: [SmartFillOutputRef]
    public let durationMs: Int
    public let diagnostics: [SmartFillDiagnostic]
    public let savedToDestination: Bool

    public init(
        jobID: SmartFillJobID,
        outputRefs: [SmartFillOutputRef],
        durationMs: Int,
        diagnostics: [SmartFillDiagnostic] = [],
        savedToDestination: Bool
    ) throws {
        guard durationMs >= 0 else {
            throw SmartFillContractValidationError.negativeInteger(label: "duration_ms", value: durationMs)
        }

        self.jobID = jobID
        self.outputRefs = outputRefs
        self.durationMs = durationMs
        self.diagnostics = diagnostics
        self.savedToDestination = savedToDestination
    }
}

public struct SmartFillEvent: Codable, Hashable, Sendable {
    public let eventID: SmartFillEventID
    public let jobID: SmartFillJobID
    public let kind: SmartFillEventKind
    public let progress: SmartFillProgress?
    public let result: SmartFillResult?
    public let error: SmartFillError?
    public let occurredAt: Date?

    public init(
        eventID: SmartFillEventID,
        jobID: SmartFillJobID,
        kind: SmartFillEventKind,
        progress: SmartFillProgress? = nil,
        result: SmartFillResult? = nil,
        error: SmartFillError? = nil,
        occurredAt: Date? = nil
    ) throws {
        switch kind {
        case .rendering, .exporting:
            guard progress != nil else {
                throw SmartFillContractValidationError.missingAssociatedValue(label: "progress")
            }
        case .completed:
            guard result != nil else {
                throw SmartFillContractValidationError.missingAssociatedValue(label: "result")
            }
        case .failed:
            guard error != nil else {
                throw SmartFillContractValidationError.missingAssociatedValue(label: "error")
            }
        case .queued, .validating, .preparing, .saving, .cancelled:
            break
        }

        self.eventID = eventID
        self.jobID = jobID
        self.kind = kind
        self.progress = progress
        self.result = result
        self.error = error
        self.occurredAt = occurredAt
    }
}
