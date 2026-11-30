CREATE TABLE d63_pascal_config (n INTEGER PRIMARY KEY CHECK(n >= 0));
CREATE INDEX idx_d63_pascal_config ON d63_pascal_config(n);
CREATE TABLE IF NOT EXISTS pascal_binomial_row_d63_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
