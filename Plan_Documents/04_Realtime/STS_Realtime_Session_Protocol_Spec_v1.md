# STS Realtime Session Protocol Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the realtime backbone for live STS companion sessions.

It is the protocol and systems spec for:

- worldwide reader/coach attachment
- live actor capture sessions
- remote command and snapshot exchange
- media transport
- trust and approval
- reconnect and failure behavior

This is not a UI spec.
This is not a backend vendor selection document.
This is the contract layer that those later choices must obey.

## 2. Problem Statement

STS needs a realtime session model that allows:

- an actor to run a live recording session on iPhone or iPad
- a reader/coach/operator to join from macOS
- both parties to interact in near real time
- the actor device to remain the authority for live recording and session mutation
- the system to remain usable under network degradation
- the product to scale later into richer collaboration and industry networking

The current STS remote model is watch-based and local-session-scoped.
It is not a worldwide networked session architecture.

## 3. Core Decision

Recommendation:

- Use a dedicated signaling service plus WebRTC for primary realtime transport.
- Treat SharePlay/GroupActivities as an Apple-only enhancement layer, not the core worldwide backbone.
- Keep iPhone/iPad as the single authority for live capture sessions.
- Treat macOS as an approved remote client for live capture sessions.

## 4. Why This Decision Is Correct

### 4.1 Why not CloudKit as the realtime backbone

CloudKit is appropriate for:

- metadata sync
- user records
- admin records
- preferences and slow-moving state

CloudKit is not appropriate for:

- low-latency media transport
- realtime NAT traversal
- sub-second live command behavior
- jitter-sensitive video/audio interaction

### 4.2 Why WebRTC is the primary transport

WebRTC is the correct backbone because it is built for:

- realtime audio/video
- NAT traversal
- TURN relay fallback
- adaptive bitrate and network resilience
- low-latency data channels

The official WebRTC guidance explicitly notes that most applications require a TURN relay because direct peer sockets are often not possible across real networks. That requirement matches the intended STS worldwide coaching use case.

### 4.3 Why SharePlay is not the core backbone

SharePlay and GroupActivities are valuable, but they are not the correct universal foundation for STS live coaching.

They are excellent for:

- Apple-only shared sessions
- FaceTime-linked shared experiences
- synchronized or companion interactions
- lightweight or moderate shared state and attachments

They are not the right single backbone for:

- all worldwide actor/coach sessions
- product-owned cross-platform backend control
- call behavior outside the SharePlay/FaceTime context
- a future ecosystem that may extend beyond Apple session models

Recommendation:

- Support SharePlay later as an optional Apple-native fast path.
- Do not design the core protocol around it.

## 5. System Goals

The protocol must support:

1. authoritative live capture on iPhone/iPad
2. remote coach/reader attachment on macOS
3. low-latency media viewing and conversational interaction
4. remote command execution with approval and auditability
5. deterministic state recovery after reconnect
6. explicit trust and revocation
7. role-aware permissions
8. future expansion to more clients and richer collaboration

## 6. Non-Goals for v1

The v1 realtime system does not need to solve:

- multi-authority collaborative editing
- arbitrary participant counts
- full social graph or messaging platform behavior
- cloud render orchestration
- permanent server-side transcript truth
- cross-platform Windows/Android clients

## 7. Session Types

The protocol should distinguish between multiple session classes from the beginning.

## 7.1 `LiveCoachingSession`

Primary v1 session type.

Participants:

- one authority actor device
- one approved remote coach/reader device

Optional future:

- observer mode
- second reader
- producer/operator seat

## 7.2 `LocalControlSession`

For local companion experiences such as:

- watch remote
- same-room secondary device control

This can reuse the core command model while using a different transport.

## 7.3 `PostProductionSession`

Future scope for:

- macOS editing collaboration
- review and approval
- remote session review

This is not the same as live capture and must not inherit its authority rules by accident.

## 8. Roles and Authority

## 8.1 Roles

Define these role families:

- `authorityActor`
- `coachReader`
- `observer`
- `operator`
- `admin`

## 8.2 Authority rules

For `LiveCoachingSession`:

- exactly one authority device exists
- authority device is iPhone or iPad
- only authority device can mutate live recording state
- remote devices send intents, not direct state writes
- every accepted command is applied by authority and reflected back via a new snapshot

