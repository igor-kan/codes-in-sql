CREATE TABLE d1224_basket (ord_id INTEGER NOT NULL, sku TEXT NOT NULL, PRIMARY KEY(ord_id, sku));
CREATE TABLE IF NOT EXISTS basket_pairs_d1224_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
