INSERT INTO simpson_diversity_index_d64_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM simpson_diversity_index_d64_runs
WHERE ok = 1;
