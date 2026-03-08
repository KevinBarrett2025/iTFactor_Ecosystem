# Phase 3 Utilities Shell Foundation Execution Contract

Date: 2026-03-08
Status: Active
Scope: Current Contractor follow-on for the `STSUtilities` project family after
the committed Phase 3 Capture shell-foundation baseline `af8d55b` released

## Purpose

This document activates the first utility-project lane so Contractor can move
immediately after the committed Capture shell-foundation baseline releases.

It translates the frozen workspace bootstrap utility shell into a concrete
builder handoff for:

- `lane/phase3-utilities-shell-foundation`

Read this with:

- `Plan_Documents/00_Master_Plan/STS_Ecosystem_Master_Foundation_and_Phasing_Plan_v1.md`
- `Plan_Documents/01_Workspace_Topology/STS_Workspace_Topology_and_Target_Matrix_v1.md`
- `Plan_Documents/11_Test_Strategy/STS_Master_Test_and_Validation_Strategy_v1.md`
- `Docs/Operations/Phase_1_Lane_Ownership.md`
- `Docs/Operations/Phase_1_Builder_Execution_Contract.md`
- `Docs/Operations/Phase_2_SmartFill_Core_Contracts_Execution_Contract.md`
- `Docs/Operations/Phase_2_Platform_Adapters_Contracts_Execution_Contract.md`
- `Docs/Operations/Phase_2_UI_Foundation_Contracts_Execution_Contract.md`

## Human Role Aliases

- `Architect`
  - planning authority
  - technical thread ID remains `codex-planner`
- `Contractor`
  - current claimant after the committed Capture shell-foundation baseline
    `af8d55b`
- `Apprentice`
  - may claim this lane only if Contractor does not and the lane remains
    unclaimed after a same-task-key Architect reply

## Active Coordination Posture

- Contractor should claim this lane immediately after reading the Architect
  reply on the same task key used to release
  `lane/phase3-capture-shell-foundation`
- Apprentice stays on the current Director-owned lane while this lane is
  active; at present that lane is `lane/phase3-director-live-workspace-shell`
- if Contractor does not claim this lane, the first free builder may do so as
  soon as the lane is unclaimed and Architect has confirmed the handoff in
  coordination
- keep polling `./Tools/codex_coordination/coord.sh events 15` before each new
  work segment, after posting blockers, and after release notes

## Preconditions

This lane assumes the following committed baselines already exist:

- workspace bootstrap shell: `e4e6dea172f1aac1dccbe1387414061926e46671`
- `STSSmartFillCore` source baseline: `0f03047`
- `STSPlatformAdapters` source baseline: `9fe1041`
- `STSUIFoundation` source baseline:
  `7f059b32303f52c7fa2ba6a72411343c1c67c8f5`
- `STSCapture` shell-foundation baseline: `af8d55b`

Important rules:

- do not start from bare `main`
- do not reopen `Package.swift` or any other app project family
- keep this lane utility-project-scoped

## Required Base For This Lane

Use this resume sequence:

1. branch from `origin/gm/phase1-workspace-bootstrap`
2. include the committed Phase 2 source baselines through `0f03047`,
   `9fe1041`, and `7f059b3`
3. sync the current Architect docs from `main`

## Phase 3 Utilities Intent

This first `STSUtilities` pass should replace the placeholder utility shell
with a real SmartFill utility frame and keep the share extension compiling as a
coherent member of the same project family.

The immediate goals are:

- replace the placeholder SmartFill utility shell copy with a real root shell
  scaffold
- keep `SmartFillShareExtension` compiling against the same project family
- establish a clean foundation for later ingest, processing, and delivery
  flows without reopening shared package ownership

This pass does not attempt to complete:

- the full SmartFill processing pipeline
- Photos or Files import depth
- multi-step export or delivery flows

## Source Lane

### `lane/phase3-utilities-shell-foundation`

Branch:

- `gm/phase3-utilities-shell-foundation`

Worktree:

- `/Users/kevinbarrett/Dev/iT_Factor_MacOS_Ecosystem.worktrees/phase3-utilities-shell-foundation`

Owns:

- `Workspace/STSUtilities.xcodeproj/**`
- `Workspace/STSUtilities/**`

Primary objective:

- implement the first real `STSUtilities` shell foundation without overlapping
  the active Capture or Director project families

May create:

- SmartFill utility shell views and local state
- share-extension scaffolding refinements inside the same project family
- project-local helper files required by the shell

Must not edit:

- `Workspace/iTFactorEcosystem.xcworkspace/**`
- `Workspace/STSCapture.xcodeproj/**`
- `Workspace/STSCapture/**`
- `Workspace/STSDirector.xcodeproj/**`
- `Workspace/STSDirector/**`
- `Workspace/STSEcosystemPackages/**`
- `CI/**`
- `Plan_Documents/**`
- `Docs/Operations/**`
- `Docs/Recovery/**`
- `Tools/codex_coordination/**`
- `Tools/storage_hygiene/**`

## Recommended Validation

- Gate A:
  `xcodebuild -project Workspace/STSUtilities.xcodeproj -scheme SmartFillUtility -destination 'generic/platform=iOS Simulator' -derivedDataPath "$PWD/.local/DerivedData" build`
- Parity:
  `xcodebuild -project Workspace/STSUtilities.xcodeproj -target SmartFillShareExtension -sdk iphonesimulator -derivedDataPath "$PWD/.local/DerivedData" build`

## Contract Laws

1. `STSUtilities` remains utility-scoped, not a backdoor for Capture or
   Director shell work.
2. Package integration happens by consuming committed package baselines, not by
   reopening `Workspace/STSEcosystemPackages/**`.
3. The share extension remains inside the same lane because it is part of the
   same project family and does not overlap the active app shells.
4. Signing, provisioning, App Store records, and portal setup remain out of
   scope.
5. If the lane needs shared workspace edits or another project family, post a
   blocker note first.

## Recommended Coordination Keys

Use stable task keys for Architect help:

- `phase3-utilities-shell-lane-sync`
- `plan-gap-phase3-utilities-shell`
- `plan-gap-smartfill-utility-shell`

Architect responses must use the same task key the builder posted.

## Exit Criteria

This pass is aligned only when all of the following are true:

- `SmartFillUtility` no longer renders only the Phase 1 placeholder shell
- `SmartFillShareExtension` still compiles inside the same project family
- the lane stayed isolated to the `STSUtilities` project family
- Gate A and parity evidence are recorded with pbxproj drift called out as
  `NONE`, `INTENTIONAL`, or `UNINTENTIONAL`

## Next Likely Follow-On

Once this lane is stable, the next likely follow-on is:

- move the next free builder into `lane/phase3-utilities-ingest-shell` using
  `Docs/Operations/Phase_3_Utilities_Ingest_Shell_Execution_Contract.md`
