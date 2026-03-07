# STS Realtime Session Test Harness Plan

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the test-harness strategy for realtime STS sessions.

It answers:

1. What kinds of realtime tests need a dedicated harness
2. How protocol, signaling, invite, presence, command, and reconnect behavior should be exercised deterministically
3. Which parts should run headless versus on devices
4. How the harness should emit evidence and diagnostics
5. How the harness fits into the validation program without replacing real device runs
6. How future teams avoid rebuilding ad hoc realtime test rigs every time a session feature changes

This is a planning and systems-boundary spec.
It is not a repo implementation ticket list.

## 2. Core Decision

Recommendation:

- Build a dedicated layered realtime harness for STS instead of relying only on manual live-session testing.
- Split the harness into deterministic headless layers and device-assisted orchestration layers.
- Make invites, join requests, approval, presence, commands, reconnect, degradation, and revocation all scenario-driven.
- Emit one standard evidence pack per harness run so the results feed directly into the broader validation program.
- Treat the harness as one of the highest-leverage investments in the ecosystem because realtime behavior is the least forgiving area to debug manually.

This is the correct way to move fast without losing trust.

## 3. Why This Matters

Realtime systems fail in ways that are:

- timing-dependent
- intermittent
- stateful across multiple clients
- hard to reproduce by hand

Without a harness, the team will waste time on:

- improvised local scripts
- one-off manual two-device sessions
- incomplete evidence
- non-repeatable reconnection bugs
- stale command-order assumptions

