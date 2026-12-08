BEGIN IMMEDIATE;
INSERT INTO binary_popcount_d67_runs (ok, note) VALUES (1, 'tx_update');
UPDATE binary_popcount_d67_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
