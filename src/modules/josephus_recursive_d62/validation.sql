INSERT INTO josephus_recursive_d62_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM josephus_recursive_d62_runs
WHERE ok = 1;
