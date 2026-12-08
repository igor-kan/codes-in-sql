CREATE TABLE d67_readings (id INTEGER PRIMARY KEY, temp REAL NOT NULL);
CREATE INDEX idx_d67_readings ON d67_readings(id);
CREATE TABLE IF NOT EXISTS temperature_bucket_hist_d67_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
