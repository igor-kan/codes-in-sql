INSERT INTO solar_capacity_factor_d73_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM solar_capacity_factor_d73_runs
WHERE ok = 1;
