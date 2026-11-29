BEGIN IMMEDIATE;
INSERT INTO lru_eviction_rank_d62_runs (ok, note) VALUES (1, 'tx_update');
UPDATE lru_eviction_rank_d62_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
