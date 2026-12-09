CREATE INDEX IF NOT EXISTS idx_zeller_weekday_d68_runs_ok ON zeller_weekday_d68_runs(ok);
SELECT COUNT(*) AS run_count
FROM zeller_weekday_d68_runs
WHERE ok = 1;
