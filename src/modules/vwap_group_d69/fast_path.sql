CREATE INDEX IF NOT EXISTS idx_vwap_group_d69_runs_ok ON vwap_group_d69_runs(ok);
SELECT COUNT(*) AS run_count
FROM vwap_group_d69_runs
WHERE ok = 1;
