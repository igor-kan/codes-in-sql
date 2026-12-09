BEGIN IMMEDIATE;
INSERT INTO collatz_steps_d68_runs (ok, note) VALUES (1, 'tx_update');
UPDATE collatz_steps_d68_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
