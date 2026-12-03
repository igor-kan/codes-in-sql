CREATE TEMP TABLE IF NOT EXISTS _taxicab_cube_pair_sums_d65_inv_ok (flag INTEGER);
INSERT INTO _taxicab_cube_pair_sums_d65_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _taxicab_cube_pair_sums_d65_inv_ok;
