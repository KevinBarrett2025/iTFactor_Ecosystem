# Phase 3 Capture Shell Foundation Execution Contract

Date: 2026-03-07
Status: Active
Scope: First post-package `STSCapture` shell-foundation pass for Contractor

## Purpose

This document opens the first app-project lane after the Phase 2 package
contract sequence completes through `STSPlatformAdapters` and
`STSUIFoundation`.

It translates the frozen workspace bootstrap shell plus the Capture functional
spec into a concrete builder handoff for:

- `lane/phase3-capture-shell-foundation`

Read this with:

- `Plan_Documents/00_Master_Plan/STS_Ecosystem_Master_Foundation_and_Phasing_Plan_v1.md`
- `Plan_Documents/01_Workspace_Topology/STS_Workspace_Topology_and_Target_Matrix_v1.md`
- `Plan_Documents/11_Test_Strategy/STS_Master_Test_and_Validation_Strategy_v1.md`
- `Plan_Documents/09_STS_Capture_iOS_iPadOS/STS_Capture_Functional_Spec_v1.md`
- `Docs/Operations/Phase_1_Lane_Ownership.md`
- `Docs/Operations/Phase_1_Builder_Execution_Contract.md`
- `Docs/Operations/Phase_2_Platform_Adapters_Contracts_Execution_Contract.md`
- `Docs/Operations/Phase_2_UI_Foundation_Contracts_Execution_Contract.md`

## Human Role Aliases

- `Architect`
  - planning authority
  - technical thread ID remains `codex-planner`
- `Contractor`
  - owns this source implementation lane
- `Apprentice`
  - owns the non-overlapping `STSDirector` shell lane in parallel

## Active Coordination Posture

- Contractor should claim this lane immediately after reading the Architect
  activation note on the same task key that requested the post-UIFoundation
  handoff
- Apprentice should claim `lane/phase3-director-shell-foundation` in parallel;
  the two lanes do not overlap
- the first free builder may later claim
  `lane/phase3-utilities-shell-foundation`
- keep polling `./Tools/codex_coordination/coord.sh events 15` before each new
  work segment, after posting blockers, and after release notes

## Preconditions

This lane assumes the following committed baselines already exist:

- workspace bootstrap shell: `e4e6dea172f1aac1dccbe1387414061926e46671`
- `STSDomain` source baseline:
  `69b2fa79491463f2df158f89e855777ca4dd3326`
- `STSSecurity` source baseline:
  `761242da9bd02ee4e145fd25b497cb2d1cb36cad`
- `STSPersistence` source baseline: `81e7e57`
- `STSScriptCore` source baseline:
  `919321586a3d7ee22ac6e0fb0aeb74b32410b8d6`
- `STSCloud` source baseline: `ad9d14c0177cca5915e7e6ad310340909b2fa531`
- `STSRealtime` source baseline: `5db132e`
- `STSMediaGraph` source baseline:
  `3c195e4eea9599675987bd9f55642852d1482576`
- `STSRenderCore` source baseline:
  `1f072a30e0abb1db9a900f4fb951dcd64dce4297`
- `STSSmartFillCore` source baseline: `0f03047`
- `STSAudioCore` source baseline:
  `3164065919ea81fd5a96d79a3ff2e709e4c518f9`
- `STSVisionCore` source baseline: `1ea44fe`
- `STSPlatformAdapters` source baseline: `9fe1041`
- `STSUIFoundation` source baseline:
  `7f059b32303f52c7fa2ba6a72411343c1c67c8f5`

Important rules:

- do not start from bare `main`
- do not start from a package-only Phase 2 branch
- stay within the `STSCapture` project family only

## Required Base For This Lane

Use this resume sequence:

1. branch from `origin/gm/phase1-workspace-bootstrap`
2. include the committed Phase 2 source baselines through `9fe1041` and
   `7f059b3`
3. sync the current Architect docs from `main`

Important rules:

- this lane uses the workspace-bootstrap shell as the project/Xcode floor
- this lane uses the Phase 2 package source chain as the package logic floor
- if the lane discovers a required change to `Package.swift`,
  `Workspace/iTFactorEcosystem.xcworkspace/**`, or another project family,
  stop and post a blocker note first

## Phase 3 Capture Intent

This first `STSCapture` pass should replace the placeholder iOS shell with a
mode-aware root application frame that can host later capture workflows
without reopening package ownership.

The immediate goals are:

