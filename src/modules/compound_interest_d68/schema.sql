CREATE TABLE d68_interest_params (id INTEGER PRIMARY KEY, principal REAL NOT NULL CHECK(principal > 0), rate REAL NOT NULL CHECK(rate > 0), years INTEGER NOT NULL CHECK(years >= 1));
CREATE INDEX idx_d68_interest_params ON d68_interest_params(id);
CREATE TABLE IF NOT EXISTS compound_interest_d68_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
