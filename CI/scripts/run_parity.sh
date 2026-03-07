#!/bin/zsh
set -euo pipefail

export STS_SCRIPT_REPO_ROOT="${0:A:h:h:h}"
source "${0:A:h}/lib/ci_common.sh"

sts_ci_bootstrap_paths
sts_ci_require_workspace
sts_ci_require_package

export STS_IOS_SIMULATOR_DESTINATION="${STS_IOS_SIMULATOR_DESTINATION:-$(sts_ci_resolve_ios_destination)}"

sts_ci_print_context
echo "iOS Simulator Destination: $STS_IOS_SIMULATOR_DESTINATION"

sts_ci_run_swift parity_packages_test \
  test \
  --disable-sandbox \
  --package-path "$STS_PACKAGE_PATH" \
  --scratch-path "$STS_SWIFT_SCRATCH_PATH"

zsh "${0:A:h}/build_test_shells.sh"
zsh "${0:A:h}/run_placeholder_tests.sh"

summary_path="$(sts_ci_summary_path parity)"

cat > "$summary_path" <<EOF
Run ID: $STS_RUN_ID
Source Root: $STS_SOURCE_ROOT
Output Root: $STS_OUTPUT_ROOT
Workspace: $STS_WORKSPACE_PATH
Package Path: $STS_PACKAGE_PATH
DerivedData: $STS_DERIVED_DATA_PATH
Swift Scratch: $STS_SWIFT_SCRATCH_PATH
iOS Simulator Destination: $STS_IOS_SIMULATOR_DESTINATION
Logs:
- $(sts_ci_log_path parity_packages_test)
- $(sts_ci_log_path parity_stscapture_build_for_testing)
- $(sts_ci_log_path parity_stsdirector_build_for_testing)
- $(sts_ci_log_path parity_stscapture_unit_test)
- $(sts_ci_log_path parity_stsdirector_unit_test)
Result Bundles:
- $(sts_ci_result_bundle_path parity_stscapture_build_for_testing)
- $(sts_ci_result_bundle_path parity_stsdirector_build_for_testing)
- $(sts_ci_result_bundle_path parity_stscapture_unit_test)
- $(sts_ci_result_bundle_path parity_stsdirector_unit_test)
EOF

echo "Parity summary: $summary_path"
