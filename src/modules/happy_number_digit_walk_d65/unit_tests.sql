INSERT INTO d65_happy_inputs VALUES (1), (7), (19), (2), (4), (20);
CREATE TEMP TABLE _happy_number_digit_walk_d65_chk(flag INTEGER);
CREATE TEMP TRIGGER _happy_number_digit_walk_d65_chk_trg BEFORE INSERT ON _happy_number_digit_walk_d65_chk
BEGIN SELECT CASE WHEN NOT ((SELECT is_happy FROM v_d65_happy WHERE n = 7) = 1 AND (SELECT is_happy FROM v_d65_happy WHERE n = 19) = 1 AND (SELECT is_happy FROM v_d65_happy WHERE n = 2) = 0 AND (SELECT is_happy FROM v_d65_happy WHERE n = 4) = 0 AND (SELECT COUNT(*) FROM v_d65_happy) = 6 AND (SELECT SUM(is_happy) FROM v_d65_happy) = 3) THEN RAISE(ABORT, 'unit assertion failed for happy_number_digit_walk_d65') END; END;
INSERT INTO _happy_number_digit_walk_d65_chk VALUES (1);
