CREATE INDEX IF NOT EXISTS idx_process_variance_band_d72_runs_ok ON process_variance_band_d72_runs(ok);
SELECT COUNT(*) AS run_count
FROM process_variance_band_d72_runs
WHERE ok = 1;