## 8.3 Mac role clarification

macOS may:

- view camera preview
- participate in the live call
- browse script and docs
- send transport and teleprompter commands
- drive approved session controls

macOS may not:

- directly write authoritative live session state
- directly own the actor recording session in v1

Important:

macOS can still own its own local editing and voice-over projects outside the `LiveCoachingSession` authority model.

## 9. Realtime Architecture Overview

Recommended architecture:

```text
STS Capture (iPhone/iPad)
  authoritative session state
  local recording and ASR
  camera and media capture
  command validation
  snapshot publication
  WebRTC peer

STS Signaling Service
  session bootstrap
  invite/session code validation
  presence
  trust handshake relay
  ICE exchange
  revocation and reconnect assistance

STS Director (macOS)
  remote coach/reader UI
  local command emission
  remote media consumption
  optional bidirectional audio/video
  WebRTC peer
```

## 10. Transport Decision Matrix

| Technology | Use In STS | Decision |
|---|---|---|
| WebRTC | primary realtime media and command transport | adopt |
| TURN/STUN | NAT traversal and relay support | required |
| CloudKit | metadata, admin, slow sync | keep, not realtime |
| SharePlay / GroupActivities | Apple-native optional shared-session enhancement | optional secondary path |
| WatchConnectivity | watchOS companion | keep for watch lane |
| MultipeerConnectivity | local-only discovery/transport | not primary |
| PushKit / VoIP pushes | wake/notify for qualifying live-session invites only | conditional, compliance-sensitive |
| APNs notifications | invites, fallback notifications, non-VoIP alerts | required |

## 11. Signaling and Session Bootstrap

## 11.1 Signaling responsibilities

The signaling layer should handle:

- session creation
- short-lived session code issuance
- invite redemption
- trust approval flow
- participant presence
- ICE candidate exchange
- session revocation
- reconnect tokens

The signaling layer should not carry:

- high-rate camera media
- sustained video/audio transport
- authoritative snapshot history beyond what is needed for reconnect bootstrap

## 11.2 Session creation flow

1. Actor starts a `LiveCoachingSession` on iPhone/iPad.
2. Authority device requests a new session from signaling service.
3. Service returns:
   - `sessionID`
   - short-lived join code
   - authority session token
   - expiry metadata
4. Authority device displays session code or invite action.

## 11.3 Join flow

1. Mac user enters join code or accepts invite.
2. Mac requests join from signaling service.
3. Signaling service creates a `JoinRequest`.
4. Authority device receives request.
5. Actor explicitly approves or rejects.
6. If approved:
   - signaling issues participant token
   - ICE negotiation begins
   - authority sends bootstrap snapshot after secure association

## 11.4 Rejoin flow

If a previously approved Mac disconnects:

- it may attempt resume using reconnect token
- authority decides whether session still permits resume
- service may require re-approval after timeout or security events

## 12. Trust and Approval Model

## 12.1 Trust principles

Every non-local client must be:

- identified
- approved
- role-scoped
- revocable
- auditable

## 12.2 Approval rules

`LiveCoachingSession` approval must be:

- actor-visible
- explicit
- time-bounded
- session-bounded

Approval should grant access to:

- this live session only

Approval should not automatically grant:

- future sessions
- full account access
- historical media access outside approved scope

## 12.3 Trust inputs

Possible trust signals:

- signed-in account identity
- passkey/account session
- device identity
- app attestation
- existing relationship/invite context
- approval by the live authority device

## 12.4 Revocation

Authority must be able to:

- remove participant immediately
- block reconnect
- end session for all participants

## 13. Session Identity Model

Define at least these IDs:

- `SessionID`
- `JoinCode`
- `AuthorityDeviceID`
- `ParticipantID`
- `ClientInstanceID`
- `SnapshotVersion`
- `CommandID`
- `CommandAckID`

All IDs should be:

- globally unique
- serializable
- audit-log safe

## 14. Channel Model

The realtime system should use multiple conceptual channels.

## 14.1 Signaling channel

Used for:

- session creation
- invite/join flow
- approval
- ICE exchange
- reconnect bootstrap

Transport:

- backend signaling service over secure network APIs

## 14.2 Media channel

Used for:

- actor camera/video preview to Mac
- actor audio to Mac
- optional remote reader audio/video back to authority device

