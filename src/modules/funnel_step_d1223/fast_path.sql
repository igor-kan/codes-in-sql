CREATE INDEX IF NOT EXISTS idx_funnel_step_d1223_runs_ok ON funnel_step_d1223_runs(ok);
SELECT COUNT(*) AS run_count
FROM funnel_step_d1223_runs
WHERE ok = 1;
