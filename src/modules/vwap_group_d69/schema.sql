CREATE TABLE d69_vwap_trades (id INTEGER PRIMARY KEY, sym TEXT NOT NULL, px REAL NOT NULL CHECK(px > 0), qty INTEGER NOT NULL CHECK(qty > 0));
CREATE INDEX idx_d69_vwap_trades ON d69_vwap_trades(sym);
CREATE TABLE IF NOT EXISTS vwap_group_d69_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
