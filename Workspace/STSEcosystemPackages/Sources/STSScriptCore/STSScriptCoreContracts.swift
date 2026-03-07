import Foundation

import STSDomain

public enum STSScriptCoreContractVersion: String, Codable, Sendable {
    case v1 = "1.0.0"
}

public protocol ScriptScopedIdentifier: Codable, Hashable, Sendable {
    var rawValue: String { get }
    init(rawValue: String) throws
}

public extension ScriptScopedIdentifier {
    init(_ rawValue: String) throws {
        self = try Self(rawValue: rawValue)
    }

    static func make(_ rawValue: String) -> Result<Self, STSIdentifierValidationError> {
        do {
            return .success(try Self(rawValue: rawValue))
        } catch let error as STSIdentifierValidationError {
            return .failure(error)
        } catch {
            return .failure(.emptyValue)
        }
    }
}

public struct ScriptVersionID: ScriptScopedIdentifier {
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue)
    }
}

public struct ScriptRoleID: ScriptScopedIdentifier {
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue)
    }
}

public struct ScriptSectionID: ScriptScopedIdentifier {
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue)
    }
}

public struct ScriptSegmentID: ScriptScopedIdentifier {
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue)
    }
}

public struct ScriptAnchorID: ScriptScopedIdentifier {
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue)
    }
}

public struct ScriptSourceType: RawRepresentable, Codable, Hashable, Sendable, ExpressibleByStringLiteral {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = ScriptSourceType.canonicalize(rawValue)
    }

    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }

    public static let legacySlatePromptText: ScriptSourceType = "legacy_slate_prompt_text"
    public static let plainTextImport: ScriptSourceType = "plain_text_import"
    public static let pastedText: ScriptSourceType = "pasted_text"
    public static let parsedDocumentImport: ScriptSourceType = "parsed_document_import"

    private static func canonicalize(_ rawValue: String) -> String {
        STSIdentifierNamingPolicy.canonicalized(rawValue)
            .replacingOccurrences(of: " ", with: "_")
    }
}

public enum ScriptRoleType: Hashable, Sendable {
    case actor
    case reader
    case direction
    case stageNote
    case sceneHeading
    case custom(String)
}

extension ScriptRoleType: Codable {
    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        let rawValue = try container.decode(String.self)

        switch rawValue {
        case "actor":
            self = .actor
        case "reader":
            self = .reader
        case "direction":
            self = .direction
        case "stageNote":
            self = .stageNote
        case "sceneHeading":
            self = .sceneHeading
        default:
            if rawValue.hasPrefix("custom:") {
                self = .custom(String(rawValue.dropFirst("custom:".count)))
            } else {
                self = .custom(rawValue)
            }
        }
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(serializedValue)
    }

    private var serializedValue: String {
        switch self {
        case .actor:
            return "actor"
        case .reader:
            return "reader"
        case .direction:
            return "direction"
        case .stageNote:
            return "stageNote"
        case .sceneHeading:
            return "sceneHeading"
        case let .custom(value):
            return "custom:\(STSIdentifierNamingPolicy.canonicalized(value).replacingOccurrences(of: " ", with: "_"))"
        }
    }
}

public struct ScriptRole: Codable, Hashable, Sendable {
    public let roleID: ScriptRoleID
    public let displayName: String
    public let roleType: ScriptRoleType
    public let sortOrder: Int

    public init(
        roleID: ScriptRoleID,
        displayName: String,
        roleType: ScriptRoleType,
        sortOrder: Int
    ) {
        self.roleID = roleID
        self.displayName = displayName
        self.roleType = roleType
        self.sortOrder = sortOrder
    }
}

public struct ScriptSection: Codable, Hashable, Sendable {
    public let sectionID: ScriptSectionID
    public let title: String
    public let startSegmentID: ScriptSegmentID
    public let endSegmentID: ScriptSegmentID

    public init(
        sectionID: ScriptSectionID,
        title: String,
        startSegmentID: ScriptSegmentID,
        endSegmentID: ScriptSegmentID
    ) {
        self.sectionID = sectionID
        self.title = title
        self.startSegmentID = startSegmentID
        self.endSegmentID = endSegmentID
    }
}

public struct ScriptToken: Codable, Hashable, Sendable {
    public let ordinal: Int
    public let text: String
    public let normalizedText: String

    public init(ordinal: Int, text: String, normalizedText: String? = nil) {
        self.ordinal = ordinal
        self.text = text
        self.normalizedText = normalizedText ?? STSIdentifierNamingPolicy.canonicalized(text)
    }
}

public struct ScriptCueMetadataEntry: Codable, Hashable, Sendable {
    public let key: String
    public let value: String

