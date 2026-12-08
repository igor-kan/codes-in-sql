CREATE INDEX IF NOT EXISTS idx_euclid_gcd_pairs_d66_runs_ok ON euclid_gcd_pairs_d66_runs(ok);
SELECT COUNT(*) AS run_count
FROM euclid_gcd_pairs_d66_runs
WHERE ok = 1;
