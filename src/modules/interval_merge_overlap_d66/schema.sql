CREATE TABLE d66_intervals (id INTEGER PRIMARY KEY, start_pt INTEGER NOT NULL, end_pt INTEGER NOT NULL CHECK(end_pt >= start_pt));
CREATE INDEX idx_d66_intervals ON d66_intervals(start_pt, id);
CREATE TABLE IF NOT EXISTS interval_merge_overlap_d66_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
