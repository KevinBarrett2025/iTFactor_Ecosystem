#!/bin/zsh
set -euo pipefail

export STS_SCRIPT_REPO_ROOT="${0:A:h:h:h}"
source "${0:A:h}/lib/ci_common.sh"

sts_ci_bootstrap_paths
sts_ci_require_workspace

sts_ci_print_context

sts_ci_run_xcodebuild gate_a_stscapture_build \
  -workspace "$STS_WORKSPACE_PATH" \
  -scheme STSCapture \
  -destination 'generic/platform=iOS Simulator' \
  build

sts_ci_run_xcodebuild gate_a_stswatchremote_build \
  -workspace "$STS_WORKSPACE_PATH" \
  -scheme STSWatchRemote \
  -destination 'generic/platform=watchOS Simulator' \
  build

sts_ci_run_xcodebuild gate_a_stsdirector_build \
  -workspace "$STS_WORKSPACE_PATH" \
  -scheme STSDirector \
  -destination 'platform=macOS' \
  build

sts_ci_run_xcodebuild gate_a_smartfillutility_build \
  -workspace "$STS_WORKSPACE_PATH" \
  -scheme SmartFillUtility \
  -destination 'generic/platform=iOS Simulator' \
  build
