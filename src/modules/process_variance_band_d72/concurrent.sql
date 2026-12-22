BEGIN IMMEDIATE;
INSERT INTO process_variance_band_d72_runs (ok, note) VALUES (1, 'tx_update');
UPDATE process_variance_band_d72_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
