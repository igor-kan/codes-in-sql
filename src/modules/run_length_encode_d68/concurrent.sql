BEGIN IMMEDIATE;
INSERT INTO run_length_encode_d68_runs (ok, note) VALUES (1, 'tx_update');
UPDATE run_length_encode_d68_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
