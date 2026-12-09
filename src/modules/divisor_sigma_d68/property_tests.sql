CREATE TEMP TABLE _divisor_sigma_d68_prop(flag INTEGER);
CREATE TEMP TRIGGER _divisor_sigma_d68_prop_trg BEFORE INSERT ON _divisor_sigma_d68_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d68_sigma_class) = 4 AND (SELECT COUNT(*) FROM v_d68_sigma_class WHERE sigma < 1) = 0 AND (SELECT SUM(sigma) FROM v_d68_sigma_class) = 57) THEN RAISE(ABORT, 'property assertion failed for divisor_sigma_d68') END; END;
INSERT INTO _divisor_sigma_d68_prop VALUES (1);
