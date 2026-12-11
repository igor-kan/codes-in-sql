CREATE TABLE d69_fib_terms (id INTEGER PRIMARY KEY, terms INTEGER NOT NULL CHECK(terms >= 1));
CREATE INDEX idx_d69_fib_terms ON d69_fib_terms(id);
CREATE TABLE IF NOT EXISTS fibonacci_sequence_d69_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
