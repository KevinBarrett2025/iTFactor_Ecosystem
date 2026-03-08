# Phase 1 Lane Ownership

Date: 2026-03-07
Status: Active
Scope: Initial multi-thread bootstrap, the completed Phase 2 package on-ramp,
and the first Phase 3 app-shell split for `iT_Factor_MacOS_Ecosystem`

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

### Current Phase 1 Status

- `lane/phase1-package-skeletons`: stable integration point complete at
  `a7559e1a97aa7062ad5af49de81f175e42c83dce`; lane released
- `lane/phase1-bootstrap`: stable integration point complete at
  `e4e6dea172f1aac1dccbe1387414061926e46671`; lane released
- `lane/phase1-signing-config`: complete at
  `6c0ad530d80615d200a3a2f87d8d87d85b822d5a`; lane released
- `lane/phase1-ci-hardening`: complete at
  `395a28e7fe87ea5602020e425bcc8d660e940859`; lane released
- `lane/phase2-domain-identity-core`: complete at
  `69b2fa79491463f2df158f89e855777ca4dd3326`; lane released
- `lane/phase2-domain-contract-tests`: complete at
  `d8ea491448dd31a3f385175feda070e95605146c`; lane released
- `lane/phase2-security-trust-core`: complete at
  `761242da9bd02ee4e145fd25b497cb2d1cb36cad`; lane released
- `lane/phase2-security-trust-tests`: complete at
  `8533f9523f1fb5f2702b6cc98b6cb514f5f33cb0`; lane released
- `lane/phase2-persistence-contracts`: complete at `81e7e57`; lane released
- `lane/phase2-persistence-contract-tests`: complete at
  `d9cf6c7`; lane released
- `lane/phase2-scriptcore-contracts`: complete at `9193215`; lane released
- `lane/phase2-scriptcore-contract-tests`: complete at `105e40d`; lane
  released
- `lane/planning-documents`: opened for the dedicated Planner thread so
  breadcrumb-driven product planning can continue without blocking Architect
  execution-canon work
- `lane/phase2-cloud-contracts`: complete at `ad9d14c`; lane released
- `lane/phase2-cloud-contract-tests`: complete at `32ed1a5`; lane released
- `lane/phase2-realtime-contracts`: complete at `5db132e`; lane released
- `lane/phase2-media-graph-contracts`: complete at `3c195e4`; lane released
- `lane/phase2-media-graph-contract-tests`: complete at
  `37bef71bd4131e06b7d524caa039e9aec194e818`; lane released
- `lane/phase2-render-core-contracts`: complete at
  `1f072a30e0abb1db9a900f4fb951dcd64dce4297`; lane released
- `lane/phase2-render-core-contract-tests`: complete at
  `c3185f29a71a51bd1704c383f89e6c1695f2b1d2`; lane released
- `lane/phase2-smartfill-core-contracts`: complete at
  `0f03047`; lane released
- `lane/phase2-smartfill-core-contract-tests`: complete at
  `b7c3ab1c7d136f34b55ed0539666cfa40204e40b`; lane released
- `lane/phase2-audio-core-contracts`: complete at
  `3164065919ea81fd5a96d79a3ff2e709e4c518f9`; lane released
- `lane/phase2-audio-core-contract-tests`: complete at
  `d772893dff27e701e440deb7dca3883f1d2867d9`; lane released
- `lane/phase2-vision-core-contracts`: complete at `1ea44fe`; lane released
- `lane/phase2-vision-core-contract-tests`: complete at
  `f961407c27320e7fc7d6de32d3865306ecdf9fc7`; lane released
- `lane/phase2-platform-adapters-contracts`: complete at `9fe1041`; lane
  released
- `lane/phase2-platform-adapters-contract-tests`: complete at `4e02fbc`; lane
  released
- `lane/phase2-ui-foundation-contracts`: complete at
  `7f059b32303f52c7fa2ba6a72411343c1c67c8f5`; lane released
- `lane/phase2-ui-foundation-contract-tests`: complete at
  `aefc228ac56c7847c595e48577eac0a2bd53cbbb`; lane released
- `lane/phase3-capture-shell-foundation`: opened as the current Contractor
  follow-on lane on top of the committed workspace-bootstrap shell baseline
  `e4e6dea172f1aac1dccbe1387414061926e46671` and the completed Phase 2 package
  source chain through `9fe1041` and `7f059b3`
