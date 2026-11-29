CREATE VIEW v_d62_lru AS SELECT a.cache_id, a.item, a.last_tick, ROW_NUMBER() OVER (PARTITION BY a.cache_id ORDER BY a.last_tick DESC, a.item ASC) AS recency_rank, c.capacity, CASE WHEN ROW_NUMBER() OVER (PARTITION BY a.cache_id ORDER BY a.last_tick DESC, a.item ASC) > c.capacity THEN 1 ELSE 0 END AS evicted
FROM d62_cache_access a JOIN d62_cache_capacity c ON c.cache_id = a.cache_id;
INSERT OR IGNORE INTO lru_eviction_rank_d62_meta VALUES ('module', 'lru_eviction_rank_d62');
