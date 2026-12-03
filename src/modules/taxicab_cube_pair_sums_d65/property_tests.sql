CREATE TEMP TABLE _taxicab_cube_pair_sums_d65_prop(flag INTEGER);
CREATE TEMP TRIGGER _taxicab_cube_pair_sums_d65_prop_trg BEFORE INSERT ON _taxicab_cube_pair_sums_d65_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d65_taxicab WHERE representations < 2 OR cube_sum <= 0) = 0 AND (SELECT COUNT(*) FROM v_d65_taxicab) = 2 AND (SELECT SUM(representations) FROM v_d65_taxicab) >= 4) THEN RAISE(ABORT, 'property assertion failed for taxicab_cube_pair_sums_d65') END; END;
INSERT INTO _taxicab_cube_pair_sums_d65_prop VALUES (1);
