CREATE TABLE IF NOT EXISTS admin_credentials (
 account_id TEXT PRIMARY KEY REFERENCES accounts(id),
 email TEXT NOT NULL UNIQUE COLLATE NOCASE,
 password_salt TEXT,
 password_hash TEXT,
 activation_hash TEXT,
 activation_expires INTEGER,
 CHECK ((password_hash IS NULL AND password_salt IS NULL) OR (password_hash IS NOT NULL AND password_salt IS NOT NULL))
);
