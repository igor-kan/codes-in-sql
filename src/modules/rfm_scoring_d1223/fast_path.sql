CREATE INDEX IF NOT EXISTS idx_rfm_scoring_d1223_runs_ok ON rfm_scoring_d1223_runs(ok);
SELECT COUNT(*) AS run_count
FROM rfm_scoring_d1223_runs
WHERE ok = 1;
