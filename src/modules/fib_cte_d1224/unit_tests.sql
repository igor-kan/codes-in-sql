INSERT INTO d1224_fib_cfg VALUES (10);
CREATE TEMP TABLE _fib_cte_d1224_chk(flag INTEGER);
CREATE TEMP TRIGGER _fib_cte_d1224_chk_trg BEFORE INSERT ON _fib_cte_d1224_chk
BEGIN SELECT CASE WHEN NOT ((SELECT fib_val FROM v_d1224_fib WHERE n=10) = 55 AND (SELECT fib_val FROM v_d1224_fib WHERE n=6) = 8) THEN RAISE(ABORT, 'unit assertion failed for fib_cte_d1224') END; END;
INSERT INTO _fib_cte_d1224_chk VALUES (1);
