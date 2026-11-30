CREATE VIEW v_d63_pascal AS WITH RECURSIVE row(n, k, v) AS (SELECT n, 0, 1
FROM d63_pascal_config
UNION ALL SELECT n, k + 1, (v * (n - k)) / (k + 1)
FROM row
WHERE k < n) SELECT n, k, v AS coeff
FROM row;
INSERT OR IGNORE INTO pascal_binomial_row_d63_meta VALUES ('module', 'pascal_binomial_row_d63');
