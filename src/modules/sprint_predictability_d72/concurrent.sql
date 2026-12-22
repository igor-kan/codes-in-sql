BEGIN IMMEDIATE;
INSERT INTO sprint_predictability_d72_runs (ok, note) VALUES (1, 'tx_update');
UPDATE sprint_predictability_d72_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
