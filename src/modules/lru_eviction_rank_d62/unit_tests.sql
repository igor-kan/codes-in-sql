INSERT INTO d62_cache_capacity VALUES (1,3),(2,1);
INSERT INTO d62_cache_access VALUES (1,'a',10),(1,'b',30),(1,'c',20),(1,'d',40),(1,'e',5),(2,'x',7),(2,'y',9);
CREATE TEMP TABLE _lru_eviction_rank_d62_chk(flag INTEGER);
CREATE TEMP TRIGGER _lru_eviction_rank_d62_chk_trg BEFORE INSERT ON _lru_eviction_rank_d62_chk
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d62_lru WHERE cache_id=1 AND evicted=1) = 2 AND (SELECT SUM(evicted) FROM v_d62_lru WHERE cache_id=2) = 1) THEN RAISE(ABORT, 'unit assertion failed for lru_eviction_rank_d62') END; END;
INSERT INTO _lru_eviction_rank_d62_chk VALUES (1);
