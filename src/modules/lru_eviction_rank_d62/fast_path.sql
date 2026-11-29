CREATE INDEX IF NOT EXISTS idx_lru_eviction_rank_d62_runs_ok ON lru_eviction_rank_d62_runs(ok);
SELECT COUNT(*) AS run_count
FROM lru_eviction_rank_d62_runs
WHERE ok = 1;
