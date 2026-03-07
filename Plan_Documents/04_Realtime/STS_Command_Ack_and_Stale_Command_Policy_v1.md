# STS Command Ack and Stale-Command Policy

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how remote command requests, acknowledgements, and stale-command rejection should work across STS live sessions.

It answers:

1. How a remote coach or reader command should be represented
2. Which layer is responsible for accepting, rejecting, and acknowledging commands
3. When a command is fresh, stale, duplicate, superseded, or forbidden
4. How command behavior should change across reconnect, revocation, and degraded states
5. How the authority device and remote client should present command outcomes
6. What the harness and audit layers must prove

This is a product and systems-boundary spec.
It is not a transport implementation file or repo ticket list.

## 2. Core Decision

Recommendation:

- Treat every remote command as an explicit intent request sent to the authority device, never as a direct state mutation.
- Require an authority-owned acknowledgement contract for every command that passes transport receipt.
- Define command freshness using authority epoch, session state, snapshot recency, role scope, and TTL, not just delivery order.
- Reject stale, duplicate, revoked, or out-of-state commands deterministically and audibly.
- Make reconnect restore observation first and command power second, only after fresh authority truth is re-established.

This is the correct foundation for safe live coaching control.

## 3. Why This Matters

Realtime command systems fail when they rely on implied success.

That failure mode looks like:

- coach presses a control and has no idea whether it applied
- stale commands arrive after reconnect and mutate the wrong session state
- duplicate taps create duplicate side effects
- revoked participants keep sending requests that appear to work
- transport delivery is mistaken for product success

The right model is:

