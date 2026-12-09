CREATE INDEX IF NOT EXISTS idx_moving_average_window_d68_runs_ok ON moving_average_window_d68_runs(ok);
SELECT COUNT(*) AS run_count
FROM moving_average_window_d68_runs
WHERE ok = 1;
