#!/bin/zsh
set -euo pipefail

export STS_SCRIPT_REPO_ROOT="${0:A:h:h:h}"
source "${0:A:h}/lib/ci_common.sh"

sts_ci_bootstrap_paths
sts_ci_require_workspace
sts_ci_require_package

sts_ci_print_context

sts_ci_run_swift gate_a_packages_build \
  build \
  --disable-sandbox \
  --package-path "$STS_PACKAGE_PATH" \
  --scratch-path "$STS_SWIFT_SCRATCH_PATH"

zsh "${0:A:h}/build_workspace_shell.sh"

summary_path="$(sts_ci_summary_path gate_a)"

cat > "$summary_path" <<EOF
Run ID: $STS_RUN_ID
Source Root: $STS_SOURCE_ROOT
Output Root: $STS_OUTPUT_ROOT
Workspace: $STS_WORKSPACE_PATH
Package Path: $STS_PACKAGE_PATH
DerivedData: $STS_DERIVED_DATA_PATH
Swift Scratch: $STS_SWIFT_SCRATCH_PATH
Logs:
- $(sts_ci_log_path gate_a_packages_build)
- $(sts_ci_log_path gate_a_stscapture_build)
- $(sts_ci_log_path gate_a_stswatchremote_build)
- $(sts_ci_log_path gate_a_stsdirector_build)
- $(sts_ci_log_path gate_a_smartfillutility_build)
Result Bundles:
- $(sts_ci_result_bundle_path gate_a_stscapture_build)
- $(sts_ci_result_bundle_path gate_a_stswatchremote_build)
- $(sts_ci_result_bundle_path gate_a_stsdirector_build)
- $(sts_ci_result_bundle_path gate_a_smartfillutility_build)
EOF

echo "Gate A summary: $summary_path"
