import Foundation

public enum STSDomainContractVersion: String, Codable, Sendable {
    case v1 = "1.0.0"
}

public struct STSIdentifierNamingPolicy {
    public static let minimumLength: Int = 1
    public static let maximumLength: Int = 128

    private static let allowedCharacters = CharacterSet.alphanumerics
        .union(CharacterSet(charactersIn: "-_"))
        .union(CharacterSet(charactersIn: "."))

    public static func canonicalized(_ value: String) -> String {
        value.trimmingCharacters(in: .whitespacesAndNewlines)
            .lowercased()
    }

    public static func validate(_ value: String, namespace: STSIdentifierNamespace? = nil) throws -> String {
        let normalized = canonicalized(value)

        if normalized.isEmpty {
            throw STSIdentifierValidationError.emptyValue
        }

        if normalized.count < minimumLength || normalized.count > maximumLength {
            throw STSIdentifierValidationError.invalidLength(
                value: normalized,
                minimum: minimumLength,
                maximum: maximumLength
            )
        }

        if normalized.unicodeScalars.contains(where: { !allowedCharacters.contains($0) }) {
            throw STSIdentifierValidationError.invalidCharacter
        }

        if let namespace, !normalized.hasPrefix(namespace.rawValue + "-") {
            throw STSIdentifierValidationError.invalidNamespace(namespace: namespace)
        }

        return normalized
    }
}

public struct STSIdentifierNamespace: Codable, Hashable, Sendable, CustomStringConvertible {
    public let rawValue: String

    public init(_ rawValue: String) {
        self.rawValue = STSIdentifierNamingPolicy.canonicalized(rawValue)
    }

    public var description: String {
        rawValue
    }
}

public enum STSIdentifierValidationError: Error, Equatable {
    case emptyValue
    case invalidLength(value: String, minimum: Int, maximum: Int)
    case invalidCharacter
    case invalidNamespace(namespace: STSIdentifierNamespace)
}

public protocol STSIdentityIdentifier: Codable, Hashable, Sendable {
    static var namespace: STSIdentifierNamespace { get }
    var rawValue: String { get }
    init(rawValue: String) throws
}

public extension STSIdentityIdentifier {
    init?(rawValue: String) {
        do {
            self = try Self(rawValue: STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace))
        } catch {
            return nil
        }
    }
}

public extension STSIdentityIdentifier {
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

public struct UserID: STSIdentityIdentifier {
    public static let namespace = STSIdentifierNamespace("user")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct AccountID: STSIdentityIdentifier {
    public static let namespace = STSIdentifierNamespace("account")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct DeviceID: STSIdentityIdentifier {
    public static let namespace = STSIdentifierNamespace("device")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct AppInstanceID: STSIdentityIdentifier {
    public static let namespace = STSIdentifierNamespace("app-instance")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct SessionID: STSIdentityIdentifier {
    public static let namespace = STSIdentifierNamespace("session")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct ProjectID: STSIdentityIdentifier {
    public static let namespace = STSIdentifierNamespace("project")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct TakeID: STSIdentityIdentifier {
    public static let namespace = STSIdentifierNamespace("take")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct ScriptID: STSIdentityIdentifier {
    public static let namespace = STSIdentifierNamespace("script")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}
