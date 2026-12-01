CREATE TABLE d64_simpson_sites (site_id INTEGER PRIMARY KEY, name TEXT NOT NULL);
CREATE TABLE d64_simpson_counts (site_id INTEGER NOT NULL, species TEXT NOT NULL, cnt INTEGER NOT NULL CHECK(cnt > 0), PRIMARY KEY(site_id, species));
CREATE INDEX idx_d64_simpson_counts ON d64_simpson_counts(site_id);
CREATE TABLE IF NOT EXISTS simpson_diversity_index_d64_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
