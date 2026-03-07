# Phase 1 Lane Ownership

Date: 2026-03-07
Status: Active
Scope: Initial multi-thread bootstrap for `iT_Factor_MacOS_Ecosystem`

This document defines the exact ownership split for the planner authority and
the first builder worktrees.

## Purpose

The goal is simple:

- parallelize Phase 1 safely
- keep `Package.swift` out of project-shell edits
- keep `.xcodeproj` out of package-skeleton edits
- reduce merge pressure on the first week of implementation

Use `Docs/Operations/Phase_1_Builder_Execution_Contract.md` as the operational
contract for scaffold names, package names, signing boundaries, and the first
integration sequence.

## Active Lanes

### `lane/planning-authority`

Branch / checkout:

- `main`

Worktree:

- `/Users/kevinbarrett/Dev/iT_Factor_MacOS_Ecosystem`

Must claim:

- `lane/planning-authority`

Owns these paths:

- `Plan_Documents/**`
- `Docs/Operations/**`
- `Docs/Recovery/**`
- `AGENTS.md`
- `README.md`
- `Tools/codex_coordination/**`
- `Tools/storage_hygiene/**`

May create:

- additional planning docs
- planning revisions and clarifications
- integration protocol updates
- storage and workflow policy docs

Must not edit:

- `Workspace/*.xcodeproj/**`
- `Workspace/*.xcworkspace/**`
- `Workspace/STSEcosystemPackages/**`
- implementation source files owned by active builder lanes

Expected handoff outputs:

- canonical planning updates
- clarified implementation decisions
- documented answers for builder blockers
- integration instructions for future builders

### `lane/phase1-bootstrap`

Branch:

- `gm/phase1-workspace-bootstrap`

Worktree:

- `/Users/kevinbarrett/Dev/iT_Factor_MacOS_Ecosystem.worktrees/phase1-workspace-bootstrap`

Must claim:

- `lane/phase1-bootstrap`

Owns these paths:

- `Workspace/iTFactorEcosystem.xcworkspace/**`
- `Workspace/STSCapture.xcodeproj/**`
- `Workspace/STSDirector.xcodeproj/**`
- `Workspace/STSUtilities.xcodeproj/**`
- `Workspace/STSCapture/**`
- `Workspace/STSDirector/**`
- `Workspace/STSUtilities/**`
- `CI/**`

May create:

- placeholder app targets
- placeholder test targets
- placeholder schemes
- baseline CI shell files
- project-local placeholder source roots
- project-local `Info.plist` files and asset catalogs

Must not edit:

- `Workspace/STSEcosystemPackages/**`
- `Tools/codex_coordination/**`
- `Tools/storage_hygiene/**`
- `Docs/Operations/**`
- `Docs/Recovery/CODEX_THREAD_CONTINUITY.md`

Expected handoff outputs:

- buildable workspace shell
- empty native app projects
- placeholder target/test structure
- CI shell ready for package lane integration

### `lane/phase1-package-skeletons`

Branch:

- `gm/phase1-package-skeletons`

Worktree:

- `/Users/kevinbarrett/Dev/iT_Factor_MacOS_Ecosystem.worktrees/phase1-package-skeletons`

Must claim:

- `lane/phase1-package-skeletons`

Owns these paths:

- `Workspace/STSEcosystemPackages/Package.swift`
- `Workspace/STSEcosystemPackages/Sources/**`
- `Workspace/STSEcosystemPackages/Tests/**`
- `Workspace/STSEcosystemPackages/Plugins/**`
- `Workspace/STSEcosystemPackages/README.md`

May create:

- package targets
- empty package test targets
- dependency-layer scaffolding
- package-level docs needed for integration

Must not edit:

- `Workspace/*.xcodeproj/**`
- `Workspace/*.xcworkspace/**`
- `CI/**`
- `Tools/codex_coordination/**`
- `Tools/storage_hygiene/**`
- `Docs/Operations/**`
- `Docs/Recovery/CODEX_THREAD_CONTINUITY.md`

Expected handoff outputs:

