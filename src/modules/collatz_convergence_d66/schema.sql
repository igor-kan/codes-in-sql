CREATE TABLE d66_collatz_inputs (value INTEGER PRIMARY KEY CHECK(value >= 1));
CREATE INDEX idx_d66_collatz_inputs ON d66_collatz_inputs(value);
CREATE TABLE IF NOT EXISTS collatz_convergence_d66_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
