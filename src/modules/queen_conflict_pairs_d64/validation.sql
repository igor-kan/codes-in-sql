INSERT INTO queen_conflict_pairs_d64_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM queen_conflict_pairs_d64_runs
WHERE ok = 1;
