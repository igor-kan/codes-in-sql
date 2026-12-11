BEGIN IMMEDIATE;
INSERT INTO vwap_group_d69_runs (ok, note) VALUES (1, 'tx_update');
UPDATE vwap_group_d69_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
