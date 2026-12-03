CREATE TEMP TABLE _armstrong_cube_digits_d65_prop(flag INTEGER);
CREATE TEMP TRIGGER _armstrong_cube_digits_d65_prop_trg BEFORE INSERT ON _armstrong_cube_digits_d65_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d65_armstrong WHERE armstrong < 100 OR armstrong > (SELECT MAX(limit_n) FROM d65_armstrong_config)) = 0 AND (SELECT COUNT(*) FROM v_d65_armstrong WHERE armstrong NOT IN (153, 370, 371, 407)) = 0 AND (SELECT COUNT(*) FROM v_d65_armstrong) = 4) THEN RAISE(ABORT, 'property assertion failed for armstrong_cube_digits_d65') END; END;
INSERT INTO _armstrong_cube_digits_d65_prop VALUES (1);