- `lane/phase3-director-shell-foundation`: opened as the current Apprentice
  follow-on lane on the same post-package shell base
- `lane/phase3-utilities-shell-foundation`: prepublished as the next idle-safe
  first-free-builder lane after either active shell lane releases
- `lane/phase3-capture-session-shell`: prepublished future Capture-project
  follow-on after the committed capture shell-foundation baseline exists
- `lane/phase3-director-live-workspace-shell`: prepublished future
  Director-project follow-on after the committed director shell-foundation
  baseline exists
- `lane/phase3-utilities-ingest-shell`: prepublished future utilities-project
  follow-on after the committed utilities shell-foundation baseline exists
- Phase 1 foundation and the first three Phase 2 contract surfaces are
  complete; scriptcore source and test passes have landed; cloud source is now
  complete; cloud tests are now complete; realtime source is now complete;
  media-graph source and tests are now complete; render-core source is now
  complete; SmartFill source is now complete; Vision source is now complete;
  the audio fallback source and test lanes are now complete; platform-adapters
  source and tests are now complete; UIFoundation source and tests are now
  complete; and the active non-overlapping builder lanes have now moved into
  Phase 3 Capture and Director shell foundation with Utilities prepublished as
  the next free-builder follow-on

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

1. the main builder, now referred to as the `Contractor`, claims
   `lane/phase3-capture-shell-foundation`
2. the parallel helper builder, now referred to as the `Apprentice`, claims
   `lane/phase3-director-shell-foundation`
3. both lanes poll coordination and post blocker notes with stable task keys
4. the first free builder claims `lane/phase3-utilities-shell-foundation`
   after either active shell lane releases, as long as the lane is still
   unclaimed

The current Contractor lane sequence is:

- `lane/phase3-capture-shell-foundation`
- `lane/phase3-utilities-shell-foundation` if Apprentice still owns Director
  when Capture releases and no narrower follow-on canon is published yet
- `lane/phase3-capture-session-shell` after the committed capture
  shell-foundation baseline exists and Utilities is not the higher-priority
  free-builder lane
- future Capture-specific or shared-shell follow-ons as Architect publishes
  them

The current Apprentice lane sequence is:

- `lane/phase3-director-shell-foundation`
- `lane/phase3-utilities-shell-foundation` if Contractor still owns Capture
  when Director releases and no narrower follow-on canon is published yet
- `lane/phase3-director-live-workspace-shell` after the committed Director
  shell-foundation baseline exists and Utilities is not the higher-priority
  free-builder lane
- future Director, Editor, or admin-shell follow-ons as Architect publishes
  them

If the `Apprentice` would otherwise sit idle because a test lane is blocked or
already completed before the next matching test handoff exists, Architect may
redirect the `Apprentice` to:

- the next published non-overlapping test or source lane that does not touch
  the Contractor's active package surface

Use `Docs/Operations/Phase_2_Platform_Adapters_Contracts_Execution_Contract.md`
as the canonical completed platform-adapters source and test handoff.
Use `Docs/Operations/Phase_2_UI_Foundation_Contracts_Execution_Contract.md` as
the canonical completed UIFoundation source and test handoff.
Use `Docs/Operations/Phase_3_Capture_Shell_Foundation_Execution_Contract.md` as
the canonical current Contractor lane contract.
Use `Docs/Operations/Phase_3_Director_Shell_Foundation_Execution_Contract.md`
as the canonical current Apprentice lane contract.
Use `Docs/Operations/Phase_3_Utilities_Shell_Foundation_Execution_Contract.md`
as the canonical next free-builder follow-on contract.
Use `Docs/Operations/Phase_3_Capture_Session_Mode_Shell_Execution_Contract.md`
as the canonical reserved Capture follow-on contract.
Use `Docs/Operations/Phase_3_Director_Live_Workspace_Shell_Execution_Contract.md`
as the canonical reserved Director follow-on contract.
Use `Docs/Operations/Phase_3_Utilities_Ingest_Shell_Execution_Contract.md`
as the canonical reserved Utilities follow-on contract.

Important rule:

- the Apprentice lane exists specifically to avoid overlap with the
  Contractor's project files, `.xcworkspace`, package sources, and
  Architect-owned docs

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
