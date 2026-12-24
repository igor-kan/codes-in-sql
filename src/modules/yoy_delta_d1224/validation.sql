INSERT INTO yoy_delta_d1224_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM yoy_delta_d1224_runs
WHERE ok = 1;
