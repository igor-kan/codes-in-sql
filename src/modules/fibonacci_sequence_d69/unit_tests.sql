INSERT INTO d69_fib_terms VALUES (1, 8), (2, 5);
CREATE TEMP TABLE _fibonacci_sequence_d69_chk(flag INTEGER);
CREATE TEMP TRIGGER _fibonacci_sequence_d69_chk_trg BEFORE INSERT ON _fibonacci_sequence_d69_chk
BEGIN SELECT CASE WHEN NOT ((SELECT fib FROM v_d69_fib WHERE id = 1 AND idx = 8) = 13 AND (SELECT fib FROM v_d69_fib WHERE id = 1 AND idx = 7) = 8 AND (SELECT fib FROM v_d69_fib WHERE id = 1 AND idx = 1) = 0 AND (SELECT COUNT(*) FROM v_d69_fib WHERE id = 1) = 8) THEN RAISE(ABORT, 'unit assertion failed for fibonacci_sequence_d69') END; END;
INSERT INTO _fibonacci_sequence_d69_chk VALUES (1);
