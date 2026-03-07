import Foundation

import STSDomain

public enum STSVisionCoreContractVersion: String, Codable, Sendable {
    case v1 = "1.0.0"
}

public enum VisionContractValidationError: Error, Equatable {
    case emptyValue(label: String)
    case absolutePathHint(String)
    case parentTraversal(String)
    case negativeInteger(label: String, value: Int)
    case invalidDouble(label: String, value: Double)
    case outOfUnitRange(label: String, value: Double)
    case outOfSignedUnitRange(label: String, value: Double)
    case invalidNormalizedRect(originX: Double, originY: Double, width: Double, height: Double)
}

public protocol VisionIdentifier: Codable, Hashable, Sendable {
    static var namespace: STSIdentifierNamespace { get }
    var rawValue: String { get }
    init(rawValue: String) throws
}

public extension VisionIdentifier {
    init(_ rawValue: String) throws {
        try self.init(rawValue: rawValue)
    }
}

public struct VisionRequestID: VisionIdentifier {
    public static let namespace = STSIdentifierNamespace("vision-request")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct VisionSubjectID: VisionIdentifier {
    public static let namespace = STSIdentifierNamespace("vision-subject")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct SegmentationObservationID: VisionIdentifier {
    public static let namespace = STSIdentifierNamespace("vision-segmentation")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct VisionDiagnosticID: VisionIdentifier {
    public static let namespace = STSIdentifierNamespace("vision-diagnostic")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct VisionPathHint: Codable, Hashable, Sendable, CustomStringConvertible {
    public let rawValue: String

    public init(_ rawValue: String) throws {
        let trimmed = rawValue.trimmingCharacters(in: .whitespacesAndNewlines)

        if trimmed.isEmpty {
            throw VisionContractValidationError.emptyValue(label: "path_hint")
        }

        if trimmed.hasPrefix("/") {
            throw VisionContractValidationError.absolutePathHint(trimmed)
        }

        let components = trimmed.split(separator: "/").filter { $0 != "." }

        if components.contains("..") {
            throw VisionContractValidationError.parentTraversal(trimmed)
        }

        if components.isEmpty {
            throw VisionContractValidationError.emptyValue(label: "path_hint")
        }

        self.rawValue = components.map(String.init).joined(separator: "/")
    }

    public var description: String {
        rawValue
    }
}

public struct VisionPixelDimensions: Codable, Hashable, Sendable {
    public let width: Int
    public let height: Int

    public init(width: Int, height: Int) throws {
        guard width > 0 else {
            throw VisionContractValidationError.negativeInteger(label: "pixel_width", value: width)
        }

        guard height > 0 else {
            throw VisionContractValidationError.negativeInteger(label: "pixel_height", value: height)
        }

        self.width = width
        self.height = height
    }
}

public struct VisionNormalizedUnitValue: Codable, Hashable, Sendable, Comparable {
    public let rawValue: Double

    public init(_ rawValue: Double, label: String = "normalized_value") throws {
        guard rawValue.isFinite else {
            throw VisionContractValidationError.invalidDouble(label: label, value: rawValue)
        }

        guard (0...1).contains(rawValue) else {
            throw VisionContractValidationError.outOfUnitRange(label: label, value: rawValue)
        }

        self.rawValue = rawValue
    }

    public static func < (lhs: VisionNormalizedUnitValue, rhs: VisionNormalizedUnitValue) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

public struct VisionSignedUnitValue: Codable, Hashable, Sendable, Comparable {
    public let rawValue: Double

    public init(_ rawValue: Double, label: String = "signed_normalized_value") throws {
        guard rawValue.isFinite else {
            throw VisionContractValidationError.invalidDouble(label: label, value: rawValue)
        }

        guard (-1...1).contains(rawValue) else {
            throw VisionContractValidationError.outOfSignedUnitRange(label: label, value: rawValue)
        }

        self.rawValue = rawValue
    }

    public static func < (lhs: VisionSignedUnitValue, rhs: VisionSignedUnitValue) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

public struct VisionConfidence: Codable, Hashable, Sendable, Comparable {
    public let rawValue: Double

    public init(_ rawValue: Double) throws {
        self.rawValue = try VisionNormalizedUnitValue(rawValue, label: "confidence").rawValue
    }

    public static func < (lhs: VisionConfidence, rhs: VisionConfidence) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

public struct VisionNormalizedPoint: Codable, Hashable, Sendable {
    public let x: VisionNormalizedUnitValue
    public let y: VisionNormalizedUnitValue

    public init(x: Double, y: Double) throws {
        self.x = try VisionNormalizedUnitValue(x, label: "point_x")
        self.y = try VisionNormalizedUnitValue(y, label: "point_y")
    }
}

public struct VisionNormalizedSize: Codable, Hashable, Sendable {
    public let width: VisionNormalizedUnitValue
    public let height: VisionNormalizedUnitValue

    public init(width: Double, height: Double) throws {
        self.width = try VisionNormalizedUnitValue(width, label: "size_width")
        self.height = try VisionNormalizedUnitValue(height, label: "size_height")
    }
}

public struct VisionNormalizedRect: Codable, Hashable, Sendable {
    public let origin: VisionNormalizedPoint
    public let size: VisionNormalizedSize

    public init(origin: VisionNormalizedPoint, size: VisionNormalizedSize) throws {
        let maxX = origin.x.rawValue + size.width.rawValue
        let maxY = origin.y.rawValue + size.height.rawValue

        guard maxX <= 1, maxY <= 1 else {
            throw VisionContractValidationError.invalidNormalizedRect(
                originX: origin.x.rawValue,
                originY: origin.y.rawValue,
                width: size.width.rawValue,
                height: size.height.rawValue
            )
        }

        self.origin = origin
        self.size = size
    }
}

public enum VisionCoordinateSpace: String, Codable, Sendable, Hashable, CaseIterable {
    case normalizedSourceImage = "normalized_source_image"
    case normalizedPreviewSurface = "normalized_preview_surface"
    case normalizedRenderCanvas = "normalized_render_canvas"
}

public enum VisionOrientation: String, Codable, Sendable, Hashable, CaseIterable {
    case portrait = "portrait"
    case portraitUpsideDown = "portrait_upside_down"
    case landscapeLeft = "landscape_left"
    case landscapeRight = "landscape_right"
    case square = "square"
    case mixed = "mixed"
}

public struct VisionTemporalWindow: Codable, Hashable, Sendable {
    public let startSeconds: Double
    public let durationSeconds: Double

    public init(startSeconds: Double, durationSeconds: Double) throws {
        guard startSeconds.isFinite, startSeconds >= 0 else {
            throw VisionContractValidationError.invalidDouble(label: "start_seconds", value: startSeconds)
        }

        guard durationSeconds.isFinite, durationSeconds >= 0 else {
            throw VisionContractValidationError.invalidDouble(label: "duration_seconds", value: durationSeconds)
        }

        self.startSeconds = startSeconds
        self.durationSeconds = durationSeconds
    }
}

public enum VisionAnalysisKind: String, Codable, Sendable, Hashable, CaseIterable {
    case subjectObservation = "subject_observation"
    case segmentationObservation = "segmentation_observation"
    case framingAnalysis = "framing_analysis"
    case poseAnalysis = "pose_analysis"
    case motionAnalysis = "motion_analysis"
}

public enum VisionDiagnosticsLevel: String, Codable, Sendable, Hashable, CaseIterable {
    case none = "none"
    case standard = "standard"
    case verbose = "verbose"
}

public struct VisionSourceReference: Codable, Hashable, Sendable {
    public let projectID: ProjectID?
    public let takeID: TakeID?
    public let assetIdentifier: String
    public let pathHint: VisionPathHint?
    public let contentType: String
    public let sourceDimensions: VisionPixelDimensions

    public init(
        projectID: ProjectID? = nil,
        takeID: TakeID? = nil,
        assetIdentifier: String,
        pathHint: VisionPathHint? = nil,
        contentType: String,
        sourceDimensions: VisionPixelDimensions
    ) throws {
        self.projectID = projectID
        self.takeID = takeID
        self.assetIdentifier = try STSIdentifierNamingPolicy.validate(assetIdentifier)

        let normalizedContentType = contentType.trimmingCharacters(in: .whitespacesAndNewlines)
        if normalizedContentType.isEmpty {
            throw VisionContractValidationError.emptyValue(label: "content_type")
        }

        self.pathHint = pathHint
        self.contentType = normalizedContentType
        self.sourceDimensions = sourceDimensions
    }
}

public struct VisionAnalysisRequest: Codable, Hashable, Sendable {
    public let requestID: VisionRequestID
    public let source: VisionSourceReference
    public let requestedAnalyses: Set<VisionAnalysisKind>
    public let coordinateSpace: VisionCoordinateSpace
    public let orientation: VisionOrientation
    public let temporalWindow: VisionTemporalWindow?
    public let minimumConfidence: VisionConfidence
    public let diagnosticsLevel: VisionDiagnosticsLevel
    public let createdAt: Date?

    public init(
        requestID: VisionRequestID,
        source: VisionSourceReference,
        requestedAnalyses: Set<VisionAnalysisKind>,
        coordinateSpace: VisionCoordinateSpace,
        orientation: VisionOrientation,
        temporalWindow: VisionTemporalWindow? = nil,
        minimumConfidence: VisionConfidence,
        diagnosticsLevel: VisionDiagnosticsLevel,
        createdAt: Date? = nil
    ) throws {
        guard !requestedAnalyses.isEmpty else {
            throw VisionContractValidationError.emptyValue(label: "requested_analyses")
        }

        self.requestID = requestID
        self.source = source
        self.requestedAnalyses = requestedAnalyses
        self.coordinateSpace = coordinateSpace
        self.orientation = orientation
        self.temporalWindow = temporalWindow
        self.minimumConfidence = minimumConfidence
        self.diagnosticsLevel = diagnosticsLevel
        self.createdAt = createdAt
    }
}

public struct VisionObservationProvenance: Codable, Hashable, Sendable {
    public let requestID: VisionRequestID
    public let providerIdentifier: String
    public let modelIdentifier: String
    public let generatedAt: Date?

    public init(
        requestID: VisionRequestID,
        providerIdentifier: String,
        modelIdentifier: String,
        generatedAt: Date? = nil
    ) throws {
        self.requestID = requestID
        self.providerIdentifier = try STSIdentifierNamingPolicy.validate(providerIdentifier)
        self.modelIdentifier = try STSIdentifierNamingPolicy.validate(modelIdentifier)
        self.generatedAt = generatedAt
    }
}

public struct VisionAnalysisVersionMarker: Codable, Hashable, Sendable {
    public let contractVersion: STSVisionCoreContractVersion
    public let providerRevision: String?
    public let generatedAt: Date?

    public init(
        contractVersion: STSVisionCoreContractVersion,
        providerRevision: String? = nil,
        generatedAt: Date? = nil
    ) throws {
        self.contractVersion = contractVersion
        self.providerRevision = try providerRevision.map { try STSIdentifierNamingPolicy.validate($0) }
        self.generatedAt = generatedAt
    }
}

public enum VisionDiagnosticSeverity: String, Codable, Sendable, Hashable, CaseIterable {
    case info = "info"
    case warning = "warning"
    case error = "error"
}

public struct VisionDiagnostic: Codable, Hashable, Sendable {
    public let diagnosticID: VisionDiagnosticID
    public let code: String
    public let summary: String
    public let severity: VisionDiagnosticSeverity

    public init(
        diagnosticID: VisionDiagnosticID,
        code: String,
        summary: String,
        severity: VisionDiagnosticSeverity
    ) throws {
        self.diagnosticID = diagnosticID
        self.code = try STSIdentifierNamingPolicy.validate(code)

        let normalizedSummary = summary.trimmingCharacters(in: .whitespacesAndNewlines)
        if normalizedSummary.isEmpty {
            throw VisionContractValidationError.emptyValue(label: "diagnostic_summary")
        }

        self.summary = normalizedSummary
        self.severity = severity
    }
}

public enum VisionSubjectKind: String, Codable, Sendable, Hashable, CaseIterable {
    case person = "person"
    case face = "face"
    case upperBody = "upper_body"
    case fullBody = "full_body"
}

public enum VisionSubjectRole: String, Codable, Sendable, Hashable, CaseIterable {
    case primary = "primary"
    case secondary = "secondary"
    case candidate = "candidate"
}

public struct SubjectObservation: Codable, Hashable, Sendable {
    public let subjectID: VisionSubjectID
    public let kind: VisionSubjectKind
    public let role: VisionSubjectRole
    public let bounds: VisionNormalizedRect
    public let confidence: VisionConfidence
    public let coordinateSpace: VisionCoordinateSpace
    public let orientation: VisionOrientation
    public let provenance: VisionObservationProvenance
    public let temporalWindow: VisionTemporalWindow?

    public init(
        subjectID: VisionSubjectID,
        kind: VisionSubjectKind,
        role: VisionSubjectRole,
        bounds: VisionNormalizedRect,
        confidence: VisionConfidence,
        coordinateSpace: VisionCoordinateSpace,
        orientation: VisionOrientation,
        provenance: VisionObservationProvenance,
        temporalWindow: VisionTemporalWindow? = nil
    ) {
        self.subjectID = subjectID
        self.kind = kind
        self.role = role
        self.bounds = bounds
        self.confidence = confidence
        self.coordinateSpace = coordinateSpace
        self.orientation = orientation
        self.provenance = provenance
        self.temporalWindow = temporalWindow
    }
}

public enum SegmentationMaskEncoding: String, Codable, Sendable, Hashable, CaseIterable {
    case alpha8 = "alpha8"
    case grayscalePNG = "grayscale_png"
    case runLengthEncoded = "run_length_encoded"
}

public struct SegmentationMaskReference: Codable, Hashable, Sendable {
    public let pathHint: VisionPathHint
    public let encoding: SegmentationMaskEncoding
    public let dimensions: VisionPixelDimensions

    public init(pathHint: VisionPathHint, encoding: SegmentationMaskEncoding, dimensions: VisionPixelDimensions) {
        self.pathHint = pathHint
        self.encoding = encoding
        self.dimensions = dimensions
    }
}

public struct SegmentationObservation: Codable, Hashable, Sendable {
    public let observationID: SegmentationObservationID
    public let subjectID: VisionSubjectID?
    public let dominantBounds: VisionNormalizedRect
    public let maskReference: SegmentationMaskReference?
    public let foregroundCoverage: VisionNormalizedUnitValue
    public let confidence: VisionConfidence
    public let coordinateSpace: VisionCoordinateSpace
    public let provenance: VisionObservationProvenance
    public let temporalWindow: VisionTemporalWindow?

    public init(
        observationID: SegmentationObservationID,
        subjectID: VisionSubjectID? = nil,
        dominantBounds: VisionNormalizedRect,
        maskReference: SegmentationMaskReference? = nil,
        foregroundCoverage: VisionNormalizedUnitValue,
        confidence: VisionConfidence,
        coordinateSpace: VisionCoordinateSpace,
        provenance: VisionObservationProvenance,
        temporalWindow: VisionTemporalWindow? = nil
    ) {
        self.observationID = observationID
        self.subjectID = subjectID
        self.dominantBounds = dominantBounds
        self.maskReference = maskReference
        self.foregroundCoverage = foregroundCoverage
        self.confidence = confidence
        self.coordinateSpace = coordinateSpace
        self.provenance = provenance
        self.temporalWindow = temporalWindow
    }
}

public struct FramingAnalysis: Codable, Hashable, Sendable {
    public let requestID: VisionRequestID
    public let primarySubjectID: VisionSubjectID?
    public let recommendedCrop: VisionNormalizedRect
    public let safeSubjectRegion: VisionNormalizedRect
    public let headroom: VisionNormalizedUnitValue
    public let lookRoomBias: VisionSignedUnitValue
    public let confidence: VisionConfidence
    public let diagnostics: [VisionDiagnostic]
    public let versionMarker: VisionAnalysisVersionMarker

    public init(
        requestID: VisionRequestID,
        primarySubjectID: VisionSubjectID? = nil,
        recommendedCrop: VisionNormalizedRect,
        safeSubjectRegion: VisionNormalizedRect,
        headroom: VisionNormalizedUnitValue,
        lookRoomBias: VisionSignedUnitValue,
        confidence: VisionConfidence,
        diagnostics: [VisionDiagnostic] = [],
        versionMarker: VisionAnalysisVersionMarker
    ) {
        self.requestID = requestID
        self.primarySubjectID = primarySubjectID
        self.recommendedCrop = recommendedCrop
        self.safeSubjectRegion = safeSubjectRegion
        self.headroom = headroom
        self.lookRoomBias = lookRoomBias
        self.confidence = confidence
        self.diagnostics = diagnostics
        self.versionMarker = versionMarker
    }
}

public struct VisionJointName: RawRepresentable, Codable, Hashable, Sendable, ExpressibleByStringLiteral {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = STSIdentifierNamingPolicy.canonicalized(rawValue)
            .replacingOccurrences(of: " ", with: "_")
    }

    public init(stringLiteral value: StringLiteralType) {
        self.init(rawValue: value)
    }

    public static let nose: VisionJointName = "nose"
    public static let neck: VisionJointName = "neck"
    public static let leftShoulder: VisionJointName = "left_shoulder"
    public static let rightShoulder: VisionJointName = "right_shoulder"
    public static let leftHip: VisionJointName = "left_hip"
    public static let rightHip: VisionJointName = "right_hip"
}

public struct PoseJointObservation: Codable, Hashable, Sendable {
    public let jointName: VisionJointName
    public let point: VisionNormalizedPoint
    public let confidence: VisionConfidence
    public let isTracked: Bool

    public init(
        jointName: VisionJointName,
        point: VisionNormalizedPoint,
        confidence: VisionConfidence,
        isTracked: Bool = true
    ) {
        self.jointName = jointName
        self.point = point
        self.confidence = confidence
        self.isTracked = isTracked
    }
}

public enum VisionPostureClass: String, Codable, Sendable, Hashable, CaseIterable {
    case standing = "standing"
    case seated = "seated"
    case crouched = "crouched"
    case prone = "prone"
    case unknown = "unknown"
}

public enum VisionFacingDirection: String, Codable, Sendable, Hashable, CaseIterable {
    case front = "front"
    case left = "left"
    case right = "right"
    case back = "back"
    case unknown = "unknown"
}

public struct PoseAnalysis: Codable, Hashable, Sendable {
    public let requestID: VisionRequestID
    public let primarySubjectID: VisionSubjectID?
    public let posture: VisionPostureClass
    public let facingDirection: VisionFacingDirection
    public let joints: [PoseJointObservation]
    public let confidence: VisionConfidence
    public let provenance: VisionObservationProvenance
    public let temporalWindow: VisionTemporalWindow?
    public let diagnostics: [VisionDiagnostic]

    public init(
        requestID: VisionRequestID,
        primarySubjectID: VisionSubjectID? = nil,
        posture: VisionPostureClass,
        facingDirection: VisionFacingDirection,
        joints: [PoseJointObservation],
        confidence: VisionConfidence,
        provenance: VisionObservationProvenance,
        temporalWindow: VisionTemporalWindow? = nil,
        diagnostics: [VisionDiagnostic] = []
    ) {
        self.requestID = requestID
        self.primarySubjectID = primarySubjectID
        self.posture = posture
        self.facingDirection = facingDirection
        self.joints = joints
        self.confidence = confidence
        self.provenance = provenance
        self.temporalWindow = temporalWindow
        self.diagnostics = diagnostics
    }
}

public enum VisionMotionClass: String, Codable, Sendable, Hashable, CaseIterable {
    case still = "still"
    case subtle = "subtle"
    case walking = "walking"
    case gesturing = "gesturing"
    case highMotion = "high_motion"
}

public enum VisionCameraMotionClass: String, Codable, Sendable, Hashable, CaseIterable {
    case staticCamera = "static_camera"
    case panTilt = "pan_tilt"
    case handheld = "handheld"
    case reframing = "reframing"
}

public struct MotionAnalysis: Codable, Hashable, Sendable {
    public let requestID: VisionRequestID
    public let primarySubjectID: VisionSubjectID?
    public let motionClass: VisionMotionClass
    public let cameraMotionClass: VisionCameraMotionClass
    public let averageVelocityNormalizedUnitsPerSecond: Double
    public let peakVelocityNormalizedUnitsPerSecond: Double
    public let stability: VisionNormalizedUnitValue
    public let confidence: VisionConfidence
    public let temporalWindow: VisionTemporalWindow?
    public let diagnostics: [VisionDiagnostic]

    public init(
        requestID: VisionRequestID,
        primarySubjectID: VisionSubjectID? = nil,
        motionClass: VisionMotionClass,
        cameraMotionClass: VisionCameraMotionClass,
        averageVelocityNormalizedUnitsPerSecond: Double,
        peakVelocityNormalizedUnitsPerSecond: Double,
        stability: VisionNormalizedUnitValue,
        confidence: VisionConfidence,
        temporalWindow: VisionTemporalWindow? = nil,
        diagnostics: [VisionDiagnostic] = []
    ) throws {
        guard averageVelocityNormalizedUnitsPerSecond.isFinite, averageVelocityNormalizedUnitsPerSecond >= 0 else {
            throw VisionContractValidationError.invalidDouble(
                label: "average_velocity_normalized_units_per_second",
                value: averageVelocityNormalizedUnitsPerSecond
            )
        }

        guard peakVelocityNormalizedUnitsPerSecond.isFinite, peakVelocityNormalizedUnitsPerSecond >= 0 else {
            throw VisionContractValidationError.invalidDouble(
                label: "peak_velocity_normalized_units_per_second",
                value: peakVelocityNormalizedUnitsPerSecond
            )
        }

        self.requestID = requestID
        self.primarySubjectID = primarySubjectID
        self.motionClass = motionClass
        self.cameraMotionClass = cameraMotionClass
        self.averageVelocityNormalizedUnitsPerSecond = averageVelocityNormalizedUnitsPerSecond
        self.peakVelocityNormalizedUnitsPerSecond = peakVelocityNormalizedUnitsPerSecond
        self.stability = stability
        self.confidence = confidence
        self.temporalWindow = temporalWindow
        self.diagnostics = diagnostics
    }
}
