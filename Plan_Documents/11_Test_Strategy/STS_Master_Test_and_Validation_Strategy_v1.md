# STS Master Test and Validation Strategy

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the master test and validation strategy for the STS ecosystem.

It answers:

1. What kinds of proof each layer of the ecosystem requires
2. How platform-specific and shared packages should be validated
3. How media, realtime, security, and UI behavior should be tested
4. What release gates should exist before shipping or promotion
5. How future teams know when a phase is actually done

This document is intended to make implementation predictable.

The goal is:

- more planning
- less rebuilding
- more deterministic evidence
- less ambiguity

## 2. Validation Philosophy

The validation strategy must match the architecture.

If the architecture is:

- shared packages
- native app shells
- explicit authority
- graph-based media
- realtime session contracts
- security and trust layers

Then the testing strategy must mirror those same seams.

## 2.1 Core principle

Nothing is considered done because:

- it compiled once
- it looked right in a simulator once
- the UI felt okay in one manual run

Something is done only when:

- the contract is proven
- the behavior is reproducible
- the evidence is recorded
- the failure modes are understood

## 2.2 Testing hierarchy

Testing should move from cheapest and most deterministic to most realistic and most expensive.

Preferred order:

1. static and schema validation
2. unit tests
3. contract serialization tests
4. integration tests
5. golden-media or golden-state tests
6. UI flow tests
7. device tests
8. end-to-end manual validation where required

## 3. Validation Goals by System

The full ecosystem must prove:

1. shared contracts are stable
2. graph and render behavior are deterministic
3. realtime sessions behave correctly under degraded conditions
4. security boundaries hold
5. platform shells stay native and in-lane
6. feature additions do not fragment the core architecture

## 4. Validation Layers

## 4.1 Layer A: Static and Structural Validation

This layer checks:

- project and target topology correctness
- package dependency law compliance
- schema and serialization stability
- entitlement and config correctness

Artifacts:

- dependency graph checks
- lint or rule checks where appropriate
- target/config verification scripts

## 4.2 Layer B: Shared Package Unit Validation

Every shared package should have its own test suite.

Examples:

- `STSDomain` model tests
- `STSScriptCore` anchor and role tests
- `STSRealtime` envelope and ordering tests
- `STSMediaGraph` graph serialization tests
- `STSSmartFillCore` style and policy tests
- `STSSecurity` token and policy tests

## 4.3 Layer C: Contract Validation

This layer verifies:

- JSON/serialization round-trip
- version compatibility
- migration compatibility
- idempotency and ordering rules

This matters especially for:

- realtime command envelopes
- snapshot envelopes
- script model versions
- graph serialization
- SmartFill job requests/results

## 4.4 Layer D: Integration Validation

This layer proves that packages interact correctly together.

Examples:

- script domain + realtime snapshot
- media graph + render core
- SmartFill core + media graph
- security policy + live session join flow

## 4.5 Layer E: Golden-State and Golden-Media Validation

This layer is critical for media-heavy systems.

It should include:

- SmartFill golden renders
- PiP golden renders
- preview/export parity references
- thumbnail and proxy checks
- graph-to-output evidence sets

This layer is one of the most important in the ecosystem.

## 4.6 Layer F: UI and Interaction Validation

This layer proves:

- shell flows work
- navigation is stable
- commands appear when expected
- role-based gating is correct

This should include:

- iPhone/iPad UI tests
- macOS UI tests
- targeted watchOS tests where feasible

## 4.7 Layer G: Device Validation

This layer is required for:

- capture behavior
- audio routing
- realtime media quality
- privacy and permission flows
- local authentication behavior

Simulators are not enough for these.

## 4.8 Layer H: Operational Validation

This layer proves:

- logs and diagnostics are usable
- build pipelines are healthy
- export and background jobs complete correctly
- reconnect and recovery paths work

## 5. Test Taxonomy by Package

## 5.1 `STSDomain`

Test:

- ID stability
- enum compatibility
- serialization
- migration defaults

## 5.2 `STSPersistence`

Test:

- schema creation
- migrations
- repository transaction behavior
- corruption and recovery posture
- file-reference round-trip

## 5.3 `STSScriptCore`

Test:

- role tagging
- anchor ordering
- highlight preference defaults
- script versioning
- legacy slate-prompt migration mapping

## 5.4 `STSRealtime`

Test:

- command serialization
- snapshot serialization
- duplicate command handling
- out-of-order event recovery
- stale command rejection
- reconnect token logic

## 5.5 `STSMediaGraph`

