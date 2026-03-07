# STS Pull Eligibility and Backpressure Policy

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the policy that decides when an owner-side media item may be pulled into `STSDirector`, when that pull should wait, and when the system should slow down or refuse additional transfer work.

It answers:

1. What makes a capture-side item eligible for owner pull
2. Which conditions should block, defer, or downgrade a pull
3. How `STSDirector` should apply backpressure during large or risky intake
4. How pull eligibility relates to the capture metadata index and inbox lifecycle
5. How owner experience should stay honest when devices, storage, network, or source state are constrained
6. How future faster transfer lanes can reuse one policy contract

This is a product and systems-boundary spec.
It is not a transport implementation file.

## 2. Core Decision

Recommendation:

- Treat pull eligibility as an explicit policy result, not something inferred ad hoc from whatever the Mac happens to see.
- Evaluate pull readiness using stable eligibility classes and blocking reasons published from shared metadata and refreshed by authority truth.
- Apply backpressure at the queue and batch level whenever storage, bandwidth, source availability, thermal state, battery policy, or integrity risk says the system should slow down.
- Keep pull eligibility separate from transfer state: an item may be eligible but not yet queued, or queued but temporarily backpressured.
- Prefer honest deferral over optimistic over-commitment.

This is the correct Apple-grade foundation:

- transfers stay predictable
- the Mac never pretends unavailable media is ready
- source devices stay protected from overload
- larger libraries remain manageable

## 3. Why This Matters

Without an explicit pull and backpressure policy, intake will drift into the usual failure shapes:

- the owner can request more than the system can safely materialize
- large pulls starve urgent pulls
- weak connectivity produces partial or misleading availability
- placeholder assets look equivalent to ready source
- source devices get hammered during capture, sync, or thermal stress
- the inbox becomes a pile of retries instead of a truthful queue

The right model is:

