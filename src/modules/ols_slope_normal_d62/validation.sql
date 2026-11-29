INSERT INTO ols_slope_normal_d62_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM ols_slope_normal_d62_runs
WHERE ok = 1;
