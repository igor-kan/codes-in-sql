CREATE VIEW v_d66_divisor_class AS WITH RECURSIVE divs(value, d) AS (SELECT value, 1
FROM d66_perfect_inputs
UNION ALL SELECT value, d + 1
FROM divs
WHERE d < value - 1), sums AS (SELECT value, SUM(CASE WHEN value % d = 0 THEN d ELSE 0 END) AS proper_sum
FROM divs
GROUP BY value) SELECT value AS n, proper_sum, CASE WHEN proper_sum = value THEN 'perfect' WHEN proper_sum > value THEN 'abundant' ELSE 'deficient' END AS cls
FROM sums;
INSERT OR IGNORE INTO perfect_divisor_class_d66_meta VALUES ('module', 'perfect_divisor_class_d66');
