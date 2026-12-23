CREATE INDEX IF NOT EXISTS idx_streak_islands_d1223_runs_ok ON streak_islands_d1223_runs(ok);
SELECT COUNT(*) AS run_count
FROM streak_islands_d1223_runs
WHERE ok = 1;
