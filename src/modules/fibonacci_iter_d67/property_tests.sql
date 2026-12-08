CREATE TEMP TABLE _fibonacci_iter_d67_prop(flag INTEGER);
CREATE TEMP TRIGGER _fibonacci_iter_d67_prop_trg BEFORE INSERT ON _fibonacci_iter_d67_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d67_fib WHERE fib <= 0) = 0 AND (SELECT COUNT(*) FROM v_d67_fib) = 7 AND (SELECT SUM(fib) FROM v_d67_fib) = 33) THEN RAISE(ABORT, 'property assertion failed for fibonacci_iter_d67') END; END;
INSERT INTO _fibonacci_iter_d67_prop VALUES (1);
