CREATE TABLE d62_josephus (case_id INTEGER PRIMARY KEY, people INTEGER NOT NULL CHECK(people >= 1), step INTEGER NOT NULL CHECK(step >= 2));
CREATE INDEX idx_d62_josephus_case ON d62_josephus(case_id);
CREATE TABLE IF NOT EXISTS josephus_recursive_d62_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
