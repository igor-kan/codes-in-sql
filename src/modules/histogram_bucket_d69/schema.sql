CREATE TABLE d69_hist_values (id INTEGER PRIMARY KEY, val INTEGER NOT NULL CHECK(val >= 0));
CREATE INDEX idx_d69_hist_values ON d69_hist_values(val);
CREATE TABLE IF NOT EXISTS histogram_bucket_d69_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
