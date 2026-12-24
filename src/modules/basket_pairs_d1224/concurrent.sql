BEGIN IMMEDIATE;
INSERT INTO basket_pairs_d1224_runs (ok, note) VALUES (1, 'tx_update');
UPDATE basket_pairs_d1224_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
