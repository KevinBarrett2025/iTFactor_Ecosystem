#!/bin/zsh
set -euo pipefail

repo_root="${0:A:h:h:h}"
workspace_path="$repo_root/Workspace/iTFactorEcosystem.xcworkspace"
derived_data_path="$repo_root/.local/DerivedData"
logs_path="$repo_root/CI/Logs"
artifacts_path="$repo_root/CI/Artifacts"
timestamp="$(date +%Y%m%d_%H%M%S)"

mkdir -p "$derived_data_path" "$logs_path" "$artifacts_path"

run_build() {
  local label="$1"
  shift
  local log_path="$logs_path/${timestamp}_${label}.log"
  echo "==> $label"
  xcodebuild "$@"     -derivedDataPath "$derived_data_path"     CODE_SIGNING_ALLOWED=NO | tee "$log_path"
}

run_build stscapture   -workspace "$workspace_path"   -scheme STSCapture   -destination 'generic/platform=iOS Simulator'   build

run_build stswatchremote   -workspace "$workspace_path"   -scheme STSWatchRemote   -destination 'generic/platform=watchOS Simulator'   build

run_build stsdirector   -workspace "$workspace_path"   -scheme STSDirector   -destination 'platform=macOS'   build

run_build smartfillutility   -workspace "$workspace_path"   -scheme SmartFillUtility   -destination 'generic/platform=iOS Simulator'   build
