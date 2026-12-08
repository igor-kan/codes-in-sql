CREATE INDEX IF NOT EXISTS idx_prime_sieve_flags_d67_runs_ok ON prime_sieve_flags_d67_runs(ok);
SELECT COUNT(*) AS run_count
FROM prime_sieve_flags_d67_runs
WHERE ok = 1;