    public init(key: String, value: String) {
        self.key = STSIdentifierNamingPolicy.canonicalized(key).replacingOccurrences(of: " ", with: "_")
        self.value = value.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}

public struct ScriptCueMetadata: Codable, Hashable, Sendable {
    public let entries: [ScriptCueMetadataEntry]

    public init(entries: [ScriptCueMetadataEntry] = []) {
        self.entries = entries
    }

    public static let empty = ScriptCueMetadata()
}

public struct ScriptSegment: Codable, Hashable, Sendable {
    public let segmentID: ScriptSegmentID
    public let sectionID: ScriptSectionID
    public let roleID: ScriptRoleID
    public let ordinal: Int
    public let canonicalText: String
    public let normalizedText: String
    public let tokens: [ScriptToken]
    public let cueMetadata: ScriptCueMetadata

    public init(
        segmentID: ScriptSegmentID,
        sectionID: ScriptSectionID,
        roleID: ScriptRoleID,
        ordinal: Int,
        canonicalText: String,
        normalizedText: String? = nil,
        tokens: [ScriptToken],
        cueMetadata: ScriptCueMetadata = .empty
    ) {
        self.segmentID = segmentID
        self.sectionID = sectionID
        self.roleID = roleID
        self.ordinal = ordinal
        self.canonicalText = canonicalText
        self.normalizedText = normalizedText ?? STSIdentifierNamingPolicy.canonicalized(canonicalText)
        self.tokens = tokens
        self.cueMetadata = cueMetadata
    }
}

public enum ScriptTokenRangeError: Error, Equatable {
    case invalidBounds(lowerBound: Int, upperBoundExclusive: Int)
}

public struct ScriptTokenRange: Codable, Hashable, Sendable {
    public let lowerBound: Int
    public let upperBoundExclusive: Int

    public init(lowerBound: Int, upperBoundExclusive: Int) throws {
        guard lowerBound >= 0, upperBoundExclusive >= lowerBound else {
            throw ScriptTokenRangeError.invalidBounds(
                lowerBound: lowerBound,
                upperBoundExclusive: upperBoundExclusive
            )
        }

        self.lowerBound = lowerBound
        self.upperBoundExclusive = upperBoundExclusive
    }

    public var count: Int {
        upperBoundExclusive - lowerBound
    }
}

public enum ScriptAnchorKind: String, Codable, Sendable, Hashable {
    case segmentStart = "segmentStart"
    case segmentMidpoint = "segmentMidpoint"
    case segmentEnd = "segmentEnd"
    case manualBookmark = "manualBookmark"
    case cuePoint = "cuePoint"
}

public struct ScriptAnchor: Codable, Hashable, Sendable {
    public let anchorID: ScriptAnchorID
    public let segmentID: ScriptSegmentID
    public let tokenRange: ScriptTokenRange
    public let anchorKind: ScriptAnchorKind
    public let ordinal: Int

    public init(
        anchorID: ScriptAnchorID,
        segmentID: ScriptSegmentID,
        tokenRange: ScriptTokenRange,
        anchorKind: ScriptAnchorKind,
        ordinal: Int
    ) {
        self.anchorID = anchorID
        self.segmentID = segmentID
        self.tokenRange = tokenRange
        self.anchorKind = anchorKind
        self.ordinal = ordinal
    }
}

public struct HighlightContrastStyle: RawRepresentable, Codable, Hashable, Sendable, ExpressibleByStringLiteral {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = ScriptSourceType(rawValue: rawValue).rawValue
    }

    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }

    public static let standard: HighlightContrastStyle = "standard"
    public static let highContrast: HighlightContrastStyle = "high_contrast"
    public static let reducedTransparency: HighlightContrastStyle = "reduced_transparency"
}

public enum HighlightMode: String, Codable, Sendable, Hashable {
    case off = "off"
    case actorFocus = "actorFocus"
    case readerFocus = "readerFocus"
    case balanced = "balanced"
}

public struct HighlightPreferences: Codable, Hashable, Sendable {
    public let preferredRoleFocus: ScriptRoleID?
    public let highlightMode: HighlightMode
    public let contrastStyle: HighlightContrastStyle
    public let showReaderLines: Bool
    public let showDirectionLines: Bool

    public init(
        preferredRoleFocus: ScriptRoleID? = nil,
        highlightMode: HighlightMode,
        contrastStyle: HighlightContrastStyle = .standard,
        showReaderLines: Bool,
        showDirectionLines: Bool
    ) {
        self.preferredRoleFocus = preferredRoleFocus
        self.highlightMode = highlightMode
        self.contrastStyle = contrastStyle
        self.showReaderLines = showReaderLines
        self.showDirectionLines = showDirectionLines
    }

    public static let balancedDefault = HighlightPreferences(
        highlightMode: .balanced,
        showReaderLines: true,
        showDirectionLines: true
    )
}

