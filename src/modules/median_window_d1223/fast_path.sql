CREATE INDEX IF NOT EXISTS idx_median_window_d1223_runs_ok ON median_window_d1223_runs(ok);
SELECT COUNT(*) AS run_count
FROM median_window_d1223_runs
WHERE ok = 1;
