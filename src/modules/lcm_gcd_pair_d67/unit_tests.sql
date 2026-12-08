INSERT INTO d67_lcm_pairs VALUES (1, 4, 6), (2, 6, 9), (3, 5, 7);
CREATE TEMP TABLE _lcm_gcd_pair_d67_chk(flag INTEGER);
CREATE TEMP TRIGGER _lcm_gcd_pair_d67_chk_trg BEFORE INSERT ON _lcm_gcd_pair_d67_chk
BEGIN SELECT CASE WHEN NOT ((SELECT lcm_val FROM v_d67_lcm WHERE id = 1) = 12 AND (SELECT gcd_val FROM v_d67_lcm WHERE id = 1) = 2 AND (SELECT lcm_val FROM v_d67_lcm WHERE id = 2) = 18 AND (SELECT lcm_val FROM v_d67_lcm WHERE id = 3) = 35 AND (SELECT COUNT(*) FROM v_d67_lcm) = 3) THEN RAISE(ABORT, 'unit assertion failed for lcm_gcd_pair_d67') END; END;
INSERT INTO _lcm_gcd_pair_d67_chk VALUES (1);
