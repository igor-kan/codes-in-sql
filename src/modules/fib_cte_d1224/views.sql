CREATE VIEW v_d1224_fib AS WITH RECURSIVE f(n, a, b) AS (SELECT 0, 0, 1
UNION ALL SELECT n + 1, b, a + b
FROM f
WHERE n < 10) SELECT n, a AS fib_val
FROM f;
INSERT OR IGNORE INTO fib_cte_d1224_meta VALUES ('module', 'fib_cte_d1224');
