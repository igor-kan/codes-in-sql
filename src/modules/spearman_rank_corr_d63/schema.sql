CREATE TABLE d63_spearman_obs (dataset_id INTEGER NOT NULL, pair_id INTEGER NOT NULL, x INTEGER NOT NULL, y INTEGER NOT NULL, PRIMARY KEY(dataset_id, pair_id));
CREATE INDEX idx_d63_spearman_obs ON d63_spearman_obs(dataset_id);
CREATE TABLE IF NOT EXISTS spearman_rank_corr_d63_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
