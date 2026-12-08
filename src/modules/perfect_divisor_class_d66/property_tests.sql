CREATE TEMP TABLE _perfect_divisor_class_d66_prop(flag INTEGER);
CREATE TEMP TRIGGER _perfect_divisor_class_d66_prop_trg BEFORE INSERT ON _perfect_divisor_class_d66_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d66_divisor_class WHERE proper_sum < 0 OR (cls = 'perfect' AND proper_sum <> n)) = 0 AND (SELECT COUNT(*) FROM v_d66_divisor_class) = 4) THEN RAISE(ABORT, 'property assertion failed for perfect_divisor_class_d66') END; END;
INSERT INTO _perfect_divisor_class_d66_prop VALUES (1);