Test:

- track and clip ordering
- graph serialization
- effect ordering
- graph versioning
- proxy identity rules

## 5.6 `STSRenderCore`

Test:

- render intent mapping
- output profile mapping
- preview/export request validation
- diagnostics emission

## 5.7 `STSSmartFillCore`

Test:

- style clamping
- background source policy
- output policy
- error mapping
- parity baselines

## 5.8 `STSSecurity`

Test:

- token scoping
- role policy evaluation
- expiry handling
- privilege boundary logic

## 6. Platform Shell Validation

## 6.1 `STSCapture`

Required validation groups:

- app launch and onboarding shell
- session creation and local authority flows
- script and teleprompter presentation
- SmartFill and PiP surface entry
- permission and privacy flows
- realtime attach approval flows

## 6.2 `STSDirector`

Required validation groups:

- app shell and mode switching
- join and approval flow
- live session controls and status
- script/doc layout correctness
- edit-shell navigation
- admin auth and role gating

## 6.3 `SmartFillUtility`

Required validation groups:

- ingest
- job start
- progress updates
- completion/save
- share-extension handoff
- permission failure recovery

## 6.4 `STSWatchRemote`

Required validation groups:

- paired session status
- command send behavior
- stale-state handling
- low-friction reconnect behavior

## 7. Realtime Validation Strategy

## 7.1 Protocol tests

Prove:

- command IDs remain unique
- duplicate commands are ignored or handled idempotently
- expected snapshot version behavior is enforced
- unauthorized commands are rejected

## 7.2 Signaling tests

Prove:

- session create
- join request
- approval
- rejection
- reconnect
- revoke

## 7.3 Transport quality tests

Prove:

- direct connection where possible
- TURN relay fallback
- degraded quality behavior
- audio priority over video under stress

## 7.4 Failure tests

Prove:

- remote disconnect during active recording
- authority network loss while local recording continues
- stale reconnect token rejection
- snapshot gap recovery

## 8. Security Validation Strategy

## 8.1 Authentication tests

Prove:

- passkey flows
- fallback auth policy if present
- local auth gating for sensitive actions

## 8.2 Trust tests

Prove:

- live-session attach requires approval
- scoped token cannot exceed permissions
- revoked participant loses access
- attestation failure handling is safe

## 8.3 Secret handling tests

Prove:

- secrets are not persisted to weak stores
- keychain reads and writes behave correctly
- token invalidation is enforced

## 8.4 Mac security tests

Prove:

- entitlements are minimal
- sandbox assumptions hold
- signing and notarization workflows are valid when required

## 9. Media Validation Strategy

## 9.1 Golden media suites

Build curated fixtures for:

- portrait source video
- landscape source video where relevant
- mixed-orientation assets
- PiP composite cases
- SmartFill with preset backgrounds
- SmartFill with custom image background
- SmartFill with custom video background
- trimmed and cropped edit cases
- voice-over linked outputs later

## 9.2 Golden evidence policy

Every golden suite should preserve:

- source asset reference
- graph state or request state
- expected output metadata
- expected output image/video evidence
- tolerance rules

## 9.3 Preview/export parity checks

Preview and export parity should be tested by:

- graph identity
- key frame comparisons
- output metadata checks
- tolerance-based visual comparison where necessary

## 10. Device Matrix Strategy

## 10.1 Why a device matrix is required

Important STS behaviors depend on:

- camera hardware
- microphone routing
- backgrounding behavior
- Face ID / Touch ID
- macOS runtime behavior
- real network conditions

## 10.2 Suggested minimum device lanes

### iPhone

- recent flagship lane
- current minimum supported-performance lane

### iPad

- one modern iPad lane with multitasking and larger layout validation

### Mac

- Apple silicon laptop or desktop lane

### watchOS

- one supported watch lane for paired-control validation

## 11. Environment Matrix Strategy

The validation system should distinguish:

- local dev
- internal QA
- production-like service environment

At minimum, tests should be able to run with:

- mocked backends
- controlled staging services
- production-like configuration where safe

## 12. Build and Release Gates

## 12.1 Proposed universal gates

### Gate 1: Compile and topology sanity

Required:

- workspace builds
- targets resolve
- package graph valid

### Gate 2: Contract and package tests

Required:

- all core package tests pass

### Gate 3: Integration proofs

Required:

- package-to-package integration tests pass for changed scope

### Gate 4: UI shell proofs

Required:

- relevant UI flow tests pass for changed scope

### Gate 5: Media parity proofs

Required where media behavior changes:

