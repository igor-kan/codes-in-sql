INSERT INTO set_operations_d69_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM set_operations_d69_runs
WHERE ok = 1;
