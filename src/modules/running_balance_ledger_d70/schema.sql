CREATE TABLE d70_ledger (id INTEGER PRIMARY KEY, acct TEXT NOT NULL, amt REAL NOT NULL);
CREATE INDEX idx_d70_ledger_acct ON d70_ledger(acct, id);
CREATE TABLE IF NOT EXISTS running_balance_ledger_d70_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
