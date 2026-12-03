CREATE VIEW v_d65_taxicab AS WITH RECURSIVE nums(x) AS (SELECT 1
UNION ALL SELECT x + 1
FROM nums
WHERE x < (SELECT MAX(limit_n)
FROM d65_taxicab_config)), pairs AS (SELECT a.x AS a, b.x AS b, a.x * a.x * a.x + b.x * b.x * b.x AS cube_sum
FROM nums a JOIN nums b ON b.x > a.x) SELECT cube_sum, COUNT(*) AS representations, MIN(a) AS min_a, MAX(b) AS max_b
FROM pairs
GROUP BY cube_sum
HAVING COUNT(*) >= 2;
INSERT OR IGNORE INTO taxicab_cube_pair_sums_d65_meta VALUES ('module', 'taxicab_cube_pair_sums_d65');