- replace the placeholder shell copy with a real root shell scaffold
- establish an adaptive iPhone and iPad root composition
- wire the project shell to package-owned primitives from
  `STSPlatformAdapters` and `STSUIFoundation`
- keep `STSWatchRemote` compiling inside the same project family

This pass does not attempt to complete:

- full camera or recording-engine behavior
- live network session truth
- cloud mutation workflows
- Mac editor or utility workflows

## Frozen First Shell Surface

The first implementation pass should freeze app-owned seams for:

- a root mode model covering `Home`, `Session`, `Capture`, `Review`,
  `Library`, and `Settings`
- a root shell container that can switch between compact and regular-width
  layouts
- stable accessibility identifiers for the root shell and major mode surfaces
- app-start wiring that can consume `STSUIFoundation` and
  `STSPlatformAdapters` without widening back into package edits

The first pass may also define:

- local shell state and sample-data models
- lightweight placeholder panels or sections for session context, transport,
  and recent work
- project-local unit or UI test expansions inside the same project family

The first pass must not widen into:

- package source edits
- cross-project shell changes
- full recording, review, or export implementations

## Source Lane

### `lane/phase3-capture-shell-foundation`

Branch:

- `gm/phase3-capture-shell-foundation`

Worktree:

- `/Users/kevinbarrett/Dev/iT_Factor_MacOS_Ecosystem.worktrees/phase3-capture-shell-foundation`

Owns:

- `Workspace/STSCapture.xcodeproj/**`
- `Workspace/STSCapture/**`

Primary objective:

- implement the first real `STSCapture` root shell foundation on top of the
  completed Phase 2 package baselines

May create:

- root shell views, app state, and mode scaffolding
- local test or UI-test coverage inside the `STSCapture` project family
- project-local helper files required by the shell

Must not edit:

- `Workspace/iTFactorEcosystem.xcworkspace/**`
- `Workspace/STSDirector.xcodeproj/**`
- `Workspace/STSDirector/**`
- `Workspace/STSUtilities.xcodeproj/**`
- `Workspace/STSUtilities/**`
- `Workspace/STSEcosystemPackages/**`
- `CI/**`
- `Plan_Documents/**`
- `Docs/Operations/**`
- `Docs/Recovery/**`
- `Tools/codex_coordination/**`
- `Tools/storage_hygiene/**`

## Recommended Validation

- Gate A:
  `xcodebuild -project Workspace/STSCapture.xcodeproj -scheme STSCapture -destination 'generic/platform=iOS Simulator' -derivedDataPath "$PWD/.local/DerivedData" build`
- Parity:
  `xcodebuild -project Workspace/STSCapture.xcodeproj -scheme STSCapture -destination 'platform=iOS Simulator,name=iPhone 16' -derivedDataPath "$PWD/.local/DerivedData" test`

If the local machine requires a different simulator destination, record the
substituted destination explicitly in the before/after-commit evidence instead
of silently changing the proof surface.

## Contract Laws

1. `STSCapture` owns the actor authority shell, not Mac workstation behavior.
2. Package integration happens by consuming committed package baselines, not by
   reopening `Workspace/STSEcosystemPackages/**`.
3. This lane may refine `STSWatchRemote` only inside the `STSCapture` project
   family and only as needed to keep the shell compile path intact.
4. Signing, provisioning, App Store records, and portal setup remain out of
   scope.
5. If the lane needs shared workspace edits or another project family, post a
   blocker note first.

## Recommended Coordination Keys

Use stable task keys for Architect help:

- `phase3-capture-shell-lane-sync`
- `plan-gap-phase3-capture-shell`
- `plan-gap-capture-mode-shell`

Architect responses must use the same task key the builder posted.

## Exit Criteria

This pass is aligned only when all of the following are true:

- `STSCapture` no longer renders only the Phase 1 placeholder shell
- a root shell exists for the six frozen modes
- the lane stayed isolated to the `STSCapture` project family
- Gate A and parity evidence are recorded with pbxproj drift called out as
  `NONE`, `INTENTIONAL`, or `UNINTENTIONAL`

## Next Likely Follow-On

Once this lane is stable, the next likely follow-ons are:

- move the first free builder into
  `lane/phase3-utilities-shell-foundation`
- move a later free builder into `lane/phase3-capture-session-shell` using
  `Docs/Operations/Phase_3_Capture_Session_Mode_Shell_Execution_Contract.md`
- publish narrower Capture review, live-session, or remote-control follow-ons
  as separate Architect contracts
