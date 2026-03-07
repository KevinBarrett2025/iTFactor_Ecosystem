#!/bin/zsh

set -euo pipefail

script_dir="${0:A:h}"
repo_root="$(cd "$script_dir/../.." && pwd)"
worktree_root="${repo_root}.worktrees"
user_derived_root="${HOME}/Library/Developer/Xcode/DerivedData"
git_bin="/usr/bin/git"
du_bin="/usr/bin/du"
pgrep_bin="/usr/bin/pgrep"
rm_bin="/bin/rm"

typeset -a candidate_labels
typeset -a candidate_paths
typeset -A seen_paths

print_usage() {
  cat <<'EOF'
Usage:
  storage_hygiene.sh report
  storage_hygiene.sh clean [--include-user-derived-data]

Safe cleanup targets:
  - .local/DerivedData
  - Workspace/STSEcosystemPackages/.build
  - CI/Artifacts
  - CI/Logs
  - matching paths in sibling worktrees

Optional:
  --include-user-derived-data
    Also removes ecosystem-specific directories under
    ~/Library/Developer/Xcode/DerivedData after verifying that Xcode and
    xcodebuild are not running.
EOF
}

add_candidate() {
  local path="${1:?path required}"
  local label="${2:?label required}"

  if [[ -n "${seen_paths[$path]-}" ]]; then
    return
  fi

  seen_paths[$path]=1
  candidate_paths+=("$path")
  candidate_labels+=("$label")
}

collect_repo_local_candidates() {
  add_candidate "$repo_root/.local/DerivedData" "repo derived data"
  add_candidate "$repo_root/Workspace/STSEcosystemPackages/.build" "repo package build cache"
  add_candidate "$repo_root/CI/Artifacts" "repo ci artifacts"
  add_candidate "$repo_root/CI/Logs" "repo ci logs"
}

collect_worktree_candidates() {
  local line
  local worktree_path

  while IFS= read -r line; do
    case "$line" in
      worktree\ *)
        worktree_path="${line#worktree }"
        ;;
      *)
        continue
        ;;
    esac

    add_candidate "$worktree_path/.local/DerivedData" "worktree derived data"
    add_candidate "$worktree_path/Workspace/STSEcosystemPackages/.build" "worktree package build cache"
    add_candidate "$worktree_path/CI/Artifacts" "worktree ci artifacts"
    add_candidate "$worktree_path/CI/Logs" "worktree ci logs"
  done < <("$git_bin" -C "$repo_root" worktree list --porcelain)
}

assert_idle_for_user_derived_cleanup() {
  if "$pgrep_bin" -x Xcode >/dev/null 2>&1 || "$pgrep_bin" -x xcodebuild >/dev/null 2>&1; then
    echo "Refusing user-library DerivedData cleanup while Xcode or xcodebuild is active." >&2
    exit 1
  fi
}

collect_user_derived_candidates() {
  local pattern
  local path

  [[ -d "$user_derived_root" ]] || return

  assert_idle_for_user_derived_cleanup

  for pattern in \
    'iTFactorEcosystem-*' \
    'STSCapture-*' \
    'STSDirector-*' \
    'STSUtilities-*'
  do
    for path in "$user_derived_root"/$pattern; do
      [[ -e "$path" ]] || continue
      add_candidate "$path" "user-library derived data"
    done
  done
}

collect_candidates() {
  local include_user_derived="${1:-0}"

  collect_repo_local_candidates
  collect_worktree_candidates

  if [[ "$include_user_derived" == "1" ]]; then
    collect_user_derived_candidates
  fi
}

report_candidates() {
  local i
  local path
  local label
  local size
  local size_output
  local found=0

  for (( i = 1; i <= ${#candidate_paths[@]}; i++ )); do
    path="${candidate_paths[$i]}"
    label="${candidate_labels[$i]}"

    [[ -e "$path" ]] || continue
    found=1
    size_output="$("$du_bin" -sh "$path" 2>/dev/null || true)"
    size="${size_output%%[[:space:]]*}"
    printf '%-28s %8s  %s\n' "$label" "${size:-n/a}" "$path"
  done

  if [[ "$found" == "0" ]]; then
    echo "No disposable storage candidates found."
  fi
}

clean_candidates() {
  local i
  local path
  local found=0

  for (( i = 1; i <= ${#candidate_paths[@]}; i++ )); do
    path="${candidate_paths[$i]}"

    [[ -e "$path" ]] || continue
    found=1
    "$rm_bin" -rf "$path"
    echo "Removed $path"
  done

  if [[ "$found" == "0" ]]; then
    echo "No disposable storage candidates found."
  fi
}

command="${1:-report}"
include_user_derived=0

shift || true

for arg in "$@"; do
  case "$arg" in
    --include-user-derived-data)
      include_user_derived=1
      ;;
    -h|--help|help)
      print_usage
      exit 0
      ;;
    *)
      echo "Unknown option: $arg" >&2
      print_usage >&2
      exit 1
      ;;
  esac
done

case "$command" in
  report)
    collect_candidates "$include_user_derived"
    report_candidates
    ;;
  clean)
    collect_candidates "$include_user_derived"
    clean_candidates
    ;;
  -h|--help|help)
    print_usage
    ;;
  *)
    echo "Unknown command: $command" >&2
    print_usage >&2
    exit 1
    ;;
esac
