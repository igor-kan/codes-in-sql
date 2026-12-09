CREATE VIEW v_d68_sigma AS WITH RECURSIVE divs(id, n, d) AS (SELECT id, n, 1
FROM d68_sigma_inputs
UNION ALL SELECT id, n, d + 1
FROM divs
WHERE d + 1 < n) SELECT id, n, SUM(CASE WHEN n % d = 0 THEN d ELSE 0 END) AS sigma
FROM divs
GROUP BY id, n;
CREATE VIEW v_d68_sigma_class AS SELECT id, n, sigma, CASE WHEN sigma = n THEN 'perfect' WHEN sigma > n THEN 'abundant' ELSE 'deficient' END AS klass
FROM v_d68_sigma;
INSERT OR IGNORE INTO divisor_sigma_d68_meta VALUES ('module', 'divisor_sigma_d68');
