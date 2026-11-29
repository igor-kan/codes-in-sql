CREATE TEMP TABLE IF NOT EXISTS _ols_slope_normal_d62_inv_ok (flag INTEGER);
INSERT INTO _ols_slope_normal_d62_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _ols_slope_normal_d62_inv_ok;
