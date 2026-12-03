CREATE INDEX IF NOT EXISTS idx_popcount_bit_weight_d65_runs_ok ON popcount_bit_weight_d65_runs(ok);
SELECT COUNT(*) AS run_count
FROM popcount_bit_weight_d65_runs
WHERE ok = 1;
