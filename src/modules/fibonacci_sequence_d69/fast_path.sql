CREATE INDEX IF NOT EXISTS idx_fibonacci_sequence_d69_runs_ok ON fibonacci_sequence_d69_runs(ok);
SELECT COUNT(*) AS run_count
FROM fibonacci_sequence_d69_runs
WHERE ok = 1;
