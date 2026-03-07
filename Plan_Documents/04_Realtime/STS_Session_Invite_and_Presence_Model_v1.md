# STS Session Invite and Presence Model

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how STS live-session invites and participant presence should work across:

- `STSCapture` on iPhone and iPad
- `STSDirector` on macOS
- the signaling service
- approval and trust flows
- reconnect and revocation behavior

It answers:

1. How a live session becomes joinable
2. What kinds of invites should exist
3. How join codes and direct invites differ
4. How presence should be represented and surfaced
5. How invite, presence, approval, and revocation states fit together
6. How the system should scale into richer collaboration later without breaking the core model

This is a product and systems-boundary spec.
It is not a UI-only spec or a backend-only spec.

## 2. Core Decision

Recommendation:

- Treat invites and presence as first-class realtime models, not ad hoc signaling side effects.
- Support both short-lived join codes and direct invite links from day one.
- Keep all live-session access session-scoped, role-scoped, and revocable.
- Represent presence as explicit participant state, not inferred UI guesswork.
- Keep the actor authority device in charge of final approval, even when a direct invite exists.

This is the correct foundation for safe, understandable live coaching sessions.

## 3. Why This Matters

Without a clear invite and presence model, the product will become confusing fast.

Failure modes look like:

- unclear whether someone is merely invited or actually approved
- stale join codes still appearing valid
- reconnect behavior that feels like a security hole
- remote users unsure whether the actor can see them
- actor unsure whether someone is really connected
- no coherent path from invite to approved live presence

The correct model is:

