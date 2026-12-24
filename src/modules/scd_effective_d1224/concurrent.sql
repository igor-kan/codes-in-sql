BEGIN IMMEDIATE;
INSERT INTO scd_effective_d1224_runs (ok, note) VALUES (1, 'tx_update');
UPDATE scd_effective_d1224_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
