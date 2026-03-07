# STS Inbox Transfer State Machine

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the canonical inbox transfer state machine for owner media intake in `STSDirector`.

It answers:

1. Which states an inbox transfer item may occupy
2. How items move from indexed discovery to project-ready materialization
3. How failures, retries, cancellation, and dismissal should behave
4. How batch pulls and single-item pulls should share one model
5. How inbox buckets map to actual system state
6. How this lifecycle should stay honest about partial availability and transfer risk

This is a product and systems-boundary spec.
It is not a transport implementation file or UI mockup.

## 2. Core Decision

Recommendation:

- Treat every owner intake item in `STSDirector` as a stateful transfer object with one canonical lifecycle.
- Separate browse-time index visibility from transfer-time inbox state.
- Make progress, blocking conditions, retry eligibility, and project readiness explicit in state, not inferred from loose flags.
- Use the same state machine for single-item pulls, batch pulls, and future automated pull suggestions.
- Require materialization success before an item becomes truly project-ready.

This is the correct Apple-grade foundation:

- honest status
- recoverable failures
- reliable project handoff
- no ambiguous half-imported media

## 3. Why This Matters

Without a real state machine, inbox behavior will decay into ad hoc badges and edge-case drift:

- items appear in multiple buckets with no clear truth
- retries duplicate work or duplicate assets
- partially transferred media looks usable when it is not
- project-ready status is guessed too early
- operators cannot tell whether an item is blocked, stale, failed, or simply waiting

The correct model is:

- one lifecycle
- one transition map
- one meaning for each visible state
- one handoff rule into projects

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Owner_Library_Browser_and_Inbox_Spec_v1.md`
- `STS_Owner_to_Director_Media_Pull_Model_v1.md`
- `STS_Capture_Library_Metadata_Index_Model_v1.md`
- `STS_Project_and_Asset_Management_Spec_v1.md`

It turns the browser-and-inbox model into a deterministic intake lifecycle that product, diagnostics, and future automation can all share.

## 5. Product Laws

## Law 1: Indexed is not imported

An item visible in the owner library browser is not yet an inbox transfer success.

## Law 2: One item, one canonical transfer state

At any moment, an inbox item should have one authoritative lifecycle state, even if multiple projections display it.

## Law 3: Partial success must be explicit

If metadata is present but source payload is unavailable, the item must say so plainly.

## Law 4: Project handoff requires materialization

An item may not enter true Mac project workflows until managed materialization has completed successfully.

## Law 5: Retry must be bounded and idempotent

Retry should resume or restart the canonical transfer job without quietly creating duplicate adopted assets.

## Law 6: Dismiss is not delete

Dismissing an inbox item removes it from default attention surfaces.
It does not delete source media, canonical metadata, or already-materialized project assets.

## Law 7: Batch behavior must still be item-honest

Batch pulls may share a parent job, but each item still needs a truthful individual state.

## Law 8: Failure reasons need product meaning

States should not devolve into opaque internal codes.
The inbox must express why an item is blocked and what the next safe action is.

## 6. Foundational Vocabulary

These terms should be locked now.

## 6.1 Transfer item

A canonical owner-intake object representing one source candidate or one grouped pull unit under inbox management.

## 6.2 Transfer job

The system workflow that attempts to satisfy a transfer item or transfer batch.

## 6.3 Transfer batch

A grouped pull request whose items may share preparation, network work, or validation progress, but still retain individual states.

## 6.4 Materialization

The step where transferred payload and metadata are committed into `STSDirector` managed storage and lineage.

## 6.5 Attention state

A state requiring explicit user action because automatic forward progress is blocked or unsafe.

## 6.6 Terminal transfer state

A state in which no further automatic progress will occur without a new user or policy action.

## 6.7 Project-ready

A successful materialized state where the item can be assigned into a project safely.

## 7. State Families

The state machine should group states into five product-facing families.

## 7.1 Discovery-adjacent

For items that were promoted from the browser into inbox attention but have not yet begun transfer.

## 7.2 Active transfer

For items being prepared, moved, or validated.

## 7.3 Ready and adopted

For items that completed successfully and are ready for or already placed into projects.

## 7.4 Blocked or failed

For items that require intervention, retry, or dismissal.

## 7.5 Closed

For items that are resolved, canceled, or intentionally removed from default inbox views.

## 8. Canonical States

The first serious inbox transfer state machine should define these states.

## 8.1 `candidate`

Meaning:

- item has been promoted into inbox consideration
- no transfer work has started yet

Examples:

- owner marked it for pull
- an automation suggested it
- a saved pull set surfaced it

## 8.2 `queued`

Meaning:

- the item has an accepted pull intent
- transfer work is waiting behind other work or batch orchestration

## 8.3 `preparing`

Meaning:

- the system is resolving metadata, source grade choice, packaging intent, dependencies, or source availability preconditions

## 8.4 `waitingForSource`

Meaning:

- the item cannot proceed because source-side availability is not yet sufficient

Examples:

- device offline
- cloud placeholder not hydrated
- source package not yet staged

This is a blocked state, not active progress.

## 8.5 `transferring`

Meaning:

- payload bytes or equivalent package contents are moving toward the Mac-managed intake path

## 8.6 `validating`

Meaning:

- transfer payload arrived, but integrity or completeness checks are still running

Examples:

- checksum verification
- manifest verification
- source grade confirmation

## 8.7 `materializing`

Meaning:

- validated transfer payload is being committed into `STSDirector` managed storage and lineage

## 8.8 `projectReady`

Meaning:

- materialization succeeded
- the item is safe to assign into a project
- the inbox should prompt the user for next organizational action if not already chosen

## 8.9 `adopted`

Meaning:

- the item has already been assigned into a project or otherwise fully handed off from intake into active Mac work

This is a resolved state.

## 8.10 `keptIndexedOnly`

Meaning:

- the owner intentionally decided not to pull now
- browser visibility remains
- inbox no longer treats the item as pending work

## 8.11 `attentionRequired`

Meaning:

- the transfer cannot continue automatically
- the user must choose a next action

Examples:

- storage pressure
- permission issue
- conflicting existing asset
- policy mismatch

## 8.12 `retryPending`

Meaning:

- the user chose retry or the system scheduled a bounded retry
- re-entry into active progress has not started yet

## 8.13 `failed`

Meaning:

- the transfer attempt reached a terminal failure condition for this attempt
- no further work will happen until a new retry or dismissal choice

## 8.14 `canceled`

Meaning:

- the owner intentionally stopped the transfer before success

## 8.15 `dismissed`

Meaning:

- the inbox item is removed from default attention views
- history remains for diagnostics and audit where appropriate

## 9. State Envelope Requirements

Every transfer item should carry at minimum:

- `transferItemID`
- `sourceEntryID`
- `currentState`
- `stateUpdatedAt`
- `transferBatchID` optional
- `attemptCount`
- `currentFailureReason` optional
- `progressPercent` optional
- `materializationTarget` optional
- `projectAssignmentState`
- `dismissibility`
- `retryEligibility`

Optional but useful:

- `sourceGradeRequested`
- `sourceGradeResolved`
- `transferJobID`
- `checksumState`
- `storageEstimate`
- `lastOperatorOrSystemAction`

## 10. Transition Rules

The canonical transition graph should be:

```text
candidate
  -> queued
  -> keptIndexedOnly
  -> dismissed

