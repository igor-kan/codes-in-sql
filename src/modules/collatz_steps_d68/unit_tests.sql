INSERT INTO d68_collatz_starts VALUES (1, 1), (2, 6), (3, 27), (4, 10);
CREATE TEMP TABLE _collatz_steps_d68_chk(flag INTEGER);
CREATE TEMP TRIGGER _collatz_steps_d68_chk_trg BEFORE INSERT ON _collatz_steps_d68_chk
BEGIN SELECT CASE WHEN NOT ((SELECT steps FROM v_d68_collatz WHERE id = 1) = 0 AND (SELECT steps FROM v_d68_collatz WHERE id = 2) = 8 AND (SELECT steps FROM v_d68_collatz WHERE id = 3) = 111 AND (SELECT steps FROM v_d68_collatz WHERE id = 4) = 6 AND (SELECT COUNT(*) FROM v_d68_collatz) = 4) THEN RAISE(ABORT, 'unit assertion failed for collatz_steps_d68') END; END;
INSERT INTO _collatz_steps_d68_chk VALUES (1);
