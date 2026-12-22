CREATE INDEX IF NOT EXISTS idx_sprint_predictability_d72_runs_ok ON sprint_predictability_d72_runs(ok);
SELECT COUNT(*) AS run_count
FROM sprint_predictability_d72_runs
WHERE ok = 1;
