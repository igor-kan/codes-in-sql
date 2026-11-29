CREATE TEMP TABLE _lru_eviction_rank_d62_prop(flag INTEGER);
CREATE TEMP TRIGGER _lru_eviction_rank_d62_prop_trg BEFORE INSERT ON _lru_eviction_rank_d62_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d62_lru WHERE evicted = 0 AND recency_rank > capacity) = 0 AND (SELECT COUNT(*) FROM v_d62_lru l JOIN d62_cache_capacity c ON c.cache_id=l.cache_id WHERE l.evicted = 1 AND l.recency_rank <= c.capacity) = 0 AND (SELECT COUNT(*) FROM v_d62_lru WHERE evicted = 0) = 4) THEN RAISE(ABORT, 'property assertion failed for lru_eviction_rank_d62') END; END;
INSERT INTO _lru_eviction_rank_d62_prop VALUES (1);
