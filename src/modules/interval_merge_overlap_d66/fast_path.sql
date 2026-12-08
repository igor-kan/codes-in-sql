CREATE INDEX IF NOT EXISTS idx_interval_merge_overlap_d66_runs_ok ON interval_merge_overlap_d66_runs(ok);
SELECT COUNT(*) AS run_count
FROM interval_merge_overlap_d66_runs
WHERE ok = 1;