public struct TeleprompterTextAlignment: RawRepresentable, Codable, Hashable, Sendable, ExpressibleByStringLiteral {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = ScriptSourceType(rawValue: rawValue).rawValue
    }

    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }

    public static let leading: TeleprompterTextAlignment = "leading"
    public static let centered: TeleprompterTextAlignment = "centered"
    public static let trailing: TeleprompterTextAlignment = "trailing"
}

public struct TeleprompterThemeStyle: RawRepresentable, Codable, Hashable, Sendable, ExpressibleByStringLiteral {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = ScriptSourceType(rawValue: rawValue).rawValue
    }

    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }

    public static let light: TeleprompterThemeStyle = "light"
    public static let dark: TeleprompterThemeStyle = "dark"
    public static let highContrast: TeleprompterThemeStyle = "high_contrast"
}

public struct TeleprompterPreferences: Codable, Hashable, Sendable {
    public let fontSize: Double
    public let lineHeight: Double
    public let backgroundOpacity: Double
    public let speedBias: Double
    public let windowHeightFraction: Double
    public let textAlignment: TeleprompterTextAlignment
    public let themeStyle: TeleprompterThemeStyle

    public init(
        fontSize: Double,
        lineHeight: Double,
        backgroundOpacity: Double,
        speedBias: Double,
        windowHeightFraction: Double,
        textAlignment: TeleprompterTextAlignment,
        themeStyle: TeleprompterThemeStyle
    ) {
        self.fontSize = fontSize
        self.lineHeight = lineHeight
        self.backgroundOpacity = backgroundOpacity
        self.speedBias = speedBias
        self.windowHeightFraction = windowHeightFraction
        self.textAlignment = textAlignment
        self.themeStyle = themeStyle
    }

    public static let standard = TeleprompterPreferences(
        fontSize: 42,
        lineHeight: 1.3,
        backgroundOpacity: 0.8,
        speedBias: 0,
        windowHeightFraction: 0.6,
        textAlignment: .centered,
        themeStyle: .dark
    )
}

public enum ScriptVersionChangeType: String, Codable, Sendable, Hashable {
    case contentEdit = "contentEdit"
    case structureEdit = "structureEdit"
    case anchorMapEdit = "anchorMapEdit"
    case metadataOnly = "metadataOnly"
    case presentationPresetOnly = "presentationPresetOnly"
}

public enum ScriptVersionState: String, Codable, Sendable, Hashable {
    case draft = "draft"
    case ready = "ready"
    case liveBound = "liveBound"
    case superseded = "superseded"
    case archived = "archived"
}

public struct ScriptVersion: Codable, Hashable, Sendable {
    public let scriptVersionID: ScriptVersionID
    public let scriptID: ScriptID
    public let versionOrdinal: Int
    public let parentVersionID: ScriptVersionID?
    public let contentHash: String?
    public let anchorMapHash: String?
    public let createdAt: Date
    public let createdBy: UserID?
    public let changeSummary: String
    public let changeType: ScriptVersionChangeType
    public let state: ScriptVersionState

    public init(
        scriptVersionID: ScriptVersionID,
        scriptID: ScriptID,
        versionOrdinal: Int,
        parentVersionID: ScriptVersionID? = nil,
        contentHash: String? = nil,
        anchorMapHash: String? = nil,
        createdAt: Date,
        createdBy: UserID? = nil,
        changeSummary: String,
        changeType: ScriptVersionChangeType,
        state: ScriptVersionState
    ) {
        self.scriptVersionID = scriptVersionID
        self.scriptID = scriptID
        self.versionOrdinal = versionOrdinal
        self.parentVersionID = parentVersionID
        self.contentHash = contentHash
        self.anchorMapHash = anchorMapHash
        self.createdAt = createdAt
        self.createdBy = createdBy
        self.changeSummary = changeSummary
        self.changeType = changeType
        self.state = state
    }
}

public struct ScriptMetadataEntry: Codable, Hashable, Sendable {
    public let key: String
    public let value: String

    public init(key: String, value: String) {
        self.key = STSIdentifierNamingPolicy.canonicalized(key).replacingOccurrences(of: " ", with: "_")
        self.value = value.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}

public struct ScriptDocumentMetadata: Codable, Hashable, Sendable {
    public let updatedAt: Date?
    public let entries: [ScriptMetadataEntry]

    public init(updatedAt: Date? = nil, entries: [ScriptMetadataEntry] = []) {
        self.updatedAt = updatedAt
        self.entries = entries
    }

    public static let empty = ScriptDocumentMetadata()
}

public struct ScriptDocument: Codable, Hashable, Sendable {
    public let scriptID: ScriptID
    public let version: ScriptVersion
    public let title: String
    public let sourceType: ScriptSourceType
    public let languageCode: String
    public let roles: [ScriptRole]
    public let sections: [ScriptSection]
    public let segments: [ScriptSegment]
    public let anchors: [ScriptAnchor]
    public let metadata: ScriptDocumentMetadata

