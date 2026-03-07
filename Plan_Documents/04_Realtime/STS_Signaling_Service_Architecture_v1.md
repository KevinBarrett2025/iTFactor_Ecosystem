# STS Signaling Service Architecture

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the signaling and session-coordination backend architecture for the STS realtime system.

It answers:

1. What the signaling service is responsible for
2. What it must never become responsible for
3. What backend components should exist
4. How live-session create, join, approval, revoke, and reconnect flows should work
5. How TURN credentials and peer negotiation should be handled
6. What storage, TTL, and audit policies should exist

This is a system architecture spec, not a client UI spec.

## 2. Problem Statement

The client-side realtime protocol is defined, but STS still needs a concrete service architecture to make it real.

The system must support:

- actor authority sessions on iPhone/iPad
- remote coach attachment from macOS
- explicit approval and scoped access
- ICE exchange and TURN relay support
- reconnect and revocation
- notification and wake flows
- operational visibility

The signaling system must exist because WebRTC peers still need coordinated session setup, identity checks, transport bootstrap, and lifecycle management.

## 3. Core Decision

Recommendation:

- Build a dedicated STS signaling service as a thin, stateful coordination layer.
- Keep it intentionally narrow.
- Use it for identity-aware session orchestration, not for primary media transport and not for permanent project truth.

## 4. Service Design Laws

## Law 1: Signaling is coordination, not the product database

The signaling service should manage:

- session lifecycle
- participant presence
- approval workflow
- ICE exchange
- token issuance

It should not become:

- the canonical project/session/take database
- the permanent script store
- the media transport plane

## Law 2: Session truth still belongs to the authority client

For live coaching sessions:

- iPhone/iPad is authoritative for session mutation
- signaling coordinates access and transport setup
- signaling does not replace client authority

## Law 3: Short-lived state by default

The signaling system should prefer:

- short-lived tokens
- expiring session codes
- ephemeral presence state
- bounded event retention

## Law 4: Every join is scoped and revocable

No attachment should create a durable hidden trust relationship.

## Law 5: TURN is first-class

The architecture must assume TURN relay use is normal, not exceptional.

## 5. High-Level Service Topology

Recommended service decomposition:

```text
STS Identity Service
  account sessions
  passkey / auth integration
  role and policy lookup

STS Signaling API
  session create/join/approve/revoke
  presence
  token issuance
  reconnect bootstrap

STS Realtime Event Broker
  participant presence fanout
  approval notifications
  signaling event delivery

STS TURN Credential Service
  short-lived relay credentials

STS Notification Service
  APNs session invite and status nudges

STS Audit Service
  security- and admin-significant event recording

Data stores
  ephemeral session store
  bounded audit store
  configuration store
```

This does not require six different deployables on day one.

It does require six different responsibilities.

They may begin as:

- one service binary
- multiple internal modules
- one or two storage backends

Then split later if scale or team boundaries justify it.

## 6. Core Backend Components

## 6.1 Identity Service

Responsibilities:

- authenticated user lookup
- account-session verification
- role resolution
- account state and policy checks

Inputs:

- account token or session
- passkey or approved auth results from the account stack

Outputs:

- stable user identity
- account status
- role and policy context

## 6.2 Signaling API

Responsibilities:

- create live session
- join session
- publish join request
- accept or reject participant
- issue scoped session tokens
- publish ICE candidates and SDP metadata
- revoke participant
- close or expire session

## 6.3 Realtime Event Broker

Responsibilities:

- fan out signaling events between current participants
- support lightweight low-latency event delivery
- avoid requiring every interaction to poll a database

Implementation options later:

- websocket-based event stream
- managed pub/sub
- session-scoped event channels

## 6.4 TURN Credential Service

Responsibilities:

- issue short-lived relay credentials
- bind credentials to session scope where possible
- support credential refresh when needed

This may be:

- an internal module
- a thin credential issuer in front of a TURN provider

