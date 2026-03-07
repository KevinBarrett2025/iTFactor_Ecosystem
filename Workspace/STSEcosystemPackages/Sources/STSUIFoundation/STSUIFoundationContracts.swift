import Foundation

import STSDomain

public enum STSUIFoundationContractVersion: String, Codable, Sendable {
    case v1 = "1.0.0"
}

public enum UIFoundationContractValidationError: Error, Equatable {
    case emptyValue(label: String)
    case invalidHexColor(String)
    case negativeDouble(label: String, value: Double)
    case negativeInteger(label: String, value: Int)
    case invalidDouble(label: String, value: Double)
    case outOfUnitRange(label: String, value: Double)
    case missingAssociatedValue(label: String)
}

public enum TokenVariant: String, Codable, Sendable, Hashable, CaseIterable {
    case base = "base"
    case emphasis = "emphasis"
    case subtle = "subtle"
    case inverse = "inverse"
    case disabled = "disabled"
}

public enum ColorTokenGroup: String, Codable, Sendable, Hashable, CaseIterable {
    case brand = "brand"
    case surface = "surface"
    case content = "content"
    case accent = "accent"
    case feedback = "feedback"
}

public struct ColorToken: Codable, Hashable, Sendable {
    public let tokenName: String
    public let group: ColorTokenGroup
    public let variant: TokenVariant
    public let hexRGBA: String
    public let supportsHighContrast: Bool

    public init(
        tokenName: String,
        group: ColorTokenGroup,
        variant: TokenVariant,
        hexRGBA: String,
        supportsHighContrast: Bool = true
    ) throws {
        self.tokenName = try STSIdentifierNamingPolicy.validate(tokenName)
        self.group = group
        self.variant = variant
        self.hexRGBA = try normalizeHexRGBA(hexRGBA)
        self.supportsHighContrast = supportsHighContrast
    }
}

public enum TypographyRole: String, Codable, Sendable, Hashable, CaseIterable {
    case display = "display"
    case title = "title"
    case body = "body"
    case label = "label"
    case caption = "caption"
}

public enum TypographyWeight: String, Codable, Sendable, Hashable, CaseIterable {
    case light = "light"
    case regular = "regular"
    case medium = "medium"
    case semibold = "semibold"
    case bold = "bold"
}

public enum DynamicTypePolicyMode: String, Codable, Sendable, Hashable, CaseIterable {
    case fixed = "fixed"
    case scalable = "scalable"
    case capped = "capped"
}

public struct DynamicTypePolicy: Codable, Hashable, Sendable {
    public let mode: DynamicTypePolicyMode
    public let maximumPointSize: Double?

    public init(mode: DynamicTypePolicyMode, maximumPointSize: Double? = nil) throws {
        switch mode {
        case .fixed, .scalable:
            self.maximumPointSize = nil
        case .capped:
            guard let maximumPointSize else {
                throw UIFoundationContractValidationError.missingAssociatedValue(label: "maximum_point_size")
            }

            guard maximumPointSize > 0 else {
                throw UIFoundationContractValidationError.negativeDouble(
                    label: "maximum_point_size",
                    value: maximumPointSize
                )
            }

            self.maximumPointSize = maximumPointSize
        }

        self.mode = mode
    }
}

public struct TypographyToken: Codable, Hashable, Sendable {
    public let tokenName: String
    public let role: TypographyRole
    public let familyName: String
    public let pointSize: Double
    public let weight: TypographyWeight
    public let lineHeightMultiple: Double
    public let letterSpacing: Double
    public let dynamicTypePolicy: DynamicTypePolicy
    public let usesMonospacedDigits: Bool

    public init(
        tokenName: String,
        role: TypographyRole,
        familyName: String,
        pointSize: Double,
        weight: TypographyWeight,
        lineHeightMultiple: Double,
        letterSpacing: Double = 0,
        dynamicTypePolicy: DynamicTypePolicy,
        usesMonospacedDigits: Bool = false
    ) throws {
        let normalizedFamilyName = familyName.trimmingCharacters(in: .whitespacesAndNewlines)

        if normalizedFamilyName.isEmpty {
            throw UIFoundationContractValidationError.emptyValue(label: "family_name")
        }

        guard pointSize > 0 else {
            throw UIFoundationContractValidationError.negativeDouble(label: "point_size", value: pointSize)
        }

        guard lineHeightMultiple > 0 else {
            throw UIFoundationContractValidationError.negativeDouble(
                label: "line_height_multiple",
                value: lineHeightMultiple
            )
        }

        guard letterSpacing.isFinite else {
            throw UIFoundationContractValidationError.invalidDouble(label: "letter_spacing", value: letterSpacing)
        }

        self.tokenName = try STSIdentifierNamingPolicy.validate(tokenName)
        self.role = role
        self.familyName = normalizedFamilyName
        self.pointSize = pointSize
        self.weight = weight
        self.lineHeightMultiple = lineHeightMultiple
        self.letterSpacing = letterSpacing
        self.dynamicTypePolicy = dynamicTypePolicy
        self.usesMonospacedDigits = usesMonospacedDigits
    }
}