Transport:

- WebRTC media tracks

## 14.3 Realtime command channel

Used for:

- remote control intents
- low-latency command ack
- compact event flows

Transport:

- WebRTC data channel preferred
- signaling fallback only for exceptional recovery cases

## 14.4 Snapshot channel

Used for:

- current authoritative state
- catch-up on join
- post-command state reflection
- reconnect recovery

Transport:

- reliable WebRTC data channel preferred
- signaling bootstrap fallback on first attach if needed

## 15. Media Model

## 15.1 Baseline media flows

V1 should support:

- authority device video uplink
- authority device audio uplink
- remote reader audio downlink to authority
- optional remote reader video downlink to authority

This creates the FaceTime-like coaching experience.

## 15.2 Actor preview rules

Mac coach should receive:

- near-real-time actor preview
- status indicators for recording/capture state
- degraded quality gracefully rather than total collapse when possible

## 15.3 Reader/coach return path

Authority device should be able to receive:

- remote coach audio
- optional remote coach video

This return path must integrate with:

- teleprompter UI
- PiP/swipe-away behavior
- recording-safe overlay rules

## 16. Command Protocol

## 16.1 Command design law

Commands must be:

- intent-based
- versioned
- idempotent where possible
- acknowledged
- validated by authority

Remote clients do not send raw state replacement.

## 16.2 Command envelope

Recommended envelope shape:

```swift
struct RealtimeCommandEnvelope: Codable {
    let protocolVersion: Int
    let sessionID: UUID
    let commandID: UUID
    let issuedAt: Date
    let issuedByParticipantID: UUID
    let clientInstanceID: UUID
    let expectedSnapshotVersion: Int?
    let payload: RealtimeCommandPayload
}
```

## 16.3 Command categories

Required categories:

- transport
- recording
- teleprompter
- script navigation
- docs/navigation
- SmartFill
- PiP
- camera view and overlay controls
- session/admin controls

## 16.4 Core command set for v1

### Transport

- `connectPreview`
- `disconnectPreview`
- `muteRemoteAudio`
- `unmuteRemoteAudio`

### Recording

- `requestStartRecording`
- `requestStopRecording`

### Teleprompter

- `showTeleprompter`
- `hideTeleprompter`
- `pauseTracking`
- `resumeTracking`
- `setSpeedBias`
- `jumpToAnchor`
- `toggleHighlightMode`

### Script/document

- `selectScriptView`
- `selectDocument`
- `nextDocument`
- `previousDocument`

### Session control

- `requestTakeMarker`
- `requestReconnectSync`
- `revokeParticipant`

### Future but reserved

- `requestSmartFillAction`
- `requestPiPAction`
- `requestEditorEntry`

## 16.5 Command result model

Every command should yield one of:

- `accepted`
- `rejected`
- `deferred`
- `superseded`

With metadata:

- reason code
- resulting snapshot version if accepted
- optional UI-safe message

## 17. Snapshot Protocol

## 17.1 Snapshot design law

The snapshot is the authority truth mirror.

Remote clients use snapshots to render current state.
They do not assemble truth by guessing from command history.

## 17.2 Snapshot envelope

Recommended shape:

```swift
struct RealtimeSnapshotEnvelope: Codable {
    let protocolVersion: Int
    let sessionID: UUID
    let snapshotVersion: Int
    let generatedAt: Date
    let authorityDeviceID: UUID
    let payload: RealtimeSnapshot
}
```

## 17.3 Required snapshot fields

`RealtimeSnapshot` should include:

- session identity
- authority status
- participant list and role summary
- connection quality summary
- recording state
- active camera and preview availability
- teleprompter visibility
- current script anchor
- tracking mode and confidence
- current document selection
- available surface flags
- PiP state summary
- SmartFill availability summary
- permission flags for current participant

## 17.4 Snapshot rules

- Authority publishes snapshot on join.
- Authority publishes snapshot after every accepted command.
- Authority may coalesce noisy state updates.
- Remote may request resync if sequence gap is detected.

## 18. Reliability and Ordering

## 18.1 Ordering expectations

Commands should be applied in authority order, not remote send order.

The protocol should support:

- duplicate detection by `CommandID`
- stale command rejection using `expectedSnapshotVersion`
- snapshot version monotonicity

