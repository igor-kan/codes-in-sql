CREATE INDEX IF NOT EXISTS idx_happy_number_digit_walk_d65_runs_ok ON happy_number_digit_walk_d65_runs(ok);
SELECT COUNT(*) AS run_count
FROM happy_number_digit_walk_d65_runs
WHERE ok = 1;
