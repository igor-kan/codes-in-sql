CREATE VIEW v_d69_fib AS WITH RECURSIVE f(id, idx, a, b) AS (SELECT id, 1, 0, 1
FROM d69_fib_terms
UNION ALL SELECT f.id, f.idx + 1, f.b, f.a + f.b
FROM f JOIN d69_fib_terms p ON f.id = p.id
WHERE f.idx < p.terms) SELECT id, idx, a AS fib
FROM f;
INSERT OR IGNORE INTO fibonacci_sequence_d69_meta VALUES ('module', 'fibonacci_sequence_d69');
