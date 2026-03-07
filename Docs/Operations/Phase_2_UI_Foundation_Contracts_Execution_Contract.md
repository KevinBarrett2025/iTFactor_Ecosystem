# Phase 2 UI Foundation Contracts Execution Contract

Date: 2026-03-07
Status: Prepublished
Scope: Idle-safe non-overlapping source pass for Apprentice after
`STSVisionCoreTests` if `STSPlatformAdapters` source is still active, otherwise
the next Contractor package pass after the first committed
`STSPlatformAdapters` source baseline, plus the matching future test lane

## Purpose

This document prepublishes the next `STSUIFoundation` source pass so the Layer
3 package sequence does not pause again when Apprentice becomes free before
Contractor finishes `STSPlatformAdapters`.

It translates the workspace-topology design-primitive planning corpus into a
concrete package handoff for:

- `lane/phase2-ui-foundation-contracts`
- future `lane/phase2-ui-foundation-contract-tests`

Read this with:

- `Plan_Documents/00_Master_Plan/STS_Ecosystem_Master_Foundation_and_Phasing_Plan_v1.md`
- `Plan_Documents/01_Workspace_Topology/STS_Workspace_Topology_and_Target_Matrix_v1.md`
- `Plan_Documents/11_Test_Strategy/STS_Master_Test_and_Validation_Strategy_v1.md`
- `Docs/Operations/Phase_1_Lane_Ownership.md`
- `Docs/Operations/Phase_2_Platform_Adapters_Contracts_Execution_Contract.md`

## Human Role Aliases

- `Architect`
  - planning authority
  - technical thread ID remains `codex-planner`
- `Contractor`
  - owns the source implementation lane
- `Apprentice`
  - owns the non-overlapping contract-test lane when reassigned

## Active Coordination Posture

While this document is prepublished but not yet active:

- keep Contractor on `lane/phase2-platform-adapters-contracts` until the first
  committed platform-adapters source baseline exists
- Apprentice may claim `lane/phase2-ui-foundation-contracts` immediately after
  `lane/phase2-vision-core-contract-tests` if Contractor still owns
  `lane/phase2-platform-adapters-contracts`; this is safe because the current
  package dependency floor for `STSUIFoundation` is already present in
  `Package.swift` and the lane does not overlap `STSPlatformAdapters`
- if Apprentice does not claim the lane first, Contractor may claim it after
  the committed platform-adapters source baseline is posted on
  `phase2-platform-adapters-lane-sync`
- the matching test lane stays blocked until the committed UIFoundation source
  baseline exists
- keep using task-keyed notes and poll
  `./Tools/codex_coordination/coord.sh events 15`

## Preconditions

This pass assumes the package base and earlier shared-contract baselines
already exist:

- package skeleton base:
  `a7559e1a97aa7062ad5af49de81f175e42c83dce`
- `STSDomain` source baseline:
  `69b2fa79491463f2df158f89e855777ca4dd3326`
- `STSSecurity` source baseline:
  `761242da9bd02ee4e145fd25b497cb2d1cb36cad`
- `STSPersistence` source baseline:
  `81e7e57`
- `STSScriptCore` source baseline:
  `919321586a3d7ee22ac6e0fb0aeb74b32410b8d6`
- `STSRealtime` source baseline:
  `5db132e`
- `STSMediaGraph` source baseline:
  `3c195e4eea9599675987bd9f55642852d1482576`
- `STSRenderCore` source baseline:
  `1f072a30e0abb1db9a900f4fb951dcd64dce4297`
- `STSSmartFillCore` source baseline:
  `0f03047`
- `STSVisionCore` source baseline:
  `1ea44fe`
- future `STSPlatformAdapters` source baseline:
  published later on `phase2-platform-adapters-lane-sync` if Contractor, not
  Apprentice, becomes the claimant for this source lane

Important rules:

- do not start either UIFoundation lane from bare `main`
- Apprentice may start the source lane from the pre-seeded docs-sync branch as
  soon as Vision tests release because `Package.swift` already limits the lane
  to `STSDomain` and `STSScriptCore` dependencies
