CREATE TABLE d1224_ledger (acct TEXT NOT NULL, seq INTEGER NOT NULL, amt REAL NOT NULL, PRIMARY KEY(acct, seq));
CREATE TABLE IF NOT EXISTS running_bal_d1224_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
