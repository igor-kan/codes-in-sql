CREATE VIEW v_d68_collatz AS WITH RECURSIVE c(id, cur, steps) AS (SELECT id, start, 0
FROM d68_collatz_starts
UNION ALL SELECT id, CASE WHEN cur % 2 = 0 THEN cur / 2 ELSE 3 * cur + 1 END, steps + 1
FROM c
WHERE cur <> 1) SELECT id, steps
FROM c
WHERE cur = 1;
INSERT OR IGNORE INTO collatz_steps_d68_meta VALUES ('module', 'collatz_steps_d68');
