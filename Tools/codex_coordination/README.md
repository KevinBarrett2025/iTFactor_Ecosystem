# Codex Coordination SQLite

This folder provides a minimal shared-state protocol for multiple Codex threads
working in the same repository.

It is meant to solve one problem first: do not let two threads edit the same
lane, area, or file without an explicit handoff.

## Files

- `codex_coordination.sqlite`: the shared coordination database
- `schema.sql`: schema for agents, claims, and event history
- `coord.sh`: wrapper for register, claim, heartbeat, note, release, and status

## Worktree Root

Use sibling worktrees at:

- `/Users/kevinbarrett/Dev/iT_Factor_MacOS_Ecosystem.worktrees/`

Do not create worktrees inside the main repository checkout.

## Model

Each Codex thread should:

1. Register itself with a thread ID, branch, and worktree path.
2. Claim the lane, task, area, or file it intends to own.
3. Heartbeat periodically while it is active.
4. Use `note` events to raise questions, blockers, and resolutions.
5. Release its claim when handing off or finishing.

The database enforces one active claim per `scope_type + scope_key`.

## Scope Types

- `phase`
- `lane`
- `task`
- `area`
- `file`

Use coarse scopes first. Only claim files when a lane split is not enough.

## Recommended Flow

Thread A:

```sh
./Tools/codex_coordination/coord.sh register codex-a gm/phase1-workspace-bootstrap /Users/kevinbarrett/Dev/iT_Factor_MacOS_Ecosystem.worktrees/phase1-workspace-bootstrap "Workspace shell owner"
./Tools/codex_coordination/coord.sh claim codex-a lane phase1-bootstrap "Owns workspace shell, projects, CI skeleton"
./Tools/codex_coordination/coord.sh heartbeat codex-a
```

Thread B:

```sh
./Tools/codex_coordination/coord.sh register codex-b gm/phase1-package-skeletons /Users/kevinbarrett/Dev/iT_Factor_MacOS_Ecosystem.worktrees/phase1-package-skeletons "Package graph owner"
./Tools/codex_coordination/coord.sh claim codex-b lane phase1-package-skeletons "Owns Package.swift and empty package targets"
./Tools/codex_coordination/coord.sh heartbeat codex-b
```

Anyone can inspect current ownership:

```sh
./Tools/codex_coordination/coord.sh status
./Tools/codex_coordination/coord.sh stale
./Tools/codex_coordination/coord.sh events 30
```

Human-facing role aliases:

- `Architect` = planning authority, technical thread ID `codex-planner`
- `Contractor` = main builder for the active implementation lane
- `Apprentice` = parallel helper builder on a non-overlapping lane

Architect/builder notes:

```sh
./Tools/codex_coordination/coord.sh note codex-builder task plan-gap-signing "Need planning decision on initial signing placeholder strategy"
./Tools/codex_coordination/coord.sh note codex-planner task plan-gap-signing "Architect resolved this in Docs/Operations/... and ready for builder merge"
```

## Authoritative Resolution Rule

Use the SQLite log as the signaling layer and Git commits as the authoritative
content layer.

When a builder needs Architect help:

1. builder posts a blocker note with a stable task key
2. builder stops at the blocked decision point
3. Architect updates the canonical docs on `main`
4. Architect commits the planning resolution on `main`
5. Architect posts a matching note with the same task key, resolved file path(s),
   and the Architect commit SHA
6. builder syncs that Architect commit into the working branch before resuming
7. builder posts a short synced or resumed note using the same task key

Important rule:

- reading another checkout's uncommitted working tree is only a temporary
  same-machine fallback and must not be treated as a durable resolution sync

Recommended polling posture while active:

- poll `./Tools/codex_coordination/coord.sh events 15` before new work starts
- poll again before cross-lane wiring or after posting a blocker
- Architect should keep polling during active planning work so builder notes are
  seen quickly

Release on handoff:

```sh
./Tools/codex_coordination/coord.sh release codex-a lane phase1-bootstrap "Ready for integration"
```

## Conventions

- Keep `thread_id` stable for the lifetime of one Codex thread.
- Keep claims narrow enough to avoid blocking unrelated work.
- Heartbeat every 10-20 minutes during active work.
- Use stable task keys so blocker, resolution, and resume notes chain together.
- Treat stale claims as suspicious, not automatically safe. Check status before
  overriding them.

## Suggested Initial Phase 1 Split

- `lane/phase1-bootstrap`: workspace shell, Xcode projects, target scaffolds
- `lane/phase1-package-skeletons`: package graph, dependency law, test skeletons
- `lane/phase1-signing-config`: entitlements, config placeholders, bundle IDs

Do not let multiple threads concurrently own:

- `.xcodeproj`
- `Package.swift`
- signing and entitlements
- CI matrix definitions
