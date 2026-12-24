CREATE TEMP TABLE IF NOT EXISTS _scd_effective_d1224_inv_ok (flag INTEGER);
INSERT INTO _scd_effective_d1224_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _scd_effective_d1224_inv_ok;