- if Contractor, rather than Apprentice, becomes the claimant later, use the
  committed platform-adapters source SHA that Architect posts on the relevant
  task key
- keep this pass package-owned and design-token or primitive-focused, not
  feature-owned

## Required Base For These Lanes

Use this resume sequence:

1. branch from `origin/gm/phase1-package-skeletons`
2. include `69b2fa79491463f2df158f89e855777ca4dd3326`
3. include `761242da9bd02ee4e145fd25b497cb2d1cb36cad`
4. include `81e7e57`
5. include `919321586a3d7ee22ac6e0fb0aeb74b32410b8d6`
6. include `5db132e`
7. include `3c195e4eea9599675987bd9f55642852d1482576`
8. include `1f072a30e0abb1db9a900f4fb951dcd64dce4297`
9. include `0f03047`
10. include `1ea44fe`
11. sync the current Architect docs from `main`
12. if Contractor claims the source lane after platform-adapters lands, sync
    the first committed platform-adapters source baseline published on
    `phase2-platform-adapters-lane-sync`
13. for `lane/phase2-ui-foundation-contract-tests`, sync the current
    `lane/phase2-ui-foundation-contracts` source commit before adding or
    tightening assertions

Important rules:

- the UIFoundation source lane is not allowed to invent app-level screens,
  navigation, or platform bridge adapters
- the test lane is not allowed to invent a public surface ahead of the
  committed UIFoundation source lane

## Phase 2 UI Foundation Intent

This first UIFoundation pass should freeze package-owned design tokens and
primitive style contracts that later app shells can consume consistently
without scattering typography, color, spacing, or motion semantics across
feature code.

The immediate goals are:

- replace placeholder `STSUIFoundation` files with real contract types
- define typed color, typography, spacing, motion, accessibility, and
  primitive-style nouns
- establish one package owner for cross-feature design primitives before app
  screens or tooling-specific UI widen

This pass is intentionally narrower than app integration work.

It does not attempt to complete:

- concrete SwiftUI or AppKit views
- navigation, routing, or workflow state
- file or Photos bridge adapters that belong in `STSPlatformAdapters`
- render, SmartFill, Vision, or editor business logic

## Frozen First Public Surface

The first implementation pass should freeze public types for:

- `ColorToken`
- `TypographyToken`
- `SpacingToken`
- `MotionToken`
- `PlatformPrimitiveStyle`
- `UIFoundationVersionMarker`

The first pass may also define:

- token group and variant enums
- primitive state wrappers
- accessibility and dynamic-type policy contracts
- shared animation and elevation markers

The first pass must not add:

- full-screen views or navigation flows
- feature-specific app state
- platform bridge adapters that belong in `STSPlatformAdapters`
- render, SmartFill, or Vision processing logic

## Source Lane

### `lane/phase2-ui-foundation-contracts`

Branch:

- `gm/phase2-ui-foundation-contracts`

Worktree:

- `/Users/kevinbarrett/Dev/iT_Factor_MacOS_Ecosystem.worktrees/phase2-ui-foundation-contracts`

Owns:

- `Workspace/STSEcosystemPackages/Sources/STSUIFoundation/**`

Primary objective:

- implement the first real package-owned UI token and primitive-style contract
  surface for downstream app shells

Claimant precedence:

- Apprentice should claim this lane first if Vision tests finish while
  Contractor still owns `lane/phase2-platform-adapters-contracts`
- otherwise Contractor claims this lane after the committed
  `STSPlatformAdapters` source baseline is posted

May create:

- color, typography, spacing, and motion token contracts
- token-group, token-variant, and primitive-state value models
- accessibility, dynamic-type, elevation, and animation policy contracts
- small local documentation comments where the contract is subtle

Must not edit:

