#!/bin/zsh
set -euo pipefail

export STS_SCRIPT_REPO_ROOT="${0:A:h:h:h}"
source "${0:A:h}/lib/ci_common.sh"

sts_ci_bootstrap_paths
sts_ci_require_workspace

export STS_IOS_SIMULATOR_DESTINATION="${STS_IOS_SIMULATOR_DESTINATION:-$(sts_ci_resolve_ios_destination)}"

sts_ci_print_context
echo "iOS Simulator Destination: $STS_IOS_SIMULATOR_DESTINATION"

sts_ci_run_xcodebuild parity_stscapture_unit_test \
  -workspace "$STS_WORKSPACE_PATH" \
  -scheme STSCapture \
  -destination "$STS_IOS_SIMULATOR_DESTINATION" \
  -only-testing:STSCaptureTests \
  test

sts_ci_run_xcodebuild parity_stsdirector_unit_test \
  -workspace "$STS_WORKSPACE_PATH" \
  -scheme STSDirector \
  -destination 'platform=macOS' \
  -only-testing:STSDirectorTests \
  test
