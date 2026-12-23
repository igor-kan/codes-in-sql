CREATE INDEX IF NOT EXISTS idx_solar_capacity_factor_d73_runs_ok ON solar_capacity_factor_d73_runs(ok);
SELECT COUNT(*) AS run_count
FROM solar_capacity_factor_d73_runs
WHERE ok = 1;
