CREATE TABLE d67_prime_limit (n INTEGER PRIMARY KEY CHECK(n >= 2 AND n <= 50));
CREATE INDEX idx_d67_prime_limit ON d67_prime_limit(n);
CREATE TABLE IF NOT EXISTS prime_sieve_flags_d67_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
