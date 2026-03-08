# Phase 3 Director Shell Foundation Execution Contract

Date: 2026-03-07
Status: Active
Scope: First post-package `STSDirector` shell-foundation pass for Apprentice

## Purpose

This document opens the first macOS app-project lane after the Phase 2 package
contract sequence completes through `STSPlatformAdapters` and
`STSUIFoundation`.

It translates the frozen workspace bootstrap shell plus the Director
functional spec into a concrete builder handoff for:

- `lane/phase3-director-shell-foundation`

Read this with:

- `Plan_Documents/00_Master_Plan/STS_Ecosystem_Master_Foundation_and_Phasing_Plan_v1.md`
- `Plan_Documents/01_Workspace_Topology/STS_Workspace_Topology_and_Target_Matrix_v1.md`
- `Plan_Documents/11_Test_Strategy/STS_Master_Test_and_Validation_Strategy_v1.md`
- `Plan_Documents/08_STS_Director_macOS/STS_Director_Functional_Spec_v1.md`
- `Docs/Operations/Phase_1_Lane_Ownership.md`
- `Docs/Operations/Phase_1_Builder_Execution_Contract.md`
- `Docs/Operations/Phase_2_Platform_Adapters_Contracts_Execution_Contract.md`
- `Docs/Operations/Phase_2_UI_Foundation_Contracts_Execution_Contract.md`

## Human Role Aliases

- `Architect`
  - planning authority
  - technical thread ID remains `codex-planner`
- `Apprentice`
  - owns this source implementation lane
- `Contractor`
  - owns the non-overlapping `STSCapture` shell lane in parallel

## Active Coordination Posture

- Apprentice should claim this lane immediately after reading the Architect
  activation note on the same task key that requested the post-UIFoundation
  handoff
- Contractor should claim `lane/phase3-capture-shell-foundation` in parallel;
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
- stay within the `STSDirector` project family only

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

## Phase 3 Director Intent

This first `STSDirector` pass should replace the placeholder macOS shell with
the first serious workstation frame for live, library, edit, voice-over, and
admin expansion.

The immediate goals are:

- replace the placeholder shell copy with a native macOS root shell scaffold
- establish sidebar, detail, and inspector-capable shell composition
- wire the project shell to package-owned primitives from
  `STSPlatformAdapters` and `STSUIFoundation`
- preserve clean expansion seams for later Editor and live-session work

This pass does not attempt to complete:

- full NLE or timeline behavior
- live session transport implementation
- cross-window document persistence
- admin backend mutation behavior

## Frozen First Shell Surface

The first implementation pass should freeze app-owned seams for:

- a root mode model covering `Live`, `Library`, `Edit`, `VoiceOver`, and
  `Admin`
- a sidebar-driven shell scaffold with detail and inspector slots
- stable accessibility identifiers for the root window and major mode surfaces
- app-start wiring that can consume `STSUIFoundation` and
  `STSPlatformAdapters` without widening back into package edits

The first pass may also define:

- local shell state and workspace sample-data models
- placeholder panels for session status, project context, or inspector content
- project-local unit or UI test expansions inside the same project family

The first pass must not widen into:

- package source edits
- cross-project shell changes
- full editing, delivery, or review-package implementations

## Source Lane

### `lane/phase3-director-shell-foundation`

Branch:

- `gm/phase3-director-shell-foundation`

Worktree:

- `/Users/kevinbarrett/Dev/iT_Factor_MacOS_Ecosystem.worktrees/phase3-director-shell-foundation`

Owns:

- `Workspace/STSDirector.xcodeproj/**`
- `Workspace/STSDirector/**`

Primary objective:

- implement the first real `STSDirector` root shell foundation on top of the
  completed Phase 2 package baselines

May create:

- root shell views, app state, and mode scaffolding
- local test or UI-test coverage inside the `STSDirector` project family
- project-local helper files required by the shell

Must not edit:

- `Workspace/iTFactorEcosystem.xcworkspace/**`
- `Workspace/STSCapture.xcodeproj/**`
- `Workspace/STSCapture/**`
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
  `xcodebuild -project Workspace/STSDirector.xcodeproj -scheme STSDirector -destination 'platform=macOS' -derivedDataPath "$PWD/.local/DerivedData" build`
- Parity:
  `xcodebuild -project Workspace/STSDirector.xcodeproj -scheme STSDirector -destination 'platform=macOS' -derivedDataPath "$PWD/.local/DerivedData" test`

## Contract Laws

1. `STSDirector` must feel Mac-native from the first shell pass.
2. Package integration happens by consuming committed package baselines, not by
   reopening `Workspace/STSEcosystemPackages/**`.
3. This lane freezes workstation shell seams, not full editor or admin depth.
4. Signing, provisioning, App Store records, and portal setup remain out of
   scope.
5. If the lane needs shared workspace edits or another project family, post a
   blocker note first.

## Recommended Coordination Keys

Use stable task keys for Architect help:

- `phase3-director-shell-lane-sync`
- `plan-gap-phase3-director-shell`
- `plan-gap-director-mode-shell`

Architect responses must use the same task key the builder posted.

## Exit Criteria

This pass is aligned only when all of the following are true:

- `STSDirector` no longer renders only the Phase 1 placeholder shell
- a root shell exists for the five frozen modes
- the lane stayed isolated to the `STSDirector` project family
- Gate A and parity evidence are recorded with pbxproj drift called out as
  `NONE`, `INTENTIONAL`, or `UNINTENTIONAL`

## Next Likely Follow-On

Once this lane is stable, the next likely follow-ons are:

- move the first free builder into
  `lane/phase3-utilities-shell-foundation`
- move a later free builder into `lane/phase3-director-live-workspace-shell`
  using
  `Docs/Operations/Phase_3_Director_Live_Workspace_Shell_Execution_Contract.md`
- publish narrower Director editor, live-session, or admin follow-ons as
  separate Architect contracts
