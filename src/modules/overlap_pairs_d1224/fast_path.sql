CREATE INDEX IF NOT EXISTS idx_overlap_pairs_d1224_runs_ok ON overlap_pairs_d1224_runs(ok);
SELECT COUNT(*) AS run_count
FROM overlap_pairs_d1224_runs
WHERE ok = 1;
