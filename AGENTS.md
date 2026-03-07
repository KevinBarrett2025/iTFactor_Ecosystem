# Repository Instructions

Read these before editing:

1. `Plan_Documents/00_Master_Plan/STS_Ecosystem_Master_Foundation_and_Phasing_Plan_v1.md`
2. `Plan_Documents/01_Workspace_Topology/STS_Workspace_Topology_and_Target_Matrix_v1.md`
3. `Plan_Documents/11_Test_Strategy/STS_Master_Test_and_Validation_Strategy_v1.md`
4. `Docs/Operations/Phase_1_Lane_Ownership.md`
5. `Docs/Operations/Safe_Storage_Hygiene.md`
6. `Tools/codex_coordination/README.md`
7. `Docs/Recovery/CODEX_THREAD_CONTINUITY.md`

## Coordination Rules

- Register your thread before editing:
  - `./Tools/codex_coordination/coord.sh register ...`
- Claim a lane, task, area, or file before editing:
  - `./Tools/codex_coordination/coord.sh claim ...`
- Heartbeat during active work:
  - `./Tools/codex_coordination/coord.sh heartbeat ...`
- Post a blocker or decision note when needed:
  - `./Tools/codex_coordination/coord.sh note ...`
- Release your claim on handoff or completion:
  - `./Tools/codex_coordination/coord.sh release ...`

If a scope is already claimed by another live thread, do not edit it.

## Worktree Rule

Use sibling worktrees under:

- `/Users/kevinbarrett/Dev/iT_Factor_MacOS_Ecosystem.worktrees/`

Do not create worktrees inside the repository root.

## Human Role Aliases

Use these human-facing role names during coordination:

- `Architect`
  - planning authority on `lane/planning-authority`
  - coordination thread ID remains `codex-planner`
- `Contractor`
  - primary builder lane owner for the current implementation step
- `Apprentice`
  - parallel helper builder on a non-overlapping lane

## Initial Lane Split

- `lane/planning-authority`
  - owns `Plan_Documents/**`, `Docs/Operations/**`, `Docs/Recovery/**`, and shared coordination/process docs
- `lane/phase1-bootstrap`
  - owns workspace shell, Xcode projects, target scaffolds, and CI shell
- `lane/phase1-package-skeletons`
  - owns `Package.swift`, package targets, dependency law scaffolding, and package tests
- `lane/phase1-signing-config`
  - owns shared `xcconfig` layering, entitlements scaffolding, signing placeholders, and project build-setting wiring after bootstrap/package integration
- `lane/phase1-ci-hardening`
  - owns `CI/**` hardening only and is the preferred apprentice-safe lane because it must not edit `.xcodeproj`, `.xcworkspace`, `Package.swift`, or Architect-owned docs

Read the lane map before touching any file outside your claimed lane.

## Storage Hygiene Rule

- Prefer repo-local build products over global system caches:
  - `xcodebuild ... -derivedDataPath "$PWD/.local/DerivedData"`
  - `swift build/test --scratch-path "$PWD/.build"`
- Use `./Tools/storage_hygiene/storage_hygiene.sh report` before large cleanup.
- Use only the safe cleanup script for disposable artifacts.

Do not let multiple threads concurrently own:

- `.xcodeproj`
- `Package.swift`
- signing and entitlements
- CI matrix definitions
