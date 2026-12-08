CREATE VIEW v_d66_pascal AS WITH RECURSIVE row(k, coeff) AS (SELECT 0, 1
UNION ALL SELECT k + 1, coeff * ((SELECT n
FROM d66_pascal_config) - k) / (k + 1)
FROM row
WHERE k < (SELECT n
FROM d66_pascal_config)) SELECT k, coeff
FROM row;
INSERT OR IGNORE INTO pascal_row_binomial_d66_meta VALUES ('module', 'pascal_row_binomial_d66');
