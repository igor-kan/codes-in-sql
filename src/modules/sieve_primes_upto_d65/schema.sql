CREATE TABLE d65_sieve_config (limit_n INTEGER PRIMARY KEY CHECK(limit_n >= 2));
CREATE INDEX idx_d65_sieve_config ON d65_sieve_config(limit_n);
CREATE TABLE IF NOT EXISTS sieve_primes_upto_d65_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
