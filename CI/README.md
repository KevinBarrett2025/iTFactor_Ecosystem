# Phase 1 CI Shell

This lane owns the initial build shell for the Phase 1 workspace bootstrap.

Current scope:

- compile the three native project families from `Workspace/iTFactorEcosystem.xcworkspace`
- keep all derived data, logs, and artifacts repo-local
- prove placeholder app and test scaffolds compile before package wiring begins

Current scripts:

- `CI/scripts/build_workspace_shell.sh`: builds `STSCapture`, `STSWatchRemote`, `STSDirector`, and `SmartFillUtility`
- `CI/scripts/build_test_shells.sh`: compiles the `STSCapture` and `STSDirector` test bundles with `build-for-testing`, auto-selecting an available iOS simulator UDID
- `CI/scripts/run_placeholder_tests.sh`: runs the placeholder unit tests only, auto-selecting an available iOS simulator UDID

Package integration is intentionally deferred until `lane/phase1-package-skeletons` freezes the package products in `Workspace/STSEcosystemPackages/Package.swift`.
