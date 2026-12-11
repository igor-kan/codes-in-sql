CREATE TABLE d69_prime_inputs (id INTEGER PRIMARY KEY, n INTEGER NOT NULL CHECK(n >= 2));
CREATE INDEX idx_d69_prime_inputs ON d69_prime_inputs(id);
CREATE TABLE IF NOT EXISTS prime_trial_division_d69_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
