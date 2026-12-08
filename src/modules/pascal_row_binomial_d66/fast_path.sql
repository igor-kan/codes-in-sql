CREATE INDEX IF NOT EXISTS idx_pascal_row_binomial_d66_runs_ok ON pascal_row_binomial_d66_runs(ok);
SELECT COUNT(*) AS run_count
FROM pascal_row_binomial_d66_runs
WHERE ok = 1;