## 6.5 Notification Service

Responsibilities:

- send APNs invite nudges
- send approval-related nudges if required
- support offline awareness without becoming the realtime plane

## 6.6 Audit Service

Responsibilities:

- persist join, approval, revoke, and security-relevant events
- support support/ops investigation
- maintain privacy-aware structured logs

## 7. Data Model

The signaling system needs explicit bounded models.

## 7.1 `LiveSessionRecord`

Represents an active or recently-ended realtime session.

Required fields:

- `sessionID`
- `createdAt`
- `expiresAt`
- `authorityUserID`
- `authorityDeviceID`
- `status`
- `joinCodeHash`
- `sessionPolicy`
- `currentSnapshotVersionHint` optional

## 7.2 `JoinRequestRecord`

Represents a pending join attempt.

Required fields:

- `joinRequestID`
- `sessionID`
- `requestingUserID`
- `requestingClientInstanceID`
- `requestedRole`
- `createdAt`
- `expiresAt`
- `status`

## 7.3 `ParticipantSessionRecord`

Represents an approved session participant.

Required fields:

- `participantID`
- `sessionID`
- `userID`
- `role`
- `approvedAt`
- `expiresAt`
- `revokedAt`
- `connectionState`
- `reconnectTokenHash`

## 7.4 `PresenceRecord`

Represents active connection state for an app instance.

Required fields:

- `clientInstanceID`
- `participantID`
- `lastSeenAt`
- `channelState`
- `networkHints`

Presence should be ephemeral and TTL-driven.

## 7.5 `IceExchangeRecord`

Represents current signaling state needed to complete peer connection setup.

This may be stored ephemerally or streamed directly.

Required fields:

- `sessionID`
- `fromClientInstanceID`
- `toClientInstanceID`
- `exchangeType`
- `payload`
- `createdAt`

## 7.6 `RealtimeAuditEvent`

Security- and ops-relevant audit event.

Examples:

- session created
- join requested
- join approved
- join rejected
- participant revoked
- reconnect denied
- suspicious token use

## 8. Session Lifecycle

## 8.1 Session creation

1. Authenticated authority client requests session create.
2. Identity/policy checks run.
3. Service creates `LiveSessionRecord`.
4. Join code and authority-scoped session token are issued.
5. Event broker opens authority session channel.

## 8.2 Join request

1. Remote client submits join code or invite token.
2. Service validates session status and join code expiry.
3. Identity and policy checks run.
4. `JoinRequestRecord` is created.
5. Authority receives pending request event.

## 8.3 Approval

1. Authority accepts or rejects.
2. If rejected:
   - join request status updates
   - requester receives rejection event
3. If approved:
   - `ParticipantSessionRecord` created
   - scoped participant token issued
   - TURN credential flow enabled
   - event broker opens participant channel

## 8.4 ICE exchange

1. Peers exchange SDP/candidate data through signaling channels.
2. Service only relays and bounds this exchange.
3. Service does not attempt to interpret media content.

## 8.5 Active session

During the active session:

- event broker relays lightweight signaling events
- presence is refreshed
- reconnect tokens may be rotated or extended
- audit events are appended for significant state changes

## 8.6 Revoke

1. Authority or policy layer revokes participant.
2. Participant token is invalidated.
3. Presence and signaling channels are torn down.
4. Audit event recorded.

## 8.7 Session end

1. Authority ends session or session expires.
2. Session state moves to terminal status.
3. Active participant sessions are invalidated.
4. Presence and ICE state are purged by TTL or explicit cleanup.

## 9. Token Strategy

The signaling system should issue multiple token classes.

## 9.1 Authority session token

Purpose:

- authenticate authority’s rights over the active live session

Properties:

- short-lived
- session-scoped
- renewable while the session is healthy

## 9.2 Participant session token

Purpose:

- authenticate approved remote attachment

Properties:

