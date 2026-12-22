INSERT INTO meter_load_factor_d72_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM meter_load_factor_d72_runs
WHERE ok = 1;
