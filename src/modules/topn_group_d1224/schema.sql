CREATE TABLE d1224_scores (cat TEXT NOT NULL, item TEXT NOT NULL, score INTEGER NOT NULL, PRIMARY KEY(cat, item));
CREATE TABLE IF NOT EXISTS topn_group_d1224_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
