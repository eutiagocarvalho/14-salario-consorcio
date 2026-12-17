PRAGMA foreign_keys = ON;
CREATE TABLE IF NOT EXISTS accounts (
 id TEXT PRIMARY KEY, username TEXT NOT NULL UNIQUE, display_name TEXT NOT NULL,
 role TEXT NOT NULL CHECK(role IN ('admin','member')), key_hash TEXT NOT NULL UNIQUE,
 active INTEGER NOT NULL DEFAULT 1 CHECK(active IN(0,1)), created_at INTEGER NOT NULL
);
CREATE TABLE IF NOT EXISTS sessions (
 token_hash TEXT PRIMARY KEY, account_id TEXT NOT NULL REFERENCES accounts(id) ON DELETE CASCADE,
 expires_at INTEGER NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_sessions_exp ON sessions(expires_at);
CREATE TABLE IF NOT EXISTS contributions (
 account_id TEXT NOT NULL REFERENCES accounts(id), month INTEGER NOT NULL CHECK(month BETWEEN 1 AND 12),
 amount_cents INTEGER NOT NULL CHECK(amount_cents=30000+1000*(month-1)),
 paid_at INTEGER NOT NULL, confirmed_by TEXT NOT NULL REFERENCES accounts(id),
 PRIMARY KEY(account_id,month)
);
CREATE TABLE IF NOT EXISTS audit (
 id INTEGER PRIMARY KEY AUTOINCREMENT, actor_id TEXT NOT NULL REFERENCES accounts(id),
 action TEXT NOT NULL, target_id TEXT REFERENCES accounts(id), month INTEGER,
 reason TEXT, created_at INTEGER NOT NULL
);
