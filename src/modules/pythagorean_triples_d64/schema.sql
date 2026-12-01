CREATE TABLE d64_pythag_config (limit_n INTEGER PRIMARY KEY CHECK(limit_n >= 3));
CREATE INDEX idx_d64_pythag_config ON d64_pythag_config(limit_n);
CREATE TABLE IF NOT EXISTS pythagorean_triples_d64_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
