CREATE INDEX IF NOT EXISTS idx_armstrong_cube_digits_d65_runs_ok ON armstrong_cube_digits_d65_runs(ok);
SELECT COUNT(*) AS run_count
FROM armstrong_cube_digits_d65_runs
WHERE ok = 1;
