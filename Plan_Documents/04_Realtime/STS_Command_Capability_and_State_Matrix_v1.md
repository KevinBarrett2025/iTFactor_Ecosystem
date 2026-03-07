# STS Command Capability and State Matrix

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the canonical command-capability matrix for STS live sessions.

It answers:

1. Which command families exist for live sessions
2. Which roles may emit which command families
3. How command permissions shrink or expand across effective session states
4. Which commands must be denied, limited, or locally confirmed
5. How UI gating and authority enforcement should stay aligned
6. Which next specs are needed to operationalize the matrix

This is a product and systems-boundary spec.
It is not a transport implementation file or a repo ticket list.

## 2. Core Decision

Recommendation:

- Define one canonical matrix that gates live command families by role and effective session state.
- Make this matrix the policy source for both remote UI affordances and authority-side command validation.
- Keep capability decisions family-based first, then allow finer per-command tuning later where needed.
- Bias the matrix toward actor safety: recording, degradation, reconnect, revocation, and stale truth always reduce remote command power.
- Keep hidden admin or support backdoors out of the live participant command plane.

This is the correct foundation for trustworthy remote control.

## 3. Why This Matters

Without one canonical matrix, the system will drift into policy mismatch:

- the Mac shows a control that the iPhone always rejects
- one client thinks a command is allowed during recording while another disables it
- reconnect restores controls too early
- admin or operator exceptions become undocumented
- testing cannot prove expected command gating deterministically

The correct model is:

