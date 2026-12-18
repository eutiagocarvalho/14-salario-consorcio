CREATE TABLE IF NOT EXISTS member_invites (
 id TEXT PRIMARY KEY,
 token_hash TEXT NOT NULL UNIQUE,
 created_by TEXT NOT NULL REFERENCES accounts(id),
 created_at INTEGER NOT NULL,
 expires_at INTEGER NOT NULL,
 used_by TEXT UNIQUE REFERENCES accounts(id),
 revoked_at INTEGER
);
CREATE TABLE IF NOT EXISTS member_credentials (
 account_id TEXT PRIMARY KEY REFERENCES accounts(id),
 email TEXT NOT NULL UNIQUE COLLATE NOCASE,
 password_salt TEXT NOT NULL,
 password_hash TEXT NOT NULL,
 cpf_digest TEXT NOT NULL UNIQUE,
 profile_cipher TEXT NOT NULL,
 terms_version TEXT NOT NULL,
 accepted_at INTEGER NOT NULL,
 approved_at INTEGER
);
CREATE INDEX IF NOT EXISTS idx_invites_exp ON member_invites(expires_at);
