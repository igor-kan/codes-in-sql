CREATE VIEW v_d66_collatz AS WITH RECURSIVE walk(start, cur, steps) AS (SELECT value, value, 0
FROM d66_collatz_inputs
UNION ALL SELECT start, CASE WHEN cur % 2 = 0 THEN cur / 2 ELSE 3 * cur + 1 END, steps + 1
FROM walk
WHERE cur <> 1 AND steps < 200) SELECT start AS n, MAX(steps) AS steps_to_one, MAX(cur) AS peak
FROM walk
GROUP BY start;
INSERT OR IGNORE INTO collatz_convergence_d66_meta VALUES ('module', 'collatz_convergence_d66');
