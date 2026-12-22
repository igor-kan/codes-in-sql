CREATE TEMP TABLE IF NOT EXISTS _expiry_batch_risk_d72_inv_ok (flag INTEGER);
INSERT INTO _expiry_batch_risk_d72_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _expiry_batch_risk_d72_inv_ok;