The harness exists to make difficult session behavior reproducible on purpose.

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Realtime_Session_Protocol_Spec_v1.md`
- `STS_Signaling_Service_Architecture_v1.md`
- `STS_Session_Invite_and_Presence_Model_v1.md`
- `STS_Master_Test_and_Validation_Strategy_v1.md`
- `STS_Device_Validation_Runbook_and_Evidence_Pack_v1.md`

It translates those contracts into:

- runnable scenarios
- deterministic assertions
- reusable evidence
- faster failure isolation

## 5. Harness Design Laws

## Law 1: Deterministic first, live second

The harness should prove as much as possible in deterministic controlled runs before asking humans to reproduce behavior on real devices.

## Law 2: The harness must model roles explicitly

Every scenario should know which client is:

- authority actor
- coach or reader
- observer later
- signaling service

## Law 3: Time must be controllable

Expiry, reconnect, retry, timeout, and heartbeat logic should be tested with controllable clocks where possible.

## Law 4: The harness must own state transitions, not just transport

The hardest bugs will not only be packet-loss bugs.
They will be state-machine bugs.

## Law 5: Harness output must be evidence, not just console noise

Every run should produce structured artifacts that can be compared, reviewed, and archived.

## Law 6: Device validation remains necessary

The harness is a force multiplier.
It does not replace real device and network validation.

## 6. Harness Goals

The harness must eventually prove:

1. session creation works
2. join code and direct invite flows work
3. approval and denial behavior works
4. presence transitions are correct
5. commands are ordered, scoped, and acknowledged correctly
6. reconnect and revocation behavior is correct
7. degraded transport behavior does not corrupt session truth
8. diagnostics and evidence are complete enough to explain failures

## 7. Harness Layers

The harness should have multiple layers, each with a different purpose.

## 7.1 Layer RH1. Pure protocol harness

Purpose:

- test serialization, state transitions, ordering, expiry, and command semantics without real transport

Should cover:

- command envelopes
- snapshot envelopes
- join request transitions
- presence state transitions
- reconnect token expiry
- stale command rejection

## 7.2 Layer RH2. Signaling and session orchestration harness

Purpose:

- test session lifecycle against a fake or instrumented signaling service

Should cover:

- session create
- join request creation
- approval and denial
- token issuance
- presence publication
- revoke and reconnect flows

## 7.3 Layer RH3. Media-session coordination harness

Purpose:

- test coordination between signaling, state, and media-plane assumptions

Should cover:

- actor and coach attachment timing
- initial snapshot bootstrap
- command acknowledgements during live session
- network impairment effects on state and media priorities

## 7.4 Layer RH4. Device-assisted orchestration harness

Purpose:

- coordinate real app builds on real devices or simulators with scripted scenarios and evidence collection

Should cover:

- end-to-end join and approval
- live marker flows
- recording-state constraints
- reconnect and degraded-state UI evidence

## 8. Recommended Harness Components

The harness should be built from reusable components.

## 8.1 Scenario definition DSL

Use a scenario model rather than hard-coded bespoke scripts.

A scenario should define:

- scenario ID
- participants
- prerequisites
- invite path
- timing events
- injected faults
- expected states
- required evidence

## 8.2 Fake clock

Needed for:

- invite expiry
- join request expiry
- reconnect windows
- heartbeat timeouts
- token expiry

Without a fake clock, these tests become slow and brittle.

## 8.3 Fake or instrumented signaling adapter

Needed for:

- deterministic session lifecycle tests
- approval queue tests
- reconnect and revoke tests
- fault injection around signaling delays or drops

## 8.4 Presence event recorder

Needed for:

- assert roster transitions
- verify effective presence states
- compare expected versus actual transitions

## 8.5 Command and snapshot recorder

Needed for:

- command ordering assertions
- acknowledgement assertions
- stale-command rejection evidence
- last-known-state debugging

## 8.6 Fault injector

Needed for:

- delayed signaling messages
- dropped events
- duplicate events
- partial reconnect
- degraded media assumptions

## 8.7 Artifact packager

Needed for:

- run summary
- scenario ledger
- structured logs
- screenshots and recordings where applicable
- checksums and manifests

## 9. Scenario Taxonomy

The harness should group scenarios into stable families.

## 9.1 Session bootstrap scenarios

Examples:

- create live session
- issue join code
- send direct invite
- redeem direct invite

## 9.2 Approval scenarios

Examples:

- approve pending coach
- deny pending coach
- block repeated requester
- queue join request during active recording

## 9.3 Presence scenarios

Examples:

- pending to approved to connected
- approved but not connected
- connected to degraded
- degraded to recovered
- disconnected to reconnecting

## 9.4 Command scenarios

Examples:

- teleprompter request accepted
- recording request surfaced correctly
- stale command rejected
- duplicate command ignored
- command ack ordering preserved

## 9.5 Review and marker scenarios

Examples:

- live markers during recording
- post-take review-ready transition
- advisory feedback after artifact availability

## 9.6 Reconnect scenarios

Examples:

- brief drop within reconnect window
- reconnect denied after expiry
- reconnect denied after revocation

## 9.7 Revocation scenarios

Examples:

- actor revokes coach mid-session
- session ends while coach is connected
- roster and presence update after revoke

## 9.8 Fault and degradation scenarios

Examples:

- delayed signaling events
- dropped presence events
- duplicate approval event
- network flap during live session
- partial media-plane recovery with state continuity

## 10. Recommended Scenario IDs

Use stable IDs for harness scenarios.

Recommended families:

- `RH-BOOT-*`
- `RH-APP-*`
- `RH-PRES-*`
- `RH-CMD-*`
- `RH-REV-*`
- `RH-REC-*`
- `RH-FAULT-*`

Stable IDs make cross-run comparison much easier.

## 11. Headless Harness Requirements

The headless harness should be able to run:

- without a camera
- without real audio devices
- without manual operator action
- without waiting on real-world timeouts

This is where the majority of realtime logic should be proven first.

## 12. Device-Assisted Harness Requirements

The device-assisted harness should coordinate:

- at least one actor authority build
- at least one coach-console build
- scripted scenario sequencing
- evidence capture hooks
- network profile selection notes

This layer proves that the actual apps obey the same contracts as the headless layers.

## 13. Assertions the Harness Must Support

The harness should be able to assert:

- expected session state sequence
- expected invite and join-request lifecycle
- expected presence lifecycle
- command ordering
- snapshot version progression
- expiry enforcement
- reconnect acceptance or denial
- revocation propagation
- no illegal authority mutation from remote client

## 14. Evidence Output Model

Every serious harness run should emit a standard artifact pack.

Recommended root:

`/Volumes/Kevin/iT_Factor_MacOS_Ecosystem/11_Test_Strategy/HarnessRuns/`

Recommended per-run layout:

```text
<runID>/
  00_run_summary.md
  01_environment_manifest.json
  02_scenario_ledger.csv
  03_harness_config.json
  04_assertions.json
  logs/
  diagnostics/
  screenshots/
  recordings/
  checksums/
