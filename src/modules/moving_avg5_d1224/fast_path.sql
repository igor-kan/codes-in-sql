CREATE INDEX IF NOT EXISTS idx_moving_avg5_d1224_runs_ok ON moving_avg5_d1224_runs(ok);
SELECT COUNT(*) AS run_count
FROM moving_avg5_d1224_runs
WHERE ok = 1;
