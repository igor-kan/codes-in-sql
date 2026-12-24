CREATE VIEW v_d1224_bal AS SELECT acct, seq, amt, SUM(amt) OVER (PARTITION BY acct ORDER BY seq ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_bal
FROM d1224_ledger;
INSERT OR IGNORE INTO running_bal_d1224_meta VALUES ('module', 'running_bal_d1224');
