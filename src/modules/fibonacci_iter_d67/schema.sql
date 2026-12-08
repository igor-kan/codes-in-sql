CREATE TABLE d67_fib_terms (n INTEGER PRIMARY KEY CHECK(n >= 1 AND n <= 30));
CREATE INDEX idx_d67_fib_terms ON d67_fib_terms(n);
CREATE TABLE IF NOT EXISTS fibonacci_iter_d67_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
