# STS Reconnect and Revocation Recovery Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how STS live sessions should recover from disconnects and how revocation should behave across:

- `STSCapture` on iPhone and iPad
- `STSDirector` on macOS
- the signaling service
- invite and presence state
- command and review continuity

It answers:

1. What counts as a recoverable disconnect versus a terminated session
2. How reconnect windows should work
3. When re-approval is required
4. How revocation must differ from accidental disconnect
5. How actor, coach, and service should behave during recovery
6. How to keep local authority safe while still making remote recovery feel smooth

This is a product and systems-boundary spec.
It is not a transport implementation document.

## 2. Core Decision

Recommendation:

- Treat reconnect recovery and revocation as first-class session behaviors, not incidental network outcomes.
- Define bounded reconnect windows with explicit policy and visible participant states.
- Allow smooth recovery for brief accidental drops without turning reconnect into a hidden trust loophole.
- Treat revocation as immediate, authoritative, and intentionally final for the current session unless a fresh approval path occurs.
- Keep local actor capture continuity more important than remote session continuity.

This is the correct foundation for a trustworthy live coaching system.

## 3. Why This Matters

Realtime collaboration systems fail badly when they blur:

- accidental disconnect
- degraded network
- expired access
- revoked access
- ended session

If those states are not separated clearly, the user experience becomes dangerous:

- coaches keep trying to reconnect after being explicitly removed
- actors cannot tell whether someone is still attached
- stale commands arrive after network recovery
- session review or live control appears to persist when it should not

The correct model is:

