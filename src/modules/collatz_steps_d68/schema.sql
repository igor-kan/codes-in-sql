CREATE TABLE d68_collatz_starts (id INTEGER PRIMARY KEY, start INTEGER NOT NULL CHECK(start >= 1));
CREATE INDEX idx_d68_collatz_starts ON d68_collatz_starts(id);
CREATE TABLE IF NOT EXISTS collatz_steps_d68_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
