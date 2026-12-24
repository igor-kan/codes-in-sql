INSERT INTO running_bal_d1224_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM running_bal_d1224_runs
WHERE ok = 1;
