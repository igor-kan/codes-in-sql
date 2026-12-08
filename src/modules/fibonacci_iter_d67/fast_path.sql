CREATE INDEX IF NOT EXISTS idx_fibonacci_iter_d67_runs_ok ON fibonacci_iter_d67_runs(ok);
SELECT COUNT(*) AS run_count
FROM fibonacci_iter_d67_runs
WHERE ok = 1;
