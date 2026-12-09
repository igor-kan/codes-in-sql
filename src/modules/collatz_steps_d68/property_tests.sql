CREATE TEMP TABLE _collatz_steps_d68_prop(flag INTEGER);
CREATE TEMP TRIGGER _collatz_steps_d68_prop_trg BEFORE INSERT ON _collatz_steps_d68_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d68_collatz WHERE steps < 0) = 0 AND (SELECT MAX(steps) FROM v_d68_collatz) = 111 AND (SELECT COUNT(*) FROM v_d68_collatz) = 4 AND (SELECT SUM(steps) FROM v_d68_collatz) = 125) THEN RAISE(ABORT, 'property assertion failed for collatz_steps_d68') END; END;
INSERT INTO _collatz_steps_d68_prop VALUES (1);