queued
  -> preparing
  -> canceled
  -> attentionRequired

preparing
  -> waitingForSource
  -> transferring
  -> attentionRequired
  -> failed
  -> canceled

waitingForSource
  -> retryPending
  -> canceled
  -> dismissed
  -> failed

retryPending
  -> queued
  -> preparing
  -> failed
  -> canceled

transferring
  -> validating
  -> attentionRequired
  -> failed
  -> canceled

validating
  -> materializing
  -> attentionRequired
  -> failed

materializing
  -> projectReady
  -> attentionRequired
  -> failed

projectReady
  -> adopted
  -> dismissed
  -> keptIndexedOnly   (only if materialized payload is intentionally retained but not yet project-assigned and inbox closure policy allows)

attentionRequired
  -> retryPending
  -> canceled
  -> dismissed
  -> failed

failed
  -> retryPending
  -> dismissed

adopted
  -> dismissed

keptIndexedOnly
  -> candidate
  -> dismissed
```

## 11. Transition Guidance

## 11.1 `candidate` to `queued`

Trigger:

- owner taps `Pull Now`
- owner adds item to transfer queue
- future approved automation creates a bounded queue action

## 11.2 `queued` to `preparing`

Trigger:

- transfer worker claims the item
- batch orchestration begins

## 11.3 `preparing` to `waitingForSource`

Trigger:

- required source precondition is not currently satisfied

Examples:

- owner device offline
- source-original not reachable
- source hydration incomplete

## 11.4 `preparing` to `transferring`

Trigger:

- packaging and source availability checks succeed

## 11.5 `transferring` to `validating`

Trigger:

- payload move completes successfully enough to verify integrity

## 11.6 `validating` to `materializing`

Trigger:

- checksum and manifest checks succeed

## 11.7 `materializing` to `projectReady`

Trigger:

- managed storage commit and lineage write complete successfully

## 11.8 `projectReady` to `adopted`

Trigger:

- owner chooses a project
- owner creates a new project from the item
- future policy auto-assigns to a user-confirmed project rule

## 11.9 `attentionRequired`

This state should be entered only with a bounded reason code.

Recommended reasons:

- `storageInsufficient`
- `permissionUnavailable`
- `sourceConflict`
- `integrityMismatch`
- `policyRestriction`
- `metadataStale`
- `requiresUserChoice`

## 12. Inbox Bucket Mapping

Inbox buckets are projections over the canonical states.

Recommended mapping:

| Inbox bucket | States |
| --- | --- |
| `Ready to Pull` | `candidate` |
| `In Transfer` | `queued`, `preparing`, `transferring`, `validating`, `materializing`, `retryPending` |
| `Ready for Project` | `projectReady` |
| `Needs Attention` | `waitingForSource`, `attentionRequired`, `failed` |
| closed or hidden | `adopted`, `keptIndexedOnly`, `canceled`, `dismissed` |

This keeps product buckets simple without weakening system truth.

## 13. Batch Behavior

Batch pulls should not hide individual failures.

Recommended rules:

- one batch may share a parent transfer job
- each item still gets its own state and failure reason
- batch progress should roll up item truth, not replace it
- one failed item should not automatically invalidate already-materialized sibling items unless integrity rules require it

## 14. Retry Policy

Retry should be deliberate and bounded.

Recommended rules:

- retry increments `attemptCount`
- retry keeps lineage to prior failed attempts
- retry should reuse already-verified work where safe
- retry should not silently duplicate materialized assets
- repeated identical failure should escalate to `attentionRequired` or remain `failed` with a stable reason

Future automation may schedule bounded automatic retries for `waitingForSource` scenarios, but user-visible state must remain honest.

## 15. Cancellation and Dismissal

Cancellation and dismissal are different.

## 15.1 Cancel

Use when:

- user wants to stop active intake work

Effect:

- active transfer work halts if safely possible
- item becomes `canceled`
- no project-ready promise remains

## 15.2 Dismiss

Use when:

- user no longer wants this item visible in default inbox attention surfaces

Effect:

- item becomes `dismissed`
- browser/index truth may remain
- diagnostics and history remain available as allowed

## 16. Project Handoff Rules

Project handoff should occur only from `projectReady`.

Rules:

- `projectReady` means the managed payload and lineage are trustworthy
- `adopted` means intake is done and active project ownership now matters more than inbox presence
- items already `adopted` should not continue behaving like transfer tasks

## 17. Failure Classes

Failures should be classed so product behavior and diagnostics stay aligned.

Recommended failure classes:

- `sourceUnavailable`
- `networkInterrupted`
- `permissionDenied`
- `integrityFailure`
- `storageFailure`
- `policyBlocked`
- `duplicateConflict`
- `unknownTransient`

Each failure should map to:

- user-facing reason text
- retry eligibility
- logging and audit behavior

## 18. Visibility and Diagnostics

The inbox should expose user-appropriate status, while diagnostics can go deeper.

Recommended user-facing fields:

- current state
- reason if blocked
- last progress time
- next available action

Recommended diagnostic fields:

- attempt count
- latest transition
- source grade requested and resolved
- transfer job reference
- manifest or checksum status

## 19. Automation Boundary

Future automation may create or advance intake items, but must respect the same state machine.

Examples:

- auto-queue owner-selected finals
- retry `waitingForSource` when the source device comes back online
- suggest project assignment after materialization

Automation must not bypass:

- state visibility
- failure classes
- project-ready requirements

## 20. Phased Delivery

## Phase 1

Lock the canonical states and bucket mapping.

Deliver:

- single-item transfers
- explicit retry and cancel
- project-ready handoff
- attention-required reasons

## Phase 2

Add better batch orchestration and richer diagnostics.

Deliver:

- batch parent jobs
- richer retry behavior
- source-wait recovery
- duplicate-conflict handling

## Phase 3

Add advanced automation and policy.

Deliver:

- bounded automatic retries
- smart queue prioritization
- user-configurable intake rules later

## 21. Final Recommendation

Lock the inbox around one canonical transfer lifecycle:

- `candidate`
- `queued`
- `preparing`
- `waitingForSource`
- `transferring`
- `validating`
- `materializing`
- `projectReady`
- `adopted`
- closed and failure states

Do not let inbox state drift into:

- loose badges with no system meaning
- silent partial successes
- duplicate retry paths
- project adoption before materialization truth

Build the intake system so it stays legible:

- one item
- one state
- one next action
- one honest handoff into Mac work

