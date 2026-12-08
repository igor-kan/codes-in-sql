CREATE VIEW v_d66_gcd AS WITH RECURSIVE steps(id, a, b) AS (SELECT id, a, b
FROM d66_gcd_pairs
UNION ALL SELECT id, b, a % b
FROM steps
WHERE b > 0) SELECT id, a AS gcd_value
FROM steps
WHERE b = 0;
INSERT OR IGNORE INTO euclid_gcd_pairs_d66_meta VALUES ('module', 'euclid_gcd_pairs_d66');
