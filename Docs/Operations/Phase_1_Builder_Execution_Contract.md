# Phase 1 Builder Execution Contract

Date: 2026-03-07
Status: Active
Scope: Phase 1 bootstrap handoff for the first builder worktrees

## Purpose

This document translates the master plan, workspace topology, bundle/signing
matrix, and lane map into the exact operating contract for:

- `lane/phase1-bootstrap`
- `lane/phase1-package-skeletons`
- `lane/phase1-signing-config`
- `lane/phase1-ci-hardening`

Human-facing role aliases used in this document:

- `Architect`
  - planning authority
  - technical thread ID remains `codex-planner`
- `Contractor`
  - primary builder for the active implementation lane
- `Apprentice`
  - parallel helper builder on a non-overlapping lane

The goal is to keep the first implementation pass deterministic:

- freeze scaffold names early
- keep package and project edits separated
- keep Apple account provisioning out of the first two lanes
- make the first integration point obvious

## Phase 1 Foundation Status

The initial scaffold foundation has reached its first stable integration point:

- `lane/phase1-package-skeletons` complete at
  `a7559e1a97aa7062ad5af49de81f175e42c83dce`
- `lane/phase1-bootstrap` complete at
  `e4e6dea172f1aac1dccbe1387414061926e46671`
- package graph, Xcode shell wiring, Gate A, and first parity now exist on the
  builder side

Important rule:

- the next move is not more bootstrap shell expansion
- the next move is the Architect-opened signing/config lane plus optional
  apprentice-safe CI hardening in parallel

## Canonical Phase 1 Scaffold Freeze

### Workspace and project names

Use these exact names in Phase 1:

- `Workspace/iTFactorEcosystem.xcworkspace`
- `Workspace/STSCapture.xcodeproj`
- `Workspace/STSDirector.xcodeproj`
- `Workspace/STSUtilities.xcodeproj`

### Target set to create now

Phase 1 bootstrap should scaffold these targets:

- `STSCapture`
- `STSCaptureTests`
- `STSCaptureUITests`
- `STSWatchRemote`
- `STSDirector`
- `STSDirectorTests`
- `STSDirectorUITests`
- `SmartFillUtility`
- `SmartFillShareExtension`

### Explicitly deferred from Phase 1

Do not create these in the first bootstrap pass:

- `STSWatchRemoteTests`
- `STSSpatial`
- any feature-specific widgets or extensions not already frozen in the topology

### Recommended bootstrap source roots

Use stable project-owned roots so placeholder screens, `Info.plist` files, test
stubs, and app assets stay inside the bootstrap lane:

```text
Workspace/
  STSCapture/
    App/
    Tests/
    UITests/
    WatchRemote/
  STSDirector/
    App/
    Tests/
    UITests/
  STSUtilities/
    SmartFillUtility/
    SmartFillShareExtension/
```

The exact subfolder names may vary if the bootstrap lane has a better
project-local convention, but the source roots must stay under the owning
project family and not drift into `Workspace/STSEcosystemPackages/**`.

## Canonical Package Graph Freeze

The initial package graph must include all of these products:

- `STSDomain`
- `STSPersistence`
- `STSSecurity`
- `STSCloud`
- `STSScriptCore`
- `STSRealtime`
- `STSMediaGraph`
- `STSRenderCore`
- `STSSmartFillCore`
- `STSAudioCore`
- `STSVisionCore`
- `STSPlatformAdapters`
- `STSUIFoundation`

`STSCloud` is part of the Phase 1 package graph even if its first
implementation is only a skeletal adapter boundary.

### Package test target rule

Phase 1 package scaffolding should create one placeholder test target per
package product using the matching `<ProductName>Tests` form.

Examples:

- `STSDomainTests`
- `STSPersistenceTests`
- `STSCloudTests`
- `STSUIFoundationTests`

The first test files may stay trivial. The requirement in Phase 1 is buildable
test scaffolding, not real coverage.

## Cross-Lane Wiring Order

The first integration should happen in this order:

1. `lane/phase1-package-skeletons` creates `Package.swift`, all canonical
   products, source roots, and placeholder package tests.
2. The package lane records any naming deviation or blocker before the
   bootstrap lane tries to wire package products into Xcode.
3. `lane/phase1-bootstrap` wires the frozen package names into the Xcode
   projects only after those products exist in `Package.swift`.
4. If either lane believes a canonical target or package name must change, stop
   and route the decision back through planning docs first.

## Planner Resolution Sync Rule

When a lane needs Architect help, use this exact pattern:

1. post a blocker note with a stable task key
2. stop at the blocked decision
3. wait for the Architect to update and commit the canonical docs on `main`
4. read the matching Architect note for the resolved file path(s) and Architect
   SHA
