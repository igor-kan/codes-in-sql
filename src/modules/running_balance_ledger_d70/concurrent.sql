BEGIN IMMEDIATE;
INSERT INTO running_balance_ledger_d70_runs (ok, note) VALUES (1, 'tx_update');
UPDATE running_balance_ledger_d70_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
