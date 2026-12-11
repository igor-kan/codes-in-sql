CREATE TEMP TABLE _fibonacci_sequence_d69_prop(flag INTEGER);
CREATE TEMP TRIGGER _fibonacci_sequence_d69_prop_trg BEFORE INSERT ON _fibonacci_sequence_d69_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d69_fib) = 13 AND (SELECT COUNT(*) FROM v_d69_fib WHERE fib < 0) = 0 AND (SELECT MAX(fib) FROM v_d69_fib WHERE id = 1) = 13 AND (SELECT SUM(fib) FROM v_d69_fib WHERE id = 2) = 7) THEN RAISE(ABORT, 'property assertion failed for fibonacci_sequence_d69') END; END;
INSERT INTO _fibonacci_sequence_d69_prop VALUES (1);
