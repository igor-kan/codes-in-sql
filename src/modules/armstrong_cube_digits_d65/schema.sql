CREATE TABLE d65_armstrong_config (limit_n INTEGER PRIMARY KEY CHECK(limit_n >= 100 AND limit_n <= 999));
CREATE INDEX idx_d65_armstrong_config ON d65_armstrong_config(limit_n);
CREATE TABLE IF NOT EXISTS armstrong_cube_digits_d65_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
