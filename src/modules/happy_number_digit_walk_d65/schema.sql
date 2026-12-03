CREATE TABLE d65_happy_inputs (value INTEGER PRIMARY KEY CHECK(value >= 1 AND value <= 999));
CREATE INDEX idx_d65_happy_inputs ON d65_happy_inputs(value);
CREATE TABLE IF NOT EXISTS happy_number_digit_walk_d65_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
