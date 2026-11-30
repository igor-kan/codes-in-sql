CREATE INDEX IF NOT EXISTS idx_control_chart_moving_range_d63_runs_ok ON control_chart_moving_range_d63_runs(ok);
SELECT COUNT(*) AS run_count
FROM control_chart_moving_range_d63_runs
WHERE ok = 1;
