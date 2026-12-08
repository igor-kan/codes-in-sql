BEGIN IMMEDIATE;
INSERT INTO collatz_convergence_d66_runs (ok, note) VALUES (1, 'tx_update');
UPDATE collatz_convergence_d66_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
