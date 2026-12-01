INSERT INTO catalan_sequence_d64_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM catalan_sequence_d64_runs
WHERE ok = 1;