- package graph skeleton
- empty target/test directories
- dependency law reflected in `Package.swift`
- package names stable enough for project wiring

## Reserved Integration Paths

These files are integration-owned until a later explicit handoff:

- `AGENTS.md`
- `README.md`
- `Docs/Recovery/CODEX_THREAD_CONTINUITY.md`
- `Docs/Operations/**`
- `Tools/codex_coordination/**`
- `Tools/storage_hygiene/**`

If either lane needs one of these paths changed, stop and coordinate first.

## Planner/Builder Escalation Rule

When a builder hits a gap or ambiguity:

1. keep the current lane claim
2. post a note event with a stable task key
3. stop on the blocked decision
4. planner updates the relevant docs on `main`
5. planner commits the planning resolution on `main`
6. planner posts a matching note event with the same task key, the resolution
   path, and the planner commit SHA
7. builder syncs that planner commit into the lane branch before resuming
8. builder posts a short synced or resumed note with the same task key

Example:

```sh
./Tools/codex_coordination/coord.sh note codex-builder task plan-gap-signing "Need placeholder signing strategy for initial shell targets"
./Tools/codex_coordination/coord.sh note codex-planner task plan-gap-signing "Resolved in Docs/Operations/... at <planner-sha>; ready for builder sync"
```

Temporary same-machine reads of the planner checkout are allowed only as a
short-lived fallback while a resolution commit is pending. They are not the
durable handoff path.

## Reserved Future Lane

Not active yet:

- `lane/phase1-signing-config`

Reserved future paths:

- `Workspace/Config/**`
- `Workspace/Entitlements/**`
- `Workspace/Signing/**`

Do not create or populate these paths during the first two lanes unless the
integration owner explicitly opens that lane.

## Cross-Lane Integration Rules

1. `Package.swift` changes happen only in `lane/phase1-package-skeletons`.
2. `.xcodeproj` and `.xcworkspace` changes happen only in `lane/phase1-bootstrap`.
3. If package names or target names change, the package lane records the final
   names before the bootstrap lane wires them into Xcode.
4. If a lane needs a file from the other lane, the owner must release or hand
   off that scope before cross-editing begins.

## First Concrete File Split

Bootstrap lane starts first on:

- `Workspace/iTFactorEcosystem.xcworkspace/contents.xcworkspacedata`
- `Workspace/STSCapture.xcodeproj/project.pbxproj`
- `Workspace/STSDirector.xcodeproj/project.pbxproj`
- `Workspace/STSUtilities.xcodeproj/project.pbxproj`
- `CI/README.md`

Package lane starts first on:

- `Workspace/STSEcosystemPackages/Package.swift`
- `Workspace/STSEcosystemPackages/Sources/STSDomain/.gitkeep`
- `Workspace/STSEcosystemPackages/Sources/STSPersistence/.gitkeep`
- `Workspace/STSEcosystemPackages/Sources/STSSecurity/.gitkeep`
- `Workspace/STSEcosystemPackages/Sources/STSCloud/.gitkeep`
- `Workspace/STSEcosystemPackages/Sources/STSScriptCore/.gitkeep`
- `Workspace/STSEcosystemPackages/Sources/STSRealtime/.gitkeep`
- `Workspace/STSEcosystemPackages/Sources/STSMediaGraph/.gitkeep`
- `Workspace/STSEcosystemPackages/Sources/STSRenderCore/.gitkeep`
- `Workspace/STSEcosystemPackages/Sources/STSSmartFillCore/.gitkeep`
- `Workspace/STSEcosystemPackages/Sources/STSAudioCore/.gitkeep`
- `Workspace/STSEcosystemPackages/Sources/STSVisionCore/.gitkeep`
- `Workspace/STSEcosystemPackages/Sources/STSPlatformAdapters/.gitkeep`
- `Workspace/STSEcosystemPackages/Sources/STSUIFoundation/.gitkeep`
- `Workspace/STSEcosystemPackages/Tests/.gitkeep`

This split is intentionally narrow. Expand only after the first integration
point is stable.
