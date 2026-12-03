CREATE TABLE d65_pop_inputs (id INTEGER PRIMARY KEY, value INTEGER NOT NULL CHECK(value >= 0));
CREATE INDEX idx_d65_pop_inputs ON d65_pop_inputs(id);
CREATE TABLE IF NOT EXISTS popcount_bit_weight_d65_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
