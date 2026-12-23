CREATE INDEX IF NOT EXISTS idx_clinic_no_show_rate_d73_runs_ok ON clinic_no_show_rate_d73_runs(ok);
SELECT COUNT(*) AS run_count
FROM clinic_no_show_rate_d73_runs
WHERE ok = 1;
