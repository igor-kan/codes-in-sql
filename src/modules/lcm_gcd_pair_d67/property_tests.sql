CREATE TEMP TABLE _lcm_gcd_pair_d67_prop(flag INTEGER);
CREATE TEMP TRIGGER _lcm_gcd_pair_d67_prop_trg BEFORE INSERT ON _lcm_gcd_pair_d67_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d67_lcm l JOIN d67_lcm_pairs p ON l.id = p.id WHERE l.gcd_val * l.lcm_val <> p.a * p.b) = 0 AND (SELECT COUNT(*) FROM v_d67_lcm) = 3) THEN RAISE(ABORT, 'property assertion failed for lcm_gcd_pair_d67') END; END;
INSERT INTO _lcm_gcd_pair_d67_prop VALUES (1);
