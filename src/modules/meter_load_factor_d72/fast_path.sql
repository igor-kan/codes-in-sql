CREATE INDEX IF NOT EXISTS idx_meter_load_factor_d72_runs_ok ON meter_load_factor_d72_runs(ok);
SELECT COUNT(*) AS run_count
FROM meter_load_factor_d72_runs
WHERE ok = 1;
