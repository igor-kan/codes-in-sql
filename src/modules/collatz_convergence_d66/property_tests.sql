CREATE TEMP TABLE _collatz_convergence_d66_prop(flag INTEGER);
CREATE TEMP TRIGGER _collatz_convergence_d66_prop_trg BEFORE INSERT ON _collatz_convergence_d66_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d66_collatz WHERE steps_to_one < 0 OR peak < n) = 0 AND (SELECT COUNT(*) FROM v_d66_collatz) = 4 AND (SELECT SUM(steps_to_one) FROM v_d66_collatz) = 30) THEN RAISE(ABORT, 'property assertion failed for collatz_convergence_d66') END; END;
INSERT INTO _collatz_convergence_d66_prop VALUES (1);
