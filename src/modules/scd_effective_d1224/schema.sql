CREATE TABLE d1224_scd (eid TEXT NOT NULL, tier TEXT NOT NULL, eff_from INTEGER NOT NULL, eff_to INTEGER NOT NULL CHECK(eff_to > eff_from));
CREATE TABLE d1224_asof (q_date INTEGER PRIMARY KEY);
CREATE TABLE IF NOT EXISTS scd_effective_d1224_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
