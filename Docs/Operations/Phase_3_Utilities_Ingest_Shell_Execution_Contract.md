# Phase 3 Utilities Ingest Shell Execution Contract

Date: 2026-03-08
Status: Prepublished
Scope: Future `STSUtilities` follow-on after the committed
`lane/phase3-utilities-shell-foundation` baseline exists

## Purpose

This document prepublishes the first narrower `STSUtilities` follow-on so the
next handoff is ready before the utility shell-foundation lane releases.

It translates the SmartFill utility intent into a concrete implementation
handoff for:

- `lane/phase3-utilities-ingest-shell`

Read this with:

- `Docs/Operations/Phase_3_Utilities_Shell_Foundation_Execution_Contract.md`
- `Docs/Operations/Phase_1_Lane_Ownership.md`

## Active Coordination Posture

While this document is prepublished but not yet active:

- do not claim this lane until Architect posts the committed
  `phase3-utilities-shell-foundation` source baseline on
  `phase3-utilities-shell-lane-sync`

## Preconditions

This lane assumes all of the following exist:

- workspace bootstrap baseline:
  `e4e6dea172f1aac1dccbe1387414061926e46671`
- committed utility shell foundation baseline published later on
  `phase3-utilities-shell-lane-sync`

## Frozen First Shell Surface

This follow-on should freeze app-owned seams for:

- utility input-source or ingest picker shell
- local job queue or processing-state shell
- extension handoff landing shell
- result summary or retry shell

The first pass must not add:

- the full SmartFill engine
- package-source edits
- cross-project workspace changes

## Source Lane

### `lane/phase3-utilities-ingest-shell`

Branch:

- `gm/phase3-utilities-ingest-shell`

Worktree:

- `/Users/kevinbarrett/Dev/iT_Factor_MacOS_Ecosystem.worktrees/phase3-utilities-ingest-shell`

Owns:

- `Workspace/STSUtilities.xcodeproj/**`
- `Workspace/STSUtilities/**`

Must not edit:

- `Workspace/iTFactorEcosystem.xcworkspace/**`
- `Workspace/STSCapture.xcodeproj/**`
- `Workspace/STSCapture/**`
- `Workspace/STSDirector.xcodeproj/**`
- `Workspace/STSDirector/**`
- `Workspace/STSEcosystemPackages/**`
- `Plan_Documents/**`
- `Docs/Operations/**`
- `Docs/Recovery/**`

## Recommended Coordination Keys

- `phase3-utilities-ingest-shell-lane-sync`
- `plan-gap-utilities-ingest-shell`
- `plan-gap-smartfill-utility-ingest`

Architect responses must use the same task key the builder posted.
