CREATE VIEW v_d67_lcm AS WITH RECURSIVE g(id, a, b) AS (SELECT id, a, b
FROM d67_lcm_pairs
UNION ALL SELECT id, b, a % b
FROM g
WHERE b > 0), gcd AS (SELECT id, a AS gval
FROM g
WHERE b = 0) SELECT p.id, gcd.gval AS gcd_val, (p.a / gcd.gval) * p.b AS lcm_val
FROM d67_lcm_pairs p JOIN gcd ON p.id = gcd.id;
INSERT OR IGNORE INTO lcm_gcd_pair_d67_meta VALUES ('module', 'lcm_gcd_pair_d67');
