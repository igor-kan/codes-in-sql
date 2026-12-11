BEGIN IMMEDIATE;
INSERT INTO set_operations_d69_runs (ok, note) VALUES (1, 'tx_update');
UPDATE set_operations_d69_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
