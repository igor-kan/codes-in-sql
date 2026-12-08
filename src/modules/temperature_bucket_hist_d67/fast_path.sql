CREATE INDEX IF NOT EXISTS idx_temperature_bucket_hist_d67_runs_ok ON temperature_bucket_hist_d67_runs(ok);
SELECT COUNT(*) AS run_count
FROM temperature_bucket_hist_d67_runs
WHERE ok = 1;