- role-scoped
- short-lived
- revocable
- session-specific

## 9.3 Reconnect token

Purpose:

- allow bounded reconnect without full re-approval in safe cases

Properties:

- shorter-lived than durable account tokens
- revocable
- session-specific
- invalid after security events or policy changes

## 9.4 TURN credential token

Purpose:

- obtain relay service access

Properties:

- very short-lived
- session-bound where possible
- not reusable as general account auth

## 10. Presence and Channel Strategy

## 10.1 Presence model

Presence should be soft-state, not heavy durable truth.

Use heartbeat or event-driven refresh with TTL.

Presence fields may include:

- connected
- reconnecting
- stale
- disconnected

## 10.2 Channel model

Recommended runtime channels:

- authority channel
- per-participant signaling channel
- session event stream

Implementation may use:

- websockets
- managed bidirectional realtime channels
- long-lived HTTP/2 streams if justified

Recommendation:

- prefer websocket-style bidirectional signaling first

## 11. TURN and Relay Architecture

## 11.1 TURN is mandatory

Because relay use is expected in real networks, the service architecture must treat TURN as baseline infrastructure.

## 11.2 Credential issuance

The signaling layer should issue or broker:

- short-lived TURN credentials
- session-context metadata sufficient for relay usage

## 11.3 What not to do

- do not hardcode static TURN credentials in apps
- do not issue broad long-lived relay secrets

## 11.4 Provider posture

The architecture should remain provider-agnostic.

Use an interface such as:

- `RelayCredentialProvider`

This preserves the ability to:

- self-host later
- use a managed provider first
- switch without changing clients materially

## 12. Notification and Wake Strategy

## 12.1 APNs use

Use APNs for:

- invite awareness
- pending-approval nudges where appropriate
- offline status nudges

Do not use APNs as a realtime state channel.

## 12.2 PushKit caution

If PushKit is eventually used, it should only be used where the product’s live communication behavior clearly qualifies.

Design the signaling system so:

- PushKit is helpful
- PushKit is not required for core correctness

## 13. Storage Strategy

Use bounded stores.

## 13.1 Ephemeral session store

Holds:

- active sessions
- join requests
- participant session state
- short-lived ICE exchange support

TTL-driven cleanup should be normal.

## 13.2 Audit store

Holds:

- durable security- and support-relevant events

Retention should be policy-driven.

## 13.3 Config store

Holds:

- environment config
- policy toggles
- feature gates
- provider mappings

## 14. API Surface Recommendations

Representative API groups:

## 14.1 Session APIs

- `POST /realtime/sessions`
- `POST /realtime/sessions/{id}/end`
- `GET /realtime/sessions/{id}`

## 14.2 Join APIs

- `POST /realtime/join-requests`
- `POST /realtime/join-requests/{id}/approve`
- `POST /realtime/join-requests/{id}/reject`

## 14.3 Participant APIs

- `POST /realtime/participants/{id}/revoke`
- `POST /realtime/participants/{id}/refresh`

## 14.4 TURN APIs

- `POST /realtime/sessions/{id}/relay-credentials`

## 14.5 Presence APIs

- websocket or stream-based session presence updates
- heartbeat endpoint only if necessary

These paths are conceptual and can change, but the responsibility split should remain.

## 15. Security and Policy Integration

The signaling service must integrate with the security plan.

Checks required before sensitive operations:

- authenticated account session
- role eligibility
- device/app trust score where available
- rate limits and abuse checks
- token validity

## 15.1 Abuse controls

Apply:

- join-attempt rate limiting
- repeated code-guess throttling
- reconnect abuse throttling
- suspicious-device monitoring

## 16. Observability and Operations

The signaling system should emit structured telemetry for:

- session creation latency
- join request volume
- approval latency
- rejection rate
- reconnect success rate
- ICE negotiation failure rate
- relay usage rate
- service error rate
- stale-presence cleanup metrics

