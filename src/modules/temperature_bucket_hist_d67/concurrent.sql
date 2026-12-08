BEGIN IMMEDIATE;
INSERT INTO temperature_bucket_hist_d67_runs (ok, note) VALUES (1, 'tx_update');
UPDATE temperature_bucket_hist_d67_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
