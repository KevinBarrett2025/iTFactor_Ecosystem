# iT Factor MacOS Ecosystem

This repository is the implementation root for the next-generation STS ecosystem.

Current state:

- `Plan_Documents/` contains the canonical planning documents already authored.
- `Tools/codex_coordination/` contains the shared SQLite claim system for multiple
  Codex threads.
- `Workspace/`, `Fixtures/`, `GoldenMedia/`, and `CI/` are scaffolded but still
  intentionally empty.

## Working Model

- One repository
- Multiple native app projects in one workspace
- Shared package graph
- Sibling git worktrees for active parallel lanes

## Immediate Phase 1 Lanes

- `gm/phase1-workspace-bootstrap`
- `gm/phase1-package-skeletons`

## Worktree Location

Worktrees should live outside the repo root at:

- `/Users/kevinbarrett/Dev/iT_Factor_MacOS_Ecosystem.worktrees/`

Do not create worktrees inside the repo checkout itself.
