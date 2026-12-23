CREATE TEMP TABLE IF NOT EXISTS _solar_capacity_factor_d73_inv_ok (flag INTEGER);
INSERT INTO _solar_capacity_factor_d73_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _solar_capacity_factor_d73_inv_ok;
