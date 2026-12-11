CREATE INDEX IF NOT EXISTS idx_histogram_bucket_d69_runs_ok ON histogram_bucket_d69_runs(ok);
SELECT COUNT(*) AS run_count
FROM histogram_bucket_d69_runs
WHERE ok = 1;
