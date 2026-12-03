INSERT INTO weighted_median_cumulative_d65_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM weighted_median_cumulative_d65_runs
WHERE ok = 1;
