#!/bin/zsh

set -euo pipefail

script_dir="${0:A:h}"
script_name="$(basename "$0")"
db_path="${COORD_DB_PATH:-$script_dir/codex_coordination.sqlite}"
schema_path="$script_dir/schema.sql"
default_lease_seconds="${COORD_LEASE_SECONDS:-1800}"
repo_root_default="$(cd "$script_dir/../.." && pwd)"

sql_escape() {
  local value="${1-}"
  value="${value//\'/\'\'}"
  printf "%s" "$value"
}

require_db() {
  if [[ ! -f "$db_path" ]]; then
    echo "Database missing: $db_path" >&2
    echo "Run: $script_name init" >&2
    exit 1
  fi
}

ensure_agent_exists() {
  local thread_id="${1:?thread_id required}"
  local thread_id_sql

  thread_id_sql="$(sql_escape "$thread_id")"

  if [[ -z "$(sqlite3 "$db_path" "SELECT 1 FROM agents WHERE thread_id = '$thread_id_sql' LIMIT 1;")" ]]; then
    echo "Thread is not registered: $thread_id" >&2
    echo "Run: $script_name register THREAD_ID BRANCH WORKTREE_PATH [NOTE]" >&2
    exit 1
  fi
}

ensure_active_claim_exists() {
  local thread_id="${1:?thread_id required}"
  local scope_type="${2:?scope_type required}"
  local scope_key="${3:?scope_key required}"
  local thread_id_sql scope_type_sql scope_key_sql

  thread_id_sql="$(sql_escape "$thread_id")"
  scope_type_sql="$(sql_escape "$scope_type")"
  scope_key_sql="$(sql_escape "$scope_key")"

  if [[ -z "$(sqlite3 "$db_path" \
    "SELECT 1
     FROM claims
     WHERE thread_id = '$thread_id_sql'
       AND scope_type = '$scope_type_sql'
       AND scope_key = '$scope_key_sql'
       AND released_at IS NULL
     LIMIT 1;")" ]]; then
    echo "No active claim found for $thread_id on $scope_type/$scope_key" >&2
    exit 1
  fi
}

print_usage() {
  cat <<'EOF'
Usage:
  coord.sh init
  coord.sh status
  coord.sh stale
  coord.sh events [limit]
  coord.sh note THREAD_ID SCOPE_TYPE SCOPE_KEY MESSAGE
  coord.sh register THREAD_ID BRANCH WORKTREE_PATH [NOTE]
  coord.sh claim THREAD_ID SCOPE_TYPE SCOPE_KEY [NOTE]
  coord.sh heartbeat THREAD_ID [LEASE_SECONDS]
  coord.sh release THREAD_ID SCOPE_TYPE SCOPE_KEY [NOTE]

Scope types:
  phase | lane | task | area | file

Examples:
  coord.sh register codex-a gm/phase1-workspace-bootstrap /Users/kevinbarrett/Dev/iT_Factor_MacOS_Ecosystem "Workspace shell owner"
  coord.sh claim codex-a lane phase1-bootstrap "Owns workspace + CI scaffold"
  coord.sh heartbeat codex-a 1800
  coord.sh release codex-a lane phase1-bootstrap "Handed off cleanly"
EOF
}

init_db() {
  mkdir -p "$script_dir"
  sqlite3 "$db_path" < "$schema_path"
  echo "Initialized $db_path"
}

status() {
  require_db
  echo "== Agents =="
  sqlite3 -cmd ".headers on" -cmd ".mode box" "$db_path" \
    "SELECT thread_id, branch, worktree_path, status, last_heartbeat_at, note FROM agents ORDER BY thread_id;"
  echo
  echo "== Active Claims =="
  sqlite3 -cmd ".headers on" -cmd ".mode box" "$db_path" \
    "SELECT thread_id, scope_type, scope_key, branch, worktree_path, status, lease_expires_at, note FROM active_claims;"
}

stale() {
  require_db
  sqlite3 -cmd ".headers on" -cmd ".mode box" "$db_path" \
    "SELECT thread_id, scope_type, scope_key, branch, worktree_path, lease_expires_at, note FROM stale_claims;"
}

