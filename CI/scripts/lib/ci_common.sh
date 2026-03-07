#!/bin/zsh
set -euo pipefail

: "${STS_SCRIPT_REPO_ROOT:?STS_SCRIPT_REPO_ROOT must be set by the caller}"

export STS_SOURCE_ROOT="${STS_SOURCE_ROOT:-$STS_SCRIPT_REPO_ROOT}"
export STS_OUTPUT_ROOT="${STS_OUTPUT_ROOT:-$STS_SCRIPT_REPO_ROOT}"
export STS_RUN_ID="${STS_RUN_ID:-$(date +%Y%m%d_%H%M%S)}"

export STS_WORKSPACE_PATH="${STS_SOURCE_ROOT}/Workspace/iTFactorEcosystem.xcworkspace"
export STS_PACKAGE_PATH="${STS_SOURCE_ROOT}/Workspace/STSEcosystemPackages"
export STS_LOGS_PATH="${STS_OUTPUT_ROOT}/CI/Logs"
export STS_ARTIFACTS_PATH="${STS_OUTPUT_ROOT}/CI/Artifacts"
export STS_RESULT_BUNDLES_PATH="${STS_ARTIFACTS_PATH}/xcresult"
export STS_DERIVED_DATA_PATH="${STS_OUTPUT_ROOT}/.local/DerivedData"
export STS_SWIFT_SCRATCH_PATH="${STS_OUTPUT_ROOT}/.build"
export STS_LOCAL_HOME_PATH="${STS_OUTPUT_ROOT}/.local/home"
export STS_XDG_CACHE_PATH="${STS_OUTPUT_ROOT}/.local/xdg-cache"
export STS_CLANG_MODULE_CACHE_PATH="${STS_OUTPUT_ROOT}/.local/clang-module-cache"
export STS_SOURCE_PACKAGES_PATH="${STS_OUTPUT_ROOT}/.local/SourcePackages"

sts_ci_bootstrap_paths() {
  mkdir -p \
    "$STS_LOGS_PATH" \
    "$STS_ARTIFACTS_PATH" \
    "$STS_RESULT_BUNDLES_PATH" \
    "$STS_DERIVED_DATA_PATH" \
    "$STS_SWIFT_SCRATCH_PATH" \
    "$STS_LOCAL_HOME_PATH" \
    "$STS_LOCAL_HOME_PATH/Library/Caches" \
    "$STS_XDG_CACHE_PATH" \
    "$STS_CLANG_MODULE_CACHE_PATH" \
    "$STS_SOURCE_PACKAGES_PATH"
}

sts_ci_log_path() {
  printf '%s/%s_%s.log\n' "$STS_LOGS_PATH" "$STS_RUN_ID" "$1"
}

sts_ci_result_bundle_path() {
  printf '%s/%s_%s.xcresult\n' "$STS_RESULT_BUNDLES_PATH" "$STS_RUN_ID" "$1"
}

sts_ci_summary_path() {
  printf '%s/%s_%s_summary.txt\n' "$STS_ARTIFACTS_PATH" "$STS_RUN_ID" "$1"
}

sts_ci_require_workspace() {
  if [[ ! -f "${STS_WORKSPACE_PATH}/contents.xcworkspacedata" ]]; then
    echo "Missing workspace contents at ${STS_WORKSPACE_PATH}/contents.xcworkspacedata" >&2
    return 1
  fi
}

sts_ci_require_package() {
  if [[ ! -f "${STS_PACKAGE_PATH}/Package.swift" ]]; then
    echo "Missing package manifest at ${STS_PACKAGE_PATH}/Package.swift" >&2
    return 1
  fi
}

sts_ci_print_context() {
  echo "Run ID: $STS_RUN_ID"
  echo "Source Root: $STS_SOURCE_ROOT"
  echo "Output Root: $STS_OUTPUT_ROOT"
  echo "Workspace: $STS_WORKSPACE_PATH"
  echo "Package Path: $STS_PACKAGE_PATH"
  echo "DerivedData: $STS_DERIVED_DATA_PATH"
  echo "Swift Scratch: $STS_SWIFT_SCRATCH_PATH"
}

sts_ci_resolve_ios_destination() {
  local available_devices preferred_name line udid
  local -a preferred_names=(
    "iPhone 17"
    "iPhone Air"
    "iPhone 16e"
    "iPhone 16"
    "iPhone 16 Pro"
    "iPhone 16 Pro Max"
    "iPhone SE (3rd generation)"
    "iPad (A16)"
  )

  available_devices="$(xcrun simctl list devices available)"

  for preferred_name in "${preferred_names[@]}"; do
    while IFS= read -r line; do
      [[ "$line" == *"$preferred_name ("* ]] || continue

      udid="$(printf '%s\n' "$line" | sed -nE 's/^.*\(([0-9A-F-]+)\).*$/\1/p')"
      if [[ -n "$udid" ]]; then
        echo "platform=iOS Simulator,id=$udid"
        return 0
      fi
    done <<< "$available_devices"
  done

  echo "Unable to resolve an available iOS simulator destination" >&2
  return 1
}

sts_ci_run_xcodebuild() {
  local label="$1"
  shift

  local log_path result_bundle_path
  log_path="$(sts_ci_log_path "$label")"
  result_bundle_path="$(sts_ci_result_bundle_path "$label")"

  echo "==> $label"
  echo "    log: $log_path"
  echo "    xcresult: $result_bundle_path"

  env \
    HOME="$STS_LOCAL_HOME_PATH" \
    XDG_CACHE_HOME="$STS_XDG_CACHE_PATH" \
    CLANG_MODULE_CACHE_PATH="$STS_CLANG_MODULE_CACHE_PATH" \
    xcodebuild "$@" \
      -derivedDataPath "$STS_DERIVED_DATA_PATH" \
      -clonedSourcePackagesDirPath "$STS_SOURCE_PACKAGES_PATH" \
      -resultBundlePath "$result_bundle_path" \
      CODE_SIGNING_ALLOWED=NO \
      COMPILER_INDEX_STORE_ENABLE=NO | tee "$log_path"
}

sts_ci_run_swift() {
  local label="$1"
  shift

  local log_path
  log_path="$(sts_ci_log_path "$label")"

  echo "==> $label"
  echo "    log: $log_path"

  env \
    HOME="$STS_LOCAL_HOME_PATH" \
    XDG_CACHE_HOME="$STS_XDG_CACHE_PATH" \
    CLANG_MODULE_CACHE_PATH="$STS_CLANG_MODULE_CACHE_PATH" \
    swift "$@" 2>&1 | tee "$log_path"
}
