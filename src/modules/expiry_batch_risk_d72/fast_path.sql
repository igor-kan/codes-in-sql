CREATE INDEX IF NOT EXISTS idx_expiry_batch_risk_d72_runs_ok ON expiry_batch_risk_d72_runs(ok);
SELECT COUNT(*) AS run_count
FROM expiry_batch_risk_d72_runs
WHERE ok = 1;
