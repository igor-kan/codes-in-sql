CREATE TEMP TABLE _happy_number_digit_walk_d65_prop(flag INTEGER);
CREATE TEMP TRIGGER _happy_number_digit_walk_d65_prop_trg BEFORE INSERT ON _happy_number_digit_walk_d65_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d65_happy WHERE is_happy NOT IN (0, 1) OR iterations < 0) = 0 AND (SELECT SUM(is_happy) FROM v_d65_happy) = 3 AND (SELECT COUNT(*) FROM v_d65_happy) = 6) THEN RAISE(ABORT, 'property assertion failed for happy_number_digit_walk_d65') END; END;
INSERT INTO _happy_number_digit_walk_d65_prop VALUES (1);