## 18.2 Idempotency

These commands should be idempotent:

- show/hide teleprompter
- mute/unmute remote audio
- connect/disconnect preview

Some commands are stateful and must be guarded carefully:

- start/stop recording
- jump to anchor
- revoke participant

## 19. Network Adaptation Model

The realtime stack must adapt by policy, not only by transport defaults.

## 19.1 Quality ladder

Define quality modes such as:

- `excellent`
- `good`
- `degraded`
- `critical`

The UI should react to these, not just hide them.

## 19.2 Adaptation levers

The system may respond to poor networks by:

- lowering actor preview resolution
- lowering actor preview frame rate
- disabling remote return video
- prioritizing audio continuity over video fidelity
- reducing non-essential snapshot frequency

## 19.3 Session survival priority

Priority order under degradation:

1. command/control continuity
2. actor audio continuity
3. actor preview continuity
4. remote return audio
5. remote return video

## 20. Audio Architecture for Live Coaching

## 20.1 Audio buses

The protocol and client architecture must preserve these conceptual buses:

- `RecognitionInputBus`
- `SessionPlaybackBus`
- `RemoteCoachInputBus`
- `RecordingCaptureBus`

## 20.2 Recognition safety law

Speech recognition must never directly consume:

- remote coach playback audio
- spatialized playback mix
- final speaker output

It must consume:

- dry, isolated actor speech input path

## 20.3 Echo and route policy

If remote coach audio is audible near the actor:

- enable echo cancellation where applicable
- use route-aware ducking rules
- prevent remote audio from auto-advancing actor teleprompter state

## 21. Overlay and PiP Policy for Live Sessions

The authority device may show coach video/audio in a picture-in-picture-style or floating reader surface.

Rules:

- actor camera preview remains primary
- reader surface must be dismissible or auto-hideable
- recording mode may reduce or minimize reader overlay
- overlay policy must be driven by snapshot + local device rules, not ad hoc view state

## 22. Security and Privacy Requirements

## 22.1 Baseline requirements

All realtime traffic must be:

- encrypted in transit
- authenticated
- role-scoped
- revocable

## 22.2 Session access requirements

No client should receive session access without:

- authenticated identity or equivalent approved trust path
- explicit authority approval
- scoped participant token

## 22.3 Attestation and abuse resistance

Future hardening should include:

- App Attest / DeviceCheck integration where appropriate
- abuse/rate limiting on join attempts
- invite replay protection
- reconnect token expiry

## 22.4 Recording transparency

The protocol and UI must make recording state explicit.

No remote participant should be uncertain whether:

- the authority device is recording
- their return path is active
- they are still attached to the live session

## 23. Push and Wake Strategy

## 23.1 General approach

Use normal notifications for:

- invite awareness
- offline join awareness
- session-ready nudges

Use specialized wake strategies only when the product behavior truly qualifies.

## 23.2 PushKit caution

PushKit supports VoIP-class scenarios, but it should only be used if the live STS session behavior genuinely fits Apple’s allowed live-communication usage model.

Recommendation:

- treat PushKit as conditional
- do not make the protocol depend on PushKit availability
- design the realtime system so it still works with ordinary notification and user-driven resume flows

## 24. SharePlay Integration Strategy

## 24.1 SharePlay position in the architecture

SharePlay should be treated as:

- optional enhancement
- Apple-only convenience layer
- discovery/join shortcut in specific contexts

It should not become:

- the only join path
- the only shared state backbone
- the required transport for STS sessions

## 24.2 SharePlay use cases

Good later use cases:

- Apple-only reader/coach quick join
- shared document/script review in supported contexts
- synchronized non-core collaborative surfaces

Not recommended as core:

- primary worldwide actor/coach transport
- authoritative live recording session control backbone

## 25. Failure Modes and Recovery

## 25.1 Remote disconnect

If Mac disconnects:

- authority device continues recording locally
- remote command control freezes
- authority UI shows disconnect state
- reconnect may restore state from latest snapshot

## 25.2 Authority network loss

If authority loses network:

- recording continues locally if possible
- remote session enters reconnect pending
- authority remains local truth

## 25.3 Snapshot gap

If remote detects snapshot version gap:

- request resync
- authority sends full current snapshot

## 25.4 Command timeout

If a command is not acknowledged:

