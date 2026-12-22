CREATE TABLE d72_line_measurements (reading_id INTEGER PRIMARY KEY, line_id TEXT NOT NULL, measured REAL NOT NULL, target REAL NOT NULL, tolerance REAL NOT NULL CHECK(tolerance > 0));
CREATE TABLE IF NOT EXISTS process_variance_band_d72_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
