CREATE INDEX IF NOT EXISTS idx_device_uptime_availability_d72_runs_ok ON device_uptime_availability_d72_runs(ok);
SELECT COUNT(*) AS run_count
FROM device_uptime_availability_d72_runs
WHERE ok = 1;