```

This should align with the device-validation runbook, not compete with it.

## 15. Run Identity and Naming

Recommended format:

`STS-RH-YYYYMMDD-HHMM-<scope>-<operator>`

Examples:

- `STS-RH-20260307-2115-protocol-kevin`
- `STS-RH-20260307-2145-reconnect-kevin`

Use the same run ID across logs, diagnostics, and summary references.

## 16. Required Summary Sections

Every harness summary should include:

- Run ID
- Harness Layer
- Purpose
- Build or package under test
- Scenario IDs executed
- Fault injection enabled or disabled
- Overall PASS, HOLD, or FAIL
- Key findings
- Follow-up required

## 17. PASS, HOLD, and FAIL Rules

## 17.1 PASS

Use PASS only when:

- required scenarios completed
- required assertions passed
- required artifacts exist
- no unresolved ambiguity remains

## 17.2 HOLD

Use HOLD when:

- assertions are incomplete
- harness infrastructure failed partway through
- required evidence is missing
- behavior is ambiguous and needs reproduction

## 17.3 FAIL

Use FAIL when:

- a required assertion fails
- an illegal state transition occurs
- remote authority bypass is observed
- reconnect or revocation behavior violates policy
- evidence shows contract drift between clients

## 18. Suggested Evidence Files

Recommended key files:

- `03_harness_config.json`
- `04_assertions.json`
- `logs/<runID>__scenario.log`
- `diagnostics/<runID>__state-timeline.json`
- `diagnostics/<runID>__presence-timeline.json`

If device-assisted:

- screenshots of actor pending-approval state
- screenshots of coach awaiting-approval state
- screenshots of degraded and revoked states

## 19. Network and Fault Injection Strategy

The harness should support controlled impairment profiles.

Recommended impairment classes:

- signaling delay
- signaling drop
- duplicate event delivery
- temporary disconnect
- reconnect after short gap
- reconnect after expiry

Do not start by trying to model every real network condition.
Model the most meaningful state-transition risks first.

## 20. Relationship to Real Device Validation

The harness should feed the device-validation program, not replace it.

Recommended division:

- harness proves logic, transitions, and expected outcomes
- device validation proves actual UX, media quality, route behavior, and physical-device resilience

If a bug survives the harness but fails on device:

- add a new harness scenario if the logic can be modeled
- keep the device scenario in the matrix if the bug depends on real hardware conditions

## 21. Recommended Build Order

Build the harness in phases.

## Phase RH0. Protocol and state machine harness

Deliver:

- fake clock
- scenario DSL
- protocol assertions
- invite, approval, and presence lifecycle checks

## Phase RH1. Signaling orchestration harness

Deliver:

- fake or instrumented signaling adapter
- join, approve, deny, revoke, and reconnect flows
- presence event recorder

## Phase RH2. Device-assisted orchestration

Deliver:

- actor plus coach scenario launcher
- evidence capture integration
- selected degraded and reconnect scenario packs

## Phase RH3. Fault-injection maturity

Deliver:

- duplicate and delayed event models
- disconnect and reconnect fault packs
- trendable summary comparisons later

## 22. Decisions To Lock Now

1. STS needs a dedicated layered realtime harness, not only manual live-session checks.
2. Invites, join requests, presence, commands, reconnect, and revocation should all be scenario-driven in the harness.
3. Fake clock control is mandatory for expiry-heavy realtime behavior.
4. Harness runs must emit standard evidence packs that align with the broader validation program.
5. Headless harness layers should prove most logic before device-assisted runs.
6. Device-assisted orchestration remains necessary for full client proof.
7. Fault injection should focus first on state-transition risk, not maximal network realism.
8. Harness scenarios need stable IDs so failures can be tracked and compared across runs.

## 23. Recommended Next Documents

After this spec, the highest-value adjacent documents are:

1. `08_STS_Director_macOS/STS_Import_and_Reference_Media_Mode_Spec.md`
2. `04_Realtime/STS_Reconnect_and_Revocation_Recovery_Spec.md`
3. `10_Security_and_Trust/STS_Live_Session_Trust_Abuse_Scenarios.md`

