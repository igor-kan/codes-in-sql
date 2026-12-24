CREATE INDEX IF NOT EXISTS idx_fib_cte_d1224_runs_ok ON fib_cte_d1224_runs(ok);
SELECT COUNT(*) AS run_count
FROM fib_cte_d1224_runs
WHERE ok = 1;
