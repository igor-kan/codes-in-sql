CREATE INDEX IF NOT EXISTS idx_collatz_convergence_d66_runs_ok ON collatz_convergence_d66_runs(ok);
SELECT COUNT(*) AS run_count
FROM collatz_convergence_d66_runs
WHERE ok = 1;
