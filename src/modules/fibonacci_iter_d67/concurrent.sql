BEGIN IMMEDIATE;
INSERT INTO fibonacci_iter_d67_runs (ok, note) VALUES (1, 'tx_update');
UPDATE fibonacci_iter_d67_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
