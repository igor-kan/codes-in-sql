INSERT INTO pythagorean_triples_d64_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM pythagorean_triples_d64_runs
WHERE ok = 1;
