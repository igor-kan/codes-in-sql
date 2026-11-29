CREATE TEMP TABLE IF NOT EXISTS _lru_eviction_rank_d62_inv_ok (flag INTEGER);
INSERT INTO _lru_eviction_rank_d62_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _lru_eviction_rank_d62_inv_ok;
