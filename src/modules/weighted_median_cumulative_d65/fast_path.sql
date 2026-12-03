CREATE INDEX IF NOT EXISTS idx_weighted_median_cumulative_d65_runs_ok ON weighted_median_cumulative_d65_runs(ok);
SELECT COUNT(*) AS run_count
FROM weighted_median_cumulative_d65_runs
WHERE ok = 1;
