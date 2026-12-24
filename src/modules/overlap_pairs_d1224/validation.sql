INSERT INTO overlap_pairs_d1224_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM overlap_pairs_d1224_runs
WHERE ok = 1;
