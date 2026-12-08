INSERT INTO d66_collatz_inputs VALUES (1), (6), (7), (10);
CREATE TEMP TABLE _collatz_convergence_d66_chk(flag INTEGER);
CREATE TEMP TRIGGER _collatz_convergence_d66_chk_trg BEFORE INSERT ON _collatz_convergence_d66_chk
BEGIN SELECT CASE WHEN NOT ((SELECT steps_to_one FROM v_d66_collatz WHERE n = 6) = 8 AND (SELECT steps_to_one FROM v_d66_collatz WHERE n = 7) = 16 AND (SELECT peak FROM v_d66_collatz WHERE n = 7) = 52 AND (SELECT COUNT(*) FROM v_d66_collatz) = 4) THEN RAISE(ABORT, 'unit assertion failed for collatz_convergence_d66') END; END;
INSERT INTO _collatz_convergence_d66_chk VALUES (1);
