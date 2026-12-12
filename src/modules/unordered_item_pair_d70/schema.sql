CREATE TABLE d70_pair_items (id INTEGER PRIMARY KEY, name TEXT NOT NULL UNIQUE);
CREATE TABLE IF NOT EXISTS unordered_item_pair_d70_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
