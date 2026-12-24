CREATE TEMP TABLE _fib_cte_d1224_prop(flag INTEGER);
CREATE TEMP TRIGGER _fib_cte_d1224_prop_trg BEFORE INSERT ON _fib_cte_d1224_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d1224_fib) = 11) THEN RAISE(ABORT, 'property assertion failed for fib_cte_d1224') END; END;
INSERT INTO _fib_cte_d1224_prop VALUES (1);
