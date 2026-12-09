INSERT INTO run_length_encode_d68_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM run_length_encode_d68_runs
WHERE ok = 1;
