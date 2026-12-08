CREATE VIEW v_d67_primes AS WITH RECURSIVE nums(k) AS (SELECT 2
UNION ALL SELECT k + 1
FROM nums
WHERE k < (SELECT n
FROM d67_prime_limit)) SELECT o.k AS p
FROM nums o
WHERE NOT EXISTS (SELECT 1
FROM nums d
WHERE d.k >= 2 AND d.k < o.k AND o.k % d.k = 0);
INSERT OR IGNORE INTO prime_sieve_flags_d67_meta VALUES ('module', 'prime_sieve_flags_d67');
