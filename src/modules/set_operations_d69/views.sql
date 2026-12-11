CREATE VIEW v_d69_set_ops AS SELECT 'union' AS op, v
FROM (SELECT v
FROM d69_set_a UNION SELECT v
FROM d69_set_b)
UNION ALL SELECT 'intersect' AS op, v
FROM (SELECT v
FROM d69_set_a INTERSECT SELECT v
FROM d69_set_b)
UNION ALL SELECT 'diff_a' AS op, v
FROM (SELECT v
FROM d69_set_a EXCEPT SELECT v
FROM d69_set_b);
INSERT OR IGNORE INTO set_operations_d69_meta VALUES ('module', 'set_operations_d69');
