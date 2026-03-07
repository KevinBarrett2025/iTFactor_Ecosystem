import Foundation

import STSDomain

public enum STSAudioCoreContractVersion: String, Codable, Sendable {
    case v1 = "1.0.0"
}

public enum AudioCoreValidationError: Error, Equatable {
    case invalidSampleRate(Double)
    case invalidChannelCount(Int)
    case invalidBitDepth(Int)
    case invalidTimestamp(Double)
    case invalidLevel(String)
    case invalidLoudnessTarget(Double)
    case invalidPeakCeiling(Double)
    case invalidTolerance(Double)
}

public protocol AudioCoreIdentifier: Codable, Hashable, Sendable {
    static var namespace: STSIdentifierNamespace { get }
    var rawValue: String { get }
    init(rawValue: String) throws
}

public extension AudioCoreIdentifier {
    init(_ rawValue: String) throws {
        try self.init(rawValue: rawValue)
    }
}

public struct AudioDeviceID: AudioCoreIdentifier {
    public static let namespace = STSIdentifierNamespace("audio-device")
    public let rawValue: String

    public init(rawValue: String) throws {
        self.rawValue = try STSIdentifierNamingPolicy.validate(rawValue, namespace: Self.namespace)
    }
}

public struct AudioSampleRate: Codable, Hashable, Sendable, Comparable {
    public let hertz: Double

    public init(_ hertz: Double) throws {
        guard hertz.isFinite, hertz > 0 else {
            throw AudioCoreValidationError.invalidSampleRate(hertz)
        }

        self.hertz = hertz
    }

    public static func < (lhs: AudioSampleRate, rhs: AudioSampleRate) -> Bool {
        lhs.hertz < rhs.hertz
    }
}

public enum AudioBitDepth: Int, Codable, Sendable, Hashable, CaseIterable {
    case int16 = 16
    case int24 = 24
    case float32 = 32

    public init(validating rawValue: Int) throws {
        guard let value = AudioBitDepth(rawValue: rawValue) else {
            throw AudioCoreValidationError.invalidBitDepth(rawValue)
        }

        self = value
    }
}

public enum AudioTransportKind: String, Codable, Sendable, Hashable {
    case builtIn = "built_in"
    case usb = "usb"
    case bluetooth = "bluetooth"
    case virtual = "virtual"
    case aggregate = "aggregate"
}

public enum AudioDeviceDirection: String, Codable, Sendable, Hashable {
    case input = "input"
    case output = "output"
    case duplex = "duplex"
}

public struct AudioDeviceDescriptor: Codable, Hashable, Sendable {
    public let deviceID: AudioDeviceID
    public let displayName: String
    public let transport: AudioTransportKind
    public let direction: AudioDeviceDirection
    public let inputChannelCount: Int
    public let outputChannelCount: Int
    public let supportedSampleRates: [AudioSampleRate]
    public let isDefaultInput: Bool
    public let isDefaultOutput: Bool

    public init(
        deviceID: AudioDeviceID,
        displayName: String,
        transport: AudioTransportKind,
        direction: AudioDeviceDirection,
        inputChannelCount: Int,
        outputChannelCount: Int,
        supportedSampleRates: [AudioSampleRate],
        isDefaultInput: Bool = false,
        isDefaultOutput: Bool = false
    ) throws {
        guard inputChannelCount >= 0 else {
            throw AudioCoreValidationError.invalidChannelCount(inputChannelCount)
        }

        guard outputChannelCount >= 0 else {
            throw AudioCoreValidationError.invalidChannelCount(outputChannelCount)
        }

        self.deviceID = deviceID
        self.displayName = displayName.trimmingCharacters(in: .whitespacesAndNewlines)
        self.transport = transport
        self.direction = direction
        self.inputChannelCount = inputChannelCount
        self.outputChannelCount = outputChannelCount
        self.supportedSampleRates = supportedSampleRates.sorted()
        self.isDefaultInput = isDefaultInput
        self.isDefaultOutput = isDefaultOutput
    }

    public var supportsDuplexMonitoring: Bool {
        inputChannelCount > 0 && outputChannelCount > 0
    }
}

public enum AudioPermissionState: String, Codable, Sendable, Hashable {
    case undetermined = "undetermined"
    case denied = "denied"
    case granted = "granted"
}

public enum AudioRouteChangeReason: String, Codable, Sendable, Hashable {
    case userSelection = "user_selection"
    case deviceConnected = "device_connected"
    case deviceDisconnected = "device_disconnected"
    case interruptionBegan = "interruption_began"
    case interruptionEnded = "interruption_ended"
    case systemOverride = "system_override"
}

