CREATE INDEX IF NOT EXISTS idx_pascal_binomial_row_d63_runs_ok ON pascal_binomial_row_d63_runs(ok);
SELECT COUNT(*) AS run_count
FROM pascal_binomial_row_d63_runs
WHERE ok = 1;
