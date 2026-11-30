BEGIN IMMEDIATE;
INSERT INTO rle_gaps_islands_d63_runs (ok, note) VALUES (1, 'tx_update');
UPDATE rle_gaps_islands_d63_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