## 16.1 Operational dashboards later

At minimum support:

- active session count
- active participant count
- approval backlog or latency
- TURN usage trends
- error and disconnect reasons

## 17. Deployment Strategy

## 17.1 Initial deployment posture

Recommended initial posture:

- one logical service codebase
- modular internal architecture
- stateless API workers where possible
- externalized store/cache

This keeps early operations simple while preserving future service separation.

## 17.2 Evolution path

Split later if needed into:

- signaling API
- event broker layer
- TURN credential service
- audit pipeline

## 18. Build vs Buy Guidance

The signaling architecture should be backend-owned in design, but provider-agnostic in interfaces.

That means:

- core STS session model is yours
- relay and some event infrastructure may be bought or managed first
- provider-specific assumptions should be wrapped behind interfaces

Good candidates for abstraction:

- relay credential provider
- websocket/session channel provider
- notification provider

## 19. Failure Modes and Recovery

## 19.1 Authority client crash or disconnect

If authority disappears:

- session may enter reconnect grace state
- participant controls freeze
- join requests stop being approvable
- session ends after policy timeout if authority does not return

## 19.2 Broker outage

If event broker fails:

- do not lose durable audit state
- clients should surface degraded session state
- reconnect once service recovers

## 19.3 TURN issuance failure

If relay credentials cannot be issued:

- peer connection setup should fail explicitly
- clients should not be left waiting silently

## 19.4 Duplicate approvals

The service must make approval operations idempotent.

## 20. Testing Requirements

The signaling system should be validated with:

### API tests

- session create/end
- join request
- approve/reject
- revoke

### Security tests

- unauthorized request rejection
- expired token rejection
- join-code brute-force throttling
- revocation enforcement

### TTL and cleanup tests

- stale join request expiry
- stale presence expiry
- ended session cleanup

### Realtime event tests

- event delivery ordering
- reconnect stream continuity
- duplicate event handling

### TURN tests

- credential issuance
- expiry
- refresh handling

## 21. Risks To Avoid

### Risk 1

Letting the signaling system grow into the full product backend.

Avoid by:

- narrow responsibility boundaries

### Risk 2

Storing too much durable state in the signaling plane.

Avoid by:

- ephemeral-by-default design

### Risk 3

Making the system provider-specific too early.

Avoid by:

- explicit interfaces for relay and channel providers

### Risk 4

Treating APNs as a live state channel.

Avoid by:

- keeping notifications as wake/nudge only

### Risk 5

Treating TURN as optional.

Avoid by:

- relay-first operational planning

## 22. Final Recommendation

Lock these decisions now:

1. build a narrow dedicated signaling service
2. keep project/media truth out of the signaling plane
3. use ephemeral session and participant state with TTL cleanup
4. make approval, revoke, reconnect, and TURN issuance first-class
5. keep relay and event infrastructure provider-agnostic
6. treat observability and abuse controls as built-in, not later polish

## 23. Sources Consulted

Primary sources used for this planning recommendation:

- WebRTC TURN guidance
- Apple PushKit documentation
- Apple GroupActivities / GroupSessionMessenger references
- Apple security overview

Representative links:

- [TURN server guidance](https://webrtc.org/getting-started/turn-server)
- [PushKit](https://developer.apple.com/documentation/PushKit)
- [GroupSessionMessenger](https://developer.apple.com/documentation/groupactivities/groupsessionmessenger)
- [GroupSessionMessenger messages](https://developer.apple.com/documentation/groupactivities/groupsessionmessenger/messages)
- [Security Overview](https://developer.apple.com/security/)

## 24. Recommended Next Planning Document

Create next:

- `07_SmartFill/STS_SmartFill_Utility_Functional_Spec.md`

Reason:

- the major backend/bootstrap questions are now covered enough that the next high-value execution sub-spec is the utility product shell for the first canonical SmartFill implementation lane

End of document.
