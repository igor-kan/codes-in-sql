BEGIN IMMEDIATE;
INSERT INTO simpson_diversity_index_d64_runs (ok, note) VALUES (1, 'tx_update');
UPDATE simpson_diversity_index_d64_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