    public init(
        scriptID: ScriptID,
        version: ScriptVersion,
        title: String,
        sourceType: ScriptSourceType,
        languageCode: String,
        roles: [ScriptRole],
        sections: [ScriptSection],
        segments: [ScriptSegment],
        anchors: [ScriptAnchor],
        metadata: ScriptDocumentMetadata = .empty
    ) {
        self.scriptID = scriptID
        self.version = version
        self.title = title
        self.sourceType = sourceType
        self.languageCode = languageCode
        self.roles = roles
        self.sections = sections
        self.segments = segments
        self.anchors = anchors
        self.metadata = metadata
    }
}

public enum LegacyPromptMode: String, Codable, Sendable, Hashable {
    case automatic = "automatic"
    case customOverride = "custom_override"
}

public struct LegacySlatePromptAdapter: Sendable {
    public init() {}

    public func makeScriptDocument(
        scriptID: ScriptID,
        versionID: ScriptVersionID,
        title: String = "Legacy Prompt",
        autoPrompt: String,
        customPrompt: String?,
        mode: LegacyPromptMode,
        createdAt: Date,
        createdBy: UserID? = nil,
        languageCode: String = "en"
    ) -> ScriptDocument {
        let effectiveText = resolvedPromptText(
            autoPrompt: autoPrompt,
            customPrompt: customPrompt,
            mode: mode
        )

        let roleID = try! ScriptRoleID(rawValue: "role-actor")
        let sectionID = try! ScriptSectionID(rawValue: "section-root")
        let lines = normalizedLines(from: effectiveText)

        let segments: [ScriptSegment] = lines.enumerated().map { index, line in
            let segmentID = try! ScriptSegmentID(rawValue: "segment-\(index + 1)")
            return ScriptSegment(
                segmentID: segmentID,
                sectionID: sectionID,
                roleID: roleID,
                ordinal: index,
                canonicalText: line,
                tokens: tokenize(line)
            )
        }

        let anchors: [ScriptAnchor] = segments.enumerated().map { index, segment in
            let range = try! ScriptTokenRange(
                lowerBound: 0,
                upperBoundExclusive: segment.tokens.count
            )
            let anchorID = try! ScriptAnchorID(rawValue: "anchor-\(index + 1)")
            return ScriptAnchor(
                anchorID: anchorID,
                segmentID: segment.segmentID,
                tokenRange: range,
                anchorKind: .segmentStart,
                ordinal: index
            )
        }

        let section = ScriptSection(
            sectionID: sectionID,
            title: "Legacy Prompt",
            startSegmentID: segments.first!.segmentID,
            endSegmentID: segments.last!.segmentID
        )

        let version = ScriptVersion(
            scriptVersionID: versionID,
            scriptID: scriptID,
            versionOrdinal: 1,
            createdAt: createdAt,
            createdBy: createdBy,
            changeSummary: "Legacy slate prompt migration",
            changeType: .contentEdit,
            state: .draft
        )

        let metadata = ScriptDocumentMetadata(
            updatedAt: createdAt,
            entries: [
                ScriptMetadataEntry(key: "legacy_prompt_mode", value: mode.rawValue),
            ]
        )

        return ScriptDocument(
            scriptID: scriptID,
            version: version,
            title: title,
            sourceType: .legacySlatePromptText,
            languageCode: languageCode,
            roles: [
                ScriptRole(
                    roleID: roleID,
                    displayName: "Actor",
                    roleType: .actor,
                    sortOrder: 0
                ),
            ],
            sections: [section],
            segments: segments,
            anchors: anchors,
            metadata: metadata
        )
    }

    private func resolvedPromptText(
        autoPrompt: String,
        customPrompt: String?,
        mode: LegacyPromptMode
    ) -> String {
        switch mode {
        case .automatic:
            return autoPrompt
        case .customOverride:
            if let customPrompt, !customPrompt.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                return customPrompt
            }
            return autoPrompt
        }
    }

    private func normalizedLines(from value: String) -> [String] {
        let trimmedLines = value
            .components(separatedBy: .newlines)
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }

        if trimmedLines.isEmpty {
            return [value.trimmingCharacters(in: .whitespacesAndNewlines)]
        }

        return trimmedLines
    }

    private func tokenize(_ value: String) -> [ScriptToken] {
        let words = value.split(whereSeparator: { $0.isWhitespace }).map(String.init)

        if words.isEmpty {
            return []
        }

        return words.enumerated().map { ordinal, word in
            ScriptToken(ordinal: ordinal, text: word)
        }
    }
}