events() {
  require_db
  local limit="${1:-20}"
  sqlite3 -cmd ".headers on" -cmd ".mode box" "$db_path" \
    "SELECT id, created_at, event_type, thread_id, scope_type, scope_key, message
     FROM events
     ORDER BY id DESC
     LIMIT $limit;"
}

note_event() {
  require_db
  local thread_id="${1:?thread_id required}"
  local scope_type="${2:?scope_type required}"
  local scope_key="${3:?scope_key required}"
  local message="${4:?message required}"
  local thread_id_sql scope_type_sql scope_key_sql message_sql

  ensure_agent_exists "$thread_id"

  thread_id_sql="$(sql_escape "$thread_id")"
  scope_type_sql="$(sql_escape "$scope_type")"
  scope_key_sql="$(sql_escape "$scope_key")"
  message_sql="$(sql_escape "$message")"

  sqlite3 "$db_path" <<EOF
BEGIN IMMEDIATE;
INSERT INTO events (event_type, thread_id, scope_type, scope_key, message)
VALUES (
  'note',
  '$thread_id_sql',
  '$scope_type_sql',
  '$scope_key_sql',
  '$message_sql'
);
COMMIT;
EOF

  echo "Noted $scope_type/$scope_key for $thread_id"
}

register_thread() {
  require_db
  local thread_id="${1:?thread_id required}"
  local branch="${2:?branch required}"
  local worktree_path="${3:?worktree_path required}"
  local note="${4-}"
  local thread_id_sql branch_sql worktree_sql note_sql repo_root_sql

  thread_id_sql="$(sql_escape "$thread_id")"
  branch_sql="$(sql_escape "$branch")"
  worktree_sql="$(sql_escape "$worktree_path")"
  note_sql="$(sql_escape "$note")"
  repo_root_sql="$(sql_escape "$repo_root_default")"

  sqlite3 "$db_path" <<EOF
BEGIN IMMEDIATE;
INSERT INTO agents (thread_id, repo_root, branch, worktree_path, status, note, started_at, last_heartbeat_at)
VALUES (
  '$thread_id_sql',
  '$repo_root_sql',
  '$branch_sql',
  '$worktree_sql',
  'active',
  '$note_sql',
  strftime('%Y-%m-%dT%H:%M:%fZ', 'now'),
  strftime('%Y-%m-%dT%H:%M:%fZ', 'now')
)
ON CONFLICT(thread_id) DO UPDATE SET
  repo_root = excluded.repo_root,
  branch = excluded.branch,
  worktree_path = excluded.worktree_path,
  status = 'active',
  note = excluded.note,
  last_heartbeat_at = strftime('%Y-%m-%dT%H:%M:%fZ', 'now');
INSERT INTO events (event_type, thread_id, message)
VALUES (
  'register',
  '$thread_id_sql',
  'branch=$branch_sql worktree=$worktree_sql note=$note_sql'
);
COMMIT;
EOF

  echo "Registered $thread_id"
}

claim_scope() {
  require_db
  local thread_id="${1:?thread_id required}"
  local scope_type="${2:?scope_type required}"
  local scope_key="${3:?scope_key required}"
  local note="${4-}"
  local lease_seconds="${COORD_LEASE_SECONDS:-$default_lease_seconds}"
  local thread_id_sql scope_type_sql scope_key_sql note_sql

  ensure_agent_exists "$thread_id"

  thread_id_sql="$(sql_escape "$thread_id")"
  scope_type_sql="$(sql_escape "$scope_type")"
  scope_key_sql="$(sql_escape "$scope_key")"
  note_sql="$(sql_escape "$note")"

  if ! sqlite3 "$db_path" <<EOF
BEGIN IMMEDIATE;
INSERT INTO claims (
  thread_id,
  scope_type,
  scope_key,
  scope_path,
  branch,
  worktree_path,
  status,
  note,
  claimed_at,
  last_heartbeat_at,
  lease_expires_at
)
SELECT
  a.thread_id,
  '$scope_type_sql',
  '$scope_key_sql',
  '$scope_key_sql',
  a.branch,
  a.worktree_path,
  'claimed',
  '$note_sql',
  strftime('%Y-%m-%dT%H:%M:%fZ', 'now'),
  strftime('%Y-%m-%dT%H:%M:%fZ', 'now'),
  strftime('%Y-%m-%dT%H:%M:%fZ', 'now', '+$lease_seconds seconds')
FROM agents a
WHERE a.thread_id = '$thread_id_sql';
INSERT INTO events (event_type, thread_id, scope_type, scope_key, message)
VALUES (
  'claim',
  '$thread_id_sql',
  '$scope_type_sql',
  '$scope_key_sql',
  '$note_sql'
);
COMMIT;
EOF
  then
    echo "Claim failed for $scope_type/$scope_key" >&2
    echo "Current holder:" >&2
    sqlite3 -cmd ".headers on" -cmd ".mode box" "$db_path" \
      "SELECT thread_id, branch, worktree_path, status, lease_expires_at, note
       FROM active_claims
       WHERE scope_type = '$scope_type_sql' AND scope_key = '$scope_key_sql';" >&2
    exit 1
  fi

  echo "Claimed $scope_type/$scope_key for $thread_id"
}

