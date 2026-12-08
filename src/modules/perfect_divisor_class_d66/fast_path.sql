CREATE INDEX IF NOT EXISTS idx_perfect_divisor_class_d66_runs_ok ON perfect_divisor_class_d66_runs(ok);
SELECT COUNT(*) AS run_count
FROM perfect_divisor_class_d66_runs
WHERE ok = 1;
