BEGIN IMMEDIATE;
INSERT INTO compound_interest_d68_runs (ok, note) VALUES (1, 'tx_update');
UPDATE compound_interest_d68_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
