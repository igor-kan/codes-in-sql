CREATE INDEX IF NOT EXISTS idx_josephus_recursive_d62_runs_ok ON josephus_recursive_d62_runs(ok);
SELECT COUNT(*) AS run_count
FROM josephus_recursive_d62_runs
WHERE ok = 1;