- remote marks it pending then expired
- remote does not assume success

## 25.5 Re-approval conditions

Re-approval may be required if:

- session duration exceeds threshold
- authority revokes participant
- reconnect token expires
- risk signals change materially

## 26. Metrics and Observability

The realtime layer should emit structured metrics for:

- join latency
- approval latency
- ICE completion latency
- command ack latency
- snapshot publish frequency
- reconnect success rate
- audio/video packet health summary
- session duration
- disconnect reasons

These metrics should be:

- privacy-aware
- aggregate-friendly
- useful for live-quality triage

## 27. Protocol Versioning

The protocol must be versioned from the first implementation.

Minimum requirement:

- `protocolVersion` on every command and snapshot envelope
- additive field evolution where possible
- explicit compatibility rules

## 28. Rollout Phases

## Phase R0. Contract and simulation

Deliverables:

- protocol types
- local simulation harness
- command/snapshot ordering tests

## Phase R1. Local-only mocked transport

Deliverables:

- in-process authority + remote simulation
- UI binding to mock snapshots

## Phase R2. Signaling and approval MVP

Deliverables:

- session creation
- join code
- explicit approval
- command/snapshot exchange over mock or limited real transport

## Phase R3. Primary WebRTC media session

Deliverables:

- actor preview uplink
- remote audio return
- data channel commands

## Phase R4. Reconnect and degraded-network hardening

Deliverables:

- resume tokens
- quality adaptation
- disconnect handling

## Phase R5. SharePlay enhancement lane

Deliverables:

- Apple-only convenience path
- optional session bootstrap enhancements

## 29. Test Matrix

Required test layers:

### Protocol tests

- command serialization
- snapshot serialization
- version compatibility
- idempotency
- duplicate command handling

### Authority tests

- only one authority exists
- remote cannot directly mutate live state
- rejected commands do not change snapshot version

### Trust tests

- approval required
- revocation works
- reconnect token expiry works

### Transport tests

- connection under NAT and relay scenarios
- TURN fallback path
- poor network degradation policy

### Lifecycle tests

- remote disconnect during recording
- authority background/foreground transitions where allowed
- reconnect after transient network loss

### UX-level tests

- actor sees recording state clearly
- coach sees connection quality clearly
- command results are surfaced deterministically

## 30. Open Decisions To Resolve Later

These are intentionally deferred to implementation planning:

1. final backend/service vendor or custom service choice
2. exact TURN provider strategy
3. exact auth identity stack
4. exact reconnect token TTL
5. exact command batch/coalescing rules
6. exact media codec ladder
7. exact background wake behavior by target

## 31. Final Protocol Recommendation

Lock these recommendations now:

1. WebRTC is the primary realtime media and command transport.
2. TURN relay support is mandatory, not optional.
3. CloudKit is not the realtime backbone.
4. SharePlay is a future enhancement, not the core transport.
5. iPhone/iPad remains the sole authority for live capture sessions.
6. macOS is an approved remote client for live capture sessions.
7. Commands are intent-based and authority-validated.
8. Snapshots are the only remote rendering truth.
9. Reconnect and revocation are first-class features, not later polish.
10. Audio recognition path must stay isolated from remote playback path.

## 32. Sources Consulted

Primary sources used for this planning recommendation:

- Apple PushKit documentation
- Apple GroupActivities and GroupSessionMessenger documentation
- Apple SharePlay documentation and WWDC guidance
- Apple Security overview
- WebRTC official TURN guidance

Representative links:

- https://developer.apple.com/documentation/PushKit
- https://developer.apple.com/documentation/groupactivities/groupsessionmessenger
- https://developer.apple.com/documentation/groupactivities/groupsessionmessenger/messages
- https://developer.apple.com/videos/play/wwdc2023/10239/
- https://developer.apple.com/jp/shareplay/
- https://developer.apple.com/security/
- https://webrtc.org/getting-started/turn-server

## 33. Recommended Next Planning Document

Create next:

- `05_Script_and_Teleprompter/STS_Script_and_Teleprompter_Domain_Spec.md`

Reason:

- the script domain and alignment model are the next highest-impact contracts after the realtime backbone
- they directly shape live coaching, actor tracking, document behavior, and UI surfaces across iPhone, iPad, and Mac

End of document.
