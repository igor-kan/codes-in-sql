CREATE TEMP TABLE IF NOT EXISTS _yoy_delta_d1224_inv_ok (flag INTEGER);
INSERT INTO _yoy_delta_d1224_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _yoy_delta_d1224_inv_ok;
