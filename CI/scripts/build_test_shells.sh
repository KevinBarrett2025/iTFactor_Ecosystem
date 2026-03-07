#!/bin/zsh
set -euo pipefail

repo_root="${0:A:h:h:h}"
workspace_path="$repo_root/Workspace/iTFactorEcosystem.xcworkspace"
derived_data_path="$repo_root/.local/DerivedData"
logs_path="$repo_root/CI/Logs"
timestamp="$(date +%Y%m%d_%H%M%S)"

mkdir -p "$derived_data_path" "$logs_path"

resolve_ios_destination() {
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

run_build_for_testing() {
  local label="$1"
  shift
  local log_path="$logs_path/${timestamp}_${label}.log"
  echo "==> $label"
  xcodebuild "$@"     -derivedDataPath "$derived_data_path"     CODE_SIGNING_ALLOWED=NO | tee "$log_path"
}

ios_destination="${STS_IOS_SIMULATOR_DESTINATION:-$(resolve_ios_destination)}"
echo "Resolved iOS simulator destination: $ios_destination"

run_build_for_testing stscapture_tests   -workspace "$workspace_path"   -scheme STSCapture   -destination "$ios_destination"   build-for-testing

run_build_for_testing stsdirector_tests   -workspace "$workspace_path"   -scheme STSDirector   -destination 'platform=macOS'   build-for-testing
