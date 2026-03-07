# Phase 1 CI Hardening

This lane owns deterministic CI entrypoints for the Phase 1 workspace shell.

Primary entrypoints:

- `CI/scripts/run_gate_a.sh`
- `CI/scripts/run_parity.sh`

Supporting helpers:

- `CI/scripts/build_workspace_shell.sh`
- `CI/scripts/build_test_shells.sh`
- `CI/scripts/run_placeholder_tests.sh`
- `CI/scripts/lib/ci_common.sh`

Defaults:

- source root: current checkout
- output root: current checkout
- repo-local `DerivedData`: `.local/DerivedData`
- repo-local Swift scratch path: `.build`
- repo-local logs: `CI/Logs`
- repo-local evidence artifacts: `CI/Artifacts`

Environment overrides:

- `STS_SOURCE_ROOT`: checkout that provides `Workspace/` and `Workspace/STSEcosystemPackages/`
- `STS_OUTPUT_ROOT`: checkout that should receive logs, artifacts, and local caches
- `STS_RUN_ID`: stable evidence prefix; default is `YYYYMMDD_HHMMSS`
- `STS_IOS_SIMULATOR_DESTINATION`: explicit iOS simulator destination for parity

Evidence naming:

- logs: `CI/Logs/<run_id>_<label>.log`
- result bundles: `CI/Artifacts/xcresult/<run_id>_<label>.xcresult`
- summaries: `CI/Artifacts/<run_id>_<gate>_summary.txt`

Examples:

```sh
zsh CI/scripts/run_gate_a.sh
zsh CI/scripts/run_parity.sh
STS_SOURCE_ROOT=/path/to/synced/worktree STS_OUTPUT_ROOT="$PWD" zsh CI/scripts/run_gate_a.sh
STS_SOURCE_ROOT=/path/to/synced/worktree STS_OUTPUT_ROOT="$PWD" zsh CI/scripts/run_parity.sh
```
