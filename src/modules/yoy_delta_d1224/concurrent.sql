BEGIN IMMEDIATE;
INSERT INTO yoy_delta_d1224_runs (ok, note) VALUES (1, 'tx_update');
UPDATE yoy_delta_d1224_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