public enum AudioFallbackBehavior: String, Codable, Sendable, Hashable {
    case preserveCurrentRoute = "preserve_current_route"
    case fallBackToSystemDefault = "fallback_to_system_default"
    case requireExplicitSelection = "require_explicit_selection"
}

public struct AudioRoutePolicy: Codable, Hashable, Sendable {
    public let permissionState: AudioPermissionState
    public let preferredInputDeviceID: AudioDeviceID?
    public let preferredOutputDeviceID: AudioDeviceID?
    public let fallbackBehavior: AudioFallbackBehavior
    public let allowedChangeReasons: Set<AudioRouteChangeReason>
    public let allowBluetoothInput: Bool
    public let allowSystemHandoff: Bool

    public init(
        permissionState: AudioPermissionState,
        preferredInputDeviceID: AudioDeviceID? = nil,
        preferredOutputDeviceID: AudioDeviceID? = nil,
        fallbackBehavior: AudioFallbackBehavior,
        allowedChangeReasons: Set<AudioRouteChangeReason> = Set(),
        allowBluetoothInput: Bool = true,
        allowSystemHandoff: Bool = true
    ) {
        self.permissionState = permissionState
        self.preferredInputDeviceID = preferredInputDeviceID
        self.preferredOutputDeviceID = preferredOutputDeviceID
        self.fallbackBehavior = fallbackBehavior
        self.allowedChangeReasons = allowedChangeReasons
        self.allowBluetoothInput = allowBluetoothInput
        self.allowSystemHandoff = allowSystemHandoff
    }

    public var requiresPermissionPrompt: Bool {
        permissionState == .undetermined
    }
}

public enum MonitorMode: String, Codable, Sendable, Hashable {
    case off = "off"
    case inputOnly = "input_only"
    case inputWithPlayback = "input_with_playback"
}

public enum MonitorLatencyPolicy: String, Codable, Sendable, Hashable {
    case lowestAvailable = "lowest_available"
    case balanced = "balanced"
    case qualityFirst = "quality_first"
}

public struct MonitorPolicy: Codable, Hashable, Sendable {
    public let mode: MonitorMode
    public let latencyPolicy: MonitorLatencyPolicy
    public let duckPlaybackWhileRecording: Bool
    public let autoMuteOnFeedbackRisk: Bool
    public let allowMonitoringWithoutHeadphones: Bool

    public init(
        mode: MonitorMode,
        latencyPolicy: MonitorLatencyPolicy,
        duckPlaybackWhileRecording: Bool = true,
        autoMuteOnFeedbackRisk: Bool = true,
        allowMonitoringWithoutHeadphones: Bool = false
    ) {
        self.mode = mode
        self.latencyPolicy = latencyPolicy
        self.duckPlaybackWhileRecording = duckPlaybackWhileRecording
        self.autoMuteOnFeedbackRisk = autoMuteOnFeedbackRisk
        self.allowMonitoringWithoutHeadphones = allowMonitoringWithoutHeadphones
    }

    public var monitoringEnabled: Bool {
        mode != .off
    }
}

public enum AudioCaptureContainer: String, Codable, Sendable, Hashable {
    case wav = "wav"
    case caf = "caf"
    case m4a = "m4a"
}

public enum AudioCaptureEncoding: String, Codable, Sendable, Hashable {
    case pcm16 = "pcm16"
    case pcm24 = "pcm24"
    case float32 = "float32"
    case aac = "aac"
}

public enum RecordingFailurePolicy: String, Codable, Sendable, Hashable {
    case abort = "abort"
    case preservePartialCapture = "preserve_partial_capture"
    case resumeIfRouteRecovers = "resume_if_route_recovers"
}

public enum AudioInterruptionPolicy: String, Codable, Sendable, Hashable {
    case stopImmediately = "stop_immediately"
    case pauseAndResume = "pause_and_resume"
    case continueWithoutMonitoring = "continue_without_monitoring"
}

public struct RecordingSessionConfig: Codable, Hashable, Sendable {
    public let sampleRate: AudioSampleRate
    public let channelCount: Int
    public let bitDepth: AudioBitDepth
    public let container: AudioCaptureContainer
    public let encoding: AudioCaptureEncoding
    public let routePolicy: AudioRoutePolicy
    public let monitorPolicy: MonitorPolicy
    public let failurePolicy: RecordingFailurePolicy
    public let interruptionPolicy: AudioInterruptionPolicy
    public let enablesWaveformPreview: Bool

