INSERT INTO d65_armstrong_config VALUES (999);
CREATE TEMP TABLE _armstrong_cube_digits_d65_chk(flag INTEGER);
CREATE TEMP TRIGGER _armstrong_cube_digits_d65_chk_trg BEFORE INSERT ON _armstrong_cube_digits_d65_chk
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d65_armstrong) = 4 AND (SELECT COUNT(*) FROM v_d65_armstrong WHERE armstrong = 153) = 1 AND (SELECT COUNT(*) FROM v_d65_armstrong WHERE armstrong = 370) = 1 AND (SELECT COUNT(*) FROM v_d65_armstrong WHERE armstrong = 371) = 1 AND (SELECT COUNT(*) FROM v_d65_armstrong WHERE armstrong = 407) = 1) THEN RAISE(ABORT, 'unit assertion failed for armstrong_cube_digits_d65') END; END;
INSERT INTO _armstrong_cube_digits_d65_chk VALUES (1);
