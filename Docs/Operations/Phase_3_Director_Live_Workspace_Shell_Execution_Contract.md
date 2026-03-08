# Phase 3 Director Live Workspace Shell Execution Contract

Date: 2026-03-08
Status: Prepublished
Scope: Future `STSDirector` follow-on after the committed
`lane/phase3-director-shell-foundation` baseline exists

## Purpose

This document prepublishes the first narrower `STSDirector` follow-on so the
next Apprentice handoff is ready before the shell-foundation lane releases.

It translates the Director functional spec into a concrete implementation
handoff for:

- `lane/phase3-director-live-workspace-shell`

Read this with:

- `Plan_Documents/08_STS_Director_macOS/STS_Director_Functional_Spec_v1.md`
- `Docs/Operations/Phase_3_Director_Shell_Foundation_Execution_Contract.md`
- `Docs/Operations/Phase_1_Lane_Ownership.md`

## Active Coordination Posture

While this document is prepublished but not yet active:

- do not claim this lane until Architect posts the committed
  `phase3-director-shell-foundation` source baseline on
  `phase3-director-shell-lane-sync`
- the first free builder may still prefer
  `lane/phase3-utilities-shell-foundation` if that lane is unclaimed when the
  current Director shell foundation lane releases

## Preconditions

This lane assumes all of the following exist:

- workspace bootstrap baseline:
  `e4e6dea172f1aac1dccbe1387414061926e46671`
- committed Phase 2 source chain through `STSPlatformAdapters` and
  `STSUIFoundation`
- a committed `lane/phase3-director-shell-foundation` baseline published later
  on `phase3-director-shell-lane-sync`

## Frozen First Shell Surface

This follow-on should freeze app-owned seams for:

- `DirectorLiveShell`
- session browser or join surface shell
- script and document panel shell
- command or transport control bar shell
- session status and inspector panel shells

The first pass must not add:

- realtime command transport implementation depth
- final timeline or editor behavior
- package-source edits
- cross-project workspace changes

## Source Lane

### `lane/phase3-director-live-workspace-shell`

Branch:

- `gm/phase3-director-live-workspace-shell`

Worktree:

- `/Users/kevinbarrett/Dev/iT_Factor_MacOS_Ecosystem.worktrees/phase3-director-live-workspace-shell`

Owns:

- `Workspace/STSDirector.xcodeproj/**`
- `Workspace/STSDirector/**`

Must not edit:

- `Workspace/iTFactorEcosystem.xcworkspace/**`
- `Workspace/STSCapture.xcodeproj/**`
- `Workspace/STSCapture/**`
- `Workspace/STSUtilities.xcodeproj/**`
- `Workspace/STSUtilities/**`
- `Workspace/STSEcosystemPackages/**`
- `Plan_Documents/**`
- `Docs/Operations/**`
- `Docs/Recovery/**`

## Recommended Coordination Keys

- `phase3-director-live-workspace-lane-sync`
- `plan-gap-director-live-shell`
- `plan-gap-director-session-panels`

Architect responses must use the same task key the builder posted.