public enum SpacingTokenGroup: String, Codable, Sendable, Hashable, CaseIterable {
    case inset = "inset"
    case gap = "gap"
    case cornerRadius = "corner_radius"
    case stroke = "stroke"
}

public struct SpacingToken: Codable, Hashable, Sendable {
    public let tokenName: String
    public let group: SpacingTokenGroup
    public let points: Double
    public let scaleStep: Int

    public init(tokenName: String, group: SpacingTokenGroup, points: Double, scaleStep: Int) throws {
        guard points >= 0 else {
            throw UIFoundationContractValidationError.negativeDouble(label: "points", value: points)
        }

        guard scaleStep >= 0 else {
            throw UIFoundationContractValidationError.negativeInteger(label: "scale_step", value: scaleStep)
        }

        self.tokenName = try STSIdentifierNamingPolicy.validate(tokenName)
        self.group = group
        self.points = points
        self.scaleStep = scaleStep
    }
}

public enum MotionTokenGroup: String, Codable, Sendable, Hashable, CaseIterable {
    case standard = "standard"
    case emphasis = "emphasis"
    case entrance = "entrance"
    case exit = "exit"
    case feedback = "feedback"
}

public enum MotionCurve: String, Codable, Sendable, Hashable, CaseIterable {
    case linear = "linear"
    case easeIn = "ease_in"
    case easeOut = "ease_out"
    case easeInOut = "ease_in_out"
    case spring = "spring"
}

public struct MotionToken: Codable, Hashable, Sendable {
    public let tokenName: String
    public let group: MotionTokenGroup
    public let durationMilliseconds: Int
    public let delayMilliseconds: Int
    public let curve: MotionCurve
    public let respectsReducedMotion: Bool

    public init(
        tokenName: String,
        group: MotionTokenGroup,
        durationMilliseconds: Int,
        delayMilliseconds: Int = 0,
        curve: MotionCurve,
        respectsReducedMotion: Bool = true
    ) throws {
        guard durationMilliseconds >= 0 else {
            throw UIFoundationContractValidationError.negativeInteger(
                label: "duration_milliseconds",
                value: durationMilliseconds
            )
        }

        guard delayMilliseconds >= 0 else {
            throw UIFoundationContractValidationError.negativeInteger(
                label: "delay_milliseconds",
                value: delayMilliseconds
            )
        }

        self.tokenName = try STSIdentifierNamingPolicy.validate(tokenName)
        self.group = group
        self.durationMilliseconds = durationMilliseconds
        self.delayMilliseconds = delayMilliseconds
        self.curve = curve
        self.respectsReducedMotion = respectsReducedMotion
    }
}

public enum AccessibilityContrastPolicy: String, Codable, Sendable, Hashable, CaseIterable {
    case standard = "standard"
    case highContrastPreferred = "high_contrast_preferred"
    case highContrastRequired = "high_contrast_required"
}

public struct AccessibilityPolicy: Codable, Hashable, Sendable {
    public let minimumHitTargetPoints: Double
    public let contrastPolicy: AccessibilityContrastPolicy
    public let supportsReduceTransparency: Bool
    public let announcesStateChanges: Bool

    public init(
        minimumHitTargetPoints: Double = 44,
        contrastPolicy: AccessibilityContrastPolicy = .standard,
        supportsReduceTransparency: Bool = true,
        announcesStateChanges: Bool = true
    ) throws {
        guard minimumHitTargetPoints >= 0 else {
            throw UIFoundationContractValidationError.negativeDouble(
                label: "minimum_hit_target_points",
                value: minimumHitTargetPoints
            )
        }

        self.minimumHitTargetPoints = minimumHitTargetPoints
        self.contrastPolicy = contrastPolicy
        self.supportsReduceTransparency = supportsReduceTransparency
        self.announcesStateChanges = announcesStateChanges
    }
}

public enum ElevationMarker: String, Codable, Sendable, Hashable, CaseIterable {
    case flat = "flat"
    case raised = "raised"
    case floating = "floating"
    case overlay = "overlay"
}

public enum PrimitiveKind: String, Codable, Sendable, Hashable, CaseIterable {
    case button = "button"
    case chip = "chip"
    case card = "card"
    case field = "field"
    case badge = "badge"
}

