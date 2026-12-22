INSERT INTO expiry_batch_risk_d72_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM expiry_batch_risk_d72_runs
WHERE ok = 1;
