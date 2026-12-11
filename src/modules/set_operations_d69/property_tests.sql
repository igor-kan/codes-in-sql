CREATE TEMP TABLE _set_operations_d69_prop(flag INTEGER);
CREATE TEMP TRIGGER _set_operations_d69_prop_trg BEFORE INSERT ON _set_operations_d69_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d69_set_ops) = 9 AND (SELECT COUNT(DISTINCT op) FROM v_d69_set_ops) = 3 AND (SELECT COUNT(*) FROM v_d69_set_ops WHERE op = 'intersect' AND v IN (3, 4)) = 2 AND (SELECT COUNT(*) FROM v_d69_set_ops WHERE op = 'union' AND v IN (1, 2, 3, 4, 5)) = 5 AND (SELECT COUNT(*) FROM v_d69_set_ops WHERE op = 'union' AND v = 9) = 0) THEN RAISE(ABORT, 'property assertion failed for set_operations_d69') END; END;
INSERT INTO _set_operations_d69_prop VALUES (1);
