BEGIN IMMEDIATE;
INSERT INTO prime_trial_division_d69_runs (ok, note) VALUES (1, 'tx_update');
UPDATE prime_trial_division_d69_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