- one matrix
- one legend
- one role model
- one session-state vocabulary
- authority enforcement over UI optimism

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Realtime_Session_Protocol_Spec_v1.md`
- `STS_Command_Ack_and_Stale_Command_Policy_v1.md`
- `STS_Capture_Overlay_and_Remote_Approval_Spec_v1.md`
- `STS_Remote_Coach_Console_Interaction_Spec_v1.md`
- `STS_Reconnect_and_Revocation_Recovery_Spec_v1.md`

It turns those broader rules into one concrete capability matrix that clients, services, and harnesses can all implement against.

## 5. Product Laws

## Law 1: Authority enforcement wins

UI may hide, disable, or gray out commands using this matrix, but the authority device is the final enforcement point.

## Law 2: Role and state both gate command power

A role being approved for a session is not enough.
The current effective state still decides what is allowed.

## Law 3: Recording shrinks remote command power

During recording, only the smallest safe command subset should remain available to remote participants.

## Law 4: Reconnect restores truth before control

Reconnecting participants do not regain mutating power until fresh authority truth is restored.

## Law 5: Revoked means no mutating power

Revoked participants may not emit live mutating commands through any normal participant path.

## Law 6: Session admin is not a hidden coach privilege

High-trust admin and operator actions must be explicit, rare, auditable, and not part of the normal coach role.

## Law 7: The matrix is family-first

The matrix should define command families first.
Per-command exceptions may exist later, but they should not undermine the family model.

## 6. Foundational Vocabulary

These terms should be locked now.

## 6.1 Command family

A bounded group of related commands that share role and state behavior.

## 6.2 Effective policy state

The normalized session state used for command gating, independent of exact UI phrasing on different devices.

## 6.3 Capability status

The matrix value describing whether a family is allowed, limited, requires confirmation, is self-only, or is denied.

## 6.4 Self-only

The participant may only perform the self-scoped subset of the family, such as leave, cancel join, or refresh own connection state.

## 6.5 Limited

Only a reduced subset of the family is allowed, or stronger safeguards apply.

## 6.6 Local confirmation

The command family may be requested, but the authority device requires a local approval step before effect.

## 6.7 Observe-only

The user may see the state represented in UI, but may not emit mutating commands in that family.

## 7. Capability Legend

Use these canonical values in the matrix:

- `A` = allowed
- `L` = limited subset only
- `C` = requires local confirmation
- `S` = self-only subset
- `O` = observe only
- `D` = denied

These values should be stable enough to map into later machine-readable policy.

## 8. Roles

Recommended role families for the matrix:

- `authorityActor`
- `coachReader`
- future `observer`
- future `operator`
- `admin` outside the normal participant plane

## 8.1 `authorityActor`

The authority device owner.
This role owns local capture truth and all final live-session mutation.

## 8.2 `coachReader`

The normal remote participant role for live coaching, reading, and advisory review.

## 8.3 Future `observer`

A read-mostly or no-control participant later.

## 8.4 Future `operator`

A higher-trust delegated live collaborator later.
This role is not a shortcut to hidden authority.

## 8.5 `admin`

Not a normal live participant role.
Admin actions should generally happen through separate privileged tooling and separate audit paths.

## 9. Effective Policy States

Use these normalized states for the capability matrix:

1. `notAttached`
2. `awaitingApproval`
3. `connecting`
4. `liveReady`
5. `recording`
6. `postTakeReview`
7. `degraded`
8. `reconnecting`
9. `revoked`
10. `ended`

These map to UI states on iPhone, iPad, and macOS without requiring identical screen labels everywhere.

## 9.1 Mapping note

Examples:

- authority `Local Only` maps to `notAttached`
- authority `Remote Approved, Not Live` maps to `connecting`
- remote `Awaiting Approval` maps to `awaitingApproval`
- authority or remote `Disconnected` usually maps to `degraded` or `reconnecting` depending recovery policy

## 10. Command Families

The first serious system should define these families.

## 10.1 Connection controls

Examples:

- request join
- cancel join
- leave session
- request reconnect

## 10.2 Participant trust management

Examples:

- approve participant
- deny participant
- revoke participant
- block future request later

## 10.3 Record lifecycle

Examples:

- arm next take
- start recording request
- stop recording request
- reset to ready later where appropriate

## 10.4 Script navigation

Examples:

- jump to anchor
- resume from anchor
- follow active section
- move to next prepared script region

## 10.5 Teleprompter tuning

Examples:

- play or pause prompt flow
- speed change
- position or bias change
- prompt display mode request

## 10.6 Preview and overlay requests

Examples:

- request coach PiP show or hide
- request alternate remote presence form
- request preview layout change later where allowed

## 10.7 Review navigation

Examples:

- request replay
- request next review item
- request review proxy open

## 10.8 Feedback submission

Examples:

- live marker
- brief note
- advisory rating
- retake recommendation

## 10.9 Session admin

Examples:

- end session
- rotate invite
- change participant role later

## 10.10 Diagnostics and state refresh

Examples:

- request state refresh
- request sync reconciliation
- self diagnostic ping

## 11. Role-to-Family Baseline Matrix

This is the coarse default before effective session state is applied.

| Command Family | authorityActor | coachReader | observer | operator | admin |
|---|---|---|---|---|---|
| Connection controls | A | S | S | S | O |
| Participant trust management | A | D | D | C | O |
| Record lifecycle | A | L | D | L | D |
| Script navigation | A | A | O | A | D |
| Teleprompter tuning | A | A | O | A | D |
| Preview and overlay requests | A | L | O | A | D |
| Review navigation | A | A | O | A | D |
| Feedback submission | A | A | O | A | D |
| Session admin | A | D | D | C | O |
| Diagnostics and state refresh | A | A | O | A | O |

## 11.1 Reading the baseline matrix

This table answers:

- who may ever use a family in principle

It does not answer:

- whether the family is allowed right now in the current live state

State gating comes next.

## 12. CoachReader State Matrix

This is the most important live remote-control matrix for v1.

| Command Family | notAttached | awaitingApproval | connecting | liveReady | recording | postTakeReview | degraded | reconnecting | revoked | ended |
|---|---|---|---|---|---|---|---|---|---|---|
| Connection controls | S | S | S | S | S | S | S | S | O | O |
| Participant trust management | D | D | D | D | D | D | D | D | D | D |
| Record lifecycle | D | D | D | A | L | L | D | D | D | D |
| Script navigation | D | D | O | A | L | A | L | D | D | D |
| Teleprompter tuning | D | D | O | A | L | A | L | D | D | D |
| Preview and overlay requests | D | D | O | L | L | L | D | D | D | D |
| Review navigation | D | D | D | D | D | A | L | D | D | D |
| Feedback submission | D | D | D | L | A | A | L | D | D | D |
| Session admin | D | D | D | D | D | D | D | D | D | D |
| Diagnostics and state refresh | S | S | A | A | L | A | A | S | O | O |

## 12.1 CoachReader limited-family notes

`Record lifecycle` is `L` during `recording` because only the smallest safe subset should remain:

- stop recording request where product allows it
- possibly arm-next or rollback is denied until later

`Record lifecycle` is `L` during `postTakeReview` because only review-to-next-take transitions may be requested.
Fresh capture start should wait until the session is back in `liveReady`.

`Script navigation` and `Teleprompter tuning` are `L` during `recording` because:

- only low-risk adjustments should remain
- disruptive jumps or mode changes should be denied

`Preview and overlay requests` are `L` because they should never destabilize the actor view.

`Review navigation` is `L` in `degraded` only if the currently available review artifact is already present and safe to browse.

`Feedback submission` is `L` in `liveReady` because only prep notes or low-impact markers make sense before recording starts.

`Diagnostics and state refresh` is `S` pre-attach or reconnect because only self-scoped recovery actions should remain.

## 13. AuthorityActor State Matrix

The authority actor keeps much broader local power, but even this role should have structured guardrails.

| Command Family | notAttached | awaitingApproval | connecting | liveReady | recording | postTakeReview | degraded | reconnecting | revoked | ended |
|---|---|---|---|---|---|---|---|---|---|---|
| Connection controls | A | A | A | A | A | A | A | A | O | O |
| Participant trust management | D | A | A | A | L | A | A | A | O | D |
| Record lifecycle | A | A | A | A | L | A | A | A | A | D |
| Script navigation | A | A | A | A | A | A | A | A | O | D |
| Teleprompter tuning | A | A | A | A | A | A | A | A | O | D |
| Preview and overlay requests | A | A | A | A | A | A | A | A | O | D |
| Review navigation | D | D | D | D | D | A | L | D | D | D |
| Feedback submission | A | A | A | A | A | A | A | A | O | D |
| Session admin | A | A | A | A | L | A | A | A | O | D |
| Diagnostics and state refresh | A | A | A | A | A | A | A | A | O | O |

## 13.1 AuthorityActor limited-family notes

`Participant trust management` is `L` during `recording` because only the highest-priority trust actions should remain:

- revoke remote participant
- deny late rejoin path

The actor should not be pushed into complex approval flows mid-take unless absolutely necessary.

`Record lifecycle` is `L` during `recording` because only in-state actions like stop or approved controlled transitions make sense.

`Session admin` is `L` during `recording` because end-session or other heavy operations should be more constrained than in `liveReady`.

`Review navigation` is `L` during `degraded` only where previously materialized review state is already safely available.

## 14. Future Role Guidance

## 14.1 Future observer

Recommended posture:

- mostly `O` or `S`
- no mutating live capture power
- feedback later only if explicitly productized

## 14.2 Future operator

Recommended posture:

- closer to `coachReader` by default
- only elevated into `C` or `A` families when a deliberate delegated-control feature exists
- never allowed to bypass actor authority

## 14.3 Admin

Recommended posture:

- not part of the normal participant matrix
- privileged actions happen through separate admin or support tooling
- every such action must flow through the audit taxonomy, not hidden participant controls

## 15. Family-Specific Policy Notes

## 15.1 Record lifecycle

Most sensitive family after trust management.

Required rules:

- always authority-applied
- recording and degraded states tighten eligibility
- reconnecting, revoked, and ended states deny

## 15.2 Script navigation

This is one of the most valuable remote families and should stay broadly available once the session is healthy, but not when the participant is reconnecting or revoked.

## 15.3 Teleprompter tuning

Should usually mirror script-navigation availability, but remain easier to supersede and more tolerant of last-write-wins behavior.

## 15.4 Review navigation

Must stay review-state-bound.
It should not bleed into active recording control.

## 15.5 Feedback submission

Important for both live and post-take workflows.
Should remain advisory for the remote role, not canonical owner selection authority.

## 15.6 Session admin

Must remain narrow, explicit, and rare.
Normal coach users do not get this family in v1.

## 16. UI Implementation Rules

Clients should use the matrix to decide:

- whether to render a control
- whether to gray it out
- whether to require an extra confirmation step
- whether to relabel the control because only a limited subset is live

But UI gating is not enough.
Authority validation must use the same matrix semantics.

## 17. Authority Enforcement Rules

The authority device should evaluate:

1. role family
2. effective policy state
3. command family
4. freshness and stale-command policy
5. any local confirmation requirement

Only then should it emit the terminal ack defined in the command-ack spec.

## 18. Reconnect and Degradation Rules

The matrix should be interpreted conservatively during uncertainty.

Recommended rules:

- `reconnecting` means no remote mutating families
- `degraded` means only the lower-risk subset remains for remote roles
- `revoked` means no remote families beyond passive awareness
- `ended` means no live-session mutation families remain

This keeps policy aligned with the reconnect and trust-abuse specs.

## 19. Machine-Readable Follow-Through

This human-readable matrix should later produce one machine-readable shared policy representation.

Recommended later outputs:

- enum-backed command family definitions
- enum-backed effective state definitions
- role-to-family policy map
- state overrides per family

The system should not retype this logic by hand in multiple clients forever.

## 20. Test Requirements

The realtime harness and device validation program should explicitly prove:

1. every family in the matrix maps to real client controls or deliberate non-goals
2. coach controls disappear or degrade correctly by state
3. authority rejects families marked `D`
4. limited-state commands only allow the documented subset
5. reconnect suppresses all remote mutating families
6. revoked participants retain no live command power
7. future operator or observer roles default safe if introduced early

## 21. Non-Goals for This Phase

Do not overbuild now:

- every single low-level command as a separate first-class policy row
- hidden support or admin shortcuts in the live participant plane
- per-device brand-new state vocabularies that diverge from the effective state model

The point now is one stable family-based matrix.

## 22. Required Follow-On Specs

This document creates hard dependencies for follow-on planning:

1. `10_Security_and_Trust/STS_Audit_Retention_and_Privacy_Policy.md`
2. `08_STS_Director_macOS/STS_Owner_Library_Browser_and_Inbox_Spec.md`
3. future `09_STS_Capture_iOS_iPadOS/STS_Live_Control_Surface_Command_Map.md`

The first two remain higher queue priority because the broader planning chain already depends on them.

## 23. Phased Delivery Guidance

## Phase M1: Family-based live capability gating

Must include:

- normalized effective state model
- family-based matrix
- coach and authority gating parity
- recording, degraded, reconnecting, revoked, and ended restrictions

## Phase M2: Subset and confirmation refinement

Add:

- richer limited-family subset definitions
- local confirmation policy where needed
- stronger machine-readable policy generation

## Phase M3: Expanded delegated roles

Add:

- safe observer role
- deliberate operator role
- deeper enterprise/admin tooling separation

## 24. Final Recommendation

The live control system should not be governed by scattered if-statements spread across clients.

It should be governed by one canonical capability matrix:

- role-aware
- state-aware
- authority-first
- conservative during uncertainty
- explicit about limited and denied families

If STS holds that line, the remote-control experience will stay coherent as the ecosystem adds more devices, roles, and workflows.
