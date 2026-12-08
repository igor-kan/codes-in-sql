CREATE VIEW v_d67_fib AS WITH RECURSIVE f(i, a, b) AS (SELECT 1, 1, 1
UNION ALL SELECT i + 1, b, a + b
FROM f
WHERE i < (SELECT n
FROM d67_fib_terms)) SELECT i, a AS fib
FROM f;
INSERT OR IGNORE INTO fibonacci_iter_d67_meta VALUES ('module', 'fibonacci_iter_d67');
