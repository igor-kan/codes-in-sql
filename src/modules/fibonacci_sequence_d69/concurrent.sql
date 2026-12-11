BEGIN IMMEDIATE;
INSERT INTO fibonacci_sequence_d69_runs (ok, note) VALUES (1, 'tx_update');
UPDATE fibonacci_sequence_d69_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
