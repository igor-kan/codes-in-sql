INSERT INTO hamilton_apportionment_d62_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM hamilton_apportionment_d62_runs
WHERE ok = 1;
