CREATE TABLE d66_pascal_config (n INTEGER PRIMARY KEY CHECK(n >= 0 AND n <= 20));
CREATE INDEX idx_d66_pascal_config ON d66_pascal_config(n);
CREATE TABLE IF NOT EXISTS pascal_row_binomial_d66_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
