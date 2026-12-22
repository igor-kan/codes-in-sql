BEGIN IMMEDIATE;
INSERT INTO meter_load_factor_d72_runs (ok, note) VALUES (1, 'tx_update');
UPDATE meter_load_factor_d72_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
