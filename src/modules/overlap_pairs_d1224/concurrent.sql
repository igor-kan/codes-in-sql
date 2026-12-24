BEGIN IMMEDIATE;
INSERT INTO overlap_pairs_d1224_runs (ok, note) VALUES (1, 'tx_update');
UPDATE overlap_pairs_d1224_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
