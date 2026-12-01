CREATE VIEW v_d64_pythag_triples AS WITH RECURSIVE nums(x) AS (SELECT 1
UNION ALL SELECT x + 1
FROM nums
WHERE x < (SELECT MAX(limit_n)
FROM d64_pythag_config)) SELECT a.x AS a, b.x AS b, c.x AS c
FROM nums a JOIN nums b ON b.x > a.x JOIN nums c ON c.x > b.x
WHERE a.x * a.x + b.x * b.x = c.x * c.x AND c.x <= (SELECT MAX(limit_n)
FROM d64_pythag_config);
INSERT OR IGNORE INTO pythagorean_triples_d64_meta VALUES ('module', 'pythagorean_triples_d64');
