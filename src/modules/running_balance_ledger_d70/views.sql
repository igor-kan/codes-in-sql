CREATE VIEW v_d70_running AS SELECT id, acct, amt, SUM(amt) OVER (PARTITION BY acct ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running
FROM d70_ledger;
INSERT OR IGNORE INTO running_balance_ledger_d70_meta VALUES ('module', 'running_balance_ledger_d70');
