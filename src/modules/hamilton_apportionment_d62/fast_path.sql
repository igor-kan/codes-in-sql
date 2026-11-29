CREATE INDEX IF NOT EXISTS idx_hamilton_apportionment_d62_runs_ok ON hamilton_apportionment_d62_runs(ok);
SELECT COUNT(*) AS run_count
FROM hamilton_apportionment_d62_runs
WHERE ok = 1;
