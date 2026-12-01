CREATE VIEW v_d64_catalan AS WITH RECURSIVE cat(n, c) AS (SELECT 0, 1
UNION ALL SELECT n + 1, (c * 2 * (2 * n + 1)) / (n + 2)
FROM cat
WHERE n < (SELECT MAX(n)
FROM d64_catalan_config)) SELECT n, c AS catalan
FROM cat;
INSERT OR IGNORE INTO catalan_sequence_d64_meta VALUES ('module', 'catalan_sequence_d64');
