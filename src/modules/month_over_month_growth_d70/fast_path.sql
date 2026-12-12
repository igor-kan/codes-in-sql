CREATE INDEX IF NOT EXISTS idx_month_over_month_growth_d70_runs_ok ON month_over_month_growth_d70_runs(ok);
SELECT COUNT(*) AS run_count
FROM month_over_month_growth_d70_runs
WHERE ok = 1;
