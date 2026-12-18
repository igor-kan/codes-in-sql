CREATE INDEX IF NOT EXISTS idx_ab_conversion_uplift_d71_runs_ok ON ab_conversion_uplift_d71_runs(ok);
SELECT COUNT(*) AS run_count
FROM ab_conversion_uplift_d71_runs
WHERE ok = 1;
