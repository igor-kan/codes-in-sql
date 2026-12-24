CREATE INDEX IF NOT EXISTS idx_running_bal_d1224_runs_ok ON running_bal_d1224_runs(ok);
SELECT COUNT(*) AS run_count
FROM running_bal_d1224_runs
WHERE ok = 1;