5. sync that Architect commit into the lane branch before resuming

Important rule:

- the SQLite note log tells builders that a resolution exists
- the Architect commit on `main` is the durable source of truth to sync
- direct reads from the Architect checkout are only a temporary same-machine
  fallback and must not replace the later sync to an Architect commit

## Signing and Provisioning Boundary

Phase 1 builders may:

- use Xcode automatic signing locally if needed for target scaffolding
- set the canonical bundle ID strings in project build settings
- keep target-local entitlements files only if a template requires them to
  compile, and keep those files capability-empty except for unavoidable
  platform defaults

Phase 1 builders must not:

- create Apple Developer portal records
- create App Store Connect records
- provision CloudKit containers
- provision App Groups
- provision Associated Domains
- configure Sign in with Apple grouping
- populate `Workspace/Config/**`
- populate `Workspace/Entitlements/**`
- populate `Workspace/Signing/**`

### Canonical bundle ID strings for repo scaffolding

Use these exact identifiers in project settings:

- `STSCapture`: `com.itfactor.stscapture`
- `STSWatchRemote`: `com.itfactor.stscapture.watch`
- `STSDirector`: `com.itfactor.stsdirector`
- `SmartFillUtility`: `com.itfactor.smartfillutility`
- `SmartFillShareExtension`: `com.itfactor.smartfillutility.share`

### Planning-only identifiers for later provisioning

These identifiers are frozen for planning reference, but they must not be
provisioned during Phase 1:

- CloudKit: `iCloud.com.itfactor.sts`
- App Group: `group.com.itfactor.sts.capture`
- App Group: `group.com.itfactor.smartfillutility.shared`
- App Group: `group.com.itfactor.sts.shared`

## Next Open Builder Lanes

### Primary next lane: `lane/phase1-signing-config`

This is the next main builder lane and should be owned by the
`Contractor`.

Scope:

- create shared `xcconfig` layering under `Workspace/Config/**`
- create placeholder entitlements under `Workspace/Entitlements/**`
- create signing placeholder shells under `Workspace/Signing/**`
- wire canonical bundle IDs and shared config references into the Xcode
  projects
- preserve the Phase 1 rule that no Apple portal records or cloud capabilities
  are provisioned yet

Must not do:

- edit `Workspace/STSEcosystemPackages/**`
- expand product scope beyond signing/config scaffolding
- populate real CloudKit, Associated Domains, App Groups, or Sign in with Apple
  capabilities

### Parallel apprentice-safe lane: `lane/phase1-ci-hardening`

This lane may run in parallel with signing/config and should be owned by the
`Apprentice`.

Scope:

- harden `CI/**` only
- standardize deterministic Gate A and parity entrypoints
- standardize repo-local DerivedData and scratch-path behavior in CI scripts
- standardize log capture and evidence-pack naming

Must not do:

- edit any `.xcodeproj`
- edit any `.xcworkspace`
- edit `Package.swift` or package sources/tests
- edit Architect-owned docs

Important rule:

- the Apprentice lane exists only because it does not overlap the Contractor's
  signing/config ownership

## CI and Local Build Hygiene

Use repo-local build outputs:

- `xcodebuild ... -derivedDataPath "$PWD/.local/DerivedData"`
- `swift build/test --scratch-path "$PWD/.build"`

The first CI shell should prove only:

- the empty workspace can build
- the package graph resolves
- placeholder tests compile

Do not import legacy screens, provisional feature logic, or rushed networking
into Phase 1 just to make the shell feel bigger.

## Execution Order After the Stable Integration Point

Use this sequence now:

1. Contractor claims `lane/phase1-signing-config`
2. Apprentice claims `lane/phase1-ci-hardening` if available
3. both lanes poll coordination and post blocker notes with stable task keys
4. if the Apprentice is absent, the Contractor may take the CI lane only after
   the signing lane is released or formally handed off

## Recommended Coordination Keys

Use stable task keys when a builder needs Architect resolution:

- `plan-gap-signing`
- `plan-gap-signing-config`
- `plan-gap-package-names`
- `plan-gap-target-names`
- `plan-gap-ci-bootstrap`
- `plan-gap-ci-hardening`
- `plan-gap-coordination-sync`

Architect responses should use the same task key the builder posted.

## Phase 1 Exit Criteria

Phase 1 is aligned only when all of the following are true:

- all frozen Phase 1 targets compile with placeholder screens or shells
- all 13 canonical package products exist, including `STSCloud`
- app test targets and package test targets compile
- shared signing/config scaffolding exists without portal provisioning
- CI entrypoints are deterministic enough for repeatable Gate A and parity runs
- no Apple account provisioning was required to finish the local scaffold
- unresolved naming or signing gaps were raised through coordination notes