- eligibility is declared
- reasons are visible
- priority is explicit
- concurrency is bounded
- slowdown and refusal are product features, not hidden implementation accidents

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Capture_Library_Metadata_Index_Model_v1.md`
- `STS_Owner_to_Director_Media_Pull_Model_v1.md`
- `STS_Inbox_Transfer_State_Machine_v1.md`
- `STS_Owner_Library_Browser_and_Inbox_Spec_v1.md`
- `STS_Project_and_Asset_Management_Spec_v1.md`

It turns metadata visibility and explicit pull into a policy system:

- may this item be pulled
- at what grade
- under what constraints
- how much work should run right now

## 5. Product Laws

## Law 1: Pull eligibility must be computed, not implied

The product should not guess pull readiness from a single loose flag or from UI visibility alone.

## Law 2: Eligibility and transfer state are different concepts

Eligibility answers whether an item may safely enter or continue a pull workflow.
Transfer state answers where that item currently sits in the workflow.

## Law 3: Source safety outranks transfer eagerness

If source conditions are unstable or unsafe, the system should defer or throttle pull work rather than force progress.

## Law 4: Backpressure is part of product truth

Slowdown, queue limits, concurrency caps, and temporary refusal are normal system behaviors and must be represented honestly.

## Law 5: Urgent and bulk pulls must not be treated the same

The system must preserve space for small, intentional, high-value pulls even when large library movement is pending.

## Law 6: A lower grade may be eligible when full source is not

`reviewProxy` or `editProxy` may be allowed while `sourceOriginal` is temporarily blocked.

## Law 7: Policy outcomes need human meaning

If a pull is blocked or deferred, the owner should see why and what can change it.

## Law 8: Future transport acceleration cannot change the policy boundary

Whether transfer later uses local peer assist, faster staged cloud packaging, or another lane, the same eligibility and backpressure contract should hold.

## 6. Foundational Vocabulary

These terms should be locked now.

## 6.1 Pull eligibility

A policy result describing whether an item may currently be requested or progressed for owner pull into `STSDirector`.

## 6.2 Eligibility class

A bounded product-facing classification of pull readiness.

## 6.3 Blocking reason

A specific condition that prevents pull progression until it changes.

## 6.4 Constraint reason

A condition that allows the pull only at a limited grade, priority, or concurrency.

## 6.5 Backpressure

A deliberate system response that slows, limits, postpones, or rejects pull work in order to preserve correctness, stability, or user experience.

## 6.6 Priority lane

A scheduling class used to ensure some pulls can move ahead of others.

## 6.7 Source readiness

The condition of the authority-side media and environment required to package or expose the requested grade.

## 6.8 Intake capacity

The current Mac-side ability to receive, validate, materialize, and store new pull work safely.

## 7. Eligibility Model

The first serious implementation should use explicit eligibility classes.

Recommended classes:

- `eligible`
- `eligibleConstrained`
- `temporarilyDeferred`
- `blocked`
- `notPermitted`

## 7.1 `eligible`

Meaning:

- the requested pull grade is allowed
- current policy sees no active blocking condition
- the item may be queued immediately subject to ordinary queue capacity

## 7.2 `eligibleConstrained`

Meaning:

- pull is allowed, but only under additional constraints

Examples:

- proxy allowed, original not yet allowed
- only one concurrent pull from this source device
- may queue, but not start until active capture ends

## 7.3 `temporarilyDeferred`

Meaning:

- the pull is conceptually valid
- the system expects the condition to clear
- automatic reevaluation should occur

Examples:

- source device offline
- staged package pending hydration
- Mac storage cleanup in progress
- thermal or bandwidth policy pause

## 7.4 `blocked`

Meaning:

- pull cannot proceed without explicit correction or owner action

Examples:

- checksum mismatch from previous attempt
- missing or corrupted manifest
- storage below hard floor
- source no longer available

## 7.5 `notPermitted`

Meaning:

- the requested pull is outside the allowed product boundary

Examples:

- external coach attempting owner pull
- request targets private backup root instead of index item
- policy forbids requested source grade for this actor or role

## 8. Eligibility Inputs

Eligibility should be computed from a stable set of inputs.

## 8.1 Identity and role inputs

Examples:

- requester is owner on trusted Mac
- requester is coach and therefore not owner-pull eligible
- session or account policy limits who may materialize source

## 8.2 Source availability inputs

Examples:

- authority item exists
- requested grade exists or can be produced
- source is fully hydrated
- packaging sidecars are available or generatable

## 8.3 Source device health inputs

Examples:

- source device online state
- active capture session state
- thermal state
- battery policy state
- storage pressure on source device

## 8.4 Transfer environment inputs

Examples:

- current network quality
- staging service health
- retry storm detection
- batch queue depth

## 8.5 Mac intake capacity inputs

Examples:

- local free storage
- validation backlog
- materialization queue depth
- open project pressure
- background import workload

## 8.6 Data integrity inputs

Examples:

- manifest presence
- checksum availability
- prior transfer failure reason
- prior validation outcome

## 8.7 Policy and lifecycle inputs

Examples:

- asset retention class
- current revocation or privacy constraint
- allowed pull grade for current policy
- archive-only or restore-only status

## 9. Recommended Blocking and Constraint Reasons

The system should expose stable reason codes with product-facing meaning.

Recommended reasons:

- `roleNotAuthorized`
- `itemOutsideShareScope`
- `sourceOffline`
- `activeCaptureInProgress`
- `sourceThermalPressure`
- `sourceBatteryProtection`
- `sourceStoragePressure`
- `macStoragePressure`
- `networkDegraded`
- `validationBacklog`
- `materializationBacklog`
- `requestedGradeUnavailable`
- `proxyOnlyAllowed`
- `manifestMissing`
- `integrityMismatch`
- `retryCooldown`
- `policyHold`
- `sourceArchivedOrRemoved`

Not all reasons need to be surfaced verbatim to the user in V1, but they should exist canonically.

## 10. Backpressure Model

Backpressure should be deliberate and multi-layered.

Use three layers:

1. admission control
2. active transfer throttling
3. materialization throttling

## 10.1 Admission control

The system decides whether a new pull may enter the queue at all.

Examples:

- refuse large batch because the Mac is below safe storage threshold
- defer original-grade pulls while allowing proxy-grade pulls
- block additional work during retry cooldown after repeated integrity failures

## 10.2 Active transfer throttling

The system limits concurrent movement of payloads.

Examples:

- cap concurrent pulls from one source device
- pause bulk jobs when network degrades
- let one urgent single take continue while the rest wait

## 10.3 Materialization throttling

The system limits post-transfer validation and managed-copy creation when Mac-side workload is saturated.

Examples:

- accept staged bytes but delay project adoption
- hold non-urgent pulls until validation backlog clears
- reduce derivative generation while preserving core materialization

## 11. Priority Lanes

The policy should differentiate types of pull work.

Recommended priority lanes:

- `interactiveUrgent`
- `interactiveStandard`
- `backgroundBatch`
- `maintenanceRecovery`

## 11.1 `interactiveUrgent`

Use for:

- owner-selected single takes needed immediately
- project-critical imports triggered from an active editing workflow

Rules:

- smallest concurrency footprint
- preempts bulk work when safe
- still obeys hard safety blocks

## 11.2 `interactiveStandard`

Use for:

- ordinary selected pulls initiated from browsing or inbox review

## 11.3 `backgroundBatch`

Use for:

- large pull sets
- deferred bulk import
- library catch-up workflows

Rules:

- always yield to urgent work
- first to be slowed under backpressure

## 11.4 `maintenanceRecovery`

Use for:

- retry and repair flows
- validation rechecks
- manifest refresh

Rules:

- bounded concurrency
- should not starve new owner-intent pulls forever

## 12. Grade Selection Policy

Eligibility should be grade-aware from day one.

Recommended order of preference:

1. fulfill requested grade if eligible
2. if not, offer the highest currently eligible lower grade
3. never silently substitute a lower grade after the owner explicitly chose original-grade import

Examples:

- `sourceOriginal` blocked, `editProxy` eligible
- `editProxy` deferred, `reviewProxy` eligible
- all grades blocked because source identity or integrity is uncertain

If fallback is possible, the UI should show:

- requested grade
- currently eligible grade
- what must change to unlock the higher grade

## 13. Relationship to Inbox State

Eligibility must guide state transitions but not replace them.

Examples:

- `eligible` may transition from browser discovery into `queued`
- `temporarilyDeferred` may remain an inbox item with reevaluation timers
- `blocked` may move to an attention state with explicit reason
- `eligibleConstrained` may enter queue with reduced concurrency or downgraded grade

Important rule:

- reevaluating eligibility should not create a new inbox item identity

## 14. Owner Experience Rules

The product should make pull policy feel rigorous, not arbitrary.

## 14.1 Before queuing

Show:

- pull eligibility class
- requested grade
- estimated constraints if known
- why an item cannot start immediately

## 14.2 During backpressure

Show:

- that the item is waiting intentionally
- whether waiting is due to source, network, storage, or queue capacity
- whether the user can safely continue other work

## 14.3 When downgrade is possible

Show:

- original request
- available fallback grade
- tradeoff in plain language

## 14.4 When the issue is not user-fixable

The UI should avoid fake action prompts.

Examples:

- "Waiting for source device to reconnect"
- "Pausing large transfers until Mac storage recovers"

## 15. Scheduling Rules

The policy should enforce a few non-negotiable scheduling laws.

## Law A: Never starve urgent single pulls behind large batches

## Law B: Never allow background batches to consume all intake capacity

## Law C: Never begin original-grade transfer if hard storage thresholds predict failed materialization

## Law D: Never continue aggressive transfer from a source device during active capture

## Law E: Never retry immediately forever

Use retry cooldowns and bounded attempt policy.

## Law F: Never hide policy downgrades behind silent automation

Any grade substitution or major delay reason must stay visible.

## 16. Observability Requirements

This policy should produce product and operations evidence.

Recommended signals:

- eligibility class counts
- top blocking reasons
- backpressure activation frequency
- average wait time by priority lane
- downgrade-offer acceptance rate
- retry cooldown hits
- storage-threshold deferrals
- source-device thermal deferrals

These should inform product tuning later without changing the contract.

## 17. Failure and Recovery Rules

The policy should stay honest under unstable conditions.

## 17.1 Repeated integrity failure

Result:

- move from retry to `blocked`
- require explicit repair or repackage path

## 17.2 Source reconnect

Result:

- reevaluate deferred items
- do not automatically erase prior failure history

## 17.3 Storage recovers

Result:

- reevaluate queued and deferred items in priority order
- do not automatically restart every batch simultaneously

## 17.4 Capture session ends

Result:

- reevaluate items that were constrained by `activeCaptureInProgress`

## 18. Phased Delivery

## Phase 1

- canonical eligibility classes
- stable blocking reasons
- single-device source awareness
- storage and network based backpressure
- urgent versus batch priority lanes

## Phase 2

- grade-aware downgrade offers
- smarter queue fairness
- validation-backlog backpressure
- richer visibility into source-side constraints

## Phase 3

- policy tuning by observed evidence
- faster local transfer lanes under same policy
- delegated editor variants where separately authorized

## 19. Final Recommendation

Lock this now:

- `STSDirector` should never treat pull as "if visible, importable"
- every pull candidate should carry a computed eligibility class and a stable reason set
- the intake system should apply explicit backpressure rather than over-admitting work
- urgent owner intent should outrank bulk movement
- proxy fallback may be offered, but only explicitly

If STS gets this boundary right now, the Mac intake path will scale cleanly from simple single-take pulls to serious library movement without breaking trust, performance, or product honesty.
