CREATE INDEX IF NOT EXISTS idx_dedup_latest_d1223_runs_ok ON dedup_latest_d1223_runs(ok);
SELECT COUNT(*) AS run_count
FROM dedup_latest_d1223_runs
WHERE ok = 1;
