CREATE TABLE d64_catalan_config (n INTEGER PRIMARY KEY CHECK(n >= 0) CHECK(n <= 30));
CREATE INDEX idx_d64_catalan_config ON d64_catalan_config(n);
CREATE TABLE IF NOT EXISTS catalan_sequence_d64_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
