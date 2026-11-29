BEGIN IMMEDIATE;
INSERT INTO josephus_recursive_d62_runs (ok, note) VALUES (1, 'tx_update');
UPDATE josephus_recursive_d62_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
