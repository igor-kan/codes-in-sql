CREATE VIEW v_d69_prime_scan AS WITH RECURSIVE cand(id, n, d) AS (SELECT id, n, 2
FROM d69_prime_inputs
UNION ALL SELECT id, n, d + 1
FROM cand
WHERE d + 1 < n) SELECT id, n, MAX(CASE WHEN d < n AND n % d = 0 THEN 1 ELSE 0 END) AS composite
FROM cand
GROUP BY id, n;
CREATE VIEW v_d69_prime AS SELECT id, n, CASE WHEN composite = 0 THEN 1 ELSE 0 END AS is_prime
FROM v_d69_prime_scan;
INSERT OR IGNORE INTO prime_trial_division_d69_meta VALUES ('module', 'prime_trial_division_d69');
