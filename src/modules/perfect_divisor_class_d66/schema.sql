CREATE TABLE d66_perfect_inputs (value INTEGER PRIMARY KEY CHECK(value >= 2));
CREATE INDEX idx_d66_perfect_inputs ON d66_perfect_inputs(value);
CREATE TABLE IF NOT EXISTS perfect_divisor_class_d66_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
