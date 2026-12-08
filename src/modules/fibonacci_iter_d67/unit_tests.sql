INSERT INTO d67_fib_terms VALUES (7);
CREATE TEMP TABLE _fibonacci_iter_d67_chk(flag INTEGER);
CREATE TEMP TRIGGER _fibonacci_iter_d67_chk_trg BEFORE INSERT ON _fibonacci_iter_d67_chk
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d67_fib) = 7 AND (SELECT fib FROM v_d67_fib WHERE i = 7) = 13 AND (SELECT fib FROM v_d67_fib WHERE i = 1) = 1 AND (SELECT MIN(fib) FROM v_d67_fib) = 1) THEN RAISE(ABORT, 'unit assertion failed for fibonacci_iter_d67') END; END;
INSERT INTO _fibonacci_iter_d67_chk VALUES (1);
