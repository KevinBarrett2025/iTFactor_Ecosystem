# Repository Instructions

Read these before editing:

1. `Plan_Documents/00_Master_Plan/STS_Ecosystem_Master_Foundation_and_Phasing_Plan_v1.md`
2. `Plan_Documents/01_Workspace_Topology/STS_Workspace_Topology_and_Target_Matrix_v1.md`
3. `Plan_Documents/11_Test_Strategy/STS_Master_Test_and_Validation_Strategy_v1.md`
4. `Tools/codex_coordination/README.md`
5. `Docs/Recovery/CODEX_THREAD_CONTINUITY.md`

## Coordination Rules

- Register your thread before editing:
  - `./Tools/codex_coordination/coord.sh register ...`
- Claim a lane, task, area, or file before editing:
  - `./Tools/codex_coordination/coord.sh claim ...`
- Heartbeat during active work:
  - `./Tools/codex_coordination/coord.sh heartbeat ...`
- Release your claim on handoff or completion:
  - `./Tools/codex_coordination/coord.sh release ...`

If a scope is already claimed by another live thread, do not edit it.

## Worktree Rule

Use sibling worktrees under:

- `/Users/kevinbarrett/Dev/iT_Factor_MacOS_Ecosystem.worktrees/`

Do not create worktrees inside the repository root.

## Initial Lane Split

- `lane/phase1-bootstrap`
  - owns workspace shell, Xcode projects, target scaffolds, and CI shell
- `lane/phase1-package-skeletons`
  - owns `Package.swift`, package targets, dependency law scaffolding, and package tests

Do not let multiple threads concurrently own:

- `.xcodeproj`
- `Package.swift`
- signing and entitlements
- CI matrix definitions
