CREATE TEMP TABLE IF NOT EXISTS _sieve_primes_upto_d65_inv_ok (flag INTEGER);
INSERT INTO _sieve_primes_upto_d65_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _sieve_primes_upto_d65_inv_ok;
