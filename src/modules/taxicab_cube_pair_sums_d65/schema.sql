CREATE TABLE d65_taxicab_config (limit_n INTEGER PRIMARY KEY CHECK(limit_n >= 2));
CREATE INDEX idx_d65_taxicab_config ON d65_taxicab_config(limit_n);
CREATE TABLE IF NOT EXISTS taxicab_cube_pair_sums_d65_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
