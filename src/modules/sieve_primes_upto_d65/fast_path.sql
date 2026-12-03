CREATE INDEX IF NOT EXISTS idx_sieve_primes_upto_d65_runs_ok ON sieve_primes_upto_d65_runs(ok);
SELECT COUNT(*) AS run_count
FROM sieve_primes_upto_d65_runs
WHERE ok = 1;
