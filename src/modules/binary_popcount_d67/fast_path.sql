CREATE INDEX IF NOT EXISTS idx_binary_popcount_d67_runs_ok ON binary_popcount_d67_runs(ok);
SELECT COUNT(*) AS run_count
FROM binary_popcount_d67_runs
WHERE ok = 1;