- command is explicit
- acknowledgement is explicit
- snapshot truth is explicit
- staleness is explicit
- rejection reasons are explicit

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Realtime_Session_Protocol_Spec_v1.md`
- `STS_Capture_Overlay_and_Remote_Approval_Spec_v1.md`
- `STS_Reconnect_and_Revocation_Recovery_Spec_v1.md`
- `STS_Live_Session_Trust_Abuse_Scenarios_v1.md`
- `STS_Realtime_Session_Test_Harness_Plan_v1.md`

It defines the contract that turns "remote control" into:

- bounded intent submission
- deterministic authority evaluation
- observable outcomes
- safe rejection when reality changed first

## 5. Product Laws

## Law 1: Remote commands are intents, not writes

No remote client mutates live authority state directly.
All mutations are applied by the authority device.

## Law 2: Transport receipt is not product acknowledgement

The signaling service or data channel may confirm delivery, but only the authority device can acknowledge command outcome.

## Law 3: Every command needs an end state

Every command that reaches authority evaluation must resolve to a terminal outcome such as:

- applied
- completed
- rejected
- expired
- superseded
- canceled

## Law 4: Freshness depends on authority truth

A command is only fresh if it matches current:

- session identity
- authority epoch
- participant grant
- permitted state
- freshness window

## Law 5: Revocation and reconnect reset command trust

A revoked or reconnecting client may not continue mutating from stale local assumptions.

## Law 6: Snapshot truth outranks optimistic local UI

Remote UI may show pending intent, but only authority acks plus fresh snapshots define actual session truth.

## Law 7: Command policy is class-based

Not every command should use the same TTL, dedupe, or supersession rules.

## 6. Foundational Vocabulary

These terms should be locked now.

## 6.1 Command intent

A remote request asking the authority device to evaluate a possible state change or bounded action.

## 6.2 Command envelope

The structured container carrying command metadata and payload.

## 6.3 Command ID

A unique identifier for one intent emission.

## 6.4 Command epoch

The authority epoch and client truth context the command believes it is targeting.

## 6.5 Authority epoch

A monotonic generation that changes whenever live command trust must reset materially.

Examples:

- participant re-approval after a trust break
- session restart or major reset
- revocation or authority rebootstrap after reconnect

## 6.6 Snapshot version

The current authoritative view version known by the client when the command was emitted.

## 6.7 Freshness window

The bounded interval during which a command remains eligible for evaluation.

## 6.8 Terminal acknowledgement

The final command outcome produced by the authority evaluation path.

## 6.9 Stale command

A command that no longer targets valid current authority truth.

## 6.10 Duplicate command

A repeated command intent with the same identity or dedupe signature.

## 6.11 Superseded command

A command whose effect has been intentionally replaced by a newer command of the same superseding class.

## 7. Command Ownership Model

The command contract should have three layers.

## 7.1 Remote client

Responsible for:

- emitting command intent
- attaching current truth hints
- rendering pending state honestly
- reacting to acks and snapshots

## 7.2 Signaling or data transport layer

Responsible for:

- delivering command envelope
- optionally reporting transport receipt or failure
- not inventing product success

## 7.3 Authority device

Responsible for:

- validating trust and role
- validating session state
- rejecting stale or disallowed commands
- applying eligible commands
- publishing terminal acknowledgement
- publishing fresh snapshot truth

The authority device is the only product-truth owner for command outcome in live capture sessions.

## 8. Command Envelope Contract

Every remote command should carry enough context for deterministic evaluation.

Recommended fields:

- `commandID`
- `sessionID`
- `participantID`
- `participantGrantID`
- `commandType`
- `commandPayload`
- `createdAt`
- `freshUntil`
- `authorityEpochSeen`
- `snapshotVersionSeen`
- `clientSequence`
- `roleAtEmission`
- `transportTraceID` optional

The envelope should be compact, but not ambiguous.

## 9. Command Classes

The policy should distinguish command classes from the start.

## 9.1 Discrete mutation commands

Examples:

- start recording request
- stop recording request
- jump to anchor
- arm next take

Characteristics:

- one-shot
- not superseded casually
- strong state gating

## 9.2 Continuous tuning commands

Examples:

- teleprompter speed change
- teleprompter position adjust
- coach overlay preference request

Characteristics:

- higher emission frequency possible
- last-write-wins behavior often correct
- supersession rules likely needed

## 9.3 Review-state commands

Examples:

- request replay
- request next take review artifact
- mark take recommendation state later where allowed

Characteristics:

- only valid in review-capable states
- may be lightweight or approval-gated

## 9.4 Session admin commands

Examples:

- revoke participant
- end session
- rotate invite later

Characteristics:

- highest trust sensitivity
- not available to normal coach role by default

## 9.5 Presence or ping commands

Examples:

- keepalive semantic ping
- state refresh request

Characteristics:

- not direct user-facing mutation
- useful for diagnostics and continuity

## 10. Command Policy Dimensions

Each command class should eventually have explicit policy fields.

Recommended policy dimensions:

- allowed roles
- allowed session states
- approval mode
- freshness window
- dedupe rule
- supersession rule
- retry rule
- ack style
- audit severity

This document defines the behavior model.
A later capability matrix should enumerate exact command-by-command values.

## 11. Acknowledgement Model

The system should distinguish three different things:

1. transport receipt
2. authority evaluation acknowledgement
3. resulting snapshot truth

Only the second and third carry product-truth weight.

## 11.1 Transport receipt

Optional and low-level.

Useful for:

- network diagnostics
- local pending UI
- distinguishing "never sent" from "sent but unresolved"

Not sufficient for:

- telling the coach a command worked

## 11.2 Authority acknowledgement

Required for every evaluated command.

This is the formal outcome signal.

## 11.3 Snapshot follow-through

Required whenever the command changes or confirms state relevant to the session model.

Example:

- `startRecording` may receive `applied`
- the following snapshot must then show recording state truth

## 12. Recommended Ack States

Recommended effective acknowledgement states:

- `receivedForEvaluation`
- `pendingLocalApproval`
- `applied`
- `completed`
- `rejectedPermission`
- `rejectedState`
- `rejectedStale`
- `rejectedRevoked`
- `rejectedExpired`
- `rejectedDuplicate`
- `superseded`
- `canceled`
- `noop`

Not every command needs every state.
The important requirement is that the system uses a finite, explicit set.

## 12.1 `receivedForEvaluation`

Use when:

- authority has received the command and accepted it into evaluation
- final decision is not yet known

This is optional for very fast commands but valuable for slower or approval-gated commands.

## 12.2 `pendingLocalApproval`

Use when:

- command class requires actor confirmation or local gate review before execution

This is important for high-sensitivity commands later.

## 12.3 `applied`

Use when:

- authority has accepted and executed the intended mutation
- resulting state change is expected in snapshot truth

## 12.4 `completed`

Use when:

- command initiated a multi-step action and the full action is now done

## 12.5 Rejection states

Reject explicitly by reason class, not one generic failure bucket.

Minimum reasons:

- permission
- state
- stale
- revoked
- expired
- duplicate

## 12.6 `superseded`

Use when:

- a later compatible command intentionally replaced this one before effect

Most useful for continuous tuning classes.

## 12.7 `noop`

Use when:

- the command is valid but would not change anything

Example:

- set teleprompter speed to the value already active

## 13. Staleness Rules

Staleness must be deterministic, not vibe-based.

A command should be treated as stale if any of these are true:

1. `sessionID` no longer matches active session truth
2. `participantGrantID` is expired, replaced, or revoked
3. `authorityEpochSeen` is older than current authority epoch
4. `snapshotVersionSeen` is outside tolerated freshness bounds for that command class
5. `freshUntil` has passed
6. the command depends on a state transition that already happened differently

The rejection should be `rejectedStale`, not a vague generic failure.

## 14. Duplicate and Supersession Rules

These need to be separated clearly.

## 14.1 Duplicate

Duplicate means:

- same `commandID`, or
- same dedupe signature within a protected dedupe window for a non-repeatable class

Typical result:

- `rejectedDuplicate` or idempotent replay of the same final ack

## 14.2 Superseded

Superseded means:

- a newer command intentionally replaced an older still-pending or still-relevant command

Typical use:

- continuous tuning
- navigation updates where only the latest matters

Typical result:

- older command resolves `superseded`
- newest command remains eligible

## 15. Retry Rules

The product should not teach users to mash buttons into uncertainty.

Recommended retry posture:

- retries from the transport layer must not create duplicate side effects
- client-side manual retry should emit a new command intent unless idempotency contract says otherwise
- commands without final ack after timeout should move to `uncertain` UI locally, then reconcile from snapshot truth

The authoritative system should remain deterministic even when the client retried poorly.

## 16. Reconnect Rules

Reconnect is where stale command bugs get dangerous.

## 16.1 During reconnect

The remote client should be observation-first.

Recommended behavior:

- hold or disable mutating controls
- request fresh snapshot
- wait for current authority epoch and participant grant truth

## 16.2 After reconnect

Command power resumes only after:

- reconnect acceptance
- fresh snapshot receipt
- authority epoch confirmation
- role and grant still valid

## 16.3 Old queued commands

Commands emitted before disconnect must not silently replay after reconnect unless a later explicit idempotent policy allows it.

Default recommendation:

- do not replay
- mark unresolved pre-disconnect commands as stale or unknown until authority truth resolves them

## 17. Revocation Rules

Revocation must hard-stop command authority.

Required posture:

- all in-flight and future mutating commands from the revoked participant are rejected
- unresolved pending commands from that participant resolve to revoked or canceled as appropriate
- client UI clears actionable control state quickly
- no reconnect path may restore old command context

## 18. Recording-State Rules

Recording is the highest-sensitivity state.

Recommended posture:

- only explicitly allowed command classes remain actionable
- all forbidden classes reject with `rejectedState`
- remote UI should gray out or hide forbidden commands before emission, but authority still enforces the rule
- no stale queued command may apply after recording state changes

This directly supports the actor-first capture rules already locked elsewhere.

## 19. Approval-Gated Commands

Some future command classes may require local actor approval even after session approval exists.

For those commands:

- authority may emit `pendingLocalApproval`
- actor may approve, deny, or ignore
- final outcome must resolve explicitly

This prevents "session approved" from turning into "all commands are implicitly approved forever."

## 20. Ack Payload Requirements

A terminal acknowledgement should include enough information to debug and reconcile.

Recommended fields:

- `commandID`
- `sessionID`
- `participantID`
- `ackState`
- `ackReasonCode` optional but strongly recommended
- `authorityEpoch`
- `snapshotVersionAfter` optional
- `ackTimestamp`
- `supersedingCommandID` optional

The client should never have to infer why a command disappeared.

## 21. UI Behavior Rules

## 21.1 Coach console

The Mac should show clear states:

- pending
- applied
- rejected with short reason
- stale after reconnect or state drift

It should not show implied success just because the button was pressed.

## 21.2 Authority device

The actor device should not be cluttered by low-value command diagnostics during a take.

It should:

- enforce policy
- remain visually stable
- surface only the command states that matter to actor trust and continuity

## 21.3 Degraded state

In degraded conditions:

- the remote UI should bias toward reduced command confidence
- the authority device should preserve local continuity first

## 22. Service and Audit Requirements

The service should record enough to support investigations and harness evidence, but not become the authority for command outcome.

At minimum, the system should be able to log:

- command submitted
- transport delivery failure or success where available
- authority received
- authority rejected by reason
- authority applied
- superseded by later command
- stale after reconnect or epoch drift

This list should feed the later audit taxonomy spec.

## 23. Harness Requirements

The realtime harness must explicitly cover:

1. discrete command apply with matching snapshot follow-through
2. duplicate command rejection
3. supersession for continuous tuning
4. stale command rejection after snapshot drift
5. stale command rejection after authority epoch change
6. revoke while command is pending
7. reconnect with pre-disconnect unresolved command
8. recording-state lockout rejection

Without those tests, the command system will not be trustworthy enough to ship.

## 24. Required Follow-On Specs

This document creates hard dependencies for follow-on planning:

1. `10_Security_and_Trust/STS_Admin_and_Audit_Event_Taxonomy.md`
2. `03_Media_Library/STS_Capture_Library_Metadata_Index_Model.md`
3. future `04_Realtime/STS_Command_Capability_and_State_Matrix.md`

The first two remain higher queue priority because the broader planning set already depends on them.

## 25. Phased Delivery Guidance

## Phase C1: Baseline deterministic command contract

Must include:

- command envelope with IDs and freshness fields
- explicit terminal ack states
- stale and duplicate rejection
- snapshot follow-through requirement
- reconnect suppresses stale replay

## Phase C2: Hardened session command trust

Add:

- approval-gated command support
- supersession policy for continuous tuning
- richer reason codes
- audit event correlation

## Phase C3: Enterprise-grade control surfaces

Add:

- command capability matrix by role and state
- richer admin diagnostics
- higher-order delegated control workflows

## 26. Final Recommendation

The live command system should behave like a disciplined control plane, not like chatty best-effort remote tapping.

That means:

- every command is an intent
- only authority decides outcome
- every meaningful command resolves explicitly
- stale and duplicate commands are first-class rejection paths
- reconnect restores truth before power
- snapshots remain the final visible source of state

If STS holds those lines, remote control will stay trustworthy even as the ecosystem grows more complex.
