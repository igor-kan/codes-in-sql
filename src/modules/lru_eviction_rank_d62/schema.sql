CREATE TABLE d62_cache_capacity (cache_id INTEGER PRIMARY KEY, capacity INTEGER NOT NULL CHECK(capacity >= 1));
CREATE TABLE d62_cache_access (cache_id INTEGER NOT NULL, item TEXT NOT NULL, last_tick INTEGER NOT NULL, PRIMARY KEY(cache_id, item));
CREATE INDEX idx_d62_cache_access_tick ON d62_cache_access(cache_id, last_tick DESC);
CREATE TABLE IF NOT EXISTS lru_eviction_rank_d62_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);