- invitation is explicit
- approval is explicit
- presence is explicit
- expiry is explicit
- revocation is explicit

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Realtime_Session_Protocol_Spec_v1.md`
- `STS_Signaling_Service_Architecture_v1.md`
- `STS_Capture_Overlay_and_Remote_Approval_Spec_v1.md`
- `STS_Remote_Coach_Console_Interaction_Spec_v1.md`
- `STS_Security_Trust_and_Attestation_Plan_v1.md`

It defines the contract that connects:

- session bootstrap
- human trust decisions
- participant visibility
- reconnect and revocation posture

## 5. Foundational Vocabulary

These terms should be locked now.

## 5.1 Invite

An invite is a session-scoped access offer that allows a remote client to request entry into a live session.

An invite does not equal approval.

## 5.2 Join Code

A join code is a short-lived, human-readable token used to request access to a live session.

It is optimized for:

- verbal sharing
- typed entry
- quick reader or coach attachment

## 5.3 Direct Invite

A direct invite is an app-aware link or structured share action bound to a session and intended recipient or role.

It is optimized for:

- faster entry
- fewer entry errors
- better context on the Mac side

## 5.4 Join Request

A join request is the pending request generated when a remote client redeems a code or direct invite.

It exists between:

- invite redemption
- actor approval or denial

## 5.5 Participant Presence

Participant presence is the system’s explicit model of whether a participant is:

- invited
- pending
- approved
- connected
- degraded
- disconnected
- revoked

## 5.6 Session Roster

A session roster is the current live participant list for a session, including roles and presence states.

## 5.7 Reconnect Window

A reconnect window is the bounded time interval during which a previously approved participant may resume access without a fully fresh invite flow, subject to session policy.

## 6. Product Laws

## Law 1: Invite is not approval

No invite mechanism should silently grant live-session access without actor-side approval.

## Law 2: Presence must be explicit

Clients should not infer presence from partial transport signals alone.
Presence should be a modeled state.

## Law 3: Every live participant must be visible to the actor

The actor authority device should always know who is present, pending, or revoked.

## Law 4: Joinability is time-bounded

Join codes, join requests, and reconnect tokens must expire.

## Law 5: Reconnect is a privilege, not a loophole

Reconnect should feel smooth without becoming a hidden permanent trust channel.

## Law 6: Role and invite scope are linked

An invite should carry enough information to express intended role and permissions.

## Law 7: Session roster must survive UI differences

iPhone, iPad, and macOS may render presence differently, but the underlying roster truth must be the same.

## 7. Invite Types

The first serious system should support two primary invite types.

## 7.1 Manual join code

Use when:

- actor shares a short code verbally or by message
- coach joins from another machine manually

Properties:

- short-lived
- human-readable
- session-scoped
- role-intended but not fully trusted

## 7.2 Direct app invite

Use when:

- actor sends a targeted invite through system share or app action
- coach clicks or opens into `STSDirector`

Properties:

- richer context than a raw code
- can pre-fill session identity and intended role
- still requires actor-side approval

## 7.3 Future invite types

Reserve seams for later:

- recurring coach relationships
- organization-scoped invites
- observer invites
- scheduled session invites

Do not overbuild these now.

## 8. Invite Object Model

An invite should include at minimum:

- `inviteID`
- `sessionID`
- `inviteKind`
- `intendedRole`
- `createdAt`
- `expiresAt`
- `issuerUserID`
- `issuerDeviceID`
- `status`
- `redeemedAt` optional
- `redeemedByUserID` optional

Recommended statuses:

- `active`
- `redeemed`
- `expired`
- `revoked`

## 9. Join Request Model

A join request should include at minimum:

- `joinRequestID`
- `sessionID`
- `inviteID` optional for manual code flow
- `requestingUserID`
- `requestingClientInstanceID`
- `requestedRole`
- `createdAt`
- `expiresAt`
- `status`

Recommended statuses:

- `pending`
- `approved`
- `denied`
- `expired`
- `withdrawn`

## 10. Participant Presence Model

Presence should be modeled at two related levels:

- participant approval/access state
- transport connection state

Do not collapse them into one vague online/offline dot.

## 10.1 Participant access state

Recommended states:

- `invited`
- `requestPending`
- `approved`
- `revoked`
- `ended`

## 10.2 Transport presence state

Recommended states:

- `notConnected`
- `connecting`
- `liveReady`
- `recordingConnected`
- `degraded`
- `disconnected`
- `reconnecting`

## 10.3 Effective presence presentation

User-facing presence may combine these into understandable labels like:

- invited
- awaiting approval
- joining
- connected
- recording with you
- degraded
- disconnected
- removed

## 11. Session Roster Model

A session roster should include:

- authority participant
- pending join requests
- approved participants
- participant roles
- participant display names
- effective presence state
- last-seen timestamps

The roster should be small and explicit in v1.

Primary v1 expectation:

- one authority actor
- one coach or reader

The model should still support future additional participants later.

## 12. Invite Creation Flow

Recommended flow:

1. Actor starts live session on `STSCapture`.
2. Authority device requests session create from signaling.
3. Signaling returns session identity and joinability metadata.
4. Actor chooses:
   - show join code
   - send direct invite
5. Invite metadata becomes active for a bounded period.

The actor should always understand whether the session is currently joinable.

## 13. Join Code Flow

Recommended flow:

1. Actor reveals join code on iPhone or iPad.
2. Coach enters code in `STSDirector`.
3. Signaling validates code and session status.
4. Signaling creates `JoinRequest`.
5. Actor sees pending requester and can approve, deny, or block.
6. If approved, participant token and connection bootstrap are issued.

Important:

- code redemption creates a request, not an automatic attachment

## 14. Direct Invite Flow

Recommended flow:

1. Actor sends direct invite from session UI.
2. Invite encodes session context and intended role.
3. Coach opens invite in `STSDirector`.
4. Signaling resolves the invite and creates or resumes `JoinRequest`.
5. Actor still confirms or denies.

Benefits:

- less typing friction
- clearer identity and role context
- better future path to scheduled sessions

## 15. Approval Integration

Invite and presence must map cleanly onto the capture approval surface.

Rules:

- every new join request becomes an approval event on the actor device
- approval is visible in the capture overlay model
- denial closes the request cleanly
- block should prevent repeated noisy attempts from the same actor account or client instance under policy

If the actor is recording:

- the pending request should wait in queue
- the session may display a banner or chip
- no hard modal takeover should occur unless safety requires it

## 16. Presence Behavior by Client

## 16.1 Actor authority device

Must show:

- whether the session is joinable
- whether a request is pending
- whether a coach is approved
- whether that coach is connected, degraded, or gone

## 16.2 Remote coach console

Must show:

- awaiting approval
- connecting
- live connected
- degraded
- disconnected
- revoked

## 16.3 Signaling service

Must track:

- session joinability
- request lifecycle
- participant last-seen state
- expiry and revocation state

## 17. Presence During Recording

Recording is the most sensitive state.

Presence rules during recording:

- actor should still see whether remote participant is present
- coach should still know whether actor is recording
- degraded connection should be surfaced honestly
- pending first-time join requests should not interrupt recording with a full-screen takeover

Recommended user-facing labels:

- connected
- recording
- degraded while recording
- disconnected during take

## 18. Reconnect Model

Reconnect should feel graceful, but it must stay bounded.

Recommended reconnect behavior:

- previously approved participant may attempt resume during a bounded reconnect window
- service validates reconnect token and session state
- actor may not need to re-approve every brief drop
- service should require new approval after meaningful expiry, revoke event, or suspicion

## 18.1 Reconnect window rules

Recommended principles:

- keep the window short
- restart approval after larger interruptions
- never let reconnect outlive the live session meaningfully

Exact durations can be tuned later.
The important rule is that reconnect is bounded and policy-driven.

## 19. Revocation Model

The actor authority device must be able to:

- remove a participant
- stop session joinability
- end the session

Effects of revocation:

- participant tokens become unusable
- presence changes to removed or revoked
- live media and command channels close
- shared review scope follows the separate media-permissions model

Revocation should be visible, not silent.

## 20. Expiry Rules

The system should explicitly expire:

- join codes
- direct invite redemption windows
- pending join requests
- reconnect tokens
- ended sessions

Expired invite artifacts should not appear indistinguishable from active ones.

## 21. Presence and Trust Indicators

The system should use plain, consistent indicators.

Recommended indicators:

- joinable
- pending approval
- approved
- connected
- recording
- degraded
- disconnected
- revoked
- ended

Avoid vague labels like:

- maybe online
- active-ish
- unavailable for now

This product should be clear, not cute.

## 22. Privacy and Safety Rules

The invite model must not expose unnecessary private data.

Do not expose through the invite:

- private owner library contents
- backup paths
- unnecessary personal identifiers
- hidden session history

An invite should reveal only what is needed to request entry safely.

## 23. Future Scalability Seams

The model should support future additions such as:

- scheduled sessions
- preferred coach relationships
- multi-seat sessions
- observer mode
- organization-level trust policies

Do not make the v1 model depend on those future features.

## 24. Phase Recommendation

## Phase SIP0. Core invite and presence law

Deliver:

- invite object model
- join request model
- participant presence model
- roster model

## Phase SIP1. Manual code and direct invite flows

Deliver:

- short-lived join code flow
- direct invite flow
- actor-side pending approval queue

## Phase SIP2. Reconnect and revocation polish

Deliver:

- reconnect window policy
- participant removal UX
- clearer degraded and disconnected presence states

## Phase SIP3. Future extension seam

Deliver:

- observer and multi-seat compatibility
- scheduled invite seam
- richer policy integration

## 25. Decisions To Lock Now

1. Invite, join request, approval, and presence are separate modeled concepts.
2. Join codes and direct invites should both exist, but neither bypasses actor approval.
3. Presence must be explicit and stateful, not guessed from partial transport hints.
4. Every live participant must be visible to the actor authority device.
5. Reconnect is bounded, policy-driven, and revocable.
6. Expiry rules must apply to invites, requests, reconnect tokens, and sessions.
7. The session roster should be the shared truth across iPhone, iPad, macOS, and signaling.
8. Future richer collaboration should extend this model instead of replacing it.

## 26. Recommended Next Documents

After this spec, the highest-value adjacent documents are:

1. `11_Test_Strategy/STS_Realtime_Session_Test_Harness_Plan.md`
2. `08_STS_Director_macOS/STS_Import_and_Reference_Media_Mode_Spec.md`
3. `04_Realtime/STS_Reconnect_and_Revocation_Recovery_Spec.md`

