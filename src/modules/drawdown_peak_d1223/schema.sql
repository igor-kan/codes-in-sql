CREATE TABLE d1223_equity (day_idx INTEGER PRIMARY KEY, equity REAL NOT NULL CHECK(equity > 0));
CREATE TABLE IF NOT EXISTS drawdown_peak_d1223_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
