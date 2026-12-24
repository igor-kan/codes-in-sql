CREATE INDEX IF NOT EXISTS idx_scd_effective_d1224_runs_ok ON scd_effective_d1224_runs(ok);
SELECT COUNT(*) AS run_count
FROM scd_effective_d1224_runs
WHERE ok = 1;
