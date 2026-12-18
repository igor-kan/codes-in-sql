CREATE INDEX IF NOT EXISTS idx_rolling_turnover_window_d71_runs_ok ON rolling_turnover_window_d71_runs(ok);
SELECT COUNT(*) AS run_count
FROM rolling_turnover_window_d71_runs
WHERE ok = 1;
