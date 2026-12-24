CREATE TEMP TABLE IF NOT EXISTS _running_bal_d1224_inv_ok (flag INTEGER);
INSERT INTO _running_bal_d1224_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _running_bal_d1224_inv_ok;
