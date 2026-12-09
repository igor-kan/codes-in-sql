INSERT INTO d68_sigma_inputs VALUES (1, 6), (2, 12), (3, 8), (4, 28);
CREATE TEMP TABLE _divisor_sigma_d68_chk(flag INTEGER);
CREATE TEMP TRIGGER _divisor_sigma_d68_chk_trg BEFORE INSERT ON _divisor_sigma_d68_chk
BEGIN SELECT CASE WHEN NOT ((SELECT klass FROM v_d68_sigma_class WHERE id = 1) = 'perfect' AND (SELECT klass FROM v_d68_sigma_class WHERE id = 2) = 'abundant' AND (SELECT klass FROM v_d68_sigma_class WHERE id = 3) = 'deficient' AND (SELECT klass FROM v_d68_sigma_class WHERE id = 4) = 'perfect' AND (SELECT sigma FROM v_d68_sigma_class WHERE id = 3) = 7) THEN RAISE(ABORT, 'unit assertion failed for divisor_sigma_d68') END; END;
INSERT INTO _divisor_sigma_d68_chk VALUES (1);
