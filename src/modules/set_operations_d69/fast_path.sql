CREATE INDEX IF NOT EXISTS idx_set_operations_d69_runs_ok ON set_operations_d69_runs(ok);
SELECT COUNT(*) AS run_count
FROM set_operations_d69_runs
WHERE ok = 1;
