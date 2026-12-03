CREATE VIEW v_d65_primes AS WITH RECURSIVE nums(x) AS (SELECT 2
UNION ALL SELECT x + 1
FROM nums
WHERE x < (SELECT MAX(limit_n)
FROM d65_sieve_config)) SELECT x AS prime
FROM nums p
WHERE NOT EXISTS (SELECT 1
FROM nums d
WHERE d.x > 1 AND d.x < p.x AND p.x % d.x = 0);
INSERT OR IGNORE INTO sieve_primes_upto_d65_meta VALUES ('module', 'sieve_primes_upto_d65');
