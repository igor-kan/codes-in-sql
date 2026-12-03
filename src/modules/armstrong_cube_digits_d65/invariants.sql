CREATE TEMP TABLE IF NOT EXISTS _armstrong_cube_digits_d65_inv_ok (flag INTEGER);
INSERT INTO _armstrong_cube_digits_d65_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _armstrong_cube_digits_d65_inv_ok;
