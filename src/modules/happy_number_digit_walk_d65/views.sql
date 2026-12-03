CREATE VIEW v_d65_happy AS WITH RECURSIVE walk(start, cur, steps) AS (SELECT value, value, 0
FROM d65_happy_inputs
UNION ALL SELECT start, (cur % 10) * (cur % 10) + ((cur / 10) % 10) * ((cur / 10) % 10) + ((cur / 100) % 10) * ((cur / 100) % 10), steps + 1
FROM walk
WHERE cur <> 1 AND cur <> 4 AND steps < 50) SELECT start AS n, MAX(CASE WHEN cur = 1 THEN 1 ELSE 0 END) AS is_happy, MAX(steps) AS iterations
FROM walk
GROUP BY start;
INSERT OR IGNORE INTO happy_number_digit_walk_d65_meta VALUES ('module', 'happy_number_digit_walk_d65');
