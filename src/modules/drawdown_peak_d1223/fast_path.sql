CREATE INDEX IF NOT EXISTS idx_drawdown_peak_d1223_runs_ok ON drawdown_peak_d1223_runs(ok);
SELECT COUNT(*) AS run_count
FROM drawdown_peak_d1223_runs
WHERE ok = 1;
