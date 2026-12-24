CREATE INDEX IF NOT EXISTS idx_yoy_delta_d1224_runs_ok ON yoy_delta_d1224_runs(ok);
SELECT COUNT(*) AS run_count
FROM yoy_delta_d1224_runs
WHERE ok = 1;
