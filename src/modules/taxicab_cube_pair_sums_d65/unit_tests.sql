INSERT INTO d65_taxicab_config VALUES (20);
CREATE TEMP TABLE _taxicab_cube_pair_sums_d65_chk(flag INTEGER);
CREATE TEMP TRIGGER _taxicab_cube_pair_sums_d65_chk_trg BEFORE INSERT ON _taxicab_cube_pair_sums_d65_chk
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d65_taxicab) = 2 AND (SELECT representations FROM v_d65_taxicab WHERE cube_sum = 1729) = 2 AND (SELECT representations FROM v_d65_taxicab WHERE cube_sum = 4104) = 2) THEN RAISE(ABORT, 'unit assertion failed for taxicab_cube_pair_sums_d65') END; END;
INSERT INTO _taxicab_cube_pair_sums_d65_chk VALUES (1);
