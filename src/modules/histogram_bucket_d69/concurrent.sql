BEGIN IMMEDIATE;
INSERT INTO histogram_bucket_d69_runs (ok, note) VALUES (1, 'tx_update');
UPDATE histogram_bucket_d69_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
