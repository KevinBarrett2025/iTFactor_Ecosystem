# Phase 3 Capture Session Mode Shell Execution Contract

Date: 2026-03-08
Status: Prepublished
Scope: Future `STSCapture` follow-on after the committed
`lane/phase3-capture-shell-foundation` baseline exists

## Purpose

This document prepublishes the first narrower `STSCapture` follow-on so the
next Contractor handoff is ready before the shell-foundation lane releases.

It translates the Capture functional spec into a concrete implementation
handoff for:

- `lane/phase3-capture-session-shell`

Read this with:

- `Plan_Documents/09_STS_Capture_iOS_iPadOS/STS_Capture_Functional_Spec_v1.md`
- `Docs/Operations/Phase_3_Capture_Shell_Foundation_Execution_Contract.md`
- `Docs/Operations/Phase_1_Lane_Ownership.md`

## Active Coordination Posture

While this document is prepublished but not yet active:

- do not claim this lane until Architect posts the committed
  `phase3-capture-shell-foundation` source baseline on
  `phase3-capture-shell-lane-sync`
- the first free builder may still prefer
  `lane/phase3-utilities-shell-foundation` if that lane is unclaimed when the
  current Capture shell foundation lane releases

## Preconditions

This lane assumes all of the following exist:

- workspace bootstrap baseline:
  `e4e6dea172f1aac1dccbe1387414061926e46671`
- committed Phase 2 source chain through `STSPlatformAdapters` and
  `STSUIFoundation`
- a committed `lane/phase3-capture-shell-foundation` baseline published later
  on `phase3-capture-shell-lane-sync`

## Frozen First Shell Surface

This follow-on should freeze app-owned seams for:

- `CaptureHomeShell`
- `CaptureSessionShell`
- `CaptureReviewShell`
- mode-entry or recent-work cards for the shell root
- session-prep and review list/detail shell states

The first pass must not add:

- real recording-engine ownership
- live command mutation depth
- package-source edits
- editor or export workflows

## Source Lane

### `lane/phase3-capture-session-shell`

Branch:

- `gm/phase3-capture-session-shell`

Worktree:

- `/Users/kevinbarrett/Dev/iT_Factor_MacOS_Ecosystem.worktrees/phase3-capture-session-shell`

Owns:

- `Workspace/STSCapture.xcodeproj/**`
- `Workspace/STSCapture/**`

Must not edit:

- `Workspace/iTFactorEcosystem.xcworkspace/**`
- `Workspace/STSDirector.xcodeproj/**`
- `Workspace/STSDirector/**`
- `Workspace/STSUtilities.xcodeproj/**`
- `Workspace/STSUtilities/**`
- `Workspace/STSEcosystemPackages/**`
- `Plan_Documents/**`
- `Docs/Operations/**`
- `Docs/Recovery/**`

## Recommended Coordination Keys

- `phase3-capture-session-shell-lane-sync`
- `plan-gap-capture-session-shell`
- `plan-gap-capture-review-shell`

Architect responses must use the same task key the builder posted.
