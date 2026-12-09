CREATE TABLE d68_sigma_inputs (id INTEGER PRIMARY KEY, n INTEGER NOT NULL CHECK(n >= 2));
CREATE INDEX idx_d68_sigma_inputs ON d68_sigma_inputs(id);
CREATE TABLE IF NOT EXISTS divisor_sigma_d68_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
