CREATE TABLE d65_wmed_items (group_id INTEGER NOT NULL, item_id INTEGER NOT NULL, value INTEGER NOT NULL, weight INTEGER NOT NULL CHECK(weight > 0), PRIMARY KEY(group_id, item_id));
CREATE INDEX idx_d65_wmed ON d65_wmed_items(group_id, value);
CREATE TABLE IF NOT EXISTS weighted_median_cumulative_d65_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
