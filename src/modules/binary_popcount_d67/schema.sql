CREATE TABLE d67_pop_inputs (id INTEGER PRIMARY KEY, value INTEGER NOT NULL CHECK(value >= 0));
CREATE INDEX idx_d67_pop_inputs ON d67_pop_inputs(id);
CREATE TABLE IF NOT EXISTS binary_popcount_d67_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
