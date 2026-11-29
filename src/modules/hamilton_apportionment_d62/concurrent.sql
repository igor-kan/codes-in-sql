BEGIN IMMEDIATE;
INSERT INTO hamilton_apportionment_d62_runs (ok, note) VALUES (1, 'tx_update');
UPDATE hamilton_apportionment_d62_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
