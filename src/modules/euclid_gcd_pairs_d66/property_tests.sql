CREATE TEMP TABLE _euclid_gcd_pairs_d66_prop(flag INTEGER);
CREATE TEMP TRIGGER _euclid_gcd_pairs_d66_prop_trg BEFORE INSERT ON _euclid_gcd_pairs_d66_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d66_gcd g JOIN d66_gcd_pairs p ON g.id = p.id WHERE g.gcd_value <= 0 OR p.a % g.gcd_value <> 0 OR (p.b > 0 AND p.b % g.gcd_value <> 0)) = 0 AND (SELECT COUNT(*) FROM v_d66_gcd) = 4) THEN RAISE(ABORT, 'property assertion failed for euclid_gcd_pairs_d66') END; END;
INSERT INTO _euclid_gcd_pairs_d66_prop VALUES (1);
