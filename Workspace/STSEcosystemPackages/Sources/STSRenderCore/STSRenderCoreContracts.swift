import Foundation

import STSDomain

public enum STSRenderCoreContractVersion: String, Codable, Sendable {
    case v1 = "1.0.0"
}

public enum RenderContractValidationError: Error, Equatable {
    case emptyValue(label: String)
    case absolutePathHint(String)
    case parentTraversal(String)
    case negativeInteger(label: String, value: Int)
    case invalidPositiveDouble(label: String, value: Double)
    case missingAssociatedValue(label: String)
}

public protocol RenderIdentifier: Codable, Hashable, Sendable {
    static var namespace: STSIdentifierNamespace { get }
    var rawValue: String { get }
    init(rawValue: String) throws
}

public extension RenderIdentifier {
    init(_ rawValue: String) throws {
        try self.init(rawValue: rawValue)
    }
}

public struct OutputProfileID: RenderIdentifier {
    public static let namespace = STSIdentifierNamespace("render-profile")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct RenderRequestID: RenderIdentifier {
    public static let namespace = STSIdentifierNamespace("render-request")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct RenderOutputID: RenderIdentifier {
    public static let namespace = STSIdentifierNamespace("render-output")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct RenderDiagnosticID: RenderIdentifier {
    public static let namespace = STSIdentifierNamespace("render-diagnostic")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct RenderGraphVersion: RawRepresentable, Codable, Hashable, Sendable, Comparable {
    public let rawValue: Int

    public init?(rawValue: Int) {
        guard rawValue >= 0 else {
            return nil
        }

        self.rawValue = rawValue
    }

    public init(validating rawValue: Int) throws {
        guard rawValue >= 0 else {
            throw RenderContractValidationError.negativeInteger(label: "graph_version", value: rawValue)
        }

        self.rawValue = rawValue
    }

    public static func < (lhs: RenderGraphVersion, rhs: RenderGraphVersion) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

public struct RenderPathHint: Codable, Hashable, Sendable, CustomStringConvertible {
    public let rawValue: String

    public init(_ rawValue: String) throws {
        let trimmed = rawValue.trimmingCharacters(in: .whitespacesAndNewlines)

        if trimmed.isEmpty {
            throw RenderContractValidationError.emptyValue(label: "path_hint")
        }

        if trimmed.hasPrefix("/") {
            throw RenderContractValidationError.absolutePathHint(trimmed)
        }

        let components = trimmed.split(separator: "/").filter { $0 != "." }

        if components.contains("..") {
            throw RenderContractValidationError.parentTraversal(trimmed)
        }

        if components.isEmpty {
            throw RenderContractValidationError.emptyValue(label: "path_hint")
        }

        self.rawValue = components.map(String.init).joined(separator: "/")
    }

    public var description: String {
        rawValue
    }
}

public struct RenderDimensions: Codable, Hashable, Sendable {
    public let width: Int
    public let height: Int

    public init(width: Int, height: Int) throws {
        guard width > 0 else {
            throw RenderContractValidationError.negativeInteger(label: "render_width", value: width)
        }

        guard height > 0 else {
            throw RenderContractValidationError.negativeInteger(label: "render_height", value: height)
        }

        self.width = width
        self.height = height
    }
}

public enum RenderIntent: String, Codable, Sendable, Hashable, CaseIterable {
    case livePreview = "live_preview"
    case reviewPreview = "review_preview"
    case thumbnail = "thumbnail"
    case export = "export"
    case proxyGeneration = "proxy_generation"
    case analysisPass = "analysis_pass"
}

public extension RenderIntent {
    var isPreviewIntent: Bool {
        switch self {
        case .livePreview, .reviewPreview, .thumbnail:
            return true
        case .export, .proxyGeneration, .analysisPass:
            return false
        }
    }
}

public enum DiagnosticsLevel: String, Codable, Sendable, Hashable, CaseIterable {
    case none = "none"
    case failuresOnly = "failures_only"
    case standard = "standard"
    case verbose = "verbose"
}

public enum VideoCodec: String, Codable, Sendable, Hashable, CaseIterable {
    case h264 = "h264"
    case hevc = "hevc"
    case proRes422HQ = "prores_422_hq"
    case proRes4444 = "prores_4444"
    case jpeg = "jpeg"
    case png = "png"
    case passthrough = "passthrough"
}

public enum ContainerFormat: String, Codable, Sendable, Hashable, CaseIterable {
    case mp4 = "mp4"
    case mov = "mov"
    case jpegSequence = "jpeg_sequence"
    case pngSequence = "png_sequence"
    case sourceCompatible = "source_compatible"
}

public enum ResolutionPolicyMode: String, Codable, Sendable, Hashable {
    case matchSource = "match_source"
    case fixed = "fixed"
    case fitWithin = "fit_within"
    case longestEdge = "longest_edge"
}

public struct ResolutionPolicy: Codable, Hashable, Sendable {
    public let mode: ResolutionPolicyMode
    public let targetDimensions: RenderDimensions?
    public let longestEdge: Int?
    public let maintainsAspectRatio: Bool

    public init(
        mode: ResolutionPolicyMode,
        targetDimensions: RenderDimensions? = nil,
        longestEdge: Int? = nil,
        maintainsAspectRatio: Bool = true
    ) throws {
        switch mode {
        case .matchSource:
            break
        case .fixed, .fitWithin:
            guard targetDimensions != nil else {
                throw RenderContractValidationError.missingAssociatedValue(label: "target_dimensions")
            }
        case .longestEdge:
            guard let longestEdge else {
                throw RenderContractValidationError.missingAssociatedValue(label: "longest_edge")
            }

            guard longestEdge > 0 else {
                throw RenderContractValidationError.negativeInteger(label: "longest_edge", value: longestEdge)
            }
        }

        self.mode = mode
        self.targetDimensions = targetDimensions
        self.longestEdge = longestEdge
        self.maintainsAspectRatio = maintainsAspectRatio
    }
}

public enum BitratePolicyMode: String, Codable, Sendable, Hashable {
    case sourcePreserving = "source_preserving"
    case targetKbps = "target_kbps"
    case cappedKbps = "capped_kbps"
}

public struct BitratePolicy: Codable, Hashable, Sendable {
    public let mode: BitratePolicyMode
    public let kilobitsPerSecond: Int?

    public init(mode: BitratePolicyMode, kilobitsPerSecond: Int? = nil) throws {
        switch mode {
        case .sourcePreserving:
            break
        case .targetKbps, .cappedKbps:
            guard let kilobitsPerSecond else {
                throw RenderContractValidationError.missingAssociatedValue(label: "kilobits_per_second")
            }

            guard kilobitsPerSecond > 0 else {
                throw RenderContractValidationError.negativeInteger(
                    label: "kilobits_per_second",
                    value: kilobitsPerSecond
                )
            }
        }

        self.mode = mode
        self.kilobitsPerSecond = kilobitsPerSecond
    }
}

public enum FrameRatePolicyMode: String, Codable, Sendable, Hashable {
    case matchSource = "match_source"
    case fixed = "fixed"
    case capped = "capped"
}

public struct FrameRatePolicy: Codable, Hashable, Sendable {
    public let mode: FrameRatePolicyMode
    public let framesPerSecond: Double?

    public init(mode: FrameRatePolicyMode, framesPerSecond: Double? = nil) throws {
        switch mode {
        case .matchSource:
            break
        case .fixed, .capped:
            guard let framesPerSecond else {
                throw RenderContractValidationError.missingAssociatedValue(label: "frames_per_second")
            }

            guard framesPerSecond.isFinite, framesPerSecond > 0 else {
                throw RenderContractValidationError.invalidPositiveDouble(
                    label: "frames_per_second",
                    value: framesPerSecond
                )
            }
        }

        self.mode = mode
        self.framesPerSecond = framesPerSecond
    }
}

public enum AudioCodec: String, Codable, Sendable, Hashable, CaseIterable {
    case aac = "aac"
    case linearPCM = "linear_pcm"
    case opus = "opus"
    case passthrough = "passthrough"
}

public enum AudioChannelLayout: String, Codable, Sendable, Hashable, CaseIterable {
    case mono = "mono"
    case stereo = "stereo"
    case surround51 = "surround_5_1"
    case sourcePreserving = "source_preserving"
}

public struct AudioPolicy: Codable, Hashable, Sendable {
    public let codec: AudioCodec
    public let channelLayout: AudioChannelLayout
    public let sampleRateHz: Int
    public let kilobitsPerSecond: Int?

    public init(
        codec: AudioCodec,
        channelLayout: AudioChannelLayout,
        sampleRateHz: Int,
        kilobitsPerSecond: Int? = nil
    ) throws {
        guard sampleRateHz > 0 else {
            throw RenderContractValidationError.negativeInteger(label: "sample_rate_hz", value: sampleRateHz)
        }

        if let kilobitsPerSecond {
            guard kilobitsPerSecond > 0 else {
                throw RenderContractValidationError.negativeInteger(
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

public enum RenderColorSpace: String, Codable, Sendable, Hashable, CaseIterable {
    case sRGB = "srgb"
    case rec709 = "rec_709"
    case displayP3 = "display_p3"
    case rec2020 = "rec_2020"
    case sourcePreserving = "source_preserving"
}

public enum RenderDynamicRange: String, Codable, Sendable, Hashable, CaseIterable {
    case standardDynamicRange = "standard_dynamic_range"
    case highDynamicRange = "high_dynamic_range"
    case sourcePreserving = "source_preserving"
}

public struct ColorPolicy: Codable, Hashable, Sendable {
    public let colorSpace: RenderColorSpace
    public let dynamicRange: RenderDynamicRange
    public let preservesAlpha: Bool

    public init(
        colorSpace: RenderColorSpace,
        dynamicRange: RenderDynamicRange,
        preservesAlpha: Bool = false
    ) {
        self.colorSpace = colorSpace
        self.dynamicRange = dynamicRange
        self.preservesAlpha = preservesAlpha
    }
}

public struct OutputProfile: Codable, Hashable, Sendable {
    public let profileID: OutputProfileID
    public let displayName: String
    public let codec: VideoCodec
    public let container: ContainerFormat
    public let resolutionPolicy: ResolutionPolicy
    public let bitratePolicy: BitratePolicy
    public let frameRatePolicy: FrameRatePolicy
    public let audioPolicy: AudioPolicy
    public let colorPolicy: ColorPolicy

    public init(
        profileID: OutputProfileID,
        displayName: String,
        codec: VideoCodec,
        container: ContainerFormat,
        resolutionPolicy: ResolutionPolicy,
        bitratePolicy: BitratePolicy,
        frameRatePolicy: FrameRatePolicy,
        audioPolicy: AudioPolicy,
        colorPolicy: ColorPolicy
    ) throws {
        let normalizedName = displayName.trimmingCharacters(in: .whitespacesAndNewlines)

        if normalizedName.isEmpty {
            throw RenderContractValidationError.emptyValue(label: "display_name")
        }

        self.profileID = profileID
        self.displayName = normalizedName
        self.codec = codec
        self.container = container
        self.resolutionPolicy = resolutionPolicy
        self.bitratePolicy = bitratePolicy
        self.frameRatePolicy = frameRatePolicy
        self.audioPolicy = audioPolicy
        self.colorPolicy = colorPolicy
    }
}

public extension OutputProfile {
    static let reviewShare = try! OutputProfile(
        profileID: OutputProfileID(rawValue: "render-profile-review-share"),
        displayName: "Review Share",
        codec: .h264,
        container: .mp4,
        resolutionPolicy: ResolutionPolicy(
            mode: .fitWithin,
            targetDimensions: try RenderDimensions(width: 1280, height: 720)
        ),
        bitratePolicy: BitratePolicy(mode: .targetKbps, kilobitsPerSecond: 4_000),
        frameRatePolicy: FrameRatePolicy(mode: .capped, framesPerSecond: 30),
        audioPolicy: AudioPolicy(
            codec: .aac,
            channelLayout: .stereo,
            sampleRateHz: 48_000,
            kilobitsPerSecond: 160
        ),
        colorPolicy: ColorPolicy(colorSpace: .rec709, dynamicRange: .standardDynamicRange)
    )

    static let balanced1080p = try! OutputProfile(
        profileID: OutputProfileID(rawValue: "render-profile-balanced-1080p"),
        displayName: "Balanced 1080p",
        codec: .h264,
        container: .mp4,
        resolutionPolicy: ResolutionPolicy(
            mode: .fixed,
            targetDimensions: try RenderDimensions(width: 1920, height: 1080)
        ),
        bitratePolicy: BitratePolicy(mode: .targetKbps, kilobitsPerSecond: 10_000),
        frameRatePolicy: FrameRatePolicy(mode: .fixed, framesPerSecond: 30),
        audioPolicy: AudioPolicy(
            codec: .aac,
            channelLayout: .stereo,
            sampleRateHz: 48_000,
            kilobitsPerSecond: 192
        ),
        colorPolicy: ColorPolicy(colorSpace: .rec709, dynamicRange: .standardDynamicRange)
    )

    static let highQualityMaster = try! OutputProfile(
        profileID: OutputProfileID(rawValue: "render-profile-high-quality-master"),
        displayName: "High Quality Master",
        codec: .proRes422HQ,
        container: .mov,
        resolutionPolicy: ResolutionPolicy(mode: .matchSource),
        bitratePolicy: BitratePolicy(mode: .sourcePreserving),
        frameRatePolicy: FrameRatePolicy(mode: .matchSource),
        audioPolicy: AudioPolicy(codec: .linearPCM, channelLayout: .stereo, sampleRateHz: 48_000),
        colorPolicy: ColorPolicy(colorSpace: .displayP3, dynamicRange: .highDynamicRange)
    )

    static let sourcePreserving = try! OutputProfile(
        profileID: OutputProfileID(rawValue: "render-profile-source-preserving"),
        displayName: "Source Preserving",
        codec: .passthrough,
        container: .sourceCompatible,
        resolutionPolicy: ResolutionPolicy(mode: .matchSource),
        bitratePolicy: BitratePolicy(mode: .sourcePreserving),
        frameRatePolicy: FrameRatePolicy(mode: .matchSource),
        audioPolicy: AudioPolicy(codec: .passthrough, channelLayout: .sourcePreserving, sampleRateHz: 48_000),
        colorPolicy: ColorPolicy(colorSpace: .sourcePreserving, dynamicRange: .sourcePreserving)
    )

    static let builtInProfiles: [OutputProfile] = [
        .reviewShare,
        .balanced1080p,
        .highQualityMaster,
        .sourcePreserving,
    ]
}

public enum OutputNamingStrategy: String, Codable, Sendable, Hashable {
    case preserveSourceStem = "preserve_source_stem"
    case requestIdentifier = "request_identifier"
    case projectIntentVersion = "project_intent_version"
    case explicitStem = "explicit_stem"
}

public struct OutputNamingPolicy: Codable, Hashable, Sendable {
    public let strategy: OutputNamingStrategy
    public let explicitStem: String?
    public let includeGraphVersionSuffix: Bool

    public init(
        strategy: OutputNamingStrategy,
        explicitStem: String? = nil,
        includeGraphVersionSuffix: Bool = true
    ) throws {
        switch strategy {
        case .explicitStem:
            guard let explicitStem else {
                throw RenderContractValidationError.missingAssociatedValue(label: "explicit_stem")
            }

            self.explicitStem = try STSIdentifierNamingPolicy.validate(explicitStem)
        case .preserveSourceStem, .requestIdentifier, .projectIntentVersion:
            self.explicitStem = nil
        }

        self.strategy = strategy
        self.includeGraphVersionSuffix = includeGraphVersionSuffix
    }
}

public enum DestinationScope: String, Codable, Sendable, Hashable, CaseIterable {
    case previewCache = "preview_cache"
    case projectDerivedArtifacts = "project_derived_artifacts"
    case projectExports = "project_exports"
    case temporaryScratch = "temporary_scratch"
    case externalShare = "external_share"
}

public enum ExistingFilePolicy: String, Codable, Sendable, Hashable, CaseIterable {
    case replace = "replace"
    case uniquify = "uniquify"
    case failIfExists = "fail_if_exists"
}

public struct DestinationPolicy: Codable, Hashable, Sendable {
    public let scope: DestinationScope
    public let directoryHint: RenderPathHint?
    public let namingPolicy: OutputNamingPolicy
    public let existingFilePolicy: ExistingFilePolicy

    public init(
        scope: DestinationScope,
        directoryHint: RenderPathHint? = nil,
        namingPolicy: OutputNamingPolicy,
        existingFilePolicy: ExistingFilePolicy = .uniquify
    ) {
        self.scope = scope
        self.directoryHint = directoryHint
        self.namingPolicy = namingPolicy
        self.existingFilePolicy = existingFilePolicy
    }
}

public struct RenderRequest: Codable, Hashable, Sendable {
    public let requestID: RenderRequestID
    public let projectID: ProjectID
    public let graphVersion: RenderGraphVersion
    public let intent: RenderIntent
    public let outputProfileID: OutputProfileID?
    public let destinationPolicy: DestinationPolicy
    public let diagnosticsLevel: DiagnosticsLevel
    public let submittedAt: Date?

    public init(
        requestID: RenderRequestID,
        projectID: ProjectID,
        graphVersion: RenderGraphVersion,
        intent: RenderIntent,
        outputProfileID: OutputProfileID? = nil,
        destinationPolicy: DestinationPolicy,
        diagnosticsLevel: DiagnosticsLevel,
        submittedAt: Date? = nil
    ) {
        self.requestID = requestID
        self.projectID = projectID
        self.graphVersion = graphVersion
        self.intent = intent
        self.outputProfileID = outputProfileID
        self.destinationPolicy = destinationPolicy
        self.diagnosticsLevel = diagnosticsLevel
        self.submittedAt = submittedAt
    }
}

public enum RenderStatus: String, Codable, Sendable, Hashable, CaseIterable {
    case succeeded = "succeeded"
    case succeededWithWarnings = "succeeded_with_warnings"
    case failed = "failed"
    case canceled = "canceled"
    case skipped = "skipped"
}

public enum RenderOutputKind: String, Codable, Sendable, Hashable, CaseIterable {
    case previewAsset = "preview_asset"
    case thumbnail = "thumbnail"
    case proxyAsset = "proxy_asset"
    case exportAsset = "export_asset"
    case diagnosticsBundle = "diagnostics_bundle"
    case analysisReport = "analysis_report"
}

public struct RenderOutputRef: Codable, Hashable, Sendable {
    public let outputID: RenderOutputID
    public let kind: RenderOutputKind
    public let pathHint: RenderPathHint
    public let contentType: String
    public let byteCount: Int64?

    public init(
        outputID: RenderOutputID,
        kind: RenderOutputKind,
        pathHint: RenderPathHint,
        contentType: String,
        byteCount: Int64? = nil
    ) throws {
        let normalizedContentType = contentType.trimmingCharacters(in: .whitespacesAndNewlines)

        if normalizedContentType.isEmpty {
            throw RenderContractValidationError.emptyValue(label: "content_type")
        }

        if let byteCount {
            guard byteCount >= 0 else {
                throw RenderContractValidationError.negativeInteger(label: "byte_count", value: Int(byteCount))
            }
        }

        self.outputID = outputID
        self.kind = kind
        self.pathHint = pathHint
        self.contentType = normalizedContentType
        self.byteCount = byteCount
    }
}

public enum RenderDiagnosticSeverity: String, Codable, Sendable, Hashable, CaseIterable {
    case info = "info"
    case warning = "warning"
    case error = "error"
}

public enum RenderStage: String, Codable, Sendable, Hashable, CaseIterable {
    case graphResolution = "graph_resolution"
    case profileResolution = "profile_resolution"
    case assetInspection = "asset_inspection"
    case compositionPlanning = "composition_planning"
    case frameRender = "frame_render"
    case audioMix = "audio_mix"
    case packaging = "packaging"
    case finalization = "finalization"
}

public struct RenderDiagnostic: Codable, Hashable, Sendable {
    public let diagnosticID: RenderDiagnosticID
    public let code: String
    public let summary: String
    public let severity: RenderDiagnosticSeverity
    public let stage: RenderStage?
    public let graphVersion: RenderGraphVersion
    public let relatedAssetIdentifiers: [String]

    public init(
        diagnosticID: RenderDiagnosticID,
        code: String,
        summary: String,
        severity: RenderDiagnosticSeverity,
        stage: RenderStage? = nil,
        graphVersion: RenderGraphVersion,
        relatedAssetIdentifiers: [String] = []
    ) throws {
        let normalizedCode = try STSIdentifierNamingPolicy.validate(code)
        let normalizedSummary = summary.trimmingCharacters(in: .whitespacesAndNewlines)

        if normalizedSummary.isEmpty {
            throw RenderContractValidationError.emptyValue(label: "summary")
        }

        self.diagnosticID = diagnosticID
        self.code = normalizedCode
        self.summary = normalizedSummary
        self.severity = severity
        self.stage = stage
        self.graphVersion = graphVersion
        self.relatedAssetIdentifiers = relatedAssetIdentifiers.map(STSIdentifierNamingPolicy.canonicalized)
    }
}

public struct RenderStageTiming: Codable, Hashable, Sendable {
    public let stage: RenderStage
    public let durationMilliseconds: Int

    public init(stage: RenderStage, durationMilliseconds: Int) throws {
        guard durationMilliseconds >= 0 else {
            throw RenderContractValidationError.negativeInteger(
                label: "duration_milliseconds",
                value: durationMilliseconds
            )
        }

        self.stage = stage
        self.durationMilliseconds = durationMilliseconds
    }
}

public struct RenderTiming: Codable, Hashable, Sendable {
    public let startedAt: Date?
    public let finishedAt: Date?
    public let wallClockMilliseconds: Int
    public let stageTimings: [RenderStageTiming]

    public init(
        startedAt: Date? = nil,
        finishedAt: Date? = nil,
        wallClockMilliseconds: Int,
        stageTimings: [RenderStageTiming] = []
    ) throws {
        guard wallClockMilliseconds >= 0 else {
            throw RenderContractValidationError.negativeInteger(
                label: "wall_clock_milliseconds",
                value: wallClockMilliseconds
            )
        }

        self.startedAt = startedAt
        self.finishedAt = finishedAt
        self.wallClockMilliseconds = wallClockMilliseconds
        self.stageTimings = stageTimings
    }
}

public struct RenderResult: Codable, Hashable, Sendable {
    public let requestID: RenderRequestID
    public let status: RenderStatus
    public let outputRefs: [RenderOutputRef]
    public let diagnostics: [RenderDiagnostic]
    public let timing: RenderTiming

    public init(
        requestID: RenderRequestID,
        status: RenderStatus,
        outputRefs: [RenderOutputRef] = [],
        diagnostics: [RenderDiagnostic] = [],
        timing: RenderTiming
    ) {
        self.requestID = requestID
        self.status = status
        self.outputRefs = outputRefs
        self.diagnostics = diagnostics
        self.timing = timing
    }
}
