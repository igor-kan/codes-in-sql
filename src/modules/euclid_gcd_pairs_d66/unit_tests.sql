INSERT INTO d66_gcd_pairs VALUES (1, 48, 18), (2, 17, 5), (3, 100, 40), (4, 7, 0);
CREATE TEMP TABLE _euclid_gcd_pairs_d66_chk(flag INTEGER);
CREATE TEMP TRIGGER _euclid_gcd_pairs_d66_chk_trg BEFORE INSERT ON _euclid_gcd_pairs_d66_chk
BEGIN SELECT CASE WHEN NOT ((SELECT gcd_value FROM v_d66_gcd WHERE id = 1) = 6 AND (SELECT gcd_value FROM v_d66_gcd WHERE id = 2) = 1 AND (SELECT gcd_value FROM v_d66_gcd WHERE id = 3) = 20 AND (SELECT gcd_value FROM v_d66_gcd WHERE id = 4) = 7 AND (SELECT COUNT(*) FROM v_d66_gcd) = 4) THEN RAISE(ABORT, 'unit assertion failed for euclid_gcd_pairs_d66') END; END;
INSERT INTO _euclid_gcd_pairs_d66_chk VALUES (1);
