CREATE TABLE lru_eviction_rank_d62_runs (
    run_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ok INTEGER NOT NULL CHECK(ok = 1),
    note TEXT NOT NULL DEFAULT 'lru_eviction_rank_d62'
);
