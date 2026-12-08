INSERT INTO pascal_row_binomial_d66_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM pascal_row_binomial_d66_runs
WHERE ok = 1;