- golden-media tests
- preview/export parity checks

### Gate 6: Realtime proofs

Required where realtime behavior changes:

- signaling tests
- command/snapshot tests
- degraded transport tests as applicable

### Gate 7: Security proofs

Required where auth/trust behavior changes:

- session and token tests
- role-gating tests
- local auth tests

### Gate 8: Device verification

Required where hardware- or OS-bound behavior changes:

- targeted device run evidence

## 12.2 Done criteria law

A feature is not done until every required gate for its scope has passed.

If a change touches multiple system seams, it must satisfy the union of those validation requirements.

## 13. Evidence Pack Strategy

Every meaningful implementation slice should produce an evidence pack.

Minimum evidence pack sections:

- scope summary
- changed contracts
- tests run
- media evidence if applicable
- device evidence if applicable
- known residual risk

For media-heavy features, include:

- output paths or evidence references
- profile used
- parity result summary

For realtime features, include:

- session type
- command flow covered
- reconnect/disconnect outcome

## 14. Validation by Product Phase

## Phase 0 to 2 foundation phases

Emphasis:

- contract tests
- serialization tests
- package isolation

## Realtime phases

Emphasis:

- protocol ordering
- join and approval
- degraded network behavior
- device-level live-session proof

## Script phases

Emphasis:

- migration compatibility
- anchor correctness
- highlight and role rendering policy

## Media phases

Emphasis:

- golden outputs
- graph parity
- export correctness

## Mac phases

Emphasis:

- shell correctness
- keyboard and panel behavior
- live-session usability
- graph-backed edit behaviors

## Security phases

Emphasis:

- auth and trust correctness
- secret handling
- scoped access
- audit trail generation

## 15. Failure and Regression Strategy

## 15.1 Regression policy

Every bug fix should add the smallest durable proof that would have caught it.

Preferred order:

- unit or contract test if possible
- integration test if needed
- UI or device proof only when required

## 15.2 Golden update policy

If golden outputs change:

- the reason must be explicit
- old and new evidence should be reviewable
- change should not be normalized silently

## 16. Test Data and Fixture Strategy

Create a controlled fixture library for:

- scripts
- session snapshots
- media assets
- SmartFill jobs
- PiP jobs
- auth and session states

The fixture library should be:

- versioned
- documented
- reused across packages and app tests where appropriate

## 17. Performance Validation

The system should not only be correct.
It should also remain usable.

Track performance at minimum for:

- app cold start
- session join latency
- command ack latency
- SmartFill render time
- export time
- timeline preview responsiveness
- memory peaks during heavy media work

## 18. Operational and Monitoring Validation

The ecosystem should validate:

- diagnostics are emitted as expected
- logs are structured and understandable
- failures produce actionable signals
- recovery paths are observable

This is especially important for:

- live-session failures
- background job failures
- media render failures
- auth and trust failures

## 19. Risks to Avoid

### Risk 1

Testing only app shells and ignoring package contracts.

Avoid by:

- package-first test discipline

### Risk 2

Relying on manual visual checks for media correctness.

Avoid by:

- golden-media suites and parity checks

### Risk 3

Treating simulator results as sufficient for realtime, security, camera, or audio behavior.

Avoid by:

- targeted device lanes

### Risk 4

Letting phase completion be declared without documented evidence.

Avoid by:

- evidence packs and explicit gates

### Risk 5

Allowing one feature area to invent its own testing style.

Avoid by:

- one ecosystem-level validation hierarchy

## 20. Recommended Validation Artifacts on Disk

Recommended top-level folders later in implementation:

- `Fixtures/`
- `GoldenMedia/`
- `EvidencePacks/`
- `PerfBaselines/`
- `ProtocolFixtures/`
- `DeviceRunLogs/`

## 21. Final Recommendation

Lock these decisions now:

1. testing must mirror architecture seams
2. shared packages each require first-class tests
3. media features require golden-media and parity evidence
4. realtime features require contract and degraded-network tests
5. security changes require scoped trust and token proofs
6. hardware-sensitive changes require targeted device validation
7. every meaningful implementation slice should produce an evidence pack

## 22. Next Planning Move

The current top-level planning chain is now structurally complete enough to begin either:

1. implementation bootstrap planning
2. deeper sub-specs inside individual lanes

Recommended next sub-specs after this:

- STS Capture functional spec
- Bundle IDs, signing, and app-record matrix
- Realtime signaling service architecture
- SmartFill utility functional spec
- Voice-over mode functional spec
- Fixture and golden-media library plan

End of document.