heartbeat_thread() {
  require_db
  local thread_id="${1:?thread_id required}"
  local lease_seconds="${2:-$default_lease_seconds}"
  local thread_id_sql

  ensure_agent_exists "$thread_id"

  thread_id_sql="$(sql_escape "$thread_id")"

  sqlite3 "$db_path" <<EOF
BEGIN IMMEDIATE;
UPDATE agents
SET last_heartbeat_at = strftime('%Y-%m-%dT%H:%M:%fZ', 'now')
WHERE thread_id = '$thread_id_sql';
UPDATE claims
SET last_heartbeat_at = strftime('%Y-%m-%dT%H:%M:%fZ', 'now'),
    lease_expires_at = strftime('%Y-%m-%dT%H:%M:%fZ', 'now', '+$lease_seconds seconds'),
    status = CASE
      WHEN status = 'claimed' THEN 'in_progress'
      ELSE status
    END
WHERE thread_id = '$thread_id_sql'
  AND released_at IS NULL;
INSERT INTO events (event_type, thread_id, message)
VALUES (
  'heartbeat',
  '$thread_id_sql',
  'lease_seconds=$lease_seconds'
);
COMMIT;
EOF

  echo "Heartbeat updated for $thread_id"
}

release_scope() {
  require_db
  local thread_id="${1:?thread_id required}"
  local scope_type="${2:?scope_type required}"
  local scope_key="${3:?scope_key required}"
  local note="${4-}"
  local thread_id_sql scope_type_sql scope_key_sql note_sql

  ensure_active_claim_exists "$thread_id" "$scope_type" "$scope_key"

  thread_id_sql="$(sql_escape "$thread_id")"
  scope_type_sql="$(sql_escape "$scope_type")"
  scope_key_sql="$(sql_escape "$scope_key")"
  note_sql="$(sql_escape "$note")"

  sqlite3 "$db_path" <<EOF
BEGIN IMMEDIATE;
UPDATE claims
SET status = 'released',
    note = CASE
      WHEN '$note_sql' = '' THEN note
      ELSE '$note_sql'
    END,
    last_heartbeat_at = strftime('%Y-%m-%dT%H:%M:%fZ', 'now'),
    released_at = strftime('%Y-%m-%dT%H:%M:%fZ', 'now')
WHERE thread_id = '$thread_id_sql'
  AND scope_type = '$scope_type_sql'
  AND scope_key = '$scope_key_sql'
  AND released_at IS NULL;
INSERT INTO events (event_type, thread_id, scope_type, scope_key, message)
VALUES (
  'release',
  '$thread_id_sql',
  '$scope_type_sql',
  '$scope_key_sql',
  '$note_sql'
);
COMMIT;
EOF

  echo "Released $scope_type/$scope_key for $thread_id"
}

command="${1-}"

case "$command" in
  init)
    init_db
    ;;
  status)
    status
    ;;
  stale)
    stale
    ;;
  events)
    shift || true
    events "${1-20}"
    ;;
  note)
    shift
    note_event "$@"
    ;;
  register)
    shift
    register_thread "$@"
    ;;
  claim)
    shift
    claim_scope "$@"
    ;;
  heartbeat)
    shift
    heartbeat_thread "$@"
    ;;
  release)
    shift
    release_scope "$@"
    ;;
  ""|-h|--help|help)
    print_usage
    ;;
  *)
    echo "Unknown command: $command" >&2
    print_usage >&2
    exit 1
    ;;
esac
