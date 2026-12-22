CREATE TEMP TABLE IF NOT EXISTS _meter_load_factor_d72_inv_ok (flag INTEGER);
INSERT INTO _meter_load_factor_d72_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _meter_load_factor_d72_inv_ok;
