CREATE INDEX IF NOT EXISTS idx_ols_slope_normal_d62_runs_ok ON ols_slope_normal_d62_runs(ok);
SELECT COUNT(*) AS run_count
FROM ols_slope_normal_d62_runs
WHERE ok = 1;
