INSERT INTO vwap_group_d69_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM vwap_group_d69_runs
WHERE ok = 1;
