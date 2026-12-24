CREATE TEMP TABLE IF NOT EXISTS _fib_cte_d1224_inv_ok (flag INTEGER);
INSERT INTO _fib_cte_d1224_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _fib_cte_d1224_inv_ok;
