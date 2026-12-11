CREATE INDEX IF NOT EXISTS idx_prime_trial_division_d69_runs_ok ON prime_trial_division_d69_runs(ok);
SELECT COUNT(*) AS run_count
FROM prime_trial_division_d69_runs
WHERE ok = 1;
