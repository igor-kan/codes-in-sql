CREATE INDEX IF NOT EXISTS idx_running_balance_ledger_d70_runs_ok ON running_balance_ledger_d70_runs(ok);
SELECT COUNT(*) AS run_count
FROM running_balance_ledger_d70_runs
WHERE ok = 1;
