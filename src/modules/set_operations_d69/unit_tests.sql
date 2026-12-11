INSERT INTO d69_set_a VALUES (1), (2), (3), (4);
INSERT INTO d69_set_b VALUES (3), (4), (5);
CREATE TEMP TABLE _set_operations_d69_chk(flag INTEGER);
CREATE TEMP TRIGGER _set_operations_d69_chk_trg BEFORE INSERT ON _set_operations_d69_chk
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d69_set_ops WHERE op = 'union') = 5 AND (SELECT COUNT(*) FROM v_d69_set_ops WHERE op = 'intersect') = 2 AND (SELECT COUNT(*) FROM v_d69_set_ops WHERE op = 'diff_a') = 2 AND (SELECT COUNT(*) FROM v_d69_set_ops WHERE op = 'union' AND v = 5) = 1 AND (SELECT COUNT(*) FROM v_d69_set_ops WHERE op = 'diff_a' AND v = 1) = 1) THEN RAISE(ABORT, 'unit assertion failed for set_operations_d69') END; END;
INSERT INTO _set_operations_d69_chk VALUES (1);