    public init(
        sampleRate: AudioSampleRate,
        channelCount: Int,
        bitDepth: AudioBitDepth,
        container: AudioCaptureContainer,
        encoding: AudioCaptureEncoding,
        routePolicy: AudioRoutePolicy,
        monitorPolicy: MonitorPolicy,
        failurePolicy: RecordingFailurePolicy,
        interruptionPolicy: AudioInterruptionPolicy,
        enablesWaveformPreview: Bool = true
    ) throws {
        guard channelCount > 0 else {
            throw AudioCoreValidationError.invalidChannelCount(channelCount)
        }

        self.sampleRate = sampleRate
        self.channelCount = channelCount
        self.bitDepth = bitDepth
        self.container = container
        self.encoding = encoding
        self.routePolicy = routePolicy
        self.monitorPolicy = monitorPolicy
        self.failurePolicy = failurePolicy
        self.interruptionPolicy = interruptionPolicy
        self.enablesWaveformPreview = enablesWaveformPreview
    }

    public var capturesCompressedAudio: Bool {
        encoding == .aac
    }
}

public struct LevelMeterSample: Codable, Hashable, Sendable {
    public let timestampSeconds: Double
    public let peakDBFS: Double
    public let averageDBFS: Double
    public let clippedChannelCount: Int

    public init(
        timestampSeconds: Double,
        peakDBFS: Double,
        averageDBFS: Double,
        clippedChannelCount: Int = 0
    ) throws {
        guard timestampSeconds.isFinite, timestampSeconds >= 0 else {
            throw AudioCoreValidationError.invalidTimestamp(timestampSeconds)
        }

        guard peakDBFS.isFinite else {
            throw AudioCoreValidationError.invalidLevel("peak_dbfs")
        }

        guard averageDBFS.isFinite else {
            throw AudioCoreValidationError.invalidLevel("average_dbfs")
        }

        guard clippedChannelCount >= 0 else {
            throw AudioCoreValidationError.invalidChannelCount(clippedChannelCount)
        }

        self.timestampSeconds = timestampSeconds
        self.peakDBFS = peakDBFS
        self.averageDBFS = averageDBFS
        self.clippedChannelCount = clippedChannelCount
    }

    public var isClipping: Bool {
        clippedChannelCount > 0 || peakDBFS >= 0
    }
}

public enum VoiceDeliveryFormat: String, Codable, Sendable, Hashable {
    case broadcastWave = "broadcast_wave"
    case losslessReference = "lossless_reference"
    case compressedReview = "compressed_review"
}

public struct VoiceDeliveryProfile: Codable, Hashable, Sendable {
    public let profileName: String
    public let format: VoiceDeliveryFormat
    public let sampleRate: AudioSampleRate
    public let bitDepth: AudioBitDepth
    public let targetIntegratedLUFS: Double
    public let loudnessTolerance: Double
    public let peakCeilingDBTP: Double
    public let includeRoomToneTail: Bool

    public init(
        profileName: String,
        format: VoiceDeliveryFormat,
        sampleRate: AudioSampleRate,
        bitDepth: AudioBitDepth,
        targetIntegratedLUFS: Double,
        loudnessTolerance: Double,
        peakCeilingDBTP: Double,
        includeRoomToneTail: Bool = true
    ) throws {
        guard targetIntegratedLUFS.isFinite else {
            throw AudioCoreValidationError.invalidLoudnessTarget(targetIntegratedLUFS)
        }

        guard loudnessTolerance.isFinite, loudnessTolerance >= 0 else {
            throw AudioCoreValidationError.invalidTolerance(loudnessTolerance)
        }

        guard peakCeilingDBTP.isFinite, peakCeilingDBTP <= 0 else {
            throw AudioCoreValidationError.invalidPeakCeiling(peakCeilingDBTP)
        }

        self.profileName = profileName.trimmingCharacters(in: .whitespacesAndNewlines)
        self.format = format
        self.sampleRate = sampleRate
        self.bitDepth = bitDepth
        self.targetIntegratedLUFS = targetIntegratedLUFS
        self.loudnessTolerance = loudnessTolerance
        self.peakCeilingDBTP = peakCeilingDBTP
        self.includeRoomToneTail = includeRoomToneTail
    }

    public var isBroadcastSafe: Bool {
        peakCeilingDBTP <= -1 && targetIntegratedLUFS <= -16
    }
}