public enum PrimitiveEmphasis: String, Codable, Sendable, Hashable, CaseIterable {
    case primary = "primary"
    case secondary = "secondary"
    case tertiary = "tertiary"
}

public struct PrimitiveState: Codable, Hashable, Sendable {
    public let isEnabled: Bool
    public let isPressed: Bool
    public let isFocused: Bool
    public let isSelected: Bool
    public let isLoading: Bool

    public init(
        isEnabled: Bool = true,
        isPressed: Bool = false,
        isFocused: Bool = false,
        isSelected: Bool = false,
        isLoading: Bool = false
    ) {
        self.isEnabled = isEnabled
        self.isPressed = isPressed
        self.isFocused = isFocused
        self.isSelected = isSelected
        self.isLoading = isLoading
    }
}

public struct PlatformPrimitiveStyle: Codable, Hashable, Sendable {
    public let primitiveName: String
    public let primitiveKind: PrimitiveKind
    public let emphasis: PrimitiveEmphasis
    public let state: PrimitiveState
    public let foregroundColor: ColorToken
    public let backgroundColor: ColorToken
    public let borderColor: ColorToken?
    public let typography: TypographyToken
    public let horizontalPadding: SpacingToken
    public let verticalPadding: SpacingToken
    public let cornerRadius: SpacingToken
    public let motion: MotionToken
    public let elevation: ElevationMarker
    public let accessibility: AccessibilityPolicy

    public init(
        primitiveName: String,
        primitiveKind: PrimitiveKind,
        emphasis: PrimitiveEmphasis,
        state: PrimitiveState = PrimitiveState(),
        foregroundColor: ColorToken,
        backgroundColor: ColorToken,
        borderColor: ColorToken? = nil,
        typography: TypographyToken,
        horizontalPadding: SpacingToken,
        verticalPadding: SpacingToken,
        cornerRadius: SpacingToken,
        motion: MotionToken,
        elevation: ElevationMarker,
        accessibility: AccessibilityPolicy
    ) throws {
        self.primitiveName = try STSIdentifierNamingPolicy.validate(primitiveName)
        self.primitiveKind = primitiveKind
        self.emphasis = emphasis
        self.state = state
        self.foregroundColor = foregroundColor
        self.backgroundColor = backgroundColor
        self.borderColor = borderColor
        self.typography = typography
        self.horizontalPadding = horizontalPadding
        self.verticalPadding = verticalPadding
        self.cornerRadius = cornerRadius
        self.motion = motion
        self.elevation = elevation
        self.accessibility = accessibility
    }
}

public struct UIFoundationVersionMarker: Codable, Hashable, Sendable {
    public let contractVersion: STSUIFoundationContractVersion
    public let designLanguageRevision: String?
    public let generatedAt: Date?

    public init(
        contractVersion: STSUIFoundationContractVersion,
        designLanguageRevision: String? = nil,
        generatedAt: Date? = nil
    ) throws {
        self.contractVersion = contractVersion
        self.designLanguageRevision = try designLanguageRevision.map { try STSIdentifierNamingPolicy.validate($0) }
        self.generatedAt = generatedAt
    }
}

public extension ColorToken {
    static let brandPrimary = try! ColorToken(
        tokenName: "color-brand-primary",
        group: .brand,
        variant: .base,
        hexRGBA: "#1456FF"
    )

    static let surfaceCanvas = try! ColorToken(
        tokenName: "color-surface-canvas",
        group: .surface,
        variant: .base,
        hexRGBA: "#F6F4EC"
    )

    static let contentPrimary = try! ColorToken(
        tokenName: "color-content-primary",
        group: .content,
        variant: .base,
        hexRGBA: "#1B160F"
    )

    static let contentInverse = try! ColorToken(
        tokenName: "color-content-inverse",
        group: .content,
        variant: .inverse,
        hexRGBA: "#FFF9F1"
    )

    static let strokeSubtle = try! ColorToken(
        tokenName: "color-stroke-subtle",
        group: .accent,
        variant: .subtle,
        hexRGBA: "#C8BCAB"
    )

    static let builtInTokens: [ColorToken] = [
        .brandPrimary,
        .surfaceCanvas,
        .contentPrimary,
        .contentInverse,
        .strokeSubtle,
    ]
}

public extension TypographyToken {
    static let displayTitle = try! TypographyToken(
        tokenName: "typography-display-title",
        role: .display,
        familyName: "Iowan Old Style",
        pointSize: 34,
        weight: .semibold,
        lineHeightMultiple: 1.08,
        letterSpacing: -0.3,
        dynamicTypePolicy: DynamicTypePolicy(mode: .capped, maximumPointSize: 42)
    )

