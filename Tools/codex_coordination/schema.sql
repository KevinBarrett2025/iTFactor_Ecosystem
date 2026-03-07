PRAGMA journal_mode = WAL;
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS agents (
    thread_id TEXT PRIMARY KEY,
    repo_root TEXT NOT NULL,
    branch TEXT,
    worktree_path TEXT,
    status TEXT NOT NULL DEFAULT 'active'
        CHECK (status IN ('active', 'paused', 'done')),
    note TEXT,
    started_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now')),
    last_heartbeat_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now'))
);

CREATE TABLE IF NOT EXISTS claims (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    thread_id TEXT NOT NULL REFERENCES agents(thread_id) ON DELETE CASCADE,
    scope_type TEXT NOT NULL
        CHECK (scope_type IN ('phase', 'lane', 'task', 'area', 'file')),
    scope_key TEXT NOT NULL,
    scope_path TEXT,
    branch TEXT,
    worktree_path TEXT,
    status TEXT NOT NULL DEFAULT 'claimed'
        CHECK (status IN ('claimed', 'in_progress', 'handoff', 'released')),
    note TEXT,
    claimed_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now')),
    last_heartbeat_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now')),
    lease_expires_at TEXT NOT NULL,
    released_at TEXT
);

CREATE UNIQUE INDEX IF NOT EXISTS idx_claims_active_scope
    ON claims(scope_type, scope_key)
    WHERE released_at IS NULL;

CREATE INDEX IF NOT EXISTS idx_claims_owner_active
    ON claims(thread_id, released_at);

CREATE INDEX IF NOT EXISTS idx_claims_lease
    ON claims(lease_expires_at)
    WHERE released_at IS NULL;

CREATE TABLE IF NOT EXISTS events (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    event_type TEXT NOT NULL
        CHECK (event_type IN ('register', 'claim', 'heartbeat', 'release', 'note')),
    thread_id TEXT,
    scope_type TEXT,
    scope_key TEXT,
    message TEXT,
    created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ', 'now'))
);

CREATE VIEW IF NOT EXISTS active_claims AS
SELECT
    c.id,
    c.thread_id,
    c.scope_type,
    c.scope_key,
    c.scope_path,
    c.branch,
    c.worktree_path,
    c.status,
    c.note,
    c.claimed_at,
    c.last_heartbeat_at,
    c.lease_expires_at
FROM claims c
WHERE c.released_at IS NULL
ORDER BY c.scope_type, c.scope_key;

CREATE VIEW IF NOT EXISTS stale_claims AS
SELECT
    c.id,
    c.thread_id,
    c.scope_type,
    c.scope_key,
    c.scope_path,
    c.branch,
    c.worktree_path,
    c.status,
    c.note,
    c.claimed_at,
    c.last_heartbeat_at,
    c.lease_expires_at
FROM claims c
WHERE c.released_at IS NULL
  AND c.lease_expires_at < strftime('%Y-%m-%dT%H:%M:%fZ', 'now')
ORDER BY c.lease_expires_at;
