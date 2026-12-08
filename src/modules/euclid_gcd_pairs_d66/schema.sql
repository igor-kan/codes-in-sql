CREATE TABLE d66_gcd_pairs (id INTEGER PRIMARY KEY, a INTEGER NOT NULL CHECK(a > 0), b INTEGER NOT NULL CHECK(b >= 0));
CREATE INDEX idx_d66_gcd_pairs ON d66_gcd_pairs(id);
CREATE TABLE IF NOT EXISTS euclid_gcd_pairs_d66_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
