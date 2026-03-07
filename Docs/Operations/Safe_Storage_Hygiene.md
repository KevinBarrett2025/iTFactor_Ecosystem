# Safe Storage Hygiene

Date: 2026-03-07
Status: Active
Scope: Local build, temp, and derived-data cleanup for the ecosystem repo and
its sibling worktrees

## Goal

Keep disposable build artifacts from inflating macOS System Data while avoiding
deletions that could affect working apps, customer assets, or planning records.

## Core Rule

Only remove artifacts that are reproducible from source or generated during
local development.

## Preferred Build Paths

Use repo-local build paths whenever possible so cleanup stays targeted.

CLI rules:

```sh
xcodebuild ... -derivedDataPath "$PWD/.local/DerivedData"
swift build --scratch-path "$PWD/.build"
swift test --scratch-path "$PWD/.build"
```

This keeps most disposable data inside the repo or its worktree instead of
growing global system storage.

## Safe-To-Remove Paths

The following are considered safe cleanup targets:

- `./.local/DerivedData/`
- `./Workspace/STSEcosystemPackages/.build/`
- `./CI/Artifacts/`
- `./CI/Logs/`
- sibling worktree equivalents of those same paths

Global user-library DerivedData is not a default cleanup target. It is opt-in
only and limited to ecosystem-specific directories.

## Never Remove

Do not delete these as part of storage hygiene:

- `Plan_Documents/`
- `Docs/`
- `Fixtures/`
- `GoldenMedia/`
- `Tools/codex_coordination/codex_coordination.sqlite`
- customer media or imported source libraries
- `~/Library/Developer/Xcode/Archives`
- simulator devices, runtimes, or app containers
- iCloud or CloudKit data stores

## User-Library DerivedData Rule

Cleanup under `~/Library/Developer/Xcode/DerivedData` is allowed only when all
of the following are true:

1. the directory matches this ecosystem only
2. no `Xcode` or `xcodebuild` process is active
3. cleanup is explicitly requested with
   `--include-user-derived-data`

This avoids disrupting unrelated apps or active builds.

## Recommended Cadence

- Run `report` at thread start when disk pressure is a concern.
- Run `clean` after a large build session or before handing a lane to another
  thread.
- Use user-library DerivedData cleanup only when repo-local cleanup is not
  enough.

## Command

Use:

```sh
./Tools/storage_hygiene/storage_hygiene.sh report
./Tools/storage_hygiene/storage_hygiene.sh clean
./Tools/storage_hygiene/storage_hygiene.sh clean --include-user-derived-data
```

## Safety Bias

When in doubt, report first and clean second.
