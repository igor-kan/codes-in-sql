CREATE TABLE d67_lcm_pairs (id INTEGER PRIMARY KEY, a INTEGER NOT NULL CHECK(a > 0), b INTEGER NOT NULL CHECK(b > 0));
CREATE INDEX idx_d67_lcm_pairs ON d67_lcm_pairs(id);
CREATE TABLE IF NOT EXISTS lcm_gcd_pair_d67_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