    static let bodyRegular = try! TypographyToken(
        tokenName: "typography-body-regular",
        role: .body,
        familyName: "Iowan Old Style",
        pointSize: 17,
        weight: .regular,
        lineHeightMultiple: 1.32,
        dynamicTypePolicy: DynamicTypePolicy(mode: .scalable)
    )

    static let labelStrong = try! TypographyToken(
        tokenName: "typography-label-strong",
        role: .label,
        familyName: "Avenir Next",
        pointSize: 15,
        weight: .semibold,
        lineHeightMultiple: 1.18,
        letterSpacing: 0.2,
        dynamicTypePolicy: DynamicTypePolicy(mode: .capped, maximumPointSize: 20),
        usesMonospacedDigits: true
    )

    static let builtInTokens: [TypographyToken] = [
        .displayTitle,
        .bodyRegular,
        .labelStrong,
    ]
}

public extension SpacingToken {
    static let insetCompact = try! SpacingToken(
        tokenName: "spacing-inset-compact",
        group: .inset,
        points: 8,
        scaleStep: 2
    )

    static let insetStandard = try! SpacingToken(
        tokenName: "spacing-inset-standard",
        group: .inset,
        points: 16,
        scaleStep: 4
    )

    static let gapDense = try! SpacingToken(
        tokenName: "spacing-gap-dense",
        group: .gap,
        points: 6,
        scaleStep: 1
    )

    static let radiusMedium = try! SpacingToken(
        tokenName: "spacing-radius-medium",
        group: .cornerRadius,
        points: 12,
        scaleStep: 3
    )

    static let builtInTokens: [SpacingToken] = [
        .insetCompact,
        .insetStandard,
        .gapDense,
        .radiusMedium,
    ]
}

public extension MotionToken {
    static let quickFade = try! MotionToken(
        tokenName: "motion-quick-fade",
        group: .standard,
        durationMilliseconds: 120,
        curve: .easeOut
    )

    static let emphasisLift = try! MotionToken(
        tokenName: "motion-emphasis-lift",
        group: .emphasis,
        durationMilliseconds: 220,
        curve: .spring
    )

    static let builtInTokens: [MotionToken] = [
        .quickFade,
        .emphasisLift,
    ]
}

public extension PlatformPrimitiveStyle {
    static let primaryButton = try! PlatformPrimitiveStyle(
        primitiveName: "primitive-primary-button",
        primitiveKind: .button,
        emphasis: .primary,
        foregroundColor: .contentInverse,
        backgroundColor: .brandPrimary,
        typography: .labelStrong,
        horizontalPadding: .insetStandard,
        verticalPadding: .insetCompact,
        cornerRadius: .radiusMedium,
        motion: .emphasisLift,
        elevation: .raised,
        accessibility: AccessibilityPolicy(
            minimumHitTargetPoints: 44,
            contrastPolicy: .highContrastPreferred
        )
    )

    static let secondaryChip = try! PlatformPrimitiveStyle(
        primitiveName: "primitive-secondary-chip",
        primitiveKind: .chip,
        emphasis: .secondary,
        foregroundColor: .contentPrimary,
        backgroundColor: .surfaceCanvas,
        borderColor: .strokeSubtle,
        typography: .labelStrong,
        horizontalPadding: .insetCompact,
        verticalPadding: .gapDense,
        cornerRadius: .radiusMedium,
        motion: .quickFade,
        elevation: .flat,
        accessibility: AccessibilityPolicy()
    )

    static let surfaceCard = try! PlatformPrimitiveStyle(
        primitiveName: "primitive-surface-card",
        primitiveKind: .card,
        emphasis: .tertiary,
        foregroundColor: .contentPrimary,
        backgroundColor: .surfaceCanvas,
        borderColor: .strokeSubtle,
        typography: .bodyRegular,
        horizontalPadding: .insetStandard,
        verticalPadding: .insetStandard,
        cornerRadius: .radiusMedium,
        motion: .quickFade,
        elevation: .floating,
        accessibility: AccessibilityPolicy()
    )

    static let builtInStyles: [PlatformPrimitiveStyle] = [
        .primaryButton,
        .secondaryChip,
        .surfaceCard,
    ]
}

private func normalizeHexRGBA(_ value: String) throws -> String {
    let normalized = value.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
    let stripped = normalized.hasPrefix("#") ? String(normalized.dropFirst()) : normalized

    guard stripped.count == 6 || stripped.count == 8 else {
        throw UIFoundationContractValidationError.invalidHexColor(value)
    }

    let allowed = CharacterSet(charactersIn: "0123456789ABCDEF")
    guard stripped.unicodeScalars.allSatisfy(allowed.contains) else {
        throw UIFoundationContractValidationError.invalidHexColor(value)
    }

    if stripped.count == 6 {
        return "#\(stripped)FF"
    }

    return "#\(stripped)"
}
