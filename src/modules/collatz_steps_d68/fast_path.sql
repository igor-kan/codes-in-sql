CREATE INDEX IF NOT EXISTS idx_collatz_steps_d68_runs_ok ON collatz_steps_d68_runs(ok);
SELECT COUNT(*) AS run_count
FROM collatz_steps_d68_runs
WHERE ok = 1;
