CREATE VIEW v_d65_armstrong AS WITH RECURSIVE nums(x) AS (SELECT 100
UNION ALL SELECT x + 1
FROM nums
WHERE x < (SELECT MAX(limit_n)
FROM d65_armstrong_config)) SELECT x AS armstrong
FROM nums
WHERE (x / 100) * (x / 100) * (x / 100) + ((x / 10) % 10) * ((x / 10) % 10) * ((x / 10) % 10) + (x % 10) * (x % 10) * (x % 10) = x;
INSERT OR IGNORE INTO armstrong_cube_digits_d65_meta VALUES ('module', 'armstrong_cube_digits_d65');
