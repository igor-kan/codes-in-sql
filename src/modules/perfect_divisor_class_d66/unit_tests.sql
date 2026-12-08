INSERT INTO d66_perfect_inputs VALUES (6), (8), (12), (28);
CREATE TEMP TABLE _perfect_divisor_class_d66_chk(flag INTEGER);
CREATE TEMP TRIGGER _perfect_divisor_class_d66_chk_trg BEFORE INSERT ON _perfect_divisor_class_d66_chk
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d66_divisor_class) = 4 AND (SELECT COUNT(*) FROM v_d66_divisor_class WHERE cls = 'perfect') = 2 AND (SELECT cls FROM v_d66_divisor_class WHERE n = 12) = 'abundant' AND (SELECT proper_sum FROM v_d66_divisor_class WHERE n = 28) = 28) THEN RAISE(ABORT, 'unit assertion failed for perfect_divisor_class_d66') END; END;
INSERT INTO _perfect_divisor_class_d66_chk VALUES (1);
