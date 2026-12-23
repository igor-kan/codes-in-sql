CREATE TABLE d1223_rfm_orders (cid INTEGER NOT NULL, day_ago INTEGER NOT NULL, amt REAL NOT NULL CHECK(amt > 0));
CREATE TABLE IF NOT EXISTS rfm_scoring_d1223_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
