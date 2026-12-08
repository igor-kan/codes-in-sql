CREATE INDEX IF NOT EXISTS idx_lcm_gcd_pair_d67_runs_ok ON lcm_gcd_pair_d67_runs(ok);
SELECT COUNT(*) AS run_count
FROM lcm_gcd_pair_d67_runs
WHERE ok = 1;
