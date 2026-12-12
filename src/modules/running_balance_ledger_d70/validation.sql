INSERT INTO running_balance_ledger_d70_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM running_balance_ledger_d70_runs
WHERE ok = 1;
