CREATE TABLE d68_ma_series (id INTEGER PRIMARY KEY, t INTEGER NOT NULL UNIQUE, val REAL NOT NULL);
CREATE INDEX idx_d68_ma_series ON d68_ma_series(t);
CREATE TABLE IF NOT EXISTS moving_average_window_d68_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
