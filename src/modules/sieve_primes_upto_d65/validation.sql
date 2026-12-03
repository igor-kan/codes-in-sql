INSERT INTO sieve_primes_upto_d65_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM sieve_primes_upto_d65_runs
WHERE ok = 1;