- drops are recoverable only within bounded rules
- revocation is explicit and hard
- actor trust stays in charge
- UI labels match the real state

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Realtime_Session_Protocol_Spec_v1.md`
- `STS_Signaling_Service_Architecture_v1.md`
- `STS_Session_Invite_and_Presence_Model_v1.md`
- `STS_Capture_Overlay_and_Remote_Approval_Spec_v1.md`
- `STS_Remote_Coach_Console_Interaction_Spec_v1.md`
- `STS_Realtime_Session_Test_Harness_Plan_v1.md`

It defines how the system moves from:

- healthy connection
- to impaired or lost connection
- to either recovered continuity or explicit termination

## 5. Product Laws

## Law 1: Local actor continuity wins

If remote recovery and local capture continuity conflict, local capture continuity wins.

## Law 2: Reconnect is bounded

Reconnect must be time-bounded, policy-bounded, and visible.

## Law 3: Revocation is not a disconnect

Revocation must immediately invalidate trust and access, not merely mark the participant as offline.

## Law 4: Reconnect must never replay stale authority mutations

Recovered participants may not silently re-apply stale intents or stale command sequences.

## Law 5: Presence labels must map to recovery truth

Clients should not display "connecting" when the real state is "revoked" or "expired".

## Law 6: Recovery should degrade gracefully

The system should preserve:

- local recording
- local review
- actor awareness
- auditability

even if the remote participant cannot recover.

## 6. Recovery Vocabulary

These terms should be locked now.

## 6.1 Degraded

Transport is impaired, but the session is still active and some realtime continuity remains.

## 6.2 Disconnected

The participant lost active transport and is no longer currently connected.

## 6.3 Reconnecting

The participant is actively attempting a bounded resume under session policy.

## 6.4 Reconnect window

The short time interval during which a previously approved participant may regain connection without a fresh manual invite flow, subject to session policy.

## 6.5 Expired reconnect

The reconnect attempt arrived too late or after a disqualifying session state change.

## 6.6 Revoked

The authority device or policy explicitly removed the participant’s access for the current session.

## 6.7 Ended

The session itself is over and no reconnect is possible.

## 7. Failure Classes

Not all failures are the same.

The system should distinguish:

- transient transport drop
- prolonged disconnect
- app backgrounding or suspension later where applicable
- signaling-only disconnect
- media-plane-only impairment
- explicit revocation
- session end

Each class should lead to a different recovery posture.

## 8. Recovery State Model

Recommended effective recovery states:

- `connected`
- `degraded`
- `disconnected`
- `reconnecting`
- `reconnectExpired`
- `revoked`
- `ended`

These should be derived from:

- participant access state
- transport state
- reconnect policy state

## 9. Reconnect Policy Model

Reconnect policy should be attached to the live session and enforced by signaling and authority together.

Recommended policy fields:

- `reconnectAllowed`
- `reconnectWindowSeconds`
- `reapprovalAfterDisconnectThreshold`
- `reconnectSuppressedDuringRevocation`
- `reconnectSuppressedAfterSessionEnd`

Exact values can be tuned later.
The important requirement is that the fields exist conceptually and are enforced consistently.

## 10. Reconnect Windows

The first serious system should use one short, bounded reconnect window for accidental loss.

Recommended principles:

- brief drop should recover smoothly
- longer drop should require explicit new approval or a new join path
- no reconnect should survive session end
- no reconnect should survive explicit revocation

This protects trust while preserving usability.

## 11. Actor-Side Recovery Behavior

On the authority device, the actor should see honest recovery state without losing capture stability.

## 11.1 If disconnect occurs before recording

The actor should see:

- participant disconnected
- reconnect attempt pending if active
- option to continue or wait

## 11.2 If disconnect occurs during recording

The actor should see:

- local recording remains active
- remote participant degraded or disconnected state
- no destructive UI takeover
- reconnect outcome later if it resolves during or after the take

## 11.3 If reconnect succeeds

The actor should see:

- participant restored
- session state remains coherent
- no duplicate approval prompt unless policy requires it

## 11.4 If reconnect expires

The actor should see:

- participant no longer recoverable
- session can continue locally
- if needed, actor may later allow a fresh join request

## 11.5 If participant is revoked

The actor should see:

- explicit removed state
- remote presence cleared
- no automatic reappearance unless a new explicit approval occurs

## 12. Coach-Side Recovery Behavior

The coach console should clearly separate:

- temporary recovery
- waiting for rejoin
- explicit removal
- session ended

## 12.1 Temporary disconnect

Show:

- disconnected
- reconnecting if automatic attempt is active
- last-known session identity

## 12.2 Recovery success

Show:

- connected again
- updated session state
- no stale-control replay

## 12.3 Reconnect expired

Show:

- reconnect window expired
- guidance to rejoin if allowed
- no fake loading spinner loop

## 12.4 Revoked

Show:

- removed by host
- controls disabled
- no automatic retry

## 12.5 Session ended

Show:

- session ended
- no reconnect attempt

## 13. Signaling-Service Recovery Responsibilities

The signaling layer should:

- track reconnect eligibility
- validate reconnect tokens
- reject reconnect after revoke or expiry
- fan out roster updates
- record audit events for reconnect and revoke outcomes

It should not:

- infer actor intent from absence of traffic
- silently extend trust forever

## 14. Reconnect Token Rules

Reconnect tokens should be:

- short-lived
- scoped to participant and session
- invalidated on revoke
- invalidated on session end
- rotated or replaced where appropriate after successful recovery

This prevents reconnect from becoming a hidden long-term credential.

## 15. Snapshot and Command Recovery Rules

Recovery is not complete unless session state remains coherent.

Required rules:

- authority publishes a fresh bootstrap snapshot on successful reconnect
- remote client discards stale pre-drop transient assumptions
- old unacknowledged commands are not replayed blindly
- command ordering resumes from current authority state

This is mandatory to avoid ghost control behavior.

## 16. Recording-State Recovery Rules

Recording is the strictest recovery context.

During recording:

- local recording must continue safely
- remote reconnect must not disrupt capture layout
- no blocking approval modal should appear solely due to reconnect
- stale remote commands from before drop must not mutate current take unexpectedly

After recording:

- session may re-stabilize more visibly
- post-take review readiness may resume

## 17. Review and Marker Recovery Rules

The system should define what happens to live markers and review transitions during drops.

Recommended behavior:

- markers already acknowledged by authority remain canonical
- unacknowledged markers may be dropped or retried according to command policy, but never duplicated silently
- post-take review artifact availability should be based on authority truth, not coach presence
- coach disconnect should not block local take finalization

## 18. Revocation Model

Revocation should be actor-visible, immediate, and hard.

Revocation triggers:

- actor removes participant
- security or policy engine forces removal
- role or permission violation later

Immediate effects:

- participant token invalidated
- reconnect blocked
- media and data channels closed
- participant roster state becomes revoked
- audit event appended

## 19. Revocation Versus Denial

These are different:

- denial = join request was never approved
- revocation = approved participant lost access

UI and audit logs must reflect that difference.

## 20. Revocation During Recording

If a participant is revoked while recording:

- local recording continues
- remote participant loses access immediately
- actor sees clear but compact status
- no unstable control handoff occurs

The actor should not be punished for removing someone.

## 21. Session End Behavior

When the actor ends the session:

- reconnect is no longer possible
- roster transitions to ended
- any pending join requests expire or close
- any scoped live permissions terminate

This is not the same thing as revocation, though the remote user may experience both as "no longer connected."

## 22. Recovery Scenarios to Lock

The system should explicitly support these recovery scenarios:

1. brief network drop before recording
2. brief network drop during recording
3. reconnect success within window
4. reconnect denied after expiry
5. reconnect denied after revoke
6. revoke during live connected state
7. revoke during recording
8. session end while coach is reconnecting

These should become stable scenario IDs in the harness and validation matrix later.

## 23. Audit and Diagnostics

The system should log at minimum:

- disconnect detected
- reconnect started
- reconnect succeeded
- reconnect expired
- reconnect denied
- participant revoked
- session ended

These logs matter for:

- support
- trust
- security review
- deterministic debugging

## 24. User-Facing Labels

Recommended labels:

- degraded
- disconnected
- reconnecting
- reconnect expired
- removed
- session ended

Do not blur these into one generic "offline" state.

## 25. Testability Requirements

The recovery model should be easy to prove in the harness.

Required harness capabilities:

- fake time advancement
- disconnect injection
- reconnect within window
- reconnect after expiry
- revoke while connected
- revoke while reconnecting
- fresh snapshot emission after recovery

## 26. Phase Recommendation

## Phase RR0. Recovery and revoke law

Deliver:

- reconnect states
- revocation states
- reconnect policy model

## Phase RR1. Bounded reconnect implementation

Deliver:

- reconnect token rules
- authority-side reconnect behavior
- coach-side reconnect behavior

## Phase RR2. Revocation hardening

Deliver:

- immediate revoke propagation
- revoke during recording behavior
- clearer audit events

## Phase RR3. Recovery polish and diagnostics

Deliver:

- better recovery labels
- richer diagnostics
- clearer state timelines

## 27. Decisions To Lock Now

1. Reconnect and revocation are separate first-class session outcomes.
2. Local capture continuity takes priority over remote continuity.
3. Reconnect must be bounded by policy, expiry, and actor trust.
4. Revocation must immediately invalidate reconnect and access.
5. Recovery requires a fresh authority snapshot, not blind stale-state reuse.
6. Recording-state recovery must avoid disruptive UI and stale control replay.
7. Denial, revocation, disconnect, expiry, and session end must remain distinct in UI and audit.
8. These recovery paths must be covered in both the realtime harness and device validation program.

## 28. Recommended Next Documents

After this spec, the highest-value adjacent documents are:

1. `10_Security_and_Trust/STS_Live_Session_Trust_Abuse_Scenarios.md`
2. `03_Media_Library/STS_Owner_to_Director_Media_Pull_Model.md`
3. `04_Realtime/STS_Command_Ack_and_Stale_Command_Policy.md`

