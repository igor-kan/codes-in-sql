BEGIN IMMEDIATE;
INSERT INTO moving_avg5_d1224_runs (ok, note) VALUES (1, 'tx_update');
UPDATE moving_avg5_d1224_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