- `Workspace/STSEcosystemPackages/Package.swift`
- `Workspace/STSEcosystemPackages/Sources/STSPlatformAdapters/**`
- `Workspace/STSEcosystemPackages/Sources/STSDomain/**`
- `Workspace/STSEcosystemPackages/Sources/STSPersistence/**`
- `Workspace/STSEcosystemPackages/Sources/STSSecurity/**`
- `Workspace/STSEcosystemPackages/Sources/STSCloud/**`
- `Workspace/STSEcosystemPackages/Sources/STSScriptCore/**`
- `Workspace/STSEcosystemPackages/Sources/STSRealtime/**`
- `Workspace/STSEcosystemPackages/Sources/STSMediaGraph/**`
- `Workspace/STSEcosystemPackages/Sources/STSRenderCore/**`
- `Workspace/STSEcosystemPackages/Sources/STSSmartFillCore/**`
- `Workspace/STSEcosystemPackages/Sources/STSAudioCore/**`
- `Workspace/STSEcosystemPackages/Sources/STSVisionCore/**`
- `Workspace/STSEcosystemPackages/Tests/STSUIFoundationTests/**`
- `Workspace/*.xcodeproj/**`
- `Workspace/*.xcworkspace/**`
- `CI/**`
- `Plan_Documents/**`
- `Docs/Operations/**`
- `Docs/Recovery/**`
- `Tools/codex_coordination/**`
- `Tools/storage_hygiene/**`

## Future Test Lane

### `lane/phase2-ui-foundation-contract-tests`

Branch:

- `gm/phase2-ui-foundation-contract-tests`

Worktree:

- `/Users/kevinbarrett/Dev/iT_Factor_MacOS_Ecosystem.worktrees/phase2-ui-foundation-contract-tests`

Owns:

- `Workspace/STSEcosystemPackages/Tests/STSUIFoundationTests/**`

Primary objective:

- encode the frozen `STSUIFoundation` public surface as deterministic package
  tests

May create:

- token round-trip and wire-format tests
- token-group, token-variant, and primitive-state contract tests
- accessibility, dynamic-type, motion, and elevation policy tests
- version-marker and compatibility tests

Must not edit:

- `Workspace/STSEcosystemPackages/Package.swift`
- `Workspace/STSEcosystemPackages/Sources/STSUIFoundation/**`
- `Workspace/STSEcosystemPackages/Sources/STSPlatformAdapters/**`
- `Workspace/*.xcodeproj/**`
- `Workspace/*.xcworkspace/**`
- `CI/**`
- `Plan_Documents/**`
- `Docs/Operations/**`
- `Docs/Recovery/**`
- `Tools/codex_coordination/**`
- `Tools/storage_hygiene/**`

## Contract Laws

1. `STSUIFoundation` owns shared design primitives, not full screens or
   routing state.
2. Token semantics are explicit typed data, not ad hoc constants spread across
   downstream features.
3. Accessibility, dynamic-type, and motion policies are part of the contract
   surface, not hidden implementation details.
4. Platform-specific view wrappers stay outside this lane unless Architect
   explicitly widens scope.
5. If a needed type would change committed platform-adapters or future app
   shell boundaries, post a blocker note first.

## Recommended Coordination Keys

Use stable task keys for Architect help:

- `phase2-ui-foundation-lane-sync`
- `plan-gap-ui-foundation-contract-surface`
- `plan-gap-ui-token-grammar`
- `plan-gap-ui-foundation-contract-tests`

Architect responses must use the same task key the builder posted.

## Exit Criteria

This pass is aligned only when all of the following are true:

- `STSUIFoundation` contains real token and primitive-style contracts instead
  of placeholder files
- the lane stays package-owned and does not widen into app screens,
  navigation, or platform-bridge logic
- no overlap occurred with `Package.swift`, app targets, `.xcodeproj`,
  `.xcworkspace`, or Architect-owned docs

## Next Likely Follow-On Lanes

Once this lane is stable, the next likely follow-on lanes are:

- move Contractor into `lane/phase3-capture-shell-foundation` after the
  committed platform-adapters and UIFoundation source baselines are stable
- move Apprentice into `lane/phase3-director-shell-foundation` on the same
  post-package shell base
- move the first free builder into `lane/phase3-utilities-shell-foundation`
  once either active app-shell lane releases
