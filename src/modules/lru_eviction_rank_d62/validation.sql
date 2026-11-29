INSERT INTO lru_eviction_rank_d62_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM lru_eviction_rank_d62_runs
WHERE ok = 1;
