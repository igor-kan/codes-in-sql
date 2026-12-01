CREATE INDEX IF NOT EXISTS idx_simpson_diversity_index_d64_runs_ok ON simpson_diversity_index_d64_runs(ok);
SELECT COUNT(*) AS run_count
FROM simpson_diversity_index_d64_runs
WHERE ok = 1;
