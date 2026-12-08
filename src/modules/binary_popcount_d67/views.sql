CREATE VIEW v_d67_pop AS WITH RECURSIVE p(id, x, cnt) AS (SELECT id, value, 0
FROM d67_pop_inputs
UNION ALL SELECT id, x / 2, cnt + (x % 2)
FROM p
WHERE x > 0) SELECT id, MAX(cnt) AS popcount
FROM p
GROUP BY id;
INSERT OR IGNORE INTO binary_popcount_d67_meta VALUES ('module', 'binary_popcount_d67');
